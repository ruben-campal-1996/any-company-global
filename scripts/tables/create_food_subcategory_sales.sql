CREATE TABLE food_subcategory_sales(
    id_food_subcategory INTEGER,
    id_sale INTEGER,

    FOREIGN KEY(id_food_subcategory)
        REFERENCES food_subcategory(id_food_subcategory),
    FOREIGN KEY(id_sale)
        REFERENCES sales(id_sale)
)