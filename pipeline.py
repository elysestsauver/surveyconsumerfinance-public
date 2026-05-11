"""
pipeline.py
===========
Drop this file into any SCF year folder alongside the .txt dataset and
codebook .xlsx files, then run:

    python pipeline.py

Everything is discovered automatically:
  • The .txt file    — the only .txt file in the folder
  • Survey year      — parsed from codebook filenames (SCF_1958_card0_codebook.xlsx)
  • Card labels      — parsed from codebook filenames (0, 1, 2 … a, f, j …)
  • Output directory — same folder as the inputs

Outputs written:
  card<label>_<year>.dta           one per card
  SCF_<year>_recode_log.csv        every bad-value substitution logged
  SCF_<year>_extended_missing.do   Stata do-file to apply extended missing codes

MISSING VALUE CODING
--------------------
By default all bad values → Stata sysmiss (.).

To use extended missing codes instead, edit MISSING_CODES below to map each
bad-value pattern name to a Stata extended missing label (.a–.z):

    MISSING_CODES = {
        "all_zeros":   ".a",
        "lead_special": ".b",
        ...
    }

For per-variable overrides, add entries to MISSING_CODE_OVERRIDES:

    MISSING_CODE_OVERRIDES = {
        "wages_head": {"00000": ".c", "X0000": ".d"},
    }

The pipeline writes sentinel integers to the .dta (sysmiss for unassigned,
sentinel for extended missings) and generates a Stata do-file that runs
mvdecode to convert sentinels to the correct extended missing codes.

BAD-VALUE PATTERN NAMES
-----------------------
  all_zeros      00  000  0000  00000  (2+ digits, all zero)
  lead_special   &0000  -0000  X0000  x0000  (leading special char + zeros)
  dig_special    0&0000  0-0000  (digit + special + zeros)
  zero_special   0-000  00-000  (zeros + special + zeros)
  all_dashes     --  ---  ----  -----  (2+ dashes)

  Single "0" is always a REAL value and is never recoded.

Requirements:
    pip install pandas openpyxl
"""

import re
import sys
import pandas as pd
from pathlib import Path


# =============================================================================
# MISSING CODE CONFIGURATION  ── edit this section as needed
# =============================================================================

# Map each bad-value pattern name to a Stata extended missing label (.a–.z),
# or leave as None to use sysmiss (.) for that pattern.
# Pattern names are listed in the docstring above.
MISSING_CODES: dict[str, str | None] = {
    "all_zeros":    None,   # → sysmiss (.)
    "lead_special": None,   # → sysmiss (.)
    "dig_special":  None,   # → sysmiss (.)
    "zero_special": None,   # → sysmiss (.)
    "all_dashes":   None,   # → sysmiss (.)
}

# Per-variable overrides: { var_name: { raw_value: ".x" } }
# These take priority over MISSING_CODES for the specific raw values listed.
# Example:
#   MISSING_CODE_OVERRIDES = {
#       "wages_head": {"00000": ".a", "X0000": ".b"},
#       "rent":       {"000": ".c"},
#   }
MISSING_CODE_OVERRIDES: dict[str, dict[str, str]] = {}

# Cross-card sample splits
# -------------------------
# Some variables are coded differently depending on a sample indicator
# from another card. Configure these here and the pipeline will add a
# flag column to the target card's .dta showing which codebook applies.
#
# Structure:
#   SAMPLE_SPLITS = {
#       "target_card": {
#           "var_name":        the variable in target_card that has split coding,
#           "source_card":     the card containing the sample indicator,
#           "source_var":      the variable name of the sample indicator,
#           "flag_var":        name of the new flag column to add,
#           "a_values":        set of source_var values meaning "use codebook A",
#           "b_values":        set of source_var values meaning "use codebook B",
#           "flag_label_a":    label string for A rows in the flag column,
#           "flag_label_b":    label string for B rows in the flag column,
#       }
#   }
#
# Example — 1958 card 6, column 68 depends on card 0 sample_ab:
#   SAMPLE_SPLITS = {
#       "6": {
#           "var_name":     "inc1957_moreless",
#           "source_card":  "0",
#           "source_var":   "sample_ab",
#           "flag_var":     "inc1957_moreless_codebook",
#           "a_values":     {"1", "2", "3"},
#           "b_values":     {"5", "6", "7"},
#           "flag_label_a": "A",
#           "flag_label_b": "B",
#       }
#   }
SAMPLE_SPLITS: dict[str, dict] = {}

# =============================================================================
# CROSS-CARD CONDITIONAL SPLITS  ── edit this section as needed
# =============================================================================

