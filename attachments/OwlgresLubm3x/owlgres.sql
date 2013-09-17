--
-- PostgreSQL database dump
--

SET statement_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SET check_function_bodies = false;
SET client_min_messages = warning;

--
-- Name: plpgsql; Type: EXTENSION; Schema: -; Owner: 
--

CREATE EXTENSION IF NOT EXISTS plpgsql WITH SCHEMA pg_catalog;


--
-- Name: EXTENSION plpgsql; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION plpgsql IS 'PL/pgSQL procedural language';


SET search_path = public, pg_catalog;

SET default_tablespace = '';

SET default_with_oids = false;

--
-- Name: annotation_to_literal; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE annotation_to_literal (
    annotation_role integer NOT NULL,
    individual integer NOT NULL,
    value text NOT NULL,
    datatype character varying(255) NOT NULL,
    language character varying(10) NOT NULL
);


ALTER TABLE public.annotation_to_literal OWNER TO postgres;

--
-- Name: annotation_to_resource; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE annotation_to_resource (
    annotation_role integer NOT NULL,
    a integer NOT NULL,
    b integer NOT NULL
);


ALTER TABLE public.annotation_to_resource OWNER TO postgres;

--
-- Name: concept_assertion; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE concept_assertion (
    concept integer NOT NULL,
    individual integer NOT NULL
);


ALTER TABLE public.concept_assertion OWNER TO postgres;

--
-- Name: data_role_assertion; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE data_role_assertion (
    data_role integer NOT NULL,
    individual integer NOT NULL,
    value text NOT NULL,
    datatype character varying(255) NOT NULL,
    language character varying(10) NOT NULL
);


ALTER TABLE public.data_role_assertion OWNER TO postgres;

--
-- Name: individual_name; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE individual_name (
    id integer NOT NULL,
    name text NOT NULL
);


ALTER TABLE public.individual_name OWNER TO postgres;

--
-- Name: object_role_assertion; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE object_role_assertion (
    object_role integer NOT NULL,
    a integer NOT NULL,
    b integer NOT NULL
);


ALTER TABLE public.object_role_assertion OWNER TO postgres;

--
-- Name: tbox_concept_inclusion; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE tbox_concept_inclusion (
    sub integer NOT NULL,
    super integer NOT NULL,
    positive boolean NOT NULL
);


ALTER TABLE public.tbox_concept_inclusion OWNER TO postgres;

--
-- Name: tbox_data_role_inclusion; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE tbox_data_role_inclusion (
    sub integer NOT NULL,
    super integer NOT NULL
);


ALTER TABLE public.tbox_data_role_inclusion OWNER TO postgres;

--
-- Name: tbox_name; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE tbox_name (
    id integer NOT NULL,
    type smallint NOT NULL,
    auxiliary boolean NOT NULL,
    frequency integer NOT NULL,
    name text NOT NULL
);


ALTER TABLE public.tbox_name OWNER TO postgres;

--
-- Name: tbox_object_role_inclusion; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE tbox_object_role_inclusion (
    sub integer NOT NULL,
    super integer NOT NULL
);


ALTER TABLE public.tbox_object_role_inclusion OWNER TO postgres;

--
-- Data for Name: annotation_to_literal; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY annotation_to_literal (annotation_role, individual, value, datatype, language) FROM stdin;
\.


--
-- Data for Name: annotation_to_resource; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY annotation_to_resource (annotation_role, a, b) FROM stdin;
\.


--
-- Data for Name: concept_assertion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY concept_assertion (concept, individual) FROM stdin;
\.


--
-- Data for Name: data_role_assertion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY data_role_assertion (data_role, individual, value, datatype, language) FROM stdin;
\.


--
-- Data for Name: individual_name; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY individual_name (id, name) FROM stdin;
\.


--
-- Data for Name: object_role_assertion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY object_role_assertion (object_role, a, b) FROM stdin;
\.


