--
-- PostgreSQL database dump
--

-- Dumped from database version 8.3.7
-- Dumped by pg_dump version 9.0.1
-- Started on 2011-07-15 17:24:39 CEST

SET statement_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = off;
SET check_function_bodies = false;
SET client_min_messages = warning;
SET escape_string_warning = off;

SET search_path = public, pg_catalog;

SET default_tablespace = '';

SET default_with_oids = false;

--
-- TOC entry 1642 (class 1259 OID 17294)
-- Dependencies: 3
-- Name: address; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE address (
    id integer NOT NULL,
    street character varying(100),
    number character varying(100),
    city character varying(100),
    state character varying(100),
    country character varying(100)
);


ALTER TABLE public.address OWNER TO stock;

--
-- TOC entry 1643 (class 1259 OID 17419)
-- Dependencies: 3
-- Name: broker; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE broker (
    id integer NOT NULL,
    name character varying(100),
    lastname character varying(100),
    dateofbirth date,
    ssn character varying(100),
    addressid integer
);


ALTER TABLE public.broker OWNER TO stock;

--
-- TOC entry 1644 (class 1259 OID 17545)
-- Dependencies: 3
-- Name: brokerworksfor; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE brokerworksfor (
    brokerid integer NOT NULL,
    companyid integer,
    clientid integer
);


ALTER TABLE public.brokerworksfor OWNER TO stock;

--
-- TOC entry 1645 (class 1259 OID 17548)
-- Dependencies: 3
-- Name: client; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE client (
    id integer NOT NULL,
    name character varying(100),
    lastname character varying(100),
    dateofbirth date,
    ssn character varying(100),
    addressid integer
);


ALTER TABLE public.client OWNER TO stock;

--
-- TOC entry 1646 (class 1259 OID 17677)
-- Dependencies: 3
-- Name: company; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE company (
    id integer NOT NULL,
    name character varying(100),
    marketshares integer,
    networth real,
    addressid integer
);


ALTER TABLE public.company OWNER TO stock;

--
-- TOC entry 1704 (class 1259 OID 52220)
-- Dependencies: 3
-- Name: mapper; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE mapper (
    uri character varying NOT NULL,
    type character varying NOT NULL,
    tablename character varying NOT NULL
);


ALTER TABLE public.mapper OWNER TO stock;

--
-- TOC entry 1649 (class 1259 OID 17764)
-- Dependencies: 3
-- Name: stockbooklist; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE stockbooklist (
    date date NOT NULL,
    stockid integer
);


ALTER TABLE public.stockbooklist OWNER TO stock;

--
-- TOC entry 1648 (class 1259 OID 17741)
-- Dependencies: 3
-- Name: stockinformation; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE stockinformation (
    id integer NOT NULL,
    numberofshares integer,
    sharetype boolean,
    companyid integer
);


ALTER TABLE public.stockinformation OWNER TO stock;

--
-- TOC entry 1651 (class 1259 OID 51902)
-- Dependencies: 3
-- Name: table_concept_1; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_concept_1 (
    term0 character varying
);


ALTER TABLE public.table_concept_1 OWNER TO stock;

--
-- TOC entry 1683 (class 1259 OID 52094)
-- Dependencies: 3
-- Name: table_concept_10; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_concept_10 (
    term0 character varying
);


ALTER TABLE public.table_concept_10 OWNER TO stock;

--
-- TOC entry 1684 (class 1259 OID 52100)
-- Dependencies: 3
-- Name: table_concept_11; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_concept_11 (
    term0 character varying
);


ALTER TABLE public.table_concept_11 OWNER TO stock;

--
-- TOC entry 1687 (class 1259 OID 52118)
-- Dependencies: 3
-- Name: table_concept_12; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_concept_12 (
    term0 character varying
);


ALTER TABLE public.table_concept_12 OWNER TO stock;

--
-- TOC entry 1688 (class 1259 OID 52124)
-- Dependencies: 3
-- Name: table_concept_13; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_concept_13 (
    term0 character varying
);


ALTER TABLE public.table_concept_13 OWNER TO stock;

--
-- TOC entry 1692 (class 1259 OID 52148)
-- Dependencies: 3
-- Name: table_concept_14; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_concept_14 (
    term0 character varying
);


ALTER TABLE public.table_concept_14 OWNER TO stock;

--
-- TOC entry 1696 (class 1259 OID 52172)
-- Dependencies: 3
-- Name: table_concept_15; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_concept_15 (
    term0 character varying
);


ALTER TABLE public.table_concept_15 OWNER TO stock;

--
-- TOC entry 1700 (class 1259 OID 52196)
-- Dependencies: 3
-- Name: table_concept_16; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_concept_16 (
    term0 character varying
);


ALTER TABLE public.table_concept_16 OWNER TO stock;

--
-- TOC entry 1703 (class 1259 OID 52214)
-- Dependencies: 3
-- Name: table_concept_17; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_concept_17 (
    term0 character varying
);


ALTER TABLE public.table_concept_17 OWNER TO stock;

--
-- TOC entry 1655 (class 1259 OID 51926)
-- Dependencies: 3
-- Name: table_concept_2; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_concept_2 (
    term0 character varying
);


ALTER TABLE public.table_concept_2 OWNER TO stock;

--
-- TOC entry 1660 (class 1259 OID 51956)
-- Dependencies: 3
-- Name: table_concept_3; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_concept_3 (
    term0 character varying
);


ALTER TABLE public.table_concept_3 OWNER TO stock;

--
-- TOC entry 1661 (class 1259 OID 51962)
-- Dependencies: 3
-- Name: table_concept_4; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_concept_4 (
    term0 character varying
);


ALTER TABLE public.table_concept_4 OWNER TO stock;

--
-- TOC entry 1665 (class 1259 OID 51986)
-- Dependencies: 3
-- Name: table_concept_5; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_concept_5 (
    term0 character varying
);


ALTER TABLE public.table_concept_5 OWNER TO stock;

--
-- TOC entry 1666 (class 1259 OID 51992)
-- Dependencies: 3
-- Name: table_concept_6; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_concept_6 (
    term0 character varying
);


ALTER TABLE public.table_concept_6 OWNER TO stock;

--
-- TOC entry 1676 (class 1259 OID 52052)
-- Dependencies: 3
-- Name: table_concept_7; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_concept_7 (
    term0 character varying
);


ALTER TABLE public.table_concept_7 OWNER TO stock;

--
-- TOC entry 1679 (class 1259 OID 52070)
-- Dependencies: 3
-- Name: table_concept_8; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_concept_8 (
    term0 character varying
);


ALTER TABLE public.table_concept_8 OWNER TO stock;

--
-- TOC entry 1680 (class 1259 OID 52076)
-- Dependencies: 3
-- Name: table_concept_9; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_concept_9 (
    term0 character varying
);


ALTER TABLE public.table_concept_9 OWNER TO stock;

--
-- TOC entry 1650 (class 1259 OID 51896)
-- Dependencies: 3
-- Name: table_dataproperty_1; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_dataproperty_1 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_dataproperty_1 OWNER TO stock;

--
-- TOC entry 1670 (class 1259 OID 52016)
-- Dependencies: 3
-- Name: table_dataproperty_10; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_dataproperty_10 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_dataproperty_10 OWNER TO stock;