# Some variables occupy the same character position but have different encodings
# depending on a value in another card. Define these here.
#
# Structure:
#   CROSS_CARD_SPLITS = {
#       "card_label": [
#           {
#               "output_var":   "final_column_name",
#               "position":     68,          # 1-based character position (single char)
#               "split_card":   "0",         # card that holds the condition variable
#               "split_var":    "sample_ab", # variable name in that card
#               "groups": [
#                   {
#                       "values":   ["1","2","3"],  # split_var values → use this encoding
#                       "label":    "A-sample",     # human-readable description
#                   },
#                   {
#                       "values":   ["5","6","7"],
#                       "label":    "B-sample",
#                   },
#               ],
#           }
#       ]
#   }
#
# Rows where split_var is not in any group's values list get NaN for that variable.
# The codebook rows with non-numeric positions (e.g. "68a", "68b") are automatically
# skipped during normal extraction — the split handles them instead.

CROSS_CARD_SPLITS: dict[str, list[dict]] = {}

# Example for 1958 Card 6:
# CROSS_CARD_SPLITS = {
#     "6": [
#         {
#             "output_var": "inc1957_moreless",
#             "position":   68,
#             "split_card": "0",
#             "split_var":  "sample_ab",
#             "groups": [
#                 {"values": ["1","2","3"], "label": "A-sample"},
#                 {"values": ["5","6","7"], "label": "B-sample"},
#             ],
#         }
#     ]
# }


# =============================================================================
# Year-specific presets  ── built-in configurations for known survey years
# =============================================================================
# Applied automatically in main() once the year is detected. Add entries here
# for any year that needs CROSS_CARD_SPLITS, MISSING_CODES, or
# MISSING_CODE_OVERRIDES set without requiring a separate per-year script.

_YEAR_PRESETS: dict[int, dict] = {
    1958: {
        # Card 6, column 68 has split encoding depending on Card 0 sample_ab.
        # A-sample (sample_ab 1–3): income change question, version A.
        # B-sample (sample_ab 5–7): income change question, version B.
        # Rows with sample_ab = 4 (undocumented) receive NaN.
        "CROSS_CARD_SPLITS": {
            "6": [
                {
                    "output_var": "inc1957_moreless",
                    "position":   68,
                    "split_card": "0",
                    "split_var":  "sample_ab",
                    "groups": [
                        {"values": ["1", "2", "3"], "label": "A-sample"},
                        {"values": ["5", "6", "7"], "label": "B-sample"},
                    ],
                }
            ]
        }
    }
}


# Sentinel integers used to represent extended missings in the .dta.
# Stata extended missings .a–.z are stored as large positive integers
# internally; we use negative integers as sentinels to avoid collisions
# with real data, then convert via the generated do-file.
# You can change these values if they clash with real data in your files.
_SENTINEL: dict[str, int] = {
    f".{c}": -(i + 1) for i, c in enumerate("abcdefghijklmnopqrstuvwxyz")
}
# e.g. .a → -1, .b → -2, .c → -3, …


# =============================================================================
# Auto-discovery
# =============================================================================

def discover(base_dir: Path) -> dict:
    """
    Scan base_dir for exactly one .txt file and any number of files matching
    SCF_<year>_card<label>_codebook.xlsx. Returns a fully-populated config dict.
    Raises a descriptive error if the folder layout is unexpected.
    """
    # Accept either a fixed-width .txt file or a pre-existing .dta file
    txt_files = list(base_dir.glob("*.txt"))
    dta_files = [p for p in base_dir.glob("*.dta")
                 if not p.stem.startswith("card")]  # exclude our own outputs

    if txt_files:
        if len(txt_files) > 1:
            names = "\n".join(f"  {p.name}" for p in txt_files)
            raise ValueError(
                f"Multiple .txt files found in {base_dir}:\n{names}\n"
                "Leave only the target year's data file in this folder."
            )
        dataset_path = txt_files[0]
        dataset_type = "txt"
    elif dta_files:
        if len(dta_files) > 1:
            names = "\n".join(f"  {p.name}" for p in dta_files)
            raise ValueError(
                f"Multiple input .dta files found in {base_dir}:\n{names}\n"
                "Leave only the target year's data file in this folder."
            )
        dataset_path = dta_files[0]
        dataset_type = "dta"
    else:
        raise FileNotFoundError(
            f"No .txt or .dta input file found in {base_dir}"
        )

    cb_pattern = re.compile(
        r"^SCF_(\d{4})_card([^_]+)_codebook\.xlsx$", re.IGNORECASE
    )
    codebooks: list[tuple[str, str, Path]] = []
    for p in sorted(base_dir.glob("*.xlsx")):
        m = cb_pattern.match(p.name)
        if m:
            codebooks.append((m.group(1), m.group(2).lower(), p))

    if not codebooks:
        raise FileNotFoundError(
            f"No files matching SCF_<year>_card<label>_codebook.xlsx "
            f"found in {base_dir}"
        )

    years = {cb[0] for cb in codebooks}
    if len(years) > 1:
        raise ValueError(
            f"Codebooks from multiple years found: {sorted(years)}\n"
            "This folder should contain files for one survey year only."
        )
    survey_year = int(next(iter(years)))
    card_labels = [cb[1] for cb in codebooks]
    prefix      = f"SCF_{survey_year}_card"

    card_paths = {
        label: {
            "codebook": base_dir / f"{prefix}{label}_codebook.xlsx",
            "output":   base_dir / f"card{label}_{survey_year}.dta",
        }
        for label in card_labels
    }

    return {
        "survey_year":  survey_year,
        "base_dir":     base_dir,
        "dataset_path": dataset_path,
        "dataset_type": dataset_type,
        "card_labels":  card_labels,
        "card_paths":   card_paths,
        "log_output":   base_dir / f"SCF_{survey_year}_recode_log.csv",
        "do_output":    base_dir / f"SCF_{survey_year}_postprocess.do",
    }


