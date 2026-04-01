-- Write a SQL statement to drop the index indx_job_id from job_history table.

USE mysql_exercises;

ALTER TABLE job_history
DROP INDEX indx_job_id;