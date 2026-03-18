args <- commandArgs(trailingOnly = TRUE)
data_path <- args[1]
data <- read.csv(data_path)

group_labels <- c("placebo", "treatment_1", "treatment_2", "treatment_1+2")

cat("--- Figure 2: Inflammation Marker Changes by Group ---\n")

for (label in group_labels) {
  subset <- data[data$group == label, ]
  cat("\n--", label, "--\n")
  cat(label, "_crp_change: ",  round(mean(subset$crp_change),  2), "\n", sep="")
  cat(label, "_il6_change: ",  round(mean(subset$il6_change),  2), "\n", sep="")
  cat(label, "_tnfa_change: ", round(mean(subset$tnfa_change), 2), "\n", sep="")
}

cat("\n--- MANOVA: Treatment Effect on Inflammation Markers ---\n")
manova_result  <- manova(cbind(crp_change, il6_change, tnfa_change) ~ group, data = data)
manova_summary <- summary(manova_result, test = "Pillai")

pillai <- round(manova_summary$stats["group", "Pillai"], 4)
f_val  <- round(manova_summary$stats["group", "approx F"], 4)
p_val  <- round(manova_summary$stats["group", "Pr(>F)"], 6)

cat("manova_pillai:", pillai, "\n")
cat("manova_f_value:", f_val, "\n")
cat("manova_p_value:", p_val, "\n")
cat("manova_significant:", ifelse(p_val < 0.05, 1, 0), "\n")

cat("\n--- Follow-up ANOVA per Marker ---\n")
for (marker in c("crp_change", "il6_change", "tnfa_change")) {
  aov_res <- aov(as.formula(paste(marker, "~ group")), data = data)
  aov_sum <- summary(aov_res)
  f <- round(aov_sum[[1]]$`F value`[1], 4)
  p <- round(aov_sum[[1]]$`Pr(>F)`[1], 6)
  cat(marker, "_f_value: ", f, "\n", sep="")
  cat(marker, "_p_value: ", p, "\n", sep="")
  cat(marker, "_significant: ", ifelse(p < 0.05, 1, 0), "\n", sep="")
}
