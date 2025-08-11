library(ggplot2)
library(gridExtra)

# Data setup
df <- data.frame(
  CustomerID = c(1, 2, 3, 28, 35, 42),
  Gender = c("Female", "Male", "Female", "Male", "Female", "Male"),
  Age = c(25, 30, 28, 35, 40, 45),
  Income = c(50000, 60000, 75000, 80000, 55000, 65000)
)

# 1. Bar chart: Distribution of customer ages
ggplot(df, aes(x = Age)) +
  geom_bar(fill = "steelblue") +
  labs(title = "Distribution of Customer Ages",
       x = "Age",
       y = "Number of Customers") +
  theme_minimal()

readline(prompt = "Press [Enter] to continue to Pie Chart...")

# 2. Pie chart: Distribution by gender
gender_counts <- table(df$Gender)
pie(gender_counts,
    labels = paste(names(gender_counts), "\n", gender_counts),
    col = c("pink", "lightblue"),
    main = "Customer Distribution by Gender")

readline(prompt = "Press [Enter] to continue to Data Table...")

# 3. Table: Demographic info per customer
grid.table(df %>%
             rename(`Customer ID` = CustomerID,
                    Gender = Gender,
                    Age = Age,
                    `Income ($)` = Income))
