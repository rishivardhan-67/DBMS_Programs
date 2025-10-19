-- Creating Sailors Table: 
CREATE TABLE Sailors (
    sid INT PRIMARY KEY,
    sname VARCHAR(20),
    age INT,
    rating INT
);


-- Inserting Data into the table Sailors:
INSERT INTO Sailors (sid, sname, age, rating) VALUES
(22, 'Dustin', 33, 7),
(29, 'Brutus', 33, 1),
(31, 'Lubber', 55, 8),
(32, 'Andy', 25, 8),
(58, 'Horatio', 35, 7),
(64, 'Zorba', 35, 10),
(71, 'Ravi', 25, 1),
(74, 'Art', 35, 2),
(85, 'Bob', 25, 3),
(95, 'Rusty', 35, 10);


-- Creating Boats Table:
CREATE TABLE Boats (
    bid INT PRIMARY KEY,
    bname VARCHAR(20),
    bcolor VARCHAR(10)
);



-- Inserting Data into the table Boats:
INSERT INTO Boats (bid, bname, bcolor) VALUES
(101, 'Interlake', 'Blue'),
(102, 'Interlake', 'Red'),
(103, 'Marine', 'Red'),
(104, 'Clipper', 'Green');



-- Creating Reserves Table:
CREATE TABLE Reserves (
    sid INT,
    bid INT,
    rdate DATE,
    PRIMARY KEY (sid, bid, rdate),
    FOREIGN KEY (sid) REFERENCES Sailors(sid),
    FOREIGN KEY (bid) REFERENCES Boats(bid)
);


-- Inserting Data into the table Reserves:
INSERT INTO Reserves (sid, bid, rdate) VALUES
(22, 101, '1998-10-10'),
(22, 103, '1998-10-10'),
(22, 104, '1998-10-08'),
(31, 102, '1998-11-10'),
(31, 103, '1998-11-06'),
(64, 101, '1998-09-05'),
(64, 102, '1998-09-08'),
(74, 103, '1998-09-08');



-- Displaying Data from the table 

SELECT * FROM Sailors;

SELECT * FROM Boats;

SELECT * FROM Reserves;


-- Find the names of sailors who have reserved a red or a green boat 
select s.sname from sailors s, reserves r,boats b where s.sid=r.sid and b.bid=r.bid and 
b.bcolor='Red'  
UNION  
select s1.sname from sailors s1,reserves r1,boats b1 where s1.sid=r1.sid and r1.bid=b1.bid and 
b1.bcolor='Green'; 


-- Find the names of sailors who have reserved a red or a green boat 
select s.sname from sailors s, reserves r,boats b where s.sid=r.sid and b.bid=r.bid and 
b.bcolor='Red' 
UNION all 
select s1.sname from sailors s1,reserves r1,boats b1 where s1.sid=r1.sid and r1.bid=b1.bid and  
b1.bcolor='Green'; 



-- Find the names of sailors who have reserved both a red and green boat. 
select s.sname from sailors s, reserves r,boats b where s.sid=r.sid and b.bid=r.bid and 
b.bcolor='Red'  
INTERSECT 
select s1.sname from sailors s1,reserves r1,boats b1 where s1.sid=r1.sid and r1.bid=b1.bid and 
b1.bcolor='Green'; 



-- Find the names of sailors who have reserved a red boat but not a green 
-- boat 
select s.sname from sailors s, reserves r,boats b where s.sid=r.sid and b.bid=r.bid and 
b.bcolor='Red'  
MINUS 
select s1.sname from sailors s1,reserves r1,boats b1 where s1.sid=r1.sid and r1.bid=b1.bid and 
b1.bcolor='Green';