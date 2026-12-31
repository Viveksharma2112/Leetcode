CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT
BEGIN
  RETURN (
      # Write your MySQL query statement below.
    with ranked as(
        select * ,
        Dense_Rank() over(order by salary desc) as rnk
        from Employee
    )
    select Distinct salary as getNthHighestSalary from ranked
    where rnk = N
 

  );
END