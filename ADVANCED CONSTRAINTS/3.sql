create table departments (
	dept_id int primary key,
	dept_name varchar(100) not null 
);
create table employees (
	emp_id serial primary key,
	emp_name varchar(50) not null,
	dept_id int default 999,
	
		foreign key (dept_id)
	references departments (dept_id)
	on delete set default
);
