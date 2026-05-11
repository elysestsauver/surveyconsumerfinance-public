/*
gender_harmonize.do
====================
Harmonizes gender_of_head and gender_of_r across SCF survey years 1947–1977.
Modeled on education_of_head_harmonize.do.

Reads:
  - Harmonization/SCF_demographic_basic_info.xlsx  (value recode mappings)
  - Per-year .dta files                            (source data)
  - Harmonization/harmonized.dta                   (to merge results into)

Outputs:
  - Harmonization/SCF_gender_of_head.dta
  - Harmonization/SCF_gender_of_r.dta
  - Harmonization/harmonized.dta    (updated with gender_of_head, gender_of_r)

Extended missing codes:
  .  = system missing (blank/absent raw value)
  .a = not ascertained or not applicable
  .b = not asked (gender_of_head not collected in 1947)
  .c = nonsensical code (raw value present but no codebook entry)

Notes:
  - 1947: gender_of_head not collected; all observations set to .b.
  - 1955: V293 (var_21) and V294 (var_22) on card9 are sparsely populated
    in the raw data — most observations will be system missing.
  - 1964–1971: source variables are best-fit candidates identified from
    value-distribution matching (see comments in config).
*/

global BASE "/Users/elysestsauver/Documents/SCF Work/SCF Work Public"
global HARM "$BASE/Harmonization"

// ============================================================
// SOURCE VARIABLE CONFIGS
// source_var = "" → not collected this year (→ .b for all obs)
// id_var     = "" → use 0-based row index as case_id
// filter_col = "" → no row filter applied
// ============================================================

// ---------- gender_of_head ----------
clear
input int year str30 dta_path str20 source_var str20 id_var str20 filter_col float filter_val str10 cardname
  1947  "Pipeline1947/card1_1947.dta"  ""             "id"               "card_number_check"  1  "card1"
  1948  "Pipeline1948/card1_1948.dta"  "h_gender"     "id"               "card_number_check"  1  "card1"
  1949  "Pipeline1949/card1_1949.dta"  "h_gender"     "id"               "card_number_check"  1  "card1"
  1950  "Pipeline1950/card1_1950.dta"  "head_gnder"   "id"               ""                   .  "card1"
  1951  "Pipeline1951/card1_1951.dta"  "var_14"       "id"               ""                   .  "card1"
  1952  "Pipeline1952/card1_1952.dta"  "var_14"       "id"               ""                   .  "card1"
  1953  "Pipeline1953/card1_1953.dta"  "var_21"       "id"               ""                   .  "card1"
  1954  "Pipeline1954/card1_1954.dta"  "head_sex"     "id"               ""                   .  "card1"
  1955  "Pipeline1955/card9_1955.dta"  "var_21"       ""                 ""                   .  "card9"
  1956  "Pipeline1956/card1_1956.dta"  "var_37"       "var_3"            ""                   .  "card1"
  1957  "Pipeline1957/card1_1957.dta"  "var_35"       "var_1"            ""                   .  "card1"
  1958  "Pipeline1958/card1_1958.dta"  "head_su_sex"  "id"               ""                   .  "card1"
  1959  "Pipeline1959/card1_1959.dta"  "sex_head"     "interview_number" ""                   .  "card1"
  1960  "Pipeline1960/SCF_1960.dta"    "V27"          "V2"               ""                   .  "SCF"
  1961  "Pipeline1961/SCF_1961.dta"    "V60"          "V2"               ""                   .  "SCF"
  1962  "Pipeline1962/SCF_1962.dta"    "v69"          "v2"               ""                   .  "SCF"
  1963  "Pipeline1963/SCF_1963.dta"    "v54"          "v2"               ""                   .  "SCF"
  1964  "Pipeline1964/SCF_1964.dta"    "V64"          "V2"               ""                   .  "SCF"
  1965  "Pipeline1965/SCF_1965.dta"    "V276"         "V3"               ""                   .  "SCF"
  1966  "Pipeline1966/SCF_1966.dta"    "V16"          ""                 ""                   .  "SCF"
  1967  "Pipeline1967/SCF_1967.dta"    "V21"          ""                 ""                   .  "SCF"
  1968  "Pipeline1968/SCF_1968.dta"    "V21"          ""                 ""                   .  "SCF"
  1969  "Pipeline1969/SCF_1969.dta"    "V28"          ""                 ""                   .  "SCF"
  1970  "Pipeline1970/SCF_1970.dta"    "V19"          ""                 ""                   .  "SCF"
  1971  "Pipeline1971/SCF_1971.dta"    "V19"          ""                 ""                   .  "SCF"
  1977  "Pipeline1977/SCF_1977.dta"    "V951"         "V1"               ""                   .  "SCF"
end
save "$HARM/_temp_config_head.dta", replace

// ---------- gender_of_r ----------

