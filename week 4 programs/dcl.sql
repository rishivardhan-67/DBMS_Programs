-- A Solution Demonstrating Data Control Language (DCL) in SQL

-- Create a new user for the student
CREATE USER student_user IDENTIFIED BY password; 
GRANT CREATE SESSION TO student_user; 


-- DBA grants object privileges 
GRANT SELECT, INSERT ON Students TO student_user;

-- student_user accesses Students table 
SELECT * FROM Students; 
INSERT INTO Students VALUES (101, 'John', 'CSE');


-- DBA revokes privilege 
REVOKE INSERT ON Students FROM student_user; 
Now student_user can still SELECT, but cannot INSERT into Students. 


-- B Solutipon Transactiopn Control Language (TCL) in SQL

-- Creating Students Table: 
create table Students ( 
    rno INTEGER, 
    name varchar(30),
    branch varchar(30)
); 


-- COMMIT
-- Inserting Data into the table Students:
INSERT INTO Students VALUES (101, 'Ravi', 'CSE'); 
INSERT INTO Students VALUES (102, 'Anita', 'ECE'); 
COMMIT; 


-- SAVEPOINT
INSERT INTO Students VALUES (103, 'Mahesh', 'IT'); 
SAVEPOINT sp1; 

 
INSERT INTO Students VALUES (104, 'Sita', 'EEE'); 
SAVEPOINT sp2; 

DELETE FROM Students WHERE rno = 101;


-- ROLLBACK
ROLLBACK TO sp1; 
