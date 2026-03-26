-- 9. Write a MySQL query to insert a record into the table countries to ensure that, a country_id and region_id combination will be entered once in the table.


# Wrong answere
/*INSERT INTO countries
VALUES("85", "Germany", 43);*/

CREATE TABLE IF NOT EXISTS countries ( 
country_id integer NOT NULL,
country_name varchar(40) NOT NULL,
region_id integer NOT NULL,
PRIMARY KEY (country_id,region_id)
);

INSERT INTO countries VALUES("5C","Germany", 185);