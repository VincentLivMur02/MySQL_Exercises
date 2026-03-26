-- 1. Write a MySQL query to insert a record with your own value into the table countries against each columns.

/* Here is the structure of the table "countries".

+--------------+---------------+------+-----+---------+-------+
| Field        | Type          | Null | Key | Default | Extra |
+--------------+---------------+------+-----+---------+-------+
| COUNTRY_ID   | varchar(2)    | YES  |     | NULL    |       |
| COUNTRY_NAME | varchar(40)   | YES  |     | NULL    |       |
| REGION_ID    | decimal(10,0) | YES  |     | NULL    |       |
+--------------+---------------+------+-----+---------+-------+	
*/

INSERT INTO countries (country_id, country_name, region_id)
VALUES ("IT","Italy",10.00);

SELECT * FROM countries;