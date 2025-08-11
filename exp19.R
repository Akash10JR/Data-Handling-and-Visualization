library(ggplot2)
library(dplyr)
library(gridExtra)
library(tidyr)

# Sample data
df <- data.frame(
  ProductID = c(1, 2, 3),
  ProductName = c("Product A", "Product B", "Product C"),
  Quantity = c(250, 175, 300),
  Available = c("Yes", "Yes", "No"),
  Price = c(20, 15, 18),
  Category = c("Electronics", "Clothing", "Electronics")
)

# 1. Bar chart: Quantity of each product
ggplot(df, aes(x = ProductName, y = Quantity, fill = ProductName)) +
  geom_bar(stat = "identity") +
  labs(title = "Quantity of Each Product in Inventory",
       x = "Product Name",
       y = "Quantity") +
  theme_minimal() +
  theme(legend.position = "none")

readline(prompt = "Press [Enter] to continue to Stacked Bar Chart...")

# 2. Stacked bar chart: Quantity by product and category
ggplot(df, aes(x = Category, y = Quantity, fill = ProductName)) +
  geom_bar(stat = "identity") +
  labs(title = "Quantity of Products within Categories",
       x = "Category",
       y = "Quantity",
       fill = "Product Name") +
  theme_minimal()

readline(prompt = "Press [Enter] to continue to Data Table...")

# 3. Table: Inventory data
grid.table(df %>%
             rename(`Product ID` = ProductID,
                    `Product Name` = ProductName,
                    Quantity = Quantity,
                    Available = Available,
                    `Price ($)` = Price,
                    Category = Category))
