args <- commandArgs(trailingOnly = TRUE)
data_path <- args[1]
data <- read.csv(data_path)

groups <- c("placebo", "treatment_1", "treatment_2", "treatment_1.2")
group_labels <- c("placebo", "treatment_1", "treatment_2", "treatment_1+2")

cat("--- Figure 1: Patient Demographics & Baseline Statistics ---\n")

for (i in seq_along(groups)) {
  grp     <- groups[i]
  label   <- group_labels[i]
  subset  <- data[data$group == label, ]
  n       <- nrow(subset)
  n_male  <- sum(subset$sex == "M")
  n_female <- sum(subset$sex == "F")
  mean_age      <- round(mean(subset$age), 2)
  mean_severity <- round(mean(subset$severity_score), 2)

  cat("\n--", label, "--\n")
  cat(label, "_n: ", n, "\n", sep="")
  cat(label, "_mean_age: ", mean_age, "\n", sep="")
  cat(label, "_mean_severity: ", mean_severity, "\n", sep="")
  cat(label, "_n_male: ", n_male, "\n", sep="")
  cat(label, "_n_female: ", n_female, "\n", sep="")
}
