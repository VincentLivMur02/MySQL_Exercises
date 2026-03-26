-- 1. Write a SQL statement to change the email column of employees table with 'not available' for all employees.

CREATE TABLE IF NOT EXISTS employees (
    employee_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL, 
    phone_number FLOAT(25)
);

INSERT INTO employees (employee_id, first_name, last_name, email, phone_number)
VALUES (1, "Jhon", "Born", "jhonBorn@gmail.com", 339.4454);

UPDATE employees SET email = "not available";




