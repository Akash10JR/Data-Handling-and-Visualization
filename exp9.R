library(ggplot2)
library(gridExtra)  # for table

# Sample data
product_id <- c(1, 2, 3)
product_name <- c("Product A", "Product B", "Product C")
quantity <- c(250, 175, 300)
available <- c(1, 1, 1)
price <- c(20, 15, 18)
category <- c("Electronics", "Furniture", "Electronics")

df <- data.frame(ProductID = product_id,
                 ProductName = product_name,
                 Quantity = quantity,
                 Available = available,
                 Price = price,
                 Category = category)

# 1. Bar chart: Quantity of each product
ggplot(df, aes(x = ProductName, y = Quantity, fill = ProductName)) +
  geom_bar(stat = "identity") +
  labs(title = "Product Quantity in Inventory",
       x = "Product",
       y = "Quantity") +
  theme_minimal() +
  theme(legend.position = "none")

readline(prompt = "Press [Enter] to continue to Stacked Bar Chart...")

# 2. Stacked bar chart: Quantity by category and product
ggplot(df, aes(x = Category, y = Quantity, fill = ProductName)) +
  geom_bar(stat = "identity") +
  labs(title = "Quantity by Product Category",
       x = "Category",
       y = "Quantity",
       fill = "Product") +
  theme_minimal()

readline(prompt = "Press [Enter] to continue to Data Table...")

# 3. Table: Inventory data for each product
grid.table(df %>%
             