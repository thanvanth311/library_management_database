--
-- PostgreSQL database dump
--

\restrict N3QmewJDgJyb6vsp8irlNsz7Tnf0vlXo4rChUvqSKc9pSwOSAI5TxDnNLl7HeXF

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

-- Started on 2026-05-29 20:59:39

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
-- TOC entry 224 (class 1259 OID 16429)
-- Name: books; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.books (
    id bigint NOT NULL,
    title character varying(50) NOT NULL,
    isbn character varying(50) NOT NULL,
    quantity integer DEFAULT 1,
    category_id bigint,
    CONSTRAINT chk_positive_quantity CHECK ((quantity >= 0))
);


ALTER TABLE public.books OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16428)
-- Name: books_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.books_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.books_id_seq OWNER TO postgres;

--
-- TOC entry 5068 (class 0 OID 0)
-- Dependencies: 223
-- Name: books_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.books_id_seq OWNED BY public.books.id;


--
-- TOC entry 226 (class 1259 OID 16447)
-- Name: borrow_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.borrow_records (
    id bigint NOT NULL,
    member_id bigint NOT NULL,
    book_id bigint NOT NULL,
    borrow_date date DEFAULT CURRENT_DATE NOT NULL,
    return_date date
);


ALTER TABLE public.borrow_records OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16446)
-- Name: borrow_records_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.borrow_records_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.borrow_records_id_seq OWNER TO postgres;

--
-- TOC entry 5069 (class 0 OID 0)
-- Dependencies: 225
-- Name: borrow_records_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.borrow_records_id_seq OWNED BY public.borrow_records.id;


--
-- TOC entry 220 (class 1259 OID 16406)
-- Name: categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories (
    id bigint NOT NULL,
    category_name character varying(50) NOT NULL
);


ALTER TABLE public.categories OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16405)
-- Name: categories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_id_seq OWNER TO postgres;

--
-- TOC entry 5070 (class 0 OID 0)
-- Dependencies: 219
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categories_id_seq OWNED BY public.categories.id;


--
-- TOC entry 228 (class 1259 OID 16470)
-- Name: fines; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fines (
    id bigint NOT NULL,
    record_id bigint NOT NULL,
    fine_amount numeric(6,2) NOT NULL,
    is_paid boolean DEFAULT false
);


ALTER TABLE public.fines OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 16469)
-- Name: fines_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.fines_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.fines_id_seq OWNER TO postgres;

--
-- TOC entry 5071 (class 0 OID 0)
-- Dependencies: 227
-- Name: fines_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.fines_id_seq OWNED BY public.fines.id;


--
-- TOC entry 222 (class 1259 OID 16415)
-- Name: members; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.members (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    email character varying(50),
    join_date date DEFAULT CURRENT_DATE
);


ALTER TABLE public.members OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16414)
-- Name: members_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.members_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.members_id_seq OWNER TO postgres;

--
-- TOC entry 5072 (class 0 OID 0)
-- Dependencies: 221
-- Name: members_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.members_id_seq OWNED BY public.members.id;


--
-- TOC entry 4879 (class 2604 OID 16432)
-- Name: books id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books ALTER COLUMN id SET DEFAULT nextval('public.books_id_seq'::regclass);


--
-- TOC entry 4881 (class 2604 OID 16450)
-- Name: borrow_records id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.borrow_records ALTER COLUMN id SET DEFAULT nextval('public.borrow_records_id_seq'::regclass);


--
-- TOC entry 4876 (class 2604 OID 16409)
-- Name: categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories ALTER COLUMN id SET DEFAULT nextval('public.categories_id_seq'::regclass);


--
-- TOC entry 4883 (class 2604 OID 16473)
-- Name: fines id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fines ALTER COLUMN id SET DEFAULT nextval('public.fines_id_seq'::regclass);


--
-- TOC entry 4877 (class 2604 OID 16418)
-- Name: members id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.members ALTER COLUMN id SET DEFAULT nextval('public.members_id_seq'::regclass);


