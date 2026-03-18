# Submission: clinical-trial-02
Author: Jane Smith
Date: 2026-02-27

#NOTE: THIS TEST SUBMISSION HAS AN ERROR FOR FIGURE 3 LINE 26. THE VERIFICATION REPORT WILL SHOW CI'S PASSING BUT ERROR ON LINE 26. 
#THIS IS AN EXAMPLE OF A PARTIAL ERROR WHERE THE OUTPUTS WORK BUT A LINE IN THE CODE PRODUCES AND ERROR IN R. THIS REQUIRES HUMAN TO CHECK IF THIS ERROR IS SIGNIFICANT TO ANALYSIS AND REPORT TO SUBMITTER. 

## Script: figure1_analysis.R
Figure: Figure 1
Data: clinical_trial.csv
Expected Outputs:
placebo_mean_age: 58.83
placebo_mean_severity: 6.78
placebo_n_male: 15
treatment_1_mean_age: 59.63
treatment_1_mean_severity: 6.73
treatment_1_n_male: 16
treatment_2_mean_age: 54.67
treatment_2_mean_severity: 6.48
treatment_2_n_male: 11
treatment_1+2_mean_age: 54.1
treatment_1+2_mean_severity: 6.52
treatment_1+2_n_male: 10

## Script: figure2_analysis.R
Figure: Figure 2
Data: clinical_trial.csv
Expected Outputs:
placebo_crp_change: -1.21
placebo_il6_change: -1.06
placebo_tnfa_change: -1.46
treatment_1_crp_change: -14.16
treatment_1_il6_change: -8.45
treatment_1_tnfa_change: -7.14
treatment_2_crp_change: -9.87
treatment_2_il6_change: -7.88
treatment_2_tnfa_change: -5.76
treatment_1+2_crp_change: -22.75
treatment_1+2_il6_change: -15.09
treatment_1+2_tnfa_change: -12.95
manova_significant: 1
crp_change_significant: 1
il6_change_significant: 1
tnfa_change_significant: 1

## Script: figure3_analysis.R
Figure: Figure 3
Data: clinical_trial.csv
Expected Outputs:
placebo_crp_change_ci_lo: -2.55
placebo_crp_change_ci_hi: 0.13
placebo_il6_change_ci_lo: -2.29
placebo_il6_change_ci_hi: 0.16
placebo_tnfa_change_ci_lo: -2.39
placebo_tnfa_change_ci_hi: -0.53
treatment_1_crp_change_ci_lo: -15.55
treatment_1_crp_change_ci_hi: -12.77
treatment_1_il6_change_ci_lo: -9.46
treatment_1_il6_change_ci_hi: -7.44
treatment_1_tnfa_change_ci_lo: -8.05
treatment_1_tnfa_change_ci_hi: -6.23
treatment_2_crp_change_ci_lo: -11.76
treatment_2_crp_change_ci_hi: -7.99
treatment_2_il6_change_ci_lo: -8.86
treatment_2_il6_change_ci_hi: -6.91
treatment_2_tnfa_change_ci_lo: -6.61
treatment_2_tnfa_change_ci_hi: -4.92
treatment_1+2_crp_change_ci_lo: -25.2
treatment_1+2_crp_change_ci_hi: -20.31
treatment_1+2_il6_change_ci_lo: -16.66
treatment_1+2_il6_change_ci_hi: -13.51
treatment_1+2_tnfa_change_ci_lo: -14.21
treatment_1+2_tnfa_change_ci_hi: -11.7
