select* from customers;

drop procedure if exists emp;
delimiter //
create procedure emp(in e_id int)
begin
select * from customers where id=e_id;
end //
delimiter ;

call emp(7);

drop trigger if exists changes;
delimiter //
create trigger changes
before insert on customers
for each row
begin
	set new.salary=new.salary+1000;
end //
delimiter ;

select * from customers;

insert into customers values(8, "Ragul",22,"Salem",4000);

create table cust_audit(old_id int,old_salary int,new_salary int,
change_time datetime);

delimiter //
create trigger audit
after update on customers
for each row
begin
	insert into cust_audit values(old.id,old.salary,new.salary,now());
end //
delimiter ;

update customers set salary=8000 where id=8;
select * from cust_audit;
show tables;
select * from emp3;

select empno,ename,job,row_number() over
(partition by job order by sal) as number from emp3;

select empno,ename,job,rank() over
( order by sal desc) as number from emp3;

select empno,ename,job,dense_rank() over
( order by sal desc) as number from emp3;

select empno,ename,job,sal,lead(sal) over
( order by sal) as number from emp3;

select empno,ename,job,sal,lag(sal) over
( order by sal) as number from emp3;

select deptno,job,sum(sal) from emp3
group by deptno,job with rollup;
