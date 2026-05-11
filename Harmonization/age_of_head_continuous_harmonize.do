/*
age_of_head_continuous_harmonize.do
=====================================
Stata translation of harmonize_age_continuous.py.

Must be run AFTER age_of_head_interval_harmonize.do,
which creates harmonized.dta.

Reads:
  - Harmonization/SCF_demographic_basic_info.xlsx  (question descriptions)
  - Per-year .dta files                            (source data)
  - Harmonization/harmonized.dta                   (from interval harmonization)

Outputs:
  - Harmonization/SCF_age_of_head_continuous.dta
  - Harmonization/harmonized.dta  (updated with age_of_head_continuous column)

Notes:
  - Continuous age is only available from 1960 onward.
  - Code 99 (not ascertained / N/A) is set to system missing in all years.
  - Top-coded values (e.g. 95, 97, 98) are retained as-is.
*/

global BASE "/Users/elysestsauver/Documents/SCF Work/SCF Work Public"
global HARM "$BASE/Harmonization"

// ============================================================
// SOURCE VARIABLE CONFIG
// year | dta_path | source_var | id_var (empty = use 0-based row index)
// ============================================================
clear
input int year str30 dta_path str20 source_var str20 id_var
  1960  "Pipeline1960/SCF_1960.dta"  "V13"   "V2"
  1961  "Pipeline1961/SCF_1961.dta"  "V61"   "V2"
  1962  "Pipeline1962/SCF_1962.dta"  "v70"   "v2"
  1963  "Pipeline1963/SCF_1963.dta"  "v55"   "v2"
  1964  "Pipeline1964/SCF_1964.dta"  "V65"   "V2"
  1965  "Pipeline1965/SCF_1965.dta"  "V277"  "V3"
  1966  "Pipeline1966/SCF_1966.dta"  "V129"  ""
  1967  "Pipeline1967/SCF_1967.dta"  "V22"   ""
  1968  "Pipeline1968/SCF_1968.dta"  "V22"   ""
  1969  "Pipeline1969/SCF_1969.dta"  "V29"   ""
  1970  "Pipeline1970/SCF_1970.dta"  "V20"   ""
  1971  "Pipeline1971/SCF_1971.dta"  "V20"   ""
  1977  "Pipeline1977/SCF_1977.dta"  "V952"  "V1"
end

local obs = _N
forvalues i = 1/`obs' {
    local yr_`i'    = year[`i']
    local path_`i'  = dta_path[`i']
    local svar_`i'  = source_var[`i']
    local idvar_`i' = id_var[`i']
}

// ============================================================
// LOAD QUESTION DESCRIPTIONS FROM EXCEL
// ============================================================
import excel using "$HARM/SCF_demographic_basic_info.xlsx", ///
    sheet("age_of_head_continuous") firstrow allstring clear
destring year, replace force
keep year question
save "$HARM/_temp_questions.dta", replace

// ============================================================
// PER-YEAR PROCESSING
// ============================================================
forvalues i = 1/`obs' {
    local yr    = `yr_`i''
    local path  = "`path_`i''"
    local svar  = "`svar_`i''"
    local idvar = "`idvar_`i''"

    // Derive card name from path: filename stem minus _YYYY suffix
    local filename = reverse(substr(reverse("`path'"), 1, strpos(reverse("`path'"), "/") - 1))
    local stem     = subinstr("`filename'", ".dta", "", .)
    local cname    = substr("`stem'", 1, length("`stem'") - 5)

    use "$BASE/`path'", clear

    // case_id: use id variable if specified, otherwise 0-based row index
    if "`idvar'" != "" {
        tostring `idvar', gen(case_id) force
        replace case_id = string(real(case_id)) ///
            if real(case_id) != . & mod(real(case_id), 1) == 0
    }
    else {
        gen case_id = string(_n - 1)
    }

    // Normalize age_raw to string, stripping .0 suffix
    tostring `svar', gen(age_raw) force
    replace age_raw = string(real(age_raw)) ///
        if real(age_raw) != . & mod(real(age_raw), 1) == 0
    replace age_raw = strtrim(age_raw)
    replace age_raw = "" if age_raw == "."

    // Harmonized continuous age: numeric; set 99 and blank to system missing
    gen double age_of_head_continuous = real(age_raw)
    replace age_of_head_continuous = . if age_raw == "99" | age_raw == ""

    keep case_id age_raw age_of_head_continuous
    gen int year     = `yr'
    gen str card     = "`cname'"
    gen str var_name = "`svar'"

    save "$HARM/_temp_year_`yr'.dta", replace
}