--
-- Data for Name: tbox_concept_inclusion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY tbox_concept_inclusion (sub, super, positive) FROM stdin;
1	127	t
1	86	t
1	218	t
-131	107	t
4	25	t
3	43	t
3	75	t
131	46	t
130	102	t
-130	83	t
6	111	t
5	72	t
5	100	t
7	6	t
7	114	t
132	38	t
8	4	t
8	92	t
-132	27	t
9	26	t
9	69	t
134	113	t
-134	87	t
10	41	t
10	215	t
10	62	t
-137	3	t
11	107	t
-138	43	t
-140	38	t
-139	129	t
140	27	t
142	87	t
12	107	t
12	125	t
-143	94	t
14	122	t
14	33	t
146	97	t
-146	43	t
148	45	t
-148	12	t
17	92	t
17	13	t
19	15	t
-155	33	t
155	33	t
159	102	t
23	191	t
23	73	t
23	36	t
23	56	t
-160	107	t
25	117	t
27	124	t
-172	69	t
-173	102	t
32	33	t
32	9	t
173	87	t
34	125	t
34	37	t
175	15	t
-175	38	t
37	57	t
44	121	t
44	58	t
45	46	t
47	98	t
47	87	t
48	111	t
48	232	t
48	38	t
-181	83	t
181	102	t
51	2	t
51	172	t
51	117	t
-182	114	t
182	102	t
185	73	t
-187	27	t
187	38	t
54	15	t
-188	126	t
188	73	t
56	183	t
56	102	t
56	114	t
56	48	t
60	89	t
-194	34	t
193	64	t
-193	107	t
194	87	t
195	50	t
-195	12	t
61	60	t
61	99	t
63	45	t
64	38	t
64	160	t
66	2	t
199	73	t
-199	126	t
-200	91	t
-201	73	t
201	33	t
68	111	t
68	38	t
68	143	t
70	31	t
70	224	t
70	62	t
70	118	t
71	89	t
202	73	t
-203	102	t
203	83	t
72	65	t
72	77	t
76	20	t
76	114	t
77	106	t
77	79	t
78	100	t
78	18	t
79	117	t
81	124	t
212	26	t
-212	87	t
85	76	t
85	36	t
-215	93	t
-216	90	t
86	2	t
86	213	t
86	102	t
-220	121	t
220	33	t
88	1	t
88	31	t
88	137	t
-221	12	t
221	92	t
89	15	t
90	91	t
90	33	t
91	26	t
91	94	t
92	106	t
92	25	t
94	124	t
-224	32	t
-226	107	t
226	25	t
-228	43	t
228	35	t
96	108	t
96	99	t
99	89	t
99	87	t
231	102	t
101	139	t
101	117	t
105	125	t
236	113	t
109	95	t
109	87	t
238	102	t
-238	83	t
-239	11	t
113	54	t
113	87	t
240	102	t
118	51	t
118	106	t
118	162	t
118	86	t
-241	124	t
-242	27	t
242	38	t
121	87	t
122	52	t
122	26	t
-244	107	t
-246	111	t
246	38	t
123	36	t
123	128	t
125	57	t
-248	84	t
126	33	t
126	83	t
248	121	t
2	244	t
2	38	t
-133	73	t
133	33	t
135	67	t
-135	121	t
136	38	t
13	25	t
144	38	t
145	67	t
-144	27	t
147	102	t
16	200	t
16	68	t
16	102	t
16	114	t
149	9	t
-149	34	t
151	38	t
150	73	t
152	121	t
-152	73	t
153	102	t
-153	83	t
18	53	t
18	77	t
154	38	t
20	111	t
21	121	t
21	47	t
22	15	t
-157	126	t
157	73	t
158	15	t
24	121	t
24	99	t
-161	38	t
161	124	t
26	124	t
-162	9	t
28	26	t
28	81	t
167	38	t
-169	102	t
169	26	t
-170	26	t
29	35	t
29	17	t
30	112	t
30	36	t
31	73	t
31	138	t
31	86	t
33	26	t
35	92	t
35	62	t
36	35	t
36	114	t
39	33	t
39	28	t
40	35	t
40	8	t
-176	43	t
-177	36	t
177	73	t
-178	102	t
41	106	t
41	184	t
41	101	t
178	26	t
43	12	t
43	105	t
42	66	t
42	86	t
-179	124	t
179	124	t
180	124	t
-180	38	t
49	111	t
50	64	t
50	237	t
50	102	t
-183	28	t
53	79	t
-184	120	t
52	124	t
-186	15	t
186	54	t
55	99	t
55	71	t
-191	39	t
58	19	t
58	87	t
59	31	t
59	42	t
192	121	t
196	36	t
62	106	t
62	204	t
62	73	t
198	54	t
65	79	t
67	121	t
67	113	t
69	124	t
-204	33	t
73	102	t
74	24	t
74	55	t
-205	124	t
205	124	t
75	11	t
75	12	t
80	22	t
80	87	t
206	69	t
-206	37	t
-207	33	t
207	33	t
209	26	t
208	114	t
-209	26	t
-210	126	t
210	73	t
82	96	t
82	24	t
84	34	t
84	105	t
83	26	t
83	27	t
-213	12	t
217	15	t
-217	37	t
87	15	t
-219	43	t
-218	75	t
219	63	t
93	120	t
93	33	t
225	124	t
-225	15	t
95	15	t
229	111	t
98	15	t
97	176	t
97	73	t
97	50	t
-232	81	t
100	77	t
100	62	t
102	38	t
103	121	t
103	80	t
104	73	t
104	16	t
104	36	t
104	216	t
106	170	t
106	102	t
106	117	t
107	57	t
108	89	t
-237	12	t
111	25	t
110	61	t
110	24	t
112	114	t
112	49	t
116	111	t
115	121	t
115	109	t
114	111	t
114	92	t
117	241	t
117	38	t
119	7	t
119	36	t
120	26	t
120	129	t
-245	73	t
243	32	t
-243	84	t
245	126	t
247	26	t
-247	26	t
127	2	t
127	239	t
249	73	t
128	116	t
128	114	t
129	124	t
\.


