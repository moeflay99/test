--
-- PostgreSQL database dump
--

\restrict mPu9YmbROopylceM6tgDk3KE9cTvcWTBHtfsk37kndpoThF0jdXY6MpaEk1zo3z

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

-- Started on 2026-04-19 15:35:31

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
-- TOC entry 234 (class 1259 OID 17285)
-- Name: ai_replies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ai_replies (
    id integer NOT NULL,
    user_id integer,
    type character varying(20),
    question text,
    answer text,
    media_id character varying(100),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.ai_replies OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 17284)
-- Name: ai_replies_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ai_replies_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ai_replies_id_seq OWNER TO postgres;

--
-- TOC entry 5009 (class 0 OID 0)
-- Dependencies: 233
-- Name: ai_replies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ai_replies_id_seq OWNED BY public.ai_replies.id;


--
-- TOC entry 224 (class 1259 OID 17197)
-- Name: business_contexts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.business_contexts (
    id integer NOT NULL,
    user_id integer,
    business_name character varying(255),
    tone character varying(100),
    about text,
    custom_prompt text,
    auto_reply boolean DEFAULT false,
    location character varying(255),
    opening_hours character varying(255),
    delivery_scope character varying(50),
    delivery_countries text,
    avg_delivery_time character varying(100),
    return_policy text,
    payment_methods text,
    website_url character varying(500),
    updated_at timestamp without time zone
);


ALTER TABLE public.business_contexts OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 17196)
-- Name: business_contexts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.business_contexts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.business_contexts_id_seq OWNER TO postgres;

--
-- TOC entry 5010 (class 0 OID 0)
-- Dependencies: 223
-- Name: business_contexts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.business_contexts_id_seq OWNED BY public.business_contexts.id;


--
-- TOC entry 230 (class 1259 OID 17248)
-- Name: comments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.comments (
    id integer NOT NULL,
    user_id integer,
    comment_id character varying(100),
    text text,
    username character varying(100),
    media_id character varying(100),
    replied boolean DEFAULT false,
    "timestamp" timestamp without time zone
);


ALTER TABLE public.comments OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 17247)
-- Name: comments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.comments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.comments_id_seq OWNER TO postgres;

--
-- TOC entry 5011 (class 0 OID 0)
-- Dependencies: 229
-- Name: comments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.comments_id_seq OWNED BY public.comments.id;


--
-- TOC entry 232 (class 1259 OID 17266)
-- Name: dms; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dms (
    id integer NOT NULL,
    user_id integer,
    dm_id character varying(100),
    text text,
    sender_id character varying(100),
    replied boolean DEFAULT false,
    urgent boolean DEFAULT false,
    "timestamp" timestamp without time zone
);


ALTER TABLE public.dms OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 17265)
-- Name: dms_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dms_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dms_id_seq OWNER TO postgres;

--
-- TOC entry 5012 (class 0 OID 0)
-- Dependencies: 231
-- Name: dms_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dms_id_seq OWNED BY public.dms.id;


--
-- TOC entry 222 (class 1259 OID 17180)
-- Name: instagram_accounts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instagram_accounts (
    id integer NOT NULL,
    user_id integer,
    ig_user_id character varying(100),
    page_id character varying(100),
    page_name character varying(255),
    access_token text,
    token_expires_at timestamp without time zone,
    connected_at timestamp without time zone
);


ALTER TABLE public.instagram_accounts OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 17179)
-- Name: instagram_accounts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.instagram_accounts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.instagram_accounts_id_seq OWNER TO postgres;

--
-- TOC entry 5013 (class 0 OID 0)
-- Dependencies: 221
-- Name: instagram_accounts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.instagram_accounts_id_seq OWNED BY public.instagram_accounts.id;


--
-- TOC entry 228 (class 1259 OID 17232)
-- Name: managed_posts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.managed_posts (
    id integer NOT NULL,
    user_id integer,
    post_id character varying(100),
    shortcode character varying(100),
    url text,
    product_names text[],
    ai_enabled boolean DEFAULT true,
    added_at timestamp without time zone
);


