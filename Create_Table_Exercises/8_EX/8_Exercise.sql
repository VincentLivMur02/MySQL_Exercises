-- 8. Write a MySQL query to create a table named job_histry including columns employee_id, start_date, end_date, job_id and department_id and make sure that the value against column end_date will be entered at the time of insertion to the format like '--/--/----'.

CREATE TABLE job_history (
    employee_id DECIMAL(6,0) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL
        CHECK(end_date LIKE "--/--/----"), -- correct
    job_id VARCHAR(255) NOT NULL,
    department_id DECIMAL(4,0) NOT NULL
);