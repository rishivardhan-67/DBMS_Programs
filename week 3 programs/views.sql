-- Creating Students Table: 
CREATE TABLE Students (
    rollno INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT
);



-- Inserting Data into the table Students:
INSERT INTO Students (rollno, name, marks) VALUES
(501, 'jyothi', 90),
(502, 'sai', 95),
(504, 'yamuna', 70),
(505, 'padma', 60),
(503, 'ravi', 80);


-- Displaying Data from the table 
select * from Students;


-- Creating View 
create view my_view as select rollno, name from Students;


-- Display Views and Tables in your login 
select * from my_view; 


-- Inserting a row in view 
insert into my_view values(506,'prathisha');  


-- Display view 
select * from my_view;


-- Displaying Table 
select * from students;


-- Deleting a row in a view 
delete from my_view where rollno=506;


-- Display view 
select * from my_view;


-- Displaying Table 
select * from Students;


-- Change the Structure of the View 
create or replace view my_view as select * from Students;


-- Creating View when base table doesn’t exist 
create or replace force view abc as select * from dummy_table;


-- Creating Read only view 
create view my_view1 as select * from Students with read only;


-- Inserting Data in Read only view 
insert into my_view1 values(503,'prathisha',80);


update my_view1 set name='suma' where rollno=505;


-- Displaying view 
select * from my_view1;


-- Creating View with check option 
create view my_view2 as select * from Students where marks<101 with check option;


-- Inserting a row into view 
insert into my_view2 values(504,'siri',101);


-- Dropping view 
Drop View my_view1;



-- Creating Students Table: 
CREATE TABLE Reserves (
    sid INT,
    bid INT,
    rdate DATE,
    PRIMARY KEY (sid, bid, rdate)
);


-- Inserting Data into the table Reserves:
INSERT INTO Reserves (sid, bid, rdate) VALUES
(22, 101, '1998-10-10'),
(22, 102, '1998-10-10'),
(22, 103, '1998-10-08'),
(22, 104, '1998-10-07'),
(31, 102, '1998-11-10'),
(31, 103, '1998-11-06'),
(31, 104, '1998-11-12'),
(64, 101, '1998-09-05'),
(64, 102, '1998-09-08'),
(74, 103, '1998-09-08');


-- Creating Complex View 
create view myview as select rollno, name, sid, bid from Students, Reserves;


-- Display Views and Tables in your login 
select * from Students, Reserves;


-- Change the Structure of the View 
create or replace view myview as select * from Students, Reserves;


-- Dropping a view 
Drop view myview;