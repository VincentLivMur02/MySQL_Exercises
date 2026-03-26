-- 7. Write a MySQL query to insert one row in jobs table to ensure that no duplicate value will be entered in the job_id column

/*INSERT INTO jobs (job_id, job_title, min_salary, max_salary)
VALUES ("01", "Accuntant", 5000, 30000);*/

-- 7. Write a MySQL query to insert one row in jobs table to ensure that no duplicate value will be entered in the job_id column

DROP TABLE IF EXISTS jobs;

CREATE TABLE jobs ( 
job_id INT NOT NULL UNIQUE , 
job_title VARCHAR(35) NOT NULL, 
min_salary DECIMAL(6,0),
max_salary DECIMAL(6,0)
);

INSERT INTO jobs 
VALUES(1, "Accountant", 10000, 30000);