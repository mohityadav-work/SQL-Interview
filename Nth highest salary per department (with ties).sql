
-- Table: employees(emp_id, dept_id, salary); departments(dept_id, dept_name)
-- Task: Return the 2nd highest distinct salary per department. Departments with fewer than 2 distinct salaries must still appear with NULL.
use database SQLInterview;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    dept_id INT,
    salary DECIMAL(10,2),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO departments (dept_id, dept_name)
VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Sales'),
(5, 'Marketing');

INSERT INTO employees (emp_id, dept_id, salary)
VALUES
-- IT: Multiple employees with tied salaries
(101, 1, 90000),
(102, 1, 80000),
(103, 1, 80000),
(104, 1, 70000),
(105, 1, 60000),

-- HR: Only one distinct salary
(106, 2, 50000),
(107, 2, 50000),
(108, 2, 50000),

-- Finance: Exactly two distinct salaries
(109, 3, 100000),
(110, 3, 90000),
(111, 3, 90000),

-- Sales: Three distinct salaries
(112, 4, 75000),
(113, 4, 65000),
(114, 4, 55000)

-- Marketing: No employees
;

-- m1

with ranked as
(select
d.dept_name, e.salary , dense_rank() over(partition by d.dept_name order by e.salary desc) as rnk

from 
   employees e 
       join departments d on e.dept_id = d.dept_id)

select distinct dept_name, salary
from ranked
where rnk = 2
;