--
-- PostgreSQL database dump
--

\restrict 9Rm9m9EEjdoC2p6UpsDC5nsMG3B55ZoCF1liltmnjP3lbfqkcTlybgL7WPbepub

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-22 11:24:29 +0530

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- TOC entry 219 (class 1259 OID 17077)
-- Name: genres; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.genres (
    id integer CONSTRAINT "Genre_id_not_null" NOT NULL,
    name character varying(100) CONSTRAINT genre_name_not_null NOT NULL
);


ALTER TABLE public.genres OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 17082)
-- Name: Genre_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.genres ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."Genre_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 221 (class 1259 OID 17083)
-- Name: movies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.movies (
    id integer CONSTRAINT "Movies_id_not_null" NOT NULL,
    title character varying(200) NOT NULL,
    genre_id integer NOT NULL,
    runtime integer,
    release_date date,
    image character varying(255),
    description text
);


ALTER TABLE public.movies OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 17091)
-- Name: Movies_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.movies ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."Movies_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 223 (class 1259 OID 17092)
-- Name: persons; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.persons (
    id integer CONSTRAINT "Persons_id_not_null" NOT NULL,
    name character varying(100) NOT NULL,
    birth_date date,
    death_date date,
    description text,
    gender character varying(20),
    nationality character varying(50),
    image character varying(255)
);


ALTER TABLE public.persons OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 17099)
-- Name: Persons_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.persons ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."Persons_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 225 (class 1259 OID 17100)
-- Name: cast_crew; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cast_crew (
    movie_id integer NOT NULL,
    person_id integer NOT NULL,
    role_id integer NOT NULL
);


ALTER TABLE public.cast_crew OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 17106)
-- Name: roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.roles (
    id integer NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public.roles OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 17111)
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.roles ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.roles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 3860 (class 0 OID 17100)
-- Dependencies: 225
-- Data for Name: cast_crew; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.cast_crew VALUES (1, 1, 1);
INSERT INTO public.cast_crew VALUES (2, 1, 1);
INSERT INTO public.cast_crew VALUES (2, 69, 34);
INSERT INTO public.cast_crew VALUES (3, 1, 1);
INSERT INTO public.cast_crew VALUES (3, 2, 34);
INSERT INTO public.cast_crew VALUES (3, 87, 34);
INSERT INTO public.cast_crew VALUES (4, 4, 1);
INSERT INTO public.cast_crew VALUES (5, 4, 1);
INSERT INTO public.cast_crew VALUES (5, 3, 34);
INSERT INTO public.cast_crew VALUES (6, 4, 1);
INSERT INTO public.cast_crew VALUES (6, 3, 34);
INSERT INTO public.cast_crew VALUES (7, 5, 1);
INSERT INTO public.cast_crew VALUES (8, 5, 1);
INSERT INTO public.cast_crew VALUES (9, 5, 1);
INSERT INTO public.cast_crew VALUES (10, 5, 1);
INSERT INTO public.cast_crew VALUES (11, 5, 1);
INSERT INTO public.cast_crew VALUES (11, 68, 34);
INSERT INTO public.cast_crew VALUES (12, 6, 1);
INSERT INTO public.cast_crew VALUES (12, 89, 34);
INSERT INTO public.cast_crew VALUES (12, 90, 34);
INSERT INTO public.cast_crew VALUES (13, 6, 1);
INSERT INTO public.cast_crew VALUES (13, 67, 34);
INSERT INTO public.cast_crew VALUES (13, 92, 34);
INSERT INTO public.cast_crew VALUES (14, 6, 1);
INSERT INTO public.cast_crew VALUES (15, 6, 1);
INSERT INTO public.cast_crew VALUES (15, 92, 34);
INSERT INTO public.cast_crew VALUES (16, 7, 1);
INSERT INTO public.cast_crew VALUES (16, 70, 34);
INSERT INTO public.cast_crew VALUES (16, 94, 34);
INSERT INTO public.cast_crew VALUES (17, 7, 1);
INSERT INTO public.cast_crew VALUES (17, 70, 34);
INSERT INTO public.cast_crew VALUES (18, 7, 1);
INSERT INTO public.cast_crew VALUES (18, 67, 34);
INSERT INTO public.cast_crew VALUES (19, 7, 1);
INSERT INTO public.cast_crew VALUES (19, 67, 34);
INSERT INTO public.cast_crew VALUES (19, 2, 34);
INSERT INTO public.cast_crew VALUES (20, 8, 1);
INSERT INTO public.cast_crew VALUES (20, 96, 34);
INSERT INTO public.cast_crew VALUES (20, 97, 34);
INSERT INTO public.cast_crew VALUES (20, 98, 34);
INSERT INTO public.cast_crew VALUES (20, 8, 34);
INSERT INTO public.cast_crew VALUES (21, 8, 1);
INSERT INTO public.cast_crew VALUES (21, 96, 34);
INSERT INTO public.cast_crew VALUES (22, 8, 1);
INSERT INTO public.cast_crew VALUES (22, 75, 34);
INSERT INTO public.cast_crew VALUES (23, 8, 1);
INSERT INTO public.cast_crew VALUES (23, 67, 34);
INSERT INTO public.cast_crew VALUES (23, 97, 34);
INSERT INTO public.cast_crew VALUES (24, 9, 1);
INSERT INTO public.cast_crew VALUES (24, 71, 34);
INSERT INTO public.cast_crew VALUES (24, 72, 34);
INSERT INTO public.cast_crew VALUES (25, 9, 1);
INSERT INTO public.cast_crew VALUES (25, 70, 34);
INSERT INTO public.cast_crew VALUES (25, 71, 34);
INSERT INTO public.cast_crew VALUES (26, 9, 1);
INSERT INTO public.cast_crew VALUES (26, 72, 34);
INSERT INTO public.cast_crew VALUES (27, 10, 1);
INSERT INTO public.cast_crew VALUES (28, 10, 1);
INSERT INTO public.cast_crew VALUES (29, 11, 1);
INSERT INTO public.cast_crew VALUES (30, 11, 1);
INSERT INTO public.cast_crew VALUES (31, 11, 1);
INSERT INTO public.cast_crew VALUES (32, 12, 1);
INSERT INTO public.cast_crew VALUES (33, 12, 1);
INSERT INTO public.cast_crew VALUES (33, 93, 34);
INSERT INTO public.cast_crew VALUES (34, 12, 1);
INSERT INTO public.cast_crew VALUES (34, 91, 34);
INSERT INTO public.cast_crew VALUES (35, 13, 1);
INSERT INTO public.cast_crew VALUES (36, 13, 1);
INSERT INTO public.cast_crew VALUES (36, 67, 34);
INSERT INTO public.cast_crew VALUES (36, 86, 34);
INSERT INTO public.cast_crew VALUES (37, 13, 1);
INSERT INTO public.cast_crew VALUES (38, 14, 1);
INSERT INTO public.cast_crew VALUES (38, 73, 34);
INSERT INTO public.cast_crew VALUES (38, 75, 34);
INSERT INTO public.cast_crew VALUES (39, 14, 1);
INSERT INTO public.cast_crew VALUES (39, 75, 34);
INSERT INTO public.cast_crew VALUES (39, 76, 34);
INSERT INTO public.cast_crew VALUES (40, 14, 1);
INSERT INTO public.cast_crew VALUES (41, 15, 1);
INSERT INTO public.cast_crew VALUES (42, 15, 1);
INSERT INTO public.cast_crew VALUES (43, 16, 1);
INSERT INTO public.cast_crew VALUES (44, 17, 1);
INSERT INTO public.cast_crew VALUES (44, 3, 34);
INSERT INTO public.cast_crew VALUES (45, 17, 1);
INSERT INTO public.cast_crew VALUES (45, 87, 34);
INSERT INTO public.cast_crew VALUES (46, 18, 1);
INSERT INTO public.cast_crew VALUES (46, 84, 34);
INSERT INTO public.cast_crew VALUES (47, 18, 1);
INSERT INTO public.cast_crew VALUES (47, 84, 34);
INSERT INTO public.cast_crew VALUES (48, 19, 1);
INSERT INTO public.cast_crew VALUES (48, 76, 34);
INSERT INTO public.cast_crew VALUES (48, 99, 34);
INSERT INTO public.cast_crew VALUES (49, 19, 1);
INSERT INTO public.cast_crew VALUES (49, 76, 34);
INSERT INTO public.cast_crew VALUES (49, 99, 34);
INSERT INTO public.cast_crew VALUES (50, 20, 1);
INSERT INTO public.cast_crew VALUES (51, 20, 1);
INSERT INTO public.cast_crew VALUES (52, 21, 1);
INSERT INTO public.cast_crew VALUES (53, 21, 1);
INSERT INTO public.cast_crew VALUES (54, 22, 1);
INSERT INTO public.cast_crew VALUES (55, 22, 1);
INSERT INTO public.cast_crew VALUES (55, 68, 34);
INSERT INTO public.cast_crew VALUES (56, 23, 1);
INSERT INTO public.cast_crew VALUES (56, 94, 34);
INSERT INTO public.cast_crew VALUES (56, 95, 34);
INSERT INTO public.cast_crew VALUES (57, 24, 1);
INSERT INTO public.cast_crew VALUES (57, 73, 34);
INSERT INTO public.cast_crew VALUES (57, 74, 34);
INSERT INTO public.cast_crew VALUES (58, 24, 1);
INSERT INTO public.cast_crew VALUES (58, 68, 34);
INSERT INTO public.cast_crew VALUES (59, 25, 1);
INSERT INTO public.cast_crew VALUES (60, 26, 1);
INSERT INTO public.cast_crew VALUES (61, 27, 1);
INSERT INTO public.cast_crew VALUES (61, 83, 34);
INSERT INTO public.cast_crew VALUES (62, 28, 1);
INSERT INTO public.cast_crew VALUES (63, 29, 1);
INSERT INTO public.cast_crew VALUES (64, 30, 1);
INSERT INTO public.cast_crew VALUES (65, 30, 1);
INSERT INTO public.cast_crew VALUES (66, 31, 1);
INSERT INTO public.cast_crew VALUES (67, 31, 1);
INSERT INTO public.cast_crew VALUES (68, 31, 1);
INSERT INTO public.cast_crew VALUES (68, 85, 34);
INSERT INTO public.cast_crew VALUES (69, 32, 1);
INSERT INTO public.cast_crew VALUES (69, 80, 34);
INSERT INTO public.cast_crew VALUES (69, 99, 34);
INSERT INTO public.cast_crew VALUES (70, 33, 1);
INSERT INTO public.cast_crew VALUES (71, 33, 1);
INSERT INTO public.cast_crew VALUES (71, 87, 34);
INSERT INTO public.cast_crew VALUES (71, 88, 34);
INSERT INTO public.cast_crew VALUES (72, 34, 1);
INSERT INTO public.cast_crew VALUES (73, 35, 1);
INSERT INTO public.cast_crew VALUES (73, 78, 34);
INSERT INTO public.cast_crew VALUES (73, 79, 34);
INSERT INTO public.cast_crew VALUES (74, 36, 1);
INSERT INTO public.cast_crew VALUES (74, 93, 34);
INSERT INTO public.cast_crew VALUES (75, 37, 1);
INSERT INTO public.cast_crew VALUES (76, 38, 1);
INSERT INTO public.cast_crew VALUES (76, 38, 34);
INSERT INTO public.cast_crew VALUES (77, 39, 1);
INSERT INTO public.cast_crew VALUES (78, 40, 1);
INSERT INTO public.cast_crew VALUES (79, 41, 1);
INSERT INTO public.cast_crew VALUES (80, 42, 1);
INSERT INTO public.cast_crew VALUES (81, 43, 1);
INSERT INTO public.cast_crew VALUES (82, 44, 1);
INSERT INTO public.cast_crew VALUES (83, 45, 1);
INSERT INTO public.cast_crew VALUES (83, 3, 34);
INSERT INTO public.cast_crew VALUES (83, 100, 34);
INSERT INTO public.cast_crew VALUES (84, 45, 1);
INSERT INTO public.cast_crew VALUES (84, 3, 34);
INSERT INTO public.cast_crew VALUES (84, 100, 34);
INSERT INTO public.cast_crew VALUES (85, 46, 1);
INSERT INTO public.cast_crew VALUES (86, 47, 1);
INSERT INTO public.cast_crew VALUES (87, 48, 1);
INSERT INTO public.cast_crew VALUES (87, 68, 34);
INSERT INTO public.cast_crew VALUES (88, 49, 1);
INSERT INTO public.cast_crew VALUES (89, 49, 1);
INSERT INTO public.cast_crew VALUES (90, 50, 1);
INSERT INTO public.cast_crew VALUES (91, 50, 1);
INSERT INTO public.cast_crew VALUES (92, 51, 1);
INSERT INTO public.cast_crew VALUES (92, 99, 34);
INSERT INTO public.cast_crew VALUES (92, 52, 34);
INSERT INTO public.cast_crew VALUES (93, 52, 1);
INSERT INTO public.cast_crew VALUES (93, 99, 34);
INSERT INTO public.cast_crew VALUES (94, 53, 1);
INSERT INTO public.cast_crew VALUES (94, 77, 34);
INSERT INTO public.cast_crew VALUES (95, 54, 1);
INSERT INTO public.cast_crew VALUES (95, 78, 34);
INSERT INTO public.cast_crew VALUES (96, 55, 1);
INSERT INTO public.cast_crew VALUES (96, 68, 34);
INSERT INTO public.cast_crew VALUES (97, 56, 1);
INSERT INTO public.cast_crew VALUES (98, 57, 1);
INSERT INTO public.cast_crew VALUES (99, 58, 1);
INSERT INTO public.cast_crew VALUES (100, 59, 1);
INSERT INTO public.cast_crew VALUES (101, 59, 1);
INSERT INTO public.cast_crew VALUES (102, 60, 1);
INSERT INTO public.cast_crew VALUES (103, 61, 1);
INSERT INTO public.cast_crew VALUES (104, 62, 1);
INSERT INTO public.cast_crew VALUES (105, 63, 1);
INSERT INTO public.cast_crew VALUES (105, 81, 34);
INSERT INTO public.cast_crew VALUES (105, 82, 34);
INSERT INTO public.cast_crew VALUES (106, 64, 1);
INSERT INTO public.cast_crew VALUES (107, 65, 1);
INSERT INTO public.cast_crew VALUES (108, 65, 1);
INSERT INTO public.cast_crew VALUES (108, 91, 34);
INSERT INTO public.cast_crew VALUES (109, 66, 1);
INSERT INTO public.cast_crew VALUES (110, 66, 1);
INSERT INTO public.cast_crew VALUES (2, 113, 34);
INSERT INTO public.cast_crew VALUES (1, 104, 34);
INSERT INTO public.cast_crew VALUES (2, 105, 34);
INSERT INTO public.cast_crew VALUES (1, 105, 34);
INSERT INTO public.cast_crew VALUES (2, 114, 34);
INSERT INTO public.cast_crew VALUES (1, 106, 34);
INSERT INTO public.cast_crew VALUES (2, 107, 34);
INSERT INTO public.cast_crew VALUES (1, 107, 34);
INSERT INTO public.cast_crew VALUES (1, 108, 34);
INSERT INTO public.cast_crew VALUES (1, 109, 34);
INSERT INTO public.cast_crew VALUES (2, 115, 34);
INSERT INTO public.cast_crew VALUES (1, 110, 34);
INSERT INTO public.cast_crew VALUES (1, 111, 34);
INSERT INTO public.cast_crew VALUES (2, 103, 34);
INSERT INTO public.cast_crew VALUES (1, 103, 34);
INSERT INTO public.cast_crew VALUES (1, 112, 34);
INSERT INTO public.cast_crew VALUES (2, 116, 34);
INSERT INTO public.cast_crew VALUES (2, 117, 34);
INSERT INTO public.cast_crew VALUES (2, 118, 34);
INSERT INTO public.cast_crew VALUES (2, 119, 34);
INSERT INTO public.cast_crew VALUES (2, 120, 34);
INSERT INTO public.cast_crew VALUES (1, 121, 2);
INSERT INTO public.cast_crew VALUES (1, 122, 2);
INSERT INTO public.cast_crew VALUES (1, 123, 2);
INSERT INTO public.cast_crew VALUES (1, 124, 7);
INSERT INTO public.cast_crew VALUES (2, 125, 30);
INSERT INTO public.cast_crew VALUES (1, 125, 30);
INSERT INTO public.cast_crew VALUES (1, 126, 19);
INSERT INTO public.cast_crew VALUES (1, 127, 23);
INSERT INTO public.cast_crew VALUES (1, 128, 27);
INSERT INTO public.cast_crew VALUES (2, 129, 2);
INSERT INTO public.cast_crew VALUES (2, 130, 2);
INSERT INTO public.cast_crew VALUES (2, 131, 2);
INSERT INTO public.cast_crew VALUES (2, 132, 7);
INSERT INTO public.cast_crew VALUES (2, 133, 19);
INSERT INTO public.cast_crew VALUES (2, 134, 22);
INSERT INTO public.cast_crew VALUES (2, 135, 23);
INSERT INTO public.cast_crew VALUES (2, 136, 27);
INSERT INTO public.cast_crew VALUES (1, 154, 22);
INSERT INTO public.cast_crew VALUES (1, 137, 3);
INSERT INTO public.cast_crew VALUES (2, 137, 3);
INSERT INTO public.cast_crew VALUES (1, 138, 4);
INSERT INTO public.cast_crew VALUES (2, 138, 4);
INSERT INTO public.cast_crew VALUES (1, 139, 5);
INSERT INTO public.cast_crew VALUES (2, 139, 5);
INSERT INTO public.cast_crew VALUES (1, 140, 6);
INSERT INTO public.cast_crew VALUES (2, 140, 6);
INSERT INTO public.cast_crew VALUES (1, 141, 8);
INSERT INTO public.cast_crew VALUES (2, 141, 8);
INSERT INTO public.cast_crew VALUES (1, 142, 9);
INSERT INTO public.cast_crew VALUES (2, 142, 9);
INSERT INTO public.cast_crew VALUES (1, 143, 10);
INSERT INTO public.cast_crew VALUES (2, 143, 10);
INSERT INTO public.cast_crew VALUES (1, 144, 11);
INSERT INTO public.cast_crew VALUES (2, 144, 11);
INSERT INTO public.cast_crew VALUES (1, 145, 12);
INSERT INTO public.cast_crew VALUES (2, 145, 12);
INSERT INTO public.cast_crew VALUES (1, 146, 13);
INSERT INTO public.cast_crew VALUES (2, 146, 13);
INSERT INTO public.cast_crew VALUES (1, 147, 14);
INSERT INTO public.cast_crew VALUES (2, 147, 14);
INSERT INTO public.cast_crew VALUES (1, 148, 15);
INSERT INTO public.cast_crew VALUES (2, 148, 15);
INSERT INTO public.cast_crew VALUES (1, 149, 16);
INSERT INTO public.cast_crew VALUES (2, 149, 16);
INSERT INTO public.cast_crew VALUES (1, 150, 17);
INSERT INTO public.cast_crew VALUES (2, 150, 17);
INSERT INTO public.cast_crew VALUES (1, 151, 18);
INSERT INTO public.cast_crew VALUES (2, 151, 18);
INSERT INTO public.cast_crew VALUES (1, 152, 20);
INSERT INTO public.cast_crew VALUES (2, 152, 20);
INSERT INTO public.cast_crew VALUES (1, 153, 21);
INSERT INTO public.cast_crew VALUES (2, 153, 21);
INSERT INTO public.cast_crew VALUES (1, 155, 24);
INSERT INTO public.cast_crew VALUES (2, 155, 24);
INSERT INTO public.cast_crew VALUES (1, 156, 25);
INSERT INTO public.cast_crew VALUES (2, 156, 25);
INSERT INTO public.cast_crew VALUES (1, 157, 26);
INSERT INTO public.cast_crew VALUES (2, 157, 26);
INSERT INTO public.cast_crew VALUES (1, 158, 28);
INSERT INTO public.cast_crew VALUES (2, 158, 28);
INSERT INTO public.cast_crew VALUES (1, 159, 29);
INSERT INTO public.cast_crew VALUES (2, 159, 29);
INSERT INTO public.cast_crew VALUES (1, 160, 31);
INSERT INTO public.cast_crew VALUES (2, 160, 31);
INSERT INTO public.cast_crew VALUES (1, 161, 32);
INSERT INTO public.cast_crew VALUES (2, 161, 32);
INSERT INTO public.cast_crew VALUES (1, 162, 33);
INSERT INTO public.cast_crew VALUES (2, 162, 33);
INSERT INTO public.cast_crew VALUES (1, 163, 35);
INSERT INTO public.cast_crew VALUES (2, 163, 35);
INSERT INTO public.cast_crew VALUES (3, 2, 2);
INSERT INTO public.cast_crew VALUES (6, 102, 34);
INSERT INTO public.cast_crew VALUES (5, 102, 34);
INSERT INTO public.cast_crew VALUES (4, 102, 34);
INSERT INTO public.cast_crew VALUES (6, 172, 34);
INSERT INTO public.cast_crew VALUES (4, 164, 7);
INSERT INTO public.cast_crew VALUES (4, 165, 30);
INSERT INTO public.cast_crew VALUES (5, 166, 7);
INSERT INTO public.cast_crew VALUES (5, 167, 34);
INSERT INTO public.cast_crew VALUES (3, 168, 2);
INSERT INTO public.cast_crew VALUES (3, 169, 34);
INSERT INTO public.cast_crew VALUES (6, 170, 34);
INSERT INTO public.cast_crew VALUES (3, 171, 34);
INSERT INTO public.cast_crew VALUES (5, 173, 34);
INSERT INTO public.cast_crew VALUES (3, 174, 7);
INSERT INTO public.cast_crew VALUES (3, 175, 34);
INSERT INTO public.cast_crew VALUES (3, 176, 34);
INSERT INTO public.cast_crew VALUES (4, 177, 34);
INSERT INTO public.cast_crew VALUES (3, 178, 34);
INSERT INTO public.cast_crew VALUES (3, 179, 22);
INSERT INTO public.cast_crew VALUES (4, 180, 34);
INSERT INTO public.cast_crew VALUES (6, 181, 2);
INSERT INTO public.cast_crew VALUES (3, 125, 30);
INSERT INTO public.cast_crew VALUES (3, 128, 27);
INSERT INTO public.cast_crew VALUES (3, 135, 23);
INSERT INTO public.cast_crew VALUES (3, 182, 34);
INSERT INTO public.cast_crew VALUES (5, 183, 34);
INSERT INTO public.cast_crew VALUES (6, 184, 30);
INSERT INTO public.cast_crew VALUES (5, 184, 30);
INSERT INTO public.cast_crew VALUES (6, 185, 34);
INSERT INTO public.cast_crew VALUES (5, 185, 34);
INSERT INTO public.cast_crew VALUES (3, 186, 34);
INSERT INTO public.cast_crew VALUES (4, 187, 34);
INSERT INTO public.cast_crew VALUES (3, 188, 2);
INSERT INTO public.cast_crew VALUES (3, 189, 24);
INSERT INTO public.cast_crew VALUES (6, 190, 34);
INSERT INTO public.cast_crew VALUES (5, 190, 34);
INSERT INTO public.cast_crew VALUES (4, 191, 34);
INSERT INTO public.cast_crew VALUES (5, 192, 2);
INSERT INTO public.cast_crew VALUES (3, 193, 34);
INSERT INTO public.cast_crew VALUES (3, 194, 34);
INSERT INTO public.cast_crew VALUES (6, 195, 34);
INSERT INTO public.cast_crew VALUES (3, 196, 2);
INSERT INTO public.cast_crew VALUES (6, 197, 2);
INSERT INTO public.cast_crew VALUES (5, 197, 2);
INSERT INTO public.cast_crew VALUES (5, 198, 34);
INSERT INTO public.cast_crew VALUES (4, 199, 34);
INSERT INTO public.cast_crew VALUES (6, 200, 7);
INSERT INTO public.cast_crew VALUES (3, 201, 19);
INSERT INTO public.cast_crew VALUES (4, 202, 34);
INSERT INTO public.cast_crew VALUES (3, 203, 34);
INSERT INTO public.cast_crew VALUES (3, 204, 34);
INSERT INTO public.cast_crew VALUES (4, 205, 34);
INSERT INTO public.cast_crew VALUES (5, 206, 30);
INSERT INTO public.cast_crew VALUES (4, 207, 2);
INSERT INTO public.cast_crew VALUES (3, 208, 34);
INSERT INTO public.cast_crew VALUES (4, 209, 34);
INSERT INTO public.cast_crew VALUES (6, 210, 19);
INSERT INTO public.cast_crew VALUES (5, 210, 19);
INSERT INTO public.cast_crew VALUES (4, 210, 19);
INSERT INTO public.cast_crew VALUES (6, 211, 22);
INSERT INTO public.cast_crew VALUES (5, 211, 22);
INSERT INTO public.cast_crew VALUES (4, 211, 22);
INSERT INTO public.cast_crew VALUES (6, 212, 27);
INSERT INTO public.cast_crew VALUES (5, 212, 27);
INSERT INTO public.cast_crew VALUES (4, 212, 27);
INSERT INTO public.cast_crew VALUES (6, 213, 23);
INSERT INTO public.cast_crew VALUES (5, 213, 23);
INSERT INTO public.cast_crew VALUES (4, 213, 23);
INSERT INTO public.cast_crew VALUES (6, 159, 29);
INSERT INTO public.cast_crew VALUES (3, 159, 29);
INSERT INTO public.cast_crew VALUES (4, 159, 29);
INSERT INTO public.cast_crew VALUES (5, 159, 29);
INSERT INTO public.cast_crew VALUES (3, 160, 31);
INSERT INTO public.cast_crew VALUES (4, 160, 31);
INSERT INTO public.cast_crew VALUES (5, 160, 31);
INSERT INTO public.cast_crew VALUES (6, 160, 31);
INSERT INTO public.cast_crew VALUES (4, 161, 32);
INSERT INTO public.cast_crew VALUES (5, 161, 32);
INSERT INTO public.cast_crew VALUES (3, 161, 32);
INSERT INTO public.cast_crew VALUES (6, 161, 32);
INSERT INTO public.cast_crew VALUES (3, 162, 33);
INSERT INTO public.cast_crew VALUES (4, 162, 33);
INSERT INTO public.cast_crew VALUES (5, 162, 33);
INSERT INTO public.cast_crew VALUES (6, 162, 33);
INSERT INTO public.cast_crew VALUES (6, 163, 35);
INSERT INTO public.cast_crew VALUES (4, 163, 35);
INSERT INTO public.cast_crew VALUES (5, 163, 35);
INSERT INTO public.cast_crew VALUES (3, 163, 35);
INSERT INTO public.cast_crew VALUES (6, 137, 3);
INSERT INTO public.cast_crew VALUES (4, 137, 3);
INSERT INTO public.cast_crew VALUES (5, 137, 3);
INSERT INTO public.cast_crew VALUES (3, 137, 3);
INSERT INTO public.cast_crew VALUES (6, 138, 4);
INSERT INTO public.cast_crew VALUES (5, 138, 4);
INSERT INTO public.cast_crew VALUES (4, 138, 4);
INSERT INTO public.cast_crew VALUES (3, 138, 4);
INSERT INTO public.cast_crew VALUES (5, 139, 5);
INSERT INTO public.cast_crew VALUES (4, 139, 5);
INSERT INTO public.cast_crew VALUES (3, 139, 5);
INSERT INTO public.cast_crew VALUES (6, 139, 5);
INSERT INTO public.cast_crew VALUES (6, 140, 6);
INSERT INTO public.cast_crew VALUES (3, 140, 6);
INSERT INTO public.cast_crew VALUES (4, 140, 6);
INSERT INTO public.cast_crew VALUES (5, 140, 6);
INSERT INTO public.cast_crew VALUES (6, 141, 8);
INSERT INTO public.cast_crew VALUES (3, 141, 8);
INSERT INTO public.cast_crew VALUES (5, 141, 8);
INSERT INTO public.cast_crew VALUES (4, 141, 8);
INSERT INTO public.cast_crew VALUES (6, 142, 9);
INSERT INTO public.cast_crew VALUES (4, 142, 9);
INSERT INTO public.cast_crew VALUES (5, 142, 9);
INSERT INTO public.cast_crew VALUES (3, 142, 9);
INSERT INTO public.cast_crew VALUES (3, 143, 10);
INSERT INTO public.cast_crew VALUES (4, 143, 10);
INSERT INTO public.cast_crew VALUES (5, 143, 10);
INSERT INTO public.cast_crew VALUES (6, 143, 10);
INSERT INTO public.cast_crew VALUES (3, 144, 11);
INSERT INTO public.cast_crew VALUES (4, 144, 11);
INSERT INTO public.cast_crew VALUES (5, 144, 11);
INSERT INTO public.cast_crew VALUES (6, 144, 11);
INSERT INTO public.cast_crew VALUES (3, 145, 12);
INSERT INTO public.cast_crew VALUES (4, 145, 12);
INSERT INTO public.cast_crew VALUES (5, 145, 12);
INSERT INTO public.cast_crew VALUES (6, 145, 12);
INSERT INTO public.cast_crew VALUES (5, 146, 13);
INSERT INTO public.cast_crew VALUES (4, 146, 13);
INSERT INTO public.cast_crew VALUES (3, 146, 13);
INSERT INTO public.cast_crew VALUES (6, 146, 13);
INSERT INTO public.cast_crew VALUES (6, 147, 14);
INSERT INTO public.cast_crew VALUES (4, 147, 14);
INSERT INTO public.cast_crew VALUES (5, 147, 14);
INSERT INTO public.cast_crew VALUES (3, 147, 14);
INSERT INTO public.cast_crew VALUES (5, 148, 15);
INSERT INTO public.cast_crew VALUES (4, 148, 15);
INSERT INTO public.cast_crew VALUES (3, 148, 15);
INSERT INTO public.cast_crew VALUES (6, 148, 15);
INSERT INTO public.cast_crew VALUES (6, 149, 16);
INSERT INTO public.cast_crew VALUES (5, 149, 16);
INSERT INTO public.cast_crew VALUES (4, 149, 16);
INSERT INTO public.cast_crew VALUES (3, 149, 16);
INSERT INTO public.cast_crew VALUES (3, 150, 17);
INSERT INTO public.cast_crew VALUES (4, 150, 17);
INSERT INTO public.cast_crew VALUES (5, 150, 17);
INSERT INTO public.cast_crew VALUES (6, 150, 17);
INSERT INTO public.cast_crew VALUES (3, 151, 18);
INSERT INTO public.cast_crew VALUES (4, 151, 18);
INSERT INTO public.cast_crew VALUES (5, 151, 18);
INSERT INTO public.cast_crew VALUES (6, 151, 18);
INSERT INTO public.cast_crew VALUES (3, 152, 20);
INSERT INTO public.cast_crew VALUES (5, 152, 20);
INSERT INTO public.cast_crew VALUES (4, 152, 20);
INSERT INTO public.cast_crew VALUES (6, 152, 20);
INSERT INTO public.cast_crew VALUES (5, 153, 21);
INSERT INTO public.cast_crew VALUES (4, 153, 21);
INSERT INTO public.cast_crew VALUES (3, 153, 21);
INSERT INTO public.cast_crew VALUES (6, 153, 21);
INSERT INTO public.cast_crew VALUES (4, 155, 24);
INSERT INTO public.cast_crew VALUES (5, 155, 24);
INSERT INTO public.cast_crew VALUES (6, 155, 24);
INSERT INTO public.cast_crew VALUES (3, 156, 25);
INSERT INTO public.cast_crew VALUES (5, 156, 25);
INSERT INTO public.cast_crew VALUES (4, 156, 25);
INSERT INTO public.cast_crew VALUES (6, 156, 25);
INSERT INTO public.cast_crew VALUES (3, 157, 26);
INSERT INTO public.cast_crew VALUES (5, 157, 26);
INSERT INTO public.cast_crew VALUES (4, 157, 26);
INSERT INTO public.cast_crew VALUES (6, 157, 26);
INSERT INTO public.cast_crew VALUES (6, 158, 28);
INSERT INTO public.cast_crew VALUES (3, 158, 28);
INSERT INTO public.cast_crew VALUES (5, 158, 28);
INSERT INTO public.cast_crew VALUES (4, 158, 28);
INSERT INTO public.cast_crew VALUES (5, 216, 34);
INSERT INTO public.cast_crew VALUES (6, 216, 1);
INSERT INTO public.cast_crew VALUES (4, 216, 2);


