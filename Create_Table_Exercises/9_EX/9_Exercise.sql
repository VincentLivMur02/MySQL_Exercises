-- 9. Write a MySQL query to create a table named countries including columns country_id,country_name and region_id and make sure that no duplicate data against column country_id will be allowed at the time of insertion.


-- CREATE TABLE IF NOT EXISTS countries (

    -- country_id CHAR(2) NOT NULL
       -- CHECK(country_id LIKE country_id),
    -- country_name VARCHAR(255) NOT NULL,
    -- region_id DECIMAL(10,0) NOT NULL
-- );

CREATE TABLE IF NOT EXISTS countries (
    country_id CHAR(2) NOT NULL,
    country_name VARCHAR(255) NOT NULL,
    region_id DECIMAL(10,0) NOT NULL,
    UNIQUE(country_id)
);