clear
input int year str30 dta_path str20 source_var str20 id_var str20 filter_col float filter_val str10 cardname
  1947  "Pipeline1947/card1_1947.dta"  "r_gender"       "id"               "card_number_check"  1  "card1"
  1948  "Pipeline1948/card1_1948.dta"  "r_gender"       "id"               "card_number_check"  1  "card1"
  1949  "Pipeline1949/card1_1949.dta"  "r_gender"       "id"               "card_number_check"  1  "card1"
  1950  "Pipeline1950/card1_1950.dta"  "r_gender"       "id"               ""                   .  "card1"
  1951  "Pipeline1951/card1_1951.dta"  "r_gender"       "id"               ""                   .  "card1"
  1952  "Pipeline1952/card1_1952.dta"  "var_15"         "id"               ""                   .  "card1"
  1953  "Pipeline1953/card1_1953.dta"  "var_22"         "id"               ""                   .  "card1"
  1954  "Pipeline1954/card1_1954.dta"  "respnt_sex"     "id"               ""                   .  "card1"
  1955  "Pipeline1955/card9_1955.dta"  "var_22"         ""                 ""                   .  "card9"
  1956  "Pipeline1956/card1_1956.dta"  "var_38"         "var_3"            ""                   .  "card1"
  1957  "Pipeline1957/card1_1957.dta"  "var_36"         "var_1"            ""                   .  "card1"
  1958  "Pipeline1958/card1_1958.dta"  "respdnt_sex"    "id"               ""                   .  "card1"
  1959  "Pipeline1959/card1_1959.dta"  "sex_respondent" "interview_number" ""                   .  "card1"
  1960  "Pipeline1960/SCF_1960.dta"    "V28"            "V2"               ""                   .  "SCF"
  1961  "Pipeline1961/SCF_1961.dta"    "V64"            "V2"               ""                   .  "SCF"
  1962  "Pipeline1962/SCF_1962.dta"    "v73"            "v2"               ""                   .  "SCF"
  1963  "Pipeline1963/SCF_1963.dta"    "v60"            "v2"               ""                   .  "SCF"
  1964  "Pipeline1964/SCF_1964.dta"    "V70"            "V2"               ""                   .  "SCF"
  1965  "Pipeline1965/SCF_1965.dta"    "V280"           "V3"               ""                   .  "SCF"
  1966  "Pipeline1966/SCF_1966.dta"    "V132"           ""                 ""                   .  "SCF"
  1967  "Pipeline1967/SCF_1967.dta"    "V25"            ""                 ""                   .  "SCF"
  1968  "Pipeline1968/SCF_1968.dta"    "V25"            ""                 ""                   .  "SCF"
  1969  "Pipeline1969/SCF_1969.dta"    "V32"            ""                 ""                   .  "SCF"
  1970  "Pipeline1970/SCF_1970.dta"    "V23"            ""                 ""                   .  "SCF"
  1971  "Pipeline1971/SCF_1971.dta"    "V23"            ""                 ""                   .  "SCF"
  1977  "Pipeline1977/SCF_1977.dta"    "V959"           "V1"               ""                   .  "SCF"
end
save "$HARM/_temp_config_r.dta", replace

