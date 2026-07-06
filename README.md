# Mortality Trends by Age and Cause

This repository turns the mortality-analysis section of my `ECON 491 Decision Making` coursework into a public-facing R project. It studies how mortality rates changed between 1992 and 2015 across age groups, sex, and cause-of-death categories using population-weighted aggregation.

## Research Question

Which causes of death increased or decreased over time, and how did those trends differ by age group and sex?

## Why This Project Matters

- Focuses on a policy-relevant public-health question instead of generic classroom prompts.
- Uses weighted aggregation to collapse subgroup mortality rates across education classes.
- Shows how to reshape panel-style data into a clean analysis dataset for plotting.
- Packages the work as a reproducible GitHub project with scripts, outputs, and a narrative report.

## Key Findings

- Total mortality generally declines over the sample window, especially in older age groups.
- The `Poisonings / suicide / liver disease` category rises in many younger and midlife groups even when overall mortality falls.
- For ages `30-34`, the highlighted category shows the clearest increase for both men and women.
- Trend strength differs substantially by age, so small-multiple views are more informative than a single aggregate chart.

## Project Highlights

- Builds a weighted mortality summary by `year`, `age`, and `sex`.
- Produces a tidy long-format analysis table for cause-specific trend visualization.
- Curates four portfolio-ready charts instead of keeping every assignment-era plot.
- Separates data preparation, figure generation, and reporting into reusable R scripts.

## Repository Structure

```text
mortality-trends-by-age-and-cause/
├── README.md
├── .gitignore
├── LICENSE
├── data/
│   ├── mortality_by_age_ed_sex.csv
│   └── README.md
├── scripts/
│   ├── utils.R
│   ├── prepare_mortality_data.R
│   ├── make_figures.R
│   └── run_analysis.R
├── report/
│   └── mortality_trends_report.Rmd
└── outputs/
    ├── figures/
    └── tables/
```

## Data

The source file used in this project is:

`data/mortality_by_age_ed_sex.csv`

Each row represents a year, education class, age group, and sex combination. The analysis collapses across `edclass` using `tpop` as the weight.

Additional notes are in [data/README.md](data/README.md).

## Methods

The workflow:

1. Reads the mortality source file from `data/`.
2. Aggregates cause-specific mortality rates by `year`, `age`, and `sex` using `tpop` weights.
3. Reshapes the results into long format for visualization.
4. Compares overall mortality with cause-specific movement over time.
5. Highlights the rise in `Poisonings / suicide / liver disease` relative to other causes.

## Main Figures

### Total mortality by age and sex

![Total mortality by age and sex](outputs/figures/total_mortality_by_age_and_sex.png)

### Cause trends for ages 30-34

![Cause trends for ages 30-34](outputs/figures/age_30_34_cause_trends.png)

### Highlighted cause across age groups

![Highlighted cause across age groups](outputs/figures/highlighted_cause_small_multiples.png)

### Change summary for ages 30-34

![Change summary for ages 30-34](outputs/figures/age_30_34_change_dotplot.png)

## How To Reproduce

1. Install the required R packages: `dplyr`, `ggplot2`, `readr`, `scales`, `tidyr`, `forcats`, `rmarkdown`, and `knitr`.
2. From the project root, run `Rscript scripts/run_analysis.R`.
3. Review the generated figures in `outputs/figures/`.
4. Open the rendered report in `report/mortality_trends_report.html`.

## Limitations

- The analysis is descriptive and does not make causal claims.
- The data is already aggregated before it enters this repository.
- Cause labels and variable definitions inherit the structure of the original coursework file.

## License

This project is shared under the MIT License.

## Portfolio Context

This repository is adapted from coursework originally developed in `econ491_2/Assignment_03.Rmd`. I kept the strongest empirical section, removed the decision-theory assignment framing, and rebuilt the analysis as a cleaner public GitHub project.
