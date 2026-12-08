# NCVS Help-Seeking Analysis

## Overview

This project analyzes patterns in victim help-seeking using the Russian Crime Victimization Survey (RCVS). It compares two complementary outcomes:

- **Police reporting** - whether a victim reports a crime to the police.
- **Non-police help-seeking** - whether a victim obtains help from another source.

The analysis produces publication-ready figures describing the joint typology of help-seeking behavior and differences in the factors associated with each channel.

## Research outputs

The scripts generate:

- **Figure 1:** A joint typology of police reporting and non-police help-seeking.
- **Figure 2:** A forest plot comparing adjusted odds ratios for police reporting and non-police help-seeking.

Both PNG and PDF versions are written to the configured output directory.

## Repository files

- `Viz.md` - R script used to generate the research figures.
- `create_research_figures.R` - R script used to generate the research figures.
- `README.md` - Project documentation.

## Requirements

- R
- R package: `ggplot2`

Install the plotting package in R with:

```r
install.packages("ggplot2")
```

## Usage

The script expects two R variables to be defined before execution:

- `data_dir` - directory containing the analysis CSV files.
- `out_dir` - directory where generated figures will be saved.

Run the script from R with:

```r
data_dir <- "path/to/analysis-results"
out_dir <- "path/to/output"
source("create_research_figures.R")
```

## Expected input files

- `03_rq1_joint_typology.csv`
- `07_rq2_all_logit_ORs.csv`

The scripts read these files from `data_dir`.

## Output

The script writes:

- `Figure1_joint_typology.png`
- `Figure1_joint_typology.pdf`
- `Figure2_channel_divergence.png`
- `Figure2_channel_divergence.pdf`
