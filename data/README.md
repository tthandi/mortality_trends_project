# Data Notes

The analysis expects a source file at:

`data/mortality_by_age_ed_sex.csv`

This repository currently includes that file because it was already available in the local coursework workspace used to build the portfolio project.

The input data contains:

- `year`
- `edclass`
- `age`
- `sex`
- `mortrate_other`
- `mortrate_h`
- `mortrate_c`
- `mortrate_cd`
- `mortrate_d`
- `mortrate_a`
- `mortrate_resp`
- `mortrate_t`
- `tpop`

Interpretation notes:

- `tpop` is used as the population weight when collapsing across education groups.
- `sex` is coded as `1 = Male` and `2 = Female`.
- `mortrate_d` is labeled in this repo as `Poisonings / Suicide / Liver Disease`, following the original coursework.

If you publish this repository publicly, it is worth double-checking the redistribution terms for the source data and replacing the bundled CSV with acquisition instructions if needed.