# =============================================================================
# Bad-value pattern definitions
# =============================================================================

# Each entry: pattern_name → compiled regex
# Order matters: first match wins when a value could match multiple patterns.
_BAD_PATTERNS: list[tuple[str, re.Pattern]] = [
    ("all_zeros",    re.compile(r"^0{2,}$")),
    ("lead_special", re.compile(r"^[&\-Xx]0+$")),
    ("dig_special",  re.compile(r"^0[&\-]0+$")),
    ("zero_special", re.compile(r"^0+[&\-]0+$")),
    ("all_dashes",   re.compile(r"^-{2,}$")),
]


def match_bad_pattern(value: str) -> str | None:
    """
    Return the pattern name if value matches a bad-value pattern, else None.
    Single '0' is never bad.
    """
    s = value.strip()
    for name, pattern in _BAD_PATTERNS:
        if pattern.fullmatch(s):
            return name
    return None


def resolve_missing_code(var_name: str, raw_value: str, pattern_name: str) -> str | None:
    """
    Determine the Stata missing code for a given variable + raw value.
    Per-variable overrides take priority over global MISSING_CODES.
    Returns a Stata missing label ('.', '.a'–'.z') or None (→ sysmiss).
    """
    # Per-variable override
    if var_name in MISSING_CODE_OVERRIDES:
        overrides = MISSING_CODE_OVERRIDES[var_name]
        if raw_value in overrides:
            return overrides[raw_value]

    # Global pattern default
    return MISSING_CODES.get(pattern_name, None)


# =============================================================================
# Step 1 — Variable name cleanup
# =============================================================================

_AUTO_NAME = re.compile(r"^var_(?:name|num)_\d+$", re.IGNORECASE)


def make_unique_varnames(names: list, empty_prefix: str = "var") -> list:
    """
    • Empty / NaN / whitespace / auto-generated placeholders → var_1, var_2, …
      Auto-generated placeholders match var_name_X or var_num_X.
    • All other existing names are kept as-is.
    • Duplicates: first occurrence kept, later copies suffixed _2, _3, …
    • Guaranteed uniqueness even with collision edge cases.
    """
    used:        set  = set()
    base_counts: dict = {}
    empty_n           = 0
    out               = []

    for raw in names:
        s = "" if raw is None else str(raw).strip()
        if s == "" or s.lower() in {"nan", "none"} or _AUTO_NAME.match(s):
            empty_n += 1
            base = f"{empty_prefix}_{empty_n}"
        else:
            base = s

        if base not in base_counts:
            base_counts[base] = 1
            candidate = base
        else:
            base_counts[base] += 1
            candidate = f"{base}_{base_counts[base]}"

        while candidate in used:
            base_counts[base] += 1
            candidate = f"{base}_{base_counts[base]}"

        used.add(candidate)
        out.append(candidate)

    return out


# =============================================================================
# Step 2 — Load and validate codebook
# =============================================================================

def load_codebook(path: Path) -> pd.DataFrame:
    cb = pd.read_excel(path, dtype=str)

    if "var_name" not in cb.columns:
        print(f"  Note: no 'var_name' column in {path.name} — auto-assigning names")
        cb["var_name"] = ""   # treat all as blank → make_unique_varnames assigns var_1, var_2, …

    cb["var_name_original"] = cb["var_name"]
    cb["var_name"]          = make_unique_varnames(cb["var_name"].tolist())
    cb.columns              = cb.columns.str.strip()

    cb["codebook_row"] = range(2, len(cb) + 2)

    for col in ("start_chara", "end_chara"):
        cb[col] = (
            cb[col].astype(str)
                   .str.replace("\u00A0", " ", regex=False)
                   .str.strip()
        )
        cb[col] = pd.to_numeric(cb[col], errors="coerce")

    bad_rows = cb[cb["start_chara"].isna() | cb["end_chara"].isna()]
    if not bad_rows.empty:
        skipped = bad_rows["var_name"].tolist()
        print(f"  Skipping {len(bad_rows)} row(s) with non-numeric positions "
              f"(handled by CROSS_CARD_SPLITS if configured): {skipped}")
        cb = cb.dropna(subset=["start_chara", "end_chara"])

    cb["start_chara"] = cb["start_chara"].astype(int)
    cb["end_chara"]   = cb["end_chara"].astype(int)
    return cb


