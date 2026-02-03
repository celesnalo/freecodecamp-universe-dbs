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
-- Name: blackhole; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.blackhole (
    blackhole_id integer NOT NULL,
    name character varying(100) NOT NULL,
    mass_solar_masses numeric(20,2) NOT NULL,
    distance_ly numeric(20,2)
);


ALTER TABLE public.blackhole OWNER TO freecodecamp;

--
-- Name: blackhole_blackhole_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.blackhole_blackhole_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.blackhole_blackhole_id_seq OWNER TO freecodecamp;

--
-- Name: blackhole_blackhole_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.blackhole_blackhole_id_seq OWNED BY public.blackhole.blackhole_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    radius_in_km numeric(10,2) NOT NULL,
    age integer NOT NULL,
    description text NOT NULL,
    number_of_stars integer NOT NULL,
    has_blackhole boolean DEFAULT false NOT NULL,
    is_spiral boolean DEFAULT false NOT NULL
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
    radius_in_km numeric(10,2) NOT NULL,
    age integer NOT NULL,
    description text NOT NULL,
    number_of_orbits_in_thousands integer NOT NULL,
    is_extinct boolean DEFAULT false NOT NULL,
    has_ring boolean DEFAULT false NOT NULL,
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
    radius_in_km numeric(10,2) NOT NULL,
    age integer NOT NULL,
    description text NOT NULL,
    number_of_moons integer NOT NULL,
    has_life boolean DEFAULT false NOT NULL,
    has_been_visited_by_humans boolean DEFAULT false NOT NULL,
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
-- Name: solar_system; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.solar_system (
    solar_system_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text NOT NULL,
    age integer NOT NULL
);


ALTER TABLE public.solar_system OWNER TO freecodecamp;

--
-- Name: solar_system_solar_system_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.solar_system_solar_system_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.solar_system_solar_system_seq OWNER TO freecodecamp;

--
-- Name: solar_system_solar_system_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.solar_system_solar_system_seq OWNED BY public.solar_system.solar_system_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    radius_in_km numeric(12,2) NOT NULL,
    age integer NOT NULL,
    description text NOT NULL,
    number_of_planets integer NOT NULL,
    is_a_planet boolean DEFAULT false NOT NULL,
    has_a_name boolean DEFAULT false NOT NULL,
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
-- Name: blackhole blackhole_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole ALTER COLUMN blackhole_id SET DEFAULT nextval('public.blackhole_blackhole_id_seq'::regclass);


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
-- Name: solar_system solar_system_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system ALTER COLUMN solar_system_id SET DEFAULT nextval('public.solar_system_solar_system_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: blackhole; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.blackhole VALUES (1, 'Sagittarius A*', 4300000.00, 26000.00);
INSERT INTO public.blackhole VALUES (2, 'M87*', 6500000000.00, 53000000.00);
INSERT INTO public.blackhole VALUES (3, 'Cygnus X-1', 21.20, 6070.00);
INSERT INTO public.blackhole VALUES (4, 'LIGO BH1', 36.00, 1300000000.00);
INSERT INTO public.blackhole VALUES (5, 'LIGO BH2', 29.00, 1300000000.00);
INSERT INTO public.blackhole VALUES (6, 'TON 618', 66000000000.00, 10400000000.00);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 50000.00, 13600, 'Our home galaxy', 300000000, true, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 110000.00, 10000, 'Closest spiral galaxy', 1000000000, true, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 30000.00, 12000, 'Small spiral galaxy', 40000000, false, true);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 50000.00, 13000, 'Bright galaxy with dust ring', 800000000, true, false);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 60000.00, 12000, 'Spiral galaxy interacting', 160000000, true, true);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 60000.00, 13000, 'Massive elliptical galaxy', 1000000000, true, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 1737.10, 4500, 'Earth''s Moon', 1000, false, false, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 11.30, 4500, 'Mars''s inner moon', 500, false, false, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 6.20, 4500, 'Mars''s outer moon', 300, false, false, 4);
INSERT INTO public.moon VALUES (4, 'Io', 1821.60, 4500, 'Largest moon of Jupiter', 2000, false, false, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 1560.80, 4500, 'Icy moon of Jupiter', 1800, false, false, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 2634.10, 4500, 'Largest moon in solar system', 1500, false, false, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 2410.30, 4500, 'Moon of Jupiter', 1400, false, false, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 2574.70, 4500, 'Largest moon of Saturn', 1200, false, true, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 252.10, 4500, 'Icy moon of Saturn', 800, false, true, 6);
INSERT INTO public.moon VALUES (10, 'Mimas', 198.20, 4500, 'Moon of Saturn', 500, false, true, 6);
INSERT INTO public.moon VALUES (11, 'Triton', 1353.40, 4500, 'Largest moon of Neptune', 700, false, false, 7);
INSERT INTO public.moon VALUES (12, 'Nereid', 170.00, 4500, 'Moon of Neptune', 300, false, false, 7);
INSERT INTO public.moon VALUES (13, 'Charon', 606.00, 4500, 'Moon of Pluto', 400, false, false, 8);
INSERT INTO public.moon VALUES (14, 'Hydra', 50.00, 4500, 'Moon of Pluto', 200, false, false, 8);
INSERT INTO public.moon VALUES (15, 'Nix', 49.50, 4500, 'Moon of Pluto', 200, false, false, 8);
INSERT INTO public.moon VALUES (16, 'Kerberos', 30.00, 4500, 'Moon of Pluto', 100, false, false, 9);
INSERT INTO public.moon VALUES (17, 'Styx', 16.00, 4500, 'Moon of Pluto', 100, false, false, 9);
INSERT INTO public.moon VALUES (18, 'MoonX1', 120.00, 4500, 'Fictional moon', 500, false, false, 10);
INSERT INTO public.moon VALUES (19, 'MoonX2', 150.00, 4500, 'Fictional moon', 400, false, false, 11);
INSERT INTO public.moon VALUES (20, 'MoonX3', 180.00, 4500, 'Fictional moon', 300, false, false, 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 2439.70, 4500, 'Closest planet to the Sun', 0, false, false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 6051.80, 4500, 'Second planet from the Sun', 0, false, false, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 6371.00, 4500, 'Our home planet', 1, true, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 3389.50, 4500, 'Red planet', 2, false, true, 1);
INSERT INTO public.planet VALUES (5, 'Proxima b', 7160.00, 4500, 'Exoplanet orbiting Proxima Centauri', 0, false, false, 2);
INSERT INTO public.planet VALUES (6, 'Alpha Centauri Bb', 7000.00, 5000, 'Exoplanet orbiting Alpha Centauri A', 0, false, false, 3);
INSERT INTO public.planet VALUES (7, 'Sirius c1', 6000.00, 242, 'Fictional planet around Sirius', 1, false, false, 4);
INSERT INTO public.planet VALUES (8, 'Betelgeuse b1', 12000.00, 10000, 'Fictional planet around Betelgeuse', 0, false, false, 5);
INSERT INTO public.planet VALUES (9, 'Betelgeuse b2', 10000.00, 10000, 'Second fictional planet around Betelgeuse', 2, false, false, 5);
INSERT INTO public.planet VALUES (10, 'Rigel r1', 11000.00, 8000, 'Fictional planet around Rigel', 1, false, false, 6);
INSERT INTO public.planet VALUES (11, 'Rigel r2', 9000.00, 8000, 'Second fictional planet around Rigel', 0, false, false, 6);
INSERT INTO public.planet VALUES (12, 'Rigel r3', 9500.00, 8000, 'Third fictional planet around Rigel', 2, false, false, 6);


