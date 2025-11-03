



# R Project: Statistical Review of US Maternal Vaccination Coverage
# File 03: Statistical_Tests.R

library(tidyverse)

tdap_data <- cleaned_data %>%
  filter(Vaccine == "Tdap")

# TEST 1: RACIAL DISPARITY (T-TEST)
t_test_data <- tdap_data %>%
  filter(Demography %in% c("White, Non-Hispanic", "Black, Non-Hispanic"))

t_test_result <- t.test(`Estimate (%)` ~ Demography, data = t_test_data, var.equal = FALSE)
print(t_test_result)

# TEST 2: MULTI-GROUP VARIANCE (ANOVA)
multi_group_data <- tdap_data %>%
  filter(Demography %in% c("White, Non-Hispanic", "Black, Non-Hispanic", "Hispanic"))

anova_multi_group <- aov(`Estimate (%)` ~ Demography, data = multi_group_data)
summary(anova_multi_group)

# TEST 3: STATE INFLUENCE (ANOVA)
anova_state <- aov(`Estimate (%)` ~ State, data = cleaned_data)
summary(anova_state)