--
-- Data for Name: tbox_data_role_inclusion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY tbox_data_role_inclusion (sub, super) FROM stdin;
\.


--
-- Data for Name: tbox_name; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY tbox_name (id, type, auxiliary, frequency, name) FROM stdin;
1	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#GraduateStudent1xx
2	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Student2xx
3	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#GraduateCourse
4	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#PostDoc2xx
5	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#SystemsStaff
6	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#AssociateProfessor2xx
7	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#AssociateProfessor1xx
8	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#PostDoc1xx
9	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#ResearchGroup1xx
10	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Director
11	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#GraduateCourse2xx
12	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Course1xx
13	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Lecturer2xx
14	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Institute
15	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Publication2xx
16	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Dean1xx
17	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Lecturer1xx
18	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#ClericalStaff1xx
19	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#UnofficialPublication2xx
20	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#VisitingProfessor2xx
21	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Specification
22	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Book2xx
23	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Chair
24	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Article
25	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Faculty2xx
26	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Organization1xx
27	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#University2xx
28	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Department1xx
29	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Lecturer
30	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#FullProfessor
31	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Student
32	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#ResearchGroup
33	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Organization
34	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Research1xx
35	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Faculty
36	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Professor
37	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Research2xx
38	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Person2xx
39	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Department
40	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#PostDoc
41	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Director1xx
42	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#UndergraduateStudent1xx
43	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Course
44	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#UnofficialPublication
45	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Schedule1xx
46	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Schedule2xx
47	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Specification1xx
48	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Chair2xx
49	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#FullProfessor2xx
50	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#TeachingAssistant1xx
51	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#ResearchAssistant2xx
52	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Institute2xx
53	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#ClericalStaff2xx
54	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Software2xx
55	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#JournalArticle1xx
56	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Chair1xx
57	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Work2xx
58	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#UnofficialPublication1xx
59	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#UndergraduateStudent
60	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#TechnicalReport2xx
61	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#TechnicalReport1xx
62	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Employee
63	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Schedule
64	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#TeachingAssistant2xx
65	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#SystemsStaff2xx
66	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#UndergraduateStudent2xx
67	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Software
68	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Dean2xx
69	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#ResearchGroup2xx
70	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#ResearchAssistant
71	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#JournalArticle2xx
72	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#SystemsStaff1xx
73	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Person
74	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#JournalArticle
75	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#GraduateCourse1xx
76	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#VisitingProfessor1xx
77	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#AdministrativeStaff1xx
78	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#ClericalStaff
79	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#AdministrativeStaff2xx
80	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Book1xx
81	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Department2xx
82	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#ConferencePaper
83	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#University1xx
84	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Research
85	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#VisitingProfessor
86	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Student1xx
87	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Publication1xx
88	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#GraduateStudent
89	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Article2xx
90	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#College
91	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#College1xx
92	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Faculty1xx
93	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Program
94	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#College2xx
95	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Manual2xx
96	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#ConferencePaper1xx
97	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#TeachingAssistant
98	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Specification2xx
99	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Article1xx
100	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#AdministrativeStaff
101	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Director2xx
102	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Person1xx
103	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Book
104	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Dean
105	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Work
106	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Employee1xx
107	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Course2xx
108	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#ConferencePaper2xx
109	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Manual1xx
110	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#TechnicalReport
111	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Professor2xx
112	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#FullProfessor1xx
113	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Software1xx
114	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Professor1xx
115	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Manual
116	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#AssistantProfessor2xx
117	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Employee2xx
118	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#ResearchAssistant1xx
119	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#AssociateProfessor
120	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Program1xx
121	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Publication
122	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Institute1xx
123	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#AssistantProfessor
124	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Organization2xx
125	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Work1xx
126	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#University
127	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#GraduateStudent2xx
128	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#AssistantProfessor1xx
129	1	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#Program2xx
130	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#doctoralDegreeFrom1xx
131	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#listedCourse2xx
132	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#doctoralDegreeFrom2xx
133	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#member
134	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#softwareDocumentation1xx
135	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#softwareDocumentation
136	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#telephone2xx
137	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#takesCourse-21
138	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#takesCourse-4
139	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#headOf2xx-0
140	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#hasAlumnus2xx
141	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#officeNumber2xx
142	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#publicationDate1xx
143	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#headOf2xx-6
144	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#mastersDegreeFrom2xx
145	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#softwareVersion
146	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#teachingAssistantOf
147	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#emailAddress1xx
148	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#listedCourse1xx
149	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#researchProject1xx
150	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#title
151	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#age2xx
152	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#publicationAuthor
153	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#mastersDegreeFrom1xx
154	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#emailAddress2xx
155	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#affiliatedOrganizationOf
156	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#headOf1xx
157	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#mastersDegreeFrom
158	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#publicationDate2xx
159	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#title1xx
160	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#teachingAssistantOf2xx-14
161	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#affiliateOf2xx
162	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#worksFor1xx-20
163	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#takesCourse2xx
164	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#worksFor2xx
165	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#name2xx
166	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#takesCourse1xx
167	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#title2xx
168	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#memberOf1xx
169	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#affiliateOf1xx
170	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#worksFor1xx-19
171	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#worksFor1xx
172	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#worksFor2xx-22
173	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#publicationAuthor1xx
174	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#worksFor
175	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#publicationAuthor2xx
176	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#teachingAssistantOf-8
177	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#advisor
178	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#member1xx
179	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#affiliatedOrganizationOf2xx
180	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#member2xx
181	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#undergraduateDegreeFrom1xx
182	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#advisor1xx
183	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#headOf1xx-2
184	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#headOf1xx-1
185	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#age
186	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#softwareDocumentation2xx
187	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#degreeFrom2xx
188	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#undergraduateDegreeFrom
189	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#officeNumber
190	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#headOf2xx
191	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#headOf-7
192	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#publicationDate
193	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#teachingAssistantOf2xx
194	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#publicationResearch1xx
195	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#teachingAssistantOf1xx
196	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#tenured
197	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#officeNumber1xx
198	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#softwareVersion2xx
199	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#doctoralDegreeFrom
200	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#headOf1xx-13
201	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#affiliateOf
202	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#telephone
203	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#hasAlumnus1xx
204	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#worksFor-3
205	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#subOrganizationOf2xx
206	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#researchProject2xx
207	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#subOrganizationOf
208	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#tenured1xx
209	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#subOrganizationOf1xx
210	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#degreeFrom
211	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#researchInterest2xx
212	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#orgPublication1xx
213	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#takesCourse1xx-18
214	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#researchInterest1xx
215	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#headOf-15
216	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#headOf-12
217	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#publicationResearch2xx
218	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#takesCourse1xx-16
219	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#listedCourse
220	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#orgPublication
221	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#teacherOf1xx
222	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#takesCourse
223	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#researchInterest
224	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#worksFor-11
225	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#orgPublication2xx
226	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#teacherOf2xx
227	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#name
228	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#teacherOf
229	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#tenured2xx
230	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#memberOf
231	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#age1xx
232	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#headOf2xx-23
233	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#headOf
234	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#memberOf2xx
235	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#name1xx
236	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#softwareVersion1xx
237	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#teachingAssistantOf1xx-17
238	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#degreeFrom1xx
239	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#takesCourse2xx-10
240	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#telephone1xx
241	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#worksFor2xx-9
242	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#undergraduateDegreeFrom2xx
243	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#researchProject
244	2	t	0	tag:clarkparsia.com,2007:owlgres:artificial-role:http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#takesCourse2xx-5
245	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#hasAlumnus
246	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#advisor2xx
247	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#affiliatedOrganizationOf1xx
248	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#publicationResearch
249	2	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#emailAddress
250	3	f	0	http://www.lehigh.edu/~zhp2/2004/0401/univ-bench.owl#telephone1xx
251	4	f	0	http://www.w3.org/2000/01/rdf-schema#seeAlso
252	4	f	0	http://www.w3.org/2002/07/owl#backwardCompatibleWith
253	4	f	0	http://www.w3.org/2002/07/owl#versionInfo
254	4	f	0	http://www.w3.org/2002/07/owl#incompatibleWith
255	4	f	0	http://www.w3.org/2000/01/rdf-schema#comment
256	4	f	0	http://www.w3.org/2000/01/rdf-schema#label
257	4	f	0	http://www.w3.org/2002/07/owl#priorVersion
258	4	f	0	http://www.w3.org/2000/01/rdf-schema#isDefinedBy
\.


