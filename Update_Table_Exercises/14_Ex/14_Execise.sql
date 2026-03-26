--  Write a SQL statement to add an index named indx_job_id on job_id column in the table job_history.

USE mysql_exercises;

CREATE INDEX indx_job_id ON job_history ( job_id );

SHOW INDEX FROM job_history;

