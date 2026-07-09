CREATE TABLE sales(
    id_sale INTEGER PRIMARY KEY,
    date DATE,
    unit_sales BIGINT,
    id_city INTEGER,
        FOREIGN KEY(id_city)
            REFERENCES cities(id_city)
);