-- 6. Write a MySQL query insert rows from country_new table to countries table.

/*Here is the rows for country_new table. Assume that, the countries table is empty.

+------------+--------------+-----------+
| COUNTRY_ID | COUNTRY_NAME | REGION_ID |
+------------+--------------+-----------+
| C0001      | India        |      1001 |
| C0002      | USA          |      1007 |
| C0003      | UK           |      1003 |
+------------+--------------+-----------+*/


#Wrong answere
/*INSERT INTO country_new (country_id, country_name, region_id)
VALUES
    ("C1", "India", 1001),
    ("C2", "USA", 1007),
    ("C3", "UK", 1003)
AS SELECT * FROM countries;
*/

INSERT INTO countries
SELECT * FROM country_new;
