CREATE TABLE food_subcategory (
    id_food_subcategory INTEGER PRIMARY KEY,
    name VARCHAR(100),
    id_food_category INTEGER,
    FOREIGN KEY(id_food_category)
        REFERENCES food_category(id_food_category)
);