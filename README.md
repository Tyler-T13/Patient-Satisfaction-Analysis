# Patient-Satisfaction-Analysis
Taking patient's data and finding relationships between bad satisfaction ratings and data gathered from their stay.

Click the dashboard to be taken to Tableau Public :
[![Dashboard Preview](Satisfation_Dashboard.png)](https://public.tableau.com/app/profile/tyler.thomas5384/viz/PatientSatisfactionAnalysis_17961470377290/SatisfactionAnalysis?publish=yes)

## Overview
This project uses the data set to find see if there are any relationships that cause the negative ratings for the hospital given by patients.

## Tools & Skills Used
* **Excel: Learning and Understanding the Data 
*  **SQL (MySQL): Data Exploration and aggregation
*  **Tableau: Creating Visualizations and a Dashboard

# Methodology
  My goal was to conduct an investigation on the relationship between the lower ratings given by the patients of the hospital and the other data provided to me and to provide a solution or a suggestion into making steps towards fixing the issue.
## Understanding
*   Introduced and familiarized myself with the data I would be working with using Excel.
*   Took it to SQL to begin to identify the relevant variables, age, length of stay, satisfaction, cost, outcome, and readmissions due to them being typically in relation to bad satisfaction rates.
*   After gathering the information and getting used to navigating and understanding the data I prepared for analysis.

## SQL Analysis
*  Began analysis by querying satisfaction rates based around patient age and cost to confirm or rule out the typical suspects and while age does share a relationship with patient satisfaction, cost does not.
*  Turning my attention towards length of stay, I look for the average length a patient stays at the hospital based of their condition and a separate query for procedure and with them both having similar findings.
*  To see whether procedure and condition are more consistent or if they're even apart of the relationship, I query them more along side the other points of interest as well as other demographics to rule them out as well (age and gender) it would seem that while condition is similar to procedure in the way they both support the idea that age and length of stay all contribute towards the negative ratings given by the patients, procedure is far more reliable and consistent than condition is.

## Data Visualization
*  Brought my findings into Tableau
*  Created visualizations to show the different relationships across the dataset in a way that shows their correlation towards negative satisfaction ratings.
*  Put them together in a dashboard as well as providing filters to look at certain age groups, procedures, and satisfaction rating

## Report & Findings
* **Key Findings: Older patients that undergo procedures with longer hospital stay periods typically are leaving the negative results.
* **Interpretation: The relationships between stay period, age, and procedure are far more consistent and reliably supporting the idea of it being cause of negative results over anything else, even when trying it with condition instead of procedure.
* Recommendations: We don't yet know the cause only that there is a pattern, I would recommend to start including an option post-discharge surveys that asks what exactly went wrong during the patient's stay, giving them more room to express themselves and allowing us to further identify the problem. I also would recommend looking into our elderly patients that experience longer stay periods post-procedure and to see if their needs are not being properly taken care of.

## Repository Navigation
*  `patient_satisfacition_exploration.sql` : Shows queries used to explore and aggregate the patient data.
*  `Satisfation_Dashboard.png` : The dashboard to visually the statistics supporting the reports.
*  `hospital data analysis.csv` : The dataset used for this project.
