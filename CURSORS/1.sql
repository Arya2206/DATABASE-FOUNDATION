CREATE OR REPLACE FUNCTION update_employee_salaries_by_department(
    dept_name VARCHAR,
    increment_percentage NUMERIC
) RETURNS VOID AS $$
declare
	emp_cursor cursor for
		select employee_id,salary
		from employees
		where department = dept_name;
	emp_record record;
begin
	open emp_cursor;
	loop
		fetch emp_cursor into emp_record;
		exit when not found;
		update employees
		set salary = emp_record.salary * (1+(increment_percentage / 100.0))
		where employee_id = emp_record.employee_id;
	end loop;
	close emp_cursor;
end;
    
    
    
    
$$ LANGUAGE plpgsql;