# =============================================================================
# Step 3 — Load fixed-width .txt and extract variables
# =============================================================================

def load_dta_input(path: Path) -> pd.DataFrame:
    """
    Load a .dta input file, converting all columns to strings for
    consistent bad-value pattern matching.
    """
    df = pd.read_stata(str(path), convert_categoricals=False)
    # Convert everything to string for recode detection,
    # preserving NaN as the string "nan" temporarily
    for col in df.columns:
        df[col] = df[col].astype(str).str.strip()
        # Stata missing values read as "." — treat as already missing
        df[col] = df[col].replace({".", "", "nan"}, None)
    return df


def rename_dta_columns(df: pd.DataFrame, cb: pd.DataFrame) -> pd.DataFrame:
    """
    Rename columns in a .dta DataFrame using the codebook.
    Matches on var_num: the .dta is expected to have columns named
    V1, V2, V3… (standard ICPSR convention). The codebook's var_num
    column provides the number; var_name provides the new name.

    Columns not found in the codebook are left as-is.
    """
    if "var_num" not in cb.columns:
        return df   # nothing to match on

    rename_map = {}
    for _, row in cb.iterrows():
        num  = str(row.get("var_num", "")).strip()
        name = str(row.get("var_name", "")).strip()
        if num and name and name.lower() not in ("nan", "none", ""):
            old_col = f"V{num}"
            if old_col in df.columns:
                rename_map[old_col] = name

    if rename_map:
        df = df.rename(columns=rename_map)
    return df


def detect_card_id_position(lines: list[str], n_cards: int) -> int | None:
    """
    Find the character position (0-based) that serves as the card identifier.
    The correct position has exactly n_cards unique values, each appearing
    the same number of times (i.e. lines split evenly across cards).
    Returns the position index, or None if no such position is found
    (indicating a wide-format file with no card identifier).
    """
    from collections import Counter
    n_lines = len(lines)
    min_len  = min((len(l) for l in lines), default=0)

    for pos in range(min(min_len, 12)):
        vals = Counter(l[pos].upper() for l in lines)
        if len(vals) != n_cards:
            continue
        counts = list(vals.values())
        if len(set(counts)) == 1:   # all cards have the same number of lines
            return pos
    return None


def load_txt(path: Path, n_cards: int) -> tuple[dict[str, list[str]], bool]:
    """
    Read the fixed-width .txt file and determine its format.

    Interleaved format (most years):
      One character position encodes the card label. One line per
      respondent per card. Returns { card_label_upper: [lines] }.

    Wide format (1955 and earlier):
      One line per respondent with all cards' variables concatenated.
      Returns { "_ALL": [all lines] }.

    Also returns a boolean: True if wide format, False if interleaved.
    """
    raw_lines = []
    with open(path, "r") as f:
        for line in f:
            line = line.rstrip("\n")
            if line:
                raw_lines.append(line)

    card_pos = detect_card_id_position(raw_lines, n_cards)

    if card_pos is None:
        return {"_ALL": raw_lines}, True

    by_card: dict[str, list[str]] = {}
    for line in raw_lines:
        if len(line) > card_pos:
            card = line[card_pos].upper()
            by_card.setdefault(card, []).append(line)
    return by_card, False


def extract_variables(lines: list[str], cb: pd.DataFrame) -> tuple[pd.DataFrame, dict]:
    """
    Slice each variable out of the fixed-width lines using codebook positions.
    Also returns a lookup dict { var_name: codebook_row } for the log.
    """
    data            = {}
    codebook_row_of = {}

    for _, row in cb.iterrows():
        s         = row["start_chara"] - 1
        e         = row["end_chara"]
        var       = row["var_name"]
        data[var] = [line[s:e].strip() for line in lines]
        codebook_row_of[var] = int(row["codebook_row"])

    return pd.DataFrame(data), codebook_row_of


# =============================================================================
# Step 4 — Recode bad values, log every substitution
# =============================================================================

