library(ggplot2)
library(tidyr)
library(dplyr)
library(gridExtra)

# Sample data
df <- data.frame(
  SurveyID = 1:3,
  Question1 = c("Yes", "No", "Yes"),
  Question2 = c("No", "Yes", "Yes"),
  Question3 = c("Yes", "No", "No")
)

# 1. Grouped bar chart: Distribution of answers for Question 1
q1_counts <- df %>%
  group_by(Question1) %>%
  summarise(Count = n())

ggplot(q1_counts, aes(x = Question1, y = Count, fill = Question1)) +
  geom_bar(stat = "identity") +
  labs(title = "Distribution of Answers for Question 1",
       x = "Answer",
       y = "Count",
       fill = "Answer") +
  theme_minimal() +
  theme(legend.position = "none")

readline(prompt = "Press [Enter] to continue to Stacked Bar Chart...")

# 2. Stacked bar chart: Overall distribution of responses for all 3 questions

df_long <- df %>%
  pivot_longer(cols = starts_with("Question"), names_to = "Question", values_to = "Answer")

response_counts <- df_long %>%
  group_by(Question, Answer) %>%
  summarise(Count = n()) %>%
  ungroup()

ggplot(response_counts, aes(x = Question, y = Count, fill = Answer)) +
  geom_bar(stat = "identity") +
  labs(title = "Overall Distribution of Responses for All Questions",
       x = "Question",
       y = "Count",
       fill = "Answer") +
  theme_minimal()

readline(prompt = "Press [Enter] to continue to Data Table...")

# 3. Table: Survey responses
grid.table(df %>%
             rename(`Survey ID` = SurveyID,
                    `Question 1` = Question1,
                    `Question 2` = Question2,
                    `Question 3` = Question3))
