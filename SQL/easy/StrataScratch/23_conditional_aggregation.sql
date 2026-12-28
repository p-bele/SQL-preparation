SELECT
  SUM(salary) AS total_payroll,
  SUM(CASE WHEN department = 'HR' THEN salary ELSE 0 END) AS hr_payroll
FROM techcorp_workforce;
