-- 3. Write a MySQL query to create duplicate of countries table named country_new with all structure and data.

/* Here is the structure of the table "countries".

+--------------+---------------+------+-----+---------+-------+
| Field        | Type          | Null | Key | Default | Extra |
+--------------+---------------+------+-----+---------+-------+
| COUNTRY_ID   | varchar(2)    | YES  |     | NULL    |       |
| COUNTRY_NAME | varchar(40)   | YES  |     | NULL    |       |
| REGION_ID    | decimal(10,0) | YES  |     | NULL    |       |
+--------------+---------------+------+-----+---------+-------+	 
*/

# Wrong answere
/*INSERT INTO countries AS country_new (country_id, country_name, region_id)  
VALUES ("4T", "Slovakia", 19.80);*/

CREATE TABLE IF NOT EXISTS country_new
AS SELECT * FROM countries;