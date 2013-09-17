--
-- PostgreSQL database dump
--

-- Dumped from database version 9.1.5
-- Dumped by pg_dump version 9.1.4
-- Started on 2013-01-08 09:32:18 CET

SET statement_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SET check_function_bodies = false;
SET client_min_messages = warning;

--
-- TOC entry 2157 (class 1262 OID 46157)
-- Name: imdbobda; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE imdbobda WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'en_US.UTF-8' LC_CTYPE = 'en_US.UTF-8';


ALTER DATABASE imdbobda OWNER TO postgres;

\connect imdbobda

SET statement_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SET check_function_bodies = false;
SET client_min_messages = warning;

--
-- TOC entry 203 (class 3079 OID 11679)
-- Name: plpgsql; Type: EXTENSION; Schema: -; Owner: 
--

CREATE EXTENSION IF NOT EXISTS plpgsql WITH SCHEMA pg_catalog;


--
-- TOC entry 2160 (class 0 OID 0)
-- Dependencies: 203
-- Name: EXTENSION plpgsql; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION plpgsql IS 'PL/pgSQL procedural language';


SET search_path = public, pg_catalog;

SET default_tablespace = '';

SET default_with_oids = false;

--
-- TOC entry 161 (class 1259 OID 54512)
-- Dependencies: 6
-- Name: aka_name; Type: TABLE; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE TABLE aka_name (
    id integer NOT NULL,
    person_id integer NOT NULL,
    name text NOT NULL,
    imdb_index character varying(12),
    name_pcode_cf character varying(5),
    name_pcode_nf character varying(5),
    surname_pcode character varying(5)
);


ALTER TABLE public.aka_name OWNER TO imdbobda;

--
-- TOC entry 162 (class 1259 OID 54518)
-- Dependencies: 161 6
-- Name: aka_name_id_seq; Type: SEQUENCE; Schema: public; Owner: imdbobda
--

CREATE SEQUENCE aka_name_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.aka_name_id_seq OWNER TO imdbobda;

--
-- TOC entry 2161 (class 0 OID 0)
-- Dependencies: 162
-- Name: aka_name_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: imdbobda
--

ALTER SEQUENCE aka_name_id_seq OWNED BY aka_name.id;


--
-- TOC entry 163 (class 1259 OID 54520)
-- Dependencies: 6
-- Name: aka_title; Type: TABLE; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE TABLE aka_title (
    id integer NOT NULL,
    movie_id integer NOT NULL,
    title text NOT NULL,
    imdb_index character varying(12),
    kind_id integer NOT NULL,
    production_year integer,
    phonetic_code character varying(5),
    episode_of_id integer,
    season_nr integer,
    episode_nr integer,
    note text
);


ALTER TABLE public.aka_title OWNER TO imdbobda;

--
-- TOC entry 164 (class 1259 OID 54526)
-- Dependencies: 6 163
-- Name: aka_title_id_seq; Type: SEQUENCE; Schema: public; Owner: imdbobda
--

CREATE SEQUENCE aka_title_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.aka_title_id_seq OWNER TO imdbobda;

--
-- TOC entry 2162 (class 0 OID 0)
-- Dependencies: 164
-- Name: aka_title_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: imdbobda
--

ALTER SEQUENCE aka_title_id_seq OWNED BY aka_title.id;


--
-- TOC entry 165 (class 1259 OID 54528)
-- Dependencies: 6
-- Name: cast_info; Type: TABLE; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE TABLE cast_info (
    id integer NOT NULL,
    person_id integer NOT NULL,
    movie_id integer NOT NULL,
    person_role_id integer,
    note text,
    nr_order integer,
    role_id integer NOT NULL
);


ALTER TABLE public.cast_info OWNER TO imdbobda;

--
-- TOC entry 166 (class 1259 OID 54534)
-- Dependencies: 165 6
-- Name: cast_info_id_seq; Type: SEQUENCE; Schema: public; Owner: imdbobda
--

CREATE SEQUENCE cast_info_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.cast_info_id_seq OWNER TO imdbobda;

--
-- TOC entry 2163 (class 0 OID 0)
-- Dependencies: 166
-- Name: cast_info_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: imdbobda
--

ALTER SEQUENCE cast_info_id_seq OWNED BY cast_info.id;


--
-- TOC entry 167 (class 1259 OID 54536)
-- Dependencies: 6
-- Name: char_name; Type: TABLE; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE TABLE char_name (
    id integer NOT NULL,
    name text NOT NULL,
    imdb_index character varying(12),
    imdb_id integer,
    name_pcode_nf character varying(5),
    surname_pcode character varying(5)
);


ALTER TABLE public.char_name OWNER TO imdbobda;

--
-- TOC entry 168 (class 1259 OID 54542)
-- Dependencies: 6 167
-- Name: char_name_id_seq; Type: SEQUENCE; Schema: public; Owner: imdbobda
--

CREATE SEQUENCE char_name_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.char_name_id_seq OWNER TO imdbobda;

--
-- TOC entry 2164 (class 0 OID 0)
-- Dependencies: 168
-- Name: char_name_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: imdbobda
--

ALTER SEQUENCE char_name_id_seq OWNED BY char_name.id;


--
-- TOC entry 169 (class 1259 OID 54544)
-- Dependencies: 6
-- Name: comp_cast_type; Type: TABLE; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE TABLE comp_cast_type (
    id integer NOT NULL,
    kind character varying(32) NOT NULL
);


ALTER TABLE public.comp_cast_type OWNER TO imdbobda;

--
-- TOC entry 170 (class 1259 OID 54547)
-- Dependencies: 169 6
-- Name: comp_cast_type_id_seq; Type: SEQUENCE; Schema: public; Owner: imdbobda
--

CREATE SEQUENCE comp_cast_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comp_cast_type_id_seq OWNER TO imdbobda;

--
-- TOC entry 2165 (class 0 OID 0)
-- Dependencies: 170
-- Name: comp_cast_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: imdbobda
--