def recode_bad_values(
    df: pd.DataFrame,
    card_label: str,
    survey_year: int,
    codebook_row_of: dict,
) -> tuple[pd.DataFrame, list[dict]]:
    """
    For each bad cell:
      - Determine the Stata missing code (sysmiss or .a–.z)
      - Write None (sysmiss) or the sentinel integer (extended missing)
      - Log the substitution including the resolved missing code

    Log columns:
        year, card, var_name, codebook_row,
        raw_value, pattern, missing_code, n_occurrences, txt_line_numbers
    """
    df      = df.copy()
    records = []

    for col in df.columns:
        # Find all bad cells and which pattern each matched
        pattern_of = df[col].apply(lambda v: match_bad_pattern(str(v)))
        bad_mask   = pattern_of.notna()
        if not bad_mask.any():
            continue

        cb_row = codebook_row_of.get(col, "")

        for raw_val, group in df.loc[bad_mask, col].groupby(df.loc[bad_mask, col]):
            pattern_name = pattern_of[group.index[0]]
            missing_code = resolve_missing_code(col, raw_val, pattern_name)
            records.append({
                "year":             survey_year,
                "card":             card_label,
                "var_name":         col,
                "codebook_row":     cb_row,
                "raw_value":        raw_val,
                "pattern":          pattern_name,
                "missing_code":     missing_code if missing_code else ".",
                "n_occurrences":    len(group),
                "txt_line_numbers": ",".join(str(i + 1) for i in group.index),
            })

            # Write sentinel int for extended missing, None for sysmiss
            if missing_code and missing_code != ".":
                sentinel = _SENTINEL[missing_code]
                df.loc[group.index, col] = sentinel
            else:
                df.loc[group.index, col] = None

    return df, records


# =============================================================================
# Step 5 — Coerce columns to numeric where safe
# =============================================================================

def coerce_numeric(df: pd.DataFrame) -> pd.DataFrame:
    for col in df.columns:
        converted   = pd.to_numeric(df[col], errors="coerce")
        spurious_na = converted.isna() & ~df[col].isna()
        if not spurious_na.any():
            df[col] = converted
    return df


# =============================================================================
# Step 6 — Write .dta
# =============================================================================

def compress_numeric(df: pd.DataFrame) -> pd.DataFrame:
    """
    Downcast numeric columns to their smallest safe type, mirroring
    Stata's -compress- command:
      - Float64 → float32 where no precision is lost
      - Int64   → smallest int type that holds the range (int8 → int64)
    """
    for col in df.select_dtypes(include="number").columns:
        col_data = df[col].dropna()
        if col_data.empty:
            continue
        if pd.api.types.is_float_dtype(df[col]):
            df[col] = pd.to_numeric(df[col], downcast="float")
        elif pd.api.types.is_integer_dtype(df[col]):
            df[col] = pd.to_numeric(df[col], downcast="integer")
    return df


def write_dta(df: pd.DataFrame, out_path: Path, label: str = "") -> None:
    out_path.parent.mkdir(parents=True, exist_ok=True)
    df = df.copy()
    df.columns = [str(c)[:32] for c in df.columns]

    # Drop all-null columns — to_stata cannot export them
    all_null = [c for c in df.columns if df[c].isna().all()]
    if all_null:
        df = df.drop(columns=all_null)

    # Compress numeric columns to smallest safe type
    df = compress_numeric(df)

    # Identify string columns and fill NaN with ""
    str_cols = df.select_dtypes(include="object").columns.tolist()
    df[str_cols] = df[str_cols].fillna("")

    # Only use strL for strings that genuinely exceed Stata's 244-char str limit.
    # Short columns (all values ≤ 244 chars) are left as regular str# — much
    # more compact than strL for the 1-2 character codes typical in SCF data.
    long_str_cols = [
        c for c in str_cols
        if df[c].str.len().max() > 244
    ]

    df.to_stata(
        str(out_path),
        write_index=False,
        version=118,
        data_label=label[:80],
        convert_strl=long_str_cols,
    )


# =============================================================================
# Step 7 — Generate Stata do-file for extended missing codes
# =============================================================================

_NA_LABEL_PATTERN = re.compile(
    r"\b(n\.?a\.?|not\s+ascertained|not\s+applicable|inapplicable|"
    r"question\s+not\s+asked|no\s+entry|blank|filler|not\s+used|"
    r"inap\.?|not\s+asked)\b",
    re.IGNORECASE,
)

# Matches codebook range annotations like "0101-0199" or "1000-1999" —
# these describe value ranges in the codebook text but never appear
# literally in the data, so no substitution is needed.
_RANGE_VALUE_PATTERN = re.compile(r"^\d+-\d+$")


