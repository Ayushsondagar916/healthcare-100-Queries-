select count(*) from healthcare_dataset;

-- 1: Show all records from the dataset. 
select * from healthcare_dataset;

-- 2: Show only Name and Age columns.
select name ,age from healthcare_dataset; 

-- 3: Display unique genders.
select distinct gender from healthcare_dataset;

-- 4: Count total patients.
select count(*) from healthcare_dataset;

-- 5: Find patients older than 50.
select * from healthcare_dataset where Age >50 ;

-- 6: Show female patients.
select * from healthcare_dataset where Gender ="female";

-- 7: Show patients with Blood Type O+.
select* from healthcare_dataset where `Blood Type` = "O+" ;

-- 8: Find patients with Diabetes.
select * from healthcare_dataset where `Medical Condition` = "Diabetes";

-- 9: Show patients admitted after 2022.
select * from healthcare_dataset where `Date of Admission` > '2022-01-01' ; 	

-- 10: List all hospitals.
select distinct hospital from healthcare_dataset;

-- 11: Count male patients.
select count(*) from healthcare_dataset where Gender = "male" ;

-- 12: Show patients using Aspirin.
select * from healthcare_dataset where Medication = "aspirin" ;

-- 13: Display abnormal test results.
select * from healthcare_dataset where `Test Results` = "abnormal";

-- 14: Find patients with room number 101.
select * from healthcare_dataset where `Room Number` = 101 ; 

-- 15. Show billing amounts above 5000.
select * from healthcare_dataset where `Billing Amount` >5000 ;

-- 16. Count number of hospitals.
select count(distinct Hospital) from healthcare_dataset ;  

-- 17. List doctors.
select distinct doctor from healthcare_dataset ; 

-- 18. Find patients admitted as Emergency.
select * from healthcare_dataset where `Admission Type` = "Emergency";

-- 19. Show patients aged between 20 and 40.
select * from healthcare_dataset where age between 20 and 40 ; 

-- 20. Count abnormal tests.	
select count(*) from healthcare_dataset where `Test Results` = "abnormal" ;

 -- 21.Find average age.
 select avg(age) from healthcare_dataset ;
 
 -- 22. Maximum age.
 select max(age) from healthcare_dataset ;
 
 -- 23. Minimum age.
 select min(age) from healthcare_dataset ;
 
 -- 24. Average billing amount.
 select avg(`Billing Amount`) from healthcare_dataset;
 
 -- 25. Maximum billing amount.
 select max(`Billing Amount`) from healthcare_dataset ;
 
 -- 26. Minimum billing amount.
 select min(`billing amount`) from healthcare_dataset ;
 
 -- 27. Count patients per gender.
 select Gender, count(*) from healthcare_dataset group by Gender ;
 
 -- 28. Average age by gender.
 select gender,avg(age) from healthcare_dataset group by Gender ;
 
 -- 29. Total billing by hospital.
 select Hospital, sum(`Billing Amount`) from healthcare_dataset group by Hospital ;
 
 -- 30. Count patients per hospital.
 select Hospital, count(*) from healthcare_dataset group by Hospital ;
 
 -- 31. Count patients by blood type.
 select `blood type` , count(*) from healthcare_dataset group by `Blood Type`;
 
 -- 32. Average billing by medical condition.
 select `Medical Condition`, avg(`Billing Amount`) from healthcare_dataset group by `Medical Condition` ;
 
 -- 33. Maximum billing per hospital.
  select Hospital, max(`Billing Amount`) from healthcare_dataset group by Hospital ;

-- 34. Minimum billing per hospital.
  select Hospital, min(`Billing Amount`) from healthcare_dataset group by Hospital ;

-- 35. Count patients by admission type.
 select `admission type` , count(*) from healthcare_dataset group by `admission type`;

-- 36. Medical conditions with avg billing > 5000.
select `Medical Condition` , avg(`Billing Amount`) from healthcare_dataset group by `Medical Condition` having  avg(`Billing Amount`) > 5000 ;

-- 37. Blood types with more than 200 patients.
SELECT `Blood Type`, COUNT(*)
FROM healthcare_dataset
GROUP BY `Blood Type`
HAVING COUNT(*) > 200;

-- 38.Admission types with high billing.
select `Admission Type`, avg(`Billing Amount`) from healthcare_dataset group by `Admission Type` having avg (`Billing Amount`) >5000 ;

-- 39. Sort patients by age ascending.
select * from healthcare_dataset order by age asc ;

-- 40. Sort by billing descending.
select * from healthcare_dataset order by `Billing Amount` desc ;

-- 41. Top 10 highest billing patients.
select * from healthcare_dataset order by  `Billing Amount` desc limit 10 ;

