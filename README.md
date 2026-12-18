# Elevate Lab Tasks

A consolidated repository of 7 Data Analytics tasks covering data cleaning, visualization, SQL database analysis, dashboards, EDA, sales trend querying, and a Streamlit retail intelligence suite.

## Overview

| Day | Folder | Focus | Tools & Libraries | Key Deliverables |
| --- | --- | --- | --- | --- |
| **Day 1** | [`Elevate-Day-1-Cleaning/`](./Elevate-Day-1-Cleaning) | Data Cleaning & Preprocessing | Python, Pandas, VS Code | `task1_cleaning.ipynb`, cleaned Netflix CSV |
| **Day 2** | [`Elevate-Day-2-Visualization/`](./Elevate-Day-2-Visualization) | Business Storytelling & Visualization | Tableau Public | `superstore_dashboard.png`, Superstore CSV |
| **Day 3** | [`Elevate-Day-3-SQL/`](./Elevate-Day-3-SQL) | Relational SQL & E-commerce Analysis | SQLite (VS Code Terminal) | `ecommerce_analysis.sql`, `ecommerce.db`, `sql_output.png` |
| **Day 4** | [`Elevate-Day-4-Dashboard/`](./Elevate-Day-4-Dashboard) | Interactive Dashboard Export | Presentation / Dashboard Export | `interactive_dashboard.pptx`, `nteractive_dashboard.png` |
| **Day 5** | [`Elevate-Day-5-EDA/`](./Elevate-Day-5-EDA) | Exploratory Data Analysis (EDA) | Python, Pandas, Matplotlib, Seaborn | `titanic_eda.ipynb`, `titanic_eda.pdf`, `titanic.csv` |
| **Day 6** | [`Elevate-Day-6-SQL-Sales/`](./Elevate-Day-6-SQL-Sales) | SQL Sales Trend Analysis | SQL | `sales_analysis.sql` |
| **Day 7** | [`Elevate-Day-7-Retail-Suite/`](./Elevate-Day-7-Retail-Suite) | Retail Intelligence Dashboard Suite | Python, Streamlit | `app.py`, `analytics_engine.py`, `data_generator.py`, `retail_dashboard.py` |

---

## Project Summaries

### Day 1 — Data Cleaning & Preprocessing ([`Elevate-Day-1-Cleaning/`](./Elevate-Day-1-Cleaning))
- **Summary:** Cleaned and prepared the raw Netflix Movies and TV Shows dataset (Kaggle) by handling nulls, duplicates, whitespace, and inconsistent date formats.
- **Key Things:**
  - Renamed columns to lowercase with underscores and removed duplicates via `drop_duplicates()`.
  - Filled nulls in `director`, `cast`, and `country` with `'Unknown'`; dropped rows missing critical `date_added`, `rating`, or `duration`.
  - Stripped whitespace from `title`/`listed_in`, standardized `date_added` to `dd-mm-yyyy`, and exported `data/cleaned/cleaned_netflix_titles.csv`.

### Day 2 — Executive Performance Visualization ([`Elevate-Day-2-Visualization/`](./Elevate-Day-2-Visualization))
- **Summary:** Built a retail sales dashboard in Tableau Public (Web) using `Sample - Superstore.csv` focused on business storytelling rather than raw visuals.
- **Key Things:**
  - Created 3 visuals: **Sales by Region** (bar chart showing West region leading volume), **Profit by Sub-Category** (color-diverging horizontal bar chart), and **Sales Trend** (monthly line chart).
  - Identified profit leaks in **Tables** and **Bookcases** operating at a severe loss, recommending pricing restructuring or discontinuation.

### Day 3 — E-commerce SQL Analysis ([`Elevate-Day-3-SQL/`](./Elevate-Day-3-SQL))
- **Summary:** Designed and queried a normalized relational SQLite database simulating `Users`, `Products`, and `Orders` with Foreign Key relationships.
- **Key Things:**
  - Created indexes (`idx_user_id`, `idx_category`) and a `Revenue_By_Category` view.
  - Wrote analytical queries using `LEFT JOIN`, `HAVING`, and nested subqueries to compute Customer Lifetime Value (CLV), repeat buyers, premium products (`price >= 250`), and category market share.
  - Includes SQL interview Q&A (`WHERE` vs `HAVING`, joins, ARPU, optimization, `COALESCE`/`IFNULL`).

### Day 4 — Interactive Dashboard ([`Elevate-Day-4-Dashboard/`](./Elevate-Day-4-Dashboard))
- **Summary:** Contains exported deliverables for an interactive dashboard presentation.
- **Key Things:**
  - Includes PowerPoint export (`interactive_dashboard.pptx`) and image snapshot (`nteractive_dashboard.png`).
  - *Note: Folder `README.md` is currently empty and no source dataset/script is stored here.*

### Day 5 — Titanic Exploratory Data Analysis ([`Elevate-Day-5-EDA/`](./Elevate-Day-5-EDA))
- **Summary:** Performed visual and statistical exploration on `titanic.csv` to uncover survival patterns, correlations, and distributions.
- **Key Things:**
  - Conducted univariate (Age histogram with KDE, Fare boxplot), bivariate (Age vs. Fare scatter colored by `Survived`), and multivariate (pairplot, correlation heatmap) analysis using Pandas, Matplotlib, and Seaborn.
  - Found `Pclass` negatively correlated with survival (`-0.36`), `Pclass`/`Fare` strongly negatively correlated (`-0.55`), and weak correlation for family size (`SibSp`/`Parch`).
  - Exported full findings to `titanic_eda.pdf` and included EDA interview Q&A.

### Day 6 — SQL Sales Trend Analysis ([`Elevate-Day-6-SQL-Sales/`](./Elevate-Day-6-SQL-Sales))
- **Summary:** Analyzed monthly revenue and order volume on an `orders` table to surface time-based trends and top-performing periods.
- **Key Things:**
  - Built aggregation queries using `EXTRACT(YEAR/MONTH FROM order_date)`, `COUNT(DISTINCT order_id)`, `SUM(amount)`, and `ORDER BY ... DESC LIMIT 3` for the top 3 months by sales.
  - Documented mock output trends (`2023-01` to `2023-03` and top 3 months in late 2023) plus SQL interview Q&A.

### Day 7 — Retail Intelligence Suite ([`Elevate-Day-7-Retail-Suite/`](./Elevate-Day-7-Retail-Suite))
- **Summary:** Built a modular, production-grade Streamlit analytics application to evaluate transactional retail data, monitor category performance, track inventory trends, and isolate operational drainers.
- **Key Things:**
  - Implemented a decoupled 5-layer architecture: `config.py` (layout/styles/config), `data_generator.py` (cached multi-year data simulation), `analytics_engine.py` (KPI/math backend), `app.py` (interactive dashboard UI/filter matrix), plus `retail_dashboard.py`.
  - Includes project tooling/config (`requirements.txt`, `pyproject.toml`, `.flake8`, `lab.sh`) and a live demo: https://my-retail-suite-sg9kcvyrjt4qwhppo8gqbw.streamlit.app/

---