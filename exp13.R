library(ggplot2)
library(maps)
library(gridExtra)
library(dplyr)

# Sample data
df <- data.frame(
  City = c("City A", "City B", "City C"),
  Population = c(500000, 700000, 600000),
  AvgTemp = c(75, 68, 80),
  Latitude = c(40.7128, 34.0522, 41.8781),
  Longitude = c(-74.0060, -118.2437, -87.6298)
)

# 1. Map chart: Plot cities on a map of USA
usa_map <- map_data("state")

ggplot() +
  geom_polygon(data = usa_map, aes(x = long, y = lat, group = group),
               fill = "lightgray", color = "white") +
  geom_point(data = df, aes(x = Longitude, y = Latitude, size = Population, color = AvgTemp), alpha = 0.7) +
  geom_text(data = df, aes(x = Longitude, y = Latitude, label = City), vjust = -1) +
  scale_color_gradient(low = "blue", high = "red") +
  labs(title = "City Distribution on Map with Population & Average Temperature",
       x = "Longitude",
       y = "Latitude",
       color = "Avg Temperature (°C)",
       size = "Population") +
  theme_minimal()

readline(prompt = "Press [Enter] to continue to Scatter Plot...")

# 2. Scatter plot: Avg temperature vs population
ggplot(df, aes(x = AvgTemp, y = Population)) +
  geom_point(color = "darkgreen", size = 4) +
  geom_smooth(method = "lm", se = FALSE, color = "black", linetype = "dashed") +
  labs(title = "Relationship between Average Temperature and Population",
       x = "Average Temperature (°C)",
       y = "Population") +
  theme_minimal()

# Insight: If the slope is positive, higher average temperatures may associate with larger populations, or vice versa. 
# Check the regression line for trend and correlation.

readline(prompt = "Press [Enter] to continue to Data Table...")

# 3. Table: Geographic data
grid.table(df %>%
             rename(City = City,
                    Population = Population,
                    `Avg Temperature (°C)` = AvgTemp,
                    Latitude = Latitude,
                    Longitude = Longitude))
