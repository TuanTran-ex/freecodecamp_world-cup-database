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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    best_game integer DEFAULT 0,
    user_id integer
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 11, 9);
INSERT INTO public.games VALUES (2, 11, 9);
INSERT INTO public.games VALUES (3, 11, 9);
INSERT INTO public.games VALUES (4, 11, 9);
INSERT INTO public.games VALUES (5, 11, 9);
INSERT INTO public.games VALUES (6, 11, 9);
INSERT INTO public.games VALUES (7, 11, 9);
INSERT INTO public.games VALUES (8, 11, 9);
INSERT INTO public.games VALUES (9, 1, 15);
INSERT INTO public.games VALUES (10, 5, 16);
INSERT INTO public.games VALUES (11, 5, 16);
INSERT INTO public.games VALUES (12, 5, 16);
INSERT INTO public.games VALUES (13, 5, 16);
INSERT INTO public.games VALUES (14, 5, 16);
INSERT INTO public.games VALUES (15, 8, 17);
INSERT INTO public.games VALUES (16, 8, 17);
INSERT INTO public.games VALUES (17, 8, 17);
INSERT INTO public.games VALUES (18, 8, 17);
INSERT INTO public.games VALUES (19, 8, 17);
INSERT INTO public.games VALUES (20, 8, 17);
INSERT INTO public.games VALUES (21, 8, 17);
INSERT INTO public.games VALUES (22, 8, 17);
INSERT INTO public.games VALUES (23, 4, 17);
INSERT INTO public.games VALUES (24, 4, 17);
INSERT INTO public.games VALUES (25, 4, 17);
INSERT INTO public.games VALUES (26, 4, 17);
INSERT INTO public.games VALUES (27, 2, 18);
INSERT INTO public.games VALUES (28, 2, 18);
INSERT INTO public.games VALUES (29, 10, 18);
INSERT INTO public.games VALUES (30, 10, 18);
INSERT INTO public.games VALUES (31, 10, 18);
INSERT INTO public.games VALUES (32, 10, 18);
INSERT INTO public.games VALUES (33, 10, 18);
INSERT INTO public.games VALUES (34, 10, 18);
INSERT INTO public.games VALUES (35, 10, 18);
INSERT INTO public.games VALUES (36, 10, 18);
INSERT INTO public.games VALUES (37, 10, 18);
INSERT INTO public.games VALUES (38, 10, 18);
INSERT INTO public.games VALUES (39, 10, 17);
INSERT INTO public.games VALUES (40, 10, 17);
INSERT INTO public.games VALUES (41, 10, 17);
INSERT INTO public.games VALUES (42, 10, 17);
INSERT INTO public.games VALUES (43, 10, 17);
INSERT INTO public.games VALUES (44, 10, 17);
INSERT INTO public.games VALUES (45, 10, 17);
INSERT INTO public.games VALUES (46, 10, 17);
INSERT INTO public.games VALUES (47, 10, 17);
INSERT INTO public.games VALUES (48, 10, 17);
INSERT INTO public.games VALUES (49, 10, 17);
INSERT INTO public.games VALUES (50, 10, 17);
INSERT INTO public.games VALUES (51, 10, 17);
INSERT INTO public.games VALUES (52, 10, 17);
INSERT INTO public.games VALUES (53, 10, 17);
INSERT INTO public.games VALUES (54, 10, 17);
INSERT INTO public.games VALUES (55, 10, 17);
INSERT INTO public.games VALUES (56, 10, 17);
INSERT INTO public.games VALUES (57, 10, 17);
INSERT INTO public.games VALUES (58, 10, 17);
INSERT INTO public.games VALUES (59, 5, 17);
INSERT INTO public.games VALUES (60, 5, 17);
INSERT INTO public.games VALUES (61, 5, 17);
INSERT INTO public.games VALUES (62, 5, 17);
INSERT INTO public.games VALUES (63, 5, 17);
INSERT INTO public.games VALUES (64, 3, 20);
INSERT INTO public.games VALUES (65, 3, 20);
INSERT INTO public.games VALUES (66, 3, 20);
INSERT INTO public.games VALUES (67, 4, 21);
INSERT INTO public.games VALUES (68, 3, 21);
INSERT INTO public.games VALUES (69, 4, 22);
INSERT INTO public.games VALUES (70, 10, 22);
INSERT INTO public.games VALUES (71, 9, 23);
INSERT INTO public.games VALUES (72, 6, 23);
INSERT INTO public.games VALUES (73, 1, 22);
INSERT INTO public.games VALUES (74, 12, 22);
INSERT INTO public.games VALUES (75, 4, 22);
INSERT INTO public.games VALUES (76, 638, 24);
INSERT INTO public.games VALUES (77, 372, 24);
INSERT INTO public.games VALUES (78, 726, 25);
INSERT INTO public.games VALUES (79, 332, 25);
INSERT INTO public.games VALUES (80, 943, 24);
INSERT INTO public.games VALUES (81, 221, 24);
INSERT INTO public.games VALUES (82, 328, 24);
INSERT INTO public.games VALUES (83, 677, 26);
INSERT INTO public.games VALUES (84, 573, 26);
INSERT INTO public.games VALUES (85, 278, 27);
INSERT INTO public.games VALUES (86, 936, 27);
INSERT INTO public.games VALUES (87, 466, 26);
INSERT INTO public.games VALUES (88, 432, 26);
INSERT INTO public.games VALUES (89, 20, 26);
INSERT INTO public.games VALUES (90, 135, 28);
INSERT INTO public.games VALUES (91, 960, 28);
INSERT INTO public.games VALUES (92, 123, 29);
INSERT INTO public.games VALUES (93, 559, 29);
INSERT INTO public.games VALUES (94, 23, 28);
INSERT INTO public.games VALUES (95, 802, 28);
INSERT INTO public.games VALUES (96, 590, 28);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'test');
INSERT INTO public.users VALUES (2, 'test2');
INSERT INTO public.users VALUES (3, 'test3');
INSERT INTO public.users VALUES (4, 'test4');
INSERT INTO public.users VALUES (5, 'test5');
INSERT INTO public.users VALUES (6, '200');
INSERT INTO public.users VALUES (7, 'test11');
INSERT INTO public.users VALUES (8, 'test12');
INSERT INTO public.users VALUES (9, 'test13');
INSERT INTO public.users VALUES (10, 'test15');
INSERT INTO public.users VALUES (11, 'test20');
INSERT INTO public.users VALUES (12, 'test21');
INSERT INTO public.users VALUES (13, 'test23');
INSERT INTO public.users VALUES (14, 'test25');
INSERT INTO public.users VALUES (15, 'test26');
INSERT INTO public.users VALUES (16, 'test27');
INSERT INTO public.users VALUES (17, 'user_1756746299324');
INSERT INTO public.users VALUES (18, 'user_1756746299323');
INSERT INTO public.users VALUES (19, 'test30');
INSERT INTO public.users VALUES (20, 'test31');
INSERT INTO public.users VALUES (21, 'test33');
INSERT INTO public.users VALUES (22, 'user_1756746801588');
INSERT INTO public.users VALUES (23, 'user_1756746801587');
INSERT INTO public.users VALUES (24, 'user_1756746822658');
INSERT INTO public.users VALUES (25, 'user_1756746822657');
INSERT INTO public.users VALUES (26, 'user_1756746939170');
INSERT INTO public.users VALUES (27, 'user_1756746939169');
INSERT INTO public.users VALUES (28, 'user_1756746962019');
INSERT INTO public.users VALUES (29, 'user_1756746962018');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 96, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 29, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

