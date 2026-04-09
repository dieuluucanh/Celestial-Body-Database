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
    length_in_km integer,
    age_in_millions_of_years integer,
    distance_from_earth integer,
    weight_in_ton numeric(10,2),
    has_life boolean,
    is_spherical boolean,
    description text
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
    length_in_km integer,
    age_in_millions_of_years integer,
    distance_from_earth integer,
    weight_in_ton numeric(10,2),
    has_life boolean,
    is_spherical boolean,
    description text,
    planet_id integer NOT NULL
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
    length_in_km integer,
    age_in_millions_of_years integer,
    distance_from_earth integer,
    weight_in_ton numeric(10,2),
    has_life boolean,
    is_spherical boolean,
    description text,
    star_id integer NOT NULL,
    planet_type_id integer NOT NULL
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
-- Name: planet_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_type (
    planet_type_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text
);


ALTER TABLE public.planet_type OWNER TO freecodecamp;

--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_type_planet_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_type_planet_type_id_seq OWNER TO freecodecamp;

--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_type_planet_type_id_seq OWNED BY public.planet_type.planet_type_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    length_in_km integer,
    age_in_millions_of_years integer,
    distance_from_earth integer,
    weight_in_ton numeric(10,2),
    has_life boolean,
    is_spherical boolean,
    description text,
    galaxy_id integer NOT NULL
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
-- Name: planet_type planet_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type ALTER COLUMN planet_type_id SET DEFAULT nextval('public.planet_type_planet_type_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Alcyoneus', NULL, 10, NULL, NULL, false, false, 'A low-exitation, Fanaroff and Riley Class II radio galaxy, one of the largest discovered.');
INSERT INTO public.galaxy VALUES (2, 'Andromeda I', NULL, 100, NULL, NULL, false, false, 'Andromeda I is a dwarf spheroidal galaxy (dSph) about 2.40 million light-years away in the constellation Andromeda');
INSERT INTO public.galaxy VALUES (3, 'Backward Galaxy', NULL, 50, NULL, NULL, false, false, '');
INSERT INTO public.galaxy VALUES (4, 'Bear Paw Galaxy', NULL, 80, NULL, NULL, false, false, 'Also known as "Bear Claw Galaxy."');
INSERT INTO public.galaxy VALUES (5, 'Cigar Galaxy', NULL, 500, NULL, NULL, false, false, 'Also known as Messier 82 or M82');
INSERT INTO public.galaxy VALUES (6, 'Comet Galaxy', NULL, 1000, NULL, NULL, false, false, 'The comet effect is caused by tidal stripping by its galaxy cluster');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Phobos', NULL, NULL, NULL, NULL, false, true, NULL, 1);
INSERT INTO public.moon VALUES (2, 'Deimos', NULL, NULL, NULL, NULL, false, true, NULL, 2);
INSERT INTO public.moon VALUES (3, 'Io', NULL, NULL, NULL, NULL, false, true, NULL, 4);
INSERT INTO public.moon VALUES (4, 'Europa', NULL, NULL, NULL, NULL, false, true, NULL, 6);
INSERT INTO public.moon VALUES (5, 'Ganymede', NULL, NULL, NULL, NULL, false, true, NULL, 3);
INSERT INTO public.moon VALUES (6, 'Callisto', NULL, NULL, NULL, NULL, false, true, NULL, 7);
INSERT INTO public.moon VALUES (7, 'Amalthea', NULL, NULL, NULL, NULL, false, false, NULL, 8);
INSERT INTO public.moon VALUES (8, 'Himalia', NULL, NULL, NULL, NULL, false, true, NULL, 1);
INSERT INTO public.moon VALUES (9, 'Elara', NULL, NULL, NULL, NULL, false, true, NULL, 1);
INSERT INTO public.moon VALUES (10, 'Pasiphae', NULL, NULL, NULL, NULL, false, true, NULL, 1);
INSERT INTO public.moon VALUES (11, 'Sinope', NULL, NULL, NULL, NULL, false, true, NULL, 2);
INSERT INTO public.moon VALUES (12, 'Lysithea', NULL, NULL, NULL, NULL, false, true, NULL, 4);
INSERT INTO public.moon VALUES (13, 'Carme', NULL, NULL, NULL, NULL, false, true, NULL, 5);
INSERT INTO public.moon VALUES (14, 'Ananke', NULL, NULL, NULL, NULL, false, true, NULL, 6);
INSERT INTO public.moon VALUES (15, 'Leda', NULL, NULL, NULL, NULL, false, true, NULL, 7);
INSERT INTO public.moon VALUES (16, 'Thebe', NULL, NULL, NULL, NULL, false, true, NULL, 9);
INSERT INTO public.moon VALUES (17, 'Adrastea', NULL, NULL, NULL, NULL, false, true, NULL, 8);
INSERT INTO public.moon VALUES (18, 'Metis', NULL, NULL, NULL, NULL, false, false, NULL, 10);
INSERT INTO public.moon VALUES (19, 'Callirrhoe', NULL, NULL, NULL, NULL, false, false, NULL, 11);
INSERT INTO public.moon VALUES (20, 'Themisto', NULL, NULL, NULL, NULL, false, true, NULL, 5);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'SWEEPS-11 / SWEEPS-04', NULL, NULL, NULL, NULL, false, NULL, NULL, 1, 1);
INSERT INTO public.planet VALUES (2, 'Proxima Centauri b', NULL, NULL, NULL, NULL, false, NULL, NULL, 4, 2);
INSERT INTO public.planet VALUES (3, 'CT Chamaeleontis b', NULL, NULL, NULL, NULL, false, NULL, NULL, 2, 1);
INSERT INTO public.planet VALUES (4, 'Epsilon Indi Ab', NULL, NULL, NULL, NULL, false, NULL, NULL, 5, 3);
INSERT INTO public.planet VALUES (5, 'Upsilon Andromedae b', NULL, NULL, NULL, NULL, false, NULL, NULL, 6, 1);
INSERT INTO public.planet VALUES (6, 'Epsilon Indi', NULL, NULL, NULL, NULL, false, NULL, NULL, 4, 2);
INSERT INTO public.planet VALUES (7, 'Proxima Centauri', NULL, NULL, NULL, NULL, false, NULL, NULL, 2, 1);
INSERT INTO public.planet VALUES (8, 'Alpha Arietis b', NULL, NULL, NULL, NULL, false, NULL, NULL, 3, 1);
INSERT INTO public.planet VALUES (9, 'MOA-bin-29Lb', NULL, NULL, NULL, NULL, false, NULL, NULL, 1, 2);
INSERT INTO public.planet VALUES (10, 'TOI-1691 b', NULL, NULL, NULL, NULL, false, NULL, NULL, 3, 3);
INSERT INTO public.planet VALUES (11, 'HD 110082 b', NULL, NULL, NULL, NULL, false, NULL, NULL, 2, 1);
INSERT INTO public.planet VALUES (12, 'COCONUTS-2b', NULL, NULL, NULL, NULL, false, NULL, NULL, 1, 2);


