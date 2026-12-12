-- Day3
-- String Functions
-- upper(),lower()
select emp_id,upper(name) name,dept,salary from staff;
select emp_id,lower(name) name,dept,salary from staff;

-- char
select name, char_length(name) from staff;

-- concat()
select name, concat("Rs.",salary) from staff;

-- format()
select name, concat("Rs.",format(salary,2)) salary from staff;

-- left(),right()
select name, left(name, 3) from staff;
select name, right(name, 3) from staff;

-- date
alter table staff add column join_date date;
select * from staff;
set sql_safe_updates = 0;
update staff set join_date="2026-12-13";
update staff set join_date="2026-12-12" where dept = 'ece';

-- now()
select now();
select date(now());

-- date-format
select date_format(curdate(),"%d-%m-%y");
select date_format(curdate(),"%d-%m-%y") date;

-- date_diff()
select datediff("2026-12-13","2024-11-15") as days;
select datediff(curdate(),"2024-11-15") as days;
-- monthname()
select monthname(curdate());
-- date_add()
select date_add(curdate(), interval 1 day) as "next day";
select date_add(curdate(), interval 2 day) as "next couple of day";
select date_add(curdate(), interval 1 day) as "Last Day";
select date_add(curdate(), interval -1 month) as "Last Month";
select date_add(curdate(), interval 2 month) as "After 2 Months";
select date_add(curdate(), interval 1 week) as "next week";
select date_add(curdate(), interval 1 year) as "next year";

-- SQL Constraints
create table employee(
	id int auto_increment primary key, 
	name varchar(50) not null, 
	email varchar(50) unique,
    job_role varchar(50)  default "Employee",
    salary int check(salary >= 30000)
    );

insert into employee(name,email,job_role,salary) values('Kumar','kk@gmail.com','Manager',45000);
insert into employee(name,email,salary) values('Kumar','kk@gmail.com',45000);
insert into employee(name,email,salary) values('Bala','bb@gmail.com',35000);
select * from employee;



-- foregin key
CREATE TABLE Branch (
    branch_id INT PRIMARY KEY AUTO_INCREMENT,
    br_name VARCHAR(40) NOT NULL,
    address VARCHAR(40)
);

insert into branch(br_name,address) values("Axis Salem","Salem");
insert into branch(br_name,address) values("Axis Erode","Erode");
insert into branch(br_name,address) values("Axis Kovai","Kovai");
insert into branch(br_name,address) values("Axis Chennai","Ch");
insert into branch(br_name,address) values("Axis Banglore","Bn");



-- child table
CREATE TABLE Emp (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(40) NOT NULL,
    job_desc VARCHAR(40),
    salary INT,
    branch_id INT,
    CONSTRAINT fk_branchID
    FOREIGN KEY (branch_id)
    REFERENCES Branch(branch_id)
);

describe emp;
insert into emp(name,job_desc,salary,branch_id) values("Kumar","Hr",700000,2);
insert into emp(name,job_desc,salary,branch_id) values ("lisa","Hr",850000,3);
insert into emp(name,job_desc,salary) values ("kiruthika","Developer",950000);

select * from emp;