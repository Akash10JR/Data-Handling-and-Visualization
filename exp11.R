library(ggplot2)
library(gridExtra)
library(dplyr)

# Sample data
category <- c("Electronics", "Clothing", "Appliances")
sales <- c(50000, 35000, 40000)

df <- data.frame(Category = category, Sales = sales)

# 1. Pie chart: Distribution of sales across categories
df$Percentage <- round(df$Sales / sum(df$Sales) * 100, 1)
df$Label <- paste0(df$Category, "\n", df$Percentage, "%")

ggplot(df, aes(x = "", y = Sales, fill = Category)) +
  geom_bar(stat = "identity", width = 1) +
  coord_polar("y") +
  geom_text(aes(label = Label), position = position_stack(vjust = 0.5)) +
  labs(title = "Sales Distribution by Product Category") +
  theme_void() +
  theme(legend.position = "none")

readline(prompt = "Press [Enter] to continue to Funnel Chart...")

# 2. Funnel chart: Sales conversion stages for each category (sample stages and numbers)
# Assuming conversion stages: Visitors -> Leads -> Purchases
# We'll simulate data for funnel chart

funnel_data <- data.frame(
  Category = rep(category, each = 3),
  Stage = rep(c("Visitors", "Leads", "Purchases"), times = 3),
  Count = c(200000, 50000, 30000, 150000, 40000, 25000, 180000, 45000, 27000)
)

# Reorder stages for plotting
funnel_data$Stage <- factor(funnel_data$Stage, levels = c("Visitors", "Leads", "Purchases"))

ggplot(funnel_data, aes(x = Stage, y = Count, fill = Category)) +
  geom_bar(stat = "identity", position = position_dodge()) +
  labs(title = "Sales Conversion Funnel by Product Category",
       x = "Conversion Stage",
       y = "Count",
       fill = "Category") +
  theme_minimal()

readline(prompt = "Press [Enter] to continue to Data Table...")

# 3. Table: Sales data per category
grid.table(df %>% rename(`Product Category` = Category, `Sales ($)` = Sales))
