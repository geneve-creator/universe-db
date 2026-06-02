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
    name character varying(15) NOT NULL,
    nombrado_por_carlsagan boolean,
    nombrado_por_starwars boolean,
    edad_estimada_millones integer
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
-- Name: meteoritos; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.meteoritos (
    meteoritos_id integer NOT NULL,
    name character varying(15) NOT NULL,
    anio_descubrimento integer,
    diametro integer
);


ALTER TABLE public.meteoritos OWNER TO freecodecamp;

--
-- Name: meteoritos_meteorito_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.meteoritos_meteorito_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.meteoritos_meteorito_id_seq OWNER TO freecodecamp;

--
-- Name: meteoritos_meteorito_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.meteoritos_meteorito_id_seq OWNED BY public.meteoritos.meteoritos_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(15) NOT NULL,
    distancia_desde_tierra numeric(10,2),
    planet_id integer,
    tiene_atmosfera boolean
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
    name character varying(15) NOT NULL,
    peq_descrip text,
    star_id integer,
    cantidad_anillos integer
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
    name character varying(15) NOT NULL,
    galaxy_id integer,
    brillo_intenso boolean,
    notas text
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
-- Name: meteoritos meteoritos_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.meteoritos ALTER COLUMN meteoritos_id SET DEFAULT nextval('public.meteoritos_meteorito_id_seq'::regclass);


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

INSERT INTO public.galaxy VALUES (1, 'Andromed', true, false, NULL);
INSERT INTO public.galaxy VALUES (2, 'Via Lactea', true, false, NULL);
INSERT INTO public.galaxy VALUES (3, 'Tatooine-Sys', false, true, NULL);
INSERT INTO public.galaxy VALUES (4, 'espirales', true, false, NULL);
INSERT INTO public.galaxy VALUES (5, 'elipticas', true, false, NULL);
INSERT INTO public.galaxy VALUES (6, 'irregulares', true, false, NULL);


--
-- Data for Name: meteoritos; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.meteoritos VALUES (1, 'Hoba', 1990, 3);
INSERT INTO public.meteoritos VALUES (2, 'Allende', 1969, 1);
INSERT INTO public.meteoritos VALUES (3, 'Canyon', 1939, 5);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'luna', 384400.00, 1, NULL);
INSERT INTO public.moon VALUES (2, 'fobos', 9377.00, 2, NULL);
INSERT INTO public.moon VALUES (3, 'deimoss', 9377.00, 2, NULL);
INSERT INTO public.moon VALUES (4, 'Luna', NULL, 1, false);
INSERT INTO public.moon VALUES (5, 'Fobos', NULL, 2, false);
INSERT INTO public.moon VALUES (6, 'Deimos', NULL, 2, false);
INSERT INTO public.moon VALUES (7, 'Io', NULL, 3, false);
INSERT INTO public.moon VALUES (8, 'Europa', NULL, 3, false);
INSERT INTO public.moon VALUES (9, 'Ganimedes', NULL, 3, true);
INSERT INTO public.moon VALUES (10, 'Calisto', NULL, 3, false);
INSERT INTO public.moon VALUES (11, 'Titan', NULL, 4, true);
INSERT INTO public.moon VALUES (12, 'Encélado', NULL, 4, false);
INSERT INTO public.moon VALUES (13, 'Mimas', NULL, 4, false);
INSERT INTO public.moon VALUES (14, 'Encelado2', NULL, 4, false);
INSERT INTO public.moon VALUES (15, 'Tethys', NULL, 4, false);
INSERT INTO public.moon VALUES (16, 'Dione', NULL, 4, false);
INSERT INTO public.moon VALUES (17, 'Rhea', NULL, 4, false);
INSERT INTO public.moon VALUES (18, 'Hyperion', NULL, 4, false);
INSERT INTO public.moon VALUES (19, 'Iapetus', NULL, 4, false);
INSERT INTO public.moon VALUES (20, 'Phoebe', NULL, 4, false);
INSERT INTO public.moon VALUES (21, 'Janus', NULL, 4, false);
INSERT INTO public.moon VALUES (22, 'Epimetheus', NULL, 4, false);
INSERT INTO public.moon VALUES (23, 'Pandora', NULL, 4, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Tierra', NULL, 1, NULL);
INSERT INTO public.planet VALUES (2, 'Marte', NULL, 1, NULL);
INSERT INTO public.planet VALUES (3, 'Jupiter', NULL, 1, NULL);
INSERT INTO public.planet VALUES (4, 'Sirio Prime', 'Un planeta muy muy lejano', 2, NULL);
INSERT INTO public.planet VALUES (5, 'Mercurio', NULL, 1, 0);
INSERT INTO public.planet VALUES (6, 'Venus', NULL, 1, 0);
INSERT INTO public.planet VALUES (7, 'Saturno', NULL, 1, 7);
INSERT INTO public.planet VALUES (8, 'Urano', NULL, 1, 13);
INSERT INTO public.planet VALUES (9, 'Neptuno', NULL, 1, 5);
INSERT INTO public.planet VALUES (10, 'Sirio B-1', NULL, 2, 0);
INSERT INTO public.planet VALUES (11, 'Sirio B-2', NULL, 2, 1);
INSERT INTO public.planet VALUES (12, 'Alpha C-1', NULL, 3, 0);
INSERT INTO public.planet VALUES (13, 'Alpha C-2', NULL, 3, 2);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 2, NULL, NULL);
INSERT INTO public.star VALUES (2, 'Sirio', 2, NULL, NULL);
INSERT INTO public.star VALUES (3, 'Alpha Centauri', 1, NULL, NULL);
INSERT INTO public.star VALUES (4, 'Polaris', 2, NULL, NULL);
INSERT INTO public.star VALUES (5, 'Betelgeuse', 2, NULL, NULL);
INSERT INTO public.star VALUES (6, 'Mirach', 1, NULL, NULL);
INSERT INTO public.star VALUES (7, 'mintaka', 2, NULL, NULL);
INSERT INTO public.star VALUES (8, 'alnilam', 2, NULL, NULL);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: meteoritos_meteorito_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.meteoritos_meteorito_id_seq', 3, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 23, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


--
-- Name: galaxy galaxy_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_unique UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: meteoritos meteoritos_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.meteoritos
    ADD CONSTRAINT meteoritos_name_unique UNIQUE (name);


--
-- Name: meteoritos meteoritos_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.meteoritos
    ADD CONSTRAINT meteoritos_pkey PRIMARY KEY (meteoritos_id);


--
-- Name: moon moon_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_unique UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_unique UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_unique UNIQUE (name);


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

