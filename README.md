
# Reproducibility Pipeline

An automated verification system for research analyses done in R.

## What It Does
The pipeline takes a research submission folder, runs its R analysis scripts, and automatically checks whether the outputs match the expected values defined by the submitter. It generates a pass/fail verification report for every figure — eliminating manual checking and creating a documented record of reproducibility.

## How It Works
1. Researcher submits a folder containing R scripts, data files, and a README with expected outputs
2. Run `python run_script.py` and enter the submission folder name
3. The pipeline runs every R script automatically
4. Outputs are compared against expected values
5. A `verification_report.md` is saved with pass/fail results for every metric

## Requirements
- Python 3
- R

## Supported Platforms
- Windows
- Mac

## Project Status
Pilot phase — currently supports numeric output verification for multi-figure submissions.
