USE A1;

INSERT INTO car_models (car_id, brand, model, horse_power, designer_id, factory_id) VALUES  # в кожну з створених таблиць
(1, 'Ferrari', 'F8 Tributo', 710, 1, 1), # вставляю рядки з даними
(2, 'Porsche', '911 Turbo', 640, 2, 2),  # відповідно до
(3, 'Toyota', 'Supra GR', 382, 3, 3),    # раніше зазначених змінних
(4, 'Ford', 'Mustang GT', 450, 4, 4),
(5, 'McLaren', '720S', 710, 5, 5),
(6, 'Ferrari', 'LaFerrari', 950, 1, 1),
(7, 'Porsche', 'Cayman GT4', 420, 2, 2);

INSERT INTO car_brands (brand_id, brand_name, country) VALUES
(1, 'Ferrari', 'Italy'),
(2, 'Porsche', 'Germany'),
(3, 'Toyota', 'Japan'),
(4, 'Ford', 'USA'),
(5, 'McLaren', 'UK');

INSERT INTO car_designers (designer_id, name, country, date_of_birth) VALUES
(1, 'Luca Rossi', 'Italy', '1975-04-12'),
(2, 'Hans Müller', 'Austria', '1980-09-22'),
(3, 'Kenji Tanaka', 'Japan', '1968-01-30'),
(4, 'John Smith', 'USA', '1972-07-18'),
(5, 'Oliver Brown', 'UK', '1985-11-03');

INSERT INTO car_factories (factory_id, owner_brand, country) VALUES
(1, 'Ferrari', 'Italy'),
(2, 'Porsche', 'Germany'),
(3, 'Toyota', 'Japan'),
(4, 'Ford', 'USA'),
(5, 'McLaren', 'UK');

INSERT INTO car_won_races (race_id, car_id, date, country) VALUES
(1, 1, '2020-06-15', 'Italy'),
(2, 2, '2021-03-20', 'Poland'),
(3, 5, '2019-09-10', 'UK'),
(4, 6, '2022-07-01', 'Monaco'),
(5, 3, '2021-11-25', 'Japan'),
(6, 4, '2020-05-30', 'France'),
(7, 7, '2022-04-18', 'Spain');

SELECT * FROM car_models;     # тут перевіряю таблиці
SELECT * FROM car_brands;
SELECT * FROM car_designers;
SELECT * FROM car_factories;
SELECT * FROM car_won_races;