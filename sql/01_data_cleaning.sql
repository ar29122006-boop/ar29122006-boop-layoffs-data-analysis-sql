-- ========================================
-- DATA CLEANING PROJECT
-- ========================================

-- Preview Data
SELECT * FROM layoffs;

-- ========================================
-- 1. REMOVE DUPLICATES
-- ========================================

CREATE TABLE layoffs_staging LIKE layoffs;

INSERT INTO layoffs_staging
SELECT * FROM layoffs;

WITH cte_duplicates AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY company, location, industry,
                            total_laid_off, percentage_laid_off,
                            date, stage, country, funds_raised_millions
           ) AS row_num
    FROM layoffs_staging
)
SELECT * 
FROM cte_duplicates
WHERE row_num > 1;

-- Create new table without duplicates
CREATE TABLE layoffs_staging2 AS
SELECT *,
       ROW_NUMBER() OVER (
           PARTITION BY company, location, industry,
                        total_laid_off, percentage_laid_off,
                        date, stage, country, funds_raised_millions
       ) AS row_num
FROM layoffs_staging;

DELETE FROM layoffs_staging2
WHERE row_num > 1;

-- ========================================
-- 2. STANDARDIZE DATA
-- ========================================

-- Remove extra spaces
UPDATE layoffs_staging2
SET company = TRIM(company);

-- Fix industry names
UPDATE layoffs_staging2
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%';

-- Fix country formatting
UPDATE layoffs_staging2
SET country = TRIM(TRAILING '.' FROM country);

-- Convert date format
UPDATE layoffs_staging2
SET date = STR_TO_DATE(date, '%m/%d/%Y');

ALTER TABLE layoffs_staging2
MODIFY COLUMN date DATE;

-- ========================================
-- 3. HANDLE NULL VALUES
-- ========================================

UPDATE layoffs_staging2
SET industry = NULL
WHERE industry = '';

UPDATE layoffs_staging2 t1
JOIN layoffs_staging2 t2
ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL;

-- ========================================
-- 4. REMOVE IRRELEVANT DATA
-- ========================================

DELETE FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

ALTER TABLE layoffs_staging2
DROP COLUMN row_num;

-- Final Clean Data
SELECT * FROM layoffs_staging2;
