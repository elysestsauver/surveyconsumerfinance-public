global HARM "/Users/elysestsauver/Documents/SCF Work/SCF Work Public/Harmonization"

// ============================================================
// INTERVAL COUNTS (coarse + fine)
// ============================================================
use "$HARM/SCF_age_of_head_interval.dta", clear
local N = _N
di "Total obs (interval): `N'"

foreach g in coarse fine {
    di ""
    di "=== age_of_head_interval_`g' ==="
    count if !missing(age_of_head_interval_`g')
    local valid = r(N)
    local pct_valid = round(100 * `valid' / `N', 0.01)
    di "  Valid:              `valid' (`pct_valid'%)"

    count if age_of_head_interval_`g' == .
    local sys = r(N)
    count if age_of_head_interval_`g' == .a
    local na = r(N)
    count if age_of_head_interval_`g' == .b
    local nb = r(N)
    count if age_of_head_interval_`g' == .c
    local nc = r(N)
    count if missing(age_of_head_interval_`g')
    local tot_miss = r(N)

    local pct_sys = round(100 * `sys' / `N', 0.01)
    local pct_na  = round(100 * `na'  / `N', 0.01)
    local pct_nb  = round(100 * `nb'  / `N', 0.01)
    local pct_nc  = round(100 * `nc'  / `N', 0.01)
    local pct_tot = round(100 * `tot_miss' / `N', 0.01)

    di "  . (true missing):  `sys' (`pct_sys'%)"
    di "  .a (not asc.):     `na' (`pct_na'%)"
    di "  .b (not asked):    `nb' (`pct_nb'%)"
    di "  .c (coarse only):  `nc' (`pct_nc'%)"
    di "  Total missing:     `tot_miss' (`pct_tot'%)"
}

// Which years contribute to . (true missing) for coarse?
di ""
di "=== Years with . (true missing) in coarse ==="
bysort year: egen sys_coarse = total(age_of_head_interval_coarse == .)
bysort year: keep if _n == 1
keep if sys_coarse > 0
list year sys_coarse, noobs clean

// ============================================================
// CONTINUOUS COUNTS
// ============================================================
use "$HARM/SCF_age_of_head_continuous.dta", clear
local N2 = _N
di ""
di "=== age_of_head_continuous ==="
di "Total obs (continuous, 1960–1977 only): `N2'"
count if !missing(age_of_head_continuous)
local valid2 = r(N)
local pct_v2 = round(100 * `valid2' / `N2', 0.01)
di "  Valid:              `valid2' (`pct_v2'%)"
count if age_of_head_continuous == .
local sys2 = r(N)
local pct_s2 = round(100 * `sys2' / `N2', 0.01)
di "  . (system missing): `sys2' (`pct_s2'%)"

// Which years have . in continuous?
di ""
di "=== Years with . in continuous ==="
bysort year: egen sys_cont = total(missing(age_of_head_continuous))
bysort year: keep if _n == 1
keep if sys_cont > 0
list year sys_cont, noobs clean
