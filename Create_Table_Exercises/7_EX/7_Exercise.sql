-- 7. Write a MySQL query to create a table named countries including columns country_id, country_name and region_id and make sure that no countries except Italy, India and China will be entered in the table.

CREATE TABLE IF NOT EXISTS countries (
    country_id CHAR(2),
    country_name VARCHAR(255)
    -- CHECK constraint to ensure that only specific country names ('Italy', 'India', 'China') are allowed in this column.
        CHECK(country_name IN ("Italy, India, China")), 
    region_id DECIMAL(10,0)
);

