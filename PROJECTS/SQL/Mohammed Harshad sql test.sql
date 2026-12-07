use company_db;

# SECTION A :

create table company (
employee_id int primary key,
first_name varchar(50),
department varchar(50),
salary decimal(10,2)
);

insert into company values
(101,' Anil','Sales',55000),
(102,'Divya ','Marketing',48000),
(103,'Rahul','Sales',62000),
(104,'Meera','IT',45000),
(105,'Priya','IT',47000),
(106,' Anil','Sales',55000),
(107,'',NULL,NULL),
(108,NULL,'Marketing',40000),
(109,'Kiran','',52000),
(110,'Neha','HR',NULL);

# 1 :
select first_name,department,salary from company;

# 2 :
select employee_id,salary from company where salary > 50000;

# 3 :
select distinct department
from company
where department is not null;

# 4 :
select employee_id,first_name,salary from company order by salary desc;

# 5 :
select department, count(*) as total_employee 
from company
group by department 
having department is not null;

# 6 :
select department,count(*) as employee
from company
group by department
having count(*) > 1;

# 7 :
select employee_id,avg(salary) as avg_salary
from company
group by employee_id
having avg(salary) is not null;

# 8 :
select first_name,salary,
      case 
          when salary >= 60000 then 'High'
          when salary >= 45000 then 'Medium'
          when salary is NULL then 'Unknown'
          else 'Low'
	  end as salary_category
from company;
          
# SECTION B :

create table students (
student_id int primary key,
student_name varchar(50),
course varchar(50),
city varchar(50),
marks int
);

insert into students values 
(201,'Amina','Data Science','Malappuram',85),
(202,'Rahul','Python','Calicut',72),
(203,'Neha','Data Science','Kochi',90),
(204,'','Python','Malappuram',65),
(205,'Arjun','SQL','Calicut',NULL),
(206,'Amina','Data Science','Malappuram',85),
(207,NULL,'Python','Kochi',78),
(208,'Sana ','','Calicut',88),
(209,'Vishnu',NULL,NULL,70),
(210,'','Data Science','Malappuram',NULL);

# 9 :
select 
    sum(student_name is null) as student_null,
    sum(course is null) as course_null,
    sum(city is null) as city_null,
	sum(marks is null) as marks_null
from students;

# 10 :
select 
     sum(student_name is null or student_name = '') as empty_student
from students;

# 11 :
select count(*) as dulicate_groups
from (
   select student_name,course,city,marks
   from students
   group by student_name,course,city,marks
   having count(*) > 1
) as duplicate_group;

# 12 :
select student_name as origianl_name,
     trim(student_name) as trim_student
from students;

# 13 :
select student_id,student_name,
coalesce(marks,0) as no_null
from students;

# 14 :
select student_id,student_name,course as original_student,
     trim(student_name) as trim_student,
     trim(course) as trim_course
from students;

# 15 :
select * from students
where course is null;

set sql_safe_updates = 0;
delete from students
where course is null;

   
     
     
  





