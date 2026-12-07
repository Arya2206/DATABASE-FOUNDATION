-- Write your query here...
create table employees (
	emp_id INT,
	emp_name VARCHAR(50),
	city VARCHAR(50) DEFAULT 'Delhi',
	salary NUMERIC(10,2) DEFAULT 30000.00
);
