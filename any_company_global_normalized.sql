CREATE TABLE food_category (
    id_food_category INTEGER PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE food_subcategory (
    id_food_subcategory INTEGER PRIMARY KEY,
    name VARCHAR(100),
    id_food_category INTEGER,
    FOREIGN KEY(id_food_category)
        REFERENCES food_category(id_food_category)
);

CREATE TABLE continent (
    id_continent INTEGER PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE countries (
    country_code CHAR(5) PRIMARY KEY,
    country VARCHAR(50),
    id_continent INTEGER,
    FOREIGN KEY(id_continent)
        REFERENCES continent(id_continent)
);

CREATE TABLE cities(
    id_city INTEGER PRIMARY KEY,
    city VARCHAR(100),
    country_code CHAR(5),
    FOREIGN KEY(country_code)
        REFERENCES countries(country_code)
);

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



INSERT INTO continent(name)
VALUES
('Europe'),
('North America'),
('South America'),
('Oceania');


INSERT INTO countries(country_code, country, id_continent)
VALUES
('BEL', 'Belgium', 1),
('BRA', 'Brazil', 3),
('CAN', 'Canada', 2),
('DEU', 'Germany', 1),
('DNK', 'Denmark', 1),
('FRA', 'France', 1),
('IRL', 'Ireland', 1),
('USA', 'United States', 2),
('URY', 'Uruguay', 3),
('WSM', 'Samoa', 4);


INSERT INTO cities(city, country_code)
VALUES
('Brussels', 'BEL'),
('Rio de Janeiro', 'BRA'),
('Vancouver', 'CAN'),
('Berlin', 'DEU'),
('Copenhagen', 'DNK'),
('Paris', 'FRA'),
('Dublin', 'IRL'),
('Washington D.C.', 'USA'),
('Montevideo', 'URY'),
('Apia', 'WSM');


INSERT INTO food_Category(name)
VALUES
('Beverages'),
('Dairy'),
('Meats, eggs, and nuts'),
('Fruits'),
('Commercially prepared items');

INSERT INTO food_Subcategory(name,id_food_category)
VALUES
('Carbonated non-alcoholic',1),
('Low-fat milk', 2),
('Nuts and seeds raw', 3),
('Fruit juice', 4),
('Packaged nuts', 5),
('Canned fruit juice',4),
('Not sweet canned (soups, sauces and more)', 5),
('Sweet ready-to-eat (bakeryitems)',5),
('Not sweet packaged, snacks', 5),
('Sweet frozen (ice cream)', 5);

INSERT INTO sales(date, unit_sales, id_city, id_food_subcategory)
VALUES
('2021-10-06', 1906983 , 1, 1),
('2021-10-13', 652432000, 2, 2),
('2021-11-10', 354097000, 3, 3),
('2021-11-24', 132004000, 4, 4),
('2021-12-07', 80125000, 5, 5),
('2021-12-15', 754945000, 6, 4),
('2021-12-22', 112873000, 7, 5),
('2022-01-07', 90086000, 8, 5),
('2022-01-15', 140941000, 9, 5),
('2022-01-22', 6000000, 10, 5);

/* 
Pendiente: Realizar tablas intermedias, se requieren de 2, el orden entre las tablas es alfabético
Revisar como usar country_code como PRIMARY KEY en TABLE Country
 */
/* 
Orden correcto de inserción de datos: De la Tabla mas fuerte a la mas débil
- Continent
- Countries
- Cities
- Food_Category
- Food_Subcategory
- Sales 
*/