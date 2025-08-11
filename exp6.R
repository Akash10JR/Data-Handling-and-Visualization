library(ggplot2)
library(tidyr)
library(dplyr)
library(gridExtra)  # for table display

# Data
product_id <- c(1, 2, 3)
product_name <- c("Product A", "Product B", "Product C")
jan_sales <- c(2000, 1500, 1200)
feb_sales <- c(2200, 1800, 1400)
mar_sales <- c(2400, 1600, 1100)

df <- data.frame(ProductID = product_id,
                 ProductName = product_name,
                 January = jan_sales,
                 February = feb_sales,
                 March = mar_sales)

# 1. Grouped bar chart: Sales of each product for first quarter
df_long <- df %>%
  pivot_longer(cols = January:March, names_to = "Month", values_to = "Sales")

ggplot(df_long, aes(x = Month, y = Sales, fill = ProductName)) +
  geom_bar(stat = "identity", position = "dodge") +
  labs(title = "Monthly Sales of Products (Q1)",
       x = "Month",
       y = "Sales",
       fill = "Product") +
  theme_minimal()

readline(prompt = "Press [Enter] to continue to Stacked Area Chart...")

# 2. Stacked area chart: Overall sales trend for all products over 3 months
df_long_summary <- df_long %>%
  group_by(Month) %>%
  summarise(TotalSales = sum(Sales))

# For stacked area chart by product over months
df_long$Month <- factor(df_long$Month, levels = c("January", "February", "March"))

ggplot(df_long, aes(x = Month, y = Sales, fill = ProductName, group = ProductName)) +
  geom_area(alpha = 0.6, position = 'stack') +
  labs(title = "Sales Trend by Product Over Three Months",
       x = "Month",
       y = "Sales",
       fill = "Product") +
  theme_minimal()

readline(prompt = "Press [Enter] to continue to Data Table...")

# 3. Display the monthly sales data as a table in R
grid.table(df %>%
             rename(`Product ID` = ProductID, `Product Name` = ProductName,
                    `January Sales` = January, `February Sales` = February,
                    `March Sales` = March))

