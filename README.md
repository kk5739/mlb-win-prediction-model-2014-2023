# MLB Team Wins: Exploratory Analysis & Linear Modeling (2014–2023)

**Author:** Kyeongmo Kang

---

## 📄 Overview

This repository explores MLB team performance trends and predictive modeling using the **Lahman** baseball database. The analysis covers:
- Historical scoring trends via **runs per game**.
- Multiple linear regression models to predict **team wins (W)** for seasons **2014–2023**.

The final model achieved **RMSE ≈ 4.59 wins** and **Adjusted R² ≈ 0.942**, with **runs allowed (RA)** emerging as the most influential factor in determining wins.

---

## 📊 Key Insights
- **Defense matters most**: Fewer runs allowed strongly correlate with more wins.
- **Offensive metrics** like runs scored (R), hits (H), strikeouts (SO), and walks (BB) are positively linked to wins.
- **Home runs (HR)** lose significance when controlling for other offensive stats due to collinearity.
- Historical runs per game have stabilized around **4–5** in the modern era.

---

## 📂 Repository Structure
- `avg_runs_by_year.png` – Average runs per game by year.
- `predicted_vs_actual.png` – Predicted vs actual wins plot.
- `analysis.R` – Full data preparation, modeling, and visualization code.
- `README.md` – This file.

---

## 🛠️ Tools & Packages
- **Languages**: R
- **Packages**: Lahman, dplyr, ggplot2, caret

---

## 📈 Figures

**Average Runs per Game by Year**
![Average Runs by Year](avg_runs_by_year.png)

**Predicted Wins vs Actual (2014–2023)**
![Predicted vs Actual Wins](predicted_vs_actual.png)

---

## 🔍 Next Steps
- Implement **regularization** (ridge/LASSO).
- Incorporate park factors and fixed effects.
- Validate model using **cross-validation** or holdout sets.

---

## 🌐 Connect
- **LinkedIn**: [linkedin.com/in/kkang5739](https://www.linkedin.com/in/kkang5739/)
- **Email**: [kk5739@nyu.edu](mailto:kk5739@nyu.edu)

