
/* Inserted data into into table using INSERT INTO keyword */

INSERT INTO users (username, firstName, lastName, age)
VALUES ('jdoe', 'John', 'Doe', 35),
('asmith', 'Alice', 'Smith', 44),
 ('bdoe', 'Bob', 'Doe', 33),
 ('cjohnson', 'Charlie', 'Johnson', 41),
 ('dlee', 'David', 'Lee', 19),
 ('ejones', 'Eve', 'Jones', 30),
 ('fkim', 'Frank', 'Kim', 15),
 ('gwhite', 'Grace', 'White', 22),
 ('hwang', 'Henry', 'Wang', 19),
 ('ijones', 'Ivy', 'Jones', 50),
 ('jdoe', 'John', 'Doe', 65),
 ('klee', 'Kevin', 'Lee', 62),
 ('lchen', 'Linda', 'Chen', 24),
 ('mlee', 'Michael', 'Lee', 29),
 ('nkim', 'Nancy', 'Kim', 18),
 ('ojohnson', 'Oscar', 'Johnson', 40),
 ('pchen', 'Peter', 'Chen', 55),
 ('qwang', 'Quincy', 'Wang', 28),
 ('rjones', 'Rachel', 'Jones', 37),
 ('slee', 'Sam', 'Lee', 21),
 ('tkim', 'Tina', 'Kim', 26);
 

 /* Updated table using update keyword */

update users set firstName = 'Jane', lastname = 'Doe'
where username = 'jdoe';

update users set firstName = 'Jane' where lastname = 'Doe';

/* Deleted record from table */

delete from users where username = 'jdoe';

/* Using Select * from displayed att record from table */

select * from users; 

select firstName, lastName from users where lastName = 'Doe';

/* AND condition */

select * from users where lastName = 'Doe' AND firstName = 'John';

/* OR condition */

select * from users where lastName = 'Doe' OR firstName = 'John';

select * from users where lastName = 'Doe' AND NOT firstName = 'John';

/* Grouped conditioned together */

select * from users where lastName = 'Doe' AND 
(firstName = 'John' OR firstName = 'Jane');

/* Using AS keyword creating alias for a column */

select firstName AS First, lastName AS Last from users;

/* Created calculated field in the SELECT statement by combining other fields and used alias to name new column*/

SELECT username, age + 10 AS ageIn10Years from users;

/* Concatination of two strings using cancat function and used alias AS to name a new column */

SELECT concat(firstName, ' ', lastName) AS fullName from users;

/* Returns lenght of a string */

SELECT length(firstName) from users;

/* Converts string to uppercase */

SELECT upper(firstName) from users;

/* converts string to lowercase */

SELECT lower(firstName) from users;

/* Returns a substring of a string */

select substring(firstName, 1, 3) AS Substring from users;

/* removes leading and trailing whitespace from a string */

select trim(firstName) AS Trimmed_firstNames from users;

/* Sorted age in descending order */

select * from users ORDER BY age DESC;

/* Sorted multiple columns in ascending order */

select * from users ORDER BY lastName ASC, firstName ASC;

/* Limiting the number of rows returned with LIMIT */

select * from users LIMIT 5;

/* retrives next five users starting from 6th user */

select * from users LIMIT 5 OFFSET 5;

/* combining LIMIT, OFFSET, ORDER BY to create paging functionality */

select * from users ORDER BY lastName ASC LIMIT 10 OFFSET 20;