--
-- Data for Name: tbox_object_role_inclusion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY tbox_object_role_inclusion (sub, super) FROM stdin;
130	238
130	132
132	187
133	178
133	-230
134	186
135	134
137	222
138	222
139	190
140	-187
142	158
143	190
145	236
144	187
146	195
147	154
148	131
149	206
150	159
152	173
153	144
153	238
155	247
156	190
156	171
157	210
157	153
159	167
160	193
162	171
164	234
166	163
168	-178
168	234
169	161
171	164
171	168
170	171
173	175
172	164
174	171
174	230
176	146
177	182
178	180
178	-168
180	-234
181	242
181	238
182	246
183	156
184	156
185	231
187	-140
188	181
188	210
189	197
190	164
191	233
192	142
194	217
195	193
196	208
197	141
199	130
199	210
200	156
201	169
202	240
203	-238
203	140
204	174
207	209
209	205
208	229
210	-245
210	238
212	225
213	166
214	211
215	233
216	233
219	148
220	212
218	166
221	226
222	166
223	214
224	174
227	235
228	221
230	-133
230	168
231	151
233	156
233	174
232	190
234	-180
235	165
236	198
237	195
238	-203
238	187
240	136
239	163
241	164
242	187
245	203
245	-210
244	163
243	149
247	179
248	194
249	147
\.