ALTER SEQUENCE comp_cast_type_id_seq OWNED BY comp_cast_type.id;


--
-- TOC entry 171 (class 1259 OID 54549)
-- Dependencies: 6
-- Name: company_name; Type: TABLE; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE TABLE company_name (
    id integer NOT NULL,
    name text NOT NULL,
    country_code character varying(255),
    imdb_id integer,
    name_pcode_nf character varying(5),
    name_pcode_sf character varying(5)
);


ALTER TABLE public.company_name OWNER TO imdbobda;

--
-- TOC entry 172 (class 1259 OID 54555)
-- Dependencies: 171 6
-- Name: company_name_id_seq; Type: SEQUENCE; Schema: public; Owner: imdbobda
--

CREATE SEQUENCE company_name_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.company_name_id_seq OWNER TO imdbobda;

--
-- TOC entry 2166 (class 0 OID 0)
-- Dependencies: 172
-- Name: company_name_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: imdbobda
--

ALTER SEQUENCE company_name_id_seq OWNED BY company_name.id;


--
-- TOC entry 173 (class 1259 OID 54557)
-- Dependencies: 6
-- Name: company_type; Type: TABLE; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE TABLE company_type (
    id integer NOT NULL,
    kind character varying(32) NOT NULL
);


ALTER TABLE public.company_type OWNER TO imdbobda;

--
-- TOC entry 174 (class 1259 OID 54560)
-- Dependencies: 6 173
-- Name: company_type_id_seq; Type: SEQUENCE; Schema: public; Owner: imdbobda
--

CREATE SEQUENCE company_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.company_type_id_seq OWNER TO imdbobda;

--
-- TOC entry 2167 (class 0 OID 0)
-- Dependencies: 174
-- Name: company_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: imdbobda
--

ALTER SEQUENCE company_type_id_seq OWNED BY company_type.id;


--
-- TOC entry 175 (class 1259 OID 54562)
-- Dependencies: 6
-- Name: complete_cast; Type: TABLE; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE TABLE complete_cast (
    id integer NOT NULL,
    movie_id integer,
    subject_id integer NOT NULL,
    status_id integer NOT NULL
);


ALTER TABLE public.complete_cast OWNER TO imdbobda;

--
-- TOC entry 176 (class 1259 OID 54565)
-- Dependencies: 6 175
-- Name: complete_cast_id_seq; Type: SEQUENCE; Schema: public; Owner: imdbobda
--

CREATE SEQUENCE complete_cast_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.complete_cast_id_seq OWNER TO imdbobda;

--
-- TOC entry 2168 (class 0 OID 0)
-- Dependencies: 176
-- Name: complete_cast_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: imdbobda
--

ALTER SEQUENCE complete_cast_id_seq OWNED BY complete_cast.id;


--
-- TOC entry 177 (class 1259 OID 54567)
-- Dependencies: 6
-- Name: info_type; Type: TABLE; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE TABLE info_type (
    id integer NOT NULL,
    info character varying(32) NOT NULL
);


ALTER TABLE public.info_type OWNER TO imdbobda;

--
-- TOC entry 178 (class 1259 OID 54570)
-- Dependencies: 6 177
-- Name: info_type_id_seq; Type: SEQUENCE; Schema: public; Owner: imdbobda
--

CREATE SEQUENCE info_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.info_type_id_seq OWNER TO imdbobda;

--
-- TOC entry 2169 (class 0 OID 0)
-- Dependencies: 178
-- Name: info_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: imdbobda
--

ALTER SEQUENCE info_type_id_seq OWNED BY info_type.id;


--
-- TOC entry 179 (class 1259 OID 54572)
-- Dependencies: 6
-- Name: keyword; Type: TABLE; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE TABLE keyword (
    id integer NOT NULL,
    keyword character varying(255) NOT NULL,
    phonetic_code character varying(5)
);


ALTER TABLE public.keyword OWNER TO imdbobda;

--
-- TOC entry 180 (class 1259 OID 54575)
-- Dependencies: 179 6
-- Name: keyword_id_seq; Type: SEQUENCE; Schema: public; Owner: imdbobda
--

CREATE SEQUENCE keyword_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.keyword_id_seq OWNER TO imdbobda;

--
-- TOC entry 2170 (class 0 OID 0)
-- Dependencies: 180
-- Name: keyword_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: imdbobda
--

ALTER SEQUENCE keyword_id_seq OWNED BY keyword.id;


--
-- TOC entry 181 (class 1259 OID 54577)
-- Dependencies: 6
-- Name: kind_type; Type: TABLE; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE TABLE kind_type (
    id integer NOT NULL,
    kind character varying(15) NOT NULL
);


ALTER TABLE public.kind_type OWNER TO imdbobda;

--
-- TOC entry 182 (class 1259 OID 54580)
-- Dependencies: 181 6
-- Name: kind_type_id_seq; Type: SEQUENCE; Schema: public; Owner: imdbobda
--

CREATE SEQUENCE kind_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.kind_type_id_seq OWNER TO imdbobda;

--
-- TOC entry 2171 (class 0 OID 0)
-- Dependencies: 182
-- Name: kind_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: imdbobda
--

ALTER SEQUENCE kind_type_id_seq OWNED BY kind_type.id;


--
-- TOC entry 183 (class 1259 OID 54582)
-- Dependencies: 6
-- Name: link_type; Type: TABLE; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE TABLE link_type (
    id integer NOT NULL,
    link character varying(32) NOT NULL
);


ALTER TABLE public.link_type OWNER TO imdbobda;

--
-- TOC entry 184 (class 1259 OID 54585)
-- Dependencies: 6 183
-- Name: link_type_id_seq; Type: SEQUENCE; Schema: public; Owner: imdbobda
--

CREATE SEQUENCE link_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.link_type_id_seq OWNER TO imdbobda;

