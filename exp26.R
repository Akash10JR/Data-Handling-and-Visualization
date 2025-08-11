library(ggplot2)
library(dplyr)

# Sample data
df <- data.frame(
  Date = as.Date(c("2023-01-01", "2023-01-02", "2023-01-03", "2023-01-04", "2023-01-05")),
  ClickThroughRate = c(2.3, 2.7, 2.0, 2.4, 2.6)
)

# Select top N days (e.g., top 3)
top_n <- df %>% arrange(desc(ClickThroughRate)) %>% head(3)

ggplot(top_n, aes(x = reorder(Date, ClickThroughRate), y = ClickThroughRate)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  labs(title = "Top 3 Days with Highest Click-Through Rates",
       x = "Date",
       y = "Click-Through Rate (%)") +
  theme_minimal()