// ============================================================
// PROCESS EACH VARIABLE
// ============================================================
foreach vname in head r {

    if "`vname'" == "head" {
        local sheet  "gender_of_head_long"
        local outvar "gender_of_head"
        local na_val 3      // val0=3 → .a (not ascertained/not applicable)
    }
    else {
        local sheet  "gender_of_r_long"
        local outvar "gender_of_r"
        local na_val 4      // val0=4 → .a (not ascertained)
    }

    // ---- Load config ----
    use "$HARM/_temp_config_`vname'.dta", clear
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

    // ---- Load mapping from Excel ----
    import excel using "$HARM/SCF_demographic_basic_info.xlsx", ///
        sheet("`sheet'") firstrow allstring clear
    capture drop note     // gender_of_head_long has a note column; r does not
    save "$HARM/_temp_mapping.dta", replace

    // ---- Per-year processing ----
    forvalues i = 1/`obs' {
        local yr    = `yr_`i''
        local path  = "`path_`i''"
        local svar  = "`svar_`i''"
        local idvar = "`idvar_`i''"
        local fcol  = "`fcol_`i''"
        local fval  = `fval_`i''
        local cname = "`card_`i''"

        // Build value lookup for this year (only needed when source var exists)
        if "`svar'" != "" {
            use "$HARM/_temp_mapping.dta", clear
            keep val0 label0 value_`yr'
            rename value_`yr' raw_src
            drop if raw_src == ""

            // Normalize: "1.0" → "1"; leave "X", "-", "&" as-is
            replace raw_src = string(real(raw_src)) ///
                if real(raw_src) != . & mod(real(raw_src), 1) == 0
            replace raw_src = strtrim(raw_src)

            gen double harmonized = real(val0)
            replace harmonized = .a if harmonized == `na_val'

            duplicates drop raw_src, force
            save "$HARM/_temp_lookup.dta", replace
        }

        // Load source data
        use "$BASE/`path'", clear
        if "`fcol'" != "" {
            keep if `fcol' == `fval'
        }

        // Generate case_id
        if "`idvar'" != "" {
            tostring `idvar', gen(case_id) force
            replace case_id = string(real(case_id)) ///
                if real(case_id) != . & mod(real(case_id), 1) == 0
        }
        else {
            gen case_id = string(_n - 1)
        }

        // Process source variable
        if "`svar'" == "" {
            // Variable not collected this year → .b for all obs
            keep case_id
            gen double `outvar' = .b
            gen str    raw_src  = ""
            gen str    label0   = "Not asked"
        }
        else {
            keep case_id `svar'
            capture confirm string variable `svar'
            if _rc != 0 {
                tostring `svar', replace force
            }
            rename `svar' raw_src
            replace raw_src = string(real(raw_src)) ///
                if real(raw_src) != . & mod(real(raw_src), 1) == 0
            replace raw_src = strtrim(raw_src)
            replace raw_src = "" if raw_src == "."

            merge m:1 raw_src using "$HARM/_temp_lookup.dta", ///
                keep(master match) nogenerate
            rename harmonized `outvar'

            replace label0 = "Not ascertained" ///
                if `outvar' == .a & (label0 == "" | label0 == ".")
            replace label0 = "" if label0 == "."
            replace `outvar' = .c if `outvar' == . & raw_src != ""
            replace label0 = "Nonsensical code" if `outvar' == .c
        }

        gen int year     = `yr'
        gen str card     = "`cname'"
        gen str var_name = "`svar'"

        order year case_id card var_name raw_src `outvar' label0

        save "$HARM/_temp_year_`vname'_`yr'.dta", replace
    }

    // ---- Stack all years ----
    use "$HARM/_temp_year_`vname'_`yr_1'.dta", clear
    forvalues i = 2/`obs' {
        append using "$HARM/_temp_year_`vname'_`yr_`i''.dta"
    }

    label variable year       "Survey year"
    label variable case_id    "Respondent ID"
    label variable card       "Source card/file"
    label variable var_name   "Source variable name"
    label variable raw_src    "Raw source value"
    label variable `outvar'   "`outvar' (harmonized)"
    label variable label0     "Value label"

    save "$HARM/SCF_`outvar'.dta", replace
    di "Saved SCF_`outvar'.dta — `=_N' rows"
    quietly count if !missing(`outvar')
    di "  `r(N)' observations with non-missing `outvar'"
}

// ============================================================
// MERGE INTO harmonized.dta ON (year, case_id)
// ============================================================
use "$HARM/SCF_gender_of_head.dta", clear
keep year case_id gender_of_head
save "$HARM/_temp_head_merge.dta", replace

use "$HARM/SCF_gender_of_r.dta", clear
keep year case_id gender_of_r
save "$HARM/_temp_r_merge.dta", replace

use "$HARM/harmonized.dta", clear
capture drop gender_of_head gender_of_r

merge 1:1 year case_id using "$HARM/_temp_head_merge.dta", ///
    keep(master match) nogenerate
merge 1:1 year case_id using "$HARM/_temp_r_merge.dta", ///
    keep(master match) nogenerate

save "$HARM/harmonized.dta", replace
di "Updated harmonized.dta — `=_N' rows"

// ============================================================
// MISSINGNESS SUMMARY
// ============================================================
di ""
di "Variable         Sample            N_obs   Missing   % Missing"
di "---------------  ----------------  ------  -------   ---------"

foreach outvar in gender_of_head gender_of_r {
    use "$HARM/SCF_`outvar'.dta", clear
    gen byte any_miss = missing(`outvar')

    foreach subset in overall ex_1947_1955 yr1947 yr1955 {
        if "`subset'" == "overall"       local cond "1"
        if "`subset'" == "ex_1947_1955"  local cond "year != 1947 & year != 1955"
        if "`subset'" == "yr1947"        local cond "year == 1947"
        if "`subset'" == "yr1955"        local cond "year == 1955"

        quietly count if `cond'
        local n = r(N)
        quietly count if `cond' & any_miss
        local m = r(N)
        local pct : display %5.1f 100*`m'/`n'

        if "`subset'" == "overall"       local label "Overall"
        if "`subset'" == "ex_1947_1955"  local label "Excl. 1947 & 1955"
        if "`subset'" == "yr1947"        local label "1947 only"
        if "`subset'" == "yr1955"        local label "1955 only"

        di "%-16s  %-16s  %6.0f  %7.0f   %s" "`outvar'" "`label'" `n' `m' "`pct'%"
    }
    di ""
}

// ============================================================
// CLEAN UP TEMP FILES
// ============================================================
erase "$HARM/_temp_config_head.dta"
erase "$HARM/_temp_config_r.dta"
erase "$HARM/_temp_mapping.dta"
erase "$HARM/_temp_lookup.dta"
erase "$HARM/_temp_head_merge.dta"
erase "$HARM/_temp_r_merge.dta"
forvalues i = 1/`obs' {
    foreach vname in head r {
        erase "$HARM/_temp_year_`vname'_`yr_`i''.dta"
    }
}

di "Done — gender_harmonize complete."
