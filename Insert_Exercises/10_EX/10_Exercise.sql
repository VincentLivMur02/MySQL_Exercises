-- 10. Write a MySQL query to insert rows into the table countries in which the value of country_id column will be unique and auto incremented.


CREATE TABLE IF NOT EXISTS countries (
    country_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    country_name VARCHAR(255) NOT NULL,
    region_id DECIMAL(10,0) NOT NULL
)

INSERT INTO countries (country_name, region_id)
VALUES ("Portugal", 102);
INSERT INTO countries (country_name, region_id)
VALUES ("Japan", 3);