--
-- TOC entry 5058 (class 0 OID 16429)
-- Dependencies: 224
-- Data for Name: books; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.books (id, title, isbn, quantity, category_id) FROM stdin;
1	Python Basics	123-456-789	5	2
2	A Brief History of Time	987-654-321	3	1
3	Mastering Web Development	978-537-36-3244-4	5	2
5	JavaScript Deep Dive	978-536-15-6304-1	8	2
6	Principles of Chemistry	978-414-55-8513-1	7	1
7	Linux Deep Dive	978-786-44-9877-6	4	2
8	Mastering Web Development	978-408-64-3417-0	5	2
9	Docker Deep Dive	978-313-94-5960-3	3	2
10	Mastering Web Development	978-594-27-4462-8	4	2
11	Introduction to SQL	978-738-35-7972-9	5	2
12	Linux Deep Dive	978-499-38-4283-1	3	2
14	Docker Deep Dive	978-599-93-8581-7	3	2
15	Kubernetes Deep Dive	978-800-90-7770-2	7	2
16	Principles of Chemistry	978-468-83-1759-2	3	1
17	Mastering Cloud Computing	978-433-20-6080-7	8	2
19	Kubernetes Deep Dive	978-654-82-4261-2	6	2
20	Introduction to Python	978-154-20-7451-9	3	2
22	React Deep Dive	978-693-51-6972-1	4	2
24	Mastering Machine Learning	978-154-95-5858-2	6	2
25	Principles of Astronomy	978-491-49-1422-0	6	1
26	Introduction to Java	978-124-74-7065-0	2	2
27	Introduction to C++	978-732-26-8096-7	8	2
28	Introduction to Algorithms	978-958-86-6215-9	6	2
29	Mastering DevOps	978-156-59-9923-4	7	2
30	Principles of Economics	978-947-97-8803-0	4	1
31	Principles of Biology	978-482-14-1188-7	5	1
32	Introduction to Rust	978-697-76-2311-3	2	2
33	Introduction to Data Structures	978-951-66-8575-2	3	2
35	Docker Deep Dive	978-644-80-6091-0	6	2
36	Principles of Economics	978-831-77-9800-4	2	1
37	Principles of Astronomy	978-385-61-7170-4	3	1
38	Principles of Biology	978-480-14-2550-9	3	1
39	Introduction to SQL	978-795-36-8488-8	6	2
41	Introduction to Python	978-708-83-2060-7	3	2
42	Principles of Physics	978-163-14-7261-2	4	1
43	Mastering Machine Learning	978-450-42-3027-0	8	2
44	Introduction to Rust	978-294-82-4161-0	4	2
45	Mastering Databases	978-333-31-8911-3	7	2
47	Introduction to Algorithms	978-685-62-9720-7	4	2
48	Mastering Cloud Computing	978-745-98-3563-3	3	2
49	Introduction to Java	978-687-25-1033-9	6	2
50	Introduction to Data Structures	978-903-88-8255-0	8	2
51	Introduction to Python	978-472-35-9014-4	2	2
52	React Deep Dive	978-693-54-3210-9	4	2
4	Principles of Physics	978-573-95-4652-1	5	1
13	The History of Modern India	978-860-27-5364-3	7	\N
18	The History of Europe	978-428-90-7602-9	3	\N
21	The History of Ancient Civilizations	978-111-96-8417-2	5	\N
23	The History of Science	978-537-88-2936-2	6	\N
34	The History of The World	978-917-81-2292-0	5	\N
40	The History of Ancient Civilizations	978-709-64-3253-5	2	\N
46	The History of Science	978-466-96-3388-7	8	\N
\.


