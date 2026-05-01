
-- CROSS-CHECKING & VERIFYING COLUMNS

SELECT 
    TABLE_NAME, 
    COLUMN_NAME, 
    DATA_TYPE
FROM 
    information_schema.columns
WHERE 
    table_schema = 'w_hapinnessdb'
ORDER BY 
    TABLE_NAME, ORDINAL_POSITION;
    
    
    -- Normalizing 2015 - 2019 to a consistent format --
CREATE TABLE w_hapinnessdb.Combined_happiness_data AS     
SELECT Country, 2015 AS Year, `Happiness Score` AS Happiness_Score, 
`Economy (GDP per Capita)` AS GDP_per_Capita
FROM w_hapinnessdb.`2015`
UNION ALL
SELECT Country, 2016 AS Year, `Happiness Score` AS Happiness_Score,
 `Economy (GDP per Capita)` AS GDP_per_Capita
FROM w_hapinnessdb.`2016`
UNION ALL
SELECT Country, 2017 AS Year, `Happiness.Score` AS Happiness_Score,
 `Economy..GDP.per.Capita.` AS GDP_per_Capita
FROM w_hapinnessdb.`2017`
UNION ALL
SELECT `Country or region` AS Country, 2018 AS Year, Score AS Happiness_Score, 
`GDP per capita` AS GDP_per_Capita
FROM w_hapinnessdb.`2018`
UNION ALL
SELECT `Country or region` AS Country, 2019 AS Year, Score AS Happiness_Score,
`GDP per capita` AS GDP_per_Capita
FROM w_hapinnessdb.`2019`;

-- Countries that were consistently the happiest over 5 yrs -- 
SELECT Country, AVG(Happiness_score) AS Avg_happiness_score
FROM w_hapinnessdb.Combined_happiness_data
GROUP BY Country
ORDER BY Avg_happiness_score DESC
LIMIT 10;

-- The Top Climbers --

SELECT 
    a.Country, 
    a.Happiness_Score AS Score_2015, 
    b.Happiness_Score AS Score_2019, 
    (b.Happiness_Score - a.Happiness_Score) AS Happiness_Growth
FROM w_hapinnessdb.Combined_happiness_data a
JOIN w_hapinnessdb.Combined_happiness_data b 
    ON a.Country = b.Country
WHERE a.Year = 2015 AND b.Year = 2019
ORDER BY Happiness_Growth DESC
LIMIT 10;


-- Comparing the average --

SELECT 
    Country, 
    AVG(Happiness_Score) AS Avg_Happiness, 
    AVG(GDP_per_Capita) AS Avg_GDP
FROM w_hapinnessdb.Combined_happiness_data
GROUP BY Country
ORDER BY Avg_GDP DESC;

-- Rounding up the happiness core/gdp  --
SELECT 
    Country, 
    ROUND(AVG(Happiness_score), 2) AS Avg_happiness_score, 
    ROUND(AVG(GDP_per_Capita), 2) AS Avg_GDP
FROM w_hapinnessdb.Combined_happiness_data
GROUP BY Country
ORDER BY Avg_happiness_score DESC
LIMIT 10;

CREATE TABLE w_hapinnessdb.cleaned_happiness_master AS
SELECT 
    Country, 
    Year, 
    ROUND(Happiness_Score, 2) AS Happiness_Score, 
    ROUND(GDP_per_Capita, 2) AS GDP_per_Capita
FROM w_hapinnessdb.Combined_happiness_data;

