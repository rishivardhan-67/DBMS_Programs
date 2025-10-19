-- Create Employees Table
CREATE TABLE employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept VARCHAR(50),
    salary INT,
    hired_date DATE
);


-- Insert sample data into Employees Table
INSERT INTO employees (first_name, last_name, dept, salary, hired_date) VALUES 
('Alice', 'Kumar', 'R&D', 80000, '2020-03-15'),
('Bob', 'Sharma', 'Sales', 60000, '2019-08-01'),
('Carol', 'Kumar', 'R&D', 85000, '2021-02-10'),
('Dave', 'Patel', 'Marketing', 55000, '2018-11-20'),
('Eve', 'Sharma', 'Sales', 62000, '2022-01-05');


-- A solution to delete an employee
-- Delete employee with emp_id = 4 (Dave Patel)
DELETE FROM employees WHERE emp_id = 4;


-- display remaining employees
SELECT * FROM employees;


-- B solution of dropping the table
-- Drop a secondary index 
DROP INDEX idx_lastname ON employees; 


 -- Recreate if needed 
CREATE INDEX idx_lastname ON employees(last_name); 


-- If you need to rebuild all indexes on a MySQL table: 
ALTER TABLE employees ENGINE=InnoDB; 