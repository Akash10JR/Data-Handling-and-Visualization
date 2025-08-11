library(ggplot2)

# Sample data
df <- data.frame(
  EmployeeID = c(1,2,3,4,5),
  Department = c("Sales", "Marketing", "Sales", "Marketing", "Sales"),
  YearsOfService = c(5, 3, 7, 4, 2),
  PerformanceScore = c(85, 92, 78, 90, 76)
)

ggplot(df, aes(x = YearsOfService, y = PerformanceScore, group = 1)) +
  geom_line(color = "blue") +
  geom_point(color = "red", size = 3) +
  labs(title = "Employee Performance Trend over Years of Service",
       x = "Years of Service",
       y = "Performance Score") +
  theme_minimal()