--
-- TOC entry 1672 (class 1259 OID 52028)
-- Dependencies: 3
-- Name: table_dataproperty_11; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_dataproperty_11 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_dataproperty_11 OWNER TO stock;

--
-- TOC entry 1673 (class 1259 OID 52034)
-- Dependencies: 3
-- Name: table_dataproperty_12; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_dataproperty_12 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_dataproperty_12 OWNER TO stock;

--
-- TOC entry 1674 (class 1259 OID 52040)
-- Dependencies: 3
-- Name: table_dataproperty_13; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_dataproperty_13 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_dataproperty_13 OWNER TO stock;

--
-- TOC entry 1675 (class 1259 OID 52046)
-- Dependencies: 3
-- Name: table_dataproperty_14; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_dataproperty_14 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_dataproperty_14 OWNER TO stock;

--
-- TOC entry 1678 (class 1259 OID 52064)
-- Dependencies: 3
-- Name: table_dataproperty_15; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_dataproperty_15 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_dataproperty_15 OWNER TO stock;

--
-- TOC entry 1681 (class 1259 OID 52082)
-- Dependencies: 3
-- Name: table_dataproperty_16; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_dataproperty_16 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_dataproperty_16 OWNER TO stock;

--
-- TOC entry 1682 (class 1259 OID 52088)
-- Dependencies: 3
-- Name: table_dataproperty_17; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_dataproperty_17 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_dataproperty_17 OWNER TO stock;

--
-- TOC entry 1693 (class 1259 OID 52154)
-- Dependencies: 3
-- Name: table_dataproperty_18; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_dataproperty_18 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_dataproperty_18 OWNER TO stock;

--
-- TOC entry 1697 (class 1259 OID 52178)
-- Dependencies: 3
-- Name: table_dataproperty_19; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_dataproperty_19 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_dataproperty_19 OWNER TO stock;

--
-- TOC entry 1653 (class 1259 OID 51914)
-- Dependencies: 3
-- Name: table_dataproperty_2; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_dataproperty_2 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_dataproperty_2 OWNER TO stock;

--
-- TOC entry 1699 (class 1259 OID 52190)
-- Dependencies: 3
-- Name: table_dataproperty_20; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_dataproperty_20 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_dataproperty_20 OWNER TO stock;

--
-- TOC entry 1702 (class 1259 OID 52208)
-- Dependencies: 3
-- Name: table_dataproperty_21; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_dataproperty_21 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_dataproperty_21 OWNER TO stock;

--
-- TOC entry 1654 (class 1259 OID 51920)
-- Dependencies: 3
-- Name: table_dataproperty_3; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_dataproperty_3 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_dataproperty_3 OWNER TO stock;

--
-- TOC entry 1656 (class 1259 OID 51932)
-- Dependencies: 3
-- Name: table_dataproperty_4; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_dataproperty_4 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_dataproperty_4 OWNER TO stock;

--
-- TOC entry 1657 (class 1259 OID 51938)
-- Dependencies: 3
-- Name: table_dataproperty_5; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_dataproperty_5 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_dataproperty_5 OWNER TO stock;

--
-- TOC entry 1662 (class 1259 OID 51968)
-- Dependencies: 3
-- Name: table_dataproperty_6; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_dataproperty_6 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_dataproperty_6 OWNER TO stock;

--
-- TOC entry 1664 (class 1259 OID 51980)
-- Dependencies: 3
-- Name: table_dataproperty_7; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_dataproperty_7 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_dataproperty_7 OWNER TO stock;

--
-- TOC entry 1667 (class 1259 OID 51998)
-- Dependencies: 3
-- Name: table_dataproperty_8; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_dataproperty_8 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_dataproperty_8 OWNER TO stock;

--
-- TOC entry 1669 (class 1259 OID 52010)
-- Dependencies: 3
-- Name: table_dataproperty_9; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_dataproperty_9 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_dataproperty_9 OWNER TO stock;

--
-- TOC entry 1652 (class 1259 OID 51908)
-- Dependencies: 3
-- Name: table_objectproperty_1; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_objectproperty_1 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_objectproperty_1 OWNER TO stock;

--
-- TOC entry 1689 (class 1259 OID 52130)
-- Dependencies: 3
-- Name: table_objectproperty_10; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_objectproperty_10 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_objectproperty_10 OWNER TO stock;

--
-- TOC entry 1690 (class 1259 OID 52136)
-- Dependencies: 3
-- Name: table_objectproperty_11; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_objectproperty_11 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_objectproperty_11 OWNER TO stock;

--
-- TOC entry 1691 (class 1259 OID 52142)
-- Dependencies: 3
-- Name: table_objectproperty_12; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_objectproperty_12 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_objectproperty_12 OWNER TO stock;

--
-- TOC entry 1694 (class 1259 OID 52160)
-- Dependencies: 3
-- Name: table_objectproperty_13; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_objectproperty_13 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_objectproperty_13 OWNER TO stock;

--
-- TOC entry 1695 (class 1259 OID 52166)
-- Dependencies: 3
-- Name: table_objectproperty_14; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_objectproperty_14 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_objectproperty_14 OWNER TO stock;

--
-- TOC entry 1698 (class 1259 OID 52184)
-- Dependencies: 3
-- Name: table_objectproperty_15; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_objectproperty_15 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_objectproperty_15 OWNER TO stock;

--
-- TOC entry 1701 (class 1259 OID 52202)
-- Dependencies: 3
-- Name: table_objectproperty_16; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_objectproperty_16 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_objectproperty_16 OWNER TO stock;

--
-- TOC entry 1658 (class 1259 OID 51944)
-- Dependencies: 3
-- Name: table_objectproperty_2; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_objectproperty_2 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_objectproperty_2 OWNER TO stock;

--
-- TOC entry 1659 (class 1259 OID 51950)
-- Dependencies: 3
-- Name: table_objectproperty_3; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_objectproperty_3 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_objectproperty_3 OWNER TO stock;

--
-- TOC entry 1663 (class 1259 OID 51974)
-- Dependencies: 3
-- Name: table_objectproperty_4; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_objectproperty_4 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_objectproperty_4 OWNER TO stock;

--
-- TOC entry 1668 (class 1259 OID 52004)
-- Dependencies: 3
-- Name: table_objectproperty_5; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_objectproperty_5 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_objectproperty_5 OWNER TO stock;

--
-- TOC entry 1671 (class 1259 OID 52022)
-- Dependencies: 3
-- Name: table_objectproperty_6; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_objectproperty_6 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_objectproperty_6 OWNER TO stock;

--
-- TOC entry 1677 (class 1259 OID 52058)
-- Dependencies: 3
-- Name: table_objectproperty_7; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_objectproperty_7 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_objectproperty_7 OWNER TO stock;

--
-- TOC entry 1685 (class 1259 OID 52106)
-- Dependencies: 3
-- Name: table_objectproperty_8; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_objectproperty_8 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_objectproperty_8 OWNER TO stock;

--
-- TOC entry 1686 (class 1259 OID 52112)
-- Dependencies: 3
-- Name: table_objectproperty_9; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE table_objectproperty_9 (
    term0 character varying,
    term1 character varying
);


ALTER TABLE public.table_objectproperty_9 OWNER TO stock;

--
-- TOC entry 1647 (class 1259 OID 17703)
-- Dependencies: 3
-- Name: transaction; Type: TABLE; Schema: public; Owner: stock; Tablespace: 
--