// ============================================================
// STACK ALL YEARS
// ============================================================
use "$HARM/_temp_year_`yr_1'.dta", clear
forvalues i = 2/`obs' {
    append using "$HARM/_temp_year_`yr_`i''.dta"
}

// Merge in question descriptions
merge m:1 year using "$HARM/_temp_questions.dta", keep(master match) nogenerate
replace question = "" if question == "."

order year case_id card var_name question age_raw age_of_head_continuous

label variable year                   "Survey year"
label variable case_id                "Respondent ID"
label variable card                   "Source card/file"
label variable var_name               "Source variable name"
label variable question               "Survey question description"
label variable age_raw                "Age of head (raw source value)"
label variable age_of_head_continuous "Age of head (harmonized continuous)"

save "$HARM/SCF_age_of_head_continuous.dta", replace
di "Saved SCF_age_of_head_continuous.dta — `=_N' rows"

// ============================================================
// MERGE INTO harmonized.dta ON (year, case_id)
// ============================================================
keep year case_id age_of_head_continuous
save "$HARM/_temp_continuous_merge.dta", replace

use "$HARM/harmonized.dta", clear

// Drop existing column if re-running
capture drop age_of_head_continuous

merge 1:1 year case_id using "$HARM/_temp_continuous_merge.dta", ///
    keep(master match) nogenerate

// ============================================================
// IMPUTE 1977 INTERVAL BINS FROM CONTINUOUS AGE
// SCF_age_of_head_interval.dta retains the original .b coding;
// imputation applies to harmonized.dta only.
//
// Coarse: 1=18-24, 2=25-34, 3=35-44, 4=45-64, 5=65+
// Fine:   1=18-24, 2=25-34, 3=35-44, 4=45-54, 5=55-64, 6=65+
// .a = continuous age missing (99 → not ascertained)
// .  = continuous age < 18 (anomalous for household head)
// ============================================================
foreach g in coarse fine {
    replace age_of_head_interval_`g' = .a ///
        if year == 1977 & missing(age_of_head_continuous)
}

replace age_of_head_interval_coarse = 1 if year == 1977 & inrange(age_of_head_continuous, 18, 24)
replace age_of_head_interval_coarse = 2 if year == 1977 & inrange(age_of_head_continuous, 25, 34)
replace age_of_head_interval_coarse = 3 if year == 1977 & inrange(age_of_head_continuous, 35, 44)
replace age_of_head_interval_coarse = 4 if year == 1977 & inrange(age_of_head_continuous, 45, 64)
replace age_of_head_interval_coarse = 5 if year == 1977 & age_of_head_continuous >= 65 & !missing(age_of_head_continuous)

replace age_of_head_interval_fine = 1 if year == 1977 & inrange(age_of_head_continuous, 18, 24)
replace age_of_head_interval_fine = 2 if year == 1977 & inrange(age_of_head_continuous, 25, 34)
replace age_of_head_interval_fine = 3 if year == 1977 & inrange(age_of_head_continuous, 35, 44)
replace age_of_head_interval_fine = 4 if year == 1977 & inrange(age_of_head_continuous, 45, 54)
replace age_of_head_interval_fine = 5 if year == 1977 & inrange(age_of_head_continuous, 55, 64)
replace age_of_head_interval_fine = 6 if year == 1977 & age_of_head_continuous >= 65 & !missing(age_of_head_continuous)

// Residual .b in 1977 = continuous age < 18 (anomalous): set to system missing
foreach g in coarse fine {
    replace age_of_head_interval_`g' = . ///
        if year == 1977 & age_of_head_interval_`g' == .b
}

save "$HARM/harmonized.dta", replace
di "Updated harmonized.dta — `=_N' rows, `=age_of_head_continuous[_n]' ..."
quietly count if !missing(age_of_head_continuous)
di "  `r(N)' observations with continuous age"

// ============================================================
// CLEAN UP TEMP FILES
// ============================================================
erase "$HARM/_temp_questions.dta"
erase "$HARM/_temp_continuous_merge.dta"
forvalues i = 1/`obs' {
    erase "$HARM/_temp_year_`yr_`i''.dta"
}

di "Done — age_of_head_continuous_harmonize complete."
