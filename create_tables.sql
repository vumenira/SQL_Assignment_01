DROP DATABASE IF EXISTS A1;

CREATE DATABASE A1; # створюю базу даних

USE A1;

CREATE TABLE car_models (   # створюю таблицю
car_id INT PRIMARY KEY,     # основний ключ
brand VARCHAR(20),          # верчар текстове значення
model VARCHAR(20),
horse_power INT,            # цілочисельне значення
designer_id INT,
factory_id INT
);

CREATE TABLE car_brands (
brand_id INT PRIMARY KEY,
brand_name VARCHAR(20),
country VARCHAR(20)
);

CREATE TABLE car_designers (
designer_id INT PRIMARY KEY,
name VARCHAR(20),
country VARCHAR(20),
date_of_birth DATE
);

CREATE TABLE car_factories (
factory_id INT PRIMARY KEY,
owner_brand VARCHAR(20),
country VARCHAR(20)
);

CREATE TABLE car_won_races (
race_id INT PRIMARY KEY,
car_id INT,
date DATE,
country VARCHAR(20)
);