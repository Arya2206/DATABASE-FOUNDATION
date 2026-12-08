create table terminals (
	terminal_no int primary key,
	terminal_name varchar(100)
);
create table counters (
	counter_id serial primary key,
	counter_name varchar(100),
	terminal_no int,
	
		foreign key (terminal_no)
		references terminals (terminal_no)
		on update set null 
		on delete set null
);
