args <- commandArgs(trailingOnly = TRUE)
data_path <- args[1]
data <- read.csv(data_path)

# ── Descriptive Statistics ──────────────────────────────
cat("--- Descriptive Statistics ---\n")
cat("overall_mean_systolic:", mean(data$systolic_bp), "\n")
cat("overall_mean_diastolic:", mean(data$diastolic_bp), "\n")
cat("placebo_mean_systolic:", mean(data$systolic_bp[data$treatment_group == "placebo"]), "\n")
cat("placebo_mean_diastolic:", mean(data$diastolic_bp[data$treatment_group == "placebo"]), "\n")
cat("drug_a_mean_systolic:", mean(data$systolic_bp[data$treatment_group == "drug_a"]), "\n")
cat("drug_a_mean_diastolic:", mean(data$diastolic_bp[data$treatment_group == "drug_a"]), "\n")
cat("drug_b_mean_systolic:", mean(data$systolic_bp[data$treatment_group == "drug_b"]), "\n")
cat("drug_b_mean_diastolic:", mean(data$diastolic_bp[data$treatment_group == "drug_b"]), "\n")

# ── MANOVA ─────────────────────────────────────────────
cat("\n--- MANOVA Results ---\n")
manova_result  <- manova(cbind(systolic_bp, diastolic_bp) ~ treatment_group, data = data)
manova_summary <- summary(manova_result, test = "Pillai")

pillai <- round(manova_summary$stats["treatment_group", "Pillai"], 4)
f_val  <- round(manova_summary$stats["treatment_group", "approx F"], 4)
p_val  <- round(manova_summary$stats["treatment_group", "Pr(>F)"], 6)

cat("manova_pillai:", pillai, "\n")
cat("manova_f_value:", f_val, "\n")
cat("manova_p_value:", p_val, "\n")
cat("manova_significant:", ifelse(p_val < 0.05, 1, 0), "\n")

# ── Follow-up ANOVA: Systolic ───────────────────────────
cat("\n--- Follow-up ANOVA: Systolic BP ---\n")
aov_sys     <- aov(systolic_bp ~ treatment_group, data = data)
sys_summary <- summary(aov_sys)
sys_f <- round(sys_summary[[1]]$`F value`[1], 4)
sys_p <- round(sys_summary[[1]]$`Pr(>F)`[1], 6)
cat("systolic_f_value:", sys_f, "\n")
cat("systolic_p_value:", sys_p, "\n")
cat("systolic_significant:", ifelse(sys_p < 0.05, 1, 0), "\n")

cat("\n--- Tukey Post-Hoc: Systolic ---\n")
tukey_sys    <- TukeyHSD(aov_sys)
tukey_sys_df <- as.data.frame(tukey_sys$treatment_group)
for (comparison in rownames(tukey_sys_df)) {
  diff  <- round(tukey_sys_df[comparison, "diff"], 3)
  p_adj <- round(tukey_sys_df[comparison, "p adj"], 6)
  sig   <- ifelse(p_adj < 0.05, "SIGNIFICANT", "not significant")
  cat(comparison, "| diff:", diff, "| p_adj:", p_adj, "|", sig, "\n")
}

# ── Follow-up ANOVA: Diastolic ──────────────────────────
cat("\n--- Follow-up ANOVA: Diastolic BP ---\n")
aov_dia     <- aov(diastolic_bp ~ treatment_group, data = data)
dia_summary <- summary(aov_dia)
dia_f <- round(dia_summary[[1]]$`F value`[1], 4)
dia_p <- round(dia_summary[[1]]$`Pr(>F)`[1], 6)
cat("diastolic_f_value:", dia_f, "\n")
cat("diastolic_p_value:", dia_p, "\n")
cat("diastolic_significant:", ifelse(dia_p < 0.05, 1, 0), "\n")

cat("\n--- Tukey Post-Hoc: Diastolic ---\n")
tukey_dia    <- TukeyHSD(aov_dia)
tukey_dia_df <- as.data.frame(tukey_dia$treatment_group)
for (comparison in rownames(tukey_dia_df)) {
  diff  <- round(tukey_dia_df[comparison, "diff"], 3)
  p_adj <- round(tukey_dia_df[comparison, "p adj"], 6)
  sig   <- ifelse(p_adj < 0.05, "SIGNIFICANT", "not significant")
  cat(comparison, "| diff:", diff, "| p_adj:", p_adj, "|", sig, "\n")
}
