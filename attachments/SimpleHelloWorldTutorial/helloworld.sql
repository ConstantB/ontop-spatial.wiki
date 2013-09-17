
--
-- Name: person; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE person (
    pid character varying(5) NOT NULL,
    full_name character varying(50) NOT NULL
);


--
-- Name: says_hello; Type: TABLE; Schema: public; Owner: postgres; Tablespace: 
--

CREATE TABLE says_hello (
    id integer NOT NULL,
    pid_1 character varying(5) NOT NULL,
    pid_2 character varying(50) NOT NULL
);


--
-- Data for Name: person; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO person VALUES ('ID001', 'John Smith');
INSERT INTO person VALUES ('ID002', 'Mary Smith');
INSERT INTO person VALUES ('ID003', 'Adam Doe');


--
-- Data for Name: says_hello; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO says_hello VALUES (1, 'ID001', 'ID002');
INSERT INTO says_hello VALUES (2, 'ID003', 'ID002');


--
-- Name: GreetsTo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace: 
--

ALTER TABLE says_hello
    ADD CONSTRAINT "GreetsTo_pkey" PRIMARY KEY (id);


--
-- Name: Persons_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace: 
--

ALTER TABLE person
    ADD CONSTRAINT "Persons_pkey" PRIMARY KEY (pid);


--
-- Name: GreetsTo_receiver_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE says_hello
    ADD CONSTRAINT "GreetsTo_receiver_fkey" FOREIGN KEY (pid_2) REFERENCES person(pid);


--
-- Name: GreetsTo_sender_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE says_hello
    ADD CONSTRAINT "GreetsTo_sender_fkey" FOREIGN KEY (pid_1) REFERENCES person(pid);


                   