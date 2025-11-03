# Statistical Analysis of U.S Maternal Vaccination Coverage

## Project Objective
This project uses CDC surveillance data to analyze maternal vaccination trends and disparities across the United States. The goal is to go beyond charts and provide **formal, statistically proven conclusions** about coverage gaps.

## Analytical Pipeline
The analysis is organized into three R scripts using the **tidyverse** package:

* **01_Data_Cleaning.R**: 
    * Cleans the raw CDC dataset  
    * Handles missing values like "NR"  
    * Converts columns to numeric  
    * Renames and filters relevant variables  

* **02_EDA_Visuals.R**: 
    * Creates visualizations using **ggplot2** * Boxplot shows racial/ethnic disparities  
    * Bar chart compares state-level coverage  
    * Line chart shows national trends over time  

* **03_Statistical_Tests.R**: 
    * Runs formal hypothesis tests  
    * Includes t-tests and ANOVA for group comparisons  

---

## Key Findings: Statistical Proof

### 1. Racial Disparity (T-Test)
Compared Tdap coverage between Black, Non-Hispanic and White, Non-Hispanic women.  
* **Result**: p = 0.0006  
* **Conclusion**: Statistically significant disparity, showing a **real health equity gap**.

### 2. Multi-Group Variance (ANOVA)
Compared coverage across White, Black, and Hispanic women.  
* **Result**: p = 0.0003  
* **Conclusion**: Significant differences across groups, highlighting complex equity issues.

### 3. State Influence (ANOVA)
Compared average coverage across all states.  
* **Result**: p < 2e-16  
* **Conclusion**: Strong evidence that state-level factors affect vaccination success.

---

## Technical Setup 
* **Language**: R  
* **Libraries**: tidyverse, ggplot2  
* **Data**: CDC maternal vaccination coverage  

### Instructions for Execution
1. **Data Placement**: Place the raw CSV data file (`Vaccination_Coverage_among_Pregnant_Women_20250116.csv`) in the **main repository folder** alongside the R scripts.
2. **Script Order**: Run the three scripts sequentially:
    * `01_Data_Cleaning.R`
    * `02_EDA_Visuals.R`
    * `03_Statistical_Tests.R`