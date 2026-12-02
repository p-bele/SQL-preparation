-- this is a classic SELF-JOIN exercise. The logic is that you have to bring to the right of each employee his manager.
-- It can be solved in two ways. 1) The most optimised is with an INNER/ LEFT JOIN. 2) A correlated subquery could be used as well (a bit slower)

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
