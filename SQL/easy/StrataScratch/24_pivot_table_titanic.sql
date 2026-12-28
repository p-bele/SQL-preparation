-- make a report showing survivors and non-survivors by passenger class
SELECT
    survived,
    SUM(CASE WHEN pclass = 1 THEN 1 ELSE 0 END) AS first_class,
    SUM(CASE WHEN pclass = 2 THEN 1 ELSE 0 END) AS second_class,
    SUM(CASE WHEN pclass = 3 THEN 1 ELSE 0 END) AS thrid_class
FROM titanic
GROUP BY survived
ORDER BY survived ASC;

/*
Final result (Pivot per survived):

| survived | first_class | second_class | thrid_class |
| 0        | 11          | 6            | 42          |
| 1        | 10          | 12           | 19          |

*/