CREATE TABLE transaction (
    id integer NOT NULL,
    date date,
    stockid integer,
    type boolean,
    brokerid integer,
    forclientid integer,
    forcompanyid integer
);


ALTER TABLE public.transaction OWNER TO stock;

--
-- TOC entry 2086 (class 0 OID 17294)
-- Dependencies: 1642
-- Data for Name: address; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY address (id, street, number, city, state, country) FROM stdin;
991	Road street	24	Chonala	Veracruz	Mexico
992	Via Marconi	3	Bolzano	Bolzano	Italy
995	Huberg Strasse	3	Bolzano	Bolzano	Italy
996	Via Piani di Bolzano	7	Marconi	Trentino	Italy
993	Romer Street	32	Malaga	Malaga	Spain
997	Samara road	9976	Puebla	Puebla	Mexico
998	ID address	245	city	state	country
\.


--
-- TOC entry 2087 (class 0 OID 17419)
-- Dependencies: 1643
-- Data for Name: broker; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY broker (id, name, lastname, dateofbirth, ssn, addressid) FROM stdin;
112	Joana	Lopatenkko	1970-07-14	JLPTK54992	992
113	Walter	Schmidt	1968-09-03	WSCH9820783903	993
114	Patricia	Lombrardi	1975-02-22	PTLM8878767830	997
\.


--
-- TOC entry 2088 (class 0 OID 17545)
-- Dependencies: 1644
-- Data for Name: brokerworksfor; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY brokerworksfor (brokerid, companyid, clientid) FROM stdin;
112	\N	111
112	\N	112
113	212	\N
113	211	\N
114	212	\N
114	\N	111
\.


--
-- TOC entry 2089 (class 0 OID 17548)
-- Dependencies: 1645
-- Data for Name: client; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY client (id, name, lastname, dateofbirth, ssn, addressid) FROM stdin;
111	John	Smith	1950-03-21	JSRX229500321	991
112	Joana	Lopatenkko	1970-07-14	JLPTK54992	992
118	name1	lastname1	1970-07-14	ssn1	998
119	name2	lastname2	1970-07-15	ssn2	998
\.


--
-- TOC entry 2090 (class 0 OID 17677)
-- Dependencies: 1646
-- Data for Name: company; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY company (id, name, marketshares, networth, addressid) FROM stdin;
211	General Motors	25000000	7.5678766e+09	995
212	GnA Investments	100000	12555322	996
\.


--
-- TOC entry 2148 (class 0 OID 52220)
-- Dependencies: 1704
-- Data for Name: mapper; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY mapper (uri, type, tablename) FROM stdin;
http://www.owl-ontologies.com/Ontology1207768242.owl#Transaction	CONCEPT	table_concept_17
http://www.owl-ontologies.com/Ontology1207768242.owl#typeOfShares	DATAPROPERTY	table_dataProperty_21
http://www.owl-ontologies.com/Ontology1207768242.owl#isListedIn	OBJECTPROPERTY	table_objectProperty_16
http://www.owl-ontologies.com/Ontology1207768242.owl#Company	CONCEPT	table_concept_16
http://www.owl-ontologies.com/Ontology1207768242.owl#dateOfBirth	DATAPROPERTY	table_dataProperty_20
http://www.owl-ontologies.com/Ontology1207768242.owl#addressID	DATAPROPERTY	table_dataProperty_13
http://www.owl-ontologies.com/Ontology1207768242.owl#membershipDate	DATAPROPERTY	table_dataProperty_12
http://www.owl-ontologies.com/Ontology1207768242.owl#firstName	DATAPROPERTY	table_dataProperty_11
http://www.owl-ontologies.com/Ontology1207768242.owl#test1	OBJECTPROPERTY	table_objectProperty_6
http://www.owl-ontologies.com/Ontology1207768242.owl#inStreet	DATAPROPERTY	table_dataProperty_10
http://www.owl-ontologies.com/Ontology1207768242.owl#inCity	DATAPROPERTY	table_dataProperty_9
http://www.owl-ontologies.com/Ontology1207768242.owl#isExecutedBy	OBJECTPROPERTY	table_objectProperty_5
http://www.owl-ontologies.com/Ontology1207768242.owl#hasNumber	DATAPROPERTY	table_dataProperty_8
http://www.owl-ontologies.com/Ontology1207768242.owl#StockExchangeList	CONCEPT	table_concept_6
http://www.owl-ontologies.com/Ontology1207768242.owl#Person	CONCEPT	table_concept_5
http://www.owl-ontologies.com/Ontology1207768242.owl#amountOfShares	DATAPROPERTY	table_dataProperty_7
http://www.owl-ontologies.com/Ontology1207768242.owl#inverse_test2	OBJECTPROPERTY	table_objectProperty_4
http://www.owl-ontologies.com/Ontology1207768242.owl#inCountry	DATAPROPERTY	table_dataProperty_1
http://www.owl-ontologies.com/Ontology1207768242.owl#Offer	CONCEPT	table_concept_1
http://www.owl-ontologies.com/Ontology1207768242.owl#inverse_of_test1	OBJECTPROPERTY	table_objectProperty_1
http://www.owl-ontologies.com/Ontology1207768242.owl#listdate	DATAPROPERTY	table_dataProperty_2
http://www.owl-ontologies.com/Ontology1207768242.owl#lastName	DATAPROPERTY	table_dataProperty_3
http://www.owl-ontologies.com/Ontology1207768242.owl#LegalPerson	CONCEPT	table_concept_2
http://www.owl-ontologies.com/Ontology1207768242.owl#ssn	DATAPROPERTY	table_dataProperty_4
http://www.owl-ontologies.com/Ontology1207768242.owl#marketShares	DATAPROPERTY	table_dataProperty_5
http://www.owl-ontologies.com/Ontology1207768242.owl#listsStock	OBJECTPROPERTY	table_objectProperty_2
http://www.owl-ontologies.com/Ontology1207768242.owl#isTradedIn	OBJECTPROPERTY	table_objectProperty_3
http://www.owl-ontologies.com/Ontology1207768242.owl#Dealer	CONCEPT	table_concept_3
http://www.owl-ontologies.com/Ontology1207768242.owl#FinantialInstrument	CONCEPT	table_concept_4
http://www.owl-ontologies.com/Ontology1207768242.owl#financialInstrumentID	DATAPROPERTY	table_dataProperty_6
http://www.owl-ontologies.com/Ontology1207768242.owl#netWorth	DATAPROPERTY	table_dataProperty_14
http://www.owl-ontologies.com/Ontology1207768242.owl#StockExchangeMember	CONCEPT	table_concept_7
http://www.owl-ontologies.com/Ontology1207768242.owl#isExecutedFor	OBJECTPROPERTY	table_objectProperty_7
http://www.owl-ontologies.com/Ontology1207768242.owl#transactionDate	DATAPROPERTY	table_dataProperty_15
http://www.owl-ontologies.com/Ontology1207768242.owl#Stock	CONCEPT	table_concept_8
http://www.owl-ontologies.com/Ontology1207768242.owl#Address	CONCEPT	table_concept_9
http://www.owl-ontologies.com/Ontology1207768242.owl#inState	DATAPROPERTY	table_dataProperty_16
http://www.owl-ontologies.com/Ontology1207768242.owl#companyName	DATAPROPERTY	table_dataProperty_17
http://www.owl-ontologies.com/Ontology1207768242.owl#Acquisition	CONCEPT	table_concept_10
http://www.owl-ontologies.com/Ontology1207768242.owl#StockTrader	CONCEPT	table_concept_11
http://www.owl-ontologies.com/Ontology1207768242.owl#belongsToCompany	OBJECTPROPERTY	table_objectProperty_8
http://www.owl-ontologies.com/Ontology1207768242.owl#test2	OBJECTPROPERTY	table_objectProperty_9
http://www.owl-ontologies.com/Ontology1207768242.owl#StockBroker	CONCEPT	table_concept_12
http://www.owl-ontologies.com/Ontology1207768242.owl#Investor	CONCEPT	table_concept_13
http://www.owl-ontologies.com/Ontology1207768242.owl#inverseofhasAddress	OBJECTPROPERTY	table_objectProperty_10
http://www.owl-ontologies.com/Ontology1207768242.owl#hasStock	OBJECTPROPERTY	table_objectProperty_11
http://www.owl-ontologies.com/Ontology1207768242.owl#tradesOnBehalfOf	OBJECTPROPERTY	table_objectProperty_12
http://www.owl-ontologies.com/Ontology1207768242.owl#PhysicalPerson	CONCEPT	table_concept_14
http://www.owl-ontologies.com/Ontology1207768242.owl#personID	DATAPROPERTY	table_dataProperty_18
http://www.owl-ontologies.com/Ontology1207768242.owl#usesBroker	OBJECTPROPERTY	table_objectProperty_13
http://www.owl-ontologies.com/Ontology1207768242.owl#involvesInstrument	OBJECTPROPERTY	table_objectProperty_14
http://www.owl-ontologies.com/Ontology1207768242.owl#Trader	CONCEPT	table_concept_15
http://www.owl-ontologies.com/Ontology1207768242.owl#transactionID	DATAPROPERTY	table_dataProperty_19
http://www.owl-ontologies.com/Ontology1207768242.owl#hasAddress	OBJECTPROPERTY	table_objectProperty_15
\.


