-- 4. Write a MySQL query to insert NULL values against region_id column for a row of countries table.

INSERT INTO countries
VALUES (
    "3M", "Germany", "34", "Russia"
);

SELECT * FROM countries;

INSERT INTO countries (country_id, country_name, region_id)
VALUES ("23", "Russia", NULL);