-- 42. Lowest 10 billing patients.
select * from healthcare_dataset order by `Billing Amount` asc limit 10; 

-- 43. Sort by admission date.
select * from healthcare_dataset order by `date of admission` ; 
 
 -- 44. Count patients admitted by each doctor in each hospital
SELECT Doctor, Hospital, COUNT(*) AS total_patients FROM healthcare_dataset GROUP BY Doctor, Hospital;

-- 45. Count patients by hospital and gender
SELECT Gender, Hospital, COUNT(*) AS total FROM healthcare_dataset GROUP BY Gender, Hospital;

-- 46. Count patients by admission type and hospital
select `Admission Type`,Hospital , count(*) total  from healthcare_dataset group by `Admission Type`,Hospital ;

-- 47.Count patients by blood type and medical condition
SELECT `Blood Type`, `Medical Condition`, COUNT(*) FROM healthcare_dataset GROUP BY `Blood Type`, `Medical Condition`;

-- 48.Count patients by doctor and admission type
SELECT Doctor, `Admission Type`, COUNT(*) FROM healthcare_dataset GROUP BY Doctor, `Admission Type`;

-- 49. Count patients by hospital and medication
SELECT Hospital, Medication, COUNT(*) FROM healthcare_dataset GROUP BY Hospital, Medication;

-- 50. Count patients by hospital and test results
select hospital , `test results`, count(*) from healthcare_dataset group by Hospital , `Test Results` ;

-- 51. Count patients by gender and admission type
select gender , `Admission Type`, count(*) from healthcare_dataset group by Gender, `Admission Type` ;

-- 52. Count patients by insurance provider and hospital
select `Insurance Provider`, Hospital, count(*) from healthcare_dataset group by `Insurance Provider`, Hospital ;

-- 53. Count patients by doctor and medical condition
select Doctor, `Medical Condition` , count(*) from healthcare_dataset group by Doctor, `Medical Condition` ;

-- 54. Average age of patients per hospital
select hospital ,avg (age) as avg_age from healthcare_dataset group by Hospital  ;

-- 55. Average billing amount by doctor 
select doctor , avg (`billing amount`) from healthcare_dataset group by doctor ;

-- 56.Average billing by hospital and admission type
select hospital , `admission type` , avg(`billing amount`) from healthcare_dataset group by hospital , `admission type`;

-- 57. Average age by gender and hospital
select gender , hospital , avg(age) from healthcare_dataset group by gender , hospital ;

-- 58. Average billing by medication
select  medication , avg(`billing amount`) from healthcare_dataset group by medication ;

-- 59.Average billing by insurance provider
select `insurance provider` , avg(`billing amount`) from healthcare_dataset group by `insurance provider` ;

-- 60. Average age by medical condition
select `medical condition` , avg(Age) from healthcare_dataset group by `medical condition` ;

-- 61. Average billing by blood type
select `blood type` , avg(Age) from healthcare_dataset group by `Blood Type` ;

-- 62. Average age by test results
select `Test Results` , avg(Age) from healthcare_dataset group by `Test Results` ;

-- 63. Average billing by hospital and doctor
select Hospital, Doctor  , avg(Age) from healthcare_dataset group by Hospital, Doctor ;

-- 64. Total billing by hospital
select  Hospital , sum(`Billing Amount`) from healthcare_dataset group by Hospital ;

-- 65. Total billing by doctor
select Doctor , sum(`Billing Amount`) from healthcare_dataset group by Doctor ;

-- 66. Sort patients by age ascending
SELECT Name, Age FROM healthcare_dataset ORDER BY Age;

-- 67. Sort patients by age descending
SELECT Name, Age FROM healthcare_dataset ORDER BY Age DESC;

-- 68. Sort by billing amount
SELECT Name, `Billing Amount` FROM healthcare_dataset ORDER BY `Billing Amount`;

-- 69. Highest billing first
SELECT Name, `Billing Amount` FROM healthcare_dataset ORDER BY `Billing Amount` DESC;

-- 70. Sort by hospital name
SELECT Name, Hospital FROM healthcare_dataset ORDER BY Hospital;

-- 71. Sort by doctor name
SELECT Name, Doctor FROM healthcare_dataset ORDER BY Doctor;

-- 72. Sort by medication
SELECT Name, Medication FROM healthcare_dataset ORDER BY Medication;

-- 73. Sort by admission type
SELECT Name, `Admission Type` FROM healthcare_dataset ORDER BY `Admission Type`;

-- 74. Sort by blood type
SELECT Name, `Blood Type`FROM healthcare_dataset ORDER BY `Blood Type`;

-- 75. Sort by insurance provider
SELECT Name, `Insurance Provider` FROM healthcare_dataset ORDER BY `Insurance Provider`;

