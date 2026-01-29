use internship
-- 1.Create salary data inside the employees table.
create table emp (
    emp_id int primary key,
    emp_name varchar(50),
    department varchar(50),
    salary int
);

INSERT INTO emp (emp_id, emp_name, department, salary) VALUES
(1, 'Alice', 'IT', 70000),
(2, 'Bob', 'IT', 60000),
(3, 'Charlie', 'HR', 50000),
(4, 'Diana', 'HR', 55000),
(5, 'Eve', 'Finance', 80000),
(6, 'Frank', 'Finance', 75000);


-- 2.Write a subquery to find employees earning more than average salary.
select * from emp where salary > (select avg(salary) from emp)
-- 3.Use subqueries inside WHERE, FROM, and SELECT clauses.
-- subquery from
select department, avg_salary
from (
    select department, avg(salary) as avg_salary
    from emp
    group by department
) dept_avg;
-- select
select emp_name,
       salary,
       (select avg(salary) from employees) as avg_salary
from emp;
-- where
select * from emp where salary > (select avg(salary) from emp)

-- 4.Compare subquery results with equivalent JOIN-based queries.
select e.emp_name, e.salary
from emp e
join (
    select avg(salary) as avg_salary
    from emp
) a
on e.salary > a.avg_salary;

-- 5.Implement correlated subqueries and observe performance differences.
select emp_name, department, salary
from emp e
where salary > (
    select avg(salary)
    from emp
    where department = e.department
);

-- 6.Analyze execution flow of nested queries.
select emp_name
from emp
where salary > (
    select avg(salary)
    from emp
);

-- 7.Identify situations where subqueries are unavoidable.
select emp_name
from emp e
where not exists (
    select 1
    from emp
    where department = e.department
    and salary > e.salary
);