--
-- TOC entry 3854 (class 0 OID 17077)
-- Dependencies: 219
-- Data for Name: genres; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (1, 'Drama');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (2, 'Comedy');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (3, 'Action');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (4, 'Thriller');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (5, 'Crime');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (6, 'Science Fiction');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (7, 'Fantasy');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (8, 'Horror');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (9, 'Romance');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (10, 'Animation');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (11, 'Adventure');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (12, 'War');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (13, 'Musical');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (14, 'Documentary');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (15, 'Romantic Comedy');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (16, 'Romantic Drama');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (17, 'Comedy Drama');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (18, 'Action Comedy');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (19, 'Crime Drama');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (20, 'Crime Thriller');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (21, 'Psychological Thriller');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (22, 'Action Thriller');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (23, 'Sci-Fi Thriller');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (24, 'Sci-Fi Action');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (25, 'Fantasy Adventure');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (26, 'Action Adventure');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (27, 'Horror Comedy');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (28, 'War Drama');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (29, 'Historical Drama');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (30, 'Musical Drama');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (32, 'Western');


--
-- TOC entry 3856 (class 0 OID 17083)
-- Dependencies: 221
-- Data for Name: movies; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (1, 'Lady Bird', 1, 95, '2017-11-03', 'https://picsum.photos/seed/movie-1/400/600', NULL);
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (2, 'Little Women', 1, 135, '2019-12-25', 'https://picsum.photos/seed/movie-2/400/600', 'The four March sisters grow up in Civil War era Massachusetts, each trying to find her own way in life, love and art.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (3, 'Barbie', 2, 114, '2023-07-21', 'https://picsum.photos/seed/movie-3/400/600', 'Barbie lives a perfect life in Barbieland until an existential crisis sends her and Ken into the real world, where nothing works the way she expected.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (4, 'The Celebration', 1, 105, '1998-06-19', 'https://picsum.photos/seed/movie-4/400/600', 'A wealthy family gathers at their hotel to celebrate the patriarch''s 60th birthday, but the eldest son''s speech exposes a dark family secret.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (5, 'The Hunt', 1, 115, '2012-05-20', 'https://picsum.photos/seed/movie-5/400/600', 'A kindergarten teacher in a small Danish town sees his life fall apart after a child falsely accuses him of abuse and the community turns against him.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (6, 'Another Round', 1, 117, '2020-09-24', 'https://picsum.photos/seed/movie-6/400/600', 'Four bored high school teachers test a theory that people perform better with a constant small amount of alcohol in their blood, with mixed results.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (7, 'Jaws', 4, 124, '1975-06-20', 'https://picsum.photos/seed/movie-7/400/600', 'A giant great white shark terrorizes a beach town, and the police chief teams up with a marine biologist and a grizzled fisherman to hunt it down.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (8, 'E.T. the Extra-Terrestrial', 6, 115, '1982-06-11', 'https://picsum.photos/seed/movie-8/400/600', 'A lonely boy befriends a gentle alien stranded on Earth and tries to help it get home before the government catches up with them.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (9, 'Jurassic Park', 11, 127, '1993-06-11', 'https://picsum.photos/seed/movie-9/400/600', 'A group of visitors tours an island theme park full of cloned dinosaurs, but when the security systems fail, the animals break loose.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (10, 'Schindler''s List', 1, 195, '1993-12-15', 'https://picsum.photos/seed/movie-10/400/600', 'German businessman Oskar Schindler saves more than a thousand Jewish refugees during the Holocaust by employing them in his factories.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (11, 'Saving Private Ryan', 12, 169, '1998-07-24', 'https://picsum.photos/seed/movie-11/400/600', 'After the D-Day landings, a squad of American soldiers goes behind enemy lines to find a paratrooper whose three brothers have been killed in action.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (12, 'The Dark Knight', 3, 152, '2008-07-18', 'https://picsum.photos/seed/movie-12/400/600', 'Batman faces his greatest test when the Joker spreads chaos across Gotham City and forces him to question how far he will go to stop it.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (13, 'Inception', 6, 148, '2010-07-16', 'https://picsum.photos/seed/movie-13/400/600', 'A thief who steals secrets from people''s dreams is given one last job: to plant an idea in a target''s mind instead of stealing one.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (14, 'Interstellar', 6, 169, '2014-11-07', 'https://picsum.photos/seed/movie-14/400/600', 'With Earth slowly dying, a former pilot leads a team of astronauts through a wormhole to search for a new home for humanity.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (15, 'Oppenheimer', 1, 180, '2023-07-21', 'https://picsum.photos/seed/movie-15/400/600', 'The story of physicist J. Robert Oppenheimer and his role in developing the atomic bomb during the Second World War.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (16, 'Taxi Driver', 5, 114, '1976-02-08', 'https://picsum.photos/seed/movie-16/400/600', 'A mentally unstable Vietnam veteran works as a night shift taxi driver in New York and slowly descends into violence.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (17, 'Goodfellas', 5, 146, '1990-09-19', 'https://picsum.photos/seed/movie-17/400/600', 'Henry Hill rises through the ranks of the New York mob over three decades, from errand boy to wiseguy to informant.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (96, 'Toy Story', 10, 81, '1995-11-22', 'https://picsum.photos/seed/movie-96/400/600', 'A cowboy doll feels threatened when a flashy new space ranger toy becomes his owner''s favorite.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (18, 'The Departed', 5, 151, '2006-10-06', 'https://picsum.photos/seed/movie-18/400/600', 'An undercover cop inside the Boston mob and a mole inside the police department race to uncover each other''s identity.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (19, 'The Wolf of Wall Street', 2, 180, '2013-12-25', 'https://picsum.photos/seed/movie-19/400/600', 'Stockbroker Jordan Belfort builds a fortune through fraud and excess on Wall Street until the FBI starts closing in.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (20, 'Pulp Fiction', 5, 154, '1994-10-14', 'https://picsum.photos/seed/movie-20/400/600', 'The lives of two hitmen, a boxer, a gangster''s wife and a pair of diner robbers intertwine in a series of violent Los Angeles stories.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (21, 'Kill Bill: Vol. 1', 3, 111, '2003-10-10', 'https://picsum.photos/seed/movie-21/400/600', 'A former assassin wakes up from a four-year coma and sets out for revenge on the team that tried to kill her on her wedding day.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (22, 'Inglourious Basterds', 12, 153, '2009-08-21', 'https://picsum.photos/seed/movie-22/400/600', 'In Nazi-occupied France, a group of Jewish-American soldiers and a young cinema owner separately plot to kill the Nazi leadership.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (23, 'Django Unchained', 32, 165, '2012-12-25', 'https://picsum.photos/seed/movie-23/400/600', 'A freed slave teams up with a German bounty hunter to rescue his wife from a brutal Mississippi plantation owner.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (24, 'The Godfather', 5, 175, '1972-03-24', 'https://picsum.photos/seed/movie-24/400/600', 'The aging head of a powerful Mafia family hands control of his empire to his reluctant youngest son, Michael.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (25, 'The Godfather Part II', 5, 202, '1974-12-20', 'https://picsum.photos/seed/movie-25/400/600', 'Michael Corleone tightens his grip on the family business, while flashbacks show his father''s rise in early 1900s New York.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (26, 'Apocalypse Now', 12, 147, '1979-08-15', 'https://picsum.photos/seed/movie-26/400/600', 'During the Vietnam War, an army captain is sent up a river into Cambodia to find and kill a renegade colonel.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (27, '2001: A Space Odyssey', 6, 149, '1968-04-03', 'https://picsum.photos/seed/movie-27/400/600', 'After a mysterious black monolith is found on the Moon, a crew travels toward Jupiter with an onboard computer that has its own plans.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (28, 'The Shining', 8, 144, '1980-05-23', 'https://picsum.photos/seed/movie-28/400/600', 'A writer takes a winter caretaker job at an isolated mountain hotel with his family, and the place slowly drives him mad.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (29, 'Psycho', 8, 109, '1960-06-16', 'https://picsum.photos/seed/movie-29/400/600', 'A secretary on the run with stolen money checks into a remote motel run by a quiet young man and his domineering mother.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (30, 'Vertigo', 4, 128, '1958-05-09', 'https://picsum.photos/seed/movie-30/400/600', 'A retired San Francisco detective with a fear of heights becomes obsessed with a woman he has been hired to follow.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (31, 'Rear Window', 4, 112, '1954-08-04', 'https://picsum.photos/seed/movie-31/400/600', 'A photographer stuck in his apartment with a broken leg spies on his neighbors and becomes convinced one of them has committed murder.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (32, 'Alien', 8, 117, '1979-05-25', 'https://picsum.photos/seed/movie-32/400/600', 'The crew of a commercial spaceship answers a distress signal and brings a deadly alien creature on board.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (33, 'Blade Runner', 6, 117, '1982-06-25', 'https://picsum.photos/seed/movie-33/400/600', 'In a rain-soaked future Los Angeles, a burned-out cop is ordered to hunt down a group of escaped artificial humans.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (34, 'Gladiator', 3, 155, '2000-05-05', 'https://picsum.photos/seed/movie-34/400/600', 'A Roman general is betrayed and sold into slavery, then fights his way through the arena to take revenge on the emperor.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (35, 'Terminator 2: Judgment Day', 3, 137, '1991-07-03', 'https://picsum.photos/seed/movie-35/400/600', 'A reprogrammed Terminator is sent back in time to protect young John Connor from a far more advanced killing machine.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (36, 'Titanic', 9, 194, '1997-12-19', 'https://picsum.photos/seed/movie-36/400/600', 'A young aristocrat and a poor artist fall in love aboard the Titanic during its doomed maiden voyage.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (37, 'Avatar', 6, 162, '2009-12-18', 'https://picsum.photos/seed/movie-37/400/600', 'A paralyzed marine is sent to the moon Pandora, where he joins the native Na''vi and must choose between his orders and his new people.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (38, 'Se7en', 4, 127, '1995-09-22', 'https://picsum.photos/seed/movie-38/400/600', 'Two detectives, one about to retire and one newly arrived, hunt a serial killer who uses the seven deadly sins as his motives.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (39, 'Fight Club', 1, 139, '1999-10-15', 'https://picsum.photos/seed/movie-39/400/600', 'An insomniac office worker and a reckless soap salesman start an underground fight club that grows into something much bigger.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (40, 'The Social Network', 1, 120, '2010-10-01', 'https://picsum.photos/seed/movie-40/400/600', 'Harvard student Mark Zuckerberg creates Facebook and ends up in lawsuits with his best friend and the twins who claim it was their idea.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (41, 'Breaking the Waves', 1, 159, '1996-05-18', 'https://picsum.photos/seed/movie-41/400/600', 'In a strict religious community in Scotland, a devout young woman makes extreme sacrifices for her husband after he is paralyzed.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (42, 'Dancer in the Dark', 13, 140, '2000-05-17', 'https://picsum.photos/seed/movie-42/400/600', 'A Czech immigrant factory worker who is losing her sight escapes into musical daydreams while saving money for her son''s operation.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (43, 'In a Better World', 1, 119, '2010-08-26', 'https://picsum.photos/seed/movie-43/400/600', 'A Danish doctor working in a refugee camp in Africa and his son at home both face questions of revenge and forgiveness.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (44, 'Pusher', 5, 105, '1996-08-30', 'https://picsum.photos/seed/movie-44/400/600', 'A small-time drug dealer in Copenhagen has one week to pay back a dangerous debt after a deal goes wrong.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (45, 'Drive', 5, 100, '2011-09-16', 'https://picsum.photos/seed/movie-45/400/600', 'A quiet Hollywood stunt driver who moonlights as a getaway driver gets pulled into a violent heist to protect his neighbor.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (46, 'All About My Mother', 1, 101, '1999-04-16', 'https://picsum.photos/seed/movie-46/400/600', 'After her teenage son dies, a nurse in Madrid travels to Barcelona to find his father and reconnects with old friends.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (47, 'Volver', 1, 121, '2006-03-17', 'https://picsum.photos/seed/movie-47/400/600', 'A woman in Madrid tries to keep her family together after a sudden death, while her mother seems to have returned from the dead.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (48, 'Moonrise Kingdom', 2, 94, '2012-05-25', 'https://picsum.photos/seed/movie-48/400/600', 'Two twelve-year-olds fall in love and run away together on a small New England island, and the whole town goes looking for them.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (49, 'The Grand Budapest Hotel', 2, 99, '2014-03-07', 'https://picsum.photos/seed/movie-49/400/600', 'A famous hotel concierge and his loyal lobby boy are caught up in the theft of a priceless painting and a family fortune.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (50, 'Arrival', 6, 116, '2016-11-11', 'https://picsum.photos/seed/movie-50/400/600', 'When mysterious spacecraft land around the world, a linguist is recruited to find a way to communicate with the aliens.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (51, 'Dune', 6, 155, '2021-10-22', 'https://picsum.photos/seed/movie-51/400/600', 'Young Paul Atreides moves with his noble family to the desert planet Arrakis, the only source of the universe''s most valuable substance.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (52, 'The Lord of the Rings: The Fellowship of the Ring', 7, 178, '2001-12-19', 'https://picsum.photos/seed/movie-52/400/600', 'A young hobbit and a fellowship of companions set out to destroy a powerful ring before the dark lord Sauron can reclaim it.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (53, 'The Lord of the Rings: The Return of the King', 7, 201, '2003-12-17', 'https://picsum.photos/seed/movie-53/400/600', 'Frodo and Sam near Mount Doom while Aragorn leads the free peoples of Middle-earth in a final battle against Sauron.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (54, 'Back to the Future', 6, 116, '1985-07-03', 'https://picsum.photos/seed/movie-54/400/600', 'Teenager Marty McFly is accidentally sent back to 1955 in a time machine and must make sure his parents fall in love.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (55, 'Forrest Gump', 1, 142, '1994-07-06', 'https://picsum.photos/seed/movie-55/400/600', 'A kind man with a simple outlook on life ends up present at many of the key moments in American history.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (56, 'The Silence of the Lambs', 4, 118, '1991-02-14', 'https://picsum.photos/seed/movie-56/400/600', 'An FBI trainee seeks help from imprisoned cannibal Hannibal Lecter to catch another serial killer.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (57, 'The Shawshank Redemption', 1, 142, '1994-09-23', 'https://picsum.photos/seed/movie-57/400/600', 'A banker sentenced to life in prison for a murder he did not commit forms a lasting friendship with a fellow inmate.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (58, 'The Green Mile', 1, 189, '1999-12-10', 'https://picsum.photos/seed/movie-58/400/600', 'A death row guard in the 1930s discovers that one of his prisoners, a gentle giant, has a miraculous gift.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (59, 'The Seventh Seal', 1, 96, '1957-02-16', 'https://picsum.photos/seed/movie-59/400/600', 'A knight returning from the Crusades to a plague-ridden Sweden challenges Death to a game of chess.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (60, 'La Dolce Vita', 1, 174, '1960-02-05', 'https://picsum.photos/seed/movie-60/400/600', 'A gossip journalist drifts through a week of parties and nightlife in Rome while searching for love and meaning.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (61, 'Amélie', 9, 122, '2001-04-25', 'https://picsum.photos/seed/movie-61/400/600', 'A shy waitress in Paris decides to secretly improve the lives of the people around her while dealing with her own loneliness.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (62, 'Amour', 1, 127, '2012-05-20', 'https://picsum.photos/seed/movie-62/400/600', 'A retired couple of music teachers in Paris are tested when the wife suffers a stroke and her health steadily declines.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (63, 'Snatch', 5, 104, '2000-09-01', 'https://picsum.photos/seed/movie-63/400/600', 'Unlicensed boxing promoters, a Russian gangster and a crew of thieves chase a stolen diamond through London''s underworld.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (64, 'Trainspotting', 1, 94, '1996-02-23', 'https://picsum.photos/seed/movie-64/400/600', 'A heroin addict in Edinburgh tries to get clean and escape his self-destructive group of friends.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (65, 'Slumdog Millionaire', 1, 120, '2008-11-12', 'https://picsum.photos/seed/movie-65/400/600', 'A teenager from the Mumbai slums is one question away from winning a TV game show, and his life explains how he knows the answers.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (66, 'Fargo', 5, 98, '1996-03-08', 'https://picsum.photos/seed/movie-66/400/600', 'A car salesman hires two criminals to kidnap his wife, but the plan falls apart and a pregnant police chief starts investigating.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (67, 'The Big Lebowski', 2, 117, '1998-03-06', 'https://picsum.photos/seed/movie-67/400/600', 'A laid-back slacker known as The Dude is mistaken for a millionaire and dragged into a messy kidnapping case.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (68, 'No Country for Old Men', 4, 122, '2007-11-09', 'https://picsum.photos/seed/movie-68/400/600', 'A hunter finds a case of drug money in the Texas desert and is pursued by a relentless hitman.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (69, 'Lost in Translation', 1, 102, '2003-09-12', 'https://picsum.photos/seed/movie-69/400/600', 'An aging movie star and a young newlywed form an unlikely bond while both feel lost in a Tokyo hotel.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (70, 'Whiplash', 1, 107, '2014-10-10', 'https://picsum.photos/seed/movie-70/400/600', 'A young jazz drummer at an elite music school is pushed to his limits by a ruthless instructor.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (71, 'La La Land', 13, 128, '2016-12-09', 'https://picsum.photos/seed/movie-71/400/600', 'A jazz pianist and an aspiring actress fall in love in Los Angeles while chasing their dreams.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (72, 'Get Out', 8, 104, '2017-02-24', 'https://picsum.photos/seed/movie-72/400/600', 'A young Black man visits his white girlfriend''s family for the weekend and discovers something deeply wrong.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (73, 'Love Actually', 9, 135, '2003-11-14', 'https://picsum.photos/seed/movie-73/400/600', 'Several interlinked love stories unfold in London during the weeks leading up to Christmas.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (74, 'Star Wars', 6, 121, '1977-05-25', 'https://picsum.photos/seed/movie-74/400/600', 'A farm boy joins a Jedi knight, a smuggler and a rebel princess to fight the Galactic Empire and its Death Star.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (75, 'The Good, the Bad and the Ugly', 32, 161, '1966-12-23', 'https://picsum.photos/seed/movie-75/400/600', 'Three gunslingers compete to find a fortune in buried Confederate gold during the American Civil War.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (76, 'Life Is Beautiful', 1, 116, '1997-12-20', 'https://picsum.photos/seed/movie-76/400/600', 'A Jewish Italian father uses humor and imagination to shield his young son from the horrors of a Nazi concentration camp.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (77, 'The Lives of Others', 1, 137, '2006-03-23', 'https://picsum.photos/seed/movie-77/400/600', 'In 1980s East Berlin, a Stasi officer spying on a playwright becomes more and more drawn into his subject''s life.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (78, 'Das Boot', 12, 149, '1981-09-17', 'https://picsum.photos/seed/movie-78/400/600', 'The crew of a German U-boat endures tension, boredom and terror on a patrol in the Atlantic during the Second World War.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (79, 'Run Lola Run', 4, 81, '1998-08-20', 'https://picsum.photos/seed/movie-79/400/600', 'A young woman in Berlin has twenty minutes to find 100,000 marks to save her boyfriend''s life.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (80, 'There Will Be Blood', 1, 158, '2007-12-26', 'https://picsum.photos/seed/movie-80/400/600', 'A ruthless oil prospector in early 1900s California builds an empire while clashing with a young preacher.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (81, 'Triangle of Sadness', 2, 147, '2022-05-21', 'https://picsum.photos/seed/movie-81/400/600', 'A model couple joins a luxury cruise for the super rich, and things turn upside down when the ship runs into trouble.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (82, 'Let the Right One In', 8, 115, '2008-10-24', 'https://picsum.photos/seed/movie-82/400/600', 'A bullied boy in a Stockholm suburb befriends a mysterious girl who turns out to be a vampire.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (83, 'Adam''s Apples', 2, 94, '2005-04-15', 'https://picsum.photos/seed/movie-83/400/600', 'A neo-Nazi on parole is sent to a rural church, where an endlessly optimistic priest gives him the task of baking an apple pie.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (84, 'Riders of Justice', 3, 116, '2020-11-19', 'https://picsum.photos/seed/movie-84/400/600', 'After his wife dies in a train accident, a soldier teams up with a group of eccentric data analysts to take revenge on a biker gang.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (85, 'Pelle the Conqueror', 1, 157, '1987-12-25', 'https://picsum.photos/seed/movie-85/400/600', 'A Swedish widower and his young son emigrate to Denmark in search of a better life, but end up as poor farm workers.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (86, 'Babette''s Feast', 1, 103, '1987-08-28', 'https://picsum.photos/seed/movie-86/400/600', 'A French refugee working as a housekeeper for two pious sisters in a Danish village spends her lottery winnings on a lavish dinner.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (87, 'Apollo 13', 1, 140, '1995-06-30', 'https://picsum.photos/seed/movie-87/400/600', 'After an explosion damages their spacecraft, three astronauts and NASA engineers fight to bring them safely back to Earth.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (88, 'Home Alone', 2, 103, '1990-11-16', 'https://picsum.photos/seed/movie-88/400/600', 'An eight-year-old boy accidentally left behind when his family flies to Paris for Christmas must defend the house from two burglars.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (89, 'Harry Potter and the Philosopher''s Stone', 7, 152, '2001-11-16', 'https://picsum.photos/seed/movie-89/400/600', 'An orphaned boy learns on his eleventh birthday that he is a wizard and begins his first year at Hogwarts.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (90, 'The Breakfast Club', 2, 97, '1985-02-15', 'https://picsum.photos/seed/movie-90/400/600', 'Five very different high school students spend a Saturday in detention and discover they have more in common than they thought.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (91, 'Ferris Bueller''s Day Off', 2, 103, '1986-06-11', 'https://picsum.photos/seed/movie-91/400/600', 'A charming high school senior skips school for a day of adventures in Chicago while trying to avoid his suspicious principal.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (92, 'Ghostbusters', 2, 105, '1984-06-08', 'https://picsum.photos/seed/movie-92/400/600', 'Three unemployed parapsychologists start a ghost-catching business in New York just as a supernatural threat descends on the city.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (93, 'Groundhog Day', 2, 101, '1993-02-12', 'https://picsum.photos/seed/movie-93/400/600', 'A cynical TV weatherman finds himself living the same day over and over in a small Pennsylvania town.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (94, 'Pretty Woman', 9, 119, '1990-03-23', 'https://picsum.photos/seed/movie-94/400/600', 'A wealthy businessman hires a Hollywood sex worker as his companion for a week, and the arrangement turns into romance.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (95, 'Four Weddings and a Funeral', 9, 117, '1994-03-09', 'https://picsum.photos/seed/movie-95/400/600', 'A charming but commitment-shy Englishman keeps running into the same American woman at a series of weddings and one funeral.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (97, 'Shaun of the Dead', 2, 99, '2004-04-09', 'https://picsum.photos/seed/movie-97/400/600', 'A directionless London shop worker tries to win back his girlfriend and protect his friends during a zombie outbreak.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (98, 'Halloween', 8, 91, '1978-10-25', 'https://picsum.photos/seed/movie-98/400/600', 'Fifteen years after killing his sister, Michael Myers escapes from a mental hospital and returns to his hometown on Halloween night.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (99, 'The Exorcist', 8, 122, '1973-12-26', 'https://picsum.photos/seed/movie-99/400/600', 'When a young girl is possessed by a demonic force, her desperate mother turns to two priests for help.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (100, 'American Beauty', 1, 122, '1999-09-15', 'https://picsum.photos/seed/movie-100/400/600', 'A suburban father in a midlife crisis quits his job and becomes infatuated with his teenage daughter''s friend.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (101, '1917', 12, 119, '2019-12-25', 'https://picsum.photos/seed/movie-101/400/600', 'Two young British soldiers in the First World War must cross enemy territory to deliver a message that can save 1,600 men.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (102, 'Portrait of a Lady on Fire', 9, 122, '2019-05-19', 'https://picsum.photos/seed/movie-102/400/600', 'In 18th century France, a painter is hired to secretly paint a reluctant bride-to-be, and the two women fall in love.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (103, 'The Great Beauty', 1, 141, '2013-05-21', 'https://picsum.photos/seed/movie-103/400/600', 'An aging writer and socialite in Rome looks back on his life after his 65th birthday party.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (104, 'Cinema Paradiso', 1, 155, '1988-11-17', 'https://picsum.photos/seed/movie-104/400/600', 'A successful filmmaker returns to his Sicilian hometown and remembers his childhood friendship with the village cinema''s projectionist.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (105, 'Léon: The Professional', 3, 110, '1994-09-14', 'https://picsum.photos/seed/movie-105/400/600', 'A professional hitman in New York reluctantly takes in a twelve-year-old girl after her family is murdered by a corrupt cop.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (106, 'The Artist', 2, 100, '2011-10-12', 'https://picsum.photos/seed/movie-106/400/600', 'A silent film star''s career falls apart with the arrival of sound films, while a young actress he helped rises to fame.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (107, 'The Hangover', 2, 100, '2009-06-05', 'https://picsum.photos/seed/movie-107/400/600', 'Three friends wake up after a bachelor party in Las Vegas with no memory of the night and no sign of the groom.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (108, 'Joker', 5, 122, '2019-10-04', 'https://picsum.photos/seed/movie-108/400/600', 'A failed comedian struggling with mental illness in Gotham City is pushed over the edge and becomes the Joker.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (109, 'Up', 10, 96, '2009-05-29', 'https://picsum.photos/seed/movie-109/400/600', 'A grumpy widower ties thousands of balloons to his house to fly to South America, with a young scout accidentally along for the ride.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (110, 'Inside Out', 10, 95, '2015-06-19', 'https://picsum.photos/seed/movie-110/400/600', 'The emotions inside an eleven-year-old girl''s head struggle to guide her when her family moves to a new city.');
INSERT INTO public.movies OVERRIDING SYSTEM VALUE VALUES (112, 'The Commune', 1, 111, '2016-01-14', 'http://localhost:3000/images/movies/default-movie.jpg', 'In 1970s Copenhagen, an architect and his wife turn their large villa into a commune, which puts their marriage to the test.');


--
-- TOC entry 3858 (class 0 OID 17092)
-- Dependencies: 223
-- Data for Name: persons; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (5, 'Steven Spielberg', '1946-12-18', NULL, 'American director and producer born in Cincinnati, Ohio, widely regarded as one of the most successful filmmakers in history. He made his breakthrough with the TV film Duel (1971), and Jaws (1975) is often called the first summer blockbuster. He went on to direct Close Encounters of the Third Kind, Raiders of the Lost Ark, E.T. and Jurassic Park. He won the Oscar for Best Director twice, for Schindler''s List (1993) and Saving Private Ryan (1998). In 1994 he co-founded the studio DreamWorks. His semi-autobiographical film The Fabelmans (2022) tells the story of how he fell in love with filmmaking as a boy. His work mixes spectacle, adventure and deep emotional storytelling.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-5');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (6, 'Christopher Nolan', '1970-07-30', NULL, 'British-American director, screenwriter and producer born in London. He studied English literature at University College London and made his first feature, Following (1998), on a tiny budget. His breakthrough came with the backwards-told thriller Memento (2000). He reinvented the superhero genre with The Dark Knight trilogy and went on to make Inception, Interstellar, Dunkirk and Tenet. Oppenheimer (2023) won seven Oscars, including Best Picture and Best Director. He is known for shooting on film and in IMAX, using practical effects instead of CGI and playing with time in his storytelling. He produces his films together with his wife, Emma Thomas.', 'male', 'British', 'https://i.pravatar.cc/400?u=person-6');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (7, 'Martin Scorsese', '1942-11-17', NULL, 'American director born in Queens, New York, and raised in Little Italy in Manhattan. He studied film at New York University and broke through with Mean Streets (1973). His long collaboration with Robert De Niro includes Taxi Driver, Raging Bull, Goodfellas, Casino and The Irishman. Later he worked closely with Leonardo DiCaprio on Gangs of New York, The Aviator, The Wolf of Wall Street and Killers of the Flower Moon. He finally won the Oscar for Best Director for The Departed (2006). In 1990 he founded The Film Foundation, which works to preserve and restore old films. His work is known for crime, guilt, Catholic themes and energetic editing.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-7');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (8, 'Quentin Tarantino', '1963-03-27', NULL, 'American director and screenwriter born in Knoxville, Tennessee. Before his career took off he worked in a video rental store, where he built his encyclopedic knowledge of film. His debut Reservoir Dogs (1992) was followed by Pulp Fiction (1994), which won the Palme d''Or at Cannes and the Oscar for Best Original Screenplay. He went on to make Jackie Brown, Kill Bill, Inglourious Basterds and Django Unchained, which earned him a second screenwriting Oscar. His later films include The Hateful Eight and Once Upon a Time in Hollywood (2019). He is known for sharp dialogue, non-linear storytelling, stylised violence and references to film history. He has said he plans to retire after his tenth film.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-8');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (9, 'Francis Ford Coppola', '1939-04-07', NULL, 'American director, producer and screenwriter born in Detroit and raised in Queens, New York. He studied film at UCLA and started out making low-budget films for producer Roger Corman. He won an Oscar for co-writing the script for Patton (1970). The Godfather (1972) and The Godfather Part II (1974) both won the Oscar for Best Picture and are considered among the greatest films ever made. He won the Palme d''Or twice, for The Conversation (1974) and Apocalypse Now (1979), the latter famous for its chaotic production in the Philippines. He founded the studio American Zoetrope and in 2024 released the self-financed epic Megalopolis. He is the father of director Sofia Coppola.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-9');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (10, 'Stanley Kubrick', '1928-07-26', '1999-03-07', 'American director, screenwriter and producer born in Manhattan and raised in the Bronx, New York. He started his career as a photographer for Look magazine before moving into film. His work includes Paths of Glory, Spartacus, Lolita and the satire Dr. Strangelove (1964). 2001: A Space Odyssey (1968) changed science fiction forever and won him his only Oscar, for visual effects. He followed it with A Clockwork Orange, Barry Lyndon, The Shining, Full Metal Jacket and Eyes Wide Shut. From the 1960s he lived and worked in England. He was famous for his perfectionism and for shooting scenes dozens of times. He died in 1999, only days after finishing the final cut of Eyes Wide Shut.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-10');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (11, 'Alfred Hitchcock', '1899-08-13', '1980-04-29', 'British director born in Leytonstone, London, known as the Master of Suspense. He started in the silent film era in the 1920s and made British classics such as The Lodger, The 39 Steps and The Lady Vanishes. In 1939 he moved to Hollywood, where his first American film, Rebecca (1940), won the Oscar for Best Picture. His most famous works include Rear Window, Vertigo, North by Northwest, Psycho and The Birds. He also hosted the TV series Alfred Hitchcock Presents. He was famous for making short cameo appearances in his own films. Despite five nominations he never won a competitive Oscar for directing, but he was knighted in 1980, shortly before his death.', 'male', 'British', 'https://i.pravatar.cc/400?u=person-11');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (12, 'Ridley Scott', '1937-11-30', NULL, 'British director and producer born in South Shields, England. He studied at the Royal College of Art and made a name for himself directing commercials, including the famous Apple 1984 advert. His debut feature The Duellists (1977) was followed by two science fiction classics, Alien (1979) and Blade Runner (1982). He later directed Thelma and Louise, Black Hawk Down and Gladiator, which won the Oscar for Best Picture in 2001. Other works include The Martian, Napoleon and Gladiator II (2024). He runs the production company Scott Free, which he founded with his late brother Tony Scott. He was knighted in 2003 and is known for grand visuals and a very fast working pace.', 'male', 'British', 'https://i.pravatar.cc/400?u=person-12');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (13, 'James Cameron', '1954-08-16', NULL, 'Canadian director born in Kapuskasing, Ontario, who moved to California as a teenager and worked as a truck driver before getting into film. He started in special effects for producer Roger Corman. His breakthrough came with The Terminator (1984), followed by Aliens, The Abyss, Terminator 2 and True Lies. Titanic (1997) won eleven Oscars, including Best Director. Avatar (2009) became the highest-grossing film of all time and was followed by The Way of Water (2022) and Fire and Ash (2025). He is known for pushing film technology forward, especially in 3D and motion capture. He is also a deep-sea explorer and in 2012 made a solo dive to the deepest point of the ocean.', 'male', 'Canadian', 'https://i.pravatar.cc/400?u=person-13');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (158, 'Dale Hutchins', '1971-02-18', NULL, 'American stunt coordinator and former stunt performer from Phoenix, Arizona. He plans and supervises all physical action on set so that it is safe for the actors and stunt team.', 'male', 'American', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (91, 'Joaquin Phoenix', '1974-10-28', NULL, 'American actor and producer born in San Juan, Puerto Rico. He grew up in a family of actors, including his late brother River Phoenix, and started acting as a child. His breakthrough as an adult came in To Die For (1995). As the emperor Commodus in Gladiator (2000) he received his first Oscar nomination. He played Johnny Cash in Walk the Line (2005) and also starred in The Master, Her and You Were Never Really Here, which won him Best Actor at Cannes. He won the Oscar for Best Actor for Joker (2019). He later starred in Beau Is Afraid and Napoleon. He is known for intense performances and is an active animal rights campaigner.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-91');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (1, 'Greta Gerwig', '1983-08-04', NULL, 'American director, screenwriter and actress born in Sacramento, California. She began her career acting in small independent films and co-wrote and starred in Frances Ha (2012) together with Noah Baumbach. Her solo directing debut, Lady Bird (2017), was a semi-autobiographical coming-of-age story that earned her Oscar nominations for both directing and writing. She followed it with an acclaimed adaptation of Little Women (2019). Barbie (2023) became a global phenomenon and the highest-grossing film ever directed solely by a woman, earning more than 1.4 billion dollars. In 2024 she served as president of the jury at the Cannes Film Festival. Her films are known for warm humour, strong female characters and a sharp eye for everyday detail.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-1');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (2, 'Margot Robbie', '1990-07-02', NULL, 'Australian actress and producer born in Dalby, Queensland. She started her career on the Australian soap opera Neighbours before moving to the United States. Her breakthrough came as Naomi in Martin Scorsese''s The Wolf of Wall Street (2013), opposite Leonardo DiCaprio. She later played Harley Quinn in Suicide Squad and Sharon Tate in Once Upon a Time in Hollywood. Her performance as figure skater Tonya Harding in I, Tonya (2017) earned her a first Oscar nomination. In 2014 she co-founded the production company LuckyChap Entertainment, which produced Promising Young Woman and Barbie. Starring as Barbie in 2023 made her one of the most influential names in modern Hollywood.', 'female', 'Australian', 'https://i.pravatar.cc/400?u=person-2');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (3, 'Mads Mikkelsen', '1965-11-22', NULL, 'Danish actor born in Østerbro, Copenhagen. Before acting he trained as a gymnast and worked as a professional dancer, and he later graduated from the drama school in Aarhus. His breakthrough came as Tonny in Nicolas Winding Refn''s Pusher (1996), and he became a household name in Denmark through the TV series Rejseholdet. Internationally he is known as the Bond villain Le Chiffre in Casino Royale (2006) and as Hannibal Lecter in the TV series Hannibal. He won Best Actor at Cannes for The Hunt (2012), and Another Round (2020) won the Oscar for Best International Feature. He has also appeared in Doctor Strange, Fantastic Beasts and Indiana Jones and the Dial of Destiny.', 'male', 'Danish', 'https://i.pravatar.cc/400?u=person-3');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (14, 'David Fincher', '1962-08-28', NULL, 'American director born in Denver, Colorado, and raised in Marin County, California. As a young man he worked at the effects company Industrial Light and Magic before directing music videos for artists such as Madonna. His feature debut was Alien 3 (1992), and his breakthrough came with the dark thriller Se7en (1995). He followed it with The Game, Fight Club, Panic Room, Zodiac and The Curious Case of Benjamin Button. The Social Network (2010) about the founding of Facebook won three Oscars. For Netflix he has made House of Cards, Mindhunter, Mank and The Killer. He is known for precision, cold colour palettes and for shooting a very large number of takes.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-14');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (15, 'Lars von Trier', '1956-04-30', NULL, 'Danish director and screenwriter born in Kongens Lyngby. He graduated from the National Film School of Denmark and debuted with The Element of Crime (1984). He created the cult TV series The Kingdom (Riget) and in 1992 co-founded the production company Zentropa. With Thomas Vinterberg he launched the Dogme 95 movement and made the Dogme film The Idiots (1998). Breaking the Waves (1996) won the Grand Prix at Cannes, and Dancer in the Dark (2000) with Björk won the Palme d''Or. His later works include Dogville, Antichrist, Melancholia and Nymphomaniac. He is one of the most provocative directors in European film, known for challenging audiences with dark themes and bold formal experiments.', 'male', 'Danish', 'https://i.pravatar.cc/400?u=person-15');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (16, 'Susanne Bier', '1960-04-15', NULL, 'Danish director born in Copenhagen. She studied architecture before graduating from the National Film School of Denmark. Her romantic comedy The One and Only (Den eneste ene, 1999) became one of the biggest Danish hits of its time. She followed it with Open Hearts, Brothers and After the Wedding, which was nominated for an Oscar. In a Better World (Hævnen, 2010) won both the Oscar and the Golden Globe for Best Foreign Language Film. Internationally she directed the TV series The Night Manager, which won her an Emmy, as well as the Netflix thriller Bird Box and HBO''s The Undoing. Many of her films were written together with Anders Thomas Jensen.', 'female', 'Danish', 'https://i.pravatar.cc/400?u=person-16');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (17, 'Nicolas Winding Refn', '1970-09-29', NULL, 'Danish director, screenwriter and producer born in Copenhagen, who spent part of his childhood in New York. He is the son of film editor and director Anders Refn. He debuted at just 26 with the gritty crime film Pusher (1996), starring Mads Mikkelsen, which later became a trilogy. He went on to make Bronson with Tom Hardy and the Viking film Valhalla Rising. Drive (2011) with Ryan Gosling won him Best Director at Cannes. His later works include Only God Forgives, The Neon Demon and the series Copenhagen Cowboy. He is known for neon-coloured images, slow and stylised violence and electronic soundtracks.', 'male', 'Danish', 'https://i.pravatar.cc/400?u=person-17');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (102, 'Thomas Bo Larsen', '1963-11-27', NULL, 'Danish actor known for his intense and often troubled characters in Danish film. He broke through as Michael in Thomas Vinterberg''s The Celebration and has since been a regular in Vinterberg''s films, including The Hunt and Another Round, where he played one of the four teachers.', 'Male', 'Danish', 'https://i.pravatar.cc/400?u=thomas-bo-larsen');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (18, 'Pedro Almodóvar', '1949-09-25', NULL, 'Spanish director and screenwriter born in Calzada de Calatrava in rural Spain. He moved to Madrid as a young man, worked for the phone company Telefónica and became a central figure in the cultural movement La Movida Madrileña. His international breakthrough came with Women on the Verge of a Nervous Breakdown (1988). All About My Mother (1999) won the Oscar for Best Foreign Language Film, and Talk to Her (2002) won the Oscar for Best Original Screenplay. Other important works include Volver, Pain and Glory and Parallel Mothers. His first English-language feature, The Room Next Door (2024), won the Golden Lion in Venice. His films are known for bright colours, melodrama and complex female characters.', 'male', 'Spanish', 'https://i.pravatar.cc/400?u=person-18');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (19, 'Wes Anderson', '1969-05-01', NULL, 'American director and screenwriter born in Houston, Texas. At the University of Texas he met Owen Wilson, with whom he made his debut Bottle Rocket (1996). He followed it with Rushmore, The Royal Tenenbaums, The Life Aquatic and The Darjeeling Limited. He made the stop-motion films Fantastic Mr. Fox and Isle of Dogs. The Grand Budapest Hotel (2014) won four Oscars. Later works include The French Dispatch, Asteroid City and The Phoenician Scheme. He won an Oscar for the short film The Wonderful Story of Henry Sugar. His style is instantly recognisable through symmetrical framing, pastel colours and large ensemble casts that often include Bill Murray.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-19');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (20, 'Denis Villeneuve', '1967-10-03', NULL, 'Canadian director and screenwriter from Quebec. He began his career making French-language films in Canada, and his drama Incendies (2010) was nominated for an Oscar. He then moved to Hollywood, where he directed Prisoners, Enemy and Sicario. The science fiction film Arrival (2016) received eight Oscar nominations, and he followed it with Blade Runner 2049 (2017). His two-part adaptation of Dune (2021 and 2024) was a major success with critics and audiences, and the first part won six Oscars. In 2025 it was announced that he will direct the next James Bond film. He is known for slow, atmospheric storytelling and enormous, carefully composed images.', 'male', 'Canadian', 'https://i.pravatar.cc/400?u=person-20');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (21, 'Peter Jackson', '1961-10-31', NULL, 'New Zealand director, screenwriter and producer born near Wellington. He started out making low-budget, darkly comic splatter films such as Bad Taste and Braindead. Heavenly Creatures (1994) showed a more serious side and gave Kate Winslet her first film role. He then filmed The Lord of the Rings trilogy entirely in New Zealand, and The Return of the King (2003) won eleven Oscars, including Best Picture and Best Director. He followed it with King Kong (2005) and The Hobbit trilogy. He has also made documentaries using restored archive footage, such as They Shall Not Grow Old and The Beatles: Get Back. He co-founded the effects company Weta and was knighted in 2010.', 'male', 'New Zealander', 'https://i.pravatar.cc/400?u=person-21');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (22, 'Robert Zemeckis', '1952-05-14', NULL, 'American director and screenwriter born in Chicago. He studied film at the University of Southern California and was taken under the wing of Steven Spielberg early in his career. After Romancing the Stone he created the Back to the Future trilogy, which became a pop culture classic. Who Framed Roger Rabbit (1988) mixed live action and animation in a groundbreaking way. Forrest Gump (1994) won six Oscars, including Best Director. He later made Contact, Cast Away and Flight, and he pioneered motion capture in The Polar Express. In Here (2024) he reunited with Tom Hanks and Robin Wright. He is known for combining new technology with emotional storytelling.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-22');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (23, 'Jonathan Demme', '1944-02-22', '2017-04-26', 'American director, producer and screenwriter born in Baldwin, New York. Like many directors of his generation he started out making low-budget films for Roger Corman. He made the comedies Melvin and Howard, Something Wild and Married to the Mob, as well as the celebrated Talking Heads concert film Stop Making Sense (1984). The Silence of the Lambs (1991) won all five major Oscars, including Best Picture and Best Director. Philadelphia (1993) was one of the first major Hollywood films about AIDS and won Tom Hanks his first Oscar. His later work includes Rachel Getting Married and many documentaries. He was known as a warm and humane storyteller. He died in New York in 2017.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-23');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (24, 'Frank Darabont', '1959-01-28', NULL, 'American director, screenwriter and producer born in Montbéliard, France, to Hungarian parents, and raised in Los Angeles. He started his career writing horror scripts such as A Nightmare on Elm Street 3 and The Blob. His directing debut was The Shawshank Redemption (1994), based on a Stephen King novella. The film was a disappointment at the box office but later became one of the most beloved films of all time and received seven Oscar nominations. He adapted Stephen King again with The Green Mile (1999) and The Mist (2007). He also developed the TV series The Walking Dead and ran its first season. He is known for hopeful stories about people in confinement.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-24');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (25, 'Ingmar Bergman', '1918-07-14', '2007-07-30', 'Swedish director, screenwriter and theatre director born in Uppsala, the son of a Lutheran priest. Besides film he had a long career in theatre and led the Royal Dramatic Theatre in Stockholm. His international breakthrough came in the 1950s with Smiles of a Summer Night, The Seventh Seal, with its famous chess game against Death, and Wild Strawberries. He won three Oscars for Best Foreign Language Film, the last for Fanny and Alexander (1982). Persona (1966), Cries and Whispers and Scenes from a Marriage are considered masterpieces. He worked closely with cinematographer Sven Nykvist and actors such as Liv Ullmann and Max von Sydow. His films deal with faith, death, loneliness and relationships. He died in 2007 on the island of Fårö.', 'male', 'Swedish', 'https://i.pravatar.cc/400?u=person-25');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (26, 'Federico Fellini', '1920-01-20', '1993-10-31', 'Italian director and screenwriter born in Rimini. As a young man he worked in Rome as a cartoonist and comedy writer, and he co-wrote Rome, Open City for Roberto Rossellini. His early films include I Vitelloni, La Strada and Nights of Cabiria, which both won the Oscar for Best Foreign Language Film. La Dolce Vita (1960) won the Palme d''Or, and one of its characters gave the world the word paparazzi. 8½ (1963), about a director in creative crisis, is regarded as one of the greatest films about filmmaking. Amarcord (1973) was based on memories of his childhood in Rimini. His dreamlike, carnival-like style gave rise to the word Felliniesque. He was married to actress Giulietta Masina.', 'male', 'Italian', 'https://i.pravatar.cc/400?u=person-26');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (27, 'Jean-Pierre Jeunet', '1953-09-03', NULL, 'French director and screenwriter born in Roanne. He started out making animated short films, commercials and music videos together with Marc Caro. The two co-directed the darkly comic Delicatessen (1991) and the fantasy film The City of Lost Children (1995). In Hollywood he directed Alien Resurrection (1997). Amélie (2001), starring Audrey Tautou, became a huge international success and received five Oscar nominations. He followed it with A Very Long Engagement, Micmacs and the Netflix film Big Bug. His films are known for warm golden and green colours, quirky characters, playful imagination and many small visual details.', 'male', 'French', 'https://i.pravatar.cc/400?u=person-27');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (28, 'Michael Haneke', '1942-03-23', NULL, 'Austrian director and screenwriter born in Munich and raised in Wiener Neustadt, Austria. He studied philosophy, psychology and theatre in Vienna and worked for many years in television before his film debut, The Seventh Continent (1989). Funny Games (1997) provoked audiences with its cold view of violence, and he later remade it in English. The Piano Teacher won the Grand Prix at Cannes, and Caché won him Best Director. He has won the Palme d''Or twice, for The White Ribbon (2009) and Amour (2012), which also won the Oscar for Best Foreign Language Film. He taught directing at the Film Academy Vienna. His films are known for long takes and uncomfortable questions about guilt and violence.', 'male', 'Austrian', 'https://i.pravatar.cc/400?u=person-28');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (29, 'Guy Ritchie', '1968-09-10', NULL, 'British director, screenwriter and producer born in Hatfield, England. He left school at 15 and started out making music videos and commercials. His debut Lock, Stock and Two Smoking Barrels (1998) and its follow-up Snatch (2000) defined a new kind of fast-paced London gangster comedy. He later directed two Sherlock Holmes films with Robert Downey Jr., The Man from U.N.C.L.E. and King Arthur. His live-action version of Aladdin (2019) became his biggest box office success. He returned to crime comedy with The Gentlemen, which also became a Netflix series. His style is known for quick dialogue, colourful criminals and plots that jump back and forth in time.', 'male', 'British', 'https://i.pravatar.cc/400?u=person-29');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (30, 'Danny Boyle', '1956-10-20', NULL, 'British director and producer born in Radcliffe, Lancashire. He started in theatre, including at the Royal Court in London, before working in television. His film debut Shallow Grave (1994) was followed by Trainspotting (1996), which became a defining film of 1990s British culture. The zombie film 28 Days Later (2002) revived the horror genre. Slumdog Millionaire (2008) won eight Oscars, including Best Picture and Best Director. He later made 127 Hours, Steve Jobs, Yesterday and 28 Years Later. He was also the artistic director of the opening ceremony of the London 2012 Olympic Games. His films are known for high energy, fast editing and strong use of music.', 'male', 'British', 'https://i.pravatar.cc/400?u=person-30');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (31, 'Joel Coen', '1954-11-29', NULL, 'American director, screenwriter and producer born in Minnesota. Together with his brother Ethan he formed the Coen brothers, one of the most celebrated duos in film history. Their debut was the noir thriller Blood Simple (1984), followed by Raising Arizona, Miller''s Crossing and Barton Fink, which won the Palme d''Or. Fargo (1996) won the Oscar for Best Original Screenplay, and The Big Lebowski became a cult classic. No Country for Old Men (2007) won four Oscars, including Best Picture and Best Director. Other films include O Brother, Where Art Thou?, True Grit and Inside Llewyn Davis. In 2021 he directed The Tragedy of Macbeth alone, starring his wife Frances McDormand.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-31');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (32, 'Sofia Coppola', '1971-05-14', NULL, 'American director, screenwriter and actress born in New York, the daughter of Francis Ford Coppola. As a baby she appeared in the baptism scene of The Godfather, and she later played Mary Corleone in The Godfather Part III. Her directing debut was The Virgin Suicides (1999). Lost in Translation (2003), starring Bill Murray and Scarlett Johansson, won her the Oscar for Best Original Screenplay, and she became only the third woman nominated for Best Director. She later made Marie Antoinette, Somewhere, which won the Golden Lion in Venice, and The Beguiled, which won her Best Director at Cannes. Her latest films include On the Rocks and Priscilla. Her films are known for dreamy moods and themes of loneliness.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-32');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (33, 'Damien Chazelle', '1985-01-19', NULL, 'American director and screenwriter born in Providence, Rhode Island. As a teenager he played jazz drums seriously, an experience that later inspired his breakthrough film. He studied at Harvard, where he made his first film musical. Whiplash (2014), about a young drummer and his brutal teacher, won three Oscars. La La Land (2016) won six Oscars, and at 32 he became the youngest person ever to win Best Director. He followed it with First Man (2018) about Neil Armstrong and Babylon (2022) about early Hollywood. Music plays a central role in almost all his films, and he has worked with composer Justin Hurwitz since his student days.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-33');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (34, 'Jordan Peele', '1979-02-21', NULL, 'American director, screenwriter, producer and comedian born in New York. He first became known for sketch comedy on MADtv and later on Key and Peele, which he created with Keegan-Michael Key. His directing debut Get Out (2017) became a huge critical and commercial success. It won the Oscar for Best Original Screenplay, making him the first Black screenwriter to win in that category. He followed it with Us (2019) and Nope (2022). Through his company Monkeypaw Productions he has produced Candyman and hosted a new version of The Twilight Zone. He is known for horror films that use suspense to explore social and racial themes.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-34');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (79, 'Emma Thompson', '1959-04-15', NULL, 'British actress, comedian and screenwriter born in London, the daughter of actors Eric Thompson and Phyllida Law. At Cambridge she was part of the comedy group Footlights together with Stephen Fry and Hugh Laurie. She won the Oscar for Best Actress for Howards End (1992). Her screenplay for Sense and Sensibility (1995) won the Oscar, making her the only person to win Oscars for both acting and writing. She played Professor Trelawney in Harry Potter and appeared in Love Actually. She wrote and starred in Nanny McPhee and played Miss Trunchbull in Matilda the Musical. She was made a Dame in 2018.', 'female', 'British', 'https://i.pravatar.cc/400?u=person-79');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (35, 'Richard Curtis', '1956-11-08', NULL, 'British screenwriter, director and producer born in Wellington, New Zealand, who grew up in several countries before settling in England and studying at Oxford. He co-wrote the TV comedy Blackadder and co-created Mr. Bean with Rowan Atkinson. He wrote the romantic comedies Four Weddings and a Funeral (1994) and Notting Hill (1999), both starring Hugh Grant. He made his directing debut with Love Actually (2003), which became a Christmas classic, and later directed The Boat That Rocked and About Time. In 1985 he co-founded the charity Comic Relief, known for Red Nose Day. His films are known for witty dialogue, British charm and big romantic gestures.', 'male', 'British', 'https://i.pravatar.cc/400?u=person-35');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (36, 'George Lucas', '1944-05-14', NULL, 'American filmmaker and entrepreneur born in Modesto, California. He studied film at the University of Southern California and debuted with the science fiction film THX 1138 (1971). American Graffiti (1973), based on his own teenage years, became a big hit. Star Wars (1977) changed the film industry and created one of the biggest franchises of all time. He also co-created Indiana Jones with Steven Spielberg. He founded Lucasfilm, the effects company Industrial Light and Magic and the sound company Skywalker Sound. He directed the Star Wars prequel trilogy (1999 to 2005) and sold Lucasfilm to Disney in 2012. He is now building the Lucas Museum of Narrative Art in Los Angeles.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-36');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (37, 'Sergio Leone', '1929-01-03', '1989-04-30', 'Italian director, producer and screenwriter born in Rome, the son of a silent film director. He began as an assistant director on both Italian films and large American productions shot in Italy, such as Ben-Hur. He became famous for the Dollars Trilogy with Clint Eastwood: A Fistful of Dollars, For a Few Dollars More and The Good, the Bad and the Ugly. Together they defined the genre known as the spaghetti western. Once Upon a Time in the West (1968) is considered his masterpiece. His final film was the gangster epic Once Upon a Time in America (1984). He is known for extreme close-ups, long silences and his collaboration with composer Ennio Morricone. He died in Rome in 1989.', 'male', 'Italian', 'https://i.pravatar.cc/400?u=person-37');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (38, 'Roberto Benigni', '1952-10-27', NULL, 'Italian actor, comedian and director from Tuscany. He started as a stand-up comedian and became one of the most popular entertainers in Italy. He also appeared in American films by Jim Jarmusch, such as Down by Law and Night on Earth. Life Is Beautiful (1997), which he directed and starred in, is about a father who uses humour to protect his son in a concentration camp. The film won the Grand Prix at Cannes and three Oscars, including Best Actor and Best Foreign Language Film. His joyful acceptance, climbing over the seats at the Oscars, became a famous moment. He later played Geppetto in Pinocchio (2019). He is also known for performing readings of Dante''s Divine Comedy.', 'male', 'Italian', 'https://i.pravatar.cc/400?u=person-38');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (39, 'Florian Henckel von Donnersmarck', '1973-05-02', NULL, 'German director, screenwriter and producer born in Cologne, who grew up in New York, Berlin, Frankfurt and Brussels. He studied in Leningrad and at Oxford before attending film school in Munich. His debut feature, The Lives of Others (2006), tells the story of a Stasi officer spying on an artist couple in East Berlin. The film won the Oscar for Best Foreign Language Film and many other prizes. He then went to Hollywood to make The Tourist (2010) with Johnny Depp and Angelina Jolie. His third feature, Never Look Away (2018), inspired by the life of painter Gerhard Richter, was nominated for two Oscars. His films often deal with art, freedom and German history.', 'male', 'German', 'https://i.pravatar.cc/400?u=person-39');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (40, 'Wolfgang Petersen', '1941-03-14', '2022-08-12', 'German director born in Emden. He started his career in German television, including episodes of the crime series Tatort. Das Boot (1981), about the crew of a German submarine during the Second World War, received six Oscar nominations, including Best Director. He followed it with the fantasy film The NeverEnding Story (1984). He later moved to Hollywood, where he directed the thrillers In the Line of Fire and Outbreak. Air Force One (1997) with Harrison Ford became a big hit, followed by The Perfect Storm and the historical epic Troy (2004). He was known for tense action and for making large productions feel personal. He died in 2022.', 'male', 'German', 'https://i.pravatar.cc/400?u=person-40');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (41, 'Tom Tykwer', '1965-05-23', NULL, 'German director, screenwriter and composer born in Wuppertal. As a teenager he worked as a film projectionist, which shaped his love of cinema. In 1994 he co-founded the production company X Filme Creative Pool. Run Lola Run (1998), starring Franka Potente, became an international hit with its fast pace, repeated storylines and techno soundtrack. He later directed Perfume: The Story of a Murderer and co-directed Cloud Atlas (2012) with the Wachowskis. He co-created the hit TV series Babylon Berlin, set in Berlin in the 1920s. His film The Light opened the Berlin Film Festival in 2025. He often co-composes the music for his own films.', 'male', 'German', 'https://i.pravatar.cc/400?u=person-41');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (42, 'Paul Thomas Anderson', '1970-06-26', NULL, 'American director and screenwriter born in Studio City, Los Angeles. His debut was Hard Eight (1996), followed by Boogie Nights (1997) about the 1970s porn industry. Magnolia (1999) won the Golden Bear in Berlin, and Punch-Drunk Love won him Best Director at Cannes. There Will Be Blood (2007), starring Daniel Day-Lewis, is often named one of the best films of the century. He went on to make The Master, Inherent Vice, Phantom Thread and Licorice Pizza. One Battle After Another (2025) with Leonardo DiCaprio became one of his biggest successes. He is one of few directors to win director prizes at Cannes, Venice and Berlin. He often works with composer Jonny Greenwood of Radiohead.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-42');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (43, 'Ruben Östlund', '1974-04-13', NULL, 'Swedish director and screenwriter born on the island of Styrsö near Gothenburg. He started out making ski films before studying film in Gothenburg. His early films Involuntary and Play studied how people behave in groups. Force Majeure (2014), about a father who runs away during an avalanche, brought him international attention. He won the Palme d''Or for the art world satire The Square (2017) and again for Triangle of Sadness (2022), making him one of very few directors to win it twice. In 2023 he was president of the jury at Cannes. His films are known for long, awkward scenes and sharp satire about class, status and social behaviour.', 'male', 'Swedish', 'https://i.pravatar.cc/400?u=person-43');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (44, 'Tomas Alfredson', '1965-04-01', NULL, 'Swedish director born near Stockholm, the son of the comedian and writer Hans Alfredson. He began his career in television and was part of the Swedish comedy group Killinggänget. His feature Four Shades of Brown (2004) won several Swedish film awards. His international breakthrough came with Let the Right One In (2008), a quiet and poetic vampire story about two lonely children, based on a novel by John Ajvide Lindqvist. He then directed the British spy thriller Tinker Tailor Soldier Spy (2011), starring Gary Oldman, which received three Oscar nominations. He later made the crime film The Snowman (2017). His films are known for restrained, cold and carefully composed images.', 'male', 'Swedish', 'https://i.pravatar.cc/400?u=person-44');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (45, 'Anders Thomas Jensen', '1972-04-06', NULL, 'Danish director and screenwriter born in Frederiksværk. He won an Oscar for his short film Election Night (Valgaften), which made him an important name in Danish film. He became one of the most used screenwriters in Denmark, writing the Dogme film Mifune and several films for Susanne Bier, including Brothers, After the Wedding and In a Better World. As a director he made Flickering Lights, The Green Butchers, Adam''s Apples, Men and Chicken and Riders of Justice. His latest film, The Last Viking (2025), reunited him with Mads Mikkelsen and Nikolaj Lie Kaas. His films are known for dark humour, odd characters and stories about guilt and forgiveness.', 'male', 'Danish', 'https://i.pravatar.cc/400?u=person-45');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (46, 'Bille August', '1948-11-09', NULL, 'Danish director and screenwriter born in Brede, north of Copenhagen. He trained as a photographer in Stockholm and worked as a cinematographer before he started directing. His youth films Zappa (1983) and Twist and Shout (1984) became popular in Denmark. Pelle the Conqueror (1987), starring Max von Sydow, won the Palme d''Or and the Oscar for Best Foreign Language Film. He won a second Palme d''Or for The Best Intentions (1992), written by Ingmar Bergman. He later directed international productions such as The House of the Spirits, Smilla''s Sense of Snow and Les Misérables. His later Danish films include A Fortunate Man (Lykke-Per, 2018). He is known for large, classic literary adaptations.', 'male', 'Danish', 'https://i.pravatar.cc/400?u=person-46');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (47, 'Gabriel Axel', '1918-04-18', '2014-02-09', 'Danish director and actor born in Aarhus, who grew up in Paris before moving back to Denmark. He trained as an actor at the Royal Danish Theatre and worked in theatre in Paris in his youth. In Denmark he directed both television and films, including the Viking film The Red Mantle (1967). His most famous work is Babette''s Feast (1987), based on a story by Karen Blixen, about a French cook who prepares a magnificent dinner for a strict religious community in Jutland. The film became the first Danish film to win the Oscar for Best Foreign Language Film. He was known for his elegant, calm style and his love of French culture. He died in 2014.', 'male', 'Danish', 'https://i.pravatar.cc/400?u=person-47');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (48, 'Ron Howard', '1954-03-01', NULL, 'American director, producer and former actor born in Duncan, Oklahoma. As a child he played Opie in The Andy Griffith Show, and as a teenager he became famous as Richie Cunningham in Happy Days. He made his directing debut in 1977 and had early hits with Splash and Cocoon. He later directed Apollo 13, Ransom and A Beautiful Mind (2001), which won the Oscar for both Best Picture and Best Director. Other films include The Da Vinci Code, Frost/Nixon, Rush and Thirteen Lives. With Brian Grazer he runs the production company Imagine Entertainment. He is also the narrator of the TV series Arrested Development.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-48');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (49, 'Chris Columbus', '1958-09-10', NULL, 'American director, screenwriter and producer born in Pennsylvania. He studied at New York University and wrote the scripts for Gremlins and The Goonies early in his career. He made his directing debut with Adventures in Babysitting (1987). Home Alone (1990) became one of the most successful comedies ever, and Mrs. Doubtfire (1993) with Robin Williams was another big hit. He directed the first two Harry Potter films and helped cast the young actors who grew up in the series. He later made the first Percy Jackson film, Pixels and the Netflix film The Thursday Murder Club (2025). He is known for warm, family-friendly films that both children and adults enjoy.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-49');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (50, 'John Hughes', '1950-02-18', '2009-08-06', 'American director, screenwriter and producer born in Lansing, Michigan, who grew up in the suburbs of Chicago. He worked as an advertising writer and wrote comedy for National Lampoon magazine, which led to the script for National Lampoon''s Vacation. In the 1980s he directed a string of teen films that defined the decade, including Sixteen Candles, The Breakfast Club, Weird Science and Ferris Bueller''s Day Off. He also directed Planes, Trains and Automobiles and Uncle Buck. As a writer he created Pretty in Pink and Home Alone. Most of his films take place in the suburbs of Chicago. He withdrew from Hollywood in the 1990s and died in 2009.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-50');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (51, 'Ivan Reitman', '1946-10-27', '2022-02-12', 'Canadian director and producer born in Czechoslovakia, whose family moved to Canada when he was a child. He studied at McMaster University and started out producing low-budget films, including early work by David Cronenberg. He produced the comedy National Lampoon''s Animal House (1978) and directed Meatballs and Stripes with Bill Murray. Ghostbusters (1984) became one of the most successful comedies of the decade. He later directed Twins and Kindergarten Cop with Arnold Schwarzenegger, as well as the political comedy Dave. As a producer he was involved in Space Jam among others. His son Jason Reitman directed Ghostbusters: Afterlife (2021). He died in 2022.', 'male', 'Canadian', 'https://i.pravatar.cc/400?u=person-51');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (52, 'Harold Ramis', '1944-11-21', '2014-02-24', 'American director, screenwriter and actor born in Chicago. He trained in improvisation at The Second City and wrote for the sketch show SCTV. He co-wrote the comedies Animal House, Meatballs and Stripes. In Ghostbusters (1984) he played the scientist Egon Spengler and co-wrote the script with Dan Aykroyd. As a director he made Caddyshack (1980), National Lampoon''s Vacation (1983) and Analyze This (1999). His most famous film as a director is Groundhog Day (1993), in which Bill Murray relives the same day over and over. The film is now considered a classic and was added to the US National Film Registry. He died in Chicago in 2014.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-52');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (53, 'Garry Marshall', '1934-11-13', '2016-07-19', 'American director, screenwriter, producer and actor born in the Bronx, New York. He started his career writing jokes for comedians and TV shows such as The Dick Van Dyke Show. He then created a series of hit TV comedies, including Happy Days, Laverne and Shirley and Mork and Mindy. As a film director he made Beaches (1988) and Pretty Woman (1990), which made Julia Roberts a star. He later directed Runaway Bride, The Princess Diaries and the holiday ensemble films Valentine''s Day and New Year''s Eve. He also had small acting roles, including in A League of Their Own, directed by his sister Penny Marshall. He died in 2016.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-53');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (54, 'Mike Newell', '1942-03-28', NULL, 'British director born in St Albans, England. He studied at Cambridge and started as a trainee at Granada Television, where he directed many TV dramas. His breakthrough film was Dance with a Stranger (1985), followed by Enchanted April. Four Weddings and a Funeral (1994), written by Richard Curtis and starring Hugh Grant, became a worldwide hit and won the BAFTA for Best Film. He then went to Hollywood to make the gangster film Donnie Brasco with Johnny Depp and Al Pacino. He directed Harry Potter and the Goblet of Fire (2005) as the first British director of the series. His later works include Great Expectations and The Guernsey Literary and Potato Peel Pie Society.', 'male', 'British', 'https://i.pravatar.cc/400?u=person-54');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (55, 'John Lasseter', '1957-01-12', NULL, 'American animator and director born in Hollywood and raised in Whittier, California. He studied character animation at CalArts and worked as an animator at Disney before joining the computer graphics division at Lucasfilm, which later became Pixar. His short films Luxo Jr. and Tin Toy showed what computer animation could do, and Tin Toy won an Oscar. Toy Story (1995) was the first fully computer-animated feature film and earned him a special Oscar. He also directed A Bug''s Life, Toy Story 2 and Cars. He served as chief creative officer of both Pixar and Walt Disney Animation Studios. He left Disney in 2018 following allegations of workplace misconduct and now leads Skydance Animation.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-55');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (56, 'Edgar Wright', '1974-04-18', NULL, 'British director and screenwriter born in Poole and raised in Somerset, England. He first gained attention with the TV comedy Spaced, which he made with Simon Pegg and Jessica Hynes. With Pegg and Nick Frost he made the Three Flavours Cornetto trilogy: Shaun of the Dead (2004), Hot Fuzz (2007) and The World''s End (2013). He then directed the comic book film Scott Pilgrim vs. the World (2010). Baby Driver (2017), in which the action is cut to the beat of the music, became his biggest hit. He later made the music documentary The Sparks Brothers, the psychological thriller Last Night in Soho and The Running Man (2025). He is known for rapid, rhythmic editing and visual comedy.', 'male', 'British', 'https://i.pravatar.cc/400?u=person-56');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (57, 'John Carpenter', '1948-01-16', NULL, 'American director, screenwriter and composer born in Carthage, New York, and raised in Kentucky. He studied film at the University of Southern California, where he made the science fiction comedy Dark Star. He followed it with Assault on Precinct 13 and Halloween (1978), which became one of the most profitable independent films ever and started the slasher wave. He then made The Fog, Escape from New York, The Thing (1982), Christine, Big Trouble in Little China and They Live. He composes the music for most of his own films, and his simple synthesizer themes are iconic. In recent years he has released several albums of music. He is often called one of the masters of horror.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-57');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (58, 'William Friedkin', '1935-08-29', '2023-08-07', 'American director and producer born in Chicago. He started out in live television and documentaries before moving into feature films. The French Connection (1971), with its famous car chase under an elevated train, won five Oscars, including Best Picture and Best Director. The Exorcist (1973) became one of the most frightening and successful horror films ever made and the first horror film nominated for Best Picture. He later made the thriller Sorcerer, To Live and Die in L.A., Bug and Killer Joe. His last film was The Caine Mutiny Court-Martial (2023). He was known for a gritty, realistic style and a tough way of working with actors. He died in 2023.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-58');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (59, 'Sam Mendes', '1965-08-01', NULL, 'British director and producer born in Reading, England. He studied at Cambridge and became a successful theatre director, including as artistic director of the Donmar Warehouse in London. His film debut American Beauty (1999) won five Oscars, including Best Picture and Best Director. He followed it with Road to Perdition, Jarhead and Revolutionary Road. He directed the James Bond films Skyfall (2012), which became the most successful Bond film, and Spectre (2015). 1917 (2019), made to look like one continuous shot, won three Oscars. He later made Empire of Light and is directing four films about The Beatles. He was knighted in 2020.', 'male', 'British', 'https://i.pravatar.cc/400?u=person-59');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (60, 'Céline Sciamma', '1978-11-12', NULL, 'French director and screenwriter born in Pontoise, near Paris. She studied screenwriting at the French national film school La Fémis, where her graduation script became her first feature, Water Lilies (2007). She followed it with Tomboy (2011) and Girlhood (2014), all of which explore youth, identity and growing up. Portrait of a Lady on Fire (2019), about a love affair between a painter and a young woman in 18th-century France, won Best Screenplay at Cannes. She also became the first female director to win the Queer Palm. Her next film, Petite Maman (2021), was a short and gentle fairy tale. She also co-wrote the Oscar-nominated animated film My Life as a Zucchini.', 'female', 'French', 'https://i.pravatar.cc/400?u=person-60');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (61, 'Paolo Sorrentino', '1970-05-31', NULL, 'Italian director and screenwriter born in Naples. He debuted with One Man Up (2001) and won attention for The Consequences of Love (2004). Il Divo (2008), about politician Giulio Andreotti, won the Jury Prize at Cannes. The Great Beauty (2013), about a writer drifting through the parties of Rome, won the Oscar for Best Foreign Language Film. He later made Youth, Loro and the personal film The Hand of God (2021) about his own youth in Naples. He also created the TV series The Young Pope and The New Pope with Jude Law. His films Parthenope and La Grazia followed in 2024 and 2025. He often works with actor Toni Servillo and is known for a lavish and elegant visual style.', 'male', 'Italian', 'https://i.pravatar.cc/400?u=person-61');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (62, 'Giuseppe Tornatore', '1956-05-27', NULL, 'Italian director and screenwriter born in Bagheria, Sicily. He started out as a photographer and made documentaries for Italian television before his first feature, The Professor (1986). His second film, Cinema Paradiso (1988), about a boy''s friendship with the projectionist at the local cinema, won the Grand Prix at Cannes and the Oscar for Best Foreign Language Film. He later directed The Legend of 1900, Malèna, The Best Offer and Baarìa, set in his hometown. Almost all his films were scored by Ennio Morricone, and in 2021 he made the documentary Ennio about the composer. His films are known for nostalgia, beautiful images and a deep love of cinema and Sicily.', 'male', 'Italian', 'https://i.pravatar.cc/400?u=person-62');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (63, 'Luc Besson', '1959-03-18', NULL, 'French director, screenwriter and producer born in Paris. His parents were diving instructors, and he dreamed of becoming a marine biologist until a diving accident ended that plan. That love of the sea later appeared in The Big Blue (1988). His other early films include Subway and Nikita (1990). Léon: The Professional (1994) gave Natalie Portman her first role, and The Fifth Element (1997) became a science fiction cult classic. He later made Lucy and Valerian, one of the most expensive European films ever made. He founded the company EuropaCorp, which produced the Taken and Transporter series. He is associated with the stylish French cinéma du look movement.', 'male', 'French', 'https://i.pravatar.cc/400?u=person-63');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (64, 'Michel Hazanavicius', '1967-03-29', NULL, 'French director, screenwriter and producer born in Paris. He started in television and made his name with the spy parodies OSS 117: Cairo, Nest of Spies and OSS 117: Lost in Rio, both starring Jean Dujardin. The Artist (2011), a black-and-white silent film about the end of the silent era in Hollywood, became a surprise worldwide success. It won five Oscars, including Best Picture, Best Director and Best Actor for Dujardin. He later made The Search, Redoubtable about Jean-Luc Godard, and Final Cut, which opened Cannes in 2022. In 2024 he made the animated film The Most Precious of Cargoes. He is married to actress Bérénice Bejo.', 'male', 'French', 'https://i.pravatar.cc/400?u=person-64');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (65, 'Todd Phillips', '1970-12-20', NULL, 'American director, screenwriter and producer born in Brooklyn, New York. He started out making documentaries, and Frat House won the Grand Jury Prize at Sundance in 1998. He then turned to comedy with Road Trip, Old School and Starsky and Hutch. The Hangover (2009) became the highest-grossing R-rated comedy of its time and was followed by two sequels. He also made Due Date and War Dogs. Joker (2019), starring Joaquin Phoenix, won the Golden Lion in Venice, received eleven Oscar nominations and became the first R-rated film to pass one billion dollars at the box office. He followed it with Joker: Folie à Deux (2024).', 'male', 'American', 'https://i.pravatar.cc/400?u=person-65');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (66, 'Pete Docter', '1968-10-09', NULL, 'American animator, director and screenwriter born in Bloomington, Minnesota. He studied character animation at CalArts and joined Pixar in 1990 as one of its first animators. He worked on the story and animation of Toy Story before directing Monsters, Inc. (2001). Up (2009) won the Oscar for Best Animated Feature and was the first animated film to open the Cannes Film Festival. Inside Out (2015), set inside the mind of a young girl, and Soul (2020) also won Oscars, giving him three in the category. Since 2018 he has been chief creative officer of Pixar. His films are known for big emotions, clever ideas and stories that speak to both children and adults.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-66');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (67, 'Leonardo DiCaprio', '1974-11-11', NULL, 'American actor and producer born in Los Angeles. He started on television in the sitcom Growing Pains before breaking through in films. At just 19 he received his first Oscar nomination for What''s Eating Gilbert Grape. Romeo + Juliet and especially Titanic (1997) made him a global star. Since Gangs of New York he has worked often with Martin Scorsese, including The Aviator, The Departed, The Wolf of Wall Street and Killers of the Flower Moon. He also starred in Catch Me If You Can, Inception and Django Unchained. After several nominations he won the Oscar for Best Actor for The Revenant (2015). He is also a well-known environmental activist and runs his own foundation.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-67');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (68, 'Tom Hanks', '1956-07-09', NULL, 'American actor, director and producer born in Concord, California. He first became known in the TV sitcom Bosom Buddies and broke through in films with Splash (1984) and Big (1988). He won the Oscar for Best Actor two years in a row, for Philadelphia (1993) and Forrest Gump (1994). He went on to star in Apollo 13, Saving Private Ryan, Cast Away, Catch Me If You Can, Captain Phillips and Sully. He is the voice of the cowboy Woody in the Toy Story films. As a producer he was behind the war series Band of Brothers. He is a passionate collector of typewriters and has also published short stories and a novel.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-68');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (69, 'Meryl Streep', '1949-06-22', NULL, 'American actress born in Summit, New Jersey. She studied at Vassar College and the Yale School of Drama. Her film career took off with The Deer Hunter, and she won her first Oscar for Kramer vs. Kramer (1979). She won Best Actress for Sophie''s Choice (1982) and again for The Iron Lady (2011), in which she played Margaret Thatcher. With 21 Oscar nominations she holds the record for any actor. Other famous roles include Out of Africa, The Devil Wears Prada, Mamma Mia!, Julie and Julia and Doubt. She is famous for her many accents and her ability to disappear into a role. She received an honorary Palme d''Or in 2024.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-69');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (70, 'Robert De Niro', '1943-08-17', NULL, 'American actor, director and producer born in Greenwich Village, New York, to two painters. He studied method acting with Stella Adler and Lee Strasberg. His long collaboration with Martin Scorsese started with Mean Streets (1973) and includes ten films, among them Taxi Driver, Goodfellas, Casino and The Irishman. He won an Oscar for playing the young Vito Corleone in The Godfather Part II. For Raging Bull (1980) he gained a great deal of weight to play boxer Jake LaMotta and won the Oscar for Best Actor. Later he showed his comic side in Analyze This and Meet the Parents. In 2002 he co-founded the Tribeca Film Festival in New York.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-70');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (71, 'Al Pacino', '1940-04-25', NULL, 'American actor and director born in East Harlem and raised in the South Bronx, New York. He trained at the Actors Studio under Lee Strasberg. His role as Michael Corleone in The Godfather trilogy made him one of the greatest actors of his generation. In the 1970s he also starred in Serpico and Dog Day Afternoon. As Tony Montana in Scarface (1983) he created one of the most quoted characters in film history. He won the Oscar for Best Actor for Scent of a Woman (1992). He later starred in Heat, Donnie Brasco, The Insider and The Irishman. He has won an Oscar, two Tonys and Emmys, and in 2024 published his memoir Sonny Boy.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-71');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (72, 'Marlon Brando', '1924-04-03', '2004-07-01', 'American actor born in Omaha, Nebraska, often called the most influential film actor of the 20th century. He studied with Stella Adler in New York and became famous as Stanley Kowalski in A Streetcar Named Desire, both on stage and on film. He became an icon of rebellion in The Wild One (1953) and won his first Oscar for On the Waterfront (1954). In the 1960s he fell in love with Tahiti while filming Mutiny on the Bounty. His role as Vito Corleone in The Godfather (1972) earned him a second Oscar, which he declined in protest against the treatment of Native Americans. He also starred in Last Tango in Paris, Apocalypse Now and Superman. He died in 2004.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-72');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (73, 'Morgan Freeman', '1937-06-01', NULL, 'American actor, director and narrator born in Memphis, Tennessee. He served in the US Air Force before he started acting on stage, and in the 1970s he appeared in the children''s TV show The Electric Company. His film career took off late with Street Smart, Driving Miss Daisy and Glory. As the prisoner Red in The Shawshank Redemption he created one of his most loved characters. He also starred in Se7en, Invictus as Nelson Mandela and Bruce Almighty as God. He won the Oscar for Best Supporting Actor for Million Dollar Baby (2004). His deep, calm voice has made him one of the most famous narrators in film, including March of the Penguins.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-73');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (74, 'Tim Robbins', '1958-10-16', NULL, 'American actor, director and musician born in California and raised in Greenwich Village, New York. He studied theatre at UCLA and in 1981 founded the experimental theatre company The Actors'' Gang in Los Angeles. His breakthrough came with Bull Durham (1988), and he won Best Actor at Cannes for The Player (1992). As the banker Andy Dufresne in The Shawshank Redemption he gave one of his most famous performances. He also wrote and directed Bob Roberts and Dead Man Walking (1995), for which he received an Oscar nomination for directing. He won the Oscar for Best Supporting Actor for Mystic River (2003). In recent years he has starred in the science fiction series Silo.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-74');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (75, 'Brad Pitt', '1963-12-18', NULL, 'American actor and producer born in Shawnee, Oklahoma, and raised in Springfield, Missouri. He studied journalism but left university shortly before graduating to move to Los Angeles. His breakthrough came in a small role in Thelma and Louise (1991). He went on to star in Interview with the Vampire, Legends of the Fall, Se7en, Twelve Monkeys and Fight Club. Later films include Ocean''s Eleven, Troy, Inglourious Basterds and Moneyball. He won the Oscar for Best Supporting Actor for Once Upon a Time in Hollywood (2019). His production company Plan B has produced several Oscar winners, including 12 Years a Slave. In 2025 he starred in the racing film F1.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-75');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (76, 'Edward Norton', '1969-08-18', NULL, 'American actor, director and producer born in Boston and raised in Maryland. He studied history at Yale and acted in theatre in New York before his film debut. His very first film role, in Primal Fear (1996), earned him an Oscar nomination and a Golden Globe. He was nominated again for his role as a neo-Nazi in American History X (1998). He played the narrator in Fight Club and later appeared in 25th Hour, The Illusionist and Birdman. He is a regular in Wes Anderson films such as Moonrise Kingdom and The Grand Budapest Hotel. He also directed Motherless Brooklyn. In 2024 he played folk singer Pete Seeger in A Complete Unknown.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-76');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (77, 'Julia Roberts', '1967-10-28', NULL, 'American actress and producer born in Smyrna, Georgia. She moved to New York to work as a model and broke through with Mystic Pizza and Steel Magnolias. Pretty Woman (1990) made her one of the biggest stars in the world. In the 1990s she starred in hits such as The Pelican Brief, My Best Friend''s Wedding and Notting Hill. Her performance as the legal campaigner in Erin Brockovich (2000) won her the Oscar for Best Actress. She was the first actress to be paid 20 million dollars for a single film. She later appeared in Ocean''s Eleven, Eat Pray Love and August: Osage County. In recent years she has also worked in television, including Homecoming.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-77');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (78, 'Hugh Grant', '1960-09-09', NULL, 'British actor born in Hammersmith, London. He studied English literature at Oxford and first gained attention in Maurice (1987), which won him an acting award in Venice. Four Weddings and a Funeral (1994) made him a star and won him a BAFTA and a Golden Globe. He became the face of the British romantic comedy with Notting Hill, Bridget Jones''s Diary, About a Boy and Love Actually, in which he played the prime minister. Later in his career he reinvented himself in darker and funnier character roles. He was celebrated as the villain in Paddington 2 and also starred in A Very English Scandal, The Undoing, Wonka and Heretic.', 'male', 'British', 'https://i.pravatar.cc/400?u=person-78');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (80, 'Scarlett Johansson', '1984-11-22', NULL, 'American actress born in New York. She started acting as a child and had early roles in Manny and Lo and The Horse Whisperer. Ghost World (2001) and especially Lost in Translation (2003) made her a respected adult actress, and the latter won her a BAFTA. She went on to star in Girl with a Pearl Earring, Match Point and Vicky Cristina Barcelona. As Black Widow in the Marvel films she became one of the highest-grossing actresses in the world. She also voiced the AI in Her and starred in Under the Skin and Lucy. In 2019 she was nominated for two Oscars in the same year, for Marriage Story and Jojo Rabbit. In 2025 she made her directing debut.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-80');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (81, 'Natalie Portman', '1981-06-09', NULL, 'American actress, director and producer born in Jerusalem, who moved to the United States as a child. She made her film debut at 12 as Mathilda in Léon: The Professional (1994). She played Padmé Amidala in the Star Wars prequel trilogy and at the same time studied psychology at Harvard. Her role in Closer (2004) won her a Golden Globe. She won the Oscar for Best Actress for Black Swan (2010), in which she played a ballet dancer who slowly loses her grip on reality. She was nominated again for playing Jackie Kennedy in Jackie (2016). She has played Jane Foster in the Thor films and starred in May December (2023).', 'female', 'American', 'https://i.pravatar.cc/400?u=person-81');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (82, 'Jean Reno', '1948-07-30', NULL, 'French actor born in Casablanca, Morocco, to Spanish parents. He moved to France at 17 and trained as an actor in Paris. His career is closely linked with director Luc Besson, with whom he made Subway, The Big Blue and Nikita. His most famous role is the quiet hitman Léon in Léon: The Professional (1994). In France he starred in the hit comedy Les Visiteurs (1993). He became internationally known through Hollywood films such as Mission: Impossible, Ronin, Godzilla and The Da Vinci Code. He is known for playing tough but warm characters, often with a dry sense of humour, and he works in both French and English.', 'male', 'French', 'https://i.pravatar.cc/400?u=person-82');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (83, 'Audrey Tautou', '1976-08-09', NULL, 'French actress born in Beaumont, in central France. She studied acting at the Cours Florent in Paris. Her first leading role in Venus Beauty Institute (1999) won her the César award for most promising actress. Amélie (2001), in which she played a shy young woman who secretly improves the lives of the people around her, made her internationally famous. She worked with director Jean-Pierre Jeunet again in A Very Long Engagement. She played Sophie Neveu in The Da Vinci Code (2006) and the young Coco Chanel in Coco Before Chanel (2009). Later she starred in Mood Indigo. She is also a photographer and has exhibited her work.', 'female', 'French', 'https://i.pravatar.cc/400?u=person-83');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (84, 'Penélope Cruz', '1974-04-28', NULL, 'Spanish actress born in Alcobendas, near Madrid. She trained in ballet for many years before acting, and she debuted in Jamón, jamón (1992) opposite Javier Bardem. She has a long collaboration with Pedro Almodóvar in films such as Live Flesh, All About My Mother, Volver, Pain and Glory and Parallel Mothers. Her role in Volver won her Best Actress at Cannes and an Oscar nomination. She won the Oscar for Best Supporting Actress for Vicky Cristina Barcelona (2008), becoming the first Spanish actress to win an Oscar. In Hollywood she has appeared in Vanilla Sky, Pirates of the Caribbean and Ferrari. She is married to Javier Bardem.', 'female', 'Spanish', 'https://i.pravatar.cc/400?u=person-84');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (85, 'Javier Bardem', '1969-03-01', NULL, 'Spanish actor born in Las Palmas de Gran Canaria into a well-known acting family. His breakthrough came in Jamón, jamón (1992). His role as the Cuban poet in Before Night Falls (2000) made him the first Spanish actor nominated for an Oscar. He won the acting award in Venice for The Sea Inside (2004). As the cold killer Anton Chigurh in No Country for Old Men (2007) he won the Oscar for Best Supporting Actor, the first Spanish actor to do so. He also starred in Vicky Cristina Barcelona, Biutiful, Skyfall as the villain and Being the Ricardos. He plays Stilgar in Dune. He is married to Penélope Cruz.', 'male', 'Spanish', 'https://i.pravatar.cc/400?u=person-85');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (86, 'Kate Winslet', '1975-10-05', NULL, 'British actress born in Reading, England, into an acting family. She debuted at 17 in Peter Jackson''s Heavenly Creatures (1994). Sense and Sensibility (1995) won her a BAFTA and her first Oscar nomination. As Rose in Titanic (1997) she became a worldwide star. She went on to star in Eternal Sunshine of the Spotless Mind, Little Children and Revolutionary Road. She won the Oscar for Best Actress for The Reader (2008). On television she won Emmys for Mildred Pierce and Mare of Easttown. For Avatar: The Way of Water she trained to hold her breath for more than seven minutes. In 2025 she made her directing debut.', 'female', 'British', 'https://i.pravatar.cc/400?u=person-86');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (87, 'Ryan Gosling', '1980-11-12', NULL, 'Canadian actor and musician born in London, Ontario. As a child he was part of The Mickey Mouse Club on Disney Channel. His film breakthrough came with The Believer (2001) and the romantic drama The Notebook (2004). Half Nelson (2006) earned him his first Oscar nomination. He then starred in Blue Valentine, Crazy, Stupid, Love and Drive, directed by Nicolas Winding Refn. He learned to play the piano for La La Land (2016), which won him a Golden Globe. He also starred in Blade Runner 2049 and First Man. His comic role as Ken in Barbie (2023) earned him another Oscar nomination. He later starred in The Fall Guy and Project Hail Mary.', 'male', 'Canadian', 'https://i.pravatar.cc/400?u=person-87');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (88, 'Emma Stone', '1988-11-06', NULL, 'American actress and producer born in Scottsdale, Arizona. At 15 she convinced her parents to let her move to Los Angeles with a PowerPoint presentation. Her breakthrough came in Superbad (2007), followed by Zombieland and Easy A, which won her a Golden Globe nomination. She played Gwen Stacy in The Amazing Spider-Man and was nominated for an Oscar for Birdman. She won the Oscar for Best Actress for La La Land (2016). She has worked closely with director Yorgos Lanthimos on The Favourite, Poor Things, Kinds of Kindness and Bugonia. Poor Things (2023) won her a second Oscar. She also runs a production company with her husband.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-88');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (89, 'Christian Bale', '1974-01-30', NULL, 'British actor born in Haverfordwest, Wales, to English parents. At 13 he was cast by Steven Spielberg in Empire of the Sun (1987). As an adult he became known for extreme physical transformations. He played the killer Patrick Bateman in American Psycho (2000) and lost a huge amount of weight for The Machinist (2004). He played Batman in Christopher Nolan''s The Dark Knight trilogy and also starred in The Prestige. He won the Oscar for Best Supporting Actor for The Fighter (2010). He was nominated for American Hustle, The Big Short and Vice, in which he played Dick Cheney. He also starred in Ford v Ferrari.', 'male', 'British', 'https://i.pravatar.cc/400?u=person-89');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (90, 'Heath Ledger', '1979-04-04', '2008-01-22', 'Australian actor and director born in Perth, Western Australia. As a boy he was a junior chess champion, and he started acting on Australian television. He moved to the United States and became known in 10 Things I Hate About You (1999), The Patriot and A Knight''s Tale. His role as cowboy Ennis Del Mar in Brokeback Mountain (2005) earned him an Oscar nomination. His performance as the Joker in The Dark Knight (2008) is considered one of the greatest villain performances in film history. He died in New York in January 2008, at just 28, before the film was released. He was awarded a posthumous Oscar for Best Supporting Actor, which his family accepted on his behalf.', 'male', 'Australian', 'https://i.pravatar.cc/400?u=person-90');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (92, 'Cillian Murphy', '1976-05-25', NULL, 'Irish actor born in Douglas, Cork. He studied law at University College Cork and played in a rock band before turning to acting. He started on stage in the play Disco Pigs and broke through in films with 28 Days Later (2002). He has a long collaboration with Christopher Nolan, playing the Scarecrow in the Batman films and appearing in Inception and Dunkirk. He also starred in Breakfast on Pluto and The Wind That Shakes the Barley. As gang leader Thomas Shelby in the TV series Peaky Blinders he became a global star. For Oppenheimer (2023) he won the Oscar for Best Actor as the first Irish-born actor to win the category.', 'male', 'Irish', 'https://i.pravatar.cc/400?u=person-92');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (93, 'Harrison Ford', '1942-07-13', NULL, 'American actor born in Chicago. Before his breakthrough he worked as a carpenter in Los Angeles, and he got his first important role in George Lucas''s American Graffiti (1973). As Han Solo in Star Wars (1977) and Indiana Jones in Raiders of the Lost Ark (1981) he became one of the biggest film stars ever. He has played Indiana Jones in five films, most recently in 2023. He also played Rick Deckard in Blade Runner and returned in Blade Runner 2049. Other hits include Witness, which earned his only Oscar nomination, The Fugitive and Air Force One. In recent years he has starred in the TV series 1923 and Shrinking. He is a licensed pilot and an environmental activist.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-93');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (94, 'Jodie Foster', '1962-11-19', NULL, 'American actress, director and producer born in Los Angeles. She started acting at age three in commercials and was a child star in Disney films. At 14 she was nominated for an Oscar for Taxi Driver (1976). She took a break to study literature at Yale. She has won two Oscars for Best Actress: for The Accused (1988) and for playing FBI trainee Clarice Starling in The Silence of the Lambs (1991). She has also directed films such as Little Man Tate and Money Monster. Other roles include Contact, Panic Room and Nyad. In 2024 she won an Emmy for True Detective: Night Country. She speaks fluent French and dubs her own films in French.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-94');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (95, 'Anthony Hopkins', '1937-12-31', NULL, 'Welsh actor born in Port Talbot, Wales. He trained at RADA in London and was a protégé of Laurence Olivier at the National Theatre. His film career includes The Lion in Winter and The Elephant Man. As cannibal psychiatrist Hannibal Lecter in The Silence of the Lambs (1991) he won the Oscar for Best Actor with only around 16 minutes on screen. He went on to star in The Remains of the Day, Shadowlands, Nixon and Legends of the Fall, and he played Odin in the Thor films. For The Father (2020) he won a second Oscar at 83, becoming the oldest winner of an acting Oscar. He was knighted in 1993 and is also a painter and composer.', 'male', 'British', 'https://i.pravatar.cc/400?u=person-95');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (96, 'Uma Thurman', '1970-04-29', NULL, 'American actress and producer born in Boston. Her father is the Buddhist scholar Robert Thurman. She started as a model and got her first important film role in Dangerous Liaisons (1988). As Mia Wallace in Pulp Fiction (1994) she became an icon and received an Oscar nomination. She played The Bride in Kill Bill, a character she created together with Quentin Tarantino. Other films include Gattaca, Batman and Robin, The Producers and Lars von Trier''s Nymphomaniac. She won a Golden Globe for the TV film Hysterical Blindness. She is often called Tarantino''s muse. Her daughter Maya Hawke is also an actress.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-96');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (97, 'Samuel L. Jackson', '1948-12-21', NULL, 'American actor and producer born in Washington, D.C., and raised by his grandparents in Chattanooga, Tennessee. He studied at Morehouse College and acted on stage for many years before his film breakthrough. He worked with Spike Lee on Do the Right Thing and Jungle Fever. As the hitman Jules in Pulp Fiction (1994) he became famous and received an Oscar nomination. He has made several films with Quentin Tarantino, including Jackie Brown and Django Unchained. He played Mace Windu in Star Wars and Nick Fury in the Marvel films. He is one of the highest-grossing actors of all time and received an honorary Oscar in 2022.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-97');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (98, 'John Travolta', '1954-02-18', NULL, 'American actor, dancer and singer born in Englewood, New Jersey. He left school at 16 to pursue acting and became known on the TV sitcom Welcome Back, Kotter. Saturday Night Fever (1977), in which he played a disco-dancing young man, earned him an Oscar nomination. Grease (1978) with Olivia Newton-John became one of the most successful musicals ever. After a career dip in the 1980s, Pulp Fiction (1994) gave him a huge comeback and a second Oscar nomination. He later starred in Get Shorty, Face/Off and Hairspray. He also played lawyer Robert Shapiro in American Crime Story. He is an experienced pilot.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-98');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (99, 'Bill Murray', '1950-09-21', NULL, 'American actor and comedian born in Wilmette, Illinois. He trained in improvisation at The Second City in Chicago and became famous on Saturday Night Live in the late 1970s. In comedies such as Meatballs, Caddyshack and Stripes he developed his laid-back, dry style. As Peter Venkman in Ghostbusters (1984) he became a star, and Groundhog Day (1993) is one of his most loved films. Later he became a regular in Wes Anderson films such as Rushmore, The Royal Tenenbaums and The Grand Budapest Hotel. Lost in Translation (2003) earned him an Oscar nomination. He is famous for working without a traditional agent and for appearing in unexpected places.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-99');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (100, 'Nikolaj Lie Kaas', '1973-05-22', NULL, 'Danish actor born in Copenhagen, the son of actor Preben Kaas and actress Anne Mari Lie. He debuted as a teenager in The Boys from St. Petri (1991) and later graduated from the Danish National School of Performing Arts. He became known in Lars von Trier''s Dogme film The Idiots (1998). He is a regular in Anders Thomas Jensen''s films, including Flickering Lights, Adam''s Apples, Men and Chicken, Riders of Justice and The Last Viking. He also starred in Susanne Bier''s Open Hearts and Brothers. Internationally he played the assassin in Angels and Demons (2009). He is well known as detective Carl Mørck in the first four Department Q films.', 'male', 'Danish', 'https://i.pravatar.cc/400?u=person-100');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (172, 'Helene Reingaard Neumann', NULL, NULL, 'Danish actress. In Another Round she plays Amalie, Nikolajs wife.', 'female', 'Danish', 'https://i.pravatar.cc/400?u=person-172');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (164, 'Anthony Dod Mantle', '1955-10-14', NULL, 'British cinematographer born in Oxford who has worked in Denmark for many years. He shot several Dogme films, including The Celebration, and won the Oscar for Slumdog Millionaire.', 'male', 'British', 'https://i.pravatar.cc/400?u=person-164');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (165, 'Valdís Óskarsdóttir', NULL, NULL, 'Icelandic film editor. She edited The Celebration and won a BAFTA for Eternal Sunshine of the Spotless Mind.', 'female', 'Icelandic', 'https://i.pravatar.cc/400?u=person-165');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (166, 'Charlotte Bruus Christensen', NULL, NULL, 'Danish cinematographer who has shot The Hunt as well as American films such as Fences and A Quiet Place.', 'female', 'Danish', 'https://i.pravatar.cc/400?u=person-166');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (167, 'Lasse Fogelstrøm', NULL, NULL, 'Danish actor. In The Hunt he plays Marcus, the son of Lucas.', 'male', 'Danish', 'https://i.pravatar.cc/400?u=person-167');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (168, 'Tom Ackerley', NULL, NULL, 'British producer who co-founded the production company LuckyChap Entertainment with Margot Robbie. He produced Barbie.', 'male', 'British', 'https://i.pravatar.cc/400?u=person-168');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (169, 'Kingsley Ben-Adir', '1986-02-28', NULL, 'British actor born in London. He played Malcolm X in One Night in Miami and Bob Marley in Bob Marley: One Love. In Barbie he plays one of the Kens.', 'male', 'British', 'https://i.pravatar.cc/400?u=person-169');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (170, 'Maria Bonnevie', NULL, NULL, 'Norwegian-Swedish actress. In Another Round she plays Anika, Martins wife.', 'female', 'Norwegian', 'https://i.pravatar.cc/400?u=person-170');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (171, 'Hari Nef', '1992-10-21', NULL, 'American actress and model born in Philadelphia, Pennsylvania. She is known from the series Transparent and plays Doctor Barbie in Barbie.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-171');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (173, 'Anne Louise Hassing', NULL, NULL, 'Danish actress who became known in the Dogme film The Idiots. In The Hunt she plays Agnes, Klaras mother.', 'female', 'Danish', 'https://i.pravatar.cc/400?u=person-173');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (174, 'Rodrigo Prieto', '1965-11-23', NULL, 'Mexican cinematographer born in Mexico City. He has shot films such as Brokeback Mountain, The Wolf of Wall Street and Killers of the Flower Moon. He was director of photography on Barbie.', 'male', 'Mexican', 'https://i.pravatar.cc/400?u=person-174');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (175, 'Rhea Perlman', '1948-03-31', NULL, 'American actress born in Brooklyn, New York, best known as the waitress Carla in the sitcom Cheers. In Barbie she plays Ruth Handler, the real woman who created the Barbie doll.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-175');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (176, 'Kate McKinnon', '1984-01-06', NULL, 'American comedian and actress born in Sea Cliff, New York. She was a cast member on Saturday Night Live for ten years and won two Emmys there. In Barbie she plays Weird Barbie.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-176');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (177, 'Klaus Bondam', NULL, NULL, 'Danish actor and former politician. In The Celebration he plays the toastmaster who tries to keep the party going.', 'male', 'Danish', 'https://i.pravatar.cc/400?u=person-177');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (178, 'Emma Mackey', '1996-01-04', NULL, 'British-French actress born in Le Mans, France. She became known as Maeve in the Netflix series Sex Education. In Barbie she plays Physicist Barbie.', 'female', 'British', 'https://i.pravatar.cc/400?u=person-178');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (179, 'Katie Spencer', NULL, NULL, 'British set decorator who has worked with production designer Sarah Greenwood for many years. She decorated the sets of Barbie.', 'female', 'British', 'https://i.pravatar.cc/400?u=person-179');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (180, 'Gbatokai Dakinah', NULL, NULL, 'Danish actor and musician. In The Celebration he plays Gbatokai, Helenes boyfriend.', 'male', 'Danish', 'https://i.pravatar.cc/400?u=person-180');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (113, 'Emma Watson', '1990-04-15', NULL, 'British actress born in Paris and raised in Oxfordshire. She became world famous as Hermione Granger in the Harry Potter films. In Little Women she plays Meg, the oldest March sister.', 'female', 'British', 'https://i.pravatar.cc/400?u=person-113');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (104, 'Laurie Metcalf', '1955-06-16', NULL, 'American actress born in Carbondale, Illinois, and an early member of the Steppenwolf Theatre Company in Chicago. She is known as Jackie on the sitcom Roseanne. Her role as the mother Marion in Lady Bird earned her an Oscar nomination, and she has won Tony Awards on Broadway.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-104');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (105, 'Tracy Letts', '1965-07-04', NULL, 'American playwright and actor born in Tulsa, Oklahoma. He won the Pulitzer Prize for Drama for his play August: Osage County. As an actor he played the gentle father Larry in Lady Bird and the publisher Mr. Dashwood in Little Women.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-105');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (114, 'Florence Pugh', '1996-01-03', NULL, 'British actress born in Oxford. She broke through in Lady Macbeth (2016) and Midsommar (2019). Her role as Amy March in Little Women earned her an Oscar nomination.', 'female', 'British', 'https://i.pravatar.cc/400?u=person-114');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (106, 'Lucas Hedges', '1996-12-12', NULL, 'American actor born in Brooklyn, New York. He received an Oscar nomination for Manchester by the Sea (2016). In Lady Bird he plays Danny, the theatre boy who becomes Christine''s first boyfriend.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-106');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (107, 'Timothée Chalamet', '1995-12-27', NULL, 'American actor born in Manhattan, New York. His breakthrough came with Call Me by Your Name (2017), which earned him an Oscar nomination. He plays Kyle in Lady Bird and Laurie in Little Women, and later starred as Paul Atreides in Dune.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-107');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (108, 'Beanie Feldstein', '1993-06-24', NULL, 'American actress born in Los Angeles. She plays Julie, Christine''s loyal best friend, in Lady Bird, and later starred in Booksmart (2019).', 'female', 'American', 'https://i.pravatar.cc/400?u=person-108');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (109, 'Lois Smith', '1930-11-03', NULL, 'American actress born in Topeka, Kansas. She made her film debut opposite James Dean in East of Eden (1955) and has worked on stage and screen for more than sixty years. In Lady Bird she plays Sister Sarah Joan.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-109');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (115, 'Eliza Scanlen', '1999-01-06', NULL, 'Australian actress born in Sydney. She became known in the HBO series Sharp Objects and plays Beth, the shy and musical March sister, in Little Women.', 'female', 'Australian', 'https://i.pravatar.cc/400?u=person-115');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (110, 'Stephen McKinley Henderson', '1949-08-31', NULL, 'American stage and screen actor born in Kansas City, Missouri. He is known for his work in August Wilson plays and the film Fences (2016). In Lady Bird he plays Father Leviatch, the drama teacher.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-110');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (111, 'Odeya Rush', '1997-05-12', NULL, 'Actress born in Haifa, Israel, who moved to the United States as a child. She is known from Goosebumps (2015) and plays Jenna, the popular girl, in Lady Bird.', 'female', 'Israeli', 'https://i.pravatar.cc/400?u=person-111');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (103, 'Saoirse Ronan', '1994-04-12', NULL, 'Irish-American actress born in the Bronx, New York, and raised in Ireland. She broke through as a child in Atonement (2007) and has been nominated for four Oscars, for Atonement, Brooklyn, Lady Bird and Little Women. She has worked with Greta Gerwig twice, as Christine in Lady Bird and as Jo March in Little Women.', 'female', 'Irish', 'https://i.pravatar.cc/400?u=person-103');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (112, 'Kathryn Newton', '1997-02-08', NULL, 'American actress born in Orlando, Florida. She is known from Big Little Lies and Three Billboards Outside Ebbing, Missouri, and plays Darlene in Lady Bird.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-112');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (116, 'Laura Dern', '1967-02-10', NULL, 'American actress born in Los Angeles, daughter of actors Bruce Dern and Diane Ladd. She is known from Blue Velvet and Jurassic Park and won an Oscar for Marriage Story (2019). In Little Women she plays Marmee, the mother of the March sisters.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-116');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (117, 'Bob Odenkirk', '1962-10-22', NULL, 'American actor, comedian and writer born in Berwyn, Illinois. He is best known as Saul Goodman in Breaking Bad and Better Call Saul. In Little Women he plays Father March.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-117');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (181, 'Kasper Dissing', NULL, NULL, 'Danish film producer. He produced Another Round.', 'male', 'Danish', 'https://i.pravatar.cc/400?u=person-181');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (118, 'James Norton', '1985-07-18', NULL, 'British actor born in London. He is known from the TV series Happy Valley and Grantchester. In Little Women he plays John Brooke, who marries Meg.', 'male', 'British', 'https://i.pravatar.cc/400?u=person-118');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (119, 'Louis Garrel', '1983-06-14', NULL, 'French actor and director born in Paris, son of director Philippe Garrel. He broke through in The Dreamers (2003). In Little Women he plays Friedrich Bhaer, the professor Jo meets in New York.', 'male', 'French', 'https://i.pravatar.cc/400?u=person-119');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (120, 'Chris Cooper', '1951-07-09', NULL, 'American actor born in Kansas City, Missouri. He won the Oscar for Best Supporting Actor for Adaptation (2002) and is also known from American Beauty. In Little Women he plays Mr. Laurence, the March family''s wealthy neighbour.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-120');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (121, 'Scott Rudin', '1958-07-14', NULL, 'American film and theatre producer. His films include No Country for Old Men, which won the Oscar for Best Picture, and The Social Network. He produced Lady Bird.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-121');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (122, 'Eli Bush', NULL, NULL, 'American film producer who produced Lady Bird together with Scott Rudin and Evelyn O''Neill.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-122');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (123, 'Evelyn O''Neill', NULL, NULL, 'American film producer who produced Lady Bird.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-123');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (124, 'Sam Levy', NULL, NULL, 'American cinematographer who has shot several films for Greta Gerwig and Noah Baumbach, including Frances Ha and Lady Bird.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-124');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (125, 'Nick Houy', NULL, NULL, 'American film editor who has edited Greta Gerwig''s films Lady Bird, Little Women and Barbie. He was nominated for an Oscar for Little Women.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-125');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (126, 'Chris Jones', NULL, NULL, 'American production designer who designed the look of Lady Bird.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-126');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (127, 'April Napier', NULL, NULL, 'American costume designer who designed the costumes for Lady Bird.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-127');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (128, 'Allison Jones', NULL, NULL, 'American casting director known for comedies and TV series such as Freaks and Geeks, Superbad and The Office. She cast Lady Bird.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-128');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (129, 'Amy Pascal', '1958-03-25', NULL, 'American film producer and former chairman of Sony Pictures. Through her company Pascal Pictures she produced Little Women and the recent Spider-Man films.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-129');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (130, 'Denise Di Novi', NULL, NULL, 'American film producer known for her collaborations with Tim Burton, such as Edward Scissorhands and Batman Returns. She produced Little Women.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-130');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (131, 'Robin Swicord', NULL, NULL, 'American screenwriter and producer. She wrote the screenplay for the 1994 version of Little Women and was a producer on the 2019 version.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-131');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (132, 'Yorick Le Saux', NULL, NULL, 'French cinematographer who has shot films such as Swimming Pool and Only Lovers Left Alive. He was director of photography on Little Women.', 'male', 'French', 'https://i.pravatar.cc/400?u=person-132');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (133, 'Jess Gonchor', NULL, NULL, 'American production designer known for his many films with the Coen brothers. He was nominated for an Oscar for the production design of Little Women.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-133');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (134, 'Claire Kaufman', NULL, NULL, 'American set decorator who was nominated for an Oscar together with Jess Gonchor for Little Women.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-134');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (135, 'Jacqueline Durran', NULL, NULL, 'British costume designer who has won two Oscars, for Anna Karenina and Little Women.', 'female', 'British', 'https://i.pravatar.cc/400?u=person-135');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (136, 'Francine Maisler', NULL, NULL, 'American casting director known for films such as The Revenant and Dune. She cast Little Women.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-136');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (182, 'Michael Cera', '1988-06-07', NULL, 'Canadian actor born in Brampton, Ontario. He is known from Arrested Development, Superbad and Juno. In Barbie he plays Allan, Kens friend.', 'male', 'Canadian', 'https://i.pravatar.cc/400?u=person-182');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (183, 'Annika Wedderkopp', NULL, NULL, 'Danish actress who played the little girl Klara in The Hunt as a child.', 'female', 'Danish', 'https://i.pravatar.cc/400?u=person-183');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (184, 'Janus Billeskov Jansen', NULL, NULL, 'Danish film editor with a long career, including Pelle the Conqueror. He edited The Hunt and Another Round.', 'male', 'Danish', 'https://i.pravatar.cc/400?u=person-184');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (185, 'Susse Wold', '1938-08-22', NULL, 'Danish actress born in Copenhagen, who has worked on stage and screen since the 1950s. She plays the kindergarten head Grethe in The Hunt and the headmaster in Another Round.', 'female', 'Danish', 'https://i.pravatar.cc/400?u=person-185');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (186, 'Will Ferrell', '1967-07-16', NULL, 'American comedian and actor born in Irvine, California. He became famous on Saturday Night Live and starred in comedies such as Elf and Anchorman. In Barbie he plays the CEO of Mattel.', 'male', 'American', 'https://i.pravatar.cc/400?u=person-186');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (187, 'Ulrich Thomsen', '1963-12-06', NULL, 'Danish actor born in Odense. His role as Christian in The Celebration made him known internationally. He has also starred in Adams Apples and in the American TV series Banshee.', 'male', 'Danish', 'https://i.pravatar.cc/400?u=person-187');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (188, 'Robbie Brenner', NULL, NULL, 'American film producer and head of Mattel Films. She was previously a producer on Dallas Buyers Club. She produced Barbie.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-188');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (189, 'Ivana Primorac', NULL, NULL, 'Makeup and hair designer known for her work on Atonement and The Whale. She designed the makeup for Barbie.', 'female', 'British', 'https://i.pravatar.cc/400?u=person-189');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (190, 'Lars Ranthe', NULL, NULL, 'Danish actor known from many Danish films and TV series. He plays Bruun in The Hunt and the music teacher Peter in Another Round.', 'male', 'Danish', 'https://i.pravatar.cc/400?u=person-190');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (191, 'Birthe Neumann', NULL, NULL, 'Danish stage and film actress. In The Celebration she plays Else, the mother of the family.', 'female', 'Danish', 'https://i.pravatar.cc/400?u=person-191');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (192, 'Morten Kaufmann', NULL, NULL, 'Danish film producer who has worked with Thomas Vinterberg on several films. He produced The Hunt.', 'male', 'Danish', 'https://i.pravatar.cc/400?u=person-192');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (193, 'Ariana Greenblatt', '2007-08-27', NULL, 'American actress born in New York. She played young Gamora in Avengers: Infinity War and plays Sasha, Glorias teenage daughter, in Barbie.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-193');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (194, 'Issa Rae', '1985-01-12', NULL, 'American actress, writer and producer born in Los Angeles. She created and starred in the HBO series Insecure. In Barbie she plays President Barbie.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-194');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (195, 'Magnus Millang', NULL, NULL, 'Danish actor and comedian. In Another Round he plays Nikolaj, the psychology teacher who brings up the theory about alcohol.', 'male', 'Danish', 'https://i.pravatar.cc/400?u=person-195');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (196, 'David Heyman', '1961-07-26', NULL, 'British film producer born in London. He produced all eight Harry Potter films through his company Heyday Films, as well as the Paddington films. He produced Barbie.', 'male', 'British', 'https://i.pravatar.cc/400?u=person-196');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (197, 'Sisse Graum Jørgensen', NULL, NULL, 'Danish film producer at Zentropa. She produced The Hunt and Another Round.', 'female', 'Danish', 'https://i.pravatar.cc/400?u=person-197');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (198, 'Alexandra Rapaport', NULL, NULL, 'Swedish actress. In The Hunt she plays Nadja, Lucas girlfriend.', 'female', 'Swedish', 'https://i.pravatar.cc/400?u=person-198');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (199, 'Trine Dyrholm', '1972-04-15', NULL, 'Danish actress and singer born in Odense. She is one of the most awarded actresses in Denmark and starred in In a Better World and Queen of Hearts. In The Celebration she plays the maid Pia.', 'female', 'Danish', 'https://i.pravatar.cc/400?u=person-199');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (200, 'Sturla Brandth Grøvlen', NULL, NULL, 'Norwegian cinematographer known for the one-take film Victoria (2015). He was director of photography on Another Round.', 'male', 'Norwegian', 'https://i.pravatar.cc/400?u=person-200');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (201, 'Sarah Greenwood', NULL, NULL, 'British production designer known for Pride and Prejudice, Atonement and Anna Karenina. She designed the pink Barbieland for Barbie and has been nominated for several Oscars.', 'female', 'British', 'https://i.pravatar.cc/400?u=person-201');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (202, 'Paprika Steen', '1964-11-03', NULL, 'Danish actress and director born in Frederiksberg. She acted in the Dogme films The Idiots and The Celebration, where she plays the sister Helene, and has directed films herself.', 'female', 'Danish', 'https://i.pravatar.cc/400?u=person-202');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (203, 'America Ferrera', '1984-04-18', NULL, 'American actress born in Los Angeles to Honduran parents. She broke through in Real Women Have Curves (2002) and won an Emmy for Ugly Betty. In Barbie she plays Gloria, whose monologue about being a woman became one of the most quoted scenes of the film.', 'female', 'American', 'https://i.pravatar.cc/400?u=person-203');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (204, 'Helen Mirren', '1945-07-26', NULL, 'British actress born in London. She won the Oscar for Best Actress for The Queen (2006) and is known from the TV series Prime Suspect. She is the narrator of Barbie.', 'female', 'British', 'https://i.pravatar.cc/400?u=person-204');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (137, 'Dana Whitcomb', '1975-03-14', NULL, 'American line producer from Chicago, Illinois. She started out as a production coordinator on independent films and now manages budgets and schedules on mid-size productions. On Lady Bird and Little Women she handled the day-to-day running of the shoot.', 'female', 'American', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (138, 'Marcus Bellamy', '1978-09-02', NULL, 'American first assistant director born in Baltimore, Maryland. He has more than twenty years of experience running film sets and planning shooting schedules. He is known for keeping large productions on time without rushing the actors.', 'male', 'American', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (139, 'Teresa Lindqvist', '1981-01-20', NULL, 'American location manager with Swedish roots, based in Los Angeles. She scouts and secures filming locations and works with local authorities and property owners. For Little Women she helped find the historic houses in Massachusetts.', 'female', 'American', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (140, 'Owen Castellano', '1996-06-11', NULL, 'American production assistant from Sacramento, California. He studied film at a community college and got his first set job on Lady Bird, which was shot partly in his home town.', 'male', 'American', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (141, 'Hector Valdivia', '1972-11-30', NULL, 'Mexican camera operator born in Guadalajara. He moved to the United States in the 1990s and has worked as an operator on features, commercials and music videos. He is known for his steady handheld work.', 'male', 'Mexican', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (142, 'Priya Raman', '1984-04-08', NULL, 'American first assistant camera born in New Jersey. She is responsible for keeping the image in focus and for the camera equipment on set. She has worked her way up from camera trainee over fifteen years.', 'female', 'American', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (143, 'Jonah Kessler', '1990-12-17', NULL, 'American second assistant camera from Portland, Oregon. He handles the clapperboard, camera reports and lens changes. He also shoots his own short films.', 'male', 'American', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (144, 'Wei Lin Tan', '1987-07-25', NULL, 'American digital imaging technician born in San Francisco. She manages the digital camera files on set, checks exposure and colour and makes sure all footage is backed up safely.', 'female', 'American', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (145, 'Nora Ashby', '1979-02-14', NULL, 'British stills photographer born in Bristol. She takes the official set photographs used for posters and press. Her black and white behind-the-scenes photos have been shown in several exhibitions.', 'female', 'British', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (146, 'Frank Delgado', '1969-08-19', NULL, 'American gaffer born in Albuquerque, New Mexico. As head of the electrical department he designs and builds the lighting together with the director of photography. He has lit films and TV series for more than twenty-five years.', 'male', 'American', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (205, 'Bjarne Henriksen', NULL, NULL, 'Danish actor known as the father Theis Birk Larsen in the TV series The Killing. In The Celebration he plays the chef Kim.', 'male', 'Danish', 'https://i.pravatar.cc/400?u=person-205');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (206, 'Anne Østerud', NULL, NULL, 'Norwegian film editor. She edited The Hunt together with Janus Billeskov Jansen.', 'female', 'Norwegian', 'https://i.pravatar.cc/400?u=person-206');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (207, 'Birgitte Hald', NULL, NULL, 'Danish film producer at Nimbus Film. She produced The Celebration.', 'female', 'Danish', 'https://i.pravatar.cc/400?u=person-207');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (208, 'Simu Liu', '1989-04-19', NULL, 'Canadian actor born in Harbin, China, who moved to Canada as a child. He is known from the series Kims Convenience and as the title hero in Shang-Chi. In Barbie he plays one of the Kens.', 'male', 'Canadian', 'https://i.pravatar.cc/400?u=person-208');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (209, 'Henning Moritzen', '1928-06-05', '2012-11-11', 'Danish actor who spent most of his career at the Royal Danish Theatre in Copenhagen. Late in life he played the father Helge in The Celebration, one of his best known film roles.', 'male', 'Danish', 'https://i.pravatar.cc/400?u=person-209');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (210, 'Ditte Havmand', '1974-05-09', NULL, 'Danish production designer from Aarhus. She has designed sets for Danish films and TV series for more than twenty years and prefers real locations to studio sets.', 'female', 'Danish', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (211, 'Jesper Brix Holm', '1977-01-30', NULL, 'Danish set decorator from Roskilde. He sources furniture and props for Danish period and contemporary films and has a background as a carpenter.', 'male', 'Danish', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (212, 'Søren Viuff', '1970-02-13', NULL, 'Danish casting director from Odense. He is known for finding non-professional child actors for Danish films.', 'male', 'Danish', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (213, 'Ane Kjærsgaard', '1979-10-21', NULL, 'Danish costume designer born in Copenhagen. She trained at the Danish Design School and works mostly on contemporary Danish drama.', 'female', 'Danish', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (147, 'Tyler Brandt', '1988-05-03', NULL, 'American electrician from Denver, Colorado. He rigs lights, cables and power on set as part of the electrical team. Before working in film he trained as a construction electrician.', 'male', 'American', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (148, 'Ray Mulcahy', '1966-10-09', NULL, 'Irish key grip born in Cork who has worked in the American film industry since the 1990s. He leads the grip department, which builds rigs and supports for cameras and lights.', 'male', 'Irish', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (149, 'Luis Ortega Ruiz', '1974-03-27', NULL, 'Spanish dolly grip born in Seville. He pushes and steers the camera dolly during tracking shots and is known for very smooth, precise camera moves.', 'male', 'Spanish', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (150, 'Helen Strand', '1970-12-01', NULL, 'American production sound mixer from Minneapolis, Minnesota. She records dialogue and sound on set and has a background in radio drama. She is known for capturing clean dialogue in difficult period locations.', 'female', 'American', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (151, 'Caleb Moreno', '1989-09-22', NULL, 'American boom operator from Austin, Texas. He holds the boom microphone close to the actors while staying out of the frame. He previously worked as a live sound technician for concerts.', 'male', 'American', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (152, 'Ingrid Falk', '1977-06-30', NULL, 'Swedish art director born in Gothenburg who has worked in the United States since 2005. She manages the art department and turns the production designers ideas into drawings and built sets.', 'female', 'Swedish', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (153, 'Walter Pruitt', '1963-04-12', NULL, 'American prop master born in Savannah, Georgia. He finds, builds and looks after every object the actors handle on screen. He is especially known for historically accurate props for period films.', 'male', 'American', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (154, 'Megan Corliss', '1980-10-05', NULL, 'American set decorator from Davis, California. She dresses the sets with furniture, curtains and everyday objects so that rooms feel lived in. On Lady Bird she helped recreate a Sacramento home from the early 2000s.', 'female', 'American', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (155, 'Simone Achebe', '1983-08-16', NULL, 'British makeup artist born in London to a Nigerian-British family. She trained in theatre makeup before moving into film and works with both natural and period looks.', 'female', 'British', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (156, 'Carla Benedetti', '1976-01-29', NULL, 'Italian hair stylist born in Milan. She has worked in fashion and film and is known for historical hairstyles. For Little Women she created hairstyles inspired by the 1860s.', 'female', 'Italian', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (157, 'Judith Kearney', '1968-07-07', NULL, 'American script supervisor born in Boston, Massachusetts. She keeps track of continuity, notes every take and makes sure scenes shot on different days match when they are edited together.', 'female', 'American', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (159, 'Benny Alvarez', '1985-11-11', NULL, 'American craft services manager from Los Angeles. He runs the snack and drinks table on set and keeps cast and crew going through long shooting days. He trained as a chef before working in film.', 'male', 'American', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (160, 'Mikael Sundberg', '1979-05-23', NULL, 'Danish colorist born in Aarhus who works in New York. He grades the finished film and adjusts colour and contrast to create the final look together with the director and cinematographer.', 'male', 'Danish', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (161, 'Ada Whitfield', '1982-03-03', NULL, 'American sound designer born in Seattle, Washington. She creates and edits sound effects and atmospheres in post-production. She has a background in music production.', 'female', 'American', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (162, 'Kenji Morales', '1980-09-14', NULL, 'American VFX supervisor born in San Diego to a Japanese mother and Mexican father. He oversees the visual effects, which on period dramas are often invisible work such as removing modern buildings and cars from shots.', 'male', 'American', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (163, 'Lauren Pike', '1986-12-02', NULL, 'American intimacy coordinator from Chicago, Illinois. She has a background as a dancer and works with actors and directors to plan intimate scenes safely and respectfully.', 'female', 'American', NULL);
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (4, 'Thomas Vinterberg', '1969-05-19', NULL, 'Danish director born in Frederiksberg, who grew up in a commune, an experience he later used in the film The Commune (2016). He graduated from the National Film School of Denmark in 1993. In 1995 he founded the Dogme 95 movement together with Lars von Trier, a set of rules demanding handheld cameras, natural light and no artificial effects. His film The Celebration (Festen, 1998) was the first Dogme film and won the Jury Prize at Cannes. He later directed The Hunt (2012) and Far from the Madding Crowd (2015). Another Round (2020), starring Mads Mikkelsen, won the Oscar for Best International Feature. His films often explore family, guilt and group dynamics.', 'male', 'Danish', 'https://i.pravatar.cc/400?u=person-4');
INSERT INTO public.persons OVERRIDING SYSTEM VALUE VALUES (216, 'Lady Diana', '1985-06-15', NULL, 'British actress, director and producer born in Brighton. She began her career on stage at the Brighton Little Theatre before moving into film in her mid-twenties. After a string of supporting roles she stepped behind the camera with her debut feature, and she now divides her time between acting, directing and producing independent Nordic and British productions.', 'Female', 'British', NULL);


--
-- TOC entry 3861 (class 0 OID 17106)
-- Dependencies: 226
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (1, 'director');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (2, 'producer');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (3, 'line producer');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (4, 'first assistant director');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (5, 'location manager');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (6, 'production assistant');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (7, 'director of photography');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (8, 'camera operator');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (9, '1st ac');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (10, '2nd ac');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (11, 'digital imaging technician');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (12, 'stills photographer');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (13, 'gaffer');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (14, 'electrician');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (15, 'key grip');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (16, 'dolly grip');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (17, 'production sound mixer');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (18, 'boom operator');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (19, 'production designer');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (20, 'art director');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (21, 'prop master');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (22, 'set decorator');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (23, 'costume designer');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (24, 'makeup artist');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (25, 'hair stylist');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (26, 'script supervisor');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (27, 'casting director');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (28, 'stunt coordinator');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (29, 'craft services');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (30, 'editor');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (31, 'colorist');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (32, 'sound designer');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (33, 'vfx supervisor');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (34, 'actor');
INSERT INTO public.roles OVERRIDING SYSTEM VALUE VALUES (35, 'intimacy coordinator');


--
-- TOC entry 3868 (class 0 OID 0)
-- Dependencies: 220
-- Name: Genre_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Genre_id_seq"', 33, true);


--
-- TOC entry 3869 (class 0 OID 0)
-- Dependencies: 222
-- Name: Movies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Movies_id_seq"', 113, true);


--
-- TOC entry 3870 (class 0 OID 0)
-- Dependencies: 224
-- Name: Persons_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Persons_id_seq"', 216, true);


--
-- TOC entry 3871 (class 0 OID 0)
-- Dependencies: 227
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.roles_id_seq', 35, true);


--
-- TOC entry 3690 (class 2606 OID 17113)
-- Name: genres Genre_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genres
    ADD CONSTRAINT "Genre_pkey" PRIMARY KEY (id);


--
-- TOC entry 3696 (class 2606 OID 17115)
-- Name: persons Persons_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.persons
    ADD CONSTRAINT "Persons_pkey" PRIMARY KEY (id);


--
-- TOC entry 3698 (class 2606 OID 17117)
-- Name: cast_crew cast_crew_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cast_crew
    ADD CONSTRAINT cast_crew_pkey PRIMARY KEY (movie_id, person_id, role_id);


--
-- TOC entry 3692 (class 2606 OID 17119)
-- Name: genres genre_name_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genres
    ADD CONSTRAINT genre_name_unique UNIQUE (name);


--
-- TOC entry 3694 (class 2606 OID 17121)
-- Name: movies movies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.movies
    ADD CONSTRAINT movies_pkey PRIMARY KEY (id);


--
-- TOC entry 3700 (class 2606 OID 17123)
-- Name: roles roles_name_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_name_unique UNIQUE (name);


--
-- TOC entry 3702 (class 2606 OID 17125)
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id);


--
-- TOC entry 3704 (class 2606 OID 17126)
-- Name: cast_crew cast_crew_movie_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cast_crew
    ADD CONSTRAINT cast_crew_movie_fk FOREIGN KEY (movie_id) REFERENCES public.movies(id) ON DELETE CASCADE NOT VALID;


--
-- TOC entry 3705 (class 2606 OID 17131)
-- Name: cast_crew cast_crew_person_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cast_crew
    ADD CONSTRAINT cast_crew_person_fk FOREIGN KEY (person_id) REFERENCES public.persons(id) NOT VALID;


--
-- TOC entry 3706 (class 2606 OID 17136)
-- Name: cast_crew cast_crew_role_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cast_crew
    ADD CONSTRAINT cast_crew_role_fk FOREIGN KEY (role_id) REFERENCES public.roles(id) NOT VALID;


--
-- TOC entry 3703 (class 2606 OID 17141)
-- Name: movies movies_genre_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.movies
    ADD CONSTRAINT movies_genre_fk FOREIGN KEY (genre_id) REFERENCES public.genres(id) NOT VALID;


-- Completed on 2026-12-22 11:24:29 +0530

--
-- PostgreSQL database dump complete
--

\unrestrict 9Rm9m9EEjdoC2p6UpsDC5nsMG3B55ZoCF1liltmnjP3lbfqkcTlybgL7WPbepub

