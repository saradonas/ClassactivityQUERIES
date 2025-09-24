USE sakila;
-- 1. ¿Cuántos apellidos de actores distintos hay?
SELECT COUNT(DISTINCT last_name) AS distinct_actor_lastnames
FROM actor;
 
-- 2. ¿En cuántos idiomas diferentes se produjeron originalmente las películas?
SELECT COUNT(DISTINCT language_id) AS distinct_original_languages
FROM film;
 
-- 3. ¿Cuántas películas se estrenaron con clasificación "PG-13"?
SELECT COUNT(*) AS pg13_films
FROM film
WHERE rating = 'PG-13';
 
-- 4. Consigue 10 de las películas más largas del 2006.
SELECT title, length
FROM film
WHERE release_year = 2006
ORDER BY length DESC
LIMIT 10;
 
-- 5. ¿Cuántos días lleva funcionando la empresa? (usando fecha mínima de alquiler)
SELECT DATEDIFF(MAX(rental_date), MIN(rental_date)) AS days_operating
FROM rental;
 
-- 6. Mostrar información de alquiler con columnas adicionales por mes y día laborable (20 resultados)
SELECT r.*,
       MONTH(r.rental_date) AS rental_month,
       DAYNAME(r.rental_date) AS rental_weekday
FROM rental r
LIMIT 20;
 
-- 7. Agregar columna day_type: weekend o workday
SELECT r.*,
       CASE 
         WHEN DAYOFWEEK(r.rental_date) IN (1,7) THEN 'weekend'
         ELSE 'workday'
       END AS day_type
FROM rental r
LIMIT 20;
 
-- 8. ¿Cuántos alquileres hubo en el último mes de actividad?
SELECT COUNT(*) AS rentals_last_month
FROM rental
WHERE DATE_FORMAT(rental_date,'%Y-%m') = (
   SELECT DATE_FORMAT(MAX(rental_date),'%Y-%m')
   FROM rental
);
 
-- 9. ¿Cuenta cuántas películas hay por categoría?
SELECT c.name AS category, COUNT(fc.film_id) AS film_count
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
GROUP BY c.name;
 
-- 10. Obtenga los ingresos totales por cliente.
SELECT c.customer_id,
       CONCAT(c.first_name,' ',c.last_name) AS customer_name,
       SUM(p.amount) AS total_payments
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id;
 
-- 11. Cuente el número de películas estrenadas cada año.
SELECT release_year, COUNT(*) AS films_per_year
FROM film
GROUP BY release_year;
 
-- 12. Cuenta cuántos actores hay en cada película.
SELECT f.title, COUNT(fa.actor_id) AS actor_count
FROM film f
JOIN film_actor fa ON f.film_id = fa.film_id
GROUP BY f.title;
 
-- 13. Obtenga los pagos promedio por tienda.
SELECT s.store_id, AVG(p.amount) AS avg_payment
FROM store s
JOIN staff st ON s.store_id = st.store_id
JOIN payment p ON st.staff_id = p.staff_id
GROUP BY s.store_id;
 
-- 14. Mostrar categorías que tienen más de 10 películas.
SELECT c.name AS category, COUNT(fc.film_id) AS film_count
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
GROUP BY c.name
HAVING COUNT(fc.film_id) > 10;
 
-- 15. Mostrar clientes que han realizado más de 5 pagos.
SELECT c.customer_id, CONCAT(c.first_name,' ',c.last_name) AS customer_name,
       COUNT(p.payment_id) AS payments_count
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id
HAVING COUNT(p.payment_id) > 5;
 
-- 16. Mostrar los años que tienen un pago promedio mayor a 20.
SELECT YEAR(payment_date) AS payment_year,
       AVG(amount) AS avg_amount
FROM payment
GROUP BY YEAR(payment_date)
HAVING AVG(amount) > 20;
 
-- 17. Mostrar películas que tengan más de 3 actores.
SELECT f.title, COUNT(fa.actor_id) AS actor_count
FROM film f
JOIN film_actor fa ON f.film_id = fa.film_id
GROUP BY f.film_id
HAVING COUNT(fa.actor_id) > 3;
 
-- 18. Obtener clasificaciones de películas.
SELECT DISTINCT rating
FROM film;
 
-- 19. Obtener años de liberación.
SELECT DISTINCT release_year
FROM film;
 
-- 20. Películas con 'ARMAGEDDON' en el título.
SELECT *
FROM film
WHERE title LIKE '%ARMAGEDDON%';
 
-- 21. Películas con 'APOLLO' en el título.
SELECT *
FROM film
WHERE title LIKE '%APOLLO%';
 
-- 22. Películas cuyo título termina en 'APOLLO'.
SELECT *
FROM film
WHERE title LIKE '%APOLLO';
 
-- 23. Películas con la palabra 'DATE' en el título.
SELECT *
FROM film
WHERE title LIKE '%DATE%';
 
-- 24. 10 películas con el título más largo.
SELECT title, CHAR_LENGTH(title) AS title_length
FROM film
ORDER BY CHAR_LENGTH(title) DESC
LIMIT 10;
 
-- 25. 10 de las películas más largas.
SELECT title, length
FROM film
ORDER BY length DESC
LIMIT 10;
 
-- 26. ¿Cuántas películas incluyen contenido Behind the Scenes?
SELECT COUNT(*) AS behind_the_scenes_count
FROM film
WHERE special_features LIKE '%Behind the Scenes%';
 
-- 27. Lista de películas ordenadas por año de estreno y título
SELECT title, release_year
FROM film
ORDER BY release_year, title;