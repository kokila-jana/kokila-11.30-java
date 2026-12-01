left join dept on employee.e_id=dept.e_id
union all
select employee.name,employee.salary,dept.dept_id
from employee
right join dept on employee.e_id=dept.e_id;

select * from employee;
create view ee as select * from employee;
select * from ee;
select * from employee where salary<=50000;
create view min_sal as select * from employee where salary<=50000;
select *  from min_sal;
set sql_safe_updates=0;
update min_sal set salary=25000 where name="kokila"; 


select * from employees;

use first_class;
select * from emp3;

select deptno from emp3 where deptno=10;
select * from emp3 where deptno in
(select deptno from emp3 where deptno=10);

select * from emp3 where deptno not in
(select deptno from emp3 where deptno=10);

select job from emp3 where job="salesman";
select empno,ename from emp3 where job in
(select job from emp3 where job="salesman");

select max(sal) from emp3;
select * from emp3 where sal in (select min(sal) from emp3);

select sal from emp3 where  sal>3000;
select * from emp3 where sal< all
(select sal from emp3 where  sal>=3000);
