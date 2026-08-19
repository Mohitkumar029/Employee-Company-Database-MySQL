show databases;
create database project2;
use project2;
-- *********************************************************** 
-- table 1______________________________________________________ 
create table department(
did varchar(33) primary key,
dname varchar(33),
location varchar(33)
);
-- *************************************************************
-- table 2 ______________________________________________________  
create table employee (
eid varchar(33) primary key,
ename varchar(33),
egender varchar(33),
did varchar(33),
managerid varchar(33),
join_date date,
salary int,

foreign key (did) references department (did),
foreign key (managerid) references  employee(eid)
);
show tables;
-- *********************************************************************
-- table 3. ___________________________________________________________
 
create table project (
pid varchar(33) primary key,
pname varchar(33),
did varchar(33),
start_date date,
end_date date,
budget int,
foreign key (did) references department(did)
);
-- *****************************************************************
-- table 4 .____________________________________________________
create table employee_project (
epid varchar(33) primary key,
eid varchar(33),
pid varchar(33),
role varchar(33),
hours_worked int,

foreign key (eid) references employee (eid),
foreign key (pid) references project (pid)
);
-- *********************************************************************
-- table 5. _______________________________________________________

create table attendance (
aid varchar(33),
eid varchar(33),
att_date date,
status varchar(33),
foreign key (eid) references employee (eid)
); 

show tables;
-- *****************************************************
-- data inserting in department table
INSERT INTO department VALUES ('D1', 'IT',         'Bangalore');
INSERT INTO department VALUES ('D2', 'HR',         'Delhi');
INSERT INTO department VALUES ('D3', 'Finance',    'Mumbai');
INSERT INTO department VALUES ('D4', 'Marketing',  'Pune');
INSERT INTO department VALUES ('D5', 'Sales',      'Hyderabad');
select* from department;
-- *****************************************************
-- data inserting in employee table
select* from employee;

INSERT INTO employee VALUES ('E1',  'Rajesh',  'male',   'D1', NULL, '2015-01-10', 95000);
INSERT INTO employee VALUES ('E2',  'Amit',    'male',   'D1', 'E1', '2018-03-15', 65000);
INSERT INTO employee VALUES ('E3',  'Priya',   'female', 'D1', 'E1', '2019-06-20', 60000);
INSERT INTO employee VALUES ('E4',  'Rahul',   'male',   'D1', 'E2', '2021-02-11', 45000);
INSERT INTO employee VALUES ('E5',  'Sneha',   'female', 'D1', 'E2', '2022-07-19', 42000);
INSERT INTO employee VALUES ('E6',  'Vikas',   'male',   'D2', NULL, '2016-05-23', 80000);
INSERT INTO employee VALUES ('E7',  'Pooja',   'female', 'D2', 'E6', '2020-09-12', 50000);
INSERT INTO employee VALUES ('E8',  'Arjun',   'male',   'D2', 'E6', '2021-11-01', 48000);
INSERT INTO employee VALUES ('E9',  'Nisha',   'female', 'D3', NULL, '2017-08-14', 85000);
INSERT INTO employee VALUES ('E10', 'Karan',   'male',   'D3', 'E9', '2019-12-05', 55000);
INSERT INTO employee VALUES ('E11', 'Meena',   'female', 'D3', 'E9', '2022-01-22', 43000);
INSERT INTO employee VALUES ('E12', 'Suresh',  'male',   'D4', NULL, '2018-04-18', 70000);
INSERT INTO employee VALUES ('E13', 'Kavita',  'female', 'D4', 'E12','2020-06-30', 47000);
INSERT INTO employee VALUES ('E14', 'Deepak',  'male',   'D5', NULL, '2019-10-09', 72000);
INSERT INTO employee VALUES ('E15', 'Anjali',  'female', 'D5', 'E14','2021-05-17', 46000);

