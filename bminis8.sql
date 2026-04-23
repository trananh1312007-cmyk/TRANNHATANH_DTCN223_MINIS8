create database companydb;
use companydb;

create table department(
	dept_id int auto_increment primary key,
    dept_name varchar(50) not null,
    location varchar(100)
);

create table employee(
	emp_id int primary key auto_increment,
    emp_name varchar(100) not null,
    gender int default 1,
    birth_date date,
    salary decimal(10,2),
    dept_id int,
    foreign key (dept_id) references department(dept_id)
);

create table project(
	project_id int auto_increment primary key,
    project_name varchar(150) not null,
    emp_id int,
	foreign key (emp_id) references employee(emp_id),
    start_date date default (current_date),
    end_date date
);

-- câu 2
alter table employee
add column email varchar(100) unique;

alter table project
modify column project_name varchar(200);

alter table project
add constraint chk_project_date 
check (end_date >= start_date);

-- câu 3 
insert into department (dept_name, location) values
('IT', 'Ha Noi'),
('HR', 'HCM'),
('Marketing', 'Da Nang');

insert into employee (emp_name, gender, birth_date, salary, dept_id, email) values
('Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
('Tran Thi B', 0, '1995-05-20', 1200, 1, 'b@gmail.com'),
('Le Minh C', 1, '1988-10-10', 2000, 2, 'c@gmail.com'),
('Pham Thi D', 0, '1992-12-05', 1800, 3, 'd@gmail.com');

insert into project (project_name, emp_id, start_date, end_date) values
('Website Redesign', 1, '2024-01-01', '2024-06-01'),
('Recruitment System', 3, '2024-02-01', '2024-08-01'),
('Marketing Campaign', 4, '2024-03-01', null);

update employee
set salary = salary + 200
where dept_id = 1;

update project
set end_date = '2024-12-31'
where end_date is null;

delete from project
where start_date < '2024-02-01';