ALTER TABLE public.managed_posts OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 17231)
-- Name: managed_posts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.managed_posts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.managed_posts_id_seq OWNER TO postgres;

--
-- TOC entry 5014 (class 0 OID 0)
-- Dependencies: 227
-- Name: managed_posts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.managed_posts_id_seq OWNED BY public.managed_posts.id;


--
-- TOC entry 226 (class 1259 OID 17215)
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    id integer NOT NULL,
    user_id integer,
    name character varying(255),
    aliases text[],
    image_url text,
    category character varying(100),
    sku character varying(100),
    price numeric(10,2),
    sale_price numeric(10,2),
    expiration_date date,
    sizes text[],
    colors text[],
    ingredients text[],
    description text,
    in_stock boolean DEFAULT true,
    added_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.products OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 17214)
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.products_id_seq OWNER TO postgres;

--
-- TOC entry 5015 (class 0 OID 0)
-- Dependencies: 225
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- TOC entry 220 (class 1259 OID 17166)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    name character varying(100),
    email character varying(255),
    password_hash text,
    plan character varying(20) DEFAULT 'free'::character varying,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 17165)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- TOC entry 5016 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4806 (class 2604 OID 17288)
-- Name: ai_replies id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_replies ALTER COLUMN id SET DEFAULT nextval('public.ai_replies_id_seq'::regclass);


--
-- TOC entry 4794 (class 2604 OID 17200)
-- Name: business_contexts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.business_contexts ALTER COLUMN id SET DEFAULT nextval('public.business_contexts_id_seq'::regclass);


--
-- TOC entry 4801 (class 2604 OID 17251)
-- Name: comments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comments ALTER COLUMN id SET DEFAULT nextval('public.comments_id_seq'::regclass);


--
-- TOC entry 4803 (class 2604 OID 17269)
-- Name: dms id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dms ALTER COLUMN id SET DEFAULT nextval('public.dms_id_seq'::regclass);


--
-- TOC entry 4793 (class 2604 OID 17183)
-- Name: instagram_accounts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instagram_accounts ALTER COLUMN id SET DEFAULT nextval('public.instagram_accounts_id_seq'::regclass);


--
-- TOC entry 4799 (class 2604 OID 17235)
-- Name: managed_posts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.managed_posts ALTER COLUMN id SET DEFAULT nextval('public.managed_posts_id_seq'::regclass);


--
-- TOC entry 4796 (class 2604 OID 17218)
-- Name: products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- TOC entry 4790 (class 2604 OID 17169)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 5003 (class 0 OID 17285)
-- Dependencies: 234
-- Data for Name: ai_replies; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 4993 (class 0 OID 17197)
-- Dependencies: 224
-- Data for Name: business_contexts; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 4999 (class 0 OID 17248)
-- Dependencies: 230
-- Data for Name: comments; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5001 (class 0 OID 17266)
-- Dependencies: 232
-- Data for Name: dms; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 4991 (class 0 OID 17180)
-- Dependencies: 222
-- Data for Name: instagram_accounts; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 4997 (class 0 OID 17232)
-- Dependencies: 228
-- Data for Name: managed_posts; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 4995 (class 0 OID 17215)
-- Dependencies: 226
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 4989 (class 0 OID 17166)
-- Dependencies: 220
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5017 (class 0 OID 0)
-- Dependencies: 233
-- Name: ai_replies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ai_replies_id_seq', 1, false);


--
-- TOC entry 5018 (class 0 OID 0)
-- Dependencies: 223
-- Name: business_contexts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.business_contexts_id_seq', 1, false);


--
-- TOC entry 5019 (class 0 OID 0)
-- Dependencies: 229
-- Name: comments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.comments_id_seq', 20, true);


--
-- TOC entry 5020 (class 0 OID 0)
-- Dependencies: 231
-- Name: dms_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dms_id_seq', 5, true);


