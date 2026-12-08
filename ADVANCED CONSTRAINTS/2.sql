create table enclosures (
	enclosure_id int primary key,
	name varchar(100) not null
);
create table caretakers (
	caretaker_id serial primary key,
	caretaker_name varchar(100) not null,
	enclosure_id int,
	constraint fk_enclosure
		foreign key (enclosure_id)
		references enclosures (enclosure_id)
	on delete set null
 );