--
-- Data for Name: solar_system; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.solar_system VALUES (1, 'Solar System', 'Our home solar system with the Sun and planets', 4600);
INSERT INTO public.solar_system VALUES (2, 'Alpha Centauri System', 'Star system closest to our Sun', 5000);
INSERT INTO public.solar_system VALUES (3, 'Sirius System', 'Brightest star system in the night sky', 242);
INSERT INTO public.solar_system VALUES (4, 'Betelgeuse System', 'Red supergiant system in Orion', 10000);
INSERT INTO public.solar_system VALUES (5, 'Rigel System', 'Blue supergiant system in Orion', 8000);
INSERT INTO public.solar_system VALUES (6, 'Proxima Centauri System', 'Closest star to the Sun', 4500);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 695700.00, 4600, 'Our solar system star', 8, false, true, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 100000.00, 4500, 'Closest star to the Sun', 1, false, true, 1);
INSERT INTO public.star VALUES (3, 'Alpha Centauri A', 1230000.00, 5000, 'Brightest star in Alpha Centauri system', 2, false, true, 2);
INSERT INTO public.star VALUES (4, 'Sirius', 1189640.00, 242, 'Brightest star in the night sky', 0, false, true, 3);
INSERT INTO public.star VALUES (5, 'Betelgeuse', 887000000.00, 10000, 'Red supergiant in Orion', 0, false, true, 4);
INSERT INTO public.star VALUES (6, 'Rigel', 788000000.00, 8000, 'Blue supergiant in Orion', 0, false, true, 5);


--
-- Name: blackhole_blackhole_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.blackhole_blackhole_id_seq', 6, true);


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
-- Name: solar_system_solar_system_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.solar_system_solar_system_seq', 6, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: blackhole blackhole_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole
    ADD CONSTRAINT blackhole_name_key UNIQUE (name);


--
-- Name: blackhole blackhole_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole
    ADD CONSTRAINT blackhole_pkey PRIMARY KEY (blackhole_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: solar_system solar_system_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system
    ADD CONSTRAINT solar_system_pkey PRIMARY KEY (solar_system_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: galaxy unique_galaxy_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_galaxy_name UNIQUE (name);


--
-- Name: moon unique_moon_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT unique_moon_name UNIQUE (name);


--
-- Name: planet unique_planet_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT unique_planet_name UNIQUE (name);


--
-- Name: solar_system unique_solar_system_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system
    ADD CONSTRAINT unique_solar_system_name UNIQUE (name);


--
-- Name: star unique_star_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT unique_star_name UNIQUE (name);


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