-- *****************************************************
-- data inserting in project table
INSERT INTO project VALUES ('P1', 'Website Redesign',   'D1', '2024-01-01', '2024-06-30', 500000);
INSERT INTO project VALUES ('P2', 'Mobile App',          'D1', '2024-02-15', '2024-08-15', 800000);
INSERT INTO project VALUES ('P3', 'HR Portal',           'D2', '2024-01-10', '2024-05-10', 300000);
INSERT INTO project VALUES ('P4', 'Payroll System',      'D3', '2024-03-01', '2024-09-01', 600000);
INSERT INTO project VALUES ('P5', 'Ad Campaign',         'D4', '2024-02-01', '2024-04-30', 200000);
INSERT INTO project VALUES ('P6', 'Sales Dashboard',     'D5', '2024-01-20', '2024-07-20', 400000);


-- *****************************************************
-- data inserting in employee_project table

INSERT INTO employee_project VALUES ('EP1',  'E2',  'P1', 'Developer',   180);
INSERT INTO employee_project VALUES ('EP2',  'E2',  'P2', 'Tester',      120);
INSERT INTO employee_project VALUES ('EP3',  'E3',  'P1', 'Team Lead',   200);
INSERT INTO employee_project VALUES ('EP4',  'E4',  'P1', 'Developer',   160);
INSERT INTO employee_project VALUES ('EP5',  'E5',  'P2', 'Developer',   140);
INSERT INTO employee_project VALUES ('EP6',  'E7',  'P3', 'HR Analyst',  100);
INSERT INTO employee_project VALUES ('EP7',  'E8',  'P3', 'Developer',   150);
INSERT INTO employee_project VALUES ('EP8',  'E10', 'P4', 'Developer',   170);
INSERT INTO employee_project VALUES ('EP9',  'E11', 'P4', 'Analyst',     130);
INSERT INTO employee_project VALUES ('EP10', 'E13', 'P5', 'Designer',    90);
INSERT INTO employee_project VALUES ('EP11', 'E15', 'P6', 'Developer',   110);
INSERT INTO employee_project VALUES ('EP12', 'E10', 'P6', 'Consultant',  60);


-- *****************************************************
-- data inserting in attendance table

INSERT INTO attendance VALUES ('A1',  'E2',  '2024-03-01', 'Present');
INSERT INTO attendance VALUES ('A2',  'E2',  '2024-03-02', 'Present');
INSERT INTO attendance VALUES ('A3',  'E2',  '2024-03-03', 'Absent');
INSERT INTO attendance VALUES ('A4',  'E3',  '2024-03-01', 'Present');
INSERT INTO attendance VALUES ('A5',  'E3',  '2024-03-02', 'Present');
INSERT INTO attendance VALUES ('A6',  'E3',  '2024-03-03', 'Present');
INSERT INTO attendance VALUES ('A7',  'E4',  '2024-03-01', 'Leave');
INSERT INTO attendance VALUES ('A8',  'E4',  '2024-03-02', 'Present');
INSERT INTO attendance VALUES ('A9',  'E7',  '2024-03-01', 'Present');
INSERT INTO attendance VALUES ('A10', 'E7',  '2024-03-02', 'Absent');
INSERT INTO attendance VALUES ('A11', 'E10', '2024-03-01', 'Present');
INSERT INTO attendance VALUES ('A12', 'E10', '2024-03-02', 'Present');
INSERT INTO attendance VALUES ('A13', 'E13', '2024-03-01', 'Leave');
INSERT INTO attendance VALUES ('A14', 'E15', '2024-03-01', 'Present');
INSERT INTO attendance VALUES ('A15', 'E15', '2024-03-02', 'Present');

-- **********************************************************************************
show procedure status where db = database();

delimiter &&
create procedure get_data()
begin
select * from department d inner join  employee e on d.did = e.did
inner join attendance a on e.eid = a.eid
inner join project p on d.did = p.did
inner join employee_project ep on e.eid = ep.eid; 
end&& 
delimiter ;
call get_data();

-- Basic Level ⭐ (Q1-Q5)
-- Q1. Show all employees with their name, gender, and salary
select ename,egender,salary from employee;

-- ************************************************************ 
-- Q2. Show all employees from "IT" department
select * from employee e inner join department d on d.did = e.did where d.dname = "it";

-- ********************************************************************* 
-- Q3. Show all employees whose salary is greater than 50000

select * from employee where salary > 50000;