--
-- TOC entry 2093 (class 0 OID 17764)
-- Dependencies: 1649
-- Data for Name: stockbooklist; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY stockbooklist (date, stockid) FROM stdin;
2008-04-01	661
2008-04-02	662
2008-04-03	663
2008-04-04	664
2008-04-05	665
2008-04-06	666
2008-04-07	667
2008-04-08	668
2008-04-09	669
\.


--
-- TOC entry 2092 (class 0 OID 17741)
-- Dependencies: 1648
-- Data for Name: stockinformation; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY stockinformation (id, numberofshares, sharetype, companyid) FROM stdin;
661	100	f	211
660	100	f	211
662	100	f	211
663	100	f	211
664	100	f	211
665	100	t	211
666	100	t	211
667	100	t	211
669	100	t	211
668	100	t	211
\.


--
-- TOC entry 2095 (class 0 OID 51902)
-- Dependencies: 1651
-- Data for Name: table_concept_1; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_concept_1 (term0) FROM stdin;
\.


--
-- TOC entry 2127 (class 0 OID 52094)
-- Dependencies: 1683
-- Data for Name: table_concept_10; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_concept_10 (term0) FROM stdin;
\.


--
-- TOC entry 2128 (class 0 OID 52100)
-- Dependencies: 1684
-- Data for Name: table_concept_11; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_concept_11 (term0) FROM stdin;
\.


--
-- TOC entry 2131 (class 0 OID 52118)
-- Dependencies: 1687
-- Data for Name: table_concept_12; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_concept_12 (term0) FROM stdin;
\.


--
-- TOC entry 2132 (class 0 OID 52124)
-- Dependencies: 1688
-- Data for Name: table_concept_13; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_concept_13 (term0) FROM stdin;
\.


--
-- TOC entry 2136 (class 0 OID 52148)
-- Dependencies: 1692
-- Data for Name: table_concept_14; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_concept_14 (term0) FROM stdin;
\.


--
-- TOC entry 2140 (class 0 OID 52172)
-- Dependencies: 1696
-- Data for Name: table_concept_15; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_concept_15 (term0) FROM stdin;
\.


--
-- TOC entry 2144 (class 0 OID 52196)
-- Dependencies: 1700
-- Data for Name: table_concept_16; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_concept_16 (term0) FROM stdin;
\.


--
-- TOC entry 2147 (class 0 OID 52214)
-- Dependencies: 1703
-- Data for Name: table_concept_17; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_concept_17 (term0) FROM stdin;
\.


--
-- TOC entry 2099 (class 0 OID 51926)
-- Dependencies: 1655
-- Data for Name: table_concept_2; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_concept_2 (term0) FROM stdin;
\.


--
-- TOC entry 2104 (class 0 OID 51956)
-- Dependencies: 1660
-- Data for Name: table_concept_3; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_concept_3 (term0) FROM stdin;
\.


--
-- TOC entry 2105 (class 0 OID 51962)
-- Dependencies: 1661
-- Data for Name: table_concept_4; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_concept_4 (term0) FROM stdin;
\.


--
-- TOC entry 2109 (class 0 OID 51986)
-- Dependencies: 1665
-- Data for Name: table_concept_5; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_concept_5 (term0) FROM stdin;
\.


--
-- TOC entry 2110 (class 0 OID 51992)
-- Dependencies: 1666
-- Data for Name: table_concept_6; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_concept_6 (term0) FROM stdin;
\.


--
-- TOC entry 2120 (class 0 OID 52052)
-- Dependencies: 1676
-- Data for Name: table_concept_7; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_concept_7 (term0) FROM stdin;
\.


--
-- TOC entry 2123 (class 0 OID 52070)
-- Dependencies: 1679
-- Data for Name: table_concept_8; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_concept_8 (term0) FROM stdin;
\.


--
-- TOC entry 2124 (class 0 OID 52076)
-- Dependencies: 1680
-- Data for Name: table_concept_9; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_concept_9 (term0) FROM stdin;
http://www.owl-ontologies.com/Ontology1207768242.owl#mariano-address
http://www.owl-ontologies.com/Ontology1207768242.owl#mariano-address-2
\.


