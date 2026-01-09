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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description character varying(50) NOT NULL,
    has_life boolean NOT NULL,
    weight integer,
    area integer,
    is_spherical boolean,
    remark text,
    light_year numeric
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
    name character varying(30) NOT NULL,
    description character varying(50) NOT NULL,
    has_life boolean,
    moon_types character varying(20) NOT NULL,
    weight integer,
    distance_from_earth integer,
    is_spherical boolean,
    planet_id integer,
    remark text,
    light_year numeric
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
    name character varying(30) NOT NULL,
    description character varying(50) NOT NULL,
    has_life boolean,
    planet_types character varying(20) NOT NULL,
    weight integer,
    distance_from_earth integer,
    is_spherical boolean,
    star_id integer,
    remark text,
    light_year numeric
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
    name character varying(30) NOT NULL,
    description character varying(50) NOT NULL,
    has_life boolean,
    weight integer,
    area integer,
    is_spherical boolean,
    galaxy_id integer NOT NULL,
    remark text,
    light_year numeric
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
-- Name: star_with_planets; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star_with_planets (
    star_with_planets_id integer NOT NULL,
    star_id integer NOT NULL,
    planet_id integer NOT NULL,
    name character varying(30),
    remark text
);


ALTER TABLE public.star_with_planets OWNER TO freecodecamp;

--
-- Name: star_with_planets_star_with_planets_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_with_planets_star_with_planets_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_with_planets_star_with_planets_id_seq OWNER TO freecodecamp;