def _codebook_special_substitutions(cb: pd.DataFrame) -> dict[str, dict[str, str]]:
    """
    For each variable in the codebook, find values that contain '-' or '&'
    AND represent substantive (non-N.A.) responses, and return a mapping of
    {var_name: {raw_value: clean_value}}.

    Values whose paired label indicates N.A. / not ascertained / not applicable
    are excluded — those will be wiped to missing by the blanket sweep instead.

    clean_value replaces '-' with 'N' and '&' with 'P' so that legitimate
    punch-card zone codes are preserved as clean alphanumeric strings.
    """
    val_cols   = [c for c in cb.columns if re.match(r"^value_\d+$", c)]
    label_cols = [c for c in cb.columns if re.match(r"^label_\d+$", c)]
    # Map value_N → label_N by index number
    val_to_label = {}
    for vc in val_cols:
        n = vc.split("_")[1]
        lc = f"label_{n}"
        if lc in label_cols:
            val_to_label[vc] = lc

    result: dict[str, dict[str, str]] = {}
    for _, row in cb.iterrows():
        var = str(row.get("var_name", "")).strip()
        if not var or var.lower() in ("nan", "none", ""):
            continue
        for vc in val_cols:
            raw = str(row.get(vc, "")).strip()
            if raw.lower() in ("nan", "none", ""):
                continue
            if "-" not in raw and "&" not in raw:
                continue
            # Skip numeric range annotations (e.g. "0101-0199") — these
            # describe value ranges in the codebook but never appear literally
            # in the data.
            if _RANGE_VALUE_PATTERN.match(raw):
                continue
            # Skip free-text notes — actual punch-card codes are always short
            # (≤8 chars) and contain no spaces or parentheses.
            if len(raw) > 8 or " " in raw or "(" in raw:
                continue
            # Skip values already handled by the Python pipeline's bad-value
            # patterns (e.g. &000, -000, X000) — those are recoded to missing
            # before the .dta is written, so Stata substitution is a no-op.
            if match_bad_pattern(raw) is not None:
                continue
            # Check paired label — skip if it signals N.A./missing
            label = str(row.get(val_to_label.get(vc, ""), "") or "").strip()
            if _NA_LABEL_PATTERN.search(label):
                continue
            clean = raw.replace("-", "N").replace("&", "P")
            result.setdefault(var, {})[raw] = clean
    return result


def generate_do_file(
    all_records: list[dict],
    do_path: Path,
    year: int,
    card_labels: list[str],
    card_paths: dict | None = None,
) -> None:
    """
    Write a Stata do-file that, for every card:
      1. Cleans punch-card artifact characters ('-' and '&').
         - Years 1947-1951: blanket replacement (all occurrences → missing).
         - Years 1952+: codebook-driven substitution. Legitimate codebook
           values have '-' replaced with 'N' and '&' with 'P'; any remaining
           occurrences (not in the codebook) are then wiped to missing.
      2. Applies extended missing code recodes via mvdecode (if any).
      3. Runs compress to shrink storage types as far as possible.
      4. Saves the .dta in place.
    """
    # Collect extended missing recodes: card → var → { sentinel: code }
    ext_by_card: dict[str, dict[str, dict[int, str]]] = {}
    for r in all_records:
        code = r["missing_code"]
        if code == ".":
            continue
        card     = r["card"]
        var      = r["var_name"]
        sentinel = _SENTINEL[code]
        ext_by_card.setdefault(card, {}).setdefault(var, {})[sentinel] = code

    # Blanket dash/ampersand cleaning is safe for 1947-1951 only.
    # From 1952 onward these characters appear as legitimate codebook codes
    # (e.g. "3-" = "Very old", "1&" = "Other low-priced cars") and must be
    # handled on a per-variable basis rather than wiped indiscriminately.
    apply_clean_strings = year <= 1951

    lines = [
        f"* Post-processing do-file for SCF {year}",
        f"* Generated by pipeline.py — do not edit by hand",
        f"* Applies string cleaning, extended missing codes (if any), compresses, and saves",
        f"* each card's .dta. Run from the folder containing the .dta files.",
        "",
    ]

    if apply_clean_strings:
        lines += [
            f"* ── Cleaning macro ───────────────────────────────",
            f"* Recode any string value containing \"-\" or \"&\" to missing (\"\").",
            f"* These characters are punch-card artifacts: standalone dashes indicate",
            f"* N/A or inapplicable fields; embedded dashes and ampersands represent",
            f"* partially-punched or zone-punched columns with no valid codebook code.",
            f"* Applied for survey years 1947-1951 only; later years require",
            f"* per-variable handling as \"-\" and \"&\" appear as legitimate codes.",
            f"capture program drop clean_strings",
            f"program define clean_strings",
            f"    foreach var of varlist * {{",
            f"        capture confirm string variable `var'",
            f"        if !_rc {{",
            f"            replace `var' = \"\" if regexm(`var', \"[-&]\") & !inlist(`var', \"-\", \"&\")",
            f"        }}",
            f"    }}",
            f"end",
            "",
        ]

    for card in card_labels:
        dta_name = f"card{card}_{year}.dta"
        lines += [
            f"* ── Card {card} ──────────────────────────────────────",
            f'use "{dta_name}", clear',
        ]

        if apply_clean_strings:
            lines.append("clean_strings")
        elif card_paths is not None:
            lines += [
                f"* Wipe - and & values (punch-card artifacts) to missing, excluding lone - and &",
                f"foreach var of varlist * {{",
                f"    capture confirm string variable `var'",
                f"    if !_rc {{",
                f'        replace `var\' = "" if regexm(`var\', "[-&]") & !inlist(`var\', "-", "&")',
                f"    }}",
                f"}}",
            ]

        lines.append("")

        # mvdecode for any extended missing codes on this card
        if card in ext_by_card:
            for var in sorted(ext_by_card[card].keys()):
                sentinel_map = ext_by_card[card][var]
                mv_parts = " \\ ".join(
                    f"{sentinel}={code}"
                    for sentinel, code in sorted(sentinel_map.items())
                )
                lines.append(f"mvdecode {var}, mv({mv_parts})")
            lines.append("")

        lines += [
            "compress",
            f'save "{dta_name}", replace',
            "",
        ]

    do_path.write_text("\n".join(lines), encoding="utf-8")


