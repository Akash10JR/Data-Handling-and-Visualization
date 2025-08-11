library(ggplot2)
library(dplyr)
library(tidyr)
library(gridExtra)

# Sample data
df <- data.frame(
  Date = as.Date(c("2023-01-01", "2023-01-02", "2023-01-03")),
  StockA = c(100, 105, 110),
  StockB = c(150, 152, 148),
  StockC = c(120, 118, 122)
)

# 1. Line chart: Stock prices over time for all stocks
df_long <- df %>%
  pivot_longer(cols = starts_with("Stock"), names_to = "Stock", values_to = "Price")

ggplot(df_long, aes(x = Date, y = Price, color = Stock)) +
  geom_line(size = 1) +
  geom_point(size = 2) +
  labs(title = "Stock Prices Over Time",
       x = "Date",
       y = "Price",
       color = "Stock") +
  theme_minimal()

readline(prompt = "Press [Enter] to continue to Bar Chart...")

# 2. Bar chart: Daily percentage change in Stock A price
df <- df %>%
  arrange(Date) %>%
  mutate(
    StockA_Change = (StockA - lag(StockA)) / lag(StockA) * 100
  )

# Remove first NA
df_change <- df %>% filter(!is.na(StockA_Change))

ggplot(df_change, aes(x = Date, y = StockA_Change)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  labs(title = "Daily % Change in Stock A Price",
       x = "Date",
       y = "Percentage Change (%)") +
  theme_minimal()

readline(prompt = "Press [Enter] to continue to Data Table...")

# 3. Table: Stock prices data
grid.table(df %>%
             rename(Date = Date,
                    `Stock A Price` = StockA,
                    `Stock B Price` = StockB,
                    `Stock C Price` = StockC,
                    `Stock A % Change` = StockA_Change))

