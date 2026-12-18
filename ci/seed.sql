--
-- PostgreSQL database dump
--

\restrict r3xEy7U5YK6UmuwChdm29LLHGAHjxgbcadEn35conL4aPkSh52RUXrHdCg80tHF

-- Dumped from database version 17.12
-- Dumped by pg_dump version 17.12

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
-- Name: machines; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.machines (
    id integer NOT NULL,
    nom character varying(50) NOT NULL,
    ram_mo integer NOT NULL
);


--
-- Name: tabledetest_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.tabledetest_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tabledetest_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.tabledetest_id_seq OWNED BY public.machines.id;


--
-- Name: machines id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.machines ALTER COLUMN id SET DEFAULT nextval('public.tabledetest_id_seq'::regclass);


--
-- Data for Name: machines; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.machines (id, nom, ram_mo) FROM stdin;
1	debian-lab	2048
2	ubuntu-lab	3072
3	kali-lab	4096
\.


--
-- Name: tabledetest_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.tabledetest_id_seq', 3, true);


--
-- Name: machines tabledetest_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.machines
    ADD CONSTRAINT tabledetest_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict r3xEy7U5YK6UmuwChdm29LLHGAHjxgbcadEn35conL4aPkSh52RUXrHdCg80tHF

CREATE ROLE api_ro LOGIN PASSWORD 'ci';
GRANT CONNECT ON DATABASE test TO api_ro;
GRANT USAGE ON SCHEMA public TO api_ro;
GRANT SELECT ON public.machines TO api_ro;
