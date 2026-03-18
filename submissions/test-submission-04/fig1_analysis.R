args <- commandArgs(trailingOnly = TRUE)
data_path <- args[1]
data <- read.csv(data_path)

groups <- c("placebo", "drug_a", "drug_b")

cat("--- Figure 1: Patient Demographics ---\n")
for (g in groups) {
  subset <- data[data$group == g, ]
  cat(g, "_n: ", nrow(subset), "\n", sep="")
  cat(g, "_mean_age: ", round(mean(subset$age), 2), "\n", sep="")
  cat(g, "_mean_bmi: ", round(mean(subset$bmi), 2), "\n", sep="")
  cat(g, "_n_male: ", sum(subset$sex == "M"), "\n", sep="")
}
