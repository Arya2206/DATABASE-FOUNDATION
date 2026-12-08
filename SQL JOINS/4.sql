select
	employee_id,
	name,
	department_id,
	project_id,
	project_name
from
	employees
natural join
	projects;
