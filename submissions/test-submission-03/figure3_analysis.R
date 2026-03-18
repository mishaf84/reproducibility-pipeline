args <- commandArgs(trailingOnly = TRUE)
data_path <- args[1]
data <- read.csv(data_path)

group_labels <- c("placebo", "treatment_1", "treatment_2", "treatment_1+2")
markers      <- c("crp_change", "il6_change", "tnfa_change")

cat("--- Figure 3: 95% Confidence Intervals for Treatment Effects ---\n")

for (label in group_labels) {
  subset <- data[data$group == label, ]
  cat("\n--", label, "--\n")
  for (marker in markers) {
    vals  <- subset[[marker]]
    n     <- length(vals)
    mean_val <- mean(vals)
    se    <- sd(vals) / sqrt(n)
    ci_lo <- round(mean_val - 1.96 * se, 2)
    ci_hi <- round(mean_val + 1.96 * se, 2)
    cat(label, "_", marker, "_ci_lo: ", ci_lo, "\n", sep="")
    cat(label, "_", marker, "_ci_hi: ", ci_hi, "\n", sep="")
  }
}

# ERROR: wrong column name - this column does not exist
cat("\n--- Additional Analysis ---\n")
overall_response_rate <- mean(data$response_rate)
cat("overall_response_rate:", overall_response_rate, "\n")
