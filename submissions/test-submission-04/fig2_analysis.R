args <- commandArgs(trailingOnly = TRUE)
data_path <- args[1]
data <- read.csv(data_path)

groups <- c("placebo", "drug_a", "drug_b")

cat("--- Figure 2: Outcome Score Changes ---\n")
for (g in groups) {
  subset <- data[data$group == g, ]
  cat(g, "_mean_change_score: ", round(mean(subset$change_score), 2), "\n", sep="")
}
cat("overall_mean_change: ", round(mean(data$change_score), 2), "\n", sep="")

cat("\n--- ANOVA: Treatment Effect on Outcome Score ---\n")
aov_res <- aov(change_score ~ group, data = data)
aov_sum <- summary(aov_res)
f_val   <- round(aov_sum[[1]]$`F value`[1], 4)
p_val   <- round(aov_sum[[1]]$`Pr(>F)`[1], 6)
cat("anova_f_value: ", f_val, "\n", sep="")
cat("anova_p_value: ", p_val, "\n", sep="")
cat("anova_significant: ", ifelse(p_val < 0.05, 1, 0), "\n", sep="")

cat("\n--- Tukey Post-Hoc ---\n")
tukey    <- TukeyHSD(aov_res)
tukey_df <- as.data.frame(tukey$group)
for (comp in rownames(tukey_df)) {
  diff  <- round(tukey_df[comp, "diff"], 3)
  p_adj <- round(tukey_df[comp, "p adj"], 6)
  sig   <- ifelse(p_adj < 0.05, "SIGNIFICANT", "not significant")
  cat(comp, "| diff:", diff, "| p_adj:", p_adj, "|", sig, "\n")
}
