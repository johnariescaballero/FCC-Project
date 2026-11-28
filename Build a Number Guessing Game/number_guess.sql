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
-- Name: game_record; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.game_record (
    game_id integer NOT NULL,
    player_id integer NOT NULL,
    guess_count integer NOT NULL
);


ALTER TABLE public.game_record OWNER TO freecodecamp;

--
-- Name: game_record_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.game_record_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.game_record_game_id_seq OWNER TO freecodecamp;

--
-- Name: game_record_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.game_record_game_id_seq OWNED BY public.game_record.game_id;


--
-- Name: player_record; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.player_record (
    player_id integer NOT NULL,
    username character varying(50) NOT NULL
);


ALTER TABLE public.player_record OWNER TO freecodecamp;

--
-- Name: player_record_player_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.player_record_player_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.player_record_player_id_seq OWNER TO freecodecamp;

--
-- Name: player_record_player_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.player_record_player_id_seq OWNED BY public.player_record.player_id;


--
-- Name: game_record game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.game_record ALTER COLUMN game_id SET DEFAULT nextval('public.game_record_game_id_seq'::regclass);


--
-- Name: player_record player_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.player_record ALTER COLUMN player_id SET DEFAULT nextval('public.player_record_player_id_seq'::regclass);


--
-- Data for Name: game_record; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.game_record VALUES (1, 1, 9);
INSERT INTO public.game_record VALUES (2, 1, 12);
INSERT INTO public.game_record VALUES (3, 2, 9);


--
-- Data for Name: player_record; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.player_record VALUES (1, 'John');
INSERT INTO public.player_record VALUES (2, 'sexy_kai');


--
-- Name: game_record_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.game_record_game_id_seq', 3, true);


--
-- Name: player_record_player_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.player_record_player_id_seq', 2, true);


--
-- Name: game_record game_record_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.game_record
    ADD CONSTRAINT game_record_pkey PRIMARY KEY (game_id);


--
-- Name: player_record player_record_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.player_record
    ADD CONSTRAINT player_record_pkey PRIMARY KEY (player_id);


--
-- Name: game_record game_record_player_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.game_record
    ADD CONSTRAINT game_record_player_id_fkey FOREIGN KEY (player_id) REFERENCES public.player_record(player_id);


--
-- PostgreSQL database dump complete
--

