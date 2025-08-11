library(ggplot2)
library(dplyr)
library(gridExtra)

# Data setup
dates <- as.Date(c("2023-01-01", "2023-01-02", "2023-01-03"))
page_views <- c(1500, 1600, 1400)
ctr <- c(2.3, 2.7, 2.0)  # Percentages

df <- data.frame(Date = dates, PageViews = page_views, CTR = ctr)

# 1. Line chart: Daily page views trend
ggplot(df, aes(x = Date, y = PageViews)) +
  geom_line(color = "blue", size = 1) +
  geom_point(color = "blue", size = 3) +
  labs(title = "Daily Page Views Trend",
       x = "Date",
       y = "Page Views") +
  theme_minimal()

readline(prompt = "Press [Enter] to continue to Bar Chart...")

# 2. Bar chart: Top N days with highest click-through rates
N <- 2  # Change N as needed
top_days <- df %>% arrange(desc(CTR)) %>% head(N)

ggplot(top_days, aes(x = reorder(Date, CTR), y = CTR)) +
  geom_bar(stat = "identity", fill = "coral") +
  coord_flip() +
  labs(title = paste("Top", N, "Days with Highest Click-Through Rates"),
       x = "Date",
       y = "Click-Through Rate (%)") +
  theme_minimal()

readline(prompt = "Press [Enter] to continue to Data Table...")

# 3. Table: Website traffic data
grid.table(df %>% rename(Date = Date,
                         `Page Views` = PageViews,
                         `Click-Through Rate (%)` = CTR))
