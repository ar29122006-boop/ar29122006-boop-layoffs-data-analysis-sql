-- ========================================
-- EXPLORATORY DATA ANALYSIS
-- ========================================

SELECT * FROM layoffs_staging2;

-- ========================================
-- BASIC STATS
-- ========================================

SELECT 
    MAX(total_laid_off),
    MAX(percentage_laid_off),
    MAX(funds_raised_millions)
FROM layoffs_staging2;

-- ========================================
-- COMPANY ANALYSIS
-- ========================================

SELECT company, SUM(total_laid_off) AS total_laid_off
FROM layoffs_staging2
GROUP BY company
ORDER BY total_laid_off DESC;

-- ========================================
-- INDUSTRY ANALYSIS
-- ========================================

SELECT industry, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY industry
ORDER BY 2 DESC;

-- ========================================
-- YEARLY TREND
-- ========================================

SELECT YEAR(date), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY YEAR(date)
ORDER BY 1;

-- ========================================
-- TOP COMPANIES PER YEAR
-- ========================================

WITH company_year AS (
    SELECT company, YEAR(date) AS year,
           SUM(total_laid_off) AS total
    FROM layoffs_staging2
    GROUP BY company, year
),
ranked AS (
    SELECT *,
           DENSE_RANK() OVER (
               PARTITION BY year
               ORDER BY total DESC
           ) AS ranking
    FROM company_year
)
SELECT *
FROM ranked
WHERE ranking <= 5;
