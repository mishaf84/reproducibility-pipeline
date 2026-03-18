args <- commandArgs(trailingOnly = TRUE)
data_path <- args[1]
data <- read.csv(data_path)

groups  <- c("placebo", "drug_a", "drug_b")
markers <- c("change_score", "ldl_change", "hdl_change", "crp_change")

cat("--- Figure 4: 95% Confidence Intervals ---\n")
for (g in groups) {
  subset <- data[data$group == g, ]
  for (m in markers) {
    vals  <- subset[[m]]
    se    <- sd(vals) / sqrt(length(vals))
    ci_lo <- round(mean(vals) - 1.96 * se, 2)
    ci_hi <- round(mean(vals) + 1.96 * se, 2)
    cat(g, "_", m, "_ci_lo: ", ci_lo, "\n", sep="")
    cat(g, "_", m, "_ci_hi: ", ci_hi, "\n", sep="")
  }
}