# =============================================================================
# Cross-card conditional splits
# =============================================================================

def apply_cross_card_splits(
    df: pd.DataFrame,
    card_label: str,
    card_lines: list[str],
    completed_cards: dict[str, pd.DataFrame],
) -> pd.DataFrame:
    """
    For each split defined in CROSS_CARD_SPLITS for this card:
      - Read the raw character from the defined position for every row
      - Look up each row's value of split_var in the already-processed split_card
      - Assign the raw character to output_var for all rows (same value regardless
        of group — groups share the same physical column, just interpreted differently)
      - Set output_var to NaN for rows whose split_var value isn't in any group

    The groups are informational for the user; the actual numeric interpretation
    of the values is handled by Stata value labels (not this pipeline). What the
    pipeline does is ensure the right rows are populated vs. set to NaN.
    """
    if card_label not in CROSS_CARD_SPLITS:
        return df

    df = df.copy()

    for split in CROSS_CARD_SPLITS[card_label]:
        output_var = split["output_var"]
        position   = split["position"]
        split_card = split["split_card"]
        split_var  = split["split_var"]
        groups     = split["groups"]

        if split_card not in completed_cards:
            print(f"  Warning: split_card '{split_card}' not yet processed — "
                  f"skipping split for '{output_var}'")
            continue

        split_df = completed_cards[split_card]
        if split_var not in split_df.columns:
            print(f"  Warning: '{split_var}' not found in card {split_card} — "
                  f"skipping split for '{output_var}'")
            continue

        # Extract the raw character at the given position from each line
        s = position - 1  # 1-based → 0-based
        raw_values = pd.Series(
            [line[s:s+1].strip() if len(line) > s else "" for line in card_lines],
            dtype=str,
        )

        # Build set of all valid split_var values across all groups
        all_valid = {str(v) for group in groups for v in group["values"]}

        # Look up split_var for each row (split_df and df share the same row order)
        split_vals = split_df[split_var].astype(str).reset_index(drop=True)

        # Assign: rows whose split_var is in any group get the raw value;
        # all others get NaN
        in_any_group = split_vals.isin(all_valid)
        result = raw_values.copy()
        result[~in_any_group] = None

        df[output_var] = result.values

        n_a = in_any_group.sum()
        n_null = (~in_any_group).sum()
        group_summary = ", ".join(
            f"{g['label']}: {split_vals.isin([str(v) for v in g['values']]).sum()}"
            for g in groups
        )
        print(f"  Split    : '{output_var}' at pos {position} "
              f"({group_summary}, {n_null} NaN)")

    return df


# =============================================================================
# Per-card processing
# =============================================================================

def process_card(
    card_label: str,
    lines: dict[str, list[str]],
    is_wide: bool,
    cfg: dict,
    completed_cards: dict[str, pd.DataFrame] | None = None,
) -> tuple[pd.DataFrame, list[dict]]:

    paths = cfg["card_paths"][card_label]
    year  = cfg["survey_year"]

    print(f"\n── Card {card_label} ──────────────────────────────────────")

    cb = load_codebook(paths["codebook"])
    print(f"  Codebook : {len(cb)} variables")

    # Wide format: all cards share the same lines
    # Interleaved format: each card has its own lines keyed by label
    card_lines = lines["_ALL"] if is_wide else lines.get(card_label.upper(), [])
    df, codebook_row_of = extract_variables(card_lines, cb)
    print(f"  Rows     : {len(df):,}")

    df["survey_yr"] = str(year)

    # Apply cross-card conditional splits before recoding
    if completed_cards is not None:
        df = apply_cross_card_splits(df, card_label, card_lines, completed_cards)

    df, records = recode_bad_values(df, card_label, year, codebook_row_of)
    n_total = sum(r["n_occurrences"] for r in records)
    if records:
        n_vars = len({r["var_name"] for r in records})
        n_ext  = sum(1 for r in records if r["missing_code"] != ".")
        print(f"  Recoded  : {n_total:,} cell(s) "
              f"({len(records)} distinct bad value(s) across {n_vars} variable(s)"
              + (f", {n_ext} with extended missing codes" if n_ext else "") + ")")
    else:
        print(f"  Recoded  : none")

    df = coerce_numeric(df)

    if df.empty:
        print(f"  Output   : skipped (no rows)")
    else:
        write_dta(df, paths["output"], label=f"SCF {year} Card {card_label}")
        print(f"  Output   : {paths['output'].name}")

    return df, records


