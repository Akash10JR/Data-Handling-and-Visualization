# Data
employee_id <- c(1, 2, 3, 4, 5)
department <- c("Sales", "Marketing", "Sales", "Marketing", "Sales")
years_service <- c(5, 3, 7, 4, 2)
performance_score <- c(85, 92, 78, 90, 76)

# Load libraries
library(ggplot2)

# 1. Line chart of performance trend (Employee ID on x-axis)
ggplot(data = data.frame(employee_id, performance_score, department), aes(x = employee_id, y = performance_score, group = department, color = department)) +
  geom_line(size = 1) +
  geom_point(size = 3) +
  labs(title = "Employee Performance Trend",
       x = "Employee ID",
       y = "Performance Score") +
  scale_x_continuous(breaks = employee_id) +
  theme_minimal() +
  theme(legend.title = element_blank())

# Pause
readline(prompt="Press [Enter] to continue...")

# 2. Bar chart: Distribution of employees across departments
dept_count <- table(department)
barplot(dept_count, col = "steelblue", main = "Employees per Department", 
        xlab = "Department", ylab = "Number of Employees")

readline(prompt="Press [Enter] to continue...")

# 3. Scatter plot: Years of Service vs Performance Score
plot(years_service, performance_score, pch = 19, col = "darkgreen",
     main = "Years of Service vs Performance Score",
     xlab = "Years of Service", ylab = "Performance Score")
abline(lm(performance_score ~ years_service), col = "red", lwd = 2)

# Calculate correlation
correlation <- cor(years_service, performance_score)
cat("Correlation between Years of Service and Performance Score:", round(correlation, 3), "\n")
