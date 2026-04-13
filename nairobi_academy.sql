-- NAIROBI ACADEMY PROJECT

-- 1. Creating the Schema
create schema nairobi_academy;

-- Set path to the new schema
set search_path to nairobi_academy;

show search_path;

--2. Create tables (DDL - create, alter, drop, truncate)

-- Students table
create table students (
	student_id INT primary key,
	first_name VARCHAR(50) not null,
	last_name VARCHAR(50) not null,
	gender VARCHAR(1),
	date_of_birth DATE,
	class VARCHAR(10),
	city VARCHAR(50)
);

-- Subjects table
create table subjects(
	subject_id INT primary key,
	subject_name VARCHAR(100) not null unique,
	department VARCHAR(50),
	teacher_name VARCHAR(100),
	credits INT
);

-- Create exam_results
create table exam_results(
	result_id INT primary key,
	student_id INT not null,
	subject_id INT not null,
	marks INT not null,
	exam_date DATE,
	grade VARCHAR(2)
);

-- Alter students table
alter table students add column phone_number VARCHAR(20);

-- Alter table subjects
alter table subjects rename column credits to credit_hours;

-- Alter table students 
alter table students drop column phone_number;


-- 3. Fill the database (DML - insert, update, delete)

-- Insert students into students table
INSERT INTO students (student_id, first_name, last_name, gender, date_of_birth, class, city)
VALUES
    (1,  'Amina',   'Wanjiku', 'F', '2008-03-12', 'Form 3', 'Nairobi'),
    (2,  'Brian',   'Ochieng', 'M', '2008-07-25', 'Form 4', 'Mombasa'),
    (3,  'Cynthia', 'Mutua',   'F', '2008-11-25', 'Form 3', 'Kisumu'),
    (4,  'David',   'Kamau',   'M', '2008-02-18', 'Form 4', 'Nairobi'),
    (5,  'Esther',  'Akinyi',  'F', '2008-06-30', 'Form 2', 'Nakuru'),
    (6,  'Felix',   'Otieno',  'M', '2008-09-14', 'Form 2', 'Eldoret'),
    (7,  'Grace',   'Mwangi',  'F', '2008-01-22', 'Form 3', 'Nairobi'),
    (8,  'Hassan',  'Adbi',    'M', '2008-04-09', 'Form 4', 'Mombasa'),
    (9,  'Ivy',     'Chebet',  'F', '2008-12-10', 'Form 2', 'Nakuru'),
    (10, 'James',   'Kariuki', 'M', '2008-08-17', 'Form 3', 'Nairobi');


select * from students;

-- Insert sublects into subjects table
INSERT INTO subjects (subject_id, subject_name, department, teacher_name, credit_hours)
VALUES
    (1,  'Mathematics',      'Sciences',   'Mr. Njoroge',  4),
    (2,  'English',          'Languages',  'Ms. Adhiambo', 3),
    (3,  'Biology',          'Sciences',   'Ms. Otieno',   4),
    (4,  'History',          'Humanities', 'Mr. Waweru',   3),
    (5,  'Kiswahili',        'Languages',  'Ms. Nduta',    3),
    (6,  'Physics',          'Sciences',   'Mr. Kamande',  4),
    (7,  'Geography',        'Humanities', 'Ms. Chebet',   3),
    (8,  'Chemistry',        'Sciences',   'Ms. Muthoni',  4),
    (9,  'Computer Studies', 'Sciences',   'Mr. Oduya',    3),
    (10, 'Business Studies', 'Humanities', 'Ms. Wangari',  3);


-- Insert exam results
INSERT INTO exam_results (result_id, student_id, subject_id, marks, exam_date, grade)
VALUES
    (1,  1, 1, 78, '2024-03-15', 'B'),
    (2,  1, 2, 85, '2024-03-16', 'A'),
    (3,  2, 1, 92, '2024-03-15', 'A'),
    (4,  2, 3, 55, '2024-03-17', 'C'),
    (5,  3, 2, 49, '2024-03-16', 'D'),
    (6,  3, 4, 71, '2024-03-18', 'B'),
    (7,  4, 1, 88, '2024-03-15', 'A'),
    (8,  4, 6, 63, '2024-03-19', 'C'),
    (9,  5, 5, 39, '2024-03-20', 'F'),
    (10, 6, 9, 95, '2024-03-21', 'A');

-- Confirm correct data entry
select * from students;
select * from subjects;
select * from exam_results;

-- UPDATE student record
update students 
set city = 'Nairobi'
where student_id = 5;

-- UPDATE exam_results
update exam_results
set marks = 59
where result_id = 5;

-- DELETE records from a table
delete from exam_results where result_id = 9;


-- 3. QUERYING THE DATA

-- Find all students in Form 4
select * from students
where class = 'Form 4';

-- Subjects in the science department
select * from subjects
where department = 'Sciences';

-- Find all exam results where marks >= 70
select * from exam_results
where marks >= 70;

-- Find all female students 
select * from students
where gender = 'F';

-- Find all students in Form 3 and from Nairobi
select * 
from students
where city = 'Nairobi'
	and class = 'Form 3';

-- Select all students in Form 2 or Form 4
select *
from students
where class = 'Form 2'
	or class = 'Form 4';


-- Range, Membership & Search Operations

-- Exam results where maerks are between 50 and 80
select *
from exam_results
where marks between 50 and 80; -- range inclusive

-- Exams that took place between 15th March 2024 and 18th
select *
from exam_results
where exam_date between '2024-03-15' and '2024-03-18';

-- Students who live in Nairobi, Mombasa, Kisumu
select *
from students
where city in ('Nairobi', 'Mombasa', 'Kisumu');

-- Students who are not in form 2 or form 3
select *
from students
where class not in ('Form 2', 'Form 3');

-- Students whose first name starts with letter 'A' or 'E'
select *
from students
where first_name like 'A%'
	or first_name like 'E%';

-- Subjects whose subject name contains the word 'Studies'
select subject_name
from subjects
where subject_name like '%Studies%';


-- Count
-- How many students are enrolled in form 3
select * from students;

select
	count(class) as form_3_students	
from students
where class = 'Form 3';

-- Exam results with a mark of >= 70
select * from exam_results;

select 
	count(*) as above_70_students
from exam_results
where marks >= 70;


-- CASE WHEN
-- Label exam results with grade description

select
	result_id,
	marks,
	grade,
case
	when marks >= 80 then 'Distinction'
	when marks >= 60 then 'Merit'
	when marks >= 40 then 'Pass'
	else 'Fail'
end as performance
from exam_results;

-- Student level
select 
	student_id,
	first_name,
	class,
case 
	when (class = 'Form 3' or class = 'Form 4') -- enclose and or in parenthensis to avoid unwanted results
	then 'Senior'
	else 'Junior'
end as student_level
from students;


	







