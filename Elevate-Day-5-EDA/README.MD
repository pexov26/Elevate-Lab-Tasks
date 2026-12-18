# Day 5: Exploratory Data Analysis (EDA)

## Objective
Extract insights from the Titanic dataset using visual and statistical exploration techniques.

## Deliverables
- Jupyter Notebook containing the full EDA workflow.
- PDF report of findings and visualizations.

---

## Interview Questions & Answers

**1. What is EDA and why is it important?**
Exploratory Data Analysis (EDA) is the process of investigating data to discover patterns, spot anomalies, test hypotheses, and check assumptions using summary statistics and graphical representations. It is crucial because it informs data cleaning, handles assumptions, and guides feature engineering before predictive modeling.

**2. Which plots do you use to check correlation?**
A **Heatmap** (displaying a correlation matrix) is best to quantify linear relationships across multiple variables. A **Scatterplot** is used to visually inspect the correlation between two specific continuous variables.

**3. How do you handle skewed data?**
Skewed data can be normalized using mathematical transformations such as Logarithmic Transformation, Square Root Transformation, or the Box-Cox Transformation to make distributions more symmetric.

**4. How to detect multicollinearity?**
Multicollinearity is detected using a Correlation Heatmap to spot independent variables with correlation coefficients close to 1 or -1. For a rigorous check, calculating the Variance Inflation Factor (VIF) is preferred; a VIF greater than 5 indicates problematic multicollinearity.

**5. What are univariate, bivariate, and multivariate analyses?**
- **Univariate:** Analyzing a single variable (e.g., Histogram of Ages) to check its distribution.
- **Bivariate:** Analyzing the relationship between two variables (e.g., Scatterplot of Age vs. Fare).
- **Multivariate:** Analyzing three or more variables simultaneously (e.g., Pairplot or a Scatterplot utilizing a `hue` parameter).

**6. Difference between heatmap and pairplot?**
A **Heatmap** uses color gradients to display the mathematical correlation coefficients between numerical variables. A **Pairplot** produces a grid of scatterplots for every combination of variables, allowing visual inspection of distributions and non-linear relationships.

**7. How do you summarize your insights?**
Insights are summarized by focusing on business impact and actionable takeaways. I state the identified trend, explain the evidence backing it (referencing a specific chart or statistic), and highlight any data anomalies that require further investigation.