--
-- Name: annotation_to_literal_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace: 
--

ALTER TABLE ONLY annotation_to_literal
    ADD CONSTRAINT annotation_to_literal_pkey PRIMARY KEY (annotation_role, individual, value, datatype, language);


--
-- Name: annotation_to_resource_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace: 
--

ALTER TABLE ONLY annotation_to_resource
    ADD CONSTRAINT annotation_to_resource_pkey PRIMARY KEY (annotation_role, a, b);


--
-- Name: concept_assertion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace: 
--

ALTER TABLE ONLY concept_assertion
    ADD CONSTRAINT concept_assertion_pkey PRIMARY KEY (concept, individual);


--
-- Name: data_role_assertion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace: 
--

ALTER TABLE ONLY data_role_assertion
    ADD CONSTRAINT data_role_assertion_pkey PRIMARY KEY (data_role, individual, value, datatype, language);


--
-- Name: individual_name_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace: 
--

ALTER TABLE ONLY individual_name
    ADD CONSTRAINT individual_name_pkey PRIMARY KEY (id);


--
-- Name: object_role_assertion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace: 
--

ALTER TABLE ONLY object_role_assertion
    ADD CONSTRAINT object_role_assertion_pkey PRIMARY KEY (object_role, a, b);


--
-- Name: tbox_concept_inclusion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace: 
--

