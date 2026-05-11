/*
head_of_su_marital_harmonize.do
================================
Harmonizes head_of_su and marital_status across SCF survey years 1947–1977.
Modeled on gender_harmonize.do.

Reads:
  - Harmonization/SCF_demographic_basic_info.xlsx  (value recode mappings)
  - Per-year .dta files                            (source data)
  - Harmonization/harmonized.dta                   (to merge results into)

Outputs:
  - Harmonization/SCF_head_of_su.dta
  - Harmonization/SCF_marital_status.dta
  - Harmonization/harmonized.dta    (updated with head_of_su, marital_status)

Extended missing codes:
  .  = system missing (blank/absent raw value)
  .a = not ascertained or not applicable
  .b = not asked (marital_status not collected in 1947–1949)
  .c = nonsensical code (raw value present but no codebook entry)

Notes:
  - marital_status 1947–1949: not collected; all observations set to .b.
  - 1950–1959: marital_status encoded as length-of-marriage bins
    (0 = not married; 1–7/8 = years-married bins). Mapped per Excel sheet.
  - source_var = "SKIP" means the variable name is not yet confirmed;
    those years produce empty output and a warning. Fill in the TODO entries
    below and replace "SKIP" with the correct variable name.
*/

global BASE "/Users/elysestsauver/Documents/SCF Work/SCF Work Public"
global HARM "$BASE/Harmonization"

// ============================================================
// SOURCE VARIABLE CONFIGS
// source_var = ""     → not collected this year (→ .b for all obs)
// source_var = "SKIP" → variable not yet identified (year skipped with warning)
// id_var     = ""     → use 0-based row index as case_id
// filter_col = ""     → no row filter applied
// ============================================================

// ---------- head_of_su ----------
clear
input int year str30 dta_path str30 source_var str20 id_var str20 filter_col float filter_val str10 cardname
  1947  "Pipeline1947/card1_1947.dta"  "individual_head_of_unit"  "id"               "card_number_check"  1  "card1"
  1948  "Pipeline1948/card1_1948.dta"  "individual_head_of_unit"  "id"               "card_number_check"  1  "card1"
  1949  "Pipeline1949/card1_1949.dta"  "individual_head_of_unit"  "id"               "card_number_check"  1  "card1"
  1950  "Pipeline1950/card1_1950.dta"  "r_head_of_unit"           "id"               ""                   .  "card1"
  1951  "Pipeline1951/card1_1951.dta"  "var_8"                    "id"               ""                   .  "card1"
  1952  "Pipeline1952/card4_1952.dta"  "var_8"                    "var_3"            ""                   .  "card4"
  1953  "Pipeline1953/card1_1953.dta"  "var_10"                   "id"               ""                   .  "card1"
  1954  "Pipeline1954/card1_1954.dta"  "head_spndng_unit"         "id"               ""                   .  "card1"
  1955  "Pipeline1955/card1_1955.dta"  "var_15"                   ""                 ""                   .  "card1"
  1956  "Pipeline1956/card1_1956.dta"  "var_13"                   "var_3"            ""                   .  "card1"
  1957  "Pipeline1957/card1_1957.dta"  "var_11"                   "var_1"            ""                   .  "card1"
  1958  "Pipeline1958/card1_1958.dta"  "spndng_unit_head"         "id"               ""                   .  "card1"
  1959  "Pipeline1959/card1_1959.dta"  "spending_unit_head"       "interview_number" ""                   .  "card1"
  1960  "Pipeline1960/SCF_1960.dta"    "V15"                      "V2"               ""                   .  "SCF"
  1961  "Pipeline1961/SCF_1961.dta"    "V63"                      "V2"               ""                   .  "SCF"
  1962  "Pipeline1962/SCF_1962.dta"    "v72"                      "v2"               ""                   .  "SCF"
  1963  "Pipeline1963/SCF_1963.dta"    "v61"                      "v2"               ""                   .  "SCF"
  1964  "Pipeline1964/SCF_1964.dta"    "V69"                      "V2"               ""                   .  "SCF"
  1965  "Pipeline1965/SCF_1965.dta"    "V279"                     "V3"               ""                   .  "SCF"
  1966  "Pipeline1966/SCF_1966.dta"    "V131"                     ""                 ""                   .  "SCF"
  1967  "Pipeline1967/SCF_1967.dta"    "V24"                      ""                 ""                   .  "SCF"
  1968  "Pipeline1968/SCF_1968.dta"    "V24"                      ""                 ""                   .  "SCF"
  1969  "Pipeline1969/SCF_1969.dta"    "V31"                      ""                 ""                   .  "SCF"
  1970  "Pipeline1970/SCF_1970.dta"    "V22"                      ""                 ""                   .  "SCF"
  1971  "Pipeline1971/SCF_1971.dta"    "V22"                      ""                 ""                   .  "SCF"
  1977  "Pipeline1977/SCF_1977.dta"    "V949"                     "V1"               ""                   .  "SCF"
