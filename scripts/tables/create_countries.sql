CREATE TABLE countries (
    country_code CHAR(5) PRIMARY KEY,
    name VARCHAR(50),
    id_continent INTEGER,
    FOREIGN KEY(id_continent)
        REFERENCES continent(id_continent)
);