# =============================================================================
# Main
# =============================================================================

def main() -> None:
    base_dir = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else Path.cwd()

    try:
        cfg = discover(base_dir)
    except (FileNotFoundError, ValueError) as e:
        print(f"ERROR: {e}", file=sys.stderr)
        sys.exit(1)

    year   = cfg["survey_year"]
    labels = cfg["card_labels"]

    if year in _YEAR_PRESETS:
        preset = _YEAR_PRESETS[year]
        if "CROSS_CARD_SPLITS" in preset:
            CROSS_CARD_SPLITS.clear()
            CROSS_CARD_SPLITS.update(preset["CROSS_CARD_SPLITS"])
        if "MISSING_CODES" in preset:
            MISSING_CODES.update(preset["MISSING_CODES"])
        if "MISSING_CODE_OVERRIDES" in preset:
            MISSING_CODE_OVERRIDES.update(preset["MISSING_CODE_OVERRIDES"])

    print(f"Survey year : {year}")
    print(f"Dataset     : {cfg['dataset_path'].name}")
    print(f"Cards found : {', '.join(labels)}")

    all_records:     list[dict]              = []
    completed_cards: dict[str, pd.DataFrame]  = {}

    if cfg["dataset_type"] == "dta":
        # ── .dta input path ──────────────────────────────────────────────────
        print(f"Format      : pre-built .dta (rename + recode only)")
        raw_df = load_dta_input(cfg["dataset_path"])
        print(f"Rows loaded : {len(raw_df):,}  Columns: {len(raw_df.columns)}")

        for label in labels:
            paths = cfg["card_paths"][label]
            print(f"\n── Card {label} ──────────────────────────────────────")
            cb = load_codebook(paths["codebook"])
            print(f"  Codebook : {len(cb)} variables")

            # Rename V1/V2/… columns using codebook var_num → var_name
            df = rename_dta_columns(raw_df.copy(), cb)

            # Keep only columns that appear in this card's codebook
            keep = [c for c in cb["var_name"].tolist() if c in df.columns]
            df   = df[keep].copy()
            print(f"  Columns  : {len(df.columns)} matched from codebook")

            df["survey_yr"] = str(year)
            codebook_row_of = dict(zip(cb["var_name"], cb["codebook_row"]))

            df, records = recode_bad_values(df, label, year, codebook_row_of)
            n_total = sum(r["n_occurrences"] for r in records)
            if records:
                n_vars = len({r["var_name"] for r in records})
                print(f"  Recoded  : {n_total:,} cell(s) "
                      f"({len(records)} distinct bad value(s) across {n_vars} variable(s))")
            else:
                print(f"  Recoded  : none")

            df = coerce_numeric(df)
            if df.empty:
                print(f"  Output   : skipped (no rows)")
            else:
                write_dta(df, paths["output"], label=f"SCF {year} Card {label}")
                print(f"  Output   : {paths['output'].name}")

            completed_cards[label] = df
            all_records.extend(records)

    else:
        # ── .txt input path ───────────────────────────────────────────────────
        lines, is_wide = load_txt(cfg["dataset_path"], n_cards=len(labels))
        total = sum(len(v) for v in lines.values())
        fmt = "wide (one row per respondent)" if is_wide else "interleaved (one row per respondent per card)"
        print(f"Lines loaded: {total:,} — {fmt}")

        for label in labels:
            df, records = process_card(label, lines, is_wide, cfg, completed_cards)
            completed_cards[label] = df
            all_records.extend(records)

    # ── Recode log ───────────────────────────────────────────────────────────
    print("\n── Recode log ──────────────────────────────────────────")
    if all_records:
        log_df = (
            pd.DataFrame(all_records, columns=[
                "year", "card", "var_name", "codebook_row",
                "raw_value", "pattern", "missing_code",
                "n_occurrences", "txt_line_numbers",
            ])
            .sort_values(["card", "var_name", "raw_value"])
        )
        log_df.to_csv(cfg["log_output"], index=False)
        print(f"  {len(log_df):,} entries → {cfg['log_output'].name}")
    else:
        print("  No recodes to log.")

    # ── Post-processing do-file (compress + extended missing codes) ─────────
    print("\n── Post-processing do-file ─────────────────────────────")
    n_ext = sum(1 for r in all_records if r["missing_code"] != ".")
    generate_do_file(all_records, cfg["do_output"], year, card_labels=labels, card_paths=cfg["card_paths"])
    ext_note = f", {n_ext} extended missing recode(s)" if n_ext else ""
    print(f"  compress + save for {len(labels)} card(s){ext_note} → {cfg['do_output'].name}")

    print("\nDone.")


if __name__ == "__main__":
    main()