--
-- TOC entry 2172 (class 0 OID 0)
-- Dependencies: 184
-- Name: link_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: imdbobda
--

ALTER SEQUENCE link_type_id_seq OWNED BY link_type.id;


--
-- TOC entry 185 (class 1259 OID 54587)
-- Dependencies: 6
-- Name: movie_companies; Type: TABLE; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE TABLE movie_companies (
    id integer NOT NULL,
    movie_id integer NOT NULL,
    company_id integer NOT NULL,
    company_type_id integer NOT NULL,
    note text
);


ALTER TABLE public.movie_companies OWNER TO imdbobda;

--
-- TOC entry 186 (class 1259 OID 54593)
-- Dependencies: 185 6
-- Name: movie_companies_id_seq; Type: SEQUENCE; Schema: public; Owner: imdbobda
--

CREATE SEQUENCE movie_companies_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.movie_companies_id_seq OWNER TO imdbobda;

--
-- TOC entry 2173 (class 0 OID 0)
-- Dependencies: 186
-- Name: movie_companies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: imdbobda
--

ALTER SEQUENCE movie_companies_id_seq OWNED BY movie_companies.id;


--
-- TOC entry 187 (class 1259 OID 54595)
-- Dependencies: 6
-- Name: movie_info; Type: TABLE; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE TABLE movie_info (
    id integer NOT NULL,
    movie_id integer NOT NULL,
    info_type_id integer NOT NULL,
    info text NOT NULL,
    note text
);


ALTER TABLE public.movie_info OWNER TO imdbobda;

--
-- TOC entry 188 (class 1259 OID 54601)
-- Dependencies: 187 6
-- Name: movie_info_id_seq; Type: SEQUENCE; Schema: public; Owner: imdbobda
--

CREATE SEQUENCE movie_info_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.movie_info_id_seq OWNER TO imdbobda;

--
-- TOC entry 2174 (class 0 OID 0)
-- Dependencies: 188
-- Name: movie_info_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: imdbobda
--

ALTER SEQUENCE movie_info_id_seq OWNED BY movie_info.id;


--
-- TOC entry 189 (class 1259 OID 54603)
-- Dependencies: 6
-- Name: movie_info_idx; Type: TABLE; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE TABLE movie_info_idx (
    id integer NOT NULL,
    movie_id integer NOT NULL,
    info_type_id integer NOT NULL,
    info text NOT NULL,
    note text
);


ALTER TABLE public.movie_info_idx OWNER TO imdbobda;

--
-- TOC entry 190 (class 1259 OID 54609)
-- Dependencies: 6 189
-- Name: movie_info_idx_id_seq; Type: SEQUENCE; Schema: public; Owner: imdbobda
--

CREATE SEQUENCE movie_info_idx_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.movie_info_idx_id_seq OWNER TO imdbobda;

--
-- TOC entry 2175 (class 0 OID 0)
-- Dependencies: 190
-- Name: movie_info_idx_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: imdbobda
--

ALTER SEQUENCE movie_info_idx_id_seq OWNED BY movie_info_idx.id;


--
-- TOC entry 191 (class 1259 OID 54611)
-- Dependencies: 6
-- Name: movie_keyword; Type: TABLE; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE TABLE movie_keyword (
    id integer NOT NULL,
    movie_id integer NOT NULL,
    keyword_id integer NOT NULL
);


ALTER TABLE public.movie_keyword OWNER TO imdbobda;

--
-- TOC entry 192 (class 1259 OID 54614)
-- Dependencies: 191 6
-- Name: movie_keyword_id_seq; Type: SEQUENCE; Schema: public; Owner: imdbobda
--

CREATE SEQUENCE movie_keyword_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.movie_keyword_id_seq OWNER TO imdbobda;

--
-- TOC entry 2176 (class 0 OID 0)
-- Dependencies: 192
-- Name: movie_keyword_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: imdbobda
--

ALTER SEQUENCE movie_keyword_id_seq OWNED BY movie_keyword.id;


--
-- TOC entry 193 (class 1259 OID 54616)
-- Dependencies: 6
-- Name: movie_link; Type: TABLE; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE TABLE movie_link (
    id integer NOT NULL,
    movie_id integer NOT NULL,
    linked_movie_id integer NOT NULL,
    link_type_id integer NOT NULL
);


ALTER TABLE public.movie_link OWNER TO imdbobda;

--
-- TOC entry 194 (class 1259 OID 54619)
-- Dependencies: 193 6
-- Name: movie_link_id_seq; Type: SEQUENCE; Schema: public; Owner: imdbobda
--

CREATE SEQUENCE movie_link_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.movie_link_id_seq OWNER TO imdbobda;

--
-- TOC entry 2177 (class 0 OID 0)
-- Dependencies: 194
-- Name: movie_link_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: imdbobda
--

ALTER SEQUENCE movie_link_id_seq OWNED BY movie_link.id;


--
-- TOC entry 195 (class 1259 OID 54621)
-- Dependencies: 6
-- Name: name; Type: TABLE; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE TABLE name (
    id integer NOT NULL,
    name text NOT NULL,
    imdb_index character varying(12),
    imdb_id integer,
    name_pcode_cf character varying(5),
    name_pcode_nf character varying(5),
    surname_pcode character varying(5)
);


ALTER TABLE public.name OWNER TO imdbobda;

--
-- TOC entry 196 (class 1259 OID 54627)
-- Dependencies: 6 195
-- Name: name_id_seq; Type: SEQUENCE; Schema: public; Owner: imdbobda
--

CREATE SEQUENCE name_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.name_id_seq OWNER TO imdbobda;

--
-- TOC entry 2178 (class 0 OID 0)
-- Dependencies: 196
-- Name: name_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: imdbobda
--

ALTER SEQUENCE name_id_seq OWNED BY name.id;


