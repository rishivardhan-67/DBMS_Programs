-- Create Employees Table
CREATE TABLE employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept VARCHAR(50),
    salary INT,
    hired_date DATE
);

-- A solution to insert a new employee
-- Insert sample data into Employees Table
INSERT INTO employees (first_name, last_name, dept, salary, hired_date) 
VALUES ('Frank','Kumar','R&D',78000,'2024-07-01'); 


-- B solution to update a new employee
-- Updating a non-indexed column (e.g., salary when salary is not indexed alone) — index 
-- impact is minimal. 
UPDATE employees SET salary = salary + 2000 WHERE last_name = 'Sharma'; 


-- Updating an indexed column (e.g., last_name) — index entries must be updated. 
UPDATE employees SET last_name = 'Sharma-Old' WHERE emp_id = 2; 