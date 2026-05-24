
---window_function


---------syntax

SELECT column,
window_function() OVER(
PARTITION BY column
ORDER BY column
)
FROM table;

------


SELECT emp_id, emp_dept, salary,
MAX(salary) OVER(PARTITION BY emp_dept) AS max_salary_in_dept
FROM ucd.employee;



alter table ucd.employee rename to employees;

--Find Highest Salary in Each Department

WITH ranked_emp AS
(
SELECT emp_id,
       emp_dept,
       salary,
       ROW_NUMBER() OVER(PARTITION BY emp_dept ORDER BY salary DESC) AS rn
FROM ucd.employees
)

SELECT *
FROM ranked_emp
WHERE rn = 1;

