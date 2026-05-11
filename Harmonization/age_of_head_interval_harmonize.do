/*
age_of_head_interval_harmonize.do
==================================
Stata translation of harmonize_age_interval.py.

Reads:
  - Harmonization/SCF_demographic_basic_info.xlsx  (value recode mappings)
  - Per-year .dta files                            (source data)

Outputs:
  - Harmonization/SCF_age_of_head_interval.dta
  - Harmonization/harmonized.dta

Extended missing codes:
  .  = system missing (true missing / unrecognized raw value)
  .a = not ascertained
  .b = not asked
  .c = available in coarse version only
*/

global BASE "/Users/elysestsauver/Documents/SCF Work/SCF Work Public"
global HARM "$BASE/Harmonization"

// ============================================================
// SOURCE VARIABLE CONFIG
// year | dta_path | source_var | id_var | filter_col | filter_val | card
// id_var = ""  → use 0-based row index as case_id
// filter_col = "" → no row filter applied
// ============================================================
clear
input int year str30 dta_path str20 source_var str20 id_var str20 filter_col float filter_val str10 cardname
  1947  "Pipeline1947/card1_1947.dta"  "agehead"          "id"            "card_number_check"  1   "card1"
  1948  "Pipeline1948/card1_1948.dta"  "agehead"          "id"            "card_number_check"  1   "card1"
  1949  "Pipeline1949/card1_1949.dta"  "agehead"          "id"            "card_number_check"  1   "card1"
  1950  "Pipeline1950/card1_1950.dta"  "age_head"         "id"            ""                   .   "card1"
  1951  "Pipeline1951/card1_1951.dta"  "agehead"          "id"            ""                   .   "card1"
  1952  "Pipeline1952/card1_1952.dta"  "var_12"           "id"            ""                   .   "card1"
  1953  "Pipeline1953/card1_1953.dta"  "var_19"           "id"            ""                   .   "card1"
  1954  "Pipeline1954/card1_1954.dta"  "spndng_unit_age"  "id"            ""                   .   "card1"
  1955  "Pipeline1955/card9_1955.dta"  "var_18"           ""              ""                   .   "card9"
  1956  "Pipeline1956/card1_1956.dta"  "var_34"           "var_3"         ""                   .   "card1"
  1957  "Pipeline1957/card1_1957.dta"  "var_32"           "var_1"         ""                   .   "card1"
  1958  "Pipeline1958/card1_1958.dta"  "head_su_age"      "id"            ""                   .   "card1"
  1959  "Pipeline1959/card1_1959.dta"  "age_head"         "interview_number" ""               .   "card1"
  1960  "Pipeline1960/SCF_1960.dta"    "V14"              "V2"            ""                   .   "SCF"
  1961  "Pipeline1961/SCF_1961.dta"    "V62"              "V2"            ""                   .   "SCF"
  1962  "Pipeline1962/SCF_1962.dta"    "v71"              "v2"            ""                   .   "SCF"
  1963  "Pipeline1963/SCF_1963.dta"    "v185"             "v2"            ""                   .   "SCF"
  1964  "Pipeline1964/SCF_1964.dta"    "V66"              "V2"            ""                   .   "SCF"
  1965  "Pipeline1965/SCF_1965.dta"    "V49"              "V3"            ""                   .   "SCF"
  1966  "Pipeline1966/SCF_1966.dta"    "V34"              ""              ""                   .   "SCF"
  1967  "Pipeline1967/SCF_1967.dta"    "V53"              ""              ""                   .   "SCF"
  1968  "Pipeline1968/SCF_1968.dta"    "V60"              ""              ""                   .   "SCF"
  1969  "Pipeline1969/SCF_1969.dta"    "V48"              ""              ""                   .   "SCF"
  1970  "Pipeline1970/SCF_1970.dta"    "V343"             ""              ""                   .   "SCF"
  1971  "Pipeline1971/SCF_1971.dta"    "V285"             ""              ""                   .   "SCF"
  1977  "Pipeline1977/SCF_1977.dta"    "V952"             "V1"            ""                   .   "SCF"
end

local obs = _N
forvalues i = 1/`obs' {
    local yr_`i'    = year[`i']
    local path_`i'  = dta_path[`i']
    local svar_`i'  = source_var[`i']
    local idvar_`i' = id_var[`i']
    local fcol_`i'  = filter_col[`i']
    local fval_`i'  = filter_val[`i']
    local card_`i'  = cardname[`i']
}

