/*
1.Create a database named employee, then import data_science_team.csv proj_table.csv and 
emp_record_table.csv into the employee database from the given resources.

2.	Create an ER diagram for the given employee database.
*/

#3.	Write a query to fetch EMP_ID, FIRST_NAME, LAST_NAME, GENDER, and DEPARTMENT from the employee record table,
 -- and make a list of employees and details of their department.
 
SELECT EMP_ID,FIRST_NAME,LAST_NAME,GENDER,DEPT
FROM EMPLOYEE.data_science_team;

# 4.	Write a query to fetch EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPARTMENT, and EMP_RATING if the EMP_RATING is: 
-- ●	less than two
-- ●	greater than four 
-- ●	between two and four

 SELECT EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT,EMP_RATING
 FROM EMPLOYEE.emp_record_table
WHERE EMP_RATING > 4 
	OR EMP_RATING < 2
    OR EMP_RATING BETWEEN 2 AND 4 ;
# 5. Write a query to concatenate the FIRST_NAME and the LAST_NAME of employees in the Finance department from the employee table
--  and then give the resultant column alias as NAME.

SELECT EMP_ID,ROLE,CONCAT(FIRST_NAME,' ',LAST_NAME) AS 'EMP_DEPT'
FROM EMPLOYEE.emp_record_table
WHERE DEPT = 'FINANCE';

#6.	Write a query to list only those employees who have someone reporting to them. Also, show the number of reporters (including the President).
#7.	Write a query to list down all the employees from the healthcare and finance departments using union. Take data from the employee record table.
SELECT EMP_ID,FIRST_NAME,DEPT
FROM EMPLOYEE.emp_record_table
WHERE DEPT= 'HEALTHCARE'
UNION
SELECT EMP_ID,FIRST_NAME,DEPT
FROM EMPLOYEE.emp_record_table
WHERE DEPT= 'FINANCE';

#8.	Write a query to list down employee details such as EMP_ID, FIRST_NAME, LAST_NAME, ROLE, DEPARTMENT, and EMP_RATING grouped by dept. 
-- Also include the respective employee rating along with the max emp rating for the department.
SELECT  EMP_ID, FIRST_NAME, LAST_NAME, ROLE, DEPT, MAX(EMP_RATING)
OVER (partition by DEPT) AS MAX_EMP_RATING
FROM EMPLOYEE.emp_record_table;

#9.	Write a query to calculate the minimum and the maximum salary of the employees in each role. Take data from the employee record table.
select  ROLE, min(SALARY) as 'min_sal',
          max(SALARY) as 'max_sal'
         from  employee.emp_record_table
         group by ROLE;
          
#10. Write a query to assign ranks to each employee based on their experience. 
    -- Take data from the employee record table.
SELECT * ,RANK () OVER (ORDER BY EXP DESC) AS 'RANK',
DENSE_RANK () OVER (ORDER BY EXP DESC) AS 'RANK1',
DENSE_RANK () OVER (PARTITION BY DEPT ORDER BY EXP DESC) AS 'DEP_EXP_RANK'
FROM EMPLOYEE.emp_record_table;

#11. Write a query to create a view that displays employees in various countries whose salary is more than six thousand. 
  -- Take data from the employee record table.
CREATE view EMPLOYEE.SALARY_SIX_THOUSAND
AS
SELECT EMP_ID,FIRST_NAME,DEPT,SALARY,COUNTRY
FROM EMPLOYEE.emp_record_table
WHERE SALARY > 6000;
SELECT * FROM EMPLOYEE.salary_six_thousand;

#12. Write a nested query to find employees with experience of more than ten years. Take data from the employee record table.

SELECT * FROM EMPLOYEE.emp_record_table
WHERE EXP >=10;

#13. Write a query to create a stored procedure to retrieve the details of the employees whose experience is more than three years. 
 -- Take data from the employee record table.
  DELIMITER //
  CREATE procedure getexp_3years ()
  begin
  select *
  from employee.emp_record_table
  where EXP > 3;
  end //
  delimiter ;
  call getexp_3years ();
 
#14. Write a query using stored functions in the project table to check whether the job profile assigned 
-- to each employee in the data science team matches the organization’s set standard.

-- The standard being:
-- For an employee with experience less than or equal to 2 years assign 'JUNIOR DATA SCIENTIST',
-- For an employee with the experience of 2 to 5 years assign 'ASSOCIATE DATA SCIENTIST',
-- For an employee with the experience of 5 to 10 years assign 'SENIOR DATA SCIENTIST',
-- For an employee with the experience of 10 to 12 years assign 'LEAD DATA SCIENTIST',
-- For an employee with the experience of 12 to 16 years assign 'MANAGER'.
DELIMITER //
create FUNCTION profile_assigned (exp int)
returns varchar (50)
deterministic
begin
  declare emp_profile varchar (50) default '';
 if EXP <= 2 then set emp_profile = 'JUNIOR DATA SCIENTIST';
elseif EXP >2 AND EXP<=5  then set emp_profile = 'ASSOCIATE DATA SCIENTIST';
elseif EXP  >5 AND EXP<=10  then set emp_profile = 'SENIOR DATA SCIENTIST';
elseif EXP  >10 AND EXP<=12  then set emp_profile = 'LEAD DATA SCIENTIST';
  elseIF EXP  >12 AND EXP<=16 THEN  set emp_profile = 'MANAGER';
  SET emp_profile= 'UNKNOWN';
  END IF;
  RETURN (emp_profile);
  END //
  DELIMITER ;
  select profile_assigned (10);
  
#15. Create an index to improve the cost and performance of the query to find the employee 
-- whose FIRST_NAME is ‘Eric’ in the employee table after checking the execution plan.
SELECT * FROM  EMPLOYEE.emp_record_table
WHERE FIRST_NAME='Eric';
CREATE INDEX INX_FIRST_NAME
ON EMPLOYEE.emp_record_table(FIRST_NAME(50));
 select * from employee.emp_record_table
where FIRST_NAME='Eric';
 
#16. Write a query to calculate the bonus for all the employees, 
-- based on their ratings and salaries (Use the formula: 5% of salary * employee rating).
SELECT EMP_ID,EMP_RATING,SALARY,(0.05*SALARY*EMP_RATING) AS 'BONUS'
FROM emp_record_table;

#17. Write a query to calculate the average salary distribution based on the continent and country. Take data from the employee record table.
SELECT  COUNTRY,CONTINENT,ROUND(AVG(SALARY),2) AS 'AVG_SALARY'
FROM EMPLOYEE.emp_record_table
GROUP BY COUNTRY,CONTINENT;

