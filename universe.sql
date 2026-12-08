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
    name character varying(20),
    description text,
    galaxy_type character varying(15),
    age_in_million_years integer,
    discovered boolean NOT NULL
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
    name character varying(20),
    planet_id integer NOT NULL,
    is_spherical boolean,
    column5 text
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
    name character varying(20),
    has_life boolean,
    habitable boolean,
    star_id integer NOT NULL,
    distance_from_earth numeric(20,4)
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
-- Name: species; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.species (
    species_id integer NOT NULL,
    name character varying(20) NOT NULL,
    lifeform_type character varying(25) NOT NULL
);


ALTER TABLE public.species OWNER TO freecodecamp;

--
-- Name: species_species_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.species_species_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.species_species_id_seq OWNER TO freecodecamp;

--
-- Name: species_species_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.species_species_id_seq OWNED BY public.species.species_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(20),
    galaxy_id integer NOT NULL,
    distance_from_earth numeric(20,4),
    age_in_million_years integer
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
-- Name: species species_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.species ALTER COLUMN species_id SET DEFAULT nextval('public.species_species_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Velmora', 'A bright, well-ordered galaxy with wide arms rich in young blue stars.', 'Spiral', 10200, true);
INSERT INTO public.galaxy VALUES (2, 'Kaerith', 'A glowing galaxy with a strong central bar feeding gas into its arms.', 'Barred Spiral', 8700, true);
INSERT INTO public.galaxy VALUES (3, 'Orundis', 'A huge, smooth galaxy made mostly of ancient red and yellow stars.', 'Elliptical', 12500, true);
INSERT INTO public.galaxy VALUES (4, 'Thalvane', 'A chaotic galaxy with no clear shape, stretched by nearby gravity.', 'Irregular', 3100, true);
INSERT INTO public.galaxy VALUES (5, 'Zephyrine', 'A graceful spiral with tightly wound arms and a dusty core.', 'Spiral', 9400, true);
INSERT INTO public.galaxy VALUES (6, 'Drakhaal', 'A disc-shaped galaxy with a faded, armless structure and little new star formation.', 'Lenticular', 11300, true);
INSERT INTO public.galaxy VALUES (7, 'Ilumina', 'A luminous barred galaxy known for its bright, golden central bulge.', 'Barred Spiral', 7600, true);
INSERT INTO public.galaxy VALUES (8, 'Nyxora', 'A dark, distant giant that hides most of its stars behind thick dust clouds.', 'Elliptical', 13200, false);
INSERT INTO public.galaxy VALUES (9, 'Quorrin', 'A small, young galaxy bursting with new stars and glowing gas.', 'Irregular', 1800, true);
INSERT INTO public.galaxy VALUES (10, 'Aetherwind', 'A large spiral swept by powerful stellar winds along its outer arms.', 'Spiral', 9900, true);
INSERT INTO public.galaxy VALUES (11, 'Solvane', 'A calm lenticular galaxy with an old, quiet disc and a faint halo.', 'Lenticular', 10800, true);
INSERT INTO public.galaxy VALUES (12, 'Brimstar', 'A massive elliptical galaxy glowing with the light of aging red giants.', 'Elliptical', 12100, false);
INSERT INTO public.galaxy VALUES (13, 'Ytheris', 'A young spiral with many hot, short-lived stars in its arms.', 'Spiral', 6400, true);
INSERT INTO public.galaxy VALUES (14, 'Caldoran', 'A barred galaxy with a long, bright bar and two sweeping arms.', 'Barred Spiral', 8200, true);
INSERT INTO public.galaxy VALUES (15, 'Mirelune', 'A faint, irregular galaxy with scattered clusters and drifting gas.', 'Irregular', 2700, false);
INSERT INTO public.galaxy VALUES (16, 'Praxion', 'An ancient elliptical galaxy at the center of a dense galaxy cluster.', 'Elliptical', 12900, false);
INSERT INTO public.galaxy VALUES (17, 'Ostravel', 'A balanced spiral galaxy with a steady rate of star formation.', 'Spiral', 9100, true);
INSERT INTO public.galaxy VALUES (18, 'Hyvanna', 'A lenticular galaxy with a bright core and a thin, dusty ring.', 'Lenticular', 11700, true);
INSERT INTO public.galaxy VALUES (19, 'Luthrien', 'A barred spiral with a warped disc, shaped by a past galactic collision.', 'Barred Spiral', 7300, false);
INSERT INTO public.galaxy VALUES (20, 'Eskarra', 'A wide spiral galaxy with bright blue arms and a golden center.', 'Spiral', 8800, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Lirael', 1, true, NULL);
INSERT INTO public.moon VALUES (2, 'Obsyr', 2, true, NULL);
INSERT INTO public.moon VALUES (3, 'Tavish', 3, true, NULL);
INSERT INTO public.moon VALUES (4, 'Kethra', 5, true, NULL);
INSERT INTO public.moon VALUES (5, 'Nimbus', 5, true, NULL);
INSERT INTO public.moon VALUES (6, 'Vorn', 4, false, NULL);
INSERT INTO public.moon VALUES (7, 'Elowen', 6, true, NULL);
INSERT INTO public.moon VALUES (8, 'Ashgar', 7, true, NULL);
INSERT INTO public.moon VALUES (9, 'Pyxis', 8, true, NULL);
INSERT INTO public.moon VALUES (10, 'Dwyn', 9, false, NULL);
INSERT INTO public.moon VALUES (11, 'Calder', 10, true, NULL);
INSERT INTO public.moon VALUES (12, 'Sorrel', 11, true, NULL);
INSERT INTO public.moon VALUES (13, 'Ixara', 12, true, NULL);
INSERT INTO public.moon VALUES (14, 'Murmur', 13, true, NULL);
INSERT INTO public.moon VALUES (15, 'Thessaly', 14, false, NULL);
INSERT INTO public.moon VALUES (16, 'Quenby', 15, true, NULL);
INSERT INTO public.moon VALUES (17, 'Rhosyn', 16, true, NULL);
INSERT INTO public.moon VALUES (18, 'Varrow', 17, true, NULL);
INSERT INTO public.moon VALUES (19, 'Zephra', 18, true, NULL);
INSERT INTO public.moon VALUES (20, 'Aldwyn', 19, true, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Terravane', true, true, 1, 12018400.0003);
INSERT INTO public.planet VALUES (2, 'Oshun-4', true, true, 1, 12018399.9998);
INSERT INTO public.planet VALUES (3, 'Kryllos', true, false, 2, 48062900.0007);
INSERT INTO public.planet VALUES (4, 'Vesperis', false, true, 3, 209947299.9995);
INSERT INTO public.planet VALUES (5, 'Narmuth', false, false, 4, 75008600.0012);
INSERT INTO public.planet VALUES (6, 'Ilyria', true, true, 5, 33041199.9991);
INSERT INTO public.planet VALUES (7, 'Dromaar', true, false, 6, 160029700.0004);
INSERT INTO public.planet VALUES (8, 'Zenthara', true, true, 7, 89968100.0009);
INSERT INTO public.planet VALUES (9, 'Quillon', false, false, 8, 305112499.9996);
INSERT INTO public.planet VALUES (10, 'Sablewind', false, false, 9, 18006300.0002);
INSERT INTO public.planet VALUES (11, 'Eldoria', true, true, 10, 120073800.0006);
INSERT INTO public.planet VALUES (12, 'Mordessa', false, false, 11, 54983400.0015);
INSERT INTO public.planet VALUES (13, 'Pelagia', true, true, 12, 240087599.9993);
INSERT INTO public.planet VALUES (14, 'Cindrath', false, false, 13, 27034900.0001);
INSERT INTO public.planet VALUES (15, 'Auralis', true, true, 14, 139951200.0005);
INSERT INTO public.planet VALUES (16, 'Thornveil', true, true, 15, 64011699.9997);
INSERT INTO public.planet VALUES (17, 'Glacemar', false, false, 16, 279894500.0010);
INSERT INTO public.planet VALUES (18, 'Skarn', true, false, 17, 102046299.9994);
INSERT INTO public.planet VALUES (19, 'Lumeria', true, false, 18, 189977800.0008);
INSERT INTO public.planet VALUES (20, 'Brightmoor', false, false, 19, 38058200.0003);


--
-- Data for Name: species; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.species VALUES (1, 'Terrans', 'Human');
INSERT INTO public.species VALUES (2, 'Oshani', 'Aquatic creatures');
INSERT INTO public.species VALUES (3, 'Kryx', 'Insectoid');
INSERT INTO public.species VALUES (4, 'Ilyrian Bloomkin', 'Plants');
INSERT INTO public.species VALUES (5, 'Cryophages', 'Microbial');
INSERT INTO public.species VALUES (6, 'Zenthari', 'Humanoid aliens');
INSERT INTO public.species VALUES (7, 'Pelagori', 'Aquatic aliens');
INSERT INTO public.species VALUES (8, 'Auralith Mycelium', 'Fungal');
INSERT INTO public.species VALUES (9, 'Skarnites', 'Silicon-based life');
INSERT INTO public.species VALUES (10, 'Lumeri', 'Energy beings');
INSERT INTO public.species VALUES (11, 'Thornwalkers', 'Plants');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Aurelion', 1, 12018400.0000, 4600);
INSERT INTO public.star VALUES (2, 'Kaelthor', 2, 48062900.0000, 7200);
INSERT INTO public.star VALUES (3, 'Veyra', 3, 209947300.0000, 9800);
INSERT INTO public.star VALUES (4, 'Dunmarrow', 4, 75008600.0000, 2100);
INSERT INTO public.star VALUES (5, 'Sirrath', 5, 33041200.0000, 400);
INSERT INTO public.star VALUES (6, 'Oloran', 6, 160029700.0000, 5300);
INSERT INTO public.star VALUES (7, 'Tessarine', 7, 89968100.0000, 6500);
INSERT INTO public.star VALUES (8, 'Brannoc', 8, 305112500.0000, 11000);
INSERT INTO public.star VALUES (9, 'Xylos', 9, 18006300.0000, 100);
INSERT INTO public.star VALUES (10, 'Marrowfen', 10, 120073800.0000, 3900);
INSERT INTO public.star VALUES (11, 'Pyrrhus Minor', 11, 54983400.0000, 10400);
INSERT INTO public.star VALUES (12, 'Ilvane', 12, 240087600.0000, 8100);
INSERT INTO public.star VALUES (13, 'Zorrak', 13, 27034900.0000, 20);
INSERT INTO public.star VALUES (14, 'Calyndra', 14, 139951200.0000, 1800);
INSERT INTO public.star VALUES (15, 'Hesperon', 15, 64011700.0000, 2300);
INSERT INTO public.star VALUES (16, 'Nevari', 16, 279894500.0000, 12300);
INSERT INTO public.star VALUES (17, 'Talwyn', 17, 102046300.0000, 4900);
INSERT INTO public.star VALUES (18, 'Ostryx', 18, 189977800.0000, 5800);
INSERT INTO public.star VALUES (19, 'Fenwick-9', 19, 38058200.0000, 600);
INSERT INTO public.star VALUES (20, 'Lumaris', 20, 150021900.0000, 3200);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 20, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 20, true);


--
-- Name: species_species_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.species_species_id_seq', 11, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 20, true);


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
-- Name: species species_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.species
    ADD CONSTRAINT species_name_key UNIQUE (name);


--
-- Name: species species_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.species
    ADD CONSTRAINT species_pkey PRIMARY KEY (species_id);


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

