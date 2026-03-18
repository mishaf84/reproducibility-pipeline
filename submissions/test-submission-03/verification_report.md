# Verification Report: test-submission-03
Generated: 2026-03-06 14:03:22
Total figures processed: 3

---
## Figure 1 - figure1_analysis.R
**Data file:** clinical_trial.csv

### Output Checks
| Metric | Expected | Actual | Status |
|--------|----------|--------|--------|
| placebo_mean_age | 58.83 | 58.83 | PASS |
| placebo_mean_severity | 6.78 | 6.78 | PASS |
| placebo_n_male | 15.0 | 15.0 | PASS |
| treatment_1_mean_age | 59.63 | 59.63 | PASS |
| treatment_1_mean_severity | 6.73 | 6.73 | PASS |
| treatment_1_n_male | 16.0 | 16.0 | PASS |
| treatment_2_mean_age | 54.67 | 54.67 | PASS |
| treatment_2_mean_severity | 6.48 | 6.48 | PASS |
| treatment_2_n_male | 11.0 | 11.0 | PASS |
| treatment_1+2_mean_age | 54.1 | 54.1 | PASS |
| treatment_1+2_mean_severity | 6.52 | 6.52 | PASS |
| treatment_1+2_n_male | 10.0 | 10.0 | PASS |

---
## Figure 2 - figure2_analysis.R
**Data file:** clinical_trial.csv

### Output Checks
| Metric | Expected | Actual | Status |
|--------|----------|--------|--------|
| placebo_crp_change | -1.21 | -1.21 | PASS |
| placebo_il6_change | -1.06 | -1.06 | PASS |
| placebo_tnfa_change | -1.46 | -1.46 | PASS |
| treatment_1_crp_change | -14.16 | -14.16 | PASS |
| treatment_1_il6_change | -8.45 | -8.45 | PASS |
| treatment_1_tnfa_change | -7.14 | -7.14 | PASS |
| treatment_2_crp_change | -9.87 | -9.87 | PASS |
| treatment_2_il6_change | -7.88 | -7.88 | PASS |
| treatment_2_tnfa_change | -5.76 | -5.76 | PASS |
| treatment_1+2_crp_change | -22.75 | -22.75 | PASS |
| treatment_1+2_il6_change | -15.09 | -15.09 | PASS |
| treatment_1+2_tnfa_change | -12.95 | -12.95 | PASS |
| manova_significant | 1.0 | 1.0 | PASS |
| crp_change_significant | 1.0 | 1.0 | PASS |
| il6_change_significant | 1.0 | 1.0 | PASS |
| tnfa_change_significant | 1.0 | 1.0 | PASS |

---
## Figure 3 - figure3_analysis.R
**Data file:** clinical_trial.csv

### Script Errors
| Line | Error Message |
|------|---------------|
| unknown | Warning message: | In mean.default(data$response_rate) : | argument is not numeric or logical: returning NA |

### Output Checks
| Metric | Expected | Actual | Status |
|--------|----------|--------|--------|
| placebo_crp_change_ci_lo | -2.55 | -2.55 | PASS |
| placebo_crp_change_ci_hi | 0.13 | 0.13 | PASS |
| placebo_il6_change_ci_lo | -2.29 | -2.29 | PASS |
| placebo_il6_change_ci_hi | 0.16 | 0.16 | PASS |
| placebo_tnfa_change_ci_lo | -2.39 | -2.39 | PASS |
| placebo_tnfa_change_ci_hi | -0.53 | -0.53 | PASS |
| treatment_1_crp_change_ci_lo | -15.55 | -15.55 | PASS |
| treatment_1_crp_change_ci_hi | -12.77 | -12.77 | PASS |
| treatment_1_il6_change_ci_lo | -9.46 | -9.46 | PASS |
| treatment_1_il6_change_ci_hi | -7.44 | -7.44 | PASS |
| treatment_1_tnfa_change_ci_lo | -8.05 | -8.05 | PASS |
| treatment_1_tnfa_change_ci_hi | -6.23 | -6.23 | PASS |
| treatment_2_crp_change_ci_lo | -11.76 | -11.76 | PASS |
| treatment_2_crp_change_ci_hi | -7.99 | -7.99 | PASS |
| treatment_2_il6_change_ci_lo | -8.86 | -8.86 | PASS |
| treatment_2_il6_change_ci_hi | -6.91 | -6.91 | PASS |
| treatment_2_tnfa_change_ci_lo | -6.61 | -6.61 | PASS |
| treatment_2_tnfa_change_ci_hi | -4.92 | -4.92 | PASS |
| treatment_1+2_crp_change_ci_lo | -25.2 | -25.2 | PASS |
| treatment_1+2_crp_change_ci_hi | -20.31 | -20.31 | PASS |
| treatment_1+2_il6_change_ci_lo | -16.66 | -16.66 | PASS |
| treatment_1+2_il6_change_ci_hi | -13.51 | -13.51 | PASS |
| treatment_1+2_tnfa_change_ci_lo | -14.21 | -14.21 | PASS |
| treatment_1+2_tnfa_change_ci_hi | -11.7 | -11.7 | PASS |

---
## Summary
| | |
|---|---|
| Figures processed | 3 |
| Total checks | 52 |
| Passed | 52 |
| Failed | 0 |
| Overall result | ALL CHECKS PASSED |