--
-- TOC entry 2094 (class 0 OID 51896)
-- Dependencies: 1650
-- Data for Name: table_dataproperty_1; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_dataproperty_1 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2114 (class 0 OID 52016)
-- Dependencies: 1670
-- Data for Name: table_dataproperty_10; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_dataproperty_10 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2116 (class 0 OID 52028)
-- Dependencies: 1672
-- Data for Name: table_dataproperty_11; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_dataproperty_11 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2117 (class 0 OID 52034)
-- Dependencies: 1673
-- Data for Name: table_dataproperty_12; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_dataproperty_12 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2118 (class 0 OID 52040)
-- Dependencies: 1674
-- Data for Name: table_dataproperty_13; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_dataproperty_13 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2119 (class 0 OID 52046)
-- Dependencies: 1675
-- Data for Name: table_dataproperty_14; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_dataproperty_14 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2122 (class 0 OID 52064)
-- Dependencies: 1678
-- Data for Name: table_dataproperty_15; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_dataproperty_15 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2125 (class 0 OID 52082)
-- Dependencies: 1681
-- Data for Name: table_dataproperty_16; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_dataproperty_16 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2126 (class 0 OID 52088)
-- Dependencies: 1682
-- Data for Name: table_dataproperty_17; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_dataproperty_17 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2137 (class 0 OID 52154)
-- Dependencies: 1693
-- Data for Name: table_dataproperty_18; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_dataproperty_18 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2141 (class 0 OID 52178)
-- Dependencies: 1697
-- Data for Name: table_dataproperty_19; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_dataproperty_19 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2097 (class 0 OID 51914)
-- Dependencies: 1653
-- Data for Name: table_dataproperty_2; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_dataproperty_2 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2143 (class 0 OID 52190)
-- Dependencies: 1699
-- Data for Name: table_dataproperty_20; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_dataproperty_20 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2146 (class 0 OID 52208)
-- Dependencies: 1702
-- Data for Name: table_dataproperty_21; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_dataproperty_21 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2098 (class 0 OID 51920)
-- Dependencies: 1654
-- Data for Name: table_dataproperty_3; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_dataproperty_3 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2100 (class 0 OID 51932)
-- Dependencies: 1656
-- Data for Name: table_dataproperty_4; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_dataproperty_4 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2101 (class 0 OID 51938)
-- Dependencies: 1657
-- Data for Name: table_dataproperty_5; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_dataproperty_5 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2106 (class 0 OID 51968)
-- Dependencies: 1662
-- Data for Name: table_dataproperty_6; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_dataproperty_6 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2108 (class 0 OID 51980)
-- Dependencies: 1664
-- Data for Name: table_dataproperty_7; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_dataproperty_7 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2111 (class 0 OID 51998)
-- Dependencies: 1667
-- Data for Name: table_dataproperty_8; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_dataproperty_8 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2113 (class 0 OID 52010)
-- Dependencies: 1669
-- Data for Name: table_dataproperty_9; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_dataproperty_9 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2096 (class 0 OID 51908)
-- Dependencies: 1652
-- Data for Name: table_objectproperty_1; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_objectproperty_1 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2133 (class 0 OID 52130)
-- Dependencies: 1689
-- Data for Name: table_objectproperty_10; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_objectproperty_10 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2134 (class 0 OID 52136)
-- Dependencies: 1690
-- Data for Name: table_objectproperty_11; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_objectproperty_11 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2135 (class 0 OID 52142)
-- Dependencies: 1691
-- Data for Name: table_objectproperty_12; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_objectproperty_12 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2138 (class 0 OID 52160)
-- Dependencies: 1694
-- Data for Name: table_objectproperty_13; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_objectproperty_13 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2139 (class 0 OID 52166)
-- Dependencies: 1695
-- Data for Name: table_objectproperty_14; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_objectproperty_14 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2142 (class 0 OID 52184)
-- Dependencies: 1698
-- Data for Name: table_objectproperty_15; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_objectproperty_15 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2145 (class 0 OID 52202)
-- Dependencies: 1701
-- Data for Name: table_objectproperty_16; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_objectproperty_16 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2102 (class 0 OID 51944)
-- Dependencies: 1658
-- Data for Name: table_objectproperty_2; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_objectproperty_2 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2103 (class 0 OID 51950)
-- Dependencies: 1659
-- Data for Name: table_objectproperty_3; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_objectproperty_3 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2107 (class 0 OID 51974)
-- Dependencies: 1663
-- Data for Name: table_objectproperty_4; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_objectproperty_4 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2112 (class 0 OID 52004)
-- Dependencies: 1668
-- Data for Name: table_objectproperty_5; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_objectproperty_5 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2115 (class 0 OID 52022)
-- Dependencies: 1671
-- Data for Name: table_objectproperty_6; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_objectproperty_6 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2121 (class 0 OID 52058)
-- Dependencies: 1677
-- Data for Name: table_objectproperty_7; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_objectproperty_7 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2129 (class 0 OID 52106)
-- Dependencies: 1685
-- Data for Name: table_objectproperty_8; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_objectproperty_8 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2130 (class 0 OID 52112)
-- Dependencies: 1686
-- Data for Name: table_objectproperty_9; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY table_objectproperty_9 (term0, term1) FROM stdin;
\.


--
-- TOC entry 2091 (class 0 OID 17703)
-- Dependencies: 1647
-- Data for Name: transaction; Type: TABLE DATA; Schema: public; Owner: stock
--

COPY transaction (id, date, stockid, type, brokerid, forclientid, forcompanyid) FROM stdin;
3331	2008-04-01	661	t	112	111	\N
3332	2008-04-02	662	t	112	111	\N
3333	2008-04-03	663	t	112	\N	212
3334	2008-04-14	663	t	113	\N	\N
\.


--
-- TOC entry 1972 (class 2606 OID 17301)
-- Dependencies: 1642 1642
-- Name: address_pkey; Type: CONSTRAINT; Schema: public; Owner: stock; Tablespace: 
--

ALTER TABLE ONLY address
    ADD CONSTRAINT address_pkey PRIMARY KEY (id);


--
-- TOC entry 1974 (class 2606 OID 17423)
-- Dependencies: 1643 1643
-- Name: broker_pkey; Type: CONSTRAINT; Schema: public; Owner: stock; Tablespace: 
--

ALTER TABLE ONLY broker
    ADD CONSTRAINT broker_pkey PRIMARY KEY (id);


--
-- TOC entry 1978 (class 2606 OID 17552)
-- Dependencies: 1645 1645
-- Name: client_pkey; Type: CONSTRAINT; Schema: public; Owner: stock; Tablespace: 
--

ALTER TABLE ONLY client
    ADD CONSTRAINT client_pkey PRIMARY KEY (id);


--
-- TOC entry 1980 (class 2606 OID 17681)
-- Dependencies: 1646 1646
-- Name: company_pkey; Type: CONSTRAINT; Schema: public; Owner: stock; Tablespace: 
--

ALTER TABLE ONLY company
    ADD CONSTRAINT company_pkey PRIMARY KEY (id);


--
-- TOC entry 1989 (class 2606 OID 17768)
-- Dependencies: 1649 1649
-- Name: stockbooklist_pkey; Type: CONSTRAINT; Schema: public; Owner: stock; Tablespace: 
--

ALTER TABLE ONLY stockbooklist
    ADD CONSTRAINT stockbooklist_pkey PRIMARY KEY (date);


--
-- TOC entry 1987 (class 2606 OID 17745)
-- Dependencies: 1648 1648
-- Name: stockinformation_pkey; Type: CONSTRAINT; Schema: public; Owner: stock; Tablespace: 
--

ALTER TABLE ONLY stockinformation
    ADD CONSTRAINT stockinformation_pkey PRIMARY KEY (id);


--
-- TOC entry 1984 (class 2606 OID 17707)
-- Dependencies: 1647 1647
-- Name: transaction_pkey; Type: CONSTRAINT; Schema: public; Owner: stock; Tablespace: 
--

ALTER TABLE ONLY transaction
    ADD CONSTRAINT transaction_pkey PRIMARY KEY (id);


--
-- TOC entry 1981 (class 1259 OID 29724)
-- Dependencies: 1646
-- Name: fki_adress; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX fki_adress ON company USING btree (addressid);


--
-- TOC entry 1976 (class 1259 OID 29730)
-- Dependencies: 1644
-- Name: fki_broker; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX fki_broker ON brokerworksfor USING btree (brokerid);


--
-- TOC entry 1975 (class 1259 OID 29736)
-- Dependencies: 1643
-- Name: fki_brokerAdress; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX "fki_brokerAdress" ON broker USING btree (addressid);