--
-- TOC entry 5060 (class 0 OID 16447)
-- Dependencies: 226
-- Data for Name: borrow_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.borrow_records (id, member_id, book_id, borrow_date, return_date) FROM stdin;
2	38	48	2026-05-15	\N
3	7	38	2026-05-20	\N
4	19	6	2026-05-10	2026-05-17
5	4	6	2026-05-15	\N
6	44	17	2026-05-20	\N
7	2	26	2026-05-10	2026-05-17
8	49	18	2026-05-15	\N
9	33	24	2026-05-20	\N
10	29	16	2026-05-10	2026-05-17
11	36	40	2026-05-15	\N
12	8	12	2026-05-20	\N
13	34	23	2026-05-10	2026-05-17
14	26	49	2026-05-15	\N
15	35	19	2026-05-20	\N
16	45	18	2026-05-10	2026-05-17
17	48	33	2026-05-15	\N
18	37	2	2026-05-20	\N
19	41	37	2026-05-10	2026-05-17
20	47	33	2026-05-15	\N
21	24	16	2026-05-20	\N
22	11	19	2026-05-10	2026-05-17
23	37	20	2026-05-15	\N
24	5	41	2026-05-20	\N
25	41	38	2026-05-10	2026-05-17
26	14	29	2026-05-15	\N
27	38	37	2026-05-20	\N
28	21	11	2026-05-10	2026-05-17
29	12	33	2026-05-15	\N
30	3	47	2026-05-20	\N
31	6	43	2026-05-10	2026-05-17
32	5	10	2026-05-28	\N
34	5	20	2026-05-28	\N
33	5	15	2026-05-28	2026-05-28
35	10	4	2026-05-28	2026-05-28
\.


--
-- TOC entry 5054 (class 0 OID 16406)
-- Dependencies: 220
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categories (id, category_name) FROM stdin;
1	Science
2	Programming
\.


--
-- TOC entry 5062 (class 0 OID 16470)
-- Dependencies: 228
-- Data for Name: fines; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fines (id, record_id, fine_amount, is_paid) FROM stdin;
2	2	50.00	f
\.


--
-- TOC entry 5056 (class 0 OID 16415)
-- Dependencies: 222
-- Data for Name: members; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.members (id, name, email, join_date) FROM stdin;
2	Anjali	anjali@example.com	2026-05-25
3	Sanjay Choudhury	sanjay.choudhury34@example.com	2026-05-28
4	Vijay Gupta	vijay.gupta70@example.com	2026-05-28
5	Riya Rao	riya.rao75@example.com	2026-05-28
6	Rahul Singh	rahul.singh36@example.com	2026-05-28
7	Divya Kumar	divya.kumar32@example.com	2026-05-28
8	Anjali Das	anjali.das96@example.com	2026-05-28
9	Riya Reddy	riya.reddy82@example.com	2026-05-28
10	Arjun Reddy	arjun.reddy81@example.com	2026-05-28
11	Neha Gill	neha.gill50@example.com	2026-05-28
12	Riya Kumar	riya.kumar16@example.com	2026-05-28
13	Asha Rao	asha.rao50@example.com	2026-05-28
14	Karan Choudhury	karan.choudhury61@example.com	2026-05-28
15	Suresh Gupta	suresh.gupta58@example.com	2026-05-28
16	Rahul Singh	rahul.singh53@example.com	2026-05-28
17	Amit Reddy	amit.reddy77@example.com	2026-05-28
18	Neha Reddy	neha.reddy54@example.com	2026-05-28
19	Arjun Rao	arjun.rao49@example.com	2026-05-28
20	Sanjay Sharma	sanjay.sharma35@example.com	2026-05-28
21	Divya Gill	divya.gill57@example.com	2026-05-28
22	Kiran Joshi	kiran.joshi95@example.com	2026-05-28
23	Deepak Mishra	deepak.mishra44@example.com	2026-05-28
24	Vikram Joshi	vikram.joshi12@example.com	2026-05-28
25	Meera Verma	meera.verma82@example.com	2026-05-28
26	Neha Verma	neha.verma73@example.com	2026-05-28
27	Amit Joshi	amit.joshi65@example.com	2026-05-28
28	Kiran Kumar	kiran.kumar97@example.com	2026-05-28
29	Vikram Patel	vikram.patel84@example.com	2026-05-28
30	Pooja Mehta	pooja.mehta43@example.com	2026-05-28
31	Sunil Mishra	sunil.mishra39@example.com	2026-05-28
32	Karan Kumar	karan.kumar51@example.com	2026-05-28
33	Amit Nair	amit.nair74@example.com	2026-05-28
34	Suresh Mehta	suresh.mehta74@example.com	2026-05-28
35	Rohan Verma	rohan.verma78@example.com	2026-05-28
36	Anjali Patel	anjali.patel51@example.com	2026-05-28
37	Divya Mishra	divya.mishra18@example.com	2026-05-28
38	Vikram Mehta	vikram.mehta66@example.com	2026-05-28
39	Riya Gill	riya.gill61@example.com	2026-05-28
40	Asha Sharma	asha.sharma79@example.com	2026-05-28
41	Meera Patel	meera.patel54@example.com	2026-05-28
42	Deepak Rao	deepak.rao92@example.com	2026-05-28
43	Karan Sharma	karan.sharma19@example.com	2026-05-28
44	Sunil Nair	sunil.nair80@example.com	2026-05-28
45	Sunil Mehta	sunil.mehta81@example.com	2026-05-28
46	Pooja Gill	pooja.gill13@example.com	2026-05-28
47	Deepak Patel	deepak.patel97@example.com	2026-05-28
48	Sanjay Rao	sanjay.rao63@example.com	2026-05-28
49	Suresh Kumar	suresh.kumar23@example.com	2026-05-28
50	Priya Singh	priya.singh49@example.com	2026-05-28
51	Pooja Verma	pooja.verma64@example.com	2026-05-28
52	Rohan Gupta	rohan.gupta11@example.com	2026-05-28
\.