--
-- TOC entry 197 (class 1259 OID 54629)
-- Dependencies: 6
-- Name: person_info; Type: TABLE; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE TABLE person_info (
    id integer NOT NULL,
    person_id integer NOT NULL,
    info_type_id integer NOT NULL,
    info text NOT NULL,
    note text
);


ALTER TABLE public.person_info OWNER TO imdbobda;

--
-- TOC entry 198 (class 1259 OID 54635)
-- Dependencies: 197 6
-- Name: person_info_id_seq; Type: SEQUENCE; Schema: public; Owner: imdbobda
--

CREATE SEQUENCE person_info_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.person_info_id_seq OWNER TO imdbobda;

--
-- TOC entry 2179 (class 0 OID 0)
-- Dependencies: 198
-- Name: person_info_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: imdbobda
--

ALTER SEQUENCE person_info_id_seq OWNED BY person_info.id;


--
-- TOC entry 199 (class 1259 OID 54637)
-- Dependencies: 6
-- Name: role_type; Type: TABLE; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE TABLE role_type (
    id integer NOT NULL,
    role character varying(32) NOT NULL
);


ALTER TABLE public.role_type OWNER TO imdbobda;

--
-- TOC entry 200 (class 1259 OID 54640)
-- Dependencies: 6 199
-- Name: role_type_id_seq; Type: SEQUENCE; Schema: public; Owner: imdbobda
--

CREATE SEQUENCE role_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.role_type_id_seq OWNER TO imdbobda;

--
-- TOC entry 2180 (class 0 OID 0)
-- Dependencies: 200
-- Name: role_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: imdbobda
--

ALTER SEQUENCE role_type_id_seq OWNED BY role_type.id;


--
-- TOC entry 201 (class 1259 OID 54642)
-- Dependencies: 6
-- Name: title; Type: TABLE; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE TABLE title (
    id integer NOT NULL,
    title text NOT NULL,
    imdb_index character varying(12),
    kind_id integer NOT NULL,
    production_year integer,
    imdb_id integer,
    phonetic_code character varying(5),
    episode_of_id integer,
    season_nr integer,
    episode_nr integer,
    series_years character varying(49)
);


ALTER TABLE public.title OWNER TO imdbobda;

--
-- TOC entry 202 (class 1259 OID 54648)
-- Dependencies: 201 6
-- Name: title_id_seq; Type: SEQUENCE; Schema: public; Owner: imdbobda
--

CREATE SEQUENCE title_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.title_id_seq OWNER TO imdbobda;

--
-- TOC entry 2181 (class 0 OID 0)
-- Dependencies: 202
-- Name: title_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: imdbobda
--

ALTER SEQUENCE title_id_seq OWNED BY title.id;


--
-- TOC entry 2017 (class 2604 OID 54650)
-- Dependencies: 162 161
-- Name: id; Type: DEFAULT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY aka_name ALTER COLUMN id SET DEFAULT nextval('aka_name_id_seq'::regclass);


--
-- TOC entry 2018 (class 2604 OID 54651)
-- Dependencies: 164 163
-- Name: id; Type: DEFAULT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY aka_title ALTER COLUMN id SET DEFAULT nextval('aka_title_id_seq'::regclass);


--
-- TOC entry 2019 (class 2604 OID 54652)
-- Dependencies: 166 165
-- Name: id; Type: DEFAULT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY cast_info ALTER COLUMN id SET DEFAULT nextval('cast_info_id_seq'::regclass);


--
-- TOC entry 2020 (class 2604 OID 54653)
-- Dependencies: 168 167
-- Name: id; Type: DEFAULT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY char_name ALTER COLUMN id SET DEFAULT nextval('char_name_id_seq'::regclass);


--
-- TOC entry 2021 (class 2604 OID 54654)
-- Dependencies: 170 169
-- Name: id; Type: DEFAULT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY comp_cast_type ALTER COLUMN id SET DEFAULT nextval('comp_cast_type_id_seq'::regclass);


--
-- TOC entry 2022 (class 2604 OID 54655)
-- Dependencies: 172 171
-- Name: id; Type: DEFAULT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY company_name ALTER COLUMN id SET DEFAULT nextval('company_name_id_seq'::regclass);


--
-- TOC entry 2023 (class 2604 OID 54656)
-- Dependencies: 174 173
-- Name: id; Type: DEFAULT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY company_type ALTER COLUMN id SET DEFAULT nextval('company_type_id_seq'::regclass);


--
-- TOC entry 2024 (class 2604 OID 54657)
-- Dependencies: 176 175
-- Name: id; Type: DEFAULT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY complete_cast ALTER COLUMN id SET DEFAULT nextval('complete_cast_id_seq'::regclass);


--
-- TOC entry 2025 (class 2604 OID 54658)
-- Dependencies: 178 177
-- Name: id; Type: DEFAULT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY info_type ALTER COLUMN id SET DEFAULT nextval('info_type_id_seq'::regclass);


--
-- TOC entry 2026 (class 2604 OID 54659)
-- Dependencies: 180 179
-- Name: id; Type: DEFAULT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY keyword ALTER COLUMN id SET DEFAULT nextval('keyword_id_seq'::regclass);


--
-- TOC entry 2027 (class 2604 OID 54660)
-- Dependencies: 182 181
-- Name: id; Type: DEFAULT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY kind_type ALTER COLUMN id SET DEFAULT nextval('kind_type_id_seq'::regclass);


--
-- TOC entry 2028 (class 2604 OID 54661)
-- Dependencies: 184 183
-- Name: id; Type: DEFAULT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY link_type ALTER COLUMN id SET DEFAULT nextval('link_type_id_seq'::regclass);


--
-- TOC entry 2029 (class 2604 OID 54662)
-- Dependencies: 186 185
-- Name: id; Type: DEFAULT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY movie_companies ALTER COLUMN id SET DEFAULT nextval('movie_companies_id_seq'::regclass);


