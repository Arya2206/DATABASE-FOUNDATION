create table subscribers (
	subscriber_id serial,
	name varchar(100) not null,
	email varchar(100) unique,
	phone varchar(15),
	city varchar(50)
);
