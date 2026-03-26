-- 6. Write a MySQL query to create a table named jobs including columns job_id, job_title, min_salary, max_salary and check whether the max_salary amount exceeding the upper limit 25000. 

CREATE TABLE jobs (
    job_id CHAR(2),
    job_title VARCHAR(255),
    min_salary DECIMAL(6,0),
    max_salary DECIMAL(6,0),
    CHECK(max_salary <= 25000)
);

ALTER TABLE jobs MODIFY COLUMN job_id CHAR(2) NOT NULL;
ALTER TABLE jobs MODIFY COLUMN job_title VARCHAR(255) NOT NULL;
