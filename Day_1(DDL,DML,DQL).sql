-- DDL(Data Definishion Lanaguage)

-- CREATE DB Query
-- create database db_name;
create database bala;

-- Create Table Query
-- create table table_name(column_name data-type);
-- text => varchar(letter_size), numeric = int(1-9 digis number)
use bala;
create table employee(emp_id int, name varchar(50), dept varchar(50),salary int);

-- view all tables in db
show tables;

-- show table_name
describe employee;
show columns from employee;

-- show the table full qurey strure
Show create table employee;

-- Table columns manipulation query
-- add new column in table
-- alter table table_name add column column_name data_type;
alter table employee add column phone int;

-- modify datatype of the column in table
-- alter table table_name modify column exisit_column_name new_data_type;
alter table employee modify column phone varchar(15);

-- Rename column name
-- alter table table_name rename column  exisit_column_name to new_column_name;
alter table employee rename column  dept to department;

-- drop column in table
-- alter table table_name remove/drop column column_name;
alter table employee drop column phone;

-- Rename the table name
-- rename table old_name to new_name;
rename table employee to staff;


-- DML (Data Maniplation Language)
-- insert data in table
-- insert into table_name values(value);
insert into staff values(6,"Kumaran","Mech",65000),
						(7,"Ramesh","ECE",55000);

-- remove all data's from table
-- truncate table table_name
truncate table staff;

-- remove table from db
-- drop table table_name
drop table staff;

-- DML (Data Maniplation Language)

create table staff(emp_id int, name varchar(50), dept varchar(50),salary int);
insert into staff values(1,"Kumaran","Mech",65000),
						(2,"Ramesh","ECE",55000),
						(3,"John","IT",45000),
						(4,"Praveen","AI",55000),
						(5,"Suresh","ECE",50000);
                        


-- sql safe mode control query (0->off, 1->on)
set sql_safe_updates = 0;

-- update data in table
-- update table_name set column = value where reference_column = reference_data;
update staff set dept = "ECE" where emp_id = 4;

-- row wise delete data in table
-- delete from table_name where reference_column = reference_data;
delete from staff where name="John";

-- DQL(Data Query Language)

-- view full table data
-- select * from table_name;
-- select * from db.table_name;
select * from staff;

-- view column wise table data
-- select colum_names from table_name;
select name,salary from staff;

-- view row wise table data
-- select * from table_name where reference_column = reference_data;
select * from staff where name = "Ramesh";

-- row and column wise  selection
select name,salary from staff where dept="Mech";

