alter table product_reviews rename to reviews;
alter table reviews alter column rating type smallint;
alter table reviews drop column comment;
alter table reviews rename column product_id to item_id;
