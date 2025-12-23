Create database hr;
use hr;
select * from hr_1;
select * from hr_2;
alter table hr_2 rename column `Employee ID` to employee_id;
-- 1. Average Attrition Rate for All Departments.
select department,round(sum(case when attrition="YES" then 1 else 0 end)*100 / count(*),2) as "Attrition Rate" from hr_1 group by Department;


-- 2. Average Hourly Rate of Male Research Scientists.
select avg(HourlyRate) as "Average Hourly Rate" from hr_1 where JobRole="research scientist" and gender="Male";

-- 3. Attrition Rate vs Monthly Income Stats.
select h1.attrition,count(h1.attrition) as "count of employees",round(avg(h2.monthlyincome)) as "Average Monthly Income",min(h2.monthlyincome) as "Min Monthly Income",
max(h2.monthlyincome) as "Max Monthly Income" from hr_1 h1  join hr_2 h2 on h1.EmployeeNumber = h2.Employee_ID group by h1.attrition;

-- 4. Average Working Years for Each Department.
SELECT h1.department,round(avg(h2.TotalWorkingYears)) as "Average Working Years" from hr_1 h1 join hr_2 h2 on
h1.employeeNumber=h2.employee_id group by h1.department;


-- 5. Job Role vs Work-Life Balance. 
select h1.jobrole,round(avg(h2.worklifebalance)) as "AVG Work LIFE BALANCE" from hr_1 h1  join hr_2 h2 on
h1.employeeNumber=h2.employee_id group by h1.jobrole;

-- 6. Attrition Rate vs Years Since Last Promotion.
SELECT h2.YearsSinceLastPromotion,COUNT(CASE WHEN h1.Attrition = 'Yes' THEN 1 END) AS AttritionCount,COUNT(*) AS TotalEmployees,
(COUNT(CASE WHEN h1.Attrition = 'Yes' THEN 1 END) * 100 / COUNT(*)) AS AttritionRate FROM hr_1 h1 join hr_2 h2 on h1.EmployeeNumber=h2.employee_id
GROUP BY h2.YearsSinceLastPromotion ORDER BY h2.YearsSinceLastPromotion;


