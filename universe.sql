-- Drop y crear base
DROP DATABASE IF EXISTS universe;
CREATE DATABASE universe;

\c universe

-- Tabla GALAXY
CREATE TABLE galaxy (
    galaxy_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    galaxy_type TEXT NOT NULL,
    age_in_millions_of_years INT NOT NULL,
    distance_from_earth NUMERIC(12, 2),
    has_life BOOLEAN NOT NULL,
    number_of_stars INT
);

INSERT INTO galaxy (name, galaxy_type, age_in_millions_of_years, distance_from_earth, has_life, number_of_stars) VALUES
('Milky Way', 'Spiral', 13600, 0, TRUE, 100000),
('Andromeda', 'Spiral', 10000, 2537000, FALSE, 1000000),
('Triangulum', 'Spiral', 12000, 3000000, FALSE, 40000),
('Whirlpool', 'Spiral', 13000, 23000000, FALSE, 100000),
('Sombrero', 'Elliptical', 13250, 29000000, FALSE, 800000),
('Cartwheel', 'Lenticular', 400, 500000000, FALSE, 150000);

-- Tabla STAR
CREATE TABLE star (
    star_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
    age_in_millions_of_years INT NOT NULL,
    temperature INT,
    is_spherical BOOLEAN NOT NULL,
    has_planets BOOLEAN NOT NULL,
    mass NUMERIC(10, 2)
);

INSERT INTO star (name, galaxy_id, age_in_millions_of_years, temperature, is_spherical, has_planets, mass) VALUES
('Sun', 1, 4600, 5778, TRUE, TRUE, 1.00),
('Sirius', 1, 242, 9940, TRUE, FALSE, 2.02),
('Betelgeuse', 1, 10, 3500, TRUE, FALSE, 18.00),
('Proxima Centauri', 1, 4850, 3042, TRUE, TRUE, 0.12),
('Alpha Andromedae', 2, 9000, 13800, TRUE, TRUE, 3.80),
('Vega', 1, 455, 9602, TRUE, TRUE, 2.14);

-- Tabla PLANET
CREATE TABLE planet (
    planet_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    star_id INT NOT NULL REFERENCES star(star_id),
    planet_type TEXT NOT NULL,
    has_life BOOLEAN NOT NULL,
    is_spherical BOOLEAN NOT NULL,
    number_of_moons INT,
    distance_from_star NUMERIC(10, 2)
);

INSERT INTO planet (name, star_id, planet_type, has_life, is_spherical, number_of_moons, distance_from_star) VALUES
('Mercury', 1, 'Terrestrial', FALSE, TRUE, 0, 57.9),
('Venus', 1, 'Terrestrial', FALSE, TRUE, 0, 108.2),
('Earth', 1, 'Terrestrial', TRUE, TRUE, 1, 149.6),
('Mars', 1, 'Terrestrial', FALSE, TRUE, 2, 227.9),
('Jupiter', 1, 'Gas Giant', FALSE, TRUE, 79, 778.5),
('Saturn', 1, 'Gas Giant', FALSE, TRUE, 82, 1432.0),
('Uranus', 1, 'Ice Giant', FALSE, TRUE, 27, 2867.0),
('Neptune', 1, 'Ice Giant', FALSE, TRUE, 14, 4515.0),
('Proxima b', 4, 'Terrestrial', FALSE, TRUE, 0, 0.05),
('Proxima c', 4, 'Super Earth', FALSE, TRUE, 0, 1.49),
('Vega Prime', 6, 'Gas Giant', FALSE, TRUE, 15, 450.0),
('Alpha Planet', 5, 'Terrestrial', FALSE, TRUE, 3, 200.0);

-- Tabla MOON
CREATE TABLE moon (
    moon_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    planet_id INT NOT NULL REFERENCES planet(planet_id),
    is_spherical BOOLEAN NOT NULL,
    age_in_millions_of_years INT NOT NULL,
    diameter INT,
    has_atmosphere BOOLEAN NOT NULL
);

INSERT INTO moon (name, planet_id, is_spherical, age_in_millions_of_years, diameter, has_atmosphere) VALUES
('Moon', 3, TRUE, 4500, 3474, FALSE),
('Phobos', 4, FALSE, 4500, 22, FALSE),
('Deimos', 4, FALSE, 4500, 12, FALSE),
('Io', 5, TRUE, 4500, 3643, TRUE),
('Europa', 5, TRUE, 4500, 3122, TRUE),
('Ganymede', 5, TRUE, 4500, 5262, TRUE),
('Callisto', 5, TRUE, 4500, 4821, TRUE),
('Titan', 6, TRUE, 4500, 5150, TRUE),
('Rhea', 6, TRUE, 4500, 1528, FALSE),
('Iapetus', 6, TRUE, 4500, 1469, FALSE),
('Dione', 6, TRUE, 4500, 1123, FALSE),
('Tethys', 6, TRUE, 4500, 1062, FALSE),
('Enceladus', 6, TRUE, 4500, 504, TRUE),
('Mimas', 6, TRUE, 4500, 396, FALSE),
('Titania', 7, TRUE, 4500, 1578, FALSE),
('Oberon', 7, TRUE, 4500, 1523, FALSE),
('Umbriel', 7, TRUE, 4500, 1169, FALSE),
('Ariel', 7, TRUE, 4500, 1158, FALSE),
('Miranda', 7, TRUE, 4500, 472, FALSE),
('Triton', 8, TRUE, 4500, 2707, TRUE);

-- Tabla ASTEROID_BELT
CREATE TABLE asteroid_belt (
    asteroid_belt_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
    number_of_asteroids INT NOT NULL,
    age_in_millions_of_years INT NOT NULL,
    is_active BOOLEAN NOT NULL
);

INSERT INTO asteroid_belt (name, galaxy_id, number_of_asteroids, age_in_millions_of_years, is_active) VALUES
('Main Belt', 1, 1000000, 4600, TRUE),
('Kuiper Belt', 1, 100000, 4600, TRUE),
('Andromeda Belt', 2, 500000, 9000, FALSE);

-- Verificación rápida
SELECT 'galaxy' as table_name, COUNT(*) as rows FROM galaxy
UNION ALL
SELECT 'star', COUNT(*) FROM star
UNION ALL
SELECT 'planet', COUNT(*) FROM planet
UNION ALL
SELECT 'moon', COUNT(*) FROM moon
UNION ALL
SELECT 'asteroid_belt', COUNT(*) FROM asteroid_belt;