--
-- TOC entry 1985 (class 1259 OID 29718)
-- Dependencies: 1648
-- Name: fki_company; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX fki_company ON stockinformation USING btree (companyid);


--
-- TOC entry 1982 (class 1259 OID 29742)
-- Dependencies: 1647
-- Name: fki_trasactionbroker; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX fki_trasactionbroker ON transaction USING btree (brokerid);


--
-- TOC entry 1990 (class 1259 OID 52259)
-- Dependencies: 1650
-- Name: index1; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index1 ON table_dataproperty_1 USING btree (term0);


--
-- TOC entry 1999 (class 1259 OID 52303)
-- Dependencies: 1655
-- Name: index10; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index10 ON table_concept_2 USING btree (term0);


--
-- TOC entry 2000 (class 1259 OID 52308)
-- Dependencies: 1656
-- Name: index11; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index11 ON table_dataproperty_4 USING btree (term0);


--
-- TOC entry 2001 (class 1259 OID 52299)
-- Dependencies: 1656
-- Name: index12; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index12 ON table_dataproperty_4 USING btree (term1);


--
-- TOC entry 2002 (class 1259 OID 52230)
-- Dependencies: 1657
-- Name: index13; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index13 ON table_dataproperty_5 USING btree (term0);


--
-- TOC entry 2003 (class 1259 OID 52229)
-- Dependencies: 1657
-- Name: index14; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index14 ON table_dataproperty_5 USING btree (term1);


--
-- TOC entry 2004 (class 1259 OID 52285)
-- Dependencies: 1658
-- Name: index15; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index15 ON table_objectproperty_2 USING btree (term0);


--
-- TOC entry 2005 (class 1259 OID 52310)
-- Dependencies: 1658
-- Name: index16; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index16 ON table_objectproperty_2 USING btree (term1);


--
-- TOC entry 2006 (class 1259 OID 52258)
-- Dependencies: 1659
-- Name: index17; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index17 ON table_objectproperty_3 USING btree (term0);


--
-- TOC entry 2007 (class 1259 OID 52316)
-- Dependencies: 1659
-- Name: index18; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index18 ON table_objectproperty_3 USING btree (term1);


--
-- TOC entry 2008 (class 1259 OID 52257)
-- Dependencies: 1660
-- Name: index19; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index19 ON table_concept_3 USING btree (term0);


--
-- TOC entry 1991 (class 1259 OID 52278)
-- Dependencies: 1650
-- Name: index2; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index2 ON table_dataproperty_1 USING btree (term1);


--
-- TOC entry 2009 (class 1259 OID 52256)
-- Dependencies: 1661
-- Name: index20; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index20 ON table_concept_4 USING btree (term0);


--
-- TOC entry 2010 (class 1259 OID 52268)
-- Dependencies: 1662
-- Name: index21; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index21 ON table_dataproperty_6 USING btree (term0);


--
-- TOC entry 2011 (class 1259 OID 52282)
-- Dependencies: 1662
-- Name: index22; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index22 ON table_dataproperty_6 USING btree (term1);


--
-- TOC entry 2012 (class 1259 OID 52300)
-- Dependencies: 1663
-- Name: index23; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index23 ON table_objectproperty_4 USING btree (term0);


--
-- TOC entry 2013 (class 1259 OID 52284)
-- Dependencies: 1663
-- Name: index24; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index24 ON table_objectproperty_4 USING btree (term1);


--
-- TOC entry 2014 (class 1259 OID 52271)
-- Dependencies: 1664
-- Name: index25; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index25 ON table_dataproperty_7 USING btree (term0);


--
-- TOC entry 2015 (class 1259 OID 52226)
-- Dependencies: 1664
-- Name: index26; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index26 ON table_dataproperty_7 USING btree (term1);


--
-- TOC entry 2016 (class 1259 OID 52269)
-- Dependencies: 1665
-- Name: index27; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index27 ON table_concept_5 USING btree (term0);


--
-- TOC entry 2017 (class 1259 OID 52228)
-- Dependencies: 1666
-- Name: index28; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index28 ON table_concept_6 USING btree (term0);


--
-- TOC entry 2018 (class 1259 OID 52309)
-- Dependencies: 1667
-- Name: index29; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index29 ON table_dataproperty_8 USING btree (term0);


--
-- TOC entry 1992 (class 1259 OID 52315)
-- Dependencies: 1651
-- Name: index3; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index3 ON table_concept_1 USING btree (term0);


--
-- TOC entry 2019 (class 1259 OID 52304)
-- Dependencies: 1667
-- Name: index30; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index30 ON table_dataproperty_8 USING btree (term1);


--
-- TOC entry 2020 (class 1259 OID 52249)
-- Dependencies: 1668
-- Name: index31; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index31 ON table_objectproperty_5 USING btree (term0);


--
-- TOC entry 2021 (class 1259 OID 52239)
-- Dependencies: 1668
-- Name: index32; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index32 ON table_objectproperty_5 USING btree (term1);


--
-- TOC entry 2022 (class 1259 OID 52264)
-- Dependencies: 1669
-- Name: index33; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index33 ON table_dataproperty_9 USING btree (term0);


--
-- TOC entry 2023 (class 1259 OID 52240)
-- Dependencies: 1669
-- Name: index34; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index34 ON table_dataproperty_9 USING btree (term1);


--
-- TOC entry 2024 (class 1259 OID 52312)
-- Dependencies: 1670
-- Name: index35; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index35 ON table_dataproperty_10 USING btree (term0);


--
-- TOC entry 2025 (class 1259 OID 52236)
-- Dependencies: 1670
-- Name: index36; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index36 ON table_dataproperty_10 USING btree (term1);


--
-- TOC entry 2026 (class 1259 OID 52288)
-- Dependencies: 1671
-- Name: index37; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index37 ON table_objectproperty_6 USING btree (term0);


--
-- TOC entry 2027 (class 1259 OID 52252)
-- Dependencies: 1671
-- Name: index38; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index38 ON table_objectproperty_6 USING btree (term1);


--
-- TOC entry 2028 (class 1259 OID 52274)
-- Dependencies: 1672
-- Name: index39; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index39 ON table_dataproperty_11 USING btree (term0);


--
-- TOC entry 1993 (class 1259 OID 52273)
-- Dependencies: 1652
-- Name: index4; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index4 ON table_objectproperty_1 USING btree (term0);


--
-- TOC entry 2029 (class 1259 OID 52291)
-- Dependencies: 1672
-- Name: index40; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index40 ON table_dataproperty_11 USING btree (term1);


--
-- TOC entry 2030 (class 1259 OID 52241)
-- Dependencies: 1673
-- Name: index41; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index41 ON table_dataproperty_12 USING btree (term0);


--
-- TOC entry 2031 (class 1259 OID 52313)
-- Dependencies: 1673
-- Name: index42; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index42 ON table_dataproperty_12 USING btree (term1);


--
-- TOC entry 2032 (class 1259 OID 52314)
-- Dependencies: 1674
-- Name: index43; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index43 ON table_dataproperty_13 USING btree (term0);


--
-- TOC entry 2033 (class 1259 OID 52295)
-- Dependencies: 1674
-- Name: index44; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index44 ON table_dataproperty_13 USING btree (term1);


--
-- TOC entry 2034 (class 1259 OID 52260)
-- Dependencies: 1675
-- Name: index45; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index45 ON table_dataproperty_14 USING btree (term0);


