-- 5. Write a MySQL query to insert 3 rows by a single insert statement.

# Wrong answere
/*INSERT INTO countries (country_id, country_name, region_id)
VALUES (
    ("9G", "France", NULL),
    ("G7", "Spain", 56),
    ("45", "USA", NULL)
);*/

INSERT INTO countries 
VALUES
    ("9G", "France", NULL),
    ("G7", "Spain", 56),
    ("45", "USA", NULL);

SELECT * FROM countries;