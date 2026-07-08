CREATE TABLE countries (
    country_code CHAR(5) PRIMARY KEY,
    country VARCHAR(50),
    id_continent INTEGER,
    FOREIGN KEY(id_continent)
        REFERENCES continent(id_continent)
);