ALTER TABLE ONLY tbox_concept_inclusion
    ADD CONSTRAINT tbox_concept_inclusion_pkey PRIMARY KEY (sub, super);


--
-- Name: tbox_data_role_inclusion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace: 
--

ALTER TABLE ONLY tbox_data_role_inclusion
    ADD CONSTRAINT tbox_data_role_inclusion_pkey PRIMARY KEY (sub, super);


--
-- Name: tbox_name_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace: 
--

ALTER TABLE ONLY tbox_name
    ADD CONSTRAINT tbox_name_pkey PRIMARY KEY (id);


--
-- Name: tbox_object_role_inclusion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace: 
--

ALTER TABLE ONLY tbox_object_role_inclusion
    ADD CONSTRAINT tbox_object_role_inclusion_pkey PRIMARY KEY (sub, super);


--
-- Name: annotation_to_literal_individual_role_idx; Type: INDEX; Schema: public; Owner: postgres; Tablespace: 
--

CREATE INDEX annotation_to_literal_individual_role_idx ON annotation_to_literal USING btree (individual, annotation_role);


--
-- Name: annotation_to_literal_role_idx; Type: INDEX; Schema: public; Owner: postgres; Tablespace: 
--

CREATE INDEX annotation_to_literal_role_idx ON annotation_to_literal USING btree (annotation_role);


--
-- Name: annotation_to_resource_a_role_idx; Type: INDEX; Schema: public; Owner: postgres; Tablespace: 
--

CREATE INDEX annotation_to_resource_a_role_idx ON annotation_to_resource USING btree (a, annotation_role);


--
-- Name: annotation_to_resource_b_role_idx; Type: INDEX; Schema: public; Owner: postgres; Tablespace: 
--

CREATE INDEX annotation_to_resource_b_role_idx ON annotation_to_resource USING btree (b, annotation_role);


--
-- Name: concept_assertion_concept_idx; Type: INDEX; Schema: public; Owner: postgres; Tablespace: 
--

CREATE INDEX concept_assertion_concept_idx ON concept_assertion USING btree (concept);


--
-- Name: data_role_assertion_individual_role_idx; Type: INDEX; Schema: public; Owner: postgres; Tablespace: 
--

CREATE INDEX data_role_assertion_individual_role_idx ON data_role_assertion USING btree (individual, data_role);


