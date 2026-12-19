181. Employees Earning More Than Their Managers
Easy
Topics
premium lock icon
Companies
SQL Schema
Pandas Schema
Table: Employee

+-------------+---------+
| Column Name | Type    |
+-------------+---------+
| id          | int     |
| name        | varchar |
| salary      | int     |
| managerId   | int     |
+-------------+---------+
id is the primary key (column with unique values) for this table.
Each row of this table indicates the ID of an employee, their name, salary, and the ID of their manager.
 

Write a solution to find the employees who earn more than their managers.

Return the result table in any order.

The result format is in the following example.

 

Example 1:

Input: 
Employee table:
+----+-------+--------+-----------+
| id | name  | salary | managerId |
+----+-------+--------+-----------+
| 1  | Joe   | 70000  | 3         |
| 2  | Henry | 80000  | 4         |
| 3  | Sam   | 60000  | Null      |
| 4  | Max   | 90000  | Null      |
+----+-------+--------+-----------+
Output: 
+----------+
| Employee |
+----------+
| Joe      |
+----------+
Explanation: Joe is the only employee who earns more than his manager.

use online_order;
create table Employee(
   id int primary key,
   name varchar(255),
   salary int,
   managerId int 
);

insert Employee values(1,'Joe',70000,3),
                      (2,'Henry',80000,4),
                      (3,'Sam',60000,NULL),
                      (4,'Max',90000,NULL);
select * from employee;

select m.name
from employee as e
join employee as m
on e.id = m.managerId
where e.salary < m.salary;

select e.name
from employee as e
join employee as m
on m.managerId = e.id 
where e.salary > m.salary;
