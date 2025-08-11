# Required libraries
if (!require(wordcloud)) install.packages("wordcloud")
if (!require(RColorBrewer)) install.packages("RColorBrewer")
library(wordcloud)
library(RColorBrewer)

# Sample data
customer_id <- c(1, 2, 3, 4, 5, 25, 30, 35, 28, 40)
age <- c(22, 25, 30, 22, 40, 50, 45, 33, 28, 55)  # Sample ages corresponding to IDs
satisfaction_score <- c(4, 5, 3, 4, 5, 1, 2, 4, 3, 2)

# Sample open-ended feedback (for word cloud)
feedback <- c(
  "Great service and friendly staff",
  "Very satisfied with the product quality",
  "Average experience, could be better",
  "Good value for money",
  "Excellent support and fast delivery",
  "Not happy with the customer service",
  "Product broke after one week",
  "Helpful and quick response",
  "Satisfactory but room for improvement",
  "Disappointed with the packaging"
)

# ---- 1. Histogram of Customer Ages ----
hist(age, breaks = 5, col = "skyblue", main = "Distribution of Customer Ages",
     xlab = "Age", ylab = "Number of Customers")

# ---- 2. Pie Chart of Customer Satisfaction Scores ----
score_counts <- table(satisfaction_score)
pie(score_counts, labels = paste0(names(score_counts), " stars"), 
    col = brewer.pal(length(score_counts), "Set3"),
    main = "Distribution of Customer Satisfaction Scores")

# ---- 3. Stacked Bar Chart of Satisfaction Scores by Age Group ----
# Define age groups
age_groups <- cut(age, breaks = c(20, 30, 40, 50, 60), right = FALSE,
                  labels = c("20-29", "30-39", "40-49", "50-59"))

# Create table of counts by age group and satisfaction score
table_age_satisfaction <- table(age_groups, satisfaction_score)

# Plot stacked bar chart
barplot(table_age_satisfaction, beside = FALSE, col = brewer.pal(5, "Set2"),
        legend = rownames(table_age_satisfaction), 
        main = "Satisfaction Scores by Age Group",
        xlab = "Satisfaction Score", ylab = "Number of Customers")

# ---- 4. Word Cloud of Customer Feedback ----
# Combine all feedback into one string
feedback_text <- paste(feedback, collapse = " ")

# Create a word cloud
wordcloud(words = unlist(strsplit(feedback_text, split = " ")), 
          scale = c(4, 0.5), max.words = 50, random.order = FALSE,
          colors = brewer.pal(8, "Dark2"))
