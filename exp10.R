library(ggplot2)
library(tidyr)
library(dplyr)
library(gridExtra)

# Sample data
survey_id <- c(1, 2, 3)
question1 <- c("Yes", "No", "Yes")
question2 <- c("No", "Yes", "Yes")
question3 <- c("Yes", "No", "No")

df <- data.frame(SurveyID = survey_id,
                 Question1 = question1,
                 Question2 = question2,
                 Question3 = question3)

# 1. Grouped bar chart for Question 1 distribution
q1_counts <- df %>%
  group_by(Question1) %>%
  summarise(Count = n())

ggplot(q1_counts, aes(x = Question1, y = Count, fill = Question1)) +
  geom_bar(stat = "identity") +
  labs(title = "Distribution of Answers for Question 1",
       x = "Answer",
       y = "Count") +
  theme_minimal() +
  theme(legend.position = "none")

readline(prompt = "Press [Enter] to continue to Stacked Bar Chart...")

# 2. Stacked bar chart: overall distribution of responses for all questions
df_long <- df %>%
  pivot_longer(cols = starts_with("Question"), names_to = "Question", values_to = "Answer")

ggplot(df_long, aes(x = Question, fill = Answer)) +
  geom_bar(position = "stack") +
  labs(title = "Overall Distribution of Responses for All Questions",
       x = "Question",
       y = "Count",
       fill = "Answer") +
  theme_minimal()

readline(prompt = "Press [Enter] to continue to Data Table...")

# 3. Table showing survey responses
grid.table(df %>%
             rename(`Survey ID` = SurveyID,
                    `Question 1` = Question1,
                    `Question 2` = Question2,
                    `Question 3` = Question3))