end
save "$HARM/_temp_config_head_of_su.dta", replace

// ---------- marital_status ----------
clear
input int year str30 dta_path str30 source_var str20 id_var str20 filter_col float filter_val str10 cardname
  1947  "Pipeline1947/card1_1947.dta"  ""             "id"               "card_number_check"  1  "card1"
  1948  "Pipeline1948/card1_1948.dta"  ""             "id"               "card_number_check"  1  "card1"
  1949  "Pipeline1949/card1_1949.dta"  ""             "id"               "card_number_check"  1  "card1"
  1950  "Pipeline1950/card1_1950.dta"  "marriage_lngth"   "id"           ""                   .  "card1"
  1951  "Pipeline1951/card1_1951.dta"  "var_13"             "id"           ""                   .  "card1"
  1952  "Pipeline1952/card1_1952.dta"  "var_11"             "id"           ""                   .  "card1"
  1953  "Pipeline1953/card1_1953.dta"  "var_18"             "id"           ""                   .  "card1"
  1954  "Pipeline1954/card1_1954.dta"  "marrge_lngth"     "id"           ""                   .  "card1"
  1955  "Pipeline1955/card9_1955.dta"  "var_17"            ""             ""                   .  "card9"
  1956  "Pipeline1956/card1_1956.dta"  "var_33"             "var_3"        ""                   .  "card1"
  1957  "Pipeline1957/card1_1957.dta"  "var_31"             "var_1"        ""                   .  "card1"
  1958  "Pipeline1958/card1_1958.dta"  "marriage_lngth"   "id"           ""                   .  "card1"
  1959  "Pipeline1959/card1_1959.dta"  "married_years"    "interview_number" ""               .  "card1"
  1960  "Pipeline1960/SCF_1960.dta"    "V22"              "V2"           ""                   .  "SCF"
  1961  "Pipeline1961/SCF_1961.dta"    "V77"             "V2"           ""                   .  "SCF"
  1962  "Pipeline1962/SCF_1962.dta"    "v89"             "v2"           ""                   .  "SCF"
  1963  "Pipeline1963/SCF_1963.dta"    "v70"             "v2"           ""                   .  "SCF"
  1964  "Pipeline1964/SCF_1964.dta"    "V80"              "V2"           ""                   .  "SCF"
  1965  "Pipeline1965/SCF_1965.dta"    "V290"             "V3"           ""                   .  "SCF"
  1966  "Pipeline1966/SCF_1966.dta"    "V20"              ""             ""                   .  "SCF"
  1967  "Pipeline1967/SCF_1967.dta"    "V36"             ""             ""                   .  "SCF"
  1968  "Pipeline1968/SCF_1968.dta"    "V46"             ""             ""                   .  "SCF"
  1969  "Pipeline1969/SCF_1969.dta"    "V39"             ""             ""                   .  "SCF"
  1970  "Pipeline1970/SCF_1970.dta"    "V30"             ""             ""                   .  "SCF"
  1971  "Pipeline1971/SCF_1971.dta"    "V30"             ""             ""                   .  "SCF"
  1977  "Pipeline1977/SCF_1977.dta"    "V950"             "V1"           ""                   .  "SCF"
