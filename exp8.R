library(ggplot2)
library(gridExtra)  # for table

# Sample data
employee_id <- c(1, 2, 3)
department <- c("Sales", "Marketing", "Sales")
years_service <- c(5, 3, 7)
performance_score <- c(85, 92, 78)

df <- data.frame(EmployeeID = employee_id,
                 Department = department,
                 YearsService = years_service,
                 PerformanceScore = performance_score)

# 1. Line chart: Performance trend over employee ID (time proxy)
ggplot(df, aes(x = EmployeeID, y = PerformanceScore, group = 1)) +
  geom_line(color = "blue", size = 1) +
  geom_point(size = 3, color = "blue") +
  labs(title = "Employee Performance Trend",
       x = "Employee ID",
       y = "Performance Score") +
  scale_x_continuous(breaks = employee_id) +
  theme_minimal()

readline(prompt = "Press [Enter] to continue to Bar Chart...")

# 2. Bar chart: Distribution of employees across departments
dept_count <- table(df$Department)
barplot(dept_count, col = "steelblue",
        main = "Employee Distribution by Department",
        xlab = "Department", ylab = "Number of Employees")

readline(prompt = "Press [Enter] to continue to Data Table...")

# 3. Table: Performance data for each employee
grid.table(df %>%
             rename(`Employee ID` = EmployeeID,
                    Department = Department,
                    `Years of Service` = YearsService,
                    `Performance Score` = PerformanceScore))
