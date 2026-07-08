CREATE TABLE cities(
    id_city INTEGER PRIMARY KEY,
    city VARCHAR(100),
    country_code CHAR(5),
    FOREIGN KEY(country_code)
        REFERENCES countries(country_code)
);