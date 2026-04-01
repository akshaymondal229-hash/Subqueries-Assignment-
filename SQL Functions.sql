SELECT name
FROM employee
WHERE salary > (SELECT AVG(salary) FROM employee);


SELECT name
FROM employee
WHERE department_id = (
    SELECT department_id
    FROM employee
    GROUP BY department_id
    ORDER BY AVG(salary) DESC
    LIMIT 1
);




SELECT DISTINCT name
FROM employee
WHERE emp_id IN (SELECT emp_id FROM sales);




SELECT name
FROM employee
WHERE emp_id = (
    SELECT emp_id
    FROM sales
    ORDER BY sale_amount DESC
    LIMIT 1
);




SELECT name
FROM employee
WHERE salary > (
    SELECT salary FROM employee WHERE name = 'Shubham'
);





SELECT name
FROM employee
WHERE department_id = (
    SELECT department_id FROM employee WHERE name = 'Abhishek'
);




SELECT DISTINCT department_id
FROM employee
WHERE salary > 60000;




SELECT department_name
FROM department
WHERE department_id = (
    SELECT department_id
    FROM employee
    WHERE emp_id = (
        SELECT emp_id
        FROM sales
        ORDER BY sale_amount DESC
        LIMIT 1
    )
);





SELECT DISTINCT name
FROM employee
WHERE emp_id IN (
    SELECT emp_id
    FROM sales
    WHERE sale_amount > (SELECT AVG(sale_amount) FROM sales)
);





SELECT SUM(sale_amount) AS total_sales
FROM sales
WHERE emp_id IN (
    SELECT emp_id
    FROM employee
    WHERE salary > (SELECT AVG(salary) FROM employee)
);




SELECT name
FROM employee
WHERE emp_id NOT IN (SELECT emp_id FROM sales);



SELECT department_id
FROM employee
GROUP BY department_id
HAVING AVG(salary) > 55000;




SELECT d.department_name
FROM department d
JOIN employee e ON d.department_id = e.department_id
JOIN sales s ON e.emp_id = s.emp_id
GROUP BY d.department_name
HAVING SUM(s.sale_amount) > 10000;




SELECT name
FROM employee
WHERE emp_id = (
    SELECT emp_id
    FROM sales
    ORDER BY sale_amount DESC
    LIMIT 1 OFFSET 1
);



SELECT name
FROM employee
WHERE salary > (SELECT MAX(sale_amount) FROM sales);



