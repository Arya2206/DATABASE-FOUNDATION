create table members (
	member_id serial,
	name varchar(100) not null,
	age int check (age < 120),
	weight decimal(5,2) check (weight > 0)
);
