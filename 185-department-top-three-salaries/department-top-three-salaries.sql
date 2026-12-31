# Write your MySQL query statement below
with ranked as (
    select id , name , salary, departmentId,Dense_Rank() over(partition by departmentId order by salary desc)as rnk

    from Employee
)
select d.name as Department , e.name as Employee,e.salary as Salary from Department d
join ranked e on
d.id = e.departmentId
where e.rnk <=3;