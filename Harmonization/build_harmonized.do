/*
build_harmonized.do
====================
Merges any number of harmonized source files into harmonized.dta.

Usage:
    do build_harmonized.do "file1.dta" "file2.dta" [...]

Each input file must contain 'year' and 'case_id' columns.
Auxiliary columns (age_raw, card, var_name, question, row_n, *_label)
are dropped automatically; everything else is kept and merged.

Output:
    Harmonization/harmonized.dta

Note: extended missing codes (.a .b .c) are preserved natively in Stata.
*/

global HARM "/Users/elysestsauver/Documents/SCF Work/SCF Work Public/Harmonization"

// ---- Parse arguments ----
local nfiles = 0
local i = 1
while "``i''" != "" {
    local nfiles = `i'
    local file_`i' = "``i''"
    local i = `i' + 1
}

if `nfiles' == 0 {
    di as error "Usage: do build_harmonized.do file1.dta file2.dta ..."
    exit 198
}

// ---- Auxiliary columns to drop from each input ----
local drop_exact age_raw card var_name question row_n

// ---- Load and clean first file ----
use "$HARM/`file_1'", clear

foreach col of local drop_exact {
    capture drop `col'
}
capture ds *_label
if !_rc capture drop `r(varlist)'

di "  `file_1': `=_N' rows"

// ---- Merge in remaining files ----
forvalues i = 2/`nfiles' {
    preserve
        use "$HARM/`file_`i''", clear

        foreach col of local drop_exact {
            capture drop `col'
        }
        capture ds *_label
        if !_rc capture drop `r(varlist)'

        di "  `file_`i'': `=_N' rows"
        save "$HARM/_temp_merge_`i'.dta", replace
    restore

    merge 1:1 year case_id using "$HARM/_temp_merge_`i'.dta", nogenerate
    erase "$HARM/_temp_merge_`i'.dta"
}

save "$HARM/harmonized.dta", replace
di ""
di "Saved harmonized.dta — `=_N' rows"
ds year case_id, not
di "Harmonized variables: `r(varlist)'"
