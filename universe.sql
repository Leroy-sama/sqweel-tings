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
    name character varying(100) NOT NULL,
    age_in_millions_of_years numeric(10,2),
    galaxy_types character varying(50),
    description text,
    no_of_stars integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_cluster; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_cluster (
    galaxy_cluster_id integer NOT NULL,
    name character varying(100) NOT NULL,
    density numeric(5,2),
    no_of_galaxies integer,
    dark_matter_perc numeric(5,2)
);


ALTER TABLE public.galaxy_cluster OWNER TO freecodecamp;

--
-- Name: galaxy_cluster_galaxy_cluster_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_cluster_galaxy_cluster_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_cluster_galaxy_cluster_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_cluster_galaxy_cluster_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_cluster_galaxy_cluster_id_seq OWNED BY public.galaxy_cluster.galaxy_cluster_id;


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
    name character varying(100) NOT NULL,
    size_in_kms numeric(10,2),
    composition character varying(100),
    gravity numeric(6,2),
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
    name character varying(100) NOT NULL,
    description text,
    is_spherical boolean DEFAULT true,
    distance_from_earth numeric(15,6),
    has_life boolean DEFAULT false,
    no_of_moons integer,
    star_id integer NOT NULL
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
    name character varying(100) NOT NULL,
    distance_from_earth numeric(10,2),
    age_in_millions_of_years numeric(10,2),
    color character varying(30),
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
-- Name: galaxy_cluster galaxy_cluster_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_cluster ALTER COLUMN galaxy_cluster_id SET DEFAULT nextval('public.galaxy_cluster_galaxy_cluster_id_seq'::regclass);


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
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 13600.00, 'Spiral', 'Home galaxy of our Solar System', 100000);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 14000.00, 'Spiral', 'Nearest major galaxy to the Milky Way', 100500);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 12000.00, 'Spiral', 'Small spiral galaxy in the Local Group', 40000);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 13200.00, 'Elliptical', 'Bright central bulge surrounded by a flat disk', 80000);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 10000.00, 'Spiral', 'Known for its striking spiral arms', 90000);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 13500.00, 'Elliptical', 'Massive galaxy with a supermassive black hole', 120000);


--
-- Data for Name: galaxy_cluster; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_cluster VALUES (1, 'Local Group', 1.20, 5, 27.50);
INSERT INTO public.galaxy_cluster VALUES (2, 'Virgo Cluster', 0.90, 8, 35.20);
INSERT INTO public.galaxy_cluster VALUES (3, 'Coma Cluster', 1.50, 12, 40.80);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (21, 'Luna', 3475.00, 'Rocky', 1.62, 13);
INSERT INTO public.moon VALUES (22, 'Phobos', 22.40, 'Rocky', 0.01, 14);
INSERT INTO public.moon VALUES (23, 'Deimos', 12.40, 'Rocky', 0.00, 24);
INSERT INTO public.moon VALUES (24, 'Io', 3643.00, 'Volcanic', 1.80, 19);
INSERT INTO public.moon VALUES (25, 'Europa', 3121.00, 'Icy', 1.30, 18);
INSERT INTO public.moon VALUES (26, 'Ganymede', 5268.00, 'Icy', 1.40, 17);
INSERT INTO public.moon VALUES (27, 'Callisto', 4821.00, 'Icy', 1.20, 13);
INSERT INTO public.moon VALUES (28, 'Titan', 5150.00, 'Nitrogen atmosphere', 1.35, 13);
INSERT INTO public.moon VALUES (29, 'Enceladus', 504.00, 'Icy', 0.11, 14);
INSERT INTO public.moon VALUES (30, 'Rhea', 1528.00, 'Icy', 0.26, 17);
INSERT INTO public.moon VALUES (31, 'Triton', 2706.00, 'Rocky/Icy', 0.78, 15);
INSERT INTO public.moon VALUES (32, 'Charon', 1208.00, 'Icy', 0.29, 16);
INSERT INTO public.moon VALUES (33, 'Kepler-1a Moon', 500.00, 'Rocky', 0.30, 18);
INSERT INTO public.moon VALUES (34, 'Kepler-1b Moon', 300.00, 'Icy', 0.20, 19);
INSERT INTO public.moon VALUES (35, 'Sirius b I', 2000.00, 'Metallic', 0.90, 20);
INSERT INTO public.moon VALUES (36, 'Sirius b II', 1800.00, 'Rocky', 0.70, 21);
INSERT INTO public.moon VALUES (37, 'Andromeda I-a', 4000.00, 'Icy', 1.10, 21);
INSERT INTO public.moon VALUES (38, 'Andromeda I-b', 3000.00, 'Rocky', 0.90, 22);
INSERT INTO public.moon VALUES (39, 'Vega I-a', 3200.00, 'Rocky', 0.80, 23);
INSERT INTO public.moon VALUES (40, 'Vega II-a', 1500.00, 'Icy', 0.40, 24);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (13, 'Mercury', 'Closest planet to the Sun', true, 0.000006, false, 0, 1);
INSERT INTO public.planet VALUES (14, 'Venus', 'Thick atmosphere, hottest planet', true, 0.000011, false, 0, 1);
INSERT INTO public.planet VALUES (15, 'Earth', 'Home planet with life', true, 0.000000, true, 1, 1);
INSERT INTO public.planet VALUES (16, 'Mars', 'The red planet', true, 0.000015, false, 2, 1);
INSERT INTO public.planet VALUES (17, 'Proxima b', 'Exoplanet possibly in the habitable zone', true, 4.240000, false, 1, 2);
INSERT INTO public.planet VALUES (18, 'Proxima c', 'Second planet orbiting Proxima Centauri', true, 4.240000, false, 0, 2);
INSERT INTO public.planet VALUES (19, 'Sirius b', 'White dwarf companion to Sirius A', true, 8.600000, false, 2, 3);
INSERT INTO public.planet VALUES (20, 'Sirius c', 'Hypothetical exoplanet', true, 8.600000, false, 2, 3);
INSERT INTO public.planet VALUES (21, 'Andromeda I', 'Gas giant in Andromeda galaxy', true, 97.000000, false, 3, 4);
INSERT INTO public.planet VALUES (22, 'Andromeda II', 'Rocky planet in Andromeda system', true, 97.000000, false, 2, 4);
INSERT INTO public.planet VALUES (23, 'Vega I', 'Hot gas giant orbiting close to Vega', true, 25.000000, false, 3, 6);
INSERT INTO public.planet VALUES (24, 'Vega II', 'Cold exoplanet far from Vega', true, 25.000000, false, 2, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 0.00, 4600.00, 'Yellow', 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 4.24, 4500.00, 'Red', 1);
INSERT INTO public.star VALUES (3, 'Sirius', 8.60, 250.00, 'White', 1);
INSERT INTO public.star VALUES (4, 'Alpha Andromedae', 97.00, 300.00, 'Blue', 2);
INSERT INTO public.star VALUES (5, 'Betelgeuse', 642.50, 10000.00, 'Red', 1);
INSERT INTO public.star VALUES (6, 'Vega', 25.00, 455.00, 'Blue-White', 3);


--
-- Name: galaxy_cluster_galaxy_cluster_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_cluster_galaxy_cluster_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 40, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 24, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy_cluster galaxy_cluster_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_cluster
    ADD CONSTRAINT galaxy_cluster_name_key UNIQUE (name);


--
-- Name: galaxy_cluster galaxy_cluster_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_cluster
    ADD CONSTRAINT galaxy_cluster_pkey PRIMARY KEY (galaxy_cluster_id);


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

