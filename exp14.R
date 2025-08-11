library(ggplot2)
library(tidyr)
library(dplyr)
library(gridExtra)
library(fmsb)  # for radar chart

# Sample data
df <- data.frame(
  Respondent = 1:3,
  Question1 = c("Yes", "No", "Yes"),
  Question2 = c("No", "Yes", "Yes"),
  Question3 = c("Yes", "No", "No")
)

# 1. Stacked bar chart for distribution of answers for Question 1
q1_counts <- df %>%
  group_by(Question1) %>%
  summarise(Count = n())

ggplot(q1_counts, aes(x = "", y = Count, fill = Question1)) +
  geom_bar(stat = "identity", width = 0.5) +
  coord_flip() +
  labs(title = "Distribution of Answers for Question 1",
       x = "",
       y = "Count",
       fill = "Answer") +
  theme_minimal()

readline(prompt = "Press [Enter] to continue to Radar Chart...")

# 2. Radar chart: Overall pattern of responses across all 3 questions

# Convert categorical answers to numeric scores (Yes=1, No=0)
convert_ans <- function(x) ifelse(x == "Yes", 1, 0)

df_num <- df %>%
  mutate(
    Q1 = convert_ans(Question1),
    Q2 = convert_ans(Question2),
    Q3 = convert_ans(Question3)
  ) %>%
  select(Q1, Q2, Q3)

# Calculate average scores per question
avg_scores <- colMeans(df_num)

# Prepare data for radar chart (needs max and min rows)
radar_data <- rbind(
  max = c(1,1,1),
  min = c(0,0,0),
  avg_scores
)
colnames(radar_data) <- c("Question 1", "Question 2", "Question 3")

radarchart(radar_data,
           pcol = "blue",
           pfcol = scales::alpha("lightblue", 0.5),
           plwd = 2,
           cglcol = "grey",
           cglty = 1,
           axislabcol = "grey",
           vlcex = 1.2,
           title = "Average Response Pattern Across Questions")

readline(prompt = "Press [Enter] to continue to Data Table...")

# 3. Table: Survey responses
grid.table(df %>%
             rename(Respondent = Respondent,
                    `Question 1` = Question1,
                    `Question 2` = Question2,
                    `Question 3` = Question3))
