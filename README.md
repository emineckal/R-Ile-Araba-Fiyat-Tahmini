# Used Car Price Analysis and Regression Modeling in Turkey

As a Statistics student at Ankara University, I developed this project to apply my theoretical knowledge to real-world data and enhance my skills in data analysis and machine learning.

In this study, I analyzed the second-hand car market in Turkey and developed a Multiple Linear Regression model to measure the impact of technical features (Mileage, Transmission Type, Year, etc.) on vehicle prices.

## Project Details & Methodology
* **Data Source:** The raw data used in this project was obtained from the [Turkey Car Market Dataset (Kaggle)](https://www.kaggle.com/code/alpertemel/turkey-car-market). (The analysis was conducted on a cleaned dataset following pre-processing steps.)
* **Tools:** R Programming Language
* **Libraries:** Tidyverse (Data Manipulation), Caret (Machine Learning), Ggplot2 (Data Visualization)
* **Model Performance:** The developed model explains **47.5%** of the variance in vehicle prices (R-Squared).

## Key Statistical Findings
Following data cleaning, exploratory data analysis (EDA), and modeling, the following key insights were obtained:

1. **Impact of Transmission Type:** Holding other variables constant, vehicles with automatic transmission are, on average, **40,000 TL** more expensive than their manual counterparts.
2. **Mileage and Depreciation:** As expected, a negative correlation was observed between mileage and price. Every 1 km increase results in a depreciation of approximately **0.40 TL** (40 kuruş).
3. **Seller Type Analysis:** Statistical tests (p > 0.05) revealed that there is **no statistically significant difference** in price whether the vehicle is sold by an "Individual" (Sahibinden) or a "Dealer" (Galeriden).

## Analysis Visualization
The graph below visualizes the model's fit to the data and the distribution of prices:

![Price Analysis Graph](araba_fiyat_grafigi.png)

## How to Run the Code
If you wish to examine or improve the project:
1. Open the `turkey_car_market.R` file in R Studio.
2. Install/Load the required libraries specified at the beginning of the script (`tidyverse`, `caret`).
3. Run the script to reproduce the analysis results and visualizations.

---
**Author:** [Emine ÇAKAL] - Ankara University, Department of Statistics