-- 76. Hospitals with most patients
SELECT Hospital, COUNT(*) AS total FROM healthcare_dataset GROUP BY Hospital ORDER BY total DESC;

-- 77. Doctors with most patients
SELECT Doctor, COUNT(*) AS total FROM healthcare_dataset GROUP BY Doctor ORDER BY total DESC;

-- 78. Medical conditions with most patients
SELECT `Medical Condition`, COUNT(*) AS total FROM healthcare_dataset GROUP BY `Medical Condition` ORDER BY total DESC;

-- 79. Medications used most
SELECT Medication, COUNT(*) AS total FROM healthcare_dataset GROUP BY Medication ORDER BY total DESC;

-- 80. Insurance providers with most patients
SELECT `Insurance Provider`, COUNT(*) AS total FROM healthcare_dataset GROUP BY `Insurance Provider` ORDER BY total DESC;

-- 81. Hospitals with highest average billing
SELECT Hospital, AVG(`Billing Amount`) AS avg_bill FROM healthcare_dataset GROUP BY Hospital ORDER BY avg_bill DESC;

-- 82. Doctors with highest average billing
SELECT Doctor, AVG(`Billing Amount`) AS avg_bill FROM healthcare_dataset GROUP BY Doctor ORDER BY avg_bill DESC;

-- 83. Conditions with highest average billing
SELECT `Medical Condition`, AVG(`Billing Amount`) FROM healthcare_dataset GROUP BY `Medical Condition` ORDER BY AVG(`Billing Amount`) DESC;

-- 84. Medications with highest average billing
SELECT Medication, AVG(`Billing Amount`) FROM healthcare_dataset GROUP BY Medication ORDER BY AVG(`Billing Amount`) DESC;

-- 85 . Insurance providers by average billing
SELECT `Insurance Provider`, AVG(`Billing Amount`) FROM healthcare_dataset GROUP BY `Insurance Provider` ORDER BY AVG(`Billing Amount`) DESC;

-- 86. Admission types by patient count
SELECT `Admission Type`, COUNT(*) FROM healthcare_dataset GROUP BY `Admission Type` ORDER BY COUNT(*) DESC;

-- 87. Blood types by patient count
SELECT `Blood Type`, COUNT(*) FROM healthcare_dataset GROUP BY `Blood Type` ORDER BY COUNT(*) DESC;

-- 88. Test results by patient count
SELECT `Test Results`, COUNT(*) FROM healthcare_dataset GROUP BY `Test Results` ORDER BY COUNT(*) DESC;

-- 89. Gender with highest billing
SELECT Gender, SUM(`Billing Amount`) FROM healthcare_dataset GROUP BY Gender ORDER BY SUM(`Billing Amount`) DESC;

-- 90. Hospital with highest total billing
SELECT Hospital, SUM(`Billing Amount`) FROM healthcare_dataset GROUP BY Hospital ORDER BY SUM(`Billing Amount`) DESC;

-- 91. Highest billing per doctor
SELECT Doctor, MAX(`Billing Amount`) FROM healthcare_dataset GROUP BY Doctor;

-- 92. Lowest billing per doctor
SELECT Doctor, MIN(`Billing Amount`) FROM healthcare_dataset GROUP BY Doctor;

-- 93. Highest billing per admission type
SELECT `Admission Type`, MAX(`Billing Amount`) FROM healthcare_dataset GROUP BY `Admission Type`;

-- 94. Lowest billing per admission type
SELECT `Admission Type`, MIN(`Billing Amount`) FROM healthcare_dataset GROUP BY `Admission Type`;

-- 95. Average billing by hospital and gender
SELECT Hospital, Gender, AVG(`Billing Amount`) FROM healthcare_dataset GROUP BY Hospital, Gender;

-- 96. Total billing by hospital and gender
SELECT Hospital, Gender, SUM(`Billing Amount`) FROM healthcare_dataset GROUP BY Hospital, Gender;

-- 97. Average billing by doctor and gender
SELECT Doctor, Gender, AVG(`Billing Amount`) FROM healthcare_dataset GROUP BY Doctor, Gender;

-- 98. Total billing by doctor and gender
SELECT Doctor, Gender, SUM(`Billing Amount`) FROM healthcare_dataset GROUP BY Doctor, Gender;

-- 99. Average billing by medication and hospital
SELECT Medication, Hospital, AVG(`Billing Amount`) FROM healthcare_dataset GROUP BY Medication, Hospital;

-- 100. Total billing by medication and hospital
SELECT Medication, Hospital, SUM(`Billing Amount`) FROM healthcare_dataset GROUP BY Medication, Hospital;


