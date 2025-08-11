library(ggplot2)
library(gridExtra)  # for table

# Sample data
customer_id <- c(1, 2, 3, 28, 35, 42)
gender <- c("Female", "Male", "Female", "Male", "Female", "Male")
age <- c(25, 30, 28, 35, 40, 45)
income <- c(50000, 60000, 75000, 80000, 55000, 65000)

df <- data.frame(CustomerID = customer_id,
                 Gender = gender,
                 Age = age,
                 Income = income)

# 1. Bar chart: Distribution of customer ages
ggplot(df, aes(x = Age)) +
  geom_bar(fill = "steelblue") +
  labs(title = "Distribution of Customer Ages",
       x = "Age",
       y = "Number of Customers") +
  theme_minimal()

readline(prompt = "Press [Enter] to continue to Pie Chart...")

# 2. Pie chart: Distribution of customers by gender
gender_counts <- table(df$Gender)
pie(gender_counts, labels = paste(names(gender_counts), "\n", gender_counts),
    col = c("pink", "lightblue"),
    main = "Customer Distribution by Gender")

readline(prompt = "Press [Enter] to continue to Data Table...")

# 3. Table: Demographic information per customer
grid.table(df %>%
             rename(`Customer ID` = CustomerID,
                    `Gender` = Gender,
                    `Age` = Age,
                    `Income ($)` = Income))
