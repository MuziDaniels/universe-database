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
-- Name: constellation; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.constellation (
    constellation_id integer NOT NULL,
    name character varying(50) NOT NULL,
    abbreviation character varying(10),
    visible_in_northern_hemisphere boolean DEFAULT true,
    number_of_bright_stars integer,
    description text
);


ALTER TABLE public.constellation OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.constellation_constellation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.constellation_constellation_id_seq OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.constellation_constellation_id_seq OWNED BY public.constellation.constellation_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(45) NOT NULL,
    numberofstars integer NOT NULL,
    mass numeric(20,2) NOT NULL,
    description text,
    blackhole boolean,
    visibletotheeye boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxyid_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxyid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxyid_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxyid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxyid_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(45) NOT NULL,
    planet_id integer NOT NULL,
    diameter_km integer NOT NULL,
    orbital_period_days numeric,
    is_tidally_locked boolean NOT NULL,
    has_atmosphere boolean DEFAULT false
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moonid_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moonid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moonid_seq OWNER TO freecodecamp;

--
-- Name: moon_moonid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moonid_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(45) NOT NULL,
    star_id integer NOT NULL,
    diameter_km integer,
    rotation_period_hours integer,
    orbital_period_days numeric NOT NULL,
    has_life boolean NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planetid_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planetid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planetid_seq OWNER TO freecodecamp;

--
-- Name: planet_planetid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planetid_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(45) NOT NULL,
    galaxy_id integer NOT NULL,
    temperature integer NOT NULL,
    luminosity numeric(12,6),
    is_visibile boolean NOT NULL,
    has_planets boolean NOT NULL,
    description text,
    constellation_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_starid_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_starid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_starid_seq OWNER TO freecodecamp;

--
-- Name: star_starid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_starid_seq OWNED BY public.star.star_id;


--
-- Name: constellation constellation_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation ALTER COLUMN constellation_id SET DEFAULT nextval('public.constellation_constellation_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxyid_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moonid_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planetid_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_starid_seq'::regclass);


--
-- Data for Name: constellation; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.constellation VALUES (1, 'Orion', 'Ori', true, 7, 'Prominent winter constellation with Orion''s Belt');
INSERT INTO public.constellation VALUES (2, 'Ursa Major', 'UMa', true, 7, 'Contains the Big Dipper asterism');
INSERT INTO public.constellation VALUES (3, 'Cassiopeia', 'Cas', true, 5, 'Distinctive W shape in the northern sky');
INSERT INTO public.constellation VALUES (4, 'Scorpius', 'Sco', false, 11, 'Bright constellation visible in summer from southern hemisphere');
INSERT INTO public.constellation VALUES (5, 'Crux', 'Cru', false, 4, 'The Southern Cross, used for navigation');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 250000000, 1050000000000.00, 'Our home galaxy', true, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 1000000000, 1230000000000.00, 'Nearest large galaxy', true, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 40000000, 50000000000.00, 'Spiral galaxy in Local Group', false, true);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 100000000, 800000000000.00, 'Galaxy with prominent dust lane', true, false);
INSERT INTO public.galaxy VALUES (5, 'Centaurus A', 100000000, 1000000000000.00, 'Radio galaxy with active nucleus', true, false);
INSERT INTO public.galaxy VALUES (6, 'Whirlpool', 100000000, 160000000000.00, 'Interacting spiral galaxy', false, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 3474, 27.3, true, false);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 22, 0.3, true, false);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 12, 1.3, true, false);
INSERT INTO public.moon VALUES (4, 'Io', 5, 3643, 1.8, true, true);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 3122, 3.6, true, true);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 5268, 7.2, true, false);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 4821, 16.7, true, false);
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 167, 0.5, true, false);
INSERT INTO public.moon VALUES (9, 'Titan', 6, 5150, 15.9, true, true);
INSERT INTO public.moon VALUES (10, 'Enceladus', 6, 504, 1.4, true, true);
INSERT INTO public.moon VALUES (11, 'Tethys', 6, 1062, 1.9, true, false);
INSERT INTO public.moon VALUES (12, 'Dione', 6, 1123, 2.7, true, true);
INSERT INTO public.moon VALUES (13, 'Rhea', 6, 1528, 4.5, true, true);
INSERT INTO public.moon VALUES (14, 'Iapetus', 6, 1470, 79.3, true, false);
INSERT INTO public.moon VALUES (15, 'Mimas', 6, 396, 0.9, true, false);
INSERT INTO public.moon VALUES (16, 'Hyperion', 6, 270, 21.3, false, false);
INSERT INTO public.moon VALUES (17, 'Phoebe', 6, 213, 550.3, false, false);
INSERT INTO public.moon VALUES (18, 'Miranda', 7, 472, 1.4, true, false);
INSERT INTO public.moon VALUES (19, 'Ariel', 7, 1158, 2.5, true, false);
INSERT INTO public.moon VALUES (20, 'Triton', 8, 2707, 5.9, true, true);
INSERT INTO public.moon VALUES (21, 'Proteus', 8, 420, 1.1, true, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 4879, 1407, 88.0, false);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 12104, -5832, 224.7, false);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 12742, 24, 365.2, true);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 6779, 24, 687.0, false);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 139820, 10, 4331, false);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 116460, 11, 10759, false);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 50724, -17, 30687, false);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 49244, 16, 60182, false);
INSERT INTO public.planet VALUES (9, 'Proxima b', 2, 11500, NULL, 11.2, false);
INSERT INTO public.planet VALUES (10, 'Barnard''s Star b', 1, 13000, NULL, 233.0, false);
INSERT INTO public.planet VALUES (11, 'Kepler-22b', 1, 30000, NULL, 289.9, false);
INSERT INTO public.planet VALUES (12, 'TRAPPIST-1e', 1, 11685, NULL, 6.1, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 5778, 1.000000, true, true, 'Our star', NULL);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 3042, 0.001700, true, true, 'Closest known star to the Sun', NULL);
INSERT INTO public.star VALUES (3, 'Sirius', 1, 9940, 25.400000, true, false, 'Brightest star in the night sky', NULL);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 1, 3500, 126000.000000, true, false, 'Red supergiant', NULL);
INSERT INTO public.star VALUES (5, 'Rigel', 1, 12100, 120000.000000, true, false, 'Blue supergiant', NULL);
INSERT INTO public.star VALUES (6, 'Alpha Centauri A', 1, 5790, 1.500000, true, true, 'Nearest star system', NULL);


--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.constellation_constellation_id_seq', 5, true);


--
-- Name: galaxy_galaxyid_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxyid_seq', 6, true);


--
-- Name: moon_moonid_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moonid_seq', 21, true);


--
-- Name: planet_planetid_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planetid_seq', 12, true);


--
-- Name: star_starid_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_starid_seq', 6, true);


--
-- Name: constellation constellation_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_name_key UNIQUE (name);


--
-- Name: constellation constellation_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_pkey PRIMARY KEY (constellation_id);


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
-- Name: star star_constellation_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_constellation_id_fkey FOREIGN KEY (constellation_id) REFERENCES public.constellation(constellation_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

