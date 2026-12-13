# UEFA Champions League Golden Boot prediction

Eudmarly Gedeon & Oscar Jimenez

# Project summary

We assess if past UCL statistics, and team UCL and domestic season shot data can be used to both predict players’ goals for next season’s UCL and predict who will win the Golden Boot in 2026-27.

Using 27 years of FBref data (2000/01 to 2026/27), we created age-standardised percentiles and standardised variables relating to UCL stages to build models to analyse across different eras and UCL structures. We then split data into training (2001/02 to 2020/21) and testing sets (2021/22 to 2025/26) and performed time series cross validation (using tidymodels). Three modelling approaches were analysed – Linear Regression, poisson Ridge Regression and Random Forest.
Results

Best model: Poisson Ridge Regression produced better results than both Linear Regression and Random Forest for predicting the number of goals scored by players in the 2022-26 test period (RMSE = 1.20, MAE = 0.738, one-way RMSE = 1.86 and one-way spearman’s rho = 0.498).
Most important variables: Variables representing previous season’s domestic season percentiles for shots on target (prev_dom_sot_pct), whether a player plays as a forward (is_fw), previous season domestic season goal percentile (prev_dom_pct) and type of matches played in competitions (format_max_mp) were more important in making predictions than simply looking at how many goals players scored in previous UCL seasons.
Prediction for 2026-2027 Golden Boot winner:
Pre-season only (before considering 2026-27 league matches): 1. Harry Kane (11.0), 2. Kylian Mbappé (8.44), 3. Erling Haaland (7.59).
Projection (updated May 2027: including consideration of 2026-27 league matches): 1. Kylian Mbappé (13.06), 2. Harry Kane (10.60), 3. Erling Haaland (10.55).

---

Structure

```text
.
├── ucl-predictions.Rproj   # RStudio Project file (open this first for relative paths)
├── README.md               # Project overview and repository documentation
├── poisson-model.qmd       # Complete Quarto report (data cleaning, EDA, modeling, evaluation & ethics)
├── poisson-model.pdf       # Rendered final PDF report
├── load_data.R             # Helper script for initial data loading
├── Data/
│   ├── player_shooting/    # Raw seasonal UCL player shooting CSVs (2000–01 to 2026–27)
│   └── Team_ucl/           # Raw seasonal UCL team performance CSVs (2000–01 to 2026–27)
└── DomesticData/           # Raw Top-5 domestic league player shooting CSVs (2000–01 to 2026–27)
```

# How to Reproduce
Clone this repository and open ucl-predictions.Rproj in RStudio so all relative file paths resolve automatically.

Install required R packages if not already present:

```R
install.packages(c("tidyverse", "tidymodels", "lubridate", "glmnet", "ranger", "poissonreg", "knitr"))
```

Open poisson-model.qmd and click Render (or run quarto render poisson-model.qmd) to reproduce all cleaning, visualizations, cross-validation, test evaluations, and 2026–2027 predictions.

# Data Source & Disclaimer
All raw datasets were collected from publicly available football statistics on [FBref](https://fbref.com/) (Sports Reference). This project is intended solely for educational and exploratory data science purposes and is not designed for sports betting or player valuation.