// ============================================================
// BUILD MAPPING LOOKUP FROM EXCEL
// allstring avoids type-detection issues with mixed numeric/string columns
// ============================================================
import excel using "$HARM/SCF_demographic_basic_info.xlsx", ///
    sheet("age_of_head_interval_long") firstrow allstring clear
save "$HARM/_temp_mapping.dta", replace

// ============================================================
// PER-YEAR PROCESSING
// ============================================================
forvalues i = 1/`obs' {
    local yr    = `yr_`i''
    local path  = "`path_`i''"
    local svar  = "`svar_`i''"
    local idvar = "`idvar_`i''"
    local fcol  = "`fcol_`i''"
    local fval  = `fval_`i''
    local cname = "`card_`i''"

    // ---- Build coarse and fine lookup tables for this year ----
    use "$HARM/_temp_mapping.dta", clear
    keep var_type val0 label0 value_`yr'
    rename value_`yr' raw_var
    drop if raw_var == ""

    // Normalize raw_var: "1.0" → "1", "25.0" → "25"; leave "-", "&", "X" as-is
    replace raw_var = string(real(raw_var)) ///
        if real(raw_var) != . & mod(real(raw_var), 1) == 0
    replace raw_var = strtrim(raw_var)
    replace var_type = strlower(strtrim(var_type))

    // Create numeric harmonized value from val0
    //   .a = not ascertained (X), .b = not asked (7), .c = available in coarse only (8)
    gen double harmonized = .
    replace harmonized = .a if strtrim(val0) == "X"
    replace harmonized = .b if strtrim(val0) == "7"
    replace harmonized = .c if strtrim(val0) == "8"
    replace harmonized = real(val0) if harmonized == .

    // ---- Coarse lookup ----
    preserve
        keep if var_type == "coarse"
        keep raw_var harmonized label0
        rename raw_var age_raw
        rename harmonized age_of_head_interval_coarse
        rename label0     label_coarse
        duplicates drop age_raw, force
        save "$HARM/_temp_lookup_coarse.dta", replace
    restore

    // ---- Fine lookup ----
    keep if var_type == "fine"
    keep raw_var harmonized label0
    rename raw_var age_raw
    rename harmonized age_of_head_interval_fine
    rename label0     label_fine
    duplicates drop age_raw, force
    save "$HARM/_temp_lookup_fine.dta", replace

    // ---- Load source data ----
    use "$BASE/`path'", clear

    if "`fcol'" != "" {
        keep if `fcol' == `fval'
    }

    // case_id: use id variable if specified, otherwise 0-based row index
    if "`idvar'" != "" {
        tostring `idvar', gen(case_id) force
        replace case_id = string(real(case_id)) ///
            if real(case_id) != . & mod(real(case_id), 1) == 0
    }
    else {
        gen case_id = string(_n - 1)
    }

    // Keep only what we need, then normalize the source var to a string age_raw
    keep case_id `svar'
    capture confirm string variable `svar'
    if _rc != 0 {
        tostring `svar', replace force
    }
    rename `svar' age_raw
    replace age_raw = string(real(age_raw)) ///
        if real(age_raw) != . & mod(real(age_raw), 1) == 0
    replace age_raw = strtrim(age_raw)
    replace age_raw = "" if age_raw == "."
    gen int year     = `yr'
    gen str card     = "`cname'"
    gen str var_name = "`svar'"

    // ---- Merge coarse then fine ----
    merge m:1 age_raw using "$HARM/_temp_lookup_coarse.dta", keep(master match) nogenerate
    merge m:1 age_raw using "$HARM/_temp_lookup_fine.dta",   keep(master match) nogenerate

    // ---- 1955: fuzzy recode for unmatched observations ----
    // For values not in the lookup, find the largest bin anchor ≤ the raw value.
    // Special cases: raw 65–89 or first digit 7/8 → 65+ bin; first digit 9 → 99.
    if `yr' == 1955 {
        destring age_raw, gen(raw_num) force

        preserve
            use "$HARM/_temp_lookup_coarse.dta", clear
            destring age_raw, gen(n) force
            drop if missing(n)
            gen dig_key = substr(age_raw, 1, 1)
            bysort dig_key (n): keep if _n == 1
            keep dig_key age_raw
            rename age_raw first_dig_ref
            save "$HARM/_temp_dig.dta", replace
        restore

        gen ref_raw_var = ""
        replace ref_raw_var = "65" if age_of_head_interval_coarse == . & ///
            ((raw_num >= 65 & raw_num <= 89) | inlist(substr(age_raw, 1, 1), "7", "8"))
        replace ref_raw_var = "99" if age_of_head_interval_coarse == . & ///
            substr(age_raw, 1, 1) == "9" & ref_raw_var == ""
        gen dig_key = substr(age_raw, 1, 1) ///
            if age_of_head_interval_coarse == . & ref_raw_var == ""
        merge m:1 dig_key using "$HARM/_temp_dig.dta", keep(master match) nogenerate
        replace ref_raw_var = first_dig_ref if ref_raw_var == "" & first_dig_ref != ""
        drop dig_key first_dig_ref
        erase "$HARM/_temp_dig.dta"

        foreach g in coarse fine {
            preserve
                use "$HARM/_temp_lookup_`g'.dta", clear
                rename age_raw                  ref_raw_var
                rename age_of_head_interval_`g' age_ref
                rename label_`g'                label_ref
                save "$HARM/_temp_ref_`g'.dta", replace
            restore
            merge m:1 ref_raw_var using "$HARM/_temp_ref_`g'.dta", keep(master match) nogenerate
            replace age_of_head_interval_`g' = age_ref ///
                if age_of_head_interval_`g' == . & !missing(age_ref)
            replace label_`g' = label_ref ///
                if (label_`g' == "" | label_`g' == ".") & label_ref != "" & label_ref != "."
            drop age_ref label_ref
            erase "$HARM/_temp_ref_`g'.dta"
        }

        drop ref_raw_var raw_num
    }

    // ---- 1947: fine gets .c (available in coarse only) when coarse is a valid bin ----
    if `yr' == 1947 {
        replace age_of_head_interval_fine = .c ///
            if age_of_head_interval_fine == . ///
            & !missing(age_of_head_interval_coarse) ///
            & age_of_head_interval_coarse != .a ///
            & age_of_head_interval_coarse != .b ///
            & age_of_head_interval_coarse != .c
    }

    // ---- 1977: interval bracket not asked — override all observations to .b ----
    if `yr' == 1977 {
        replace age_of_head_interval_coarse = .b
        replace age_of_head_interval_fine   = .b
        replace label_coarse = "Not asked"
        replace label_fine   = "Not asked"
    }

    // ---- Fill sentinel labels where blank ----
    foreach g in coarse fine {
        replace label_`g' = "Not ascertained" ///
            if age_of_head_interval_`g' == .a & (label_`g' == "" | label_`g' == ".")
        replace label_`g' = "Not asked" ///
            if age_of_head_interval_`g' == .b & (label_`g' == "" | label_`g' == ".")
        replace label_`g' = "Available in coarse only" ///
            if age_of_head_interval_`g' == .c & (label_`g' == "" | label_`g' == ".")
        replace label_`g' = "" if label_`g' == "."
    }


    order year case_id card var_name age_raw ///
          age_of_head_interval_coarse label_coarse ///
          age_of_head_interval_fine   label_fine

    save "$HARM/_temp_year_`yr'.dta", replace
}

