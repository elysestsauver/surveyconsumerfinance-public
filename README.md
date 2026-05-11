# Survey of Consumer Finances: Data Cleaning and Harmonization (1947–1977)

This repository tracks the data cleaning and harmonization of restricted-access Survey of Consumer Finance data, courtesy of the University of Michigan, cleaned and harmonized by Elyse St Sauver in conjunction with other researchers at University of California: Irvine. As the data is restricted, it's not included in this public repository, but by downloading the necessary files from the ICPSR website (https://www.icpsr.umich.edu/web/NACDA/series/55) and dropping them into the corresponding year folders, the analysis and resulting dataset will be reproducible. This project is in progress, having so far completed the harmonization of only a handful of variables, but the pipeline infrastructure is fully operational for all survey years 1947–1977.

## Repository Structure

```
├── pipeline.py                  # Python script: raw .txt → per-card .dta files
├── Pipelines/
│   ├── Pipeline1947/
│   │   └── SCF_1947_postprocess.do
│   ├── Pipeline1948/
│   │   └── SCF_1948_postprocess.do
│   │   ...
│   └── Pipeline1977/
│       └── SCF_1977_postprocess.do
└── Harmonization/
    ├── build_harmonized.do
    ├── age_of_head_interval_harmonize.do
    ├── age_of_head_continuous_harmonize.do
    ├── education_of_head_harmonize.do
    ├── gender_harmonize.do
    ├── head_of_su_marital_harmonize.do
    └── final_counts.do
```

## Reproducing the Dataset

### Requirements

- Python 3.9+ with `pandas` and `openpyxl` (`pip install pandas openpyxl`)
- Stata (any recent version)

### Step 1 — Download data from ICPSR

For each survey year you want to process, download the corresponding study from [ICPSR Series 55](https://www.icpsr.umich.edu/web/NACDA/series/55) and place the raw `.txt` data file and the codebook `.xlsx` files into the matching `Pipelines/Pipeline{year}/` folder. The codebook files must follow the naming convention `SCF_{year}_card{label}_codebook.xlsx`.

### Step 2 — Run the Python pipeline

From the repository root, run:

```
python pipeline.py Pipelines/Pipeline{year}
```

This reads the fixed-width `.txt` file, extracts variables according to the codebook, recodes bad values, and writes one `card{label}_{year}.dta` file per card. A recode log (`SCF_{year}_recode_log.csv`) is also written to the year folder.

Year-specific configurations (e.g. the 1958 Card 6 cross-card sample split) are applied automatically.

### Step 3 — Run the Stata postprocessing script

Open Stata, navigate to the year folder, and run:

```stata
do SCF_{year}_postprocess.do
```

This applies string cleaning for punch-card artifacts, converts extended missing sentinels to Stata extended missing codes (`.a`–`.z`), runs `compress`, and saves each card's `.dta` in place.

### Step 4 — Run harmonization scripts

From the `Harmonization/` folder, run the variable-specific scripts in order. To build or update the combined `harmonized.dta`, use `build_harmonized.do` with the output files as arguments.

## Harmonized Variables

| Variable | Script | Notes |
|---|---|---|
| Age of head (interval) | `age_of_head_interval_harmonize.do` | All years 1947–1977 |
| Age of head (continuous) | `age_of_head_continuous_harmonize.do` | 1960 onward only |
| Education of head | `education_of_head_harmonize.do` | Fine breakdown unavailable 1947–1954 |
| Gender of head / respondent | `gender_harmonize.do` | Gender of head not collected in 1947 |
| Head of spending unit | `head_of_su_marital_harmonize.do` | |
| Marital status | `head_of_su_marital_harmonize.do` | Not collected 1947–1949 |

## Missing Value Conventions

Extended missing codes are used throughout to distinguish types of non-response:

| Code | Meaning |
|---|---|
| `.` | System missing (true missing or unrecognized raw value) |
| `.a` | Not ascertained / not applicable |
| `.b` | Not asked (question not included in that survey year) |
| `.c` | Available in coarse form only |
