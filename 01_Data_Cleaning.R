# R Project: Statistical Review of US Maternal Vaccination Coverage
# File 01: Data_Cleaning.R

# Load the 'tidyverse' library for data manipulation
library(tidyverse)

data <- read_csv("Vaccination_Coverage_among_Pregnant_Women_20250116.csv")

# Create a copy of the original data 
data_1 <- data

# Convert the 'Estimate (%)' column to character, replace "NR" with NA, convert to numeric
data_1 <- data_1 %>%
  mutate(`Estimate (%)` = as.character(`Estimate (%)`)) %>%
  mutate(`Estimate (%)` = na_if(`Estimate (%)`, "NR")) %>%
  mutate(`Estimate (%)` = as.numeric(`Estimate (%)`)) 

# Clean and transform the '95% CI (%)' column
data_1 <- data_1 %>%
  mutate(`95% CI (%)` = str_replace_all(`95% CI (%)`, "to", "-")) %>%
  separate(`95% CI (%)`, into = c("Lower CI", "Upper CI"), sep = "-", convert = TRUE) %>%
  mutate(across(c("Lower CI", "Upper CI"), as.numeric)) %>%
  mutate(`95% CI (%)` = rowMeans(select(., `Lower CI`, `Upper CI`), na.rm = TRUE)) %>%
  select(-`Lower CI`, -`Upper CI`)

# Final cleaning and filtering
cleaned_data <<- data_1 %>% 
  mutate(across(`Sample Size`, as.numeric)) %>%
  rename(State = Geography, Demography = Dimension) %>%
  arrange(`Survey Year/Influenza Season`) %>%
  select(-`Geography Type`, -`Dimension Type`) %>%
  filter(State != "United States")
