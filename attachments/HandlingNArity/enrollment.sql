

CREATE TABLE course (
    co_code integer NOT NULL,
    co_name character varying(100)
);



--
-- Name: grade; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE grade (
    co_code integer NOT NULL,
    st_code integer NOT NULL,
    sm_code integer DEFAULT 1 NOT NULL,
    gr_score character varying(1)
);



--
-- Name: semester; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE semester (
    sm_code integer NOT NULL,
    sm_year integer,
    sm_count integer,
    sm_season character varying(10),
    sm_start date NOT NULL
);



--
-- Name: student; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE student (
    st_code integer NOT NULL,
    st_firstname character varying(50) NOT NULL,
    st_lastname character varying(50)
);



--
-- Data for Name: course; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO course VALUES (1, 'Artificial Intelligence');
INSERT INTO course VALUES (2, 'Semantic Web Technology');
INSERT INTO course VALUES (3, 'Software Metrics');
INSERT INTO course VALUES (4, 'Project Management');
INSERT INTO course VALUES (5, 'Operating System');
INSERT INTO course VALUES (6, 'Calculus 1');
INSERT INTO course VALUES (7, 'Calculus 2');
INSERT INTO course VALUES (8, 'Statistics');
INSERT INTO course VALUES (9, 'Advanced Database');
INSERT INTO course VALUES (10, 'Internet Technology');
INSERT INTO course VALUES (11, 'Mobile Technology');
INSERT INTO course VALUES (12, 'Research Method');


--
-- Data for Name: grade; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO grade VALUES (12, 103, 20113, 'B');
INSERT INTO grade VALUES (12, 107, 20122, 'E');
INSERT INTO grade VALUES (12, 107, 20113, 'F');
INSERT INTO grade VALUES (1, 100, 20101, 'A');
INSERT INTO grade VALUES (1, 101, 20101, 'A');
INSERT INTO grade VALUES (2, 100, 20113, 'C');
INSERT INTO grade VALUES (2, 100, 20101, 'F');
INSERT INTO grade VALUES (3, 103, 20112, 'F');
INSERT INTO grade VALUES (3, 103, 20114, 'B');
INSERT INTO grade VALUES (1, 102, 20101, 'B');
INSERT INTO grade VALUES (1, 107, 20101, 'B');
INSERT INTO grade VALUES (2, 106, 20101, 'B');
INSERT INTO grade VALUES (2, 107, 20113, 'D');
INSERT INTO grade VALUES (3, 105, 20112, 'B');
INSERT INTO grade VALUES (3, 106, 20112, 'A');
INSERT INTO grade VALUES (4, 103, 20101, 'F');
INSERT INTO grade VALUES (4, 104, 20101, 'F');
INSERT INTO grade VALUES (4, 103, 20113, 'C');
INSERT INTO grade VALUES (4, 104, 20113, 'B');
INSERT INTO grade VALUES (6, 100, 20113, 'A');
INSERT INTO grade VALUES (6, 107, 20113, 'B');
INSERT INTO grade VALUES (7, 103, 20101, 'E');
INSERT INTO grade VALUES (8, 104, 20114, 'B');
INSERT INTO grade VALUES (8, 106, 20114, 'A');
INSERT INTO grade VALUES (8, 107, 20114, 'B');
INSERT INTO grade VALUES (9, 100, 20114, 'C');
INSERT INTO grade VALUES (9, 101, 20114, 'C');
INSERT INTO grade VALUES (9, 107, 20114, 'B');
INSERT INTO grade VALUES (12, 102, 20113, 'F');
INSERT INTO grade VALUES (12, 102, 20122, 'A');


--
-- Data for Name: semester; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO semester VALUES (20101, 2010, 1, 'Autumn', '2010-09-15');
INSERT INTO semester VALUES (20114, 2011, 4, 'Summer', '2011-07-03');
INSERT INTO semester VALUES (20113, 2011, 3, 'Spring', '2011-04-20');
INSERT INTO semester VALUES (20111, 2011, 1, 'Autumn', '2011-09-18');
INSERT INTO semester VALUES (20122, 2012, 2, 'Winter', '2012-01-18');
INSERT INTO semester VALUES (20112, 2011, 2, 'Winter', '2011-01-18');
INSERT INTO semester VALUES (20123, 2012, 3, 'Spring', '2012-04-15');
INSERT INTO semester VALUES (20124, 2012, 4, 'Summer', '2012-07-05');


--
-- Data for Name: student; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO student VALUES (100, 'John', 'Smith');
INSERT INTO student VALUES (101, 'Mary', 'London');
INSERT INTO student VALUES (102, 'Aaron', 'Flitch');
INSERT INTO student VALUES (103, 'Robert', 'Husky');
INSERT INTO student VALUES (104, 'Lily', 'Aldrin');
INSERT INTO student VALUES (105, 'Barney', 'Stinson');
INSERT INTO student VALUES (106, 'Sara', 'Watson');
INSERT INTO student VALUES (107, 'Emmy', 'Caldron');


--
-- Name: course_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace: 
--

ALTER TABLE course
    ADD CONSTRAINT course_pkey PRIMARY KEY (co_code);


--
-- Name: grade_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace: 
--

ALTER TABLE grade
    ADD CONSTRAINT grade_pkey PRIMARY KEY (co_code, st_code, sm_code);


--
-- Name: semester_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace: 
--

ALTER TABLE semester
    ADD CONSTRAINT semester_pkey PRIMARY KEY (sm_code);


--
-- Name: student_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace: 
--

ALTER TABLE student
    ADD CONSTRAINT student_pkey PRIMARY KEY (st_code);


--
-- Name: grade_co_code_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE grade
    ADD CONSTRAINT grade_co_code_fkey FOREIGN KEY (co_code) REFERENCES course(co_code);


--
-- Name: grade_sm_code_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE grade
    ADD CONSTRAINT grade_sm_code_fkey FOREIGN KEY (sm_code) REFERENCES semester(sm_code);


--
-- Name: grade_st_code_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE grade
    ADD CONSTRAINT grade_st_code_fkey FOREIGN KEY (st_code) REFERENCES student(st_code);



