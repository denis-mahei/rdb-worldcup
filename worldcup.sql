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

DROP DATABASE worldcup;
--
-- Name: worldcup; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE worldcup WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE worldcup OWNER TO freecodecamp;

\connect worldcup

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
    year integer NOT NULL,
    round character varying(50) NOT NULL,
    winner_id integer NOT NULL,
    opponent_id integer NOT NULL,
    winner_goals integer NOT NULL,
    opponent_goals integer NOT NULL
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
-- Name: teams; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.teams (
    team_id integer NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public.teams OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.teams_team_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.teams_team_id_seq OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.teams_team_id_seq OWNED BY public.teams.team_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: teams team_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams ALTER COLUMN team_id SET DEFAULT nextval('public.teams_team_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 2018, 'Final', 462, 463, 4, 2);
INSERT INTO public.games VALUES (2, 2018, 'Third Place', 464, 465, 2, 0);
INSERT INTO public.games VALUES (3, 2018, 'Semi-Final', 463, 465, 2, 1);
INSERT INTO public.games VALUES (4, 2018, 'Semi-Final', 462, 464, 1, 0);
INSERT INTO public.games VALUES (5, 2018, 'Quarter-Final', 463, 471, 3, 2);
INSERT INTO public.games VALUES (6, 2018, 'Quarter-Final', 465, 473, 2, 0);
INSERT INTO public.games VALUES (7, 2018, 'Quarter-Final', 464, 475, 2, 1);
INSERT INTO public.games VALUES (8, 2018, 'Quarter-Final', 462, 477, 2, 0);
INSERT INTO public.games VALUES (9, 2018, 'Eighth-Final', 465, 479, 2, 1);
INSERT INTO public.games VALUES (10, 2018, 'Eighth-Final', 473, 481, 1, 0);
INSERT INTO public.games VALUES (11, 2018, 'Eighth-Final', 464, 483, 3, 2);
INSERT INTO public.games VALUES (12, 2018, 'Eighth-Final', 475, 485, 2, 0);
INSERT INTO public.games VALUES (13, 2018, 'Eighth-Final', 463, 487, 2, 1);
INSERT INTO public.games VALUES (14, 2018, 'Eighth-Final', 471, 489, 2, 1);
INSERT INTO public.games VALUES (15, 2018, 'Eighth-Final', 477, 491, 2, 1);
INSERT INTO public.games VALUES (16, 2018, 'Eighth-Final', 462, 493, 4, 3);
INSERT INTO public.games VALUES (17, 2014, 'Final', 494, 493, 1, 0);
INSERT INTO public.games VALUES (18, 2014, 'Third Place', 496, 475, 3, 0);
INSERT INTO public.games VALUES (19, 2014, 'Semi-Final', 493, 496, 1, 0);
INSERT INTO public.games VALUES (20, 2014, 'Semi-Final', 494, 475, 7, 1);
INSERT INTO public.games VALUES (21, 2014, 'Quarter-Final', 496, 503, 1, 0);
INSERT INTO public.games VALUES (22, 2014, 'Quarter-Final', 493, 464, 1, 0);
INSERT INTO public.games VALUES (23, 2014, 'Quarter-Final', 475, 479, 2, 1);
INSERT INTO public.games VALUES (24, 2014, 'Quarter-Final', 494, 462, 1, 0);
INSERT INTO public.games VALUES (25, 2014, 'Eighth-Final', 475, 511, 2, 1);
INSERT INTO public.games VALUES (26, 2014, 'Eighth-Final', 479, 477, 2, 0);
INSERT INTO public.games VALUES (27, 2014, 'Eighth-Final', 462, 515, 2, 0);
INSERT INTO public.games VALUES (28, 2014, 'Eighth-Final', 494, 517, 2, 1);
INSERT INTO public.games VALUES (29, 2014, 'Eighth-Final', 496, 485, 2, 1);
INSERT INTO public.games VALUES (30, 2014, 'Eighth-Final', 503, 521, 2, 1);
INSERT INTO public.games VALUES (31, 2014, 'Eighth-Final', 493, 481, 1, 0);
INSERT INTO public.games VALUES (32, 2014, 'Eighth-Final', 464, 525, 2, 1);


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.teams VALUES (462, 'France');
INSERT INTO public.teams VALUES (463, 'Croatia');
INSERT INTO public.teams VALUES (464, 'Belgium');
INSERT INTO public.teams VALUES (465, 'England');
INSERT INTO public.teams VALUES (471, 'Russia');
INSERT INTO public.teams VALUES (473, 'Sweden');
INSERT INTO public.teams VALUES (475, 'Brazil');
INSERT INTO public.teams VALUES (477, 'Uruguay');
INSERT INTO public.teams VALUES (479, 'Colombia');
INSERT INTO public.teams VALUES (481, 'Switzerland');
INSERT INTO public.teams VALUES (483, 'Japan');
INSERT INTO public.teams VALUES (485, 'Mexico');
INSERT INTO public.teams VALUES (487, 'Denmark');
INSERT INTO public.teams VALUES (489, 'Spain');
INSERT INTO public.teams VALUES (491, 'Portugal');
INSERT INTO public.teams VALUES (493, 'Argentina');
INSERT INTO public.teams VALUES (494, 'Germany');
INSERT INTO public.teams VALUES (496, 'Netherlands');
INSERT INTO public.teams VALUES (503, 'Costa Rica');
INSERT INTO public.teams VALUES (511, 'Chile');
INSERT INTO public.teams VALUES (515, 'Nigeria');
INSERT INTO public.teams VALUES (517, 'Algeria');
INSERT INTO public.teams VALUES (521, 'Greece');
INSERT INTO public.teams VALUES (525, 'United States');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 32, true);


--
-- Name: teams_team_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.teams_team_id_seq', 781, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: teams teams_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_name_key UNIQUE (name);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (team_id);


--
-- Name: games games_opponent_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_opponent_id_fkey FOREIGN KEY (opponent_id) REFERENCES public.teams(team_id);


--
-- Name: games games_winner_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_winner_id_fkey FOREIGN KEY (winner_id) REFERENCES public.teams(team_id);


--
-- PostgreSQL database dump complete
--

