create table zones (
	zone_no int primary key,
	zone_name varchar(100) not null 
);
create table drivers (
	driver_id serial primary key,
	driver_name varchar(100) not null,
	zone_no int default 999,
	
		foreign key (zone_no)
		references zones(zone_no)
		on update set default

)
