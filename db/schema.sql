--
-- PostgreSQL database dump
--

\restrict mDUOXs77IkfoL62Ux12Jv3midizZvNBwU9tVlt87176qZUaWTYkEmODUAtAt83s

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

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
-- Name: alembic_version; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alembic_version (
    version_num character varying(32) NOT NULL
);


--
-- Name: documents; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.documents (
    doc_code integer NOT NULL,
    name character varying(100) NOT NULL
);


--
-- Name: material_units; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.material_units (
    material_code integer NOT NULL,
    unit_code integer NOT NULL
);


--
-- Name: materials; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.materials (
    material_code integer NOT NULL,
    class_code character varying(10) NOT NULL,
    group_code character varying(10) NOT NULL,
    name character varying(255) NOT NULL,
    description character varying(255)
);


--
-- Name: storage_units; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.storage_units (
    id bigint NOT NULL,
    order_number character varying(20) NOT NULL,
    order_date date NOT NULL,
    supplier_code integer NOT NULL,
    balance_account character varying(20) NOT NULL,
    doc_code integer NOT NULL,
    doc_number character varying(30) NOT NULL,
    material_code integer NOT NULL,
    unit_code integer NOT NULL,
    material_account character varying(20) NOT NULL,
    quantity numeric(14,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    CONSTRAINT ck_storage_units_quantity CHECK ((quantity > (0)::numeric)),
    CONSTRAINT ck_storage_units_unit_price CHECK ((unit_price >= (0)::numeric))
);


--
-- Name: storage_units_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.storage_units_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: storage_units_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.storage_units_id_seq OWNED BY public.storage_units.id;


--
-- Name: suppliers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.suppliers (
    supplier_code integer NOT NULL,
    name character varying(255) NOT NULL,
    inn character varying(12) NOT NULL,
    legal_zip character varying(10) NOT NULL,
    legal_city character varying(100) NOT NULL,
    legal_street character varying(150) NOT NULL,
    legal_house character varying(20) NOT NULL,
    bank_zip character varying(10) NOT NULL,
    bank_city character varying(100) NOT NULL,
    bank_street character varying(150) NOT NULL,
    bank_house character varying(20) NOT NULL,
    bank_account character varying(20) NOT NULL
);


--
-- Name: units; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.units (
    unit_code integer NOT NULL,
    name character varying(50) NOT NULL,
    short_name character varying(10) NOT NULL
);


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id integer NOT NULL,
    login character varying(50) NOT NULL,
    password_hash character varying(255) NOT NULL,
    role character varying(20) NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    CONSTRAINT ck_users_role CHECK (((role)::text = ANY ((ARRAY['storekeeper'::character varying, 'admin'::character varying])::text[])))
);


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: storage_units id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.storage_units ALTER COLUMN id SET DEFAULT nextval('public.storage_units_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Name: alembic_version alembic_version_pkc; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alembic_version
    ADD CONSTRAINT alembic_version_pkc PRIMARY KEY (version_num);


--
-- Name: documents pk_documents; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documents
    ADD CONSTRAINT pk_documents PRIMARY KEY (doc_code);


--
-- Name: material_units pk_material_units; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.material_units
    ADD CONSTRAINT pk_material_units PRIMARY KEY (material_code, unit_code);


--
-- Name: materials pk_materials; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.materials
    ADD CONSTRAINT pk_materials PRIMARY KEY (material_code);


--
-- Name: storage_units pk_storage_units; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.storage_units
    ADD CONSTRAINT pk_storage_units PRIMARY KEY (id);


--
-- Name: suppliers pk_suppliers; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT pk_suppliers PRIMARY KEY (supplier_code);


--
-- Name: units pk_units; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.units
    ADD CONSTRAINT pk_units PRIMARY KEY (unit_code);


--
-- Name: users pk_users; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT pk_users PRIMARY KEY (id);


--
-- Name: documents uq_documents_name; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documents
    ADD CONSTRAINT uq_documents_name UNIQUE (name);


--
-- Name: storage_units uq_storage_units_order; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.storage_units
    ADD CONSTRAINT uq_storage_units_order UNIQUE (order_number, order_date);


--
-- Name: suppliers uq_suppliers_inn; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT uq_suppliers_inn UNIQUE (inn);


--
-- Name: units uq_units_name; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.units
    ADD CONSTRAINT uq_units_name UNIQUE (name);


--
-- Name: users uq_users_login; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT uq_users_login UNIQUE (login);


--
-- Name: ix_materials_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_materials_name ON public.materials USING btree (name);


--
-- Name: ix_storage_units_material_supplier; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_storage_units_material_supplier ON public.storage_units USING btree (material_code, supplier_code);


--
-- Name: ix_suppliers_bank_address; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_suppliers_bank_address ON public.suppliers USING btree (bank_zip, bank_city, bank_street, bank_house);


--
-- Name: ix_suppliers_bank_address_lower; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_suppliers_bank_address_lower ON public.suppliers USING btree (lower((bank_zip)::text), lower((bank_city)::text), lower((bank_street)::text), lower((bank_house)::text));


--
-- Name: material_units fk_material_units_material; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.material_units
    ADD CONSTRAINT fk_material_units_material FOREIGN KEY (material_code) REFERENCES public.materials(material_code);


--
-- Name: material_units fk_material_units_unit; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.material_units
    ADD CONSTRAINT fk_material_units_unit FOREIGN KEY (unit_code) REFERENCES public.units(unit_code);


--
-- Name: storage_units fk_storage_units_document; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.storage_units
    ADD CONSTRAINT fk_storage_units_document FOREIGN KEY (doc_code) REFERENCES public.documents(doc_code);


--
-- Name: storage_units fk_storage_units_material_unit; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.storage_units
    ADD CONSTRAINT fk_storage_units_material_unit FOREIGN KEY (material_code, unit_code) REFERENCES public.material_units(material_code, unit_code);


--
-- Name: storage_units fk_storage_units_supplier; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.storage_units
    ADD CONSTRAINT fk_storage_units_supplier FOREIGN KEY (supplier_code) REFERENCES public.suppliers(supplier_code);


--
-- PostgreSQL database dump complete
--

\unrestrict mDUOXs77IkfoL62Ux12Jv3midizZvNBwU9tVlt87176qZUaWTYkEmODUAtAt83s

