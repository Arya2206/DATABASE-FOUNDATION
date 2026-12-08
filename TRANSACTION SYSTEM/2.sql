begin;
update accounts
set balance = balance - 500
where account_name  = 'David';

update accounts
set balance = balance + 500
where account_name = 'Ramana';

commit;
rollback;
