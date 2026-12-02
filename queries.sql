-- 0. Перегляд даних
SELECT * FROM autos LIMIT 10;

-- 1. Кількість оголошень за марками
SELECT brand, COUNT(*)
FROM autos
GROUP BY brand
ORDER BY COUNT(*) DESC;

-- 2. Середня ціна за маркою БЕЗ чистки (спотворена викидами)
SELECT brand, AVG(price)
FROM autos
GROUP BY brand
ORDER BY AVG(price) DESC;

-- 3. Пошук викидів: найдорожчі оголошення
SELECT brand, model, price
FROM autos
ORDER BY price DESC
LIMIT 10;

-- 4. Масштаб проблеми з цінами
SELECT COUNT(*) FROM autos WHERE price = 0;
SELECT COUNT(*) FROM autos WHERE price > 100000;

-- 5. Середня ціна за маркою ПІСЛЯ чистки
SELECT brand, AVG(price)
FROM autos
WHERE price BETWEEN 100 AND 100000
GROUP BY brand
ORDER BY AVG(price) DESC;

-- 6. Ціна за типом палива
SELECT fuel_type, AVG(price), COUNT(*)
FROM autos
WHERE price BETWEEN 100 AND 100000
GROUP BY fuel_type
ORDER BY AVG(price) DESC;

-- 7. Ціна залежно від пошкоджень
SELECT not_repaired_damage, AVG(price), COUNT(*)
FROM autos
WHERE price BETWEEN 100 AND 100000
GROUP BY not_repaired_damage
ORDER BY AVG(price) DESC;

-- 8. Ціна за роком реєстрації (2016 виключено: помилкові записи)
SELECT year_of_registration, AVG(price), COUNT(*)
FROM autos
WHERE price BETWEEN 100 AND 100000
  AND year_of_registration BETWEEN 1990 AND 2015
GROUP BY year_of_registration
ORDER BY year_of_registration DESC;

-- 9. Перевірка 2016 року: розподіл за місяцями реєстрації
SELECT month_of_registration, AVG(price), COUNT(*)
FROM autos
WHERE price BETWEEN 100 AND 100000
  AND year_of_registration = 2016
GROUP BY month_of_registration
ORDER BY month_of_registration DESC;
