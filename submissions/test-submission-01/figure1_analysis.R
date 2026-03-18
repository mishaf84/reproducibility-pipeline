args <- commandArgs(trailingOnly = TRUE)
data_path <- args[1]
data <- read.csv(data_path)

overall_mean <- mean(data$score)
control_mean <- mean(data$score[data$group == "control"])
treatment_mean <- mean(data$score[data$group == "treatment"])

cat("overall_mean:", overall_mean, "\n")
cat("control_mean:", control_mean, "\n")
cat("treatment_mean:", treatment_mean, "\n")
