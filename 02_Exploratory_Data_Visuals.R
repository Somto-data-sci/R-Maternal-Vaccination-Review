# R Project: Statistical Review of US Maternal Vaccination Coverage
# File 02: EDA_Visuals.R

library(tidyverse)
library(ggplot2)

# --- 1. Disparity Proof (Boxplot) ---
ggplot(cleaned_data, aes(x = Demography, y = `Estimate (%)`, fill = Demography)) +
  geom_boxplot() +
  labs(title = "Vaccination Coverage Distribution by Demography",
       subtitle = "Visual evidence of disparity between major racial/ethnic groups",
       x = "Demography",
       y = "Estimate (%)") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

# --- 2. State Variance (Bar Chart) ---
cleaned_data %>% 
  filter(Vaccine == "Tdap" & `Survey Year/Influenza Season` == max(`Survey Year/Influenza Season`, na.rm = TRUE)) %>% 
  ggplot(aes(x = State, y = `Estimate (%)`)) +
  geom_col(fill = "darkblue") +
  labs(title = paste("Tdap Coverage by State (Latest Survey Year)"),
       subtitle = "Highlights variability that supports state-level policy analysis",
       x = "State",
       y = "Estimate (%)") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 90, hjust = 1))

# --- 3. Overall Trend (Line Chart) ---
cleaned_data %>%
  filter(Vaccine == "Tdap") %>%
  group_by(`Survey Year/Influenza Season`) %>%
  summarise(Avg_Coverage = mean(`Estimate (%)`, na.rm = TRUE)) %>%
  ggplot(aes(x = `Survey Year/Influenza Season`, y = Avg_Coverage)) +
  geom_line(color = "darkgreen", size = 1.2) +
  geom_point(color = "darkgreen", size = 3) +
  labs(title = "National Average Tdap Coverage Trend Over Time",
       x = "Survey Year",
       y = "Average Estimate (%)") +
  theme_minimal()
