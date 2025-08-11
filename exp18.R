library(ggplot2)
library(dplyr)
library(gridExtra)

# Sample data
df <- data.frame(
  EmployeeID = c(1, 2, 3),
  Department = c("Sales", "Marketing", "Sales"),
  YearsOfService = c(5, 3, 7),
  PerformanceScore = c(85, 92, 78)
)

# 1. Line chart: Performance trend over Years of Service
ggplot(df, aes(x = YearsOfService, y = PerformanceScore, group = 1)) +
  geom_line(color = "blue") +
  geom_point(color = "blue", size = 3) +
  labs(title = "Employee Performance Trend over Years of Service",
       x = "Years of Service",
       y = "Performance Score") +
  theme_minimal()

readline(prompt = "Press [Enter] to continue to Bar Chart...")

# 2. Bar chart: Distribution of employees by Department
dept_counts <- df %>%
  group_by(Department) %>%
  summarise(Count = n())

ggplot(dept_counts, aes(x = Department, y = Count, fill = Department)) +
  geom_bar(stat = "identity") +
  labs(title = "Employee Distribution by Department",
       x = "Department",
       y = "Number of Employees") +
  theme_minimal() +
  theme(legend.position = "none")

readline(prompt = "Press [Enter] to continue to Data Table...")

# 3. Table: Employee performance data
grid.table(df %>%
             rename(`Employee ID` = EmployeeID,
                    Department = Department,
                    `Years of Service` = YearsOfService,
                    `Performance Score` = PerformanceScore))
