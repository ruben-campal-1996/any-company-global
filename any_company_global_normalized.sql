CREATE TABLE Food_Category (
    id_food_category INTEGER PRIMARY KEY,
    name VARCHAR(100)
)

CREATE TABLE Food_Subcategory (
    id_food_subcategory INTEGER PRIMARY KEY,
    name VARCHAR(100),
    id_food_category INTEGER,
    FOREIGN KEY(id_food_category)
        REFERENCES Food_Category(id_food_category)
)

CREATE TABLE Continent (
    id_continent INTEGER PRIMARY KEY,
    name VARCHAR(50)
)

CREATE TABLE Countries (
    id_country INTEGER PRIMARY KEY,
    country VARCHAR(50),
    country_code CHAR(5) UNIQUE,
    id_continent INTEGER,
    FOREIGN KEY(id_continent)
        REFERENCES Continent(id_continent)
)

CREATE TABLE Cities(
    id_city INTEGER PRIMARY KEY,
    city VARCHAR(100),
    id_country INTEGER,
    FOREIGN KEY(id_country)
        REFERENCES Countries(id_country)
)

CREATE TABLE Sales(
    id_sale INTEGER PRIMARY KEY,
    date DATE,
    unit_sales BIGINT,
    id_city INTEGER,
    id_food_subcategory INTEGER,
        FOREIGN KEY(id_city)
            REFERENCES Cities(id_city),

        FOREIGN KEY(id_food_subcategory)
            REFERENCES Food_Subcategory(id_food_subcategory)
)

/* Orden correcto de inserción de datos: 
- Continent
- Countries
- Cities
- Food_Category
- Food_Subcategory
- Sales */


INSERT INTO Continent(name)
VALUES
('Europe'),
('North America'),
('South America'),
('Oceania');


INSERT INTO Countries(country, country_code, id_continent)
VALUES
('Belgium', 'BEL', 1),
('Brazil', 'BRA', 3),
('Canada', 'CAN', 2),
('Germany', 'DEU', 1),
('Denmark', 'DNK', 1),
('France', 'FRA', 1),
('Ireland', 'IRL', 1),
('United States', 'USA', 2),
('Uruguay', 'URY', 3),
('Samoa', 'WSM', 4);


INSERT INTO Cities(city, id_country)
VALUES
('Brussels', 1),
('Rio de Janeiro', 2),
('Vancouver', 3),
('Berlin', 4),
('Copenhagen', 5),
('Paris', 6),
('Dublin', 7),
('Washington D.C.', 8),
('Montevideo', 9),
('Apia', 10);


INSERT INTO Food_Category(name)
VALUES
('Beverages'),
('Dairy'),
('Meats, eggs, and nuts'),
('Fruits'),
('Commercially prepared items');

INSERT INTO Food_Subcategory(name,id_food_category)
('Carbonated non-alcoholic',1),
('Low-fat milk',2),
('Nuts and seeds raw',3),
('Fruit juice', 4),
('Packaged nuts', 5),
('Canned fruit juice',4),
('Not sweet canned (soups, sauces and more)', 5),
('Sweet ready-to-eat (bakeryitems)',5),
('Not sweet packaged, snacks', 5),
('Sweet frozen (ice cream)', 5);

INSERT INTO Sales(date, unit_sales, id_city, id_food_subcategory)
VALUES
('',,,),
('',,,),
('',,,),
('',,,),
('',,,),

/* Pendiente: Realizar tablas intermedias, se requieren de 2, el orden entre las tablas es alfabético
Revisar como usar country_code como PRIMARY KEY en TABLE Country
 */