--
-- TOC entry 2030 (class 2604 OID 54663)
-- Dependencies: 188 187
-- Name: id; Type: DEFAULT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY movie_info ALTER COLUMN id SET DEFAULT nextval('movie_info_id_seq'::regclass);


--
-- TOC entry 2031 (class 2604 OID 54664)
-- Dependencies: 190 189
-- Name: id; Type: DEFAULT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY movie_info_idx ALTER COLUMN id SET DEFAULT nextval('movie_info_idx_id_seq'::regclass);


--
-- TOC entry 2032 (class 2604 OID 54665)
-- Dependencies: 192 191
-- Name: id; Type: DEFAULT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY movie_keyword ALTER COLUMN id SET DEFAULT nextval('movie_keyword_id_seq'::regclass);


--
-- TOC entry 2033 (class 2604 OID 54666)
-- Dependencies: 194 193
-- Name: id; Type: DEFAULT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY movie_link ALTER COLUMN id SET DEFAULT nextval('movie_link_id_seq'::regclass);


--
-- TOC entry 2034 (class 2604 OID 54667)
-- Dependencies: 196 195
-- Name: id; Type: DEFAULT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY name ALTER COLUMN id SET DEFAULT nextval('name_id_seq'::regclass);


--
-- TOC entry 2035 (class 2604 OID 54668)
-- Dependencies: 198 197
-- Name: id; Type: DEFAULT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY person_info ALTER COLUMN id SET DEFAULT nextval('person_info_id_seq'::regclass);


--
-- TOC entry 2036 (class 2604 OID 54669)
-- Dependencies: 200 199
-- Name: id; Type: DEFAULT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY role_type ALTER COLUMN id SET DEFAULT nextval('role_type_id_seq'::regclass);


--
-- TOC entry 2037 (class 2604 OID 54670)
-- Dependencies: 202 201
-- Name: id; Type: DEFAULT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY title ALTER COLUMN id SET DEFAULT nextval('title_id_seq'::regclass);


--
-- TOC entry 2043 (class 2606 OID 62631)
-- Dependencies: 161 161
-- Name: aka_name_pkey; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY aka_name
    ADD CONSTRAINT aka_name_pkey PRIMARY KEY (id);


--
-- TOC entry 2048 (class 2606 OID 62633)
-- Dependencies: 163 163
-- Name: aka_title_pkey; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY aka_title
    ADD CONSTRAINT aka_title_pkey PRIMARY KEY (id);


--
-- TOC entry 2053 (class 2606 OID 62635)
-- Dependencies: 165 165
-- Name: cast_info_pkey; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY cast_info
    ADD CONSTRAINT cast_info_pkey PRIMARY KEY (id);


--
-- TOC entry 2058 (class 2606 OID 62637)
-- Dependencies: 167 167
-- Name: char_name_pkey; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY char_name
    ADD CONSTRAINT char_name_pkey PRIMARY KEY (id);


--
-- TOC entry 2060 (class 2606 OID 62639)
-- Dependencies: 169 169
-- Name: comp_cast_type_kind_key; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY comp_cast_type
    ADD CONSTRAINT comp_cast_type_kind_key UNIQUE (kind);


--
-- TOC entry 2062 (class 2606 OID 62641)
-- Dependencies: 169 169
-- Name: comp_cast_type_pkey; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY comp_cast_type
    ADD CONSTRAINT comp_cast_type_pkey PRIMARY KEY (id);


--
-- TOC entry 2067 (class 2606 OID 62643)
-- Dependencies: 171 171
-- Name: company_name_pkey; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY company_name
    ADD CONSTRAINT company_name_pkey PRIMARY KEY (id);


--
-- TOC entry 2069 (class 2606 OID 62645)
-- Dependencies: 173 173
-- Name: company_type_kind_key; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY company_type
    ADD CONSTRAINT company_type_kind_key UNIQUE (kind);


--
-- TOC entry 2071 (class 2606 OID 62647)
-- Dependencies: 173 173
-- Name: company_type_pkey; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY company_type
    ADD CONSTRAINT company_type_pkey PRIMARY KEY (id);


--
-- TOC entry 2074 (class 2606 OID 62649)
-- Dependencies: 175 175
-- Name: complete_cast_pkey; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY complete_cast
    ADD CONSTRAINT complete_cast_pkey PRIMARY KEY (id);


--
-- TOC entry 2076 (class 2606 OID 62651)
-- Dependencies: 177 177
-- Name: info_type_info_key; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY info_type
    ADD CONSTRAINT info_type_info_key UNIQUE (info);


--
-- TOC entry 2078 (class 2606 OID 62653)
-- Dependencies: 177 177
-- Name: info_type_pkey; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY info_type
    ADD CONSTRAINT info_type_pkey PRIMARY KEY (id);


--
-- TOC entry 2082 (class 2606 OID 62655)
-- Dependencies: 179 179
-- Name: keyword_pkey; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY keyword
    ADD CONSTRAINT keyword_pkey PRIMARY KEY (id);


--
-- TOC entry 2084 (class 2606 OID 62657)
-- Dependencies: 181 181
-- Name: kind_type_kind_key; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY kind_type
    ADD CONSTRAINT kind_type_kind_key UNIQUE (kind);


--
-- TOC entry 2086 (class 2606 OID 62659)
-- Dependencies: 181 181
-- Name: kind_type_pkey; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY kind_type
    ADD CONSTRAINT kind_type_pkey PRIMARY KEY (id);


--
-- TOC entry 2088 (class 2606 OID 62661)
-- Dependencies: 183 183
-- Name: link_type_link_key; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY link_type
    ADD CONSTRAINT link_type_link_key UNIQUE (link);


--
-- TOC entry 2090 (class 2606 OID 62663)
-- Dependencies: 183 183
-- Name: link_type_pkey; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY link_type
    ADD CONSTRAINT link_type_pkey PRIMARY KEY (id);


