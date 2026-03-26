-- 8. Write a MySQL query to insert one row in jobs table to ensure that no duplicate value will be entered in the job_id column.

CREATE TABLE IF NOT EXISTS jobs ( 
job_id INT NOT NULL UNIQUE PRIMARY KEY, 
job_title VARCHAR(35) NOT NULL, 
min_salary DECIMAL(6,0),
max_salary DECIMAL(6,0)
);

INSERT INTO jobs 
VALUES(123, "Officer", 10000, 30000);