--
-- TOC entry 2035 (class 1259 OID 52251)
-- Dependencies: 1675
-- Name: index46; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index46 ON table_dataproperty_14 USING btree (term1);


--
-- TOC entry 2036 (class 1259 OID 52292)
-- Dependencies: 1676
-- Name: index47; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index47 ON table_concept_7 USING btree (term0);


--
-- TOC entry 2037 (class 1259 OID 52233)
-- Dependencies: 1677
-- Name: index48; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index48 ON table_objectproperty_7 USING btree (term0);


--
-- TOC entry 2038 (class 1259 OID 52244)
-- Dependencies: 1677
-- Name: index49; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index49 ON table_objectproperty_7 USING btree (term1);


--
-- TOC entry 1994 (class 1259 OID 52231)
-- Dependencies: 1652
-- Name: index5; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index5 ON table_objectproperty_1 USING btree (term1);


--
-- TOC entry 2039 (class 1259 OID 52263)
-- Dependencies: 1678
-- Name: index50; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index50 ON table_dataproperty_15 USING btree (term0);


--
-- TOC entry 2040 (class 1259 OID 52307)
-- Dependencies: 1678
-- Name: index51; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index51 ON table_dataproperty_15 USING btree (term1);


--
-- TOC entry 2041 (class 1259 OID 52238)
-- Dependencies: 1679
-- Name: index52; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index52 ON table_concept_8 USING btree (term0);


--
-- TOC entry 2042 (class 1259 OID 52311)
-- Dependencies: 1680
-- Name: index53; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index53 ON table_concept_9 USING btree (term0);


--
-- TOC entry 2043 (class 1259 OID 52290)
-- Dependencies: 1681
-- Name: index54; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index54 ON table_dataproperty_16 USING btree (term0);


--
-- TOC entry 2044 (class 1259 OID 52267)
-- Dependencies: 1681
-- Name: index55; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index55 ON table_dataproperty_16 USING btree (term1);


--
-- TOC entry 2045 (class 1259 OID 52246)
-- Dependencies: 1682
-- Name: index56; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index56 ON table_dataproperty_17 USING btree (term0);


--
-- TOC entry 2046 (class 1259 OID 52277)
-- Dependencies: 1682
-- Name: index57; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index57 ON table_dataproperty_17 USING btree (term1);


--
-- TOC entry 2047 (class 1259 OID 52305)
-- Dependencies: 1683
-- Name: index58; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index58 ON table_concept_10 USING btree (term0);


--
-- TOC entry 2048 (class 1259 OID 52298)
-- Dependencies: 1684
-- Name: index59; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index59 ON table_concept_11 USING btree (term0);


--
-- TOC entry 1995 (class 1259 OID 52262)
-- Dependencies: 1653
-- Name: index6; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index6 ON table_dataproperty_2 USING btree (term0);


--
-- TOC entry 2049 (class 1259 OID 52283)
-- Dependencies: 1685
-- Name: index60; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index60 ON table_objectproperty_8 USING btree (term0);


--
-- TOC entry 2050 (class 1259 OID 52270)
-- Dependencies: 1685
-- Name: index61; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index61 ON table_objectproperty_8 USING btree (term1);


--
-- TOC entry 2051 (class 1259 OID 52296)
-- Dependencies: 1686
-- Name: index62; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index62 ON table_objectproperty_9 USING btree (term0);


--
-- TOC entry 2052 (class 1259 OID 52237)
-- Dependencies: 1686
-- Name: index63; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index63 ON table_objectproperty_9 USING btree (term1);


--
-- TOC entry 2053 (class 1259 OID 52254)
-- Dependencies: 1687
-- Name: index64; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index64 ON table_concept_12 USING btree (term0);


--
-- TOC entry 2054 (class 1259 OID 52276)
-- Dependencies: 1688
-- Name: index65; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index65 ON table_concept_13 USING btree (term0);


--
-- TOC entry 2055 (class 1259 OID 52234)
-- Dependencies: 1689
-- Name: index66; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index66 ON table_objectproperty_10 USING btree (term0);


--
-- TOC entry 2056 (class 1259 OID 52306)
-- Dependencies: 1689
-- Name: index67; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index67 ON table_objectproperty_10 USING btree (term1);


--
-- TOC entry 2057 (class 1259 OID 52232)
-- Dependencies: 1690
-- Name: index68; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index68 ON table_objectproperty_11 USING btree (term0);


--
-- TOC entry 2058 (class 1259 OID 52248)
-- Dependencies: 1690
-- Name: index69; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index69 ON table_objectproperty_11 USING btree (term1);


--
-- TOC entry 1996 (class 1259 OID 52243)
-- Dependencies: 1653
-- Name: index7; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index7 ON table_dataproperty_2 USING btree (term1);


--
-- TOC entry 2059 (class 1259 OID 52247)
-- Dependencies: 1691
-- Name: index70; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index70 ON table_objectproperty_12 USING btree (term0);


--
-- TOC entry 2060 (class 1259 OID 52242)
-- Dependencies: 1691
-- Name: index71; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index71 ON table_objectproperty_12 USING btree (term1);


--
-- TOC entry 2061 (class 1259 OID 52287)
-- Dependencies: 1692
-- Name: index72; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index72 ON table_concept_14 USING btree (term0);


--
-- TOC entry 2062 (class 1259 OID 52286)
-- Dependencies: 1693
-- Name: index73; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index73 ON table_dataproperty_18 USING btree (term0);


--
-- TOC entry 2063 (class 1259 OID 52265)
-- Dependencies: 1693
-- Name: index74; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index74 ON table_dataproperty_18 USING btree (term1);


--
-- TOC entry 2064 (class 1259 OID 52227)
-- Dependencies: 1694
-- Name: index75; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index75 ON table_objectproperty_13 USING btree (term0);


--
-- TOC entry 2065 (class 1259 OID 52261)
-- Dependencies: 1694
-- Name: index76; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index76 ON table_objectproperty_13 USING btree (term1);


--
-- TOC entry 2066 (class 1259 OID 52253)
-- Dependencies: 1695
-- Name: index77; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index77 ON table_objectproperty_14 USING btree (term0);


--
-- TOC entry 2067 (class 1259 OID 52302)
-- Dependencies: 1695
-- Name: index78; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index78 ON table_objectproperty_14 USING btree (term1);


--
-- TOC entry 2068 (class 1259 OID 52245)
-- Dependencies: 1696
-- Name: index79; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index79 ON table_concept_15 USING btree (term0);


--
-- TOC entry 1997 (class 1259 OID 52250)
-- Dependencies: 1654
-- Name: index8; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index8 ON table_dataproperty_3 USING btree (term0);


--
-- TOC entry 2069 (class 1259 OID 52289)
-- Dependencies: 1697
-- Name: index80; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index80 ON table_dataproperty_19 USING btree (term0);


--
-- TOC entry 2070 (class 1259 OID 52279)
-- Dependencies: 1697
-- Name: index81; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index81 ON table_dataproperty_19 USING btree (term1);


--
-- TOC entry 2071 (class 1259 OID 52294)
-- Dependencies: 1698
-- Name: index82; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index82 ON table_objectproperty_15 USING btree (term0);


--
-- TOC entry 2072 (class 1259 OID 52272)
-- Dependencies: 1698
-- Name: index83; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index83 ON table_objectproperty_15 USING btree (term1);