-- ********************************************************
-- Q4. Show all projects with budget more than 400000
select * from project where budget > 400000;

-- ***************************************************************
-- Q5. Show all employees who joined after 2020-01-01
select * from employee where  year (join_date) > 2020;

-- ********************************************************* 
-- Intermediate Level ⭐⭐⭐ (Q6-Q12)

-- Q6. Show employee name and their department name using JOIN
select e.ename,d.dname from department d inner join  employee e on d.did = e.did
inner join attendance a on e.eid = a.eid
inner join project p on d.did = p.did
inner join employee_project ep on e.eid = ep.eid group by e.ename,d.dname; 
select* from employee;
-- Q7. Show department wise total employees count
select d.did,d.dname,count(e.eid) from department d
inner join employee e on d.did = e.did group by d.did,d.dname;

-- Q8. Show department wise average salary, only where avg salary > 50000

select d.dname, avg(e.salary) from department d inner join  employee e on d.did = e.did
inner join attendance a on e.eid = a.eid
inner join project p on d.did = p.did
inner join employee_project ep on e.eid = ep.eid group by d.dname having avg(e.salary) > 50000; 
call get_data();

-- Q9. Show employee name and project name they are working on — JOIN through employee_project

select e.ename,p.pname as total from department d inner join  employee e on d.did = e.did
inner join attendance a on e.eid = a.eid
inner join project p on d.did = p.did
inner join employee_project ep on e.eid = ep.eid group by e.ename,p.pname ; 

-- Q10. Show project name and total employees working on each project
select p.pname, count(e.eid) as total from department d inner join  employee e on d.did = e.did
inner join attendance a on e.eid = a.eid
inner join project p on d.did = p.did
inner join employee_project ep on e.eid = ep.eid group by p.pname; 

-- Q11. Show employees who are NOT working on any project (use LEFT JOIN)
select * from employee e left join employee_project ep on e.eid = ep.eid where ep.eid is null;

-- Q12. Show total hours worked by each employee across all projects

call get_data();
select e.eid,e.ename,sum(ep.hours_worked) from employee e inner join 
employee_project ep on e.eid = ep.eid group by e.eid,e.ename ; 

-- ****************************************************************
-- Q13. Show employee name and their manager name using Self-Join
select e.ename as employee_name ,m.ename as manager_name from employee e
inner join employee m on e.managerid = m.eid ;

-- Q14. Show employees who don't have any manager (top-level employees)
select * from employee where managerid is null;

-- Q15. Show manager name and count of employees reporting to them
select  m.ename as manager_name ,count(e.eid) as total_employee from employee e
inner join employee m on e.managerid = m.eid group by m.ename ;
select* from employee;

-- ******************************************************************** 
-- Advanced Level ⭐⭐⭐⭐ (Q16-Q20)
-- Q16. Show employee name, project name, and role for employees working as "Developer"

select e.ename,p.pname ,ep.role from department d inner join  employee e on d.did = e.did
inner join attendance a on e.eid = a.eid
inner join project p on d.did = p.did
inner join employee_project ep on e.eid = ep.eid where ep.role = "developer" group by e.ename,p.pname ,ep.role  ;

-- Q17. Show attendance count (Present/Absent/Leave) for each employee

select e.eid, e.ename, count(if (at.status="present",1,null)) as total_present,
count(if (at.status="absent",1,null)) as total_absent,
count(if (at.status="leave",1,null)) as total_leave
 from employee e inner join attendance at on e.eid = at.eid group by e.eid,e.ename;

-- Q18. Show employees who were "Absent" more than 0 times, along with their absent count

select  e.ename, count(if(at.status ='absent',1,null)) as total_absent from employee e
inner join attendance at on e.eid = at.eid where at.status ="absent"  group by e.ename having total_absent > 0 ;

-- Q19. Show department wise total project budget
select d.did,sum(p.budget) as total from department d inner join project p using(did) group by d.did;

-- Q20. Show top 3 highest paid employees along with their department name
select d.did,d.dname,e.ename, max(e.salary) as result from department d 
inner join employee e using (did) group by d.did,d.dname,e.ename  order by result desc limit 3;

call get_data();
