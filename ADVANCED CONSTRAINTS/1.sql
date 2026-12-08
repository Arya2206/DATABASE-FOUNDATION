create table tournaments (
	tournament_id int primary key,
	name varchar(100) not null 
);
create table teams (
	team_id serial primary key,
	team_name varchar(100) not null,
	tournament_id int,
	
		foreign key(tournament_id)
		references tournaments (tournament_id)
	on delete cascade 
);