--
-- TOC entry 2094 (class 2606 OID 62665)
-- Dependencies: 185 185
-- Name: movie_companies_pkey; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY movie_companies
    ADD CONSTRAINT movie_companies_pkey PRIMARY KEY (id);


--
-- TOC entry 2102 (class 2606 OID 62667)
-- Dependencies: 189 189
-- Name: movie_info_idx_pkey; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY movie_info_idx
    ADD CONSTRAINT movie_info_idx_pkey PRIMARY KEY (id);


--
-- TOC entry 2097 (class 2606 OID 62669)
-- Dependencies: 187 187
-- Name: movie_info_pkey; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY movie_info
    ADD CONSTRAINT movie_info_pkey PRIMARY KEY (id);


--
-- TOC entry 2106 (class 2606 OID 62671)
-- Dependencies: 191 191
-- Name: movie_keyword_pkey; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY movie_keyword
    ADD CONSTRAINT movie_keyword_pkey PRIMARY KEY (id);


--
-- TOC entry 2109 (class 2606 OID 62673)
-- Dependencies: 193 193
-- Name: movie_link_pkey; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY movie_link
    ADD CONSTRAINT movie_link_pkey PRIMARY KEY (id);


--
-- TOC entry 2115 (class 2606 OID 62675)
-- Dependencies: 195 195
-- Name: name_pkey; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY name
    ADD CONSTRAINT name_pkey PRIMARY KEY (id);


--
-- TOC entry 2118 (class 2606 OID 62677)
-- Dependencies: 197 197
-- Name: person_info_pkey; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY person_info
    ADD CONSTRAINT person_info_pkey PRIMARY KEY (id);


--
-- TOC entry 2120 (class 2606 OID 62679)
-- Dependencies: 199 199
-- Name: role_type_pkey; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY role_type
    ADD CONSTRAINT role_type_pkey PRIMARY KEY (id);


--
-- TOC entry 2122 (class 2606 OID 62681)
-- Dependencies: 199 199
-- Name: role_type_role_key; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY role_type
    ADD CONSTRAINT role_type_role_key UNIQUE (role);


--
-- TOC entry 2127 (class 2606 OID 62683)
-- Dependencies: 201 201
-- Name: title_pkey; Type: CONSTRAINT; Schema: public; Owner: imdbobda; Tablespace: 
--

ALTER TABLE ONLY title
    ADD CONSTRAINT title_pkey PRIMARY KEY (id);


--
-- TOC entry 2038 (class 1259 OID 62684)
-- Dependencies: 161
-- Name: aka_name_idx_pcode; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX aka_name_idx_pcode ON aka_name USING btree (surname_pcode);


--
-- TOC entry 2039 (class 1259 OID 62685)
-- Dependencies: 161
-- Name: aka_name_idx_pcodecf; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX aka_name_idx_pcodecf ON aka_name USING btree (name_pcode_cf);


--
-- TOC entry 2040 (class 1259 OID 62686)
-- Dependencies: 161
-- Name: aka_name_idx_pcodenf; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX aka_name_idx_pcodenf ON aka_name USING btree (name_pcode_nf);


--
-- TOC entry 2041 (class 1259 OID 62688)
-- Dependencies: 161
-- Name: aka_name_idx_person; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX aka_name_idx_person ON aka_name USING btree (person_id);


--
-- TOC entry 2044 (class 1259 OID 62689)
-- Dependencies: 163
-- Name: aka_title_idx_epof; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX aka_title_idx_epof ON aka_title USING btree (episode_of_id);


--
-- TOC entry 2045 (class 1259 OID 62690)
-- Dependencies: 163
-- Name: aka_title_idx_movieid; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX aka_title_idx_movieid ON aka_title USING btree (movie_id);


--
-- TOC entry 2046 (class 1259 OID 62691)
-- Dependencies: 163
-- Name: aka_title_idx_pcode; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX aka_title_idx_pcode ON aka_title USING btree (phonetic_code);


--
-- TOC entry 2049 (class 1259 OID 62692)
-- Dependencies: 165
-- Name: cast_info_idx_cid; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX cast_info_idx_cid ON cast_info USING btree (person_role_id);


--
-- TOC entry 2050 (class 1259 OID 62695)
-- Dependencies: 165
-- Name: cast_info_idx_mid; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX cast_info_idx_mid ON cast_info USING btree (movie_id);


--
-- TOC entry 2051 (class 1259 OID 62697)
-- Dependencies: 165
-- Name: cast_info_idx_pid; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX cast_info_idx_pid ON cast_info USING btree (person_id);


--
-- TOC entry 2054 (class 1259 OID 62700)
-- Dependencies: 167
-- Name: char_name_idx_name; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX char_name_idx_name ON char_name USING btree (name);


--
-- TOC entry 2055 (class 1259 OID 62702)
-- Dependencies: 167
-- Name: char_name_idx_pcode; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX char_name_idx_pcode ON char_name USING btree (surname_pcode);


--
-- TOC entry 2056 (class 1259 OID 62706)
-- Dependencies: 167
-- Name: char_name_idx_pcodenf; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX char_name_idx_pcodenf ON char_name USING btree (name_pcode_nf);


--
-- TOC entry 2063 (class 1259 OID 62707)
-- Dependencies: 171
-- Name: company_name_idx_name; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX company_name_idx_name ON company_name USING btree (name);


--
-- TOC entry 2064 (class 1259 OID 62708)
-- Dependencies: 171
-- Name: company_name_idx_pcodenf; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX company_name_idx_pcodenf ON company_name USING btree (name_pcode_nf);


--
-- TOC entry 2065 (class 1259 OID 62709)
-- Dependencies: 171
-- Name: company_name_idx_pcodesf; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX company_name_idx_pcodesf ON company_name USING btree (name_pcode_sf);