--
-- Name: data_role_assertion_role_idx; Type: INDEX; Schema: public; Owner: postgres; Tablespace: 
--

CREATE INDEX data_role_assertion_role_idx ON data_role_assertion USING btree (data_role);


--
-- Name: individual_name_name_idx; Type: INDEX; Schema: public; Owner: postgres; Tablespace: 
--

CREATE UNIQUE INDEX individual_name_name_idx ON individual_name USING btree (name);


--
-- Name: object_role_assertion_a_role_idx; Type: INDEX; Schema: public; Owner: postgres; Tablespace: 
--

CREATE INDEX object_role_assertion_a_role_idx ON object_role_assertion USING btree (a, object_role);


--
-- Name: object_role_assertion_b_role_idx; Type: INDEX; Schema: public; Owner: postgres; Tablespace: 
--

CREATE INDEX object_role_assertion_b_role_idx ON object_role_assertion USING btree (b, object_role);


--
-- Name: object_role_assertion_role_idx; Type: INDEX; Schema: public; Owner: postgres; Tablespace: 
--

CREATE INDEX object_role_assertion_role_idx ON object_role_assertion USING btree (object_role);


--
-- Name: annotation_to_literal_annotation_role_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY annotation_to_literal
    ADD CONSTRAINT annotation_to_literal_annotation_role_fkey FOREIGN KEY (annotation_role) REFERENCES tbox_name(id);


--
-- Name: annotation_to_literal_individual_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY annotation_to_literal
    ADD CONSTRAINT annotation_to_literal_individual_fkey FOREIGN KEY (individual) REFERENCES individual_name(id);


--
-- Name: annotation_to_resource_a_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY annotation_to_resource
    ADD CONSTRAINT annotation_to_resource_a_fkey FOREIGN KEY (a) REFERENCES individual_name(id);


--
-- Name: annotation_to_resource_annotation_role_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY annotation_to_resource
    ADD CONSTRAINT annotation_to_resource_annotation_role_fkey FOREIGN KEY (annotation_role) REFERENCES tbox_name(id);


--
-- Name: annotation_to_resource_b_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY annotation_to_resource
    ADD CONSTRAINT annotation_to_resource_b_fkey FOREIGN KEY (b) REFERENCES individual_name(id);


--
-- Name: concept_assertion_concept_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY concept_assertion
    ADD CONSTRAINT concept_assertion_concept_fkey FOREIGN KEY (concept) REFERENCES tbox_name(id);


--
-- Name: concept_assertion_individual_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY concept_assertion
    ADD CONSTRAINT concept_assertion_individual_fkey FOREIGN KEY (individual) REFERENCES individual_name(id);


--
-- Name: data_role_assertion_data_role_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY data_role_assertion
    ADD CONSTRAINT data_role_assertion_data_role_fkey FOREIGN KEY (data_role) REFERENCES tbox_name(id);


--
-- Name: data_role_assertion_individual_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY data_role_assertion
    ADD CONSTRAINT data_role_assertion_individual_fkey FOREIGN KEY (individual) REFERENCES individual_name(id);


--
-- Name: object_role_assertion_a_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY object_role_assertion
    ADD CONSTRAINT object_role_assertion_a_fkey FOREIGN KEY (a) REFERENCES individual_name(id);


--
-- Name: object_role_assertion_b_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY object_role_assertion
    ADD CONSTRAINT object_role_assertion_b_fkey FOREIGN KEY (b) REFERENCES individual_name(id);


--
-- Name: object_role_assertion_object_role_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY object_role_assertion
    ADD CONSTRAINT object_role_assertion_object_role_fkey FOREIGN KEY (object_role) REFERENCES tbox_name(id);


--
-- Name: public; Type: ACL; Schema: -; Owner: postgres
--

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON SCHEMA public FROM postgres;
GRANT ALL ON SCHEMA public TO postgres;
GRANT ALL ON SCHEMA public TO PUBLIC;


--
-- PostgreSQL database dump complete
--

