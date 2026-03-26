-- 11. Write a MySQL query to insert records into the table countries to ensure that the country_id column will not contain any duplicate data and this will be automatically incremented and the column country_name will be filled up by 'N/A' if no value assigned for that column.


# Wrong answere
/*CREATE TABLE IF NOT EXISTS countries (
    country_id INT NOT NULL UNIQUE AUTO_INCREMENT PRIMARY KEY,
    country_name VARCHAR(255) NOT NULL,
    region_id INT NOT NULL,
    CHECK(country_name = "N/A")
);

INSERT INTO countries (country_name, region_id)
VALUES ("Nepal", 23);
*/

CREATE TABLE IF NOT EXISTS countries (
    country_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    country_name VARCHAR(255) NOT NULL DEFAULT "N/A",
    region_id INT NOT NULL
);

INSERT INTO countries VALUES (890, "Australia", 2345);
INSERT INTO countries(region_id) VALUES(109); -- 891 | N/A | 2345
INSERT INTO countries(country_name,region_id) VALUES("Norway", 121); -- 892 | Norway | 121