--
-- TOC entry 2072 (class 1259 OID 62710)
-- Dependencies: 175
-- Name: complete_cast_idx_mid; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX complete_cast_idx_mid ON complete_cast USING btree (movie_id);


--
-- TOC entry 2079 (class 1259 OID 62711)
-- Dependencies: 179
-- Name: keyword_idx_keyword; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX keyword_idx_keyword ON keyword USING btree (keyword);


--
-- TOC entry 2080 (class 1259 OID 62712)
-- Dependencies: 179
-- Name: keyword_idx_pcode; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX keyword_idx_pcode ON keyword USING btree (phonetic_code);


--
-- TOC entry 2091 (class 1259 OID 62713)
-- Dependencies: 185
-- Name: movie_companies_idx_cid; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX movie_companies_idx_cid ON movie_companies USING btree (company_id);


--
-- TOC entry 2092 (class 1259 OID 62714)
-- Dependencies: 185
-- Name: movie_companies_idx_mid; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX movie_companies_idx_mid ON movie_companies USING btree (movie_id);


--
-- TOC entry 2098 (class 1259 OID 62715)
-- Dependencies: 189
-- Name: movie_info_idx_idx_info; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX movie_info_idx_idx_info ON movie_info_idx USING btree (info);


--
-- TOC entry 2099 (class 1259 OID 62716)
-- Dependencies: 189
-- Name: movie_info_idx_idx_infotypeid; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX movie_info_idx_idx_infotypeid ON movie_info_idx USING btree (info_type_id);


--
-- TOC entry 2100 (class 1259 OID 62717)
-- Dependencies: 189
-- Name: movie_info_idx_idx_mid; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX movie_info_idx_idx_mid ON movie_info_idx USING btree (movie_id);


--
-- TOC entry 2095 (class 1259 OID 62718)
-- Dependencies: 187
-- Name: movie_info_idx_mid; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX movie_info_idx_mid ON movie_info USING btree (movie_id);


--
-- TOC entry 2103 (class 1259 OID 62719)
-- Dependencies: 191
-- Name: movie_keyword_idx_keywordid; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX movie_keyword_idx_keywordid ON movie_keyword USING btree (keyword_id);


--
-- TOC entry 2104 (class 1259 OID 62720)
-- Dependencies: 191
-- Name: movie_keyword_idx_mid; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX movie_keyword_idx_mid ON movie_keyword USING btree (movie_id);


--
-- TOC entry 2107 (class 1259 OID 62721)
-- Dependencies: 193
-- Name: movie_link_idx_mid; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX movie_link_idx_mid ON movie_link USING btree (movie_id);


--
-- TOC entry 2110 (class 1259 OID 62722)
-- Dependencies: 195
-- Name: name_idx_name; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX name_idx_name ON name USING btree (name);


--
-- TOC entry 2111 (class 1259 OID 62723)
-- Dependencies: 195
-- Name: name_idx_pcode; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX name_idx_pcode ON name USING btree (surname_pcode);


--
-- TOC entry 2112 (class 1259 OID 62724)
-- Dependencies: 195
-- Name: name_idx_pcodecf; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX name_idx_pcodecf ON name USING btree (name_pcode_cf);


--
-- TOC entry 2113 (class 1259 OID 62725)
-- Dependencies: 195
-- Name: name_idx_pcodenf; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX name_idx_pcodenf ON name USING btree (name_pcode_nf);


--
-- TOC entry 2116 (class 1259 OID 62726)
-- Dependencies: 197
-- Name: person_info_idx_pid; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX person_info_idx_pid ON person_info USING btree (person_id);


--
-- TOC entry 2123 (class 1259 OID 62727)
-- Dependencies: 201
-- Name: title_idx_epof; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX title_idx_epof ON title USING btree (episode_of_id);


--
-- TOC entry 2124 (class 1259 OID 62728)
-- Dependencies: 201
-- Name: title_idx_pcode; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX title_idx_pcode ON title USING btree (phonetic_code);


--
-- TOC entry 2125 (class 1259 OID 62729)
-- Dependencies: 201
-- Name: title_idx_title; Type: INDEX; Schema: public; Owner: imdbobda; Tablespace: 
--

CREATE INDEX title_idx_title ON title USING btree (title);


--
-- TOC entry 2139 (class 2606 OID 62730)
-- Dependencies: 2066 171 185
-- Name: company_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY movie_companies
    ADD CONSTRAINT company_id_exists FOREIGN KEY (company_id) REFERENCES company_name(id);


--
-- TOC entry 2140 (class 2606 OID 62735)
-- Dependencies: 185 2070 173
-- Name: company_type_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY movie_companies
    ADD CONSTRAINT company_type_id_exists FOREIGN KEY (company_type_id) REFERENCES company_type(id);


--
-- TOC entry 2153 (class 2606 OID 62740)
-- Dependencies: 201 201 2126
-- Name: episode_of_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY title
    ADD CONSTRAINT episode_of_id_exists FOREIGN KEY (episode_of_id) REFERENCES title(id);


--
-- TOC entry 2129 (class 2606 OID 62745)
-- Dependencies: 163 163 2047
-- Name: episode_of_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY aka_title
    ADD CONSTRAINT episode_of_id_exists FOREIGN KEY (episode_of_id) REFERENCES aka_title(id);


--
-- TOC entry 2142 (class 2606 OID 62750)
-- Dependencies: 2077 187 177
-- Name: info_type_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY movie_info
    ADD CONSTRAINT info_type_id_exists FOREIGN KEY (info_type_id) REFERENCES info_type(id);


--
-- TOC entry 2144 (class 2606 OID 62755)
-- Dependencies: 189 2077 177
-- Name: info_type_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY movie_info_idx
    ADD CONSTRAINT info_type_id_exists FOREIGN KEY (info_type_id) REFERENCES info_type(id);


--
-- TOC entry 2151 (class 2606 OID 62760)
-- Dependencies: 2077 177 197
-- Name: info_type_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY person_info
    ADD CONSTRAINT info_type_id_exists FOREIGN KEY (info_type_id) REFERENCES info_type(id);


