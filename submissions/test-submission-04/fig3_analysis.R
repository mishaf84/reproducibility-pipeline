args <- commandArgs(trailingOnly = TRUE)
data_path <- args[1]
data <- read.csv(data_path)

groups <- c("placebo", "drug_a", "drug_b")

cat("--- Figure 3: Biomarker Changes ---\n")
for (g in groups) {
  subset <- data[data$group == g, ]
  cat(g, "_mean_ldl_change: ", round(mean(subset$ldl_change), 2), "\n", sep="")
  cat(g, "_mean_hdl_change: ", round(mean(subset$hdl_change), 2), "\n", sep="")
  cat(g, "_mean_crp_change: ", round(mean(subset$crp_change), 2), "\n", sep="")
}

cat("\n--- MANOVA: Treatment Effect on Biomarkers ---\n")
manova_res  <- manova(cbind(ldl_change, hdl_change, crp_change) ~ group, data = data)
manova_sum  <- summary(manova_res, test = "Pillai")
pillai <- round(manova_sum$stats["group", "Pillai"], 4)
f_val  <- round(manova_sum$stats["group", "approx F"], 4)
p_val  <- round(manova_sum$stats["group", "Pr(>F)"], 6)
cat("manova_pillai: ", pillai, "\n", sep="")
cat("manova_f_value: ", f_val, "\n", sep="")
cat("manova_p_value: ", p_val, "\n", sep="")
cat("manova_significant: ", ifelse(p_val < 0.05, 1, 0), "\n", sep="")

cat("\n--- Follow-up ANOVAs ---\n")
for (marker in c("ldl_change", "hdl_change", "crp_change")) {
  aov_res <- aov(as.formula(paste(marker, "~ group")), data = data)
  aov_sum <- summary(aov_res)
  p <- round(aov_sum[[1]]$`Pr(>F)`[1], 6)
  cat(marker, "_significant: ", ifelse(p < 0.05, 1, 0), "\n", sep="")
}