end
save "$HARM/_temp_config_marital_status.dta", replace

// ============================================================
// PROCESS EACH VARIABLE
// ============================================================
foreach vname in head_of_su marital_status {

    if "`vname'" == "head_of_su" {
        local sheet  "head_of_su_long"
        local outvar "head_of_su"
        local na_val 5    // val0=5 → .a (not ascertained)
    }
    else {
        local sheet  "marital_status_long"
        local outvar "marital_status"
        local na_val 3    // val0=3 → .a (DK/NA)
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

        // Years with SKIP source var: write empty file and warn
        if "`svar'" == "SKIP" {
            di as error "WARNING: Year `yr' (`outvar') — source variable not identified, skipping"
            clear
            set obs 0
            gen int    year     = .
            gen str30  case_id  = ""
            gen double `outvar' = .
            gen str30  raw_src  = ""
            gen str80  label0   = ""
            gen str10  card     = ""
            gen str30  var_name = ""
            save "$HARM/_temp_year_`vname'_`yr'.dta", replace
            continue
        }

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

        gen int  year     = `yr'
        gen str  card     = "`cname'"
        gen str  var_name = "`svar'"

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
use "$HARM/SCF_head_of_su.dta", clear
keep year case_id head_of_su
save "$HARM/_temp_head_of_su_merge.dta", replace

use "$HARM/SCF_marital_status.dta", clear
keep year case_id marital_status
save "$HARM/_temp_marital_status_merge.dta", replace

use "$HARM/harmonized.dta", clear
capture drop head_of_su marital_status

merge 1:1 year case_id using "$HARM/_temp_head_of_su_merge.dta", ///
    keep(master match) nogenerate
merge 1:1 year case_id using "$HARM/_temp_marital_status_merge.dta", ///
    keep(master match) nogenerate

save "$HARM/harmonized.dta", replace
di "Updated harmonized.dta — `=_N' rows"

// ============================================================
// MISSINGNESS SUMMARY
// ============================================================
di ""
di "Variable          Sample            N_obs   Missing   % Missing"
di "----------------  ----------------  ------  -------   ---------"

foreach outvar in head_of_su marital_status {
    use "$HARM/SCF_`outvar'.dta", clear
    gen byte any_miss  = missing(`outvar')
    gen byte confirmed = (var_name != "SKIP" & var_name != "")

    foreach subset in overall confirmed yr1947 yr1955 {
        if "`subset'" == "overall"    local cond "1"
        if "`subset'" == "confirmed"  local cond "confirmed == 1"
        if "`subset'" == "yr1947"     local cond "year == 1947"
        if "`subset'" == "yr1955"     local cond "year == 1955"

        quietly count if `cond'
        local n = r(N)
        if `n' == 0 continue
        quietly count if `cond' & any_miss
        local m = r(N)
        local pct : display %5.1f 100*`m'/`n'

        if "`subset'" == "overall"    local label "Overall"
        if "`subset'" == "confirmed"  local label "Confirmed yrs only"
        if "`subset'" == "yr1947"     local label "1947 only"
        if "`subset'" == "yr1955"     local label "1955 only"

        di %-18s "`outvar'" "  " %-18s "`label'" "  " %6.0f `n' "  " %7.0f `m' "   " %5.1f `=100*`m'/`n'' "%"
    }
    di ""
}

// ============================================================
// CLEAN UP TEMP FILES
// ============================================================
capture erase "$HARM/_temp_config_head_of_su.dta"
capture erase "$HARM/_temp_config_marital_status.dta"
capture erase "$HARM/_temp_mapping.dta"
capture erase "$HARM/_temp_lookup.dta"
capture erase "$HARM/_temp_head_of_su_merge.dta"
capture erase "$HARM/_temp_marital_status_merge.dta"
forvalues i = 1/`obs' {
    foreach vname in head_of_su marital_status {
        capture erase "$HARM/_temp_year_`vname'_`yr_`i''.dta"
    }
}

di "Done — head_of_su_marital_harmonize complete."