--
-- TOC entry 5073 (class 0 OID 0)
-- Dependencies: 223
-- Name: books_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.books_id_seq', 52, true);


--
-- TOC entry 5074 (class 0 OID 0)
-- Dependencies: 225
-- Name: borrow_records_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.borrow_records_id_seq', 35, true);


--
-- TOC entry 5075 (class 0 OID 0)
-- Dependencies: 219
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_id_seq', 3, true);


--
-- TOC entry 5076 (class 0 OID 0)
-- Dependencies: 227
-- Name: fines_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fines_id_seq', 2, true);


--
-- TOC entry 5077 (class 0 OID 0)
-- Dependencies: 221
-- Name: members_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.members_id_seq', 52, true);


--
-- TOC entry 4893 (class 2606 OID 16440)
-- Name: books books_isbn_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_isbn_key UNIQUE (isbn);


--
-- TOC entry 4895 (class 2606 OID 16438)
-- Name: books books_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_pkey PRIMARY KEY (id);


--
-- TOC entry 4897 (class 2606 OID 16457)
-- Name: borrow_records borrow_records_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.borrow_records
    ADD CONSTRAINT borrow_records_pkey PRIMARY KEY (id);


--
-- TOC entry 4887 (class 2606 OID 16413)
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- TOC entry 4899 (class 2606 OID 16479)
-- Name: fines fines_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fines
    ADD CONSTRAINT fines_pkey PRIMARY KEY (id);


--
-- TOC entry 4901 (class 2606 OID 16481)
-- Name: fines fines_record_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fines
    ADD CONSTRAINT fines_record_id_key UNIQUE (record_id);


--
-- TOC entry 4889 (class 2606 OID 16427)
-- Name: members members_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.members
    ADD CONSTRAINT members_email_key UNIQUE (email);


--
-- TOC entry 4891 (class 2606 OID 16422)
-- Name: members members_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.members
    ADD CONSTRAINT members_pkey PRIMARY KEY (id);


--
-- TOC entry 4903 (class 2606 OID 16463)
-- Name: borrow_records fk_book; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.borrow_records
    ADD CONSTRAINT fk_book FOREIGN KEY (book_id) REFERENCES public.books(id) ON DELETE CASCADE;


--
-- TOC entry 4905 (class 2606 OID 16482)
-- Name: fines fk_borrow_record; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fines
    ADD CONSTRAINT fk_borrow_record FOREIGN KEY (record_id) REFERENCES public.borrow_records(id) ON DELETE CASCADE;


--
-- TOC entry 4902 (class 2606 OID 16441)
-- Name: books fk_category; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT fk_category FOREIGN KEY (category_id) REFERENCES public.categories(id) ON DELETE SET NULL;


--
-- TOC entry 4904 (class 2606 OID 16458)
-- Name: borrow_records fk_member; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.borrow_records
    ADD CONSTRAINT fk_member FOREIGN KEY (member_id) REFERENCES public.members(id) ON DELETE CASCADE;


-- Completed on 2026-05-29 20:59:39

--
-- PostgreSQL database dump complete
--

\unrestrict N3QmewJDgJyb6vsp8irlNsz7Tnf0vlXo4rChUvqSKc9pSwOSAI5TxDnNLl7HeXF

