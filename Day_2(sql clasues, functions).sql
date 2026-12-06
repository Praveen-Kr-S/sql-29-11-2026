create table students(id int, name varchar(50), phone varchar(15),password int);
insert into students values(1,'Praveen','7418529636',12345),
							(2,'Bala','8527419635',65428),
							(4,'Farhana','6543219878',65428),
							(3,'Naveen','8527419635',32165);
                            
select * from students;

-- sql clauses
-- where
select * from students where name = 'BALA';
-- AND
select * from students where name = 'farhana' and password = 65428;
-- OR
insert into staff values(11,'gowshik raja','ece',70800),
							(12,'vasanthan','ece',89000),
							(13,'kumar','ece',48000);
select * from staff;
select * from staff where dept = 'CSE' or dept = 'Civil' or dept = 'Mech';
-- Not
select * from staff where dept not in ('mech','civil');
select * from staff where dept in ('mech','civil');

-- between
select * from staff where salary between 45000 and 65000;

-- limit 
select * from staff limit 4;

-- like
select * from staff where name like 'p%';
select * from staff where name like '_a%';

-- distinct
select distinct dept from staff;

-- order by
select * from staff order by name asc;
select * from staff order by name desc;

select * from staff order by salary desc;
select * from staff order by salary asc;

select * from staff where dept = 'ece' order by salary desc;

-- group by
select dept, count(name) from staff group by dept;

-- having
select dept, count(name) from staff group by dept having count(name) > 3;
select dept, count(name) from staff group by dept having count(name) < 3;


-- sql build in functions
-- math / numeric function

-- count()
select count(*) from staff;
select count(*) total_rows from staff;
select dept,count(*) total_ece_rows from staff where dept = 'ece';

-- avg()
select dept,avg(salary) from staff where dept = 'ece';

-- SUM()
select dept,SUM(salary) ece_dept_total_amount from staff where dept = 'ece';

-- max(), min()
select dept,max(salary) max_salary_amount from staff where dept = 'ece';
select max(salary) max_salary_amount from staff;
select min(salary) max_salary_amount from staff;
select * from staff where salary = (select max(salary) max_salary_amount from staff);
select * from staff where salary = (select min(salary) from staff);






