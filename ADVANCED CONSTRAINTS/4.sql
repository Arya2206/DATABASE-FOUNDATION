create table routes (
	route_no int primary key,
	route_name varchar(100) not null 
);
create table stops(
	stop_id serial primary key,
	stop_name varchar(100) not null,
	route_no int,
	
		foreign key(route_no)
		references routes (route_no)
		on update cascade 
);
