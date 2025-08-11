# Install plotly if not already installed
if (!require(plotly)) {
  install.packages("plotly")
  library(plotly)
} else {
  library(plotly)
}

# 1. Monthly Sales Data
months <- c('January', 'February', 'March', 'April', 'May')
sales <- c(15000, 18000, 22000, 20000, 23000)

# 2. Top-selling Products Data
products <- c('Product A', 'Product B', 'Product C', 'Product D')
product_sales <- c(50000, 60000, 45000, 70000)

# 3. Advertising Budget Data (for scatter plot)
advertising_budget <- c(2000, 2500, 3000, 2800, 3200)

# --- Part 1: Line Chart for Monthly Sales (Base R) ---
par(mfrow = c(1,1)) # Reset layout

plot(months, sales, type = "o", col = "blue", xlab = "Month", ylab = "Sales in $",
     main = "Monthly Sales Data")
grid()

# Pause before next plot
readline(prompt="Press [Enter] to continue to Bar Chart...")

# --- Part 2: Bar Chart for Top-Selling Products (Base R) ---
barplot(product_sales, names.arg = products, col = "orange",
        main = "Top-Selling Products for the Year", ylab = "Sales in $")

readline(prompt="Press [Enter] to continue to Scatter Plot...")

# --- Part 3: Scatter Plot Advertising Budget vs Monthly Sales (Base R) ---
plot(advertising_budget, sales, pch = 19, col = "green",
     main = "Advertising Budget vs Monthly Sales",
     xlab = "Advertising Budget ($)", ylab = "Monthly Sales ($)")
grid()

readline(prompt="Press [Enter] to continue to Interactive Dashboard...")

# --- Part 4: Interactive Dashboard (plotly) ---

line_chart <- plot_ly(x = months, y = sales, type = 'scatter', mode = 'lines+markers',
                      name = 'Monthly Sales')

bar_chart <- plot_ly(x = products, y = product_sales, type = 'bar',
                     name = 'Product Sales', marker = list(color = 'orange'))

dashboard <- subplot(line_chart, bar_chart, nrows = 2, shareX = FALSE, titleY = TRUE) %>%
  layout(title = 'Sales Dashboard')

dashboard  # This will open the interactive plotly dashboard