--
-- TOC entry 5021 (class 0 OID 0)
-- Dependencies: 221
-- Name: instagram_accounts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.instagram_accounts_id_seq', 1, false);


--
-- TOC entry 5022 (class 0 OID 0)
-- Dependencies: 227
-- Name: managed_posts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.managed_posts_id_seq', 1, false);


--
-- TOC entry 5023 (class 0 OID 0)
-- Dependencies: 225
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.products_id_seq', 1, false);


--
-- TOC entry 5024 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 1, false);


--
-- TOC entry 4833 (class 2606 OID 17294)
-- Name: ai_replies ai_replies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_replies
    ADD CONSTRAINT ai_replies_pkey PRIMARY KEY (id);


--
-- TOC entry 4817 (class 2606 OID 17206)
-- Name: business_contexts business_contexts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.business_contexts
    ADD CONSTRAINT business_contexts_pkey PRIMARY KEY (id);


--
-- TOC entry 4819 (class 2606 OID 17208)
-- Name: business_contexts business_contexts_user_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.business_contexts
    ADD CONSTRAINT business_contexts_user_id_key UNIQUE (user_id);


--
-- TOC entry 4825 (class 2606 OID 17259)
-- Name: comments comments_comment_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comments
    ADD CONSTRAINT comments_comment_id_key UNIQUE (comment_id);


--
-- TOC entry 4827 (class 2606 OID 17257)
-- Name: comments comments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comments
    ADD CONSTRAINT comments_pkey PRIMARY KEY (id);


--
-- TOC entry 4829 (class 2606 OID 17278)
-- Name: dms dms_dm_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dms
    ADD CONSTRAINT dms_dm_id_key UNIQUE (dm_id);


--
-- TOC entry 4831 (class 2606 OID 17276)
-- Name: dms dms_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dms
    ADD CONSTRAINT dms_pkey PRIMARY KEY (id);


--
-- TOC entry 4813 (class 2606 OID 17188)
-- Name: instagram_accounts instagram_accounts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instagram_accounts
    ADD CONSTRAINT instagram_accounts_pkey PRIMARY KEY (id);


--
-- TOC entry 4815 (class 2606 OID 17190)
-- Name: instagram_accounts instagram_accounts_user_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instagram_accounts
    ADD CONSTRAINT instagram_accounts_user_id_key UNIQUE (user_id);


--
-- TOC entry 4823 (class 2606 OID 17241)
-- Name: managed_posts managed_posts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.managed_posts
    ADD CONSTRAINT managed_posts_pkey PRIMARY KEY (id);


--
-- TOC entry 4821 (class 2606 OID 17225)
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- TOC entry 4809 (class 2606 OID 17178)
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- TOC entry 4811 (class 2606 OID 17176)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4840 (class 2606 OID 17295)
-- Name: ai_replies ai_replies_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_replies
    ADD CONSTRAINT ai_replies_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4835 (class 2606 OID 17209)
-- Name: business_contexts business_contexts_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.business_contexts
    ADD CONSTRAINT business_contexts_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4838 (class 2606 OID 17260)
-- Name: comments comments_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comments
    ADD CONSTRAINT comments_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4839 (class 2606 OID 17279)
-- Name: dms dms_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dms
    ADD CONSTRAINT dms_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4834 (class 2606 OID 17191)
-- Name: instagram_accounts instagram_accounts_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instagram_accounts
    ADD CONSTRAINT instagram_accounts_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4837 (class 2606 OID 17242)
-- Name: managed_posts managed_posts_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.managed_posts
    ADD CONSTRAINT managed_posts_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4836 (class 2606 OID 17226)
-- Name: products products_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


-- Completed on 2026-04-19 15:35:32

--
-- PostgreSQL database dump complete
--

\unrestrict mPu9YmbROopylceM6tgDk3KE9cTvcWTBHtfsk37kndpoThF0jdXY6MpaEk1zo3z