--
-- Data for Name: planet_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_type VALUES (1, 'Mega-Earth', 'Proposed neologism for a massive terrestrial exoplanet that is at least ten times the mass of Earth');
INSERT INTO public.planet_type VALUES (2, 'Super-Earth', 'An extrasolar planet with a mass higher than Earth''s, but substantially below the mass of the Solar System''s smaller gas giants Uranus and Neptune, which are 14.5 and 17.1 Earth masses respectively.');
INSERT INTO public.planet_type VALUES (3, 'Sub-Earth', 'A classification of planets "substantially less massive" than Earth and Venus.');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Proxima Centauri', 100000, 5, NULL, NULL, false, true, NULL, 2);
INSERT INTO public.star VALUES (2, 'Barnard''s Star', 50000, 15, NULL, NULL, false, true, NULL, 4);
INSERT INTO public.star VALUES (3, 'Wolf 359', 150000, 20, NULL, NULL, false, true, NULL, 1);
INSERT INTO public.star VALUES (4, 'Lalande 21185', 20000, 43, NULL, NULL, false, true, NULL, 1);
INSERT INTO public.star VALUES (5, 'Ross 154', 400000, 67, NULL, NULL, false, true, NULL, 5);
INSERT INTO public.star VALUES (6, 'EZ Aquarii', 350000, 8, NULL, NULL, false, true, NULL, 6);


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
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_type_planet_type_id_seq', 3, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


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
-- Name: planet_type planet_type_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_name_key UNIQUE (name);


--
-- Name: planet_type planet_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_pkey PRIMARY KEY (planet_type_id);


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
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_planet_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_type_id_fkey FOREIGN KEY (planet_type_id) REFERENCES public.planet_type(planet_type_id);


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

