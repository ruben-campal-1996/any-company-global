SELECT co.name AS country
FROM sales s
JOIN cities c ON s.id_city = c.id_city
JOIN countries co ON c.country_code = co.country_code
WHERE s.id_sale = 3;