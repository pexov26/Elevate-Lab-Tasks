# Elevate Labs - Task 1: Data Cleaning and Preprocessing

## Objective
Clean and prepare a raw dataset by handling nulls, duplicates, and inconsistent formats using Python (Pandas).

## Dataset
**Netflix Movies and TV Shows** (Kaggle)

## Summary of Changes
1. **Column Headers:** Renamed all columns to be lowercase and replaced spaces with underscores for uniformity.
2. **Duplicates:** Checked for and removed duplicate records using `.drop_duplicates()`.
3. **Missing Values:** 
   - Filled null values in text columns (`director`, `cast`, `country`) with `'Unknown'`.
   - Dropped rows missing critical analysis data in `date_added`, `rating`, and `duration`.
4. **Text Standardization:** Stripped trailing and leading whitespaces from string columns (`title`, `listed_in`).
5. **Date Formatting & Types:** Converted the `date_added` column to a proper `datetime` object and standardized the string format to `dd-mm-yyyy`.

## Tools & Libraries Used
- **Python:** Data manipulation and scripting.
- **Pandas:** Used for `.drop_duplicates()`, `.fillna()`, `.dropna()`, and datetime conversions.
- **VS Code:** IDE / Environment.

## Key Learnings
- Learned the crucial difference between `.fillna()` (for replacing text) and `.dropna()` (for removing critical missing rows).
- Handled inconsistent date formatting by casting strings to standard `datetime` objects before reformatting to `dd-mm-yyyy`.
- Realized the importance of stripping trailing whitespaces (`.str.strip()`) to prevent dirty text values.