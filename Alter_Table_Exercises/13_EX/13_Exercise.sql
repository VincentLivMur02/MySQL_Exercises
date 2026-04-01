-- Write a SQL statement to drop the existing foreign key fk_job_id from job_history table on job_id column which is referencing to the job_id of jobs table.

USE mysql_exercises;

# devo utilizzare il CONSTRAINT ( nome della foreing key )
ALTER TABLE job_history
DROP FOREIGN KEY fk_job_id;