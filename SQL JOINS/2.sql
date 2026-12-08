select
	a.accessory_name,
	a.type,
	d.dress_name,
	d.color
from
	dresses d
right join
	accessories a on d.dress_id = a.dress_id;
