CREATE TABLE sales(
    id_sale INTEGER PRIMARY KEY,
    date DATE,
    unit_sales BIGINT,
    id_city INTEGER,
    id_food_subcategory INTEGER,
        FOREIGN KEY(id_city)
            REFERENCES cities(id_city),
        FOREIGN KEY(id_food_subcategory)
            REFERENCES food_subcategory(id_food_subcategory)
);