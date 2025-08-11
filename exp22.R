library(ggplot2)

# Sample data
satisfaction <- data.frame(
  Score = c(4, 5, 3, 4, 5)
)

score_counts <- table(satisfaction$Score)

pie(score_counts,
    labels = paste(names(score_counts), "\n", score_counts),
    main = "Customer Satisfaction Scores Distribution",
    col = rainbow(length(score_counts)))
