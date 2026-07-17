--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: asteroids; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroids (
    asteroids_id integer NOT NULL,
    name character varying NOT NULL,
    star_id integer
);


ALTER TABLE public.asteroids OWNER TO freecodecamp;

--
-- Name: asteroids_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroids_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroids_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroids_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroids_asteroid_id_seq OWNED BY public.asteroids.asteroids_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying NOT NULL,
    surface_temperature_kelvin integer,
    discovery_year integer,
    relative_size_to_earth numeric,
    constellation text,
    has_liquid_water boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying NOT NULL,
    surface_temperature_kelvin integer,
    discovery_year integer,
    relative_size_to_earth numeric,
    constellation text,
    has_liquid_water boolean,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying NOT NULL,
    surface_temperature_kelvin integer,
    discovery_year integer,
    relative_size_to_earth numeric,
    constellation text,
    has_liquid_water boolean,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying NOT NULL,
    surface_temperature_kelvin integer,
    discovery_year integer,
    relative_size_to_earth numeric,
    constellation text,
    has_liquid_water boolean,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: asteroids asteroids_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroids ALTER COLUMN asteroids_id SET DEFAULT nextval('public.asteroids_asteroid_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: asteroids; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroids VALUES (1, 'Ceres', 1);
INSERT INTO public.asteroids VALUES (2, 'Vesta', 1);
INSERT INTO public.asteroids VALUES (3, 'Pallas', 1);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 3, 1610, 100000000000, 'Sagittarius', false);
INSERT INTO public.galaxy VALUES (2, 'Andromeda Galaxy', 10, 964, 1600000000, 'Andromeda', false);
INSERT INTO public.galaxy VALUES (3, 'Triangulum Galaxy', 10, 1654, 440000000, 'Triangulum', false);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool Galaxy', 10, 1773, 560000000, 'Canes Venatici', false);
INSERT INTO public.galaxy VALUES (5, 'Sombrero Galaxy', 10, 1781, 370000000, 'Virgo', false);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 10, 1519, 100000000, 'Dorado', false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 220, -1000, 0.27, 'Orion', true, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 233, 1877, 0.0002, 'Orion', false, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 233, 1877, 0.0001, 'Orion', false, 4);
INSERT INTO public.moon VALUES (4, 'Io', 110, 1610, 0.29, 'Orion', false, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 102, 1610, 0.25, 'Orion', true, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 110, 1610, 0.41, 'Orion', true, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 134, 1610, 0.38, 'Orion', true, 5);
INSERT INTO public.moon VALUES (8, 'Amalthea', 165, 1892, 0.02, 'Orion', false, 5);
INSERT INTO public.moon VALUES (9, 'Himalia', 120, 1904, 0.01, 'Orion', false, 5);
INSERT INTO public.moon VALUES (10, 'Titan', 94, 1655, 0.40, 'Orion', false, 6);
INSERT INTO public.moon VALUES (11, 'Enceladus', 75, 1789, 0.04, 'Orion', true, 6);
INSERT INTO public.moon VALUES (12, 'Rhea', 100, 1672, 0.04, 'Orion', false, 6);
INSERT INTO public.moon VALUES (13, 'Iapetus', 130, 1671, 0.04, 'Orion', false, 6);
INSERT INTO public.moon VALUES (14, 'Dione', 87, 1684, 0.03, 'Orion', false, 6);
INSERT INTO public.moon VALUES (15, 'Tethys', 86, 1684, 0.02, 'Orion', false, 6);
INSERT INTO public.moon VALUES (16, 'Mimas', 64, 1789, 0.01, 'Orion', false, 6);
INSERT INTO public.moon VALUES (17, 'Titania', 70, 1787, 0.05, NULL, false, 7);
INSERT INTO public.moon VALUES (18, 'Oberon', 75, 1787, 0.05, NULL, false, 7);
INSERT INTO public.moon VALUES (19, 'Ariel', 55, 1851, 0.03, NULL, false, 7);
INSERT INTO public.moon VALUES (20, 'Triton', 38, 1846, 0.21, NULL, true, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 440, -300000, 0.38, 'Orion', false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 737, -300000, 0.95, 'Orion', false, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 288, -300000, 1.00, 'Orion', true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 210, -300000, 0.53, 'Orion', false, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 165, -300000, 11.21, NULL, false, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 134, -300000, 9.45, NULL, false, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 76, 1781, 4.01, NULL, false, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 72, 1846, 3.88, NULL, false, 1);
INSERT INTO public.planet VALUES (9, 'Kepler-186b', 400, 2014, 1.07, 'Cygnus', false, 6);
INSERT INTO public.planet VALUES (10, 'Kepler-186c', 350, 2014, 1.25, 'Cygnus', false, 6);
INSERT INTO public.planet VALUES (11, 'Kepler-186d', 300, 2014, 1.40, 'Cygnus', false, 6);
INSERT INTO public.planet VALUES (12, 'Kepler-186e', 270, 2014, 1.27, 'Cygnus', false, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 5778, -300000, 109, 'Sagittarius', false, 1);
INSERT INTO public.star VALUES (2, 'Andromeda Alpha', 14000, -300000, 300, 'Andromeda', false, 2);
INSERT INTO public.star VALUES (3, 'M33-013406.63', 15000, 1654, 10000, 'Triangulum', false, 3);
INSERT INTO public.star VALUES (4, 'Sirius A', 9940, -300000, 185, 'Canis Major', false, 1);
INSERT INTO public.star VALUES (5, 'Betelgeuse', 3600, -300000, 83000, 'Orion', false, 1);
INSERT INTO public.star VALUES (6, 'Kepler-186', 3799, 2014, 52, 'Cygnus', false, 1);


--
-- Name: asteroids_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroids_asteroid_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroids asteroids_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroids
    ADD CONSTRAINT asteroids_pkey PRIMARY KEY (asteroids_id);


--
-- Name: asteroids asteroids_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroids
    ADD CONSTRAINT asteroids_unique UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: galaxy galaxy_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_unique UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: moon moon_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_unique UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_unique UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_unique UNIQUE (name);


--
-- Name: asteroids asteroids_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroids
    ADD CONSTRAINT asteroids_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