--
-- TOC entry 2146 (class 2606 OID 62765)
-- Dependencies: 191 2081 179
-- Name: keyword_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY movie_keyword
    ADD CONSTRAINT keyword_id_exists FOREIGN KEY (keyword_id) REFERENCES keyword(id);


--
-- TOC entry 2154 (class 2606 OID 62770)
-- Dependencies: 201 181 2085
-- Name: kind_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY title
    ADD CONSTRAINT kind_id_exists FOREIGN KEY (kind_id) REFERENCES kind_type(id);


--
-- TOC entry 2130 (class 2606 OID 62775)
-- Dependencies: 163 2085 181
-- Name: kind_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY aka_title
    ADD CONSTRAINT kind_id_exists FOREIGN KEY (kind_id) REFERENCES kind_type(id);


--
-- TOC entry 2148 (class 2606 OID 62780)
-- Dependencies: 193 2089 183
-- Name: link_type_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY movie_link
    ADD CONSTRAINT link_type_id_exists FOREIGN KEY (link_type_id) REFERENCES link_type(id);


--
-- TOC entry 2149 (class 2606 OID 62785)
-- Dependencies: 193 2126 201
-- Name: linked_movie_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY movie_link
    ADD CONSTRAINT linked_movie_id_exists FOREIGN KEY (linked_movie_id) REFERENCES title(id);


--
-- TOC entry 2131 (class 2606 OID 62790)
-- Dependencies: 163 201 2126
-- Name: movie_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY aka_title
    ADD CONSTRAINT movie_id_exists FOREIGN KEY (movie_id) REFERENCES title(id);


--
-- TOC entry 2132 (class 2606 OID 62795)
-- Dependencies: 201 165 2126
-- Name: movie_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY cast_info
    ADD CONSTRAINT movie_id_exists FOREIGN KEY (movie_id) REFERENCES title(id);


--
-- TOC entry 2136 (class 2606 OID 62800)
-- Dependencies: 175 2126 201
-- Name: movie_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY complete_cast
    ADD CONSTRAINT movie_id_exists FOREIGN KEY (movie_id) REFERENCES title(id);


--
-- TOC entry 2147 (class 2606 OID 62805)
-- Dependencies: 191 2126 201
-- Name: movie_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY movie_keyword
    ADD CONSTRAINT movie_id_exists FOREIGN KEY (movie_id) REFERENCES title(id);


--
-- TOC entry 2150 (class 2606 OID 62810)
-- Dependencies: 201 193 2126
-- Name: movie_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY movie_link
    ADD CONSTRAINT movie_id_exists FOREIGN KEY (movie_id) REFERENCES title(id);


--
-- TOC entry 2143 (class 2606 OID 62815)
-- Dependencies: 2126 187 201
-- Name: movie_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY movie_info
    ADD CONSTRAINT movie_id_exists FOREIGN KEY (movie_id) REFERENCES title(id);


--
-- TOC entry 2145 (class 2606 OID 62820)
-- Dependencies: 189 2126 201
-- Name: movie_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY movie_info_idx
    ADD CONSTRAINT movie_id_exists FOREIGN KEY (movie_id) REFERENCES title(id);


--
-- TOC entry 2141 (class 2606 OID 62825)
-- Dependencies: 201 185 2126
-- Name: movie_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY movie_companies
    ADD CONSTRAINT movie_id_exists FOREIGN KEY (movie_id) REFERENCES title(id);


--
-- TOC entry 2128 (class 2606 OID 62830)
-- Dependencies: 2114 195 161
-- Name: person_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY aka_name
    ADD CONSTRAINT person_id_exists FOREIGN KEY (person_id) REFERENCES name(id);


--
-- TOC entry 2133 (class 2606 OID 62835)
-- Dependencies: 2114 165 195
-- Name: person_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY cast_info
    ADD CONSTRAINT person_id_exists FOREIGN KEY (person_id) REFERENCES name(id);


--
-- TOC entry 2152 (class 2606 OID 62840)
-- Dependencies: 195 2114 197
-- Name: person_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY person_info
    ADD CONSTRAINT person_id_exists FOREIGN KEY (person_id) REFERENCES name(id);


--
-- TOC entry 2134 (class 2606 OID 62845)
-- Dependencies: 2057 167 165
-- Name: person_role_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY cast_info
    ADD CONSTRAINT person_role_id_exists FOREIGN KEY (person_role_id) REFERENCES char_name(id);


--
-- TOC entry 2135 (class 2606 OID 62850)
-- Dependencies: 2119 165 199
-- Name: role_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY cast_info
    ADD CONSTRAINT role_id_exists FOREIGN KEY (role_id) REFERENCES role_type(id);


--
-- TOC entry 2137 (class 2606 OID 62855)
-- Dependencies: 2061 175 169
-- Name: status_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY complete_cast
    ADD CONSTRAINT status_id_exists FOREIGN KEY (status_id) REFERENCES comp_cast_type(id);


--
-- TOC entry 2138 (class 2606 OID 62860)
-- Dependencies: 169 175 2061
-- Name: subject_id_exists; Type: FK CONSTRAINT; Schema: public; Owner: imdbobda
--

ALTER TABLE ONLY complete_cast
    ADD CONSTRAINT subject_id_exists FOREIGN KEY (subject_id) REFERENCES comp_cast_type(id);


--
-- TOC entry 2159 (class 0 OID 0)
-- Dependencies: 6
-- Name: public; Type: ACL; Schema: -; Owner: postgres
--

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON SCHEMA public FROM postgres;
GRANT ALL ON SCHEMA public TO postgres;
GRANT ALL ON SCHEMA public TO PUBLIC;


-- Completed on 2013-01-08 09:32:21 CET

--
-- PostgreSQL database dump complete
--

