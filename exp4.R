# Load libraries
library(ggplot2)

# Sample data
product_id <- c(1, 2, 3, 4, 5)
product_name <- c("Product A", "Product B", "Product C", "Product D", "Product E")
quantity <- c(250, 175, 300, 200, 220)
category <- c("Electronics", "Furniture", "Electronics", "Furniture", "Kitchen")
price <- c(120, 200, 150, 180, 90)

df <- data.frame(ProductID = product_id,
                 ProductName = product_name,
                 Quantity = quantity,
                 Category = category,
                 Price = price)

# 1. Bar chart: Quantity of each product
ggplot(df, aes(x = ProductName, y = Quantity, fill = ProductName)) +
  geom_bar(stat = "identity") +
  labs(title = "Product Quantity in Inventory", x = "Product", y = "Quantity") +
  theme_minimal() +
  theme(legend.position = "none")

# Pause
readline(prompt="Press [Enter] to continue to Stacked Bar Chart...")

# 2. Stacked bar chart: Quantity by product category
ggplot(df, aes(x = Category, y = Quantity, fill = ProductName)) +
  geom_bar(stat = "identity") +
  labs(title = "Quantity by Product Category", x = "Category", y = "Quantity") +
  theme_minimal()

readline(prompt="Press [Enter] to continue to Scatter Plot...")

# 3. Scatter plot: Price vs Quantity available
ggplot(df, aes(x = Price, y = Quantity)) +
  geom_point(color = "blue", size = 3) +
  geom_smooth(method = "lm", se = TRUE, color = "red") +
  labs(title = "Price vs Quantity Available", x = "Price ($)", y = "Quantity") +
  theme_minimal()

# Correlation
correlation <- cor(df$Price, df$Quantity)
cat("Correlation between Price and Quantity:", round(correlation, 3), "\n")
