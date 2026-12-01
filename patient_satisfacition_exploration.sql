-- Exploring and Navigation
SELECT * FROM patients;

SELECT ROUND(AVG(age))
FROM patients;

SELECT `Condition` ,COUNT(`Condition`), ROUND(AVG(age)) AS average_age, ROUND(avg(cost)) AS average_cost
FROM patients
GROUP BY `Condition`
ORDER BY COUNT(`Condition`) DESC, average_age DESC, average_cost DESC;

SELECT `Procedure` ,COUNT(`Procedure`), ROUND(AVG(age)) AS average_age, ROUND(avg(cost)) AS average_cost
FROM patients
GROUP BY `Procedure`
ORDER BY average_cost DESC, COUNT(`Procedure`) DESC, average_age DESC;

SELECT `Procedure`, ROUND(avg(cost)) AS average_cost, ROUND(AVG(satisfaction)) AS average_satisfaction
FROM patients
GROUP BY `Procedure`
ORDER BY average_cost DESC, average_satisfaction ASC;

SELECT `Procedure`, 
ROUND(AVG(length_of_stay)) AS average_stay_len, ROUND(AVG(satisfaction)) AS average_satisfaction, COUNT(*) AS patient_count
FROM patients
GROUP BY `Procedure`
ORDER BY  average_satisfaction ASC, average_stay_len DESC;


-- Finding and delving into relationships based around satisfaction


SELECT `Procedure`, 
ROUND(AVG(length_of_stay)) AS average_stay_len, ROUND(AVG(satisfaction)) AS average_satisfaction, COUNT(*) AS patient_count
FROM patients
GROUP BY `Procedure`
ORDER BY  average_satisfaction ASC, average_stay_len DESC;


SELECT `Condition`, 
ROUND(AVG(length_of_stay)) AS average_stay_len, ROUND(AVG(satisfaction)) AS average_satisfaction, COUNT(*) AS patient_count
FROM patients AS conditions
GROUP BY `Condition`
ORDER BY  average_satisfaction ASC, average_stay_len DESC;

SELECT readmission, 
ROUND(AVG(satisfaction)) AS average_satisfaction, COUNT(*) AS patient_count
FROM patients
GROUP BY readmission
ORDER BY  average_satisfaction ASC;

SELECT outcome, 
ROUND(AVG(satisfaction)) AS average_satisfaction, COUNT(*) AS patient_count
FROM patients
GROUP BY outcome
ORDER BY  average_satisfaction ASC;

SELECT
	CASE
		WHEN ROUND(AVG(satisfaction)) <= 2 THEN 'Unsatisfied'
        WHEN ROUND(AVG(satisfaction)) = 3 THEN 'Mildy Satisfied'
        ELSE 'Satisfied'
	END AS satisfaction_catagory,
    `Condition`, 
ROUND(AVG(length_of_stay)) AS average_stay_len, ROUND(AVG(satisfaction)) AS average_satisfaction, COUNT(*) AS patient_count
FROM patients
GROUP BY `Condition`
ORDER BY  average_satisfaction ASC, average_stay_len DESC;

SELECT satisfaction,
ROUND(AVG(length_of_stay)) AS average_stay_len, ROUND(AVG(cost)) AS average_cost, COUNT(*) AS patient_count
FROM patients
GROUP BY Satisfaction
ORDER BY  Satisfaction ASC;


SELECT gender,
ROUND(AVG(satisfaction)) AS average_satisfaction, ROUND(AVG(length_of_stay)) AS average_stay_len,  COUNT(*) AS patient_count
FROM patients
GROUP BY gender
ORDER BY  gender DESC;

SELECT
	`condition`,
	CASE
		WHEN age >= 60 THEN 'Old'
        WHEN age >= 35 THEN 'Middle-Aged'
        ELSE 'Young'
	END AS age_range,
	age, ROUND(AVG(satisfaction)) AS average_satisfaction, ROUND(AVG(length_of_stay)) AS average_stay_len,  COUNT(*) AS patient_count
    FROM patients
GROUP BY `condition`, age
ORDER BY  `condition`, age  DESC;

-- After finding the connections between satisfaction, age, procedure, and length of stay I put them into a singular query

SELECT
	`Procedure`,
	CASE
		WHEN age >= 60 THEN 'Old'
        WHEN age >= 35 THEN 'Middle-Aged'
        ELSE 'Young'
	END AS age_range,
	age, ROUND(AVG(satisfaction)) AS average_satisfaction, ROUND(AVG(length_of_stay)) AS average_stay_len,  COUNT(*) AS patient_count
    FROM patients
GROUP BY `Procedure`, age
ORDER BY  `Procedure`, age  DESC;

-- Double checking conditions 

SELECT *
FROM patients
WHERE `condition` = 'Heart Attack';

SELECT *
FROM patients
WHERE `condition` = 'Stroke';

