# Any Company Global

## Instrucciones
* Crea una base de datos SQLite con DBeaver. Nombre: db_any_company_global
* Crea la tabla "sales_not_normalized" (ver script proporcionado)
* Inserta los datos en la tabla "sales_not_normalized" (ver script proporcionado)
* Realiza un diagrama de la normalización de la tabla (Diagrama de Chen - Entidad Relación - Info). Utiliza draw.io
* Normaliza la base de datos sin perder las relaciones en DBeaver (En la sección diagrama de la base de datos) (Pista: PK (primary key), FK, (foreign key))
* Crea un script para obtener el país donde se realizo la venta con id 3. Output esperado: Canada
* Crea un repositorio con el Readme
* Inserta en el Readme la descripción del ejercicio así como los diagramas creados (screenshots) y el script SQL final

#### Requisitos
- Normalizar la tabla proporcionada
- Con diagrams.net realizar un diagrama de entidad-relacion (de Chen)
- Script SQL

## Entregables
* Enlace del repositorio con el **README**



## Preparación Dbeaver

1. Abrimos Dbeaver
2. Creamos una base de datos SQLite
![Foto Dbeaver menu](assets/img/dbeaver_creardb.jpg)

![Foto Dbeaver opcion DB](assets/img/crear_DB_SQLite.jpg)
*Aquí seleccionamos un fichero .db, o lo creamos insitu para almacenar los datos de nuestra base de datos*
![Foto Dbeaver opcion DB](assets/img/path_db.jpg)


3. Insertamos los script SQL preparados por el ejercicio para insertar la tabla **NO** normalizada
![Foto Dbeaver añadir script](assets/img/abrir_sqlterminal.jpg)
   * Seleccionamos: Open SQL console o Nuevo script SQL.
   * Seleccionamos: Importar script SQL.
   * Seleccioanmos los script proporcionados, primero el que crea la tabla, y luego el que inserta los datos.

`any_company_global_create_table_script.sql`

```
CREATE TABLE sales_not_normalized (
    food_category VARCHAR(100),
    food_subcategory VARCHAR(100),
    country VARCHAR(50),
    country_code CHAR(10),
    continent VARCHAR(50),
    city VARCHAR(50),
    unit_sales BIGINT,
    date DATE
);
```

`any_company_global_insert_data_script.sql`

```
INSERT INTO sales_not_normalized (date,food_category,food_subcategory,country,country_code,continent,city,unit_sales) VALUES
	 ('2021-10-06','Beverages','Carbonated non-alcoholic','Belgium','BEL','Europe','Brussels',1906983),
	 ('2021-10-13','Dairy','Low-fat milk','Brazil','BRA','South America','Rio de Janeiro',652432000),
	 ('2021-11-10','Meats, eggs, and nuts','Nuts and seeds raw','Canada','CAN','North America','Vancouver',354097000),
	 ('2021-11-24','Fruits','Fruit juice','Germany','DEU','Europe','Berlin',132004000),
	 ('2021-12-07','Commercially prepared items','Packaged nuts','Denmark','DNK','Europe','Copenhagen',80125000),
	 ('2021-12-15','Fruits','Canned fruit juice','France','FRA','Europe','Paris',754945000),
	 ('2021-12-22','Commercially prepared items','Not sweet canned (soups, sauces, and more)','Ireland','IRL','Europe','Dublin',112873000),
	 ('2022-01-07','Commercially prepared items','Sweet ready-to-eat (bakery items)','United States','USA','North America','Washington D.C.',90086000),
	 ('2022-01-15','Commercially prepared items','Not sweet packaged, snacks','Uruguay','URY','South America','Montevideo',140941000),
	 ('2022-01-22','Commercially prepared items','Sweet frozen (ice cream, frozen desserts)','Samoa','WSM','Oceania','Apia',6000000);
```

     

## Planteamiento

El ejercicio nos proporciona la siguiente tabla sin normalizar, así que lo primero que tengo que hacer es:
* Identificar que datos van enlazados
* Realizar una separación de dependencias
* Identificar que tablas van ser mas fuertes para empezar a normalizar
* Analizar que tipo de conexión van a tener los campos


#### Datos que van relacionados
* food_category / food_subcategory
* continent / countries // cities
* sales

## Resolución
Ahora que sabemos como relacionar los datos (dejaremos sales para el final), vamos a crear los script.
Adjunto aquí el arbol del repositorio para facilitar la búsqueda e inyección de SQL.

```
any-company-global 
├─ assets/img/                                      - Carpeta contenedora de recursos
├─ mi_base_de_datos.db                              - fichero con la información de la base de datos
├─ README.md                                        - Documentación de proyecto
└─ scripts                                          - Carpeta que alberga los bloques de código SQL 
   ├─ inserts                                       - Insertar data en las TABLE creadas 
   │  ├─ insert_cities.sql
   │  ├─ insert_continent.sql
   │  ├─ insert_countries.sql
   │  ├─ insert_food_category.sql
   │  ├─ insert_food_subcategory.sql
   │  └─ insert_sales.sql
   └─ tables                                        - Insertar primero estos bloques para crear las TABLE
      ├─ create_cities.sql
      ├─ create_continent.sql
      ├─ create_countries.sql
      ├─ create_food_category.sql
      ├─ create_food_subcategory.sql
      ├─ create_food_subcategory_sales.sql          - Tabla intermedia
      └─ create_sales.sql
```
**RECOMIENDO EL SIGUIENTE ORDEN DE INSERCIÓN (DE LA TABLA MAS FUERTE A LA MÁS DEBIL)**
Revisad el apartado **Datos que van relacionados** del **README** para saber en que orden crear las tablas y luego insertar la data.

**Nota:** ¿Por qué se hace así? Porque a la hora de crear estos script y de analizar en que tablas tengo que añadir las FOREIGN KEY (claves foráneas), debemos valorar como se comunican entre ellas y como están formadas

**EJEMPLO:** Por lógica, dentro de food_category, podemos encontrar varios food_subcategory, entonces.. Si añadimos la FK a food_category, podemos acceder a la food_subcategory? Pues no, porque la FK se añade siempre a la tabla DEBIL, desde food_subcategory SI que podríamos saber de que categoría provienen estas subcategorias.

## Relación entre tablas. Diagrama Entidad-Relación Chen

Todas las tablas bajo mi punto de vista pertenencen a una relación 1:N (1 a muchos)

- De 1 categoría pueden haber varias subcategorías.
- 1 continente alberga varios paises.
- 1 pais alberga varias ciudades.

Sales: ¿El cliente puede realizar una venta que albergue varias ciudades o productos?

Si es así, hay que realizar tablas intermedias con relacion N:M Muchos a muchos

En mi caso, no veo sentido que se pueda hacer una venta desde varios puntos distintos, porque normalmente se hace la compra desde una sucursal o ente, pero si veo lógico poder hacer una compra de varios productos.

![Foto Diagrama Chen](assets/img/Diagrama_ER_Chen.drawio.png)