// ============================================================
// STACK ALL YEARS AND SAVE
// ============================================================
use "$HARM/_temp_year_`yr_1'.dta", clear
forvalues i = 2/`obs' {
    append using "$HARM/_temp_year_`yr_`i''.dta"
}

label variable year                              "Survey year"
label variable case_id                           "Respondent ID"
label variable card                              "Source card/file"
label variable var_name                          "Source variable name"
label variable age_raw                           "Age of head (raw source value)"
label variable age_of_head_interval_coarse       "Age of head (harmonized interval, coarse)"
label variable label_coarse "Label for coarse bin"
label variable age_of_head_interval_fine         "Age of head (harmonized interval, fine)"
label variable label_fine   "Label for fine bin"

save "$HARM/SCF_age_of_head_interval.dta", replace
di "Saved SCF_age_of_head_interval.dta — `=_N' rows"

// ============================================================
// SAVE harmonized.dta (year + case_id + interval vars only)
// ============================================================
keep year case_id age_of_head_interval_coarse age_of_head_interval_fine
bysort year: gen row_n = _n - 1
save "$HARM/harmonized.dta", replace
di "Saved harmonized.dta"

// ============================================================
// CLEAN UP TEMP FILES
// ============================================================
erase "$HARM/_temp_mapping.dta"
erase "$HARM/_temp_lookup_coarse.dta"
erase "$HARM/_temp_lookup_fine.dta"
forvalues i = 1/`obs' {
    erase "$HARM/_temp_year_`yr_`i''.dta"
}

di "Done — age_of_head_interval_harmonize complete."
