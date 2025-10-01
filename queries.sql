USE A1;

# ✅ A SELECT query joining 5 tables.
SELECT * FROM car_models m                                      # поєдную всі таблиці з основною
LEFT JOIN car_brands brd ON m.brand = brd.brand_name            # ключі для поєднання відрізняються
LEFT JOIN car_designers des ON m.designer_id = des.designer_id  # тут ід дезайнера
LEFT JOIN car_factories fac ON m.factory_id  = fac.factory_id   # тут ід заводу
LEFT JOIN car_won_races won ON m.car_id = won.car_id;           # тут ід машини

# ✅ A query using CTE\CTEs.
WITH car_cte AS (                                               # спочатку створюю сте
    SELECT factory_id, country FROM car_factories)
SELECT concat(m.brand, ' ', m.model) as car, cte.country as country_of_production
FROM car_models m
LEFT JOIN car_cte cte ON m.factory_id = cte.factory_id;         # потім використовую його  щоб отримати конкретні дані

# ✅ A query using SUBQUERY.
# ✅ A query using a WHERE clause.
SELECT concat(brand, ' ', model) as cars_designed_in_italy
FROM car_models
WHERE designer_id IN            # задаю умову для фільтрації з допомогою where
      (SELECT designer_id
       FROM car_designers       # використовую subquery як умову
       WHERE country = 'Italy');

# ✅ A query using GROUP BY and HAVING.
SELECT brand as big_avg_hp_brand, avg(horse_power) as mean_hp
FROM car_models
GROUP BY brand                  # групую за брендом
HAVING avg(horse_power) >= 600; # фільтрую після агрегації

# ✅ A query using ORDER BY.
# ✅ A query using LIMIT.
SELECT brand as brand, avg(horse_power) as mean_hp
FROM car_models
GROUP BY brand
ORDER BY mean_hp DESC           # впорядковую за кінськими силами
LIMIT 3;                        # беру перші 3 рядки

# ✅ A query using UNION.
SELECT country as car_country FROM car_factories
UNION                           # об'єдную 2 таблички в 1 просто додаючи колонки
SELECT country FROM car_designers
UNION                           # при цьому значення не повторюються
SELECT country FROM car_won_races;
