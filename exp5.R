library(ggplot2)
library(dplyr)
library(tidyr)

# Data
dates <- as.Date(c('2023-01-01', '2023-01-02', '2023-01-03', '2023-01-04', '2023-01-05'))
page_views <- c(1500, 1600, 1400, 1650, 1800)
click_through_rate <- c(2.3, 2.7, 2.0, 2.4, 2.6)  # in %

# User interactions data for stacked area chart
likes <- c(120, 150, 130, 160, 170)
shares <- c(30, 25, 20, 35, 40)
comments <- c(10, 15, 12, 18, 20)

df <- data.frame(Date = dates, PageViews = page_views, CTR = click_through_rate,
                 Likes = likes, Shares = shares, Comments = comments)

# 1. Line chart: Daily page views trend
ggplot(df, aes(x = Date, y = PageViews)) +
  geom_line(color = "blue", size = 1) +
  geom_point(color = "blue") +
  labs(title = "Daily Page Views Trend",
       x = "Date",
       y = "Page Views") +
  theme_minimal()

readline(prompt = "Press [Enter] to continue to Bar Chart...")

# 2. Bar chart: Top N days with highest click-through rates
N <- 3
top_days <- df %>%
  arrange(desc(CTR)) %>%
  head(N)

ggplot(top_days, aes(x = reorder(Date, CTR), y = CTR)) +
  geom_bar(stat = "identity", fill = "coral") +
  coord_flip() +
  labs(title = paste("Top", N, "Days with Highest Click-Through Rates"),
       x = "Date",
       y = "Click-Through Rate (%)") +
  theme_minimal()

readline(prompt = "Press [Enter] to continue to Stacked Area Chart...")

# 3. Stacked area chart: Distribution of user interactions over time
df_long <- df %>%
  select(Date, Likes, Shares, Comments) %>%
  pivot_longer(cols = -Date, names_to = "Interaction", values_to = "Count")

ggplot(df_long, aes(x = Date, y = Count, fill = Interaction)) +
  geom_area(alpha = 0.6) +
  labs(title = "User Interactions Over Time",
       x = "Date",
       y = "Count",
       fill = "Interaction Type") +
  theme_minimal()
