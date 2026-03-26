-- Write a SQL statement to add a foreign key on job_id column of job_history table referencing to the primary key job_id of jobs table.

USE mysql_exercises;

# devo cambiare il data type nella tabella corrente per far si che la foreing key funzioni correttamente
ALTER TABLE job_history 
MODIFY job_id INT;

# dava errore perchè non c'era lo stesso data type
ALTER TABLE job_history
ADD FOREIGN KEY ( job_id ) REFERENCES jobs ( job_id ); 

DESCRIBE jobs;
DESCRIBE job_history;