--
-- Name: star_with_planets_star_with_planets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_with_planets_star_with_planets_id_seq OWNED BY public.star_with_planets.star_with_planets_id;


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
-- Name: star_with_planets star_with_planets_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_with_planets ALTER COLUMN star_with_planets_id SET DEFAULT nextval('public.star_with_planets_star_with_planets_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Andromeda', 'Spiral galaxy closest to the Milky Way', false, 1500, 220000, true, NULL, NULL);
INSERT INTO public.galaxy VALUES (2, 'Milky Way', 'The galaxy containing our Solar System', true, 1200, 100000, true, NULL, NULL);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Smallest of the local group spiral galaxies', false, 50, 60000, true, NULL, NULL);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Notable for its brilliant white bulbous core', false, 800, 50000, false, NULL, NULL);
INSERT INTO public.galaxy VALUES (5, 'Black Eye', 'Features a spectacular dark band of dust', false, 600, 45000, true, NULL, NULL);
INSERT INTO public.galaxy VALUES (6, 'Whirlpool', 'A classic interacting grand-design spiral galaxy', false, 750, 70000, true, NULL, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'The Moon', 'Earth''s only natural satellite', false, 'Rocky', 73, 0, true, 3, NULL, NULL);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Larger and closer of the two Martian moons', false, 'Captured Asteroid', 1, 225, false, 4, NULL, NULL);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Smaller and outer moon of Mars', false, 'Captured Asteroid', 1, 225, false, 4, NULL, NULL);
INSERT INTO public.moon VALUES (4, 'Io', 'Most geologically active object in solar system', false, 'Volcanic', 89, 588, true, 5, NULL, NULL);
INSERT INTO public.moon VALUES (5, 'Europa', 'Smooth icy surface with subsurface ocean', true, 'Icy', 48, 588, true, 5, NULL, NULL);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon in the solar system', false, 'Icy', 148, 588, true, 5, NULL, NULL);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Heavily cratered and ancient surface', false, 'Icy', 107, 588, true, 5, NULL, NULL);
INSERT INTO public.moon VALUES (8, 'Titan', 'Dense atmosphere and liquid methane lakes', false, 'Atmospheric', 134, 1200, true, 6, NULL, NULL);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Active plumes of water ice and vapor', true, 'Icy', 1, 1200, true, 6, NULL, NULL);
INSERT INTO public.moon VALUES (10, 'Mimas', 'Notable for its massive impact crater', false, 'Icy', 1, 1200, true, 6, NULL, NULL);
INSERT INTO public.moon VALUES (11, 'Miranda', 'Extreme topography with giant canyons', false, 'Icy', 1, 2600, true, 7, NULL, NULL);
INSERT INTO public.moon VALUES (12, 'Titania', 'Largest moon of Uranus', false, 'Icy', 35, 2600, true, 7, NULL, NULL);
INSERT INTO public.moon VALUES (13, 'Triton', 'Orbits Neptune in a retrograde direction', false, 'Cryovolcanic', 21, 4300, true, 8, NULL, NULL);
INSERT INTO public.moon VALUES (14, 'Nereid', 'Highly eccentric orbit around Neptune', false, 'Irregular', 1, 4300, false, 8, NULL, NULL);
INSERT INTO public.moon VALUES (15, 'Charon', 'Largest moon of Pluto', false, 'Double Planet', 1, 5900, true, 1, NULL, NULL);
INSERT INTO public.moon VALUES (16, 'Nix', 'Small moon of the Pluto system', false, 'Irregular', 1, 5900, false, 1, NULL, NULL);
INSERT INTO public.moon VALUES (17, 'Dysnomia', 'Only known moon of the dwarf planet Eris', false, 'Rocky', 1, 14000, true, 1, NULL, NULL);
INSERT INTO public.moon VALUES (18, 'Proxima b-1', 'Hypothetical moon of Proxima b', false, 'Rocky', 1, 4, true, 9, NULL, NULL);
INSERT INTO public.moon VALUES (19, 'Sirius-Alpha', 'Moon orbiting a gas giant near Sirius', false, 'Gas-Captured', 10, 8, true, 11, NULL, NULL);
INSERT INTO public.moon VALUES (20, 'Rigel Prime Moon', 'Large rocky moon in the Rigel system', false, 'Rocky', 5, 860, true, 15, NULL, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Smallest planet in the solar system', false, 'Terrestrial', 3, 77, true, 1, NULL, NULL);
INSERT INTO public.planet VALUES (2, 'Venus', 'Second planet from the Sun', false, 'Terrestrial', 48, 40, true, 1, NULL, NULL);
INSERT INTO public.planet VALUES (3, 'Earth', 'Our home planet with life', true, 'Terrestrial', 59, 0, true, 1, NULL, NULL);
INSERT INTO public.planet VALUES (4, 'Mars', 'The red planet', false, 'Terrestrial', 6, 225, true, 1, NULL, NULL);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Largest planet in the solar system', false, 'Gas Giant', 1898, 588, true, 1, NULL, NULL);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Famous for its ring system', false, 'Gas Giant', 568, 1200, true, 1, NULL, NULL);
INSERT INTO public.planet VALUES (7, 'Uranus', 'An ice giant with a tilted axis', false, 'Ice Giant', 86, 2600, true, 1, NULL, NULL);
INSERT INTO public.planet VALUES (8, 'Neptune', 'The farthest planet from the Sun', false, 'Ice Giant', 102, 4300, true, 1, NULL, NULL);
INSERT INTO public.planet VALUES (9, 'Proxima b', 'Exoplanet in the habitable zone', true, 'Super-Earth', 1, 4, true, 3, NULL, NULL);
INSERT INTO public.planet VALUES (10, 'Proxima c', 'A cold super-Earth or mini-Neptune', false, 'Super-Earth', 7, 4, true, 3, NULL, NULL);
INSERT INTO public.planet VALUES (11, 'Sirius Ab', 'Hypothetical planet near Sirius', false, 'Gas Giant', 500, 8, true, 2, NULL, NULL);
INSERT INTO public.planet VALUES (12, 'Betelgeuse Prime', 'Massive rocky world near red giant', false, 'Terrestrial', 200, 642, true, 4, NULL, NULL);
INSERT INTO public.planet VALUES (13, 'Alpheratz I', 'Hot gas giant near Andromeda star', false, 'Gas Giant', 900, 97, true, 5, NULL, NULL);
INSERT INTO public.planet VALUES (14, 'Mirach Prime', 'Red-tinted world near Mirach', false, 'Ice Giant', 150, 197, true, 6, NULL, NULL);
INSERT INTO public.planet VALUES (15, 'Rigel VII', 'Fictional planet name near Rigel', false, 'Terrestrial', 15, 860, true, 7, NULL, NULL);
INSERT INTO public.planet VALUES (16, 'Gliese 581g', 'Unconfirmed habitable exoplanet', true, 'Super-Earth', 3, 20, true, 1, NULL, NULL);
INSERT INTO public.planet VALUES (17, 'Kepler-22b', 'First planet in habitable zone', true, 'Super-Earth', 2, 600, true, 1, NULL, NULL);
INSERT INTO public.planet VALUES (18, 'HD 209458 b', 'Osiris - an evaporating planet', false, 'Gas Giant', 220, 150, true, 1, NULL, NULL);
INSERT INTO public.planet VALUES (19, '55 Cancri e', 'Diamond planet candidate', false, 'Super-Earth', 8, 40, true, 1, NULL, NULL);
INSERT INTO public.planet VALUES (20, 'WASP-12b', 'Hot Jupiter being consumed', false, 'Gas Giant', 440, 870, true, 1, NULL, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'G-type main-sequence star at center of Solar Sys', true, 1989, 609, true, 2, NULL, NULL);
INSERT INTO public.star VALUES (2, 'Sirius', 'The brightest star in the night sky', false, 2021, 171, true, 2, NULL, NULL);
INSERT INTO public.star VALUES (3, 'Proxima Centauri', 'The closest known star to the Sun', false, 123, 15, true, 2, NULL, NULL);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 'A massive red supergiant in Orion', false, 1650, 887, false, 2, NULL, NULL);
INSERT INTO public.star VALUES (5, 'Alpheratz', 'The brightest star in Andromeda galaxy', false, 360, 45, true, 1, NULL, NULL);
INSERT INTO public.star VALUES (6, 'Mirach', 'A large cool red giant in Andromeda', false, 400, 100, true, 1, NULL, NULL);
INSERT INTO public.star VALUES (7, 'Rigel', 'A blue supergiant star in the Orion nebula', false, 2100, 78, false, 2, NULL, NULL);
INSERT INTO public.star VALUES (8, 'M51 UT1', 'Massive star in the Whirlpool galaxy', false, 1800, 50, true, 6, NULL, NULL);
INSERT INTO public.star VALUES (9, 'M51 UT2', 'Another notable star system in the Whirlpool', false, 120, 12, true, 6, NULL, NULL);


--
-- Data for Name: star_with_planets; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star_with_planets VALUES (1, 1, 1, NULL, NULL);
INSERT INTO public.star_with_planets VALUES (2, 1, 2, NULL, NULL);
INSERT INTO public.star_with_planets VALUES (3, 1, 3, NULL, NULL);
INSERT INTO public.star_with_planets VALUES (4, 3, 9, NULL, NULL);
INSERT INTO public.star_with_planets VALUES (5, 7, 15, NULL, NULL);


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

SELECT pg_catalog.setval('public.planet_planet_id_seq', 20, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 9, true);


--
-- Name: star_with_planets_star_with_planets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_with_planets_star_with_planets_id_seq', 5, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star_with_planets star_with_planets_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_with_planets
    ADD CONSTRAINT star_with_planets_pkey PRIMARY KEY (star_with_planets_id);


--
-- Name: star_with_planets star_with_planets_star_id_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_with_planets
    ADD CONSTRAINT star_with_planets_star_id_planet_id_key UNIQUE (star_id, planet_id);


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
-- Name: star_with_planets star_with_planets_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_with_planets
    ADD CONSTRAINT star_with_planets_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: star_with_planets star_with_planets_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_with_planets
    ADD CONSTRAINT star_with_planets_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

