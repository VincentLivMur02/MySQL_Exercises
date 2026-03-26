-- 2. Write a MySQL query to insert one row into the table countries against the column country_id and country_name.

/*Here is the structure of the table "countries".

+--------------+---------------+------+-----+---------+-------+
| Field        | Type          | Null | Key | Default | Extra |
+--------------+---------------+------+-----+---------+-------+
| COUNTRY_ID   | varchar(2)    | YES  |     | NULL    |       |
| COUNTRY_NAME | varchar(40)   | YES  |     | NULL    |       |
| REGION_ID    | decimal(10,0) | YES  |     | NULL    |       |
+--------------+---------------+------+-----+---------+-------+	
*/

INSERT INTO countries (country_id, country_name)
VALUES ("D5", "Denmark");

SELECT * FROM countries;