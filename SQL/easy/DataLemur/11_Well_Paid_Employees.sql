--could use an INNER JOIN as well (optimal)
SELECT 
  emp.employee_id,
  emp.name
FROM employee emp LEFT JOIN employee mgr
  ON emp.manager_id = mgr.employee_id
WHERE emp.salary > mgr.salary;

--correlated subquery
/*
SELECT 
  emp.employee_id,
  emp.name
FROM employee emp
WHERE emp.salary > (SELECT mgr.salary 
                    FROM employee mgr
                    WHERE emp.manager_id=mgr.employee_id)
;
*/
