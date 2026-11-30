/*
BASIC EDA TO EXPLORE THE DATA 
#1 amount of observations
*/

SELECT COUNT(*) AS total_rows
FROM heart_2022_with_nans;

ALTER TABLE heart_2022_with_nans
DROP HadHeartDisease;

ALTER TABLE heart_2022_with_nans
ADD HadHeartDisease AS (HadHeartAttack = "Yes" OR HadAngina = "Yes" OR HadStroke = "Yes");

SELECT State, COUNT(HadHeartAttack) AS heartAttack_occurance
FROM heart_2022_with_nans
GROUP BY State
ORDER BY heartAttack_occurance DESC
LIMIT 5;

SELECT State, COUNT(HadAngina) AS angina_occurance
FROM heart_2022_with_nans
GROUP BY State
ORDER BY angina_occurance DESC
LIMIT 5;

SELECT State, COUNT(HadStroke) AS stroke_occurance
FROM heart_2022_with_nans
GROUP BY State
ORDER BY stroke_occurance DESC
LIMIT 5;

SELECT State, COUNT(HadHeartDisease) AS heartDisease_occurance
FROM heart_2022_with_nans
GROUP BY State
ORDER BY heartDisease_occurance DESC
LIMIT 5;

/* replace nulls in LastCheckupTime */
UPDATE heart_2022_with_nans
SET LastCheckupTime = "UNKNOWN"
WHERE LastCheckupTime IS NULL;

/* Sleep hours counts */
SELECT SleepHours, COUNT(SleepHours)
FROM heart_2022_with_nans
GROUP BY SleepHours;

/* How many current smokers are in the dataset? */
SELECT COUNT(*) 
FROM heart_2022_with_nans
WHERE SmokerStatus LIKE "CURRENT%";

/* Which state has the most amount of info ordered by most to least */
SELECT State, COUNT(*) AS total_responses
FROM heart_2022_with_nans
WHERE State IS NOT NULL
GROUP BY State
ORDER BY total_responses DESC;

/* Range of BMI for the state of Illinois */
SELECT MAX(BMI) - MIN(BMI) AS bmi_range_illinois
FROM heart_2022_with_nans
WHERE State = "Illinois";

/* Range of BMI for each territory */
SELECT State, MAX(BMI) - MIN(BMI) AS bmi_range
FROM heart_2022_with_nans
GROUP BY State
ORDER BY bmi_range DESC;

/* Obesity column */
ALTER TABLE heart_2022_with_nans
DROP isObese;

ALTER TABLE heart_2022_with_nans
ADD isObese AS (BMI >= 30);

/* States that have more strokes than heart attacks */
SELECT State
FROM heart_2022_with_nans
GROUP BY State 
HAVING COUNT(CASE WHEN HadHeartAttack = "Yes" THEN 1 END) < COUNT(CASE WHEN HadStroke = "Yes" THEN 1 END);
