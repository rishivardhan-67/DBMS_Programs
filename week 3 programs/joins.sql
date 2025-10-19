-- Creating tb1 Table: 
create table tb1 ( 
    rno INTEGER, 
    name varchar(30),
    marks INTEGER
); 


-- Inserting Data into the table tb1:
insert into tb1 values(503, 'Suma', 40);  
insert into tb1 values(504, 'Raju', 70); 
insert into tb1 values(505, 'Ramu', 45);  
insert into tb1 values(501, 'Abhi', 50);
insert into tb1 values(502, 'Ravi', 60); 


-- Creating tb2 Table: 
create table tb2 ( 
    rno INTEGER, 
    fee INTEGER   
);


-- Inserting Data into the table tb2:
insert into tb2 values(501, 150000);  
insert into tb2 values(502, 5000); 
insert into tb2 values(503, 10000);  
insert into tb2 values(504, 25000);


-- Displaying Data from the table 
select * from tb1;

select * from tb2;


-- Inner Join 
select *from tb1 inner join tb2 on tb1.rno=tb2.rno; 

-- OR use below query also
-- select *from tb1 join tb2 on tb1.rno=tb2.rno; 


-- Left Outer Join 
 select * from tb1 left outer join tb2 on tb1.rno=tb2.rno; 


-- Right outer join 
select * from tb1 right outer join tb2 on tb1.rno=tb2.rno;


-- Natural join 
select *from tb1 natural join tb2;


-- Cross join 
select *from tb1 cross join tb2;         
-- or use the below query 
-- select * from tb1,tb2; 


-- Self Join: 
select t1.rno, t2.name from tb1 t1,tb1 t2 where t1.rno=t2.rno;


-- EQUI Join: 
select * from tb1,tb2 where tb1.rno=tb2.rno;