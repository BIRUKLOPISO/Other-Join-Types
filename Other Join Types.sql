
-- left join
SELECT e.first_name, b.branch_name
FROM employee e
LEFT JOIN branch b ON e.emp_id = b.mgr_id;

-- right join

SELECT e.first_name, b.branch_name
FROM employee e
RIGHT JOIN branch b ON e.emp_id = b.mgr_id;


-- FULL OUTER JOIN

SELECT e.first_name, b.branch_name
FROM employee e
LEFT JOIN branch b ON e.emp_id = b.mgr_id
UNION
SELECT e.first_name, b.branch_name
FROM employee e
RIGHT JOIN branch b ON e.emp_id = b.mgr_id;

-- cross join
SELECT b.branch_name, s.supply_type
FROM branch b
CROSS JOIN (SELECT DISTINCT supply_type FROM branch_supplier) s;

-- SELF JOIN
select s.first_name, e.first_name  as Suppervisor
from employee e 
join employee s on s.super_id = e.emp_id;