--
-- TOC entry 2073 (class 1259 OID 52255)
-- Dependencies: 1699
-- Name: index84; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index84 ON table_dataproperty_20 USING btree (term0);


--
-- TOC entry 2074 (class 1259 OID 52297)
-- Dependencies: 1699
-- Name: index85; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index85 ON table_dataproperty_20 USING btree (term1);


--
-- TOC entry 2075 (class 1259 OID 52301)
-- Dependencies: 1700
-- Name: index86; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index86 ON table_concept_16 USING btree (term0);


--
-- TOC entry 2076 (class 1259 OID 52281)
-- Dependencies: 1701
-- Name: index87; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index87 ON table_objectproperty_16 USING btree (term0);


--
-- TOC entry 2077 (class 1259 OID 52266)
-- Dependencies: 1701
-- Name: index88; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index88 ON table_objectproperty_16 USING btree (term1);


--
-- TOC entry 2078 (class 1259 OID 52280)
-- Dependencies: 1702
-- Name: index89; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index89 ON table_dataproperty_21 USING btree (term0);


--
-- TOC entry 1998 (class 1259 OID 52235)
-- Dependencies: 1654
-- Name: index9; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index9 ON table_dataproperty_3 USING btree (term1);


--
-- TOC entry 2079 (class 1259 OID 52293)
-- Dependencies: 1702
-- Name: index90; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index90 ON table_dataproperty_21 USING btree (term1);


--
-- TOC entry 2080 (class 1259 OID 52275)
-- Dependencies: 1703
-- Name: index91; Type: INDEX; Schema: public; Owner: stock; Tablespace: 
--

CREATE INDEX index91 ON table_concept_17 USING btree (term0);


--
-- TOC entry 2083 (class 2606 OID 29719)
-- Dependencies: 1971 1646 1642
-- Name: fk_adress; Type: FK CONSTRAINT; Schema: public; Owner: stock
--

ALTER TABLE ONLY company
    ADD CONSTRAINT fk_adress FOREIGN KEY (addressid) REFERENCES address(id);


--
-- TOC entry 2082 (class 2606 OID 29725)
-- Dependencies: 1644 1973 1643
-- Name: fk_broker; Type: FK CONSTRAINT; Schema: public; Owner: stock
--

ALTER TABLE ONLY brokerworksfor
    ADD CONSTRAINT fk_broker FOREIGN KEY (brokerid) REFERENCES broker(id);


--
-- TOC entry 2081 (class 2606 OID 29731)
-- Dependencies: 1642 1971 1643
-- Name: fk_brokerAdress; Type: FK CONSTRAINT; Schema: public; Owner: stock
--

ALTER TABLE ONLY broker
    ADD CONSTRAINT "fk_brokerAdress" FOREIGN KEY (addressid) REFERENCES address(id);


--
-- TOC entry 2085 (class 2606 OID 29713)
-- Dependencies: 1646 1979 1648
-- Name: fk_company; Type: FK CONSTRAINT; Schema: public; Owner: stock
--

ALTER TABLE ONLY stockinformation
    ADD CONSTRAINT fk_company FOREIGN KEY (companyid) REFERENCES company(id);


--
-- TOC entry 2084 (class 2606 OID 29737)
-- Dependencies: 1973 1647 1643
-- Name: fk_trasactionbroker; Type: FK CONSTRAINT; Schema: public; Owner: stock
--

ALTER TABLE ONLY transaction
    ADD CONSTRAINT fk_trasactionbroker FOREIGN KEY (brokerid) REFERENCES broker(id);


--
-- TOC entry 2153 (class 0 OID 0)
-- Dependencies: 3
-- Name: public; Type: ACL; Schema: -; Owner: postgres
--

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON SCHEMA public FROM postgres;
GRANT ALL ON SCHEMA public TO postgres;
GRANT ALL ON SCHEMA public TO PUBLIC;


--
-- TOC entry 2154 (class 0 OID 0)
-- Dependencies: 1642
-- Name: address; Type: ACL; Schema: public; Owner: stock
--

REVOKE ALL ON TABLE address FROM PUBLIC;
REVOKE ALL ON TABLE address FROM stock;
GRANT ALL ON TABLE address TO stock;
GRANT SELECT ON TABLE address TO stockgroup;


--
-- TOC entry 2155 (class 0 OID 0)
-- Dependencies: 1643
-- Name: broker; Type: ACL; Schema: public; Owner: stock
--

REVOKE ALL ON TABLE broker FROM PUBLIC;
REVOKE ALL ON TABLE broker FROM stock;
GRANT ALL ON TABLE broker TO stock;
GRANT SELECT ON TABLE broker TO stockgroup;


--
-- TOC entry 2156 (class 0 OID 0)
-- Dependencies: 1644
-- Name: brokerworksfor; Type: ACL; Schema: public; Owner: stock
--

REVOKE ALL ON TABLE brokerworksfor FROM PUBLIC;
REVOKE ALL ON TABLE brokerworksfor FROM stock;
GRANT ALL ON TABLE brokerworksfor TO stock;
GRANT SELECT ON TABLE brokerworksfor TO stockgroup;


--
-- TOC entry 2157 (class 0 OID 0)
-- Dependencies: 1645
-- Name: client; Type: ACL; Schema: public; Owner: stock
--

REVOKE ALL ON TABLE client FROM PUBLIC;
REVOKE ALL ON TABLE client FROM stock;
GRANT ALL ON TABLE client TO stock;
GRANT SELECT ON TABLE client TO stockgroup;


--
-- TOC entry 2158 (class 0 OID 0)
-- Dependencies: 1646
-- Name: company; Type: ACL; Schema: public; Owner: stock
--

REVOKE ALL ON TABLE company FROM PUBLIC;
REVOKE ALL ON TABLE company FROM stock;
GRANT ALL ON TABLE company TO stock;
GRANT SELECT ON TABLE company TO stockgroup;


--
-- TOC entry 2159 (class 0 OID 0)
-- Dependencies: 1649
-- Name: stockbooklist; Type: ACL; Schema: public; Owner: stock
--

REVOKE ALL ON TABLE stockbooklist FROM PUBLIC;
REVOKE ALL ON TABLE stockbooklist FROM stock;
GRANT ALL ON TABLE stockbooklist TO stock;
GRANT SELECT ON TABLE stockbooklist TO stockgroup;


--
-- TOC entry 2160 (class 0 OID 0)
-- Dependencies: 1648
-- Name: stockinformation; Type: ACL; Schema: public; Owner: stock
--

REVOKE ALL ON TABLE stockinformation FROM PUBLIC;
REVOKE ALL ON TABLE stockinformation FROM stock;
GRANT ALL ON TABLE stockinformation TO stock;
GRANT SELECT ON TABLE stockinformation TO stockgroup;


--
-- TOC entry 2161 (class 0 OID 0)
-- Dependencies: 1647
-- Name: transaction; Type: ACL; Schema: public; Owner: stock
--

REVOKE ALL ON TABLE transaction FROM PUBLIC;
REVOKE ALL ON TABLE transaction FROM stock;
GRANT ALL ON TABLE transaction TO stock;
GRANT SELECT ON TABLE transaction TO stockgroup;


-- Completed on 2011-07-15 17:24:39 CEST

--
-- PostgreSQL database dump complete
--

