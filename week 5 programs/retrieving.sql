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


-- Now query using an indexed column last_name: 
EXPLAIN SELECT * FROM employees WHERE last_name = 'Sharma'; 
SELECT * FROM employees WHERE last_name = 'Sharma';
