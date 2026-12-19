create database E_Learning_db;
Use E_learning_db;
Create table Learner_details
(learner_id int primary key, Student_name varchar(50), County varchar(50));
insert into learner_details(Learner_id,Student_name,County) 
values (111,'John david','New York'),
(112,'Harry potter','Suffolk'),
(113,'Johny depp','Queens'),
(114,'John cena','Miami'),
(115,'Donald trump','Los Angeles');
select * from Learner_details;
create table courses_details(course_id int primary key, course_name varchar(50), category varchar(50), Price decimal(10,2));
insert into courses_details(course_id,course_name,category,Price)
values(121,'Mathematics','Advanced',1300),
(122,'Computer Science','Beginner',1300),
(123,'Social Studies','Intermediate',1200),
(124,'Physical Education','Advanced',1150),
(125,'Music','Beginner',1000);
select * from courses_details;
CREATE TABLE Purchase_info (
    Purchase_id INT PRIMARY KEY,
    Learner_id INT,
    Course_id INT,
    Quantity INT,
    Purchase_date DATE DEFAULT (CURRENT_DATE),    
    FOREIGN KEY (Learner_id) REFERENCES Learner_details(Learner_id),
    FOREIGN KEY (Course_id) REFERENCES Courses_details(Course_id));
    Select * from Purchase_info;
    insert into Purchase_info(Purchase_id,Learner_id,Course_id,Quantity,Purchase_date)
    values(100,111,121,1,'2026-06-01'),
    (101,112,122,21,'2026-07-01'),
    (102,113,123,3,'2026-08-01'),
    (103,114,124,1,'2026-09-01'),
    (104,115,124,2,'2026-10-01');
    Select * from Purchase_info;
    truncate table purchase_info;
    SELECT
    l.Student_name AS Learner_name,
    c.course_name AS Subject_name,
    FORMAT(p.quantity * c.price, 2) AS Total_amount
FROM Learner_details AS l
JOIN Purchase_info AS p
    ON l.learner_id = p.learner_id
JOIN courses_details AS c
    ON p.course_id = c.course_id;
    select * from purchase_info;
    insert into Purchase_info(Purchase_id,Learner_id,Course_id,Quantity,Purchase_date)
    values(100,111,121,1,'2026-06-01'),
    (101,112,122,21,'2026-07-01'),
    (102,113,123,3,'2026-08-01'),
    (103,114,124,1,'2026-09-01'),
    (104,115,124,2,'2026-10-01');
    Select * from Purchase_info;
    SELECT
    l.Student_name AS Learner_name,
    c.course_name AS Subject_name,
    FORMAT(p.quantity * c.price, 2) AS Total_amount
FROM Learner_details AS l
inner join Purchase_info AS p
    ON l.learner_id = p.learner_id
inner JOIN courses_details AS c
    ON p.course_id = c.course_id
ORDER BY (p.quantity * c.price) DESC;
SELECT l.Student_name,c.course_name,p.quantity
FROM Learner_details l
LEFT JOIN Purchase_info p
ON l.learner_id = p.learner_id
LEFT JOIN courses_details c
ON p.course_id = c.course_id;
SELECT l.Student_name,c.course_name,p.quantity
FROM Learner_details l
RIGHT JOIN Purchase_info p
ON l.learner_id = p.learner_id
RIGHT JOIN courses_details c
ON p.course_id = c.course_id;
Select l.learner_id as ID, l.Student_name as name,l.County as County,
Sum(p.Quantity*c.price) as Total_spendings 
from Learner_details l
Join Purchase_info p on l.learner_id=p.Learner_id
JOIN courses_details c ON p.course_id = c.course_id
GROUP BY l.learner_id,l.Student_name,l.County;
SELECT c.course_name,
SUM(p.quantity) AS Total_Quantity
FROM courses_details c
JOIN Purchase_info p
ON c.course_id = p.course_id
GROUP BY c.course_id,c.course_name
ORDER BY Total_Quantity DESC
limit 3;
SELECT c.category,
SUM(p.quantity * c.price) AS Total_Revenue,
COUNT(DISTINCT p.learner_id) AS Unique_Learners
FROM courses_details c
JOIN Purchase_info p
ON c.course_id = p.course_id
GROUP BY c.category;
SELECT l.Student_name,
COUNT(DISTINCT c.category) AS category_Count
FROM Learner_details l
JOIN Purchase_info p
ON l.learner_id = p.learner_id
JOIN courses_details c
ON p.course_id = c.course_id
GROUP BY l.learner_id,l.Student_name
HAVING COUNT(DISTINCT c.category) > 0;
SELECT
l.Student_name,
l.county,
SUM(p.quantity * c.price) AS Total_Spending
FROM Learner_details l
JOIN Purchase_info p
ON l.learner_id = p.learner_id
JOIN courses_details c
ON p.course_id = c.course_id
GROUP BY l.learner_id,l.Student_name,l.county
HAVING Total_Spending >
(
SELECT AVG(county_spending)
FROM
(
SELECT
l2.county,
sUM(p2.quantity*c2.price) county_spending
FROM Learner_details l2
JOIN Purchase_info p2
ON l2.learner_id=p2.learner_id
JOIN courses_details c2
ON p2.course_id=c2.course_id
WHERE l2.county=l.county
GROUP BY l2.learner_id
) x
);
INSERT INTO Learner_details(Learner_id,Student_name,county)
VALUES
(119,'Jacky chan','New York'),
(116,'James bond','Suffolk');    