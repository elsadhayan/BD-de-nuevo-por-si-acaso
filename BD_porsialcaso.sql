--
-- PostgreSQL database dump
--

-- Dumped from database version 17.5
-- Dumped by pg_dump version 17.5

-- Started on 2025-08-08 08:51:40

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
-- TOC entry 238 (class 1259 OID 29595)
-- Name: administrador; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.administrador (
    id bigint NOT NULL,
    apellido_paterno character varying(255) NOT NULL,
    apellido_materno character varying(255) NOT NULL,
    nombre character varying(255) NOT NULL,
    telefono character varying(255) NOT NULL,
    correo character varying(255) NOT NULL,
    cargo character varying(255) NOT NULL,
    usuario_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.administrador OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 29594)
-- Name: administrador_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.administrador_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.administrador_id_seq OWNER TO postgres;

--
-- TOC entry 5086 (class 0 OID 0)
-- Dependencies: 237
-- Name: administrador_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.administrador_id_seq OWNED BY public.administrador.id;


--
-- TOC entry 234 (class 1259 OID 29551)
-- Name: alumno; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.alumno (
    id bigint NOT NULL,
    apellido_paterno character varying(255) NOT NULL,
    apellido_materno character varying(255) NOT NULL,
    nombres character varying(255) NOT NULL,
    fecha_nacimiento date NOT NULL,
    edad integer NOT NULL,
    sexo character varying(255) NOT NULL,
    numero_telefono character varying(255) NOT NULL,
    numero_casa character varying(255),
    taller_cultural character varying(255),
    usuario_id bigint NOT NULL,
    tutor_id bigint,
    academico_id bigint,
    taller_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.alumno OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 29542)
-- Name: alumno_academico; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.alumno_academico (
    id bigint NOT NULL,
    estudio_alumno character varying(255),
    grado_estudio character varying(255),
    institucion_educativa character varying(255),
    escuela_nueva character varying(255),
    estado character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.alumno_academico OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 29541)
-- Name: alumno_academico_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.alumno_academico_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.alumno_academico_id_seq OWNER TO postgres;

--
-- TOC entry 5087 (class 0 OID 0)
-- Dependencies: 231
-- Name: alumno_academico_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.alumno_academico_id_seq OWNED BY public.alumno_academico.id;


--
-- TOC entry 236 (class 1259 OID 29580)
-- Name: alumno_dato_medico; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.alumno_dato_medico (
    id bigint NOT NULL,
    alergia character varying(255) NOT NULL,
    alergia_descripcion character varying(255),
    tipo_sangre character varying(255) NOT NULL,
    tratamiento_medico boolean DEFAULT false NOT NULL,
    tratamiento_descripcion character varying(255),
    enfermedad_cronica character varying(255),
    enfermedad_descripcion character varying(255),
    tutor_emergencia character varying(255) NOT NULL,
    telefono_emergencia character varying(255) NOT NULL,
    alumno_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.alumno_dato_medico OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 29579)
-- Name: alumno_dato_medico_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.alumno_dato_medico_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.alumno_dato_medico_id_seq OWNER TO postgres;

--
-- TOC entry 5088 (class 0 OID 0)
-- Dependencies: 235
-- Name: alumno_dato_medico_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.alumno_dato_medico_id_seq OWNED BY public.alumno_dato_medico.id;


--
-- TOC entry 233 (class 1259 OID 29550)
-- Name: alumno_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.alumno_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.alumno_id_seq OWNER TO postgres;

--
-- TOC entry 5089 (class 0 OID 0)
-- Dependencies: 233
-- Name: alumno_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.alumno_id_seq OWNED BY public.alumno.id;


--
-- TOC entry 246 (class 1259 OID 29669)
-- Name: cache; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cache (
    key character varying(255) NOT NULL,
    value text NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache OWNER TO postgres;

--
-- TOC entry 247 (class 1259 OID 29676)
-- Name: cache_locks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cache_locks (
    key character varying(255) NOT NULL,
    owner character varying(255) NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache_locks OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 29501)
-- Name: edificios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.edificios (
    id bigint NOT NULL,
    nombre_edificio character varying(255) NOT NULL,
    direccion character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.edificios OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 29500)
-- Name: edificios_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.edificios_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.edificios_id_seq OWNER TO postgres;

--
-- TOC entry 5090 (class 0 OID 0)
-- Dependencies: 225
-- Name: edificios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.edificios_id_seq OWNED BY public.edificios.id;


--
-- TOC entry 242 (class 1259 OID 29620)
-- Name: inscripcion_reinscripcion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inscripcion_reinscripcion (
    id bigint NOT NULL,
    tipo_pago character varying(255),
    periodo character varying(255) NOT NULL,
    fecha_inscripcion date NOT NULL,
    estado character varying(255) NOT NULL,
    alumno_id bigint NOT NULL,
    taller_id bigint NOT NULL,
    pago_id bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.inscripcion_reinscripcion OWNER TO postgres;

--
-- TOC entry 241 (class 1259 OID 29619)
-- Name: inscripcion_reinscripcion_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.inscripcion_reinscripcion_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.inscripcion_reinscripcion_id_seq OWNER TO postgres;

--
-- TOC entry 5091 (class 0 OID 0)
-- Dependencies: 241
-- Name: inscripcion_reinscripcion_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.inscripcion_reinscripcion_id_seq OWNED BY public.inscripcion_reinscripcion.id;


--
-- TOC entry 224 (class 1259 OID 29487)
-- Name: maestros; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.maestros (
    id bigint NOT NULL,
    nombre character varying(255) NOT NULL,
    apellido_paterno character varying(255) NOT NULL,
    apellido_materno character varying(255) NOT NULL,
    telefono character varying(255) NOT NULL,
    correo character varying(255) NOT NULL,
    especialidad character varying(255) NOT NULL,
    usuario_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.maestros OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 29486)
-- Name: maestros_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.maestros_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.maestros_id_seq OWNER TO postgres;

--
-- TOC entry 5092 (class 0 OID 0)
-- Dependencies: 223
-- Name: maestros_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.maestros_id_seq OWNED BY public.maestros.id;


--
-- TOC entry 244 (class 1259 OID 29644)
-- Name: mensualidad; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.mensualidad (
    id bigint NOT NULL,
    mes character varying(255) NOT NULL,
    alumno_id bigint NOT NULL,
    pago_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.mensualidad OWNER TO postgres;

--
-- TOC entry 243 (class 1259 OID 29643)
-- Name: mensualidad_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.mensualidad_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.mensualidad_id_seq OWNER TO postgres;

--
-- TOC entry 5093 (class 0 OID 0)
-- Dependencies: 243
-- Name: mensualidad_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.mensualidad_id_seq OWNED BY public.mensualidad.id;


--
-- TOC entry 218 (class 1259 OID 29455)
-- Name: migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


ALTER TABLE public.migrations OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 29454)
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.migrations_id_seq OWNER TO postgres;

--
-- TOC entry 5094 (class 0 OID 0)
-- Dependencies: 217
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- TOC entry 240 (class 1259 OID 29609)
-- Name: pagos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pagos (
    id bigint NOT NULL,
    monto numeric(8,2) NOT NULL,
    folio character varying(255) NOT NULL,
    fecha_emision date NOT NULL,
    fecha_vencimiento date NOT NULL,
    estado character varying(255) NOT NULL,
    tipo_pago character varying(255) NOT NULL,
    pdf_ruta character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.pagos OWNER TO postgres;

--
-- TOC entry 239 (class 1259 OID 29608)
-- Name: pagos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pagos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pagos_id_seq OWNER TO postgres;

--
-- TOC entry 5095 (class 0 OID 0)
-- Dependencies: 239
-- Name: pagos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pagos_id_seq OWNED BY public.pagos.id;


--
-- TOC entry 249 (class 1259 OID 29685)
-- Name: personal_access_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.personal_access_tokens (
    id bigint NOT NULL,
    tokenable_type character varying(255) NOT NULL,
    tokenable_id bigint NOT NULL,
    name text NOT NULL,
    token character varying(64) NOT NULL,
    abilities text,
    last_used_at timestamp(0) without time zone,
    expires_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.personal_access_tokens OWNER TO postgres;

--
-- TOC entry 248 (class 1259 OID 29684)
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.personal_access_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.personal_access_tokens_id_seq OWNER TO postgres;

--
-- TOC entry 5096 (class 0 OID 0)
-- Dependencies: 248
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.personal_access_tokens_id_seq OWNED BY public.personal_access_tokens.id;


--
-- TOC entry 228 (class 1259 OID 29510)
-- Name: salones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.salones (
    id bigint NOT NULL,
    nombre_salon character varying(255) NOT NULL,
    edificio_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.salones OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 29509)
-- Name: salones_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.salones_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.salones_id_seq OWNER TO postgres;

--
-- TOC entry 5097 (class 0 OID 0)
-- Dependencies: 227
-- Name: salones_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.salones_id_seq OWNED BY public.salones.id;


--
-- TOC entry 245 (class 1259 OID 29660)
-- Name: sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sessions (
    id character varying(255) NOT NULL,
    user_id bigint,
    ip_address character varying(45),
    user_agent text,
    payload text NOT NULL,
    last_activity integer NOT NULL
);


ALTER TABLE public.sessions OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 29522)
-- Name: talleres; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.talleres (
    id bigint NOT NULL,
    nombre_taller character varying(255) NOT NULL,
    cupo_maximo integer NOT NULL,
    cupo_apartado integer DEFAULT 0,
    fecha_inicio date NOT NULL,
    fecha_final date NOT NULL,
    horario character varying(255) NOT NULL,
    edad_minima integer NOT NULL,
    edad_maxima integer,
    maestro_id bigint NOT NULL,
    salon_id bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.talleres OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 29521)
-- Name: talleres_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.talleres_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.talleres_id_seq OWNER TO postgres;

--
-- TOC entry 5098 (class 0 OID 0)
-- Dependencies: 229
-- Name: talleres_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.talleres_id_seq OWNED BY public.talleres.id;


--
-- TOC entry 222 (class 1259 OID 29473)
-- Name: tutor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tutor (
    id bigint NOT NULL,
    apellido_paterno character varying(255) NOT NULL,
    apellido_materno character varying(255) NOT NULL,
    nombres character varying(255) NOT NULL,
    numero_telefonico character varying(255) NOT NULL,
    correo character varying(255),
    domicilio character varying(255) NOT NULL,
    usuario_id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.tutor OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 29472)
-- Name: tutor_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tutor_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tutor_id_seq OWNER TO postgres;

--
-- TOC entry 5099 (class 0 OID 0)
-- Dependencies: 221
-- Name: tutor_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tutor_id_seq OWNED BY public.tutor.id;


--
-- TOC entry 220 (class 1259 OID 29462)
-- Name: usuario; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuario (
    id bigint NOT NULL,
    curp character varying(18) NOT NULL,
    contrasena character varying(255) NOT NULL,
    role character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.usuario OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 29461)
-- Name: usuario_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.usuario_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.usuario_id_seq OWNER TO postgres;

--
-- TOC entry 5100 (class 0 OID 0)
-- Dependencies: 219
-- Name: usuario_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuario_id_seq OWNED BY public.usuario.id;


--
-- TOC entry 4836 (class 2604 OID 29598)
-- Name: administrador id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.administrador ALTER COLUMN id SET DEFAULT nextval('public.administrador_id_seq'::regclass);


--
-- TOC entry 4833 (class 2604 OID 29554)
-- Name: alumno id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno ALTER COLUMN id SET DEFAULT nextval('public.alumno_id_seq'::regclass);


--
-- TOC entry 4832 (class 2604 OID 29545)
-- Name: alumno_academico id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno_academico ALTER COLUMN id SET DEFAULT nextval('public.alumno_academico_id_seq'::regclass);


--
-- TOC entry 4834 (class 2604 OID 29583)
-- Name: alumno_dato_medico id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno_dato_medico ALTER COLUMN id SET DEFAULT nextval('public.alumno_dato_medico_id_seq'::regclass);


--
-- TOC entry 4828 (class 2604 OID 29504)
-- Name: edificios id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.edificios ALTER COLUMN id SET DEFAULT nextval('public.edificios_id_seq'::regclass);


--
-- TOC entry 4838 (class 2604 OID 29623)
-- Name: inscripcion_reinscripcion id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripcion_reinscripcion ALTER COLUMN id SET DEFAULT nextval('public.inscripcion_reinscripcion_id_seq'::regclass);


--
-- TOC entry 4827 (class 2604 OID 29490)
-- Name: maestros id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.maestros ALTER COLUMN id SET DEFAULT nextval('public.maestros_id_seq'::regclass);


--
-- TOC entry 4839 (class 2604 OID 29647)
-- Name: mensualidad id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mensualidad ALTER COLUMN id SET DEFAULT nextval('public.mensualidad_id_seq'::regclass);


--
-- TOC entry 4824 (class 2604 OID 29458)
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- TOC entry 4837 (class 2604 OID 29612)
-- Name: pagos id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pagos ALTER COLUMN id SET DEFAULT nextval('public.pagos_id_seq'::regclass);


--
-- TOC entry 4840 (class 2604 OID 29688)
-- Name: personal_access_tokens id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN id SET DEFAULT nextval('public.personal_access_tokens_id_seq'::regclass);


--
-- TOC entry 4829 (class 2604 OID 29513)
-- Name: salones id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.salones ALTER COLUMN id SET DEFAULT nextval('public.salones_id_seq'::regclass);


--
-- TOC entry 4830 (class 2604 OID 29525)
-- Name: talleres id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.talleres ALTER COLUMN id SET DEFAULT nextval('public.talleres_id_seq'::regclass);


--
-- TOC entry 4826 (class 2604 OID 29476)
-- Name: tutor id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tutor ALTER COLUMN id SET DEFAULT nextval('public.tutor_id_seq'::regclass);


--
-- TOC entry 4825 (class 2604 OID 29465)
-- Name: usuario id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario ALTER COLUMN id SET DEFAULT nextval('public.usuario_id_seq'::regclass);


--
-- TOC entry 5069 (class 0 OID 29595)
-- Dependencies: 238
-- Data for Name: administrador; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.administrador (id, apellido_paterno, apellido_materno, nombre, telefono, correo, cargo, usuario_id, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5065 (class 0 OID 29551)
-- Dependencies: 234
-- Data for Name: alumno; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.alumno (id, apellido_paterno, apellido_materno, nombres, fecha_nacimiento, edad, sexo, numero_telefono, numero_casa, taller_cultural, usuario_id, tutor_id, academico_id, taller_id, created_at, updated_at) FROM stdin;
42	LKOJIUHGFDRFGTHYJU	JHGHJKJHGVHJK	KJHGHJKJHGHJ	2004-07-20	20	Femenino	1111111111	1111111111	\N	16	48	42	3	2025-08-01 00:32:38	2025-08-01 00:32:38
43	lkdrfgthyko	lkjihugyftthyjiko	poiuytrdftgyhuio	2025-07-31	20	Femenino	5555555555	2222222222	\N	16	49	43	4	2025-08-01 00:34:48	2025-08-01 00:34:48
47	jnhbgvfcdvgbhn	mkjnhbgvfgbhn	jnhbgvfgbhnj	2004-07-15	13	Masculino	1111111111	2222222222	\N	16	53	47	6	2025-08-01 01:13:15	2025-08-01 01:13:15
48	mkjiunhgytfrde	mkjnhbgvfcd	njhbgvfcd	2025-06-13	9	Femenino	6666666666	7777777777	\N	16	54	48	4	2025-08-01 01:15:27	2025-08-01 01:15:27
49	njhbgvfcdfvgbhnj	mkjnhbgvfcdx	mjnhbgvfcd	2017-06-07	4	Masculino	5555555555	6666666666	\N	16	55	49	3	2025-08-01 01:19:10	2025-08-01 01:19:10
52	Carlos	Antonio	Pedro	2004-07-20	21	Femenino	9511882259	9512893315	\N	17	58	52	5	2025-08-01 23:32:40	2025-08-01 23:32:40
53	Carlos	Antonio	Pedro	2004-07-20	21	Femenino	9511882259	9512893315	\N	17	59	53	5	2025-08-01 23:32:41	2025-08-01 23:32:41
54	Carlos	Antonio	Pedro	2004-07-20	21	Femenino	9511882259	\N	Taller de dibujo infantil	17	65	59	2	2025-08-02 00:08:21	2025-08-02 00:08:21
55	Carlos	Antonio	Pedro	2004-07-20	21	Femenino	9511882259	1111111111	Taller de dibujo infantil	17	66	60	2	2025-08-02 00:38:58	2025-08-02 00:38:58
56	Bautista	Sumano	Josè Manuel	1989-08-17	35	Masculino	9511272946	1782736282	Taller de musica y solfeo	17	67	61	3	2025-08-02 00:47:59	2025-08-02 00:47:59
57	Carlos	Hernández	Elsa Dhayan	2004-07-19	21	Femenino	9511882259	9515210169	Taller de Guitarra	17	69	62	1	2025-08-06 00:58:46	2025-08-06 00:58:46
58	Carlos	Hernández	Elsa Dhayan	2004-07-19	21	Femenino	9511882259	\N	Taller de Guitarra	17	70	63	1	2025-08-06 00:59:33	2025-08-06 00:59:33
60	Carlos	Hernández	Elsa Dhayan	2004-07-19	21	Femenino	9511882259	1111111111	Taller de Guitarra	17	72	65	1	2025-08-06 01:08:49	2025-08-06 01:08:49
61	nhgfdfgh	hgfdfghj	sxdcfvgbhnjmk	2004-07-20	21	Femenino	5555555555	5555555555	Taller de marimba	17	73	66	8	2025-08-06 14:39:53	2025-08-06 14:39:53
63	sedcfvgbhnj	swdcfvgbhnj	sdefrgthynjmk	2004-07-20	20	Femenino	7777777777	6666666666	Taller de marimba	17	75	68	8	2025-08-06 14:42:42	2025-08-06 14:42:42
64	dcfvgbhnj	sdefrghj	esdfrgthbj	2004-07-20	16	Femenino	6666666666	7777777777	Taller de marimba	17	76	69	8	2025-08-06 14:45:30	2025-08-06 14:45:30
65	sedrftghyujk	dcfvgbhnjmk	cfvgbhnjmk	2004-07-20	21	Femenino	7777777777	8888888888	Taller de marimba	17	77	70	8	2025-08-06 14:47:12	2025-08-06 14:47:12
66	rdftghbnjmk	derftgyhujk	derftgyhuj	2004-07-20	20	Femenino	7777777777	\N	Taller de marimba	17	78	71	8	2025-08-06 14:49:48	2025-08-06 14:49:48
67	sdfghjrty	dfgbhj	edrftgyhuj	1929-07-10	38	Femenino	6666666666	6666666666	Taller de marimba	17	79	72	8	2025-08-06 14:51:56	2025-08-06 14:51:56
68	sdfghj	sedrfgthyj	swdefrgthj	2004-07-20	17	Femenino	6666666666	8888888888	Taller de marimba	17	80	73	8	2025-08-06 15:00:43	2025-08-06 15:00:43
69	sedrftgyhuj	sedrfgthyuj	sedfrghj	2004-07-20	20	Femenino	7777777777	8888888888	Taller de marimba	17	81	74	8	2025-08-06 15:02:14	2025-08-06 15:02:14
70	edfrghjk	derftgyhuji	dcfvgbhnjmk	2004-07-20	20	Femenino	6666666666	7777777777	Taller de marimba	17	82	75	8	2025-08-06 15:03:45	2025-08-06 15:03:45
71	swedrftgyhuj	sedrftgyhuji	derftgyhujik	2004-07-20	20	Femenino	8888888888	9999999999	Taller de marimba	17	83	76	8	2025-08-06 15:06:05	2025-08-06 15:06:05
72	sdcfvgbhj	derftgyhuj	sedrftgyhuj	2004-07-20	20	Femenino	8888888888	9999999999	Taller de marimba	17	84	77	8	2025-08-06 15:07:54	2025-08-06 15:07:54
73	wedrftgyhuji	drftgyhuji	dcfvgbhnjmk	2004-07-20	20	Femenino	7777777777	8888888888	Taller de marimba	17	85	78	8	2025-08-06 15:10:09	2025-08-06 15:10:09
74	Carlos	Hernández	Elsa Dhayan	2004-07-20	21	Femenino	9511882259	1111111111	Taller de Guitarra	17	86	79	1	2025-08-06 19:52:41	2025-08-06 19:52:41
75	Carlos	Hernández	Elsa Dhayan	2004-07-20	5	Femenino	9511882259	1111111111	Taller de dibujo infantil	17	87	80	2	2025-08-06 20:11:03	2025-08-06 20:11:03
76	vgbhnjmk	vgbhnjm	ghjmkv	2004-07-20	20	Femenino	2222222222	3333333333	Taller de Guitarra	17	88	81	1	2025-08-06 23:30:08	2025-08-06 23:30:08
77	xdcfvgbhbgvf	gbhnjbgvf	hygtfrdefrgthy	2025-08-06	9	Femenino	1111111111	1111111111	Taller de Guitarra	17	89	82	1	2025-08-07 02:23:45	2025-08-07 02:23:45
78	hygtfrdesw	hgytfrdews	hgtfrdew	2004-07-20	21	Femenino	1234567891	1234567891	Taller de Guitarra	17	90	83	1	2025-08-07 04:15:37	2025-08-07 04:15:37
79	jhgfrde	hgtfrde	hygtfrde	2016-07-05	18	Femenino	1111111111	2222222222	Taller de ballet clasico	17	91	84	6	2025-08-07 04:18:25	2025-08-07 04:18:25
80	hytgrewrt	hytgrewerty	trertytr	2004-07-20	16	Femenino	3333333333	2222222222	Taller de Guitarra	18	92	85	1	2025-08-07 07:53:14	2025-08-07 07:53:14
81	fdrgthyjutgrfdd	seyuthgfrdsdefrgt	dsfrgthyjghgfddser	2004-07-20	7	Masculino	1111111111	\N	Taller de dibujo infantil	18	93	86	2	2025-08-07 07:55:26	2025-08-07 07:55:26
82	dfghjhgfdsfrgthy	sdfgthyjuydfgthy	sdrtytresrt	2004-07-20	12	Femenino	2222222222	\N	Taller de ballet clasico	18	94	87	6	2025-08-07 07:57:10	2025-08-07 07:57:10
83	sdcfghjuhygtfrde	sdefrgthyjtrfde	defrgthy	2025-08-07	14	Femenino	3333333333	\N	Taller de fotografia	18	95	88	4	2025-08-07 07:58:20	2025-08-07 07:58:20
84	DFGHJUGYFTDR	FRGFTHYTHRGFESR	SDRFGTHYJGHGDF	2025-08-07	9	Femenino	1234567891	\N	Taller de Guitarra	19	96	89	1	2025-08-07 08:03:27	2025-08-07 08:03:27
85	dfgthyujkjyhtfgdr	sdfghjgfd	sdfghjgfds	2004-06-15	5	Femenino	1234567891	\N	Taller de dibujo infantil	19	97	90	2	2025-08-07 08:04:56	2025-08-07 08:04:56
86	kjnhgtfrtg	jnhbgvbhnj	juhygtyhuj	2025-08-07	10	Femenino	1234567890	\N	Taller de Guitarra	19	98	91	1	2025-08-07 08:15:16	2025-08-07 08:15:16
102	mjnhbgtf	mnbhgv	mjnhb	2025-08-07	9	Femenino	8888889999	\N	\N	19	114	107	1	2025-08-07 19:53:43	2025-08-07 19:53:43
104	mjnhbgtf	mnbhgv	mjnhb	2025-08-07	9	Femenino	8888889999	\N	\N	19	116	109	1	2025-08-07 23:28:09	2025-08-07 23:28:09
105	mjnhbgtf	mnbhgv	mjnhb	2025-08-07	9	Femenino	8888889999	\N	\N	19	117	110	1	2025-08-07 23:30:43	2025-08-07 23:30:43
106	mjnhbgtf	mnbhgv	mjnhb	2025-08-07	10	Femenino	8888889999	\N	\N	19	118	111	1	2025-08-07 23:32:13	2025-08-07 23:32:13
107	sdfghgnfds	dfghgfdsfg	hgftghjuihugyt	2025-08-07	10	Femenino	1111111111	\N	\N	20	119	112	1	2025-08-08 00:19:56	2025-08-08 00:19:56
108	sdfghgnfds	dfghgfdsfg	hgftghjuihugyt	2025-08-07	11	Masculino	1111111111	\N	\N	20	120	113	1	2025-08-08 00:20:22	2025-08-08 00:20:22
109	sdfghgnfds	dfghgfdsfg	hgftghjuihugyt	2025-08-07	6	Masculino	1111111111	\N	Taller de dibujo infantil	20	121	114	2	2025-08-08 00:21:24	2025-08-08 02:07:14
103	nhbhhhhu	fefdecdddewde	ddfcdfefed	2004-07-20	20	Femenino	1111111111	\N	Taller de Guitarra	17	115	108	1	2025-08-07 23:04:49	2025-08-08 03:11:08
50	njhbgvfdecfrgthyju	juhygtfrdeftgyhu	jhygtfrdfgtyhuji	2017-06-06	20	Femenino	5555555555	6666666666	Taller de danza folclorica	16	56	50	5	2025-08-01 01:23:40	2025-08-08 03:31:14
110	MKJNBHVGFG	KMJNHBGVFC	MKJNHBGVF	2025-08-07	11	Femenino	6666666666	\N	Taller de decoracion en ceramica	21	122	115	7	2025-08-08 03:15:16	2025-08-08 07:39:05
\.


--
-- TOC entry 5063 (class 0 OID 29542)
-- Dependencies: 232
-- Data for Name: alumno_academico; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.alumno_academico (id, estudio_alumno, grado_estudio, institucion_educativa, escuela_nueva, estado, created_at, updated_at) FROM stdin;
65	No	\N	\N	\N	\N	2025-08-06 01:08:49	2025-08-06 01:08:49
66	No	\N	\N	\N	\N	2025-08-06 14:39:53	2025-08-06 14:39:53
68	No	\N	\N	\N	\N	2025-08-06 14:42:42	2025-08-06 14:42:42
69	No	\N	\N	\N	\N	2025-08-06 14:45:30	2025-08-06 14:45:30
70	No	\N	\N	\N	\N	2025-08-06 14:47:12	2025-08-06 14:47:12
71	No	\N	\N	\N	\N	2025-08-06 14:49:48	2025-08-06 14:49:48
72	No	\N	\N	\N	\N	2025-08-06 14:51:56	2025-08-06 14:51:56
73	No	\N	\N	\N	\N	2025-08-06 15:00:43	2025-08-06 15:00:43
74	No	\N	\N	\N	\N	2025-08-06 15:02:14	2025-08-06 15:02:14
75	No	\N	\N	\N	\N	2025-08-06 15:03:45	2025-08-06 15:03:45
76	No	\N	\N	\N	\N	2025-08-06 15:06:05	2025-08-06 15:06:05
77	No	\N	\N	\N	\N	2025-08-06 15:07:54	2025-08-06 15:07:54
78	No	\N	\N	\N	\N	2025-08-06 15:10:09	2025-08-06 15:10:09
79	No	\N	\N	\N	\N	2025-08-06 19:52:41	2025-08-06 19:52:41
80	No	\N	\N	\N	\N	2025-08-06 20:11:03	2025-08-06 20:11:03
81	No	\N	\N	\N	\N	2025-08-06 23:30:08	2025-08-06 23:30:08
82	No	\N	\N	\N	\N	2025-08-07 02:23:45	2025-08-07 02:23:45
83	No	\N	\N	\N	\N	2025-08-07 04:15:37	2025-08-07 04:15:37
84	No	\N	\N	\N	\N	2025-08-07 04:18:25	2025-08-07 04:18:25
85	No	\N	\N	\N	\N	2025-08-07 07:53:14	2025-08-07 07:53:14
86	No	\N	\N	\N	\N	2025-08-07 07:55:26	2025-08-07 07:55:26
87	No	\N	\N	\N	\N	2025-08-07 07:57:10	2025-08-07 07:57:10
88	No	\N	\N	\N	\N	2025-08-07 07:58:20	2025-08-07 07:58:20
89	No	\N	\N	\N	\N	2025-08-07 08:03:27	2025-08-07 08:03:27
90	No	\N	\N	\N	\N	2025-08-07 08:04:56	2025-08-07 08:04:56
91	No	\N	\N	\N	\N	2025-08-07 08:15:16	2025-08-07 08:15:16
42	Si	LKJIHUGYFTDRGTYHUJI	Primaria Leonceo Gonzales	LKJIHUGYCFGHUJIKOJIH	Activo	2025-08-01 00:32:38	2025-08-01 00:32:38
43	Si	lkjihugyftdrfrgthyuko	Primaria Vicente Guerrero	mknjbhgfcvhjkljhg	Activo	2025-08-01 00:34:48	2025-08-01 00:34:48
107	No	\N	\N	\N	\N	2025-08-07 19:53:43	2025-08-07 19:53:43
47	Si	jnhbgvfcdvgbhnj	Primaria Vicente Guerrero	kmjnhbygtfrghyjumki	Activo	2025-08-01 01:13:15	2025-08-01 01:13:15
48	Si	mjnbhgvfdfghjj	Primaria Leonceo Gonzales	nhbgtvfrdvgbhnjmhbgvfcd	Activo	2025-08-01 01:15:27	2025-08-01 01:15:27
49	Si	hnbgvfcdfvgbhnbgvf	Primaria Leonceo Gonzales	nhbgvfdefrgthyygt	Activo	2025-08-01 01:19:10	2025-08-01 01:19:10
50	Si	njhgfdfghjhgfd	Primaria Sor Juana	jhngfdfghjgfdgh	Activo	2025-08-01 01:23:40	2025-08-01 01:23:40
109	Si	segundo	Primaria Vicente Guerrero	jhygbtfgyhu	Activo	2025-08-07 23:28:09	2025-08-07 23:28:09
52	Si	602	Universidad UTVCO	dmkksksakksa	Activo	2025-08-01 23:32:40	2025-08-01 23:32:40
53	Si	602	Universidad UTVCO	dmkksksakksa	Activo	2025-08-01 23:32:41	2025-08-01 23:32:41
110	Si	segundo	Primaria Vicente Guerrero	jhygbtfgyhu	Activo	2025-08-07 23:30:43	2025-08-07 23:30:43
111	Si	segundo	Primaria Vicente Guerrero	jhygbtfgyhu	Activo	2025-08-07 23:32:13	2025-08-07 23:32:13
112	No	\N	\N	\N	\N	2025-08-08 00:19:56	2025-08-08 00:19:56
113	No	\N	\N	\N	\N	2025-08-08 00:20:22	2025-08-08 00:20:22
59	Si	602	Primaria Sor Juana	dmkksksakksa	Activo	2025-08-02 00:08:21	2025-08-02 00:08:21
60	Si	602	Primaria Vicente Guerrero	dmkksksakksa	Activo	2025-08-02 00:38:58	2025-08-02 00:38:58
61	Si	3B	Universidad UTVCO	Ninguna	Activo	2025-08-02 00:47:59	2025-08-02 00:47:59
62	Si	602	Universidad UTVCO	\N	Activo	2025-08-06 00:58:46	2025-08-06 00:58:46
63	No	\N	\N	\N	\N	2025-08-06 00:59:33	2025-08-06 00:59:33
114	Si	kjnhgftvhyujikoi	Primaria Vicente Guerrero	uhgyftgyhujiko	Activo	2025-08-08 00:21:24	2025-08-08 00:34:34
108	Si	mkjhghyuj	Primaria Leonceo Gonzales	\N	Activo	2025-08-07 23:04:49	2025-08-08 03:11:08
115	Si	segundo	Primaria Vicente Guerrero	\N	Activo	2025-08-08 03:15:16	2025-08-08 07:39:05
\.


--
-- TOC entry 5067 (class 0 OID 29580)
-- Dependencies: 236
-- Data for Name: alumno_dato_medico; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.alumno_dato_medico (id, alergia, alergia_descripcion, tipo_sangre, tratamiento_medico, tratamiento_descripcion, enfermedad_cronica, enfermedad_descripcion, tutor_emergencia, telefono_emergencia, alumno_id, created_at, updated_at) FROM stdin;
12	Si	LKJHGFCHJUKILPÑ	A+	t	JNHBGVFGNHJKJHGFGH	Si	MKJHUGYFTDRFGTHYJUIK	LMKJHGFCXDCFGJIK	2222222222	42	2025-08-01 00:32:38	2025-08-01 00:32:38
13	Si	khjgfdfcgthyjukiolpjhg	A+	t	khjgyftdrsfrgthyujiko	Si	mkjhugyftdrgthyjuiko	kjhugyftdghyjukiljhgfh	7777777777	43	2025-08-01 00:34:48	2025-08-01 00:34:48
17	Si	mjnhbgvfcdefrvgbhnj	A+	t	njvfrcdefrgtyhu	Si	mjnhbgfrdcefrgtyh	mkjnhbgtfrdgthyuj	6666666666	47	2025-08-01 01:13:15	2025-08-01 01:13:15
18	Si	nhbgvfdegt	A+	t	nhbgvfcdfvgbh	No	nhbgvfcdfvgbh	gfdfghjhgfd	8888888888	48	2025-08-01 01:15:27	2025-08-01 01:15:27
19	Si	nhbgvfcdxszcdfvg	A+	t	nhbgvfcdexcfvgb	Si	nhbgvfcdfvgbh	bhgvfcdvgbhgvf	7777777777	49	2025-08-01 01:19:10	2025-08-01 01:19:10
22	Si	wdejhushujsjkajksa	A+	f	Tratamiento para el dolor de estomago	Si	ldkxskkklxsalksa	teresa hernandez alonso	9512503401	52	2025-08-01 23:32:40	2025-08-01 23:32:40
23	Si	wdejhushujsjkajksa	A+	f	Tratamiento para el dolor de estomago	Si	ldkxskkklxsalksa	teresa hernandez alonso	9512503401	53	2025-08-01 23:32:41	2025-08-01 23:32:41
24	Si	wdejhushujsjkajksa	AB+	t	Tratamiento para el dolor de estomago	Si	ldkxskkklxsalksa	teresa hernandez alonso	9512503401	54	2025-08-02 00:08:21	2025-08-02 00:08:21
25	Si	wdejhushujsjkajksa	AB+	t	Tratamiento para el dolor de estomago	Si	ldkxskkklxsalksa	teresa hernandez alonso	9512503401	55	2025-08-02 00:38:58	2025-08-02 00:38:58
26	No	Ninguna	B+	f	Ninguna	No	Ninguna	Javier Alberto	923726718239	56	2025-08-02 00:47:59	2025-08-02 00:47:59
27	Si	jnhbgvfgbhnj	A+	t	hfjdndjdnj	Si	nhbgvfgbhnjhbgv	teresa hernandez alonso	9512503401	57	2025-08-06 00:58:46	2025-08-06 00:58:46
28	No	\N	B-	f	\N	No	\N	teresa hernandez alonso	9512503401	58	2025-08-06 00:59:33	2025-08-06 00:59:33
29	No	\N	A+	f	\N	No	\N	teresa hernandez alonso	9512503401	60	2025-08-06 01:08:49	2025-08-06 01:08:49
30	No	\N	A+	f	\N	No	\N	ttttttttt	7777777777	61	2025-08-06 14:39:53	2025-08-06 14:39:53
31	No	\N	A+	f	\N	No	\N	jhgfds	4444444434	63	2025-08-06 14:42:42	2025-08-06 14:42:42
32	No	\N	A+	f	\N	No	\N	dfghjk	7777777777	64	2025-08-06 14:45:30	2025-08-06 14:45:30
33	No	\N	A+	f	\N	No	\N	edrfgthyjuk	7777777777	65	2025-08-06 14:47:12	2025-08-06 14:47:12
34	No	\N	A+	f	\N	No	\N	derftgbhnj	9999999999	66	2025-08-06 14:49:48	2025-08-06 14:49:48
35	No	\N	A+	f	\N	No	\N	edrfgthj	8888888888	67	2025-08-06 14:51:56	2025-08-06 14:51:56
36	No	\N	A+	f	\N	No	\N	sxdcfvgbhnj	9999999999	68	2025-08-06 15:00:43	2025-08-06 15:00:43
37	No	\N	B+	f	\N	No	\N	cfvgbhnjmk	8888888888	69	2025-08-06 15:02:14	2025-08-06 15:02:14
38	No	\N	A+	f	\N	No	\N	sedrftgyhujikol	9999999999	70	2025-08-06 15:03:45	2025-08-06 15:03:45
39	No	\N	A+	f	\N	No	\N	sedfrgthyujik	8888888888	71	2025-08-06 15:06:05	2025-08-06 15:06:05
40	No	\N	A+	f	\N	No	\N	sedrftgyhujik	6666666666	72	2025-08-06 15:07:54	2025-08-06 15:07:54
41	No	\N	A+	f	\N	No	\N	swdefrtgyhujk	6666666666	73	2025-08-06 15:10:09	2025-08-06 15:10:09
42	No	\N	A+	f	\N	No	\N	teresa hernandez alonso	2222222222	74	2025-08-06 19:52:41	2025-08-06 19:52:41
43	No	\N	A+	f	\N	No	\N	teresa hernandez alonso	2222222222	75	2025-08-06 20:11:03	2025-08-06 20:11:03
44	No	\N	A+	f	\N	No	\N	dcfvgbhnjk	4444444444	76	2025-08-06 23:30:08	2025-08-06 23:30:08
45	No	\N	A+	f	\N	No	\N	drfgthyujikhg	2222222222	77	2025-08-07 02:23:45	2025-08-07 02:23:45
46	No	\N	A+	f	\N	No	\N	juhygtfrede	1234567891	78	2025-08-07 04:15:37	2025-08-07 04:15:37
47	No	\N	A+	f	\N	No	\N	dscfhuj	7777777777	79	2025-08-07 04:18:25	2025-08-07 04:18:25
48	No	\N	A+	f	\N	No	\N	ghftrferty	1111111111	80	2025-08-07 07:53:14	2025-08-07 07:53:14
49	No	\N	A+	f	\N	No	\N	fghuythrgfedfrgthy	2222222222	81	2025-08-07 07:55:26	2025-08-07 07:55:26
50	Si	vgbhnjmkjnhgjk	A+	f	\N	Si	jhgfcdfghjhg	njhgfcdgvhjk	7777777777	82	2025-08-07 07:57:10	2025-08-07 07:57:10
51	No	\N	A+	f	\N	No	\N	dfghyjgtrfgty	2222222222	83	2025-08-07 07:58:20	2025-08-07 07:58:20
52	No	\N	A+	f	\N	No	\N	FRGTHYJUJTRSDFGHJ	1234567891	84	2025-08-07 08:03:27	2025-08-07 08:03:27
53	No	\N	B-	f	\N	No	\N	dfghjuhygtfrde	1234567891	85	2025-08-07 08:04:56	2025-08-07 08:04:56
54	No	\N	A+	f	\N	No	\N	mkjnhgtfr	0987654321	86	2025-08-07 08:15:16	2025-08-07 08:15:16
70	No	\N	A+	f	\N	No	\N	jhgfvhju	1111111111	102	2025-08-07 19:53:43	2025-08-07 19:53:43
72	Si	fdrftgyhujhygt	A+	t	njhbgvbhnjhb	Si	bhgvfcvgbhbgvfbhnj	jhgfvhju	1111111111	104	2025-08-07 23:28:09	2025-08-07 23:28:09
73	Si	fdrftgyhujhygt	A+	f	\N	Si	bhgvfcvgbhbgvfbhnj	jhgfvhju	1111111111	105	2025-08-07 23:30:43	2025-08-07 23:30:43
74	Si	fdrftgyhujhygt	A+	f	\N	Si	bhgvfcvgbhbgvfbhnj	jhgfvhju	1111111111	106	2025-08-07 23:32:13	2025-08-07 23:32:13
75	No	\N	A+	f	\N	No	\N	hbgvfcderftgyhu	1111111111	107	2025-08-08 00:19:56	2025-08-08 00:19:56
76	No	\N	A+	f	\N	No	\N	hbgvfcderftgyhu	1111111111	108	2025-08-08 00:20:22	2025-08-08 00:20:22
20	No	\N	A-	f	\N	Si	bgvfcdxscfvgbhn	nhbgvfcdxcfvgbhyjuyg	8888888888	50	2025-08-01 01:23:40	2025-08-08 03:31:14
78	No	\N	A+	f	\N	Si	MKJNHBGVF	JHUBGVFC	9999999999	110	2025-08-08 03:15:16	2025-08-08 07:39:05
77	No	\N	B-	f	\N	No	\N	hbgvfcderftgyhu	1111111111	109	2025-08-08 00:21:24	2025-08-08 02:09:15
71	No	\N	A-	f	\N	No	\N	ereftgyhgrfedw	2222222222	103	2025-08-07 23:04:50	2025-08-08 03:11:08
\.


--
-- TOC entry 5077 (class 0 OID 29669)
-- Dependencies: 246
-- Data for Name: cache; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cache (key, value, expiration) FROM stdin;
\.


--
-- TOC entry 5078 (class 0 OID 29676)
-- Dependencies: 247
-- Data for Name: cache_locks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cache_locks (key, owner, expiration) FROM stdin;
\.


--
-- TOC entry 5057 (class 0 OID 29501)
-- Dependencies: 226
-- Data for Name: edificios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.edificios (id, nombre_edificio, direccion, created_at, updated_at) FROM stdin;
4	Edificio A	Guerrero 8, Barrio de San Pablo, 71270 San Pablo Huixtepec, Oax.	\N	\N
5	Edificio B	Guerrero 8, Barrio de San Pablo, 71270 San Pablo Huixtepec, Oax.	\N	\N
\.


--
-- TOC entry 5073 (class 0 OID 29620)
-- Dependencies: 242
-- Data for Name: inscripcion_reinscripcion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inscripcion_reinscripcion (id, tipo_pago, periodo, fecha_inscripcion, estado, alumno_id, taller_id, pago_id, created_at, updated_at) FROM stdin;
9	inscripción	Agosto-Diciembre	2025-08-01	pendiente	42	3	\N	2025-08-01 00:32:38	2025-08-01 00:32:38
10	inscripción	Agosto-Diciembre	2025-08-01	pendiente	43	4	\N	2025-08-01 00:34:48	2025-08-01 00:34:48
11	inscripción	Agosto-Diciembre	2025-08-01	pendiente	47	6	\N	2025-08-01 01:13:15	2025-08-01 01:13:15
12	inscripción	Agosto-Diciembre	2025-08-01	pendiente	48	4	\N	2025-08-01 01:15:27	2025-08-01 01:15:27
13	inscripción	Agosto-Diciembre	2025-08-01	pendiente	49	3	\N	2025-08-01 01:19:10	2025-08-01 01:19:10
14	inscripción	Agosto-Diciembre	2025-08-01	pendiente	50	1	\N	2025-08-01 01:23:40	2025-08-01 01:23:40
15	inscripción	Agosto-Diciembre	2025-08-01	pendiente	52	5	\N	2025-08-01 23:32:40	2025-08-01 23:32:40
16	inscripción	Agosto-Diciembre	2025-08-01	pendiente	53	5	\N	2025-08-01 23:32:41	2025-08-01 23:32:41
17	inscripción	Agosto-Diciembre	2025-08-02	pendiente	54	2	\N	2025-08-02 00:08:21	2025-08-02 00:08:21
18	reinscripción	Agosto-Diciembre	2025-08-02	pendiente	55	2	\N	2025-08-02 00:38:58	2025-08-02 00:38:58
19	inscripción	Agosto-Diciembre	2025-08-02	pendiente	56	3	\N	2025-08-02 00:47:59	2025-08-02 00:47:59
20	inscripción	Agosto-Diciembre	2025-08-06	pendiente	57	1	\N	2025-08-06 00:58:46	2025-08-06 00:58:46
21	inscripción	Agosto-Diciembre	2025-08-06	pendiente	58	1	\N	2025-08-06 00:59:33	2025-08-06 00:59:33
22	inscripción	Agosto-Diciembre	2025-08-06	pendiente	60	1	\N	2025-08-06 01:08:49	2025-08-06 01:08:49
23	inscripción	Agosto-Diciembre	2025-08-06	pendiente	61	8	\N	2025-08-06 14:39:53	2025-08-06 14:39:53
24	reinscripción	Agosto-Diciembre	2025-08-06	pendiente	63	8	\N	2025-08-06 14:42:42	2025-08-06 14:42:42
25	inscripción	Agosto-Diciembre	2025-08-06	pendiente	64	8	\N	2025-08-06 14:45:30	2025-08-06 14:45:30
26	reinscripción	Agosto-Diciembre	2025-08-06	pendiente	65	8	\N	2025-08-06 14:47:12	2025-08-06 14:47:12
27	inscripción	Agosto-Diciembre	2025-08-06	pendiente	66	8	\N	2025-08-06 14:49:48	2025-08-06 14:49:48
28	inscripción	Agosto-Diciembre	2025-08-06	pendiente	67	8	\N	2025-08-06 14:51:56	2025-08-06 14:51:56
29	reinscripción	Agosto-Diciembre	2025-08-06	pendiente	68	8	\N	2025-08-06 15:00:43	2025-08-06 15:00:43
30	reinscripción	Agosto-Diciembre	2025-08-06	pendiente	69	8	\N	2025-08-06 15:02:14	2025-08-06 15:02:14
31	inscripción	Agosto-Diciembre	2025-08-06	pendiente	70	8	\N	2025-08-06 15:03:45	2025-08-06 15:03:45
32	inscripción	Agosto-Diciembre	2025-08-06	pendiente	71	8	\N	2025-08-06 15:06:05	2025-08-06 15:06:05
33	reinscripción	Agosto-Diciembre	2025-08-06	pendiente	72	8	\N	2025-08-06 15:07:54	2025-08-06 15:07:54
34	reinscripción	Agosto-Diciembre	2025-08-06	pendiente	73	8	\N	2025-08-06 15:10:09	2025-08-06 15:10:09
35	inscripción	Agosto-Diciembre	2025-08-06	pendiente	74	1	\N	2025-08-06 19:52:41	2025-08-06 19:52:41
36	inscripción	Agosto-Diciembre	2025-08-06	pendiente	75	2	\N	2025-08-06 20:11:03	2025-08-06 20:11:03
37	inscripción	Agosto-Diciembre	2025-08-06	pendiente	76	1	\N	2025-08-06 23:30:08	2025-08-06 23:30:08
38	inscripción	Agosto-Diciembre	2025-08-07	pendiente	77	1	\N	2025-08-07 02:23:45	2025-08-07 02:23:45
39	inscripción	Agosto-Diciembre	2025-08-07	pendiente	78	1	\N	2025-08-07 04:15:37	2025-08-07 04:15:37
40	inscripción	Agosto-Diciembre	2025-08-07	pendiente	79	6	\N	2025-08-07 04:18:25	2025-08-07 04:18:25
41	inscripción	Agosto-Diciembre	2025-08-07	pendiente	80	1	\N	2025-08-07 07:53:14	2025-08-07 07:53:14
42	inscripción	Agosto-Diciembre	2025-08-07	pendiente	81	2	\N	2025-08-07 07:55:26	2025-08-07 07:55:26
43	inscripción	Agosto-Diciembre	2025-08-07	pendiente	82	6	\N	2025-08-07 07:57:10	2025-08-07 07:57:10
44	inscripción	Agosto-Diciembre	2025-08-07	pendiente	83	4	\N	2025-08-07 07:58:20	2025-08-07 07:58:20
45	inscripción	Agosto-Diciembre	2025-08-07	pendiente	84	1	\N	2025-08-07 08:03:27	2025-08-07 08:03:27
46	inscripción	Agosto-Diciembre	2025-08-07	pendiente	85	2	\N	2025-08-07 08:04:56	2025-08-07 08:04:56
47	inscripción	Agosto-Diciembre	2025-08-07	pendiente	86	1	\N	2025-08-07 08:15:16	2025-08-07 08:15:16
63	inscripción	Agosto-Diciembre	2025-08-07	pendiente	102	1	\N	2025-08-07 19:53:43	2025-08-07 19:53:43
64	inscripción	Agosto-Diciembre	2025-08-07	pendiente	103	1	\N	2025-08-07 23:04:50	2025-08-07 23:04:50
65	inscripción	Agosto-Diciembre	2025-08-07	pendiente	104	1	\N	2025-08-07 23:28:09	2025-08-07 23:28:09
66	inscripción	Agosto-Diciembre	2025-08-07	pendiente	105	1	\N	2025-08-07 23:30:43	2025-08-07 23:30:43
67	inscripción	Agosto-Diciembre	2025-08-07	pendiente	106	1	\N	2025-08-07 23:32:13	2025-08-07 23:32:13
68	inscripción	Agosto-Diciembre	2025-08-08	pendiente	107	1	\N	2025-08-08 00:19:57	2025-08-08 00:19:57
69	inscripción	Agosto-Diciembre	2025-08-08	pendiente	108	1	\N	2025-08-08 00:20:22	2025-08-08 00:20:22
70	inscripción	Agosto-Diciembre	2025-08-08	pendiente	109	1	\N	2025-08-08 00:21:24	2025-08-08 00:21:24
71	reinscripción	Agosto-Diciembre	2025-08-08	pendiente	109	1	\N	2025-08-08 00:33:31	2025-08-08 00:33:31
72	reinscripción	Agosto-Diciembre	2025-08-08	pendiente	109	1	\N	2025-08-08 00:34:34	2025-08-08 00:34:34
73	reinscripción	Agosto-Diciembre	2025-08-08	pendiente	109	1	\N	2025-08-08 00:35:48	2025-08-08 00:35:48
74	reinscripción	Agosto-Diciembre	2025-08-08	pendiente	109	2	\N	2025-08-08 00:41:07	2025-08-08 00:41:07
75	reinscripción	Agosto-Diciembre	2025-08-08	pendiente	109	2	\N	2025-08-08 02:07:14	2025-08-08 02:07:14
76	reinscripción	Agosto-Diciembre	2025-08-08	pendiente	109	2	\N	2025-08-08 02:09:15	2025-08-08 02:09:15
77	reinscripción	Agosto-Diciembre	2025-08-08	pendiente	103	1	\N	2025-08-08 03:11:08	2025-08-08 03:11:08
78	inscripción	Agosto-Diciembre	2025-08-08	pendiente	110	3	\N	2025-08-08 03:15:16	2025-08-08 03:15:16
79	reinscripción	Agosto-Diciembre	2025-08-08	pendiente	110	3	\N	2025-08-08 03:17:09	2025-08-08 03:17:09
80	reinscripción	Agosto-Diciembre	2025-08-08	pendiente	50	1	\N	2025-08-08 03:30:10	2025-08-08 03:30:10
81	reinscripción	Agosto-Diciembre	2025-08-08	pendiente	50	5	\N	2025-08-08 03:31:14	2025-08-08 03:31:14
82	reinscripción	Agosto-Diciembre	2025-08-08	pendiente	110	7	\N	2025-08-08 07:39:05	2025-08-08 07:39:05
\.


--
-- TOC entry 5055 (class 0 OID 29487)
-- Dependencies: 224
-- Data for Name: maestros; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.maestros (id, nombre, apellido_paterno, apellido_materno, telefono, correo, especialidad, usuario_id, created_at, updated_at) FROM stdin;
11	Belén Estefanía	Corres	Hernández	9511234567	belen.corres@example.com	Taller de guitarra	7	2025-07-31 17:59:49	2025-07-31 17:59:49
12	Abdel Ulises	Pérez	García	9512345678	abdel.perez@example.com	Taller música y solfeo	8	2025-07-31 17:59:49	2025-07-31 17:59:49
13	Heriberto Alberto	Robles	Santiago	9513456789	heriberto.robles@example.com	Taller de dibujo infantil	9	2025-07-31 17:59:49	2025-07-31 17:59:49
14	José Manuel	Bautista	Sumano	9514567890	jose.bautista@example.com	Taller de fotografía	10	2025-07-31 17:59:49	2025-07-31 17:59:49
15	Cesar Isidro	Ortiz		9515678901	cesar.ortiz@example.com	Danza folclórica	11	2025-07-31 17:59:49	2025-07-31 17:59:49
16	Carlos Manuel	Ortiz	Martínez	9516789012	carlos.ortiz@example.com	Decoración en cerámica	12	2025-07-31 17:59:49	2025-07-31 17:59:49
17	Javier	Contreras	Ogarrio	9517890123	javier.contreras@example.com	Marimba	13	2025-07-31 17:59:49	2025-07-31 17:59:49
18	Francisco	Merlín	Soto	9518901234	francisco.merlin@example.com	Dibujo y pintura	14	2025-07-31 17:59:49	2025-07-31 17:59:49
19	Filiberto Victor	Cruz	Hernández	9519012345	filiberto.cruz@example.com	Dibujo y pintura	15	2025-07-31 17:59:49	2025-07-31 17:59:49
\.


--
-- TOC entry 5075 (class 0 OID 29644)
-- Dependencies: 244
-- Data for Name: mensualidad; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.mensualidad (id, mes, alumno_id, pago_id, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5049 (class 0 OID 29455)
-- Dependencies: 218
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.migrations (id, migration, batch) FROM stdin;
1	2025_07_18_021009_create_usuario_table	1
2	2025_07_18_021138_create_tutor_table	1
3	2025_07_18_021448_create_maestros_table	1
4	2025_07_18_021629_create_edificio_table	1
5	2025_07_18_140914_create_salones_table	1
6	2025_07_18_141042_create_talleres_table	1
7	2025_07_18_144401_create_alumno_academico_table.	1
8	2025_07_18_144535_create_alumno_table	1
9	2025_07_18_144717_create_alumno_dato_medico_table	1
10	2025_07_18_144946_create_administrador_table	1
11	2025_07_18_145000_create_pagos_table	1
12	2025_07_18_145118_create_inscripcion_reinscripcion_table	1
13	2025_07_18_145357_create_mensualidad_table	1
14	2025_07_21_184654_create_sessions_table	1
15	2025_07_23_235739_create_cache_table	1
16	2025_07_29_171444_create_personal_access_tokens_table	2
17	2025_08_06_003140_update_campos_nullable_en_alumno_academico	3
18	2025_08_07_071007_add_usuario_id_to_inscripcion_reinscripcion_table	4
19	2025_08_07_183933_remove_usuario_id_from_inscripcion_reinscripcion_table	5
\.


--
-- TOC entry 5071 (class 0 OID 29609)
-- Dependencies: 240
-- Data for Name: pagos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pagos (id, monto, folio, fecha_emision, fecha_vencimiento, estado, tipo_pago, pdf_ruta, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5080 (class 0 OID 29685)
-- Dependencies: 249
-- Data for Name: personal_access_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.personal_access_tokens (id, tokenable_type, tokenable_id, name, token, abilities, last_used_at, expires_at, created_at, updated_at) FROM stdin;
1	App\\Models\\Usuario	2	API Token	8462a5837c1787a50b1b204b09cd7717349a058f7e725447015de112ed13ede2	["*"]	\N	\N	2025-07-29 17:56:01	2025-07-29 17:56:01
2	App\\Models\\Usuario	3	API Token	36ac68f42ccff5b06229f8ef081e13608c7312c71510cdce9e2bf342cea8845f	["*"]	\N	\N	2025-07-29 18:06:18	2025-07-29 18:06:18
3	App\\Models\\Usuario	3	API Token	e7c4944ed0c6e79fe67895e272a51c82888d7fcf3ba2bb7bafbc54ed51bb3ac7	["*"]	\N	\N	2025-07-29 18:07:33	2025-07-29 18:07:33
20	App\\Models\\Usuario	16	API Token	6469d0cc63344af83fdc9a109c27e6b93e4b34c739f6635d7f17fa2f3e04d6c0	["*"]	2025-08-06 00:51:09	\N	2025-08-06 00:47:13	2025-08-06 00:51:09
16	App\\Models\\Usuario	3	API Token	2605bc8c8053f4e82ed0419c9c5d8a0350e0b31acb024507da7135c89f3ce88d	["*"]	2025-07-31 01:55:13	\N	2025-07-31 01:17:18	2025-07-31 01:55:13
23	App\\Models\\Usuario	17	API Token	bb90407c25d9e6bb5bdca124ad78bd4358ef3eaada930786ffd4befe1b3af954	["*"]	2025-08-08 05:34:54	\N	2025-08-06 19:43:36	2025-08-08 05:34:54
41	App\\Models\\Usuario	21	API Token	c6c13a4110d4ef2200833170dd500be0d86b04aba14c78fa23d2f16c9fdf206c	["*"]	2025-08-08 07:47:23	\N	2025-08-08 07:46:30	2025-08-08 07:47:23
5	App\\Models\\Usuario	4	API Token	f825ed7a4d1d29bc89c722f80a18da9c60e7ee60c3eaceeaf6b79d07dc46f1d0	["*"]	\N	\N	2025-07-29 23:47:26	2025-07-29 23:47:26
6	App\\Models\\Usuario	4	API Token	c2dc1564b67dbf13879e125c3d553675e9c4a489c2ef0bc222cc410e44b73703	["*"]	\N	\N	2025-07-29 23:47:33	2025-07-29 23:47:33
7	App\\Models\\Usuario	5	API Token	6b9a30cf98ff0edf43fade3a4a81e6d9082d35181a533ec720ec49a64290992b	["*"]	\N	\N	2025-07-29 23:49:10	2025-07-29 23:49:10
8	App\\Models\\Usuario	6	API Token	4ec1be9f2061cfbb2bf8d451988981e0b4200b94154b4543ede061ca820201d6	["*"]	\N	\N	2025-07-29 23:50:38	2025-07-29 23:50:38
9	App\\Models\\Usuario	1	API Token	9ae2419efe75ee970b1758ac837436205e86023d4c90c65eb9c630ae67f4a1a8	["*"]	\N	\N	2025-07-30 01:29:19	2025-07-30 01:29:19
10	App\\Models\\Usuario	1	API Token	b57c80420210f14b6b1e50d38d73328dd59e8cf02eca8f94b8122488ecbbd591	["*"]	\N	\N	2025-07-30 15:02:18	2025-07-30 15:02:18
22	App\\Models\\Usuario	17	API Token	3a615320708538110de404fea9314ae9dd03859576d54b6f21a1231ac1674928	["*"]	2025-08-06 15:17:25	\N	2025-08-06 14:38:02	2025-08-06 15:17:25
21	App\\Models\\Usuario	17	API Token	8645098cd131fa0173649445c778ad51637a0241c3f5cbe5cffab46a40c686f8	["*"]	2025-08-06 01:08:49	\N	2025-08-06 00:56:42	2025-08-06 01:08:49
4	App\\Models\\Usuario	3	API Token	3b15e2910d6f5bc6b041465383b38136cdb276d1ab8a7b9f6509469aed4d5b21	["*"]	2025-07-30 21:43:41	\N	2025-07-29 19:44:20	2025-07-30 21:43:41
27	App\\Models\\Usuario	19	API Token	02e8f78cfafc9cee4bad35c0d637115e60a14e9a6decb7447ba525ba5ffec8db	["*"]	2025-08-07 18:27:50	\N	2025-08-07 08:02:01	2025-08-07 18:27:50
17	App\\Models\\Usuario	16	API Token	51ac7cc3d4f78ba7359ea397c3960ffacdedc12f17f9bfa96544340ae3b50f9c	["*"]	2025-08-01 01:23:40	\N	2025-08-01 00:30:40	2025-08-01 01:23:40
11	App\\Models\\Usuario	1	API Token	42c81b415de9095b3484f3e890211ff3cf1eb8fe064bcadca9475dab77368156	["*"]	2025-07-31 00:38:22	\N	2025-07-30 21:35:10	2025-07-31 00:38:22
13	App\\Models\\Usuario	1	API Token	99d7734d8957e9e874e7196637be3e77bac1c7e4f5500fef444b1eb4add9efc5	["*"]	\N	\N	2025-07-31 00:39:10	2025-07-31 00:39:10
24	App\\Models\\Usuario	18	API Token	139277283a9e9b5a3d389b1be24fd86951525c1eeded869ec9cd67270d053033	["*"]	\N	\N	2025-08-06 20:32:25	2025-08-06 20:32:25
12	App\\Models\\Usuario	1	API Token	4cedbf2d073507d668bf1ee6cad3d9f192c20a92fa8c632573fc86cadc076627	["*"]	2025-07-31 00:45:50	\N	2025-07-30 21:53:01	2025-07-31 00:45:50
14	App\\Models\\Usuario	3	API Token	ddcba363550aab5534923aaf9e254088fc3d19d36a543855885d458c3057f99e	["*"]	\N	\N	2025-07-31 01:00:33	2025-07-31 01:00:33
15	App\\Models\\Usuario	3	API Token	03207744f0f7531d587b170b96cbf7128e695bae4ca3e78750af119db36765b4	["*"]	2025-07-31 01:11:42	\N	2025-07-31 01:08:03	2025-07-31 01:11:42
36	App\\Models\\Usuario	21	API Token	858da6bc0182cb662a04a1b3195274d6d5237b0fe11a31c9089d831799673bc3	["*"]	\N	\N	2025-08-08 05:50:16	2025-08-08 05:50:16
28	App\\Models\\Usuario	19	API Token	7e27767fd764e8d6126482cce2e8ea6d93ac149e7265134c07369bc25eb17d7f	["*"]	2025-08-07 18:54:05	\N	2025-08-07 18:52:38	2025-08-07 18:54:05
26	App\\Models\\Usuario	18	API Token	a578c702c6a77561065f7b0b072b00630c9d7fe6b89d85d1fb9fe69c7f2408df	["*"]	2025-08-07 07:58:19	\N	2025-08-07 06:37:15	2025-08-07 07:58:19
25	App\\Models\\Usuario	17	API Token	8bb473469cf78552d9e4bbdcd802564a46d5dac9276c0a6503c2a1c1eb6e896a	["*"]	2025-08-07 04:18:25	\N	2025-08-06 21:32:11	2025-08-07 04:18:25
18	App\\Models\\Usuario	17	API Token	cd89cb82d313180cabc5968238fa59f61831321e2b069a7a588249eec0b1f065	["*"]	2025-08-02 00:47:59	\N	2025-08-01 23:31:19	2025-08-02 00:47:59
19	App\\Models\\Usuario	17	API Token	20a23f2db83a4726451a12c4d96ad6f7c891ddc11401a7e3e8fc0d0b773b1526	["*"]	\N	\N	2025-08-04 16:32:12	2025-08-04 16:32:12
37	App\\Models\\Usuario	21	API Token	704cde111b5ab4d10338ad31d38fd6b964b08edd61309916d21a9b440cc47732	["*"]	\N	\N	2025-08-08 06:57:27	2025-08-08 06:57:27
31	App\\Models\\Usuario	17	API Token	737a1c1b0e8f50892d63d16eeab4452f8b7aafe27290f632e69bcbd6c7e6230d	["*"]	2025-08-07 23:26:11	\N	2025-08-07 22:49:38	2025-08-07 23:26:11
33	App\\Models\\Usuario	20	API Token	6ff4917ca14de2170d8a4716cee45ab208dd7938a7ae8b9ad413da351709fef3	["*"]	2025-08-08 03:10:35	\N	2025-08-08 00:18:43	2025-08-08 03:10:35
32	App\\Models\\Usuario	19	API Token	3cd6a2e617a8d72d3757a23553136ed0e61e018b000709e96ef427ed27e0f534	["*"]	2025-08-07 23:32:13	\N	2025-08-07 23:26:51	2025-08-07 23:32:13
29	App\\Models\\Usuario	19	API Token	bcf5d00ac5f374e4eceeacf33bbcec5845d371350fd26f0feba157afc109e5da	["*"]	2025-08-07 20:10:11	\N	2025-08-07 19:00:29	2025-08-07 20:10:11
30	App\\Models\\Usuario	17	API Token	dd5850c27d2d14103977b75973446c11fe24bf7be0d957b93829a0b95a3246cd	["*"]	\N	\N	2025-08-07 20:43:18	2025-08-07 20:43:18
35	App\\Models\\Usuario	16	API Token	8a029b3d536fb4fcd08e85dcbff2bc54f228ad060e370b1e66af6b56fcc82d71	["*"]	2025-08-08 04:42:22	\N	2025-08-08 03:23:21	2025-08-08 04:42:22
34	App\\Models\\Usuario	21	API Token	aa5546524cc5f22642f7684618a1c4c6c7d7efc48f2ce521ea4d5f0f52fe34cb	["*"]	2025-08-08 03:17:09	\N	2025-08-08 03:13:51	2025-08-08 03:17:09
38	App\\Models\\Usuario	21	API Token	0705a022b60a8d943e2b9b44afe36cf7a404653b9f26f901afe1df329f98fd73	["*"]	2025-08-08 07:07:10	\N	2025-08-08 06:58:00	2025-08-08 07:07:10
40	App\\Models\\Usuario	21	API Token	5bf080d0dceb31f6cdab9b4e06d12c8180444c1e85a89f9a341cd528784e71d8	["*"]	2025-08-08 07:39:04	\N	2025-08-08 07:38:02	2025-08-08 07:39:04
39	App\\Models\\Usuario	21	API Token	20d6c9b7f56bc46dd2a6f6bfaa505ed2524a3788f27273983c99f791c2ccb764	["*"]	\N	\N	2025-08-08 07:37:24	2025-08-08 07:37:24
\.


--
-- TOC entry 5059 (class 0 OID 29510)
-- Dependencies: 228
-- Data for Name: salones; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.salones (id, nombre_salon, edificio_id, created_at, updated_at) FROM stdin;
2	Salón 1	4	\N	\N
3	Salón 2	4	\N	\N
4	Salón 3	4	\N	\N
5	Salón 1	5	\N	\N
6	Salón 2	5	\N	\N
7	Salón 3	5	\N	\N
8	Salón 4	5	\N	\N
9	Salón 5	5	\N	\N
\.


--
-- TOC entry 5076 (class 0 OID 29660)
-- Dependencies: 245
-- Data for Name: sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sessions (id, user_id, ip_address, user_agent, payload, last_activity) FROM stdin;
rrhpdUGJENLNXqnyyoDS8GI9tvoAbjkhWZZb5KRQ	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36	YTozOntzOjY6Il90b2tlbiI7czo0MDoiRUxCYkN2N256UTJGeElyVFhxU0tVSW5SS3V2SVNGTk9zMHNhQ3YxVyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=	1754553094
48ZScxg5wFISfkPTlGhrXvU9swwuf9FCoMOGr9i5	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0	YTozOntzOjY6Il90b2tlbiI7czo0MDoiZGRFTEJ6MTJUY1NZdzZtV0NuVzFsbUpqVmVITHQ4bjh4NE1DZzlzYiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=	1754553576
17osHHn7eyScK43aQwflItTvKj4jlyBAFHLhIsxm	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36	YTozOntzOjY6Il90b2tlbiI7czo0MDoiRUZEcW1adXc2cDh3WExiY2FNd0haeVFlRzBka2RiT3NzUzZFZGdzVyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=	1754553643
3ZQYiSNucN4X0Fmcu4lQh5rNDYh8XzV2ZGJAPUty	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0	YTozOntzOjY6Il90b2tlbiI7czo0MDoiUklEanh6REt0Nm5SS0ozbGNKdXNhdEFOTEQxR3hlbGNCWEhjVWdEbyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=	1754592706
d3SgygoDCjejB7lXbbteSao2oNyHIuUpqFa2muGm	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36	YTozOntzOjY6Il90b2tlbiI7czo0MDoicFNDUWNLRlU2ZmkyUnlMN2VzTFhWM21ObENSSXMzczg3UmJ3d0taRiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=	1754592731
01qMn1PKsHUQn3lfaAl3UubeOoaNEOJNiXrnfmuf	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0	YTozOntzOjY6Il90b2tlbiI7czo0MDoiRGRJT09tVFNGbW9ocTNmVGFYN0hLcjh2UGtJRHlaSUlBd3Z1YWdoRSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=	1754606918
04PVfNEOBSRY3XuVyxcpXtewYhK3t6eJkS2bDxvi	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36	YTozOntzOjY6Il90b2tlbiI7czo0MDoiU0NjWGJ1YjFqU2RSZVpZWWp3dDFQVTByczNFclVaenkwb1lEcXRFSCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=	1754606936
Rq3zTpBMAVifjbKIB2K0YtogjVHw1S7im64QdIv9	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0	YTozOntzOjY6Il90b2tlbiI7czo0MDoiUnluZ3FjbGtOOUcxb1NWUHlqWWNLeHVmTDhkUlp2OVEzT1F5REZ3MyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=	1754617415
i41T0FEzOHtgJGVbyIi5ABwJGEkHNLavjLuTOkad	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0	YTozOntzOjY6Il90b2tlbiI7czo0MDoiNWw3S0VXdVVudUFIb2JmTkFLQVVER0duQmhvNXplWXJPYVN1Q3FObSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=	1754631260
AypCoO1RzElDNtHVgrvNmjNrS0NiA8j8uPe9AkEB	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36	YTozOntzOjY6Il90b2tlbiI7czo0MDoib3NQaTZ4ZG1vM0tSOUdFSzA5V1RqS3FZWE9jYTEwV1pOdU9Rc1dIeSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=	1754631365
\.


--
-- TOC entry 5061 (class 0 OID 29522)
-- Dependencies: 230
-- Data for Name: talleres; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.talleres (id, nombre_taller, cupo_maximo, cupo_apartado, fecha_inicio, fecha_final, horario, edad_minima, edad_maxima, maestro_id, salon_id, created_at, updated_at) FROM stdin;
1	Taller de Guitarra	25	\N	2025-08-05	2025-12-05	Lunes a viernes 5:00pm–6:00pm / Lunes-Miércoles-Viernes 6:00pm–7:30pm	9	\N	11	2	2025-07-31 18:26:48	2025-07-31 18:26:48
2	Taller de dibujo infantil	20	\N	2025-08-05	2025-12-05	Grupo 1: 5:00pm–6:00pm / Grupo 2: 6:00pm–7:00pm	5	7	12	3	2025-07-31 18:26:48	2025-07-31 18:26:48
3	Taller de musica y solfeo	20	\N	2025-08-05	2025-12-05	Lunes a viernes 5:00pm–8:00pm	7	\N	13	4	2025-07-31 18:26:48	2025-07-31 18:26:48
4	Taller de fotografia	20	\N	2025-08-05	2025-12-05	Martes y jueves 6:00pm–8:00pm	10	\N	14	5	2025-07-31 18:26:48	2025-07-31 18:26:48
5	Taller de danza folclorica	50	\N	2025-08-05	2025-12-05	5:00–6:00pm (5 a 11 años) / 6:00–7:30pm (12+ años)	5	\N	15	6	2025-07-31 18:26:48	2025-07-31 18:26:48
6	Taller de ballet clasico	16	\N	2025-08-05	2025-12-05	Grupo 1: 5:00–6:00 / Grupo 2: 6:00–7:00 / Grupo 3: 7:00–8:00	5	18	16	7	2025-07-31 18:26:48	2025-07-31 18:26:48
7	Taller de decoracion en ceramica	25	\N	2025-08-05	2025-12-05	Lunes a viernes 5:00pm–8:00pm	7	\N	17	8	2025-07-31 18:26:48	2025-07-31 18:26:48
8	Taller de marimba	12	\N	2025-08-05	2025-12-05	Martes y jueves 4:00pm–6:00pm	10	\N	18	9	2025-07-31 18:26:48	2025-07-31 18:26:48
9	Taller de dibujo y pintura	60	\N	2025-08-05	2025-12-05	4:00–5:00pm (8 a 10 años) / 5:00–6:00pm (11+ años)	8	\N	19	9	2025-07-31 18:26:48	2025-07-31 18:26:48
\.


--
-- TOC entry 5053 (class 0 OID 29473)
-- Dependencies: 222
-- Data for Name: tutor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tutor (id, apellido_paterno, apellido_materno, nombres, numero_telefonico, correo, domicilio, usuario_id, created_at, updated_at) FROM stdin;
65	Carlos	Antonio	Pedro	9511882259	pedro@gmail.com	porfirio diaz No.112	17	2025-08-02 00:08:21	2025-08-02 00:08:21
66	Carlos	Antonio	Pedro	9511882259	pedro@gmail.com	porfirio diaz No.112	17	2025-08-02 00:38:58	2025-08-02 00:38:58
67	Bautista	Sumano	Josè Manuel	9279230272	pepe@Hotmail.com	Av juarez 59	17	2025-08-02 00:47:59	2025-08-02 00:47:59
69	Carlos	Antonio	Pedro	9511882259	pedro@gmail.com	porfirio diaz No.112	17	2025-08-06 00:58:46	2025-08-06 00:58:46
70	Carlos	Antonio	Pedro	9511882259	pedro@gmail.com	porfirio diaz No.112	17	2025-08-06 00:59:33	2025-08-06 00:59:33
72	Carlos	Antonio	Pedro	9511882259	pedro@gmail.com	porfirio diaz No.112	17	2025-08-06 01:08:49	2025-08-06 01:08:49
73	sxdcfvgbhnj	sedcfvgbhnj	sedrftgyh	6666666666	sedrftghyj@gmail.com	iujhygtfrds	17	2025-08-06 14:39:53	2025-08-06 14:39:53
75	defghnjmk	defghj	defghj	7777777777	dfghjk@gmail.com	ikjuhygtfds	17	2025-08-06 14:42:42	2025-08-06 14:42:42
76	edrftgyhuji	derftgyhuj	frghj	6666666666	dfghjk@gmail.com	drfgtyhujikl	17	2025-08-06 14:45:30	2025-08-06 14:45:30
77	derftgyhuj	xdcfvgbhnj	drfgbhnjmkl	9999999999	frtghyujik@gmail.com	drfgthyjuk	17	2025-08-06 14:47:12	2025-08-06 14:47:12
78	asdfghjk	sdfghjk	sdefrtgyhu	9999999999	defrgthyj@gmail.com	dcfvgbhnjm	17	2025-08-06 14:49:48	2025-08-06 14:49:48
79	sedrftgyhuj	edrftgyhuj	derftgyhuj	9999999999	drftgyhujik@gmail.com	sedrftgyhujik45	17	2025-08-06 14:51:56	2025-08-06 14:51:56
80	sedrftgyhuji	swdefrtgyhu	dfgthyuj	8888888888	dfgtyhujiko@gmail.com	wsedrftgyhujik	17	2025-08-06 15:00:43	2025-08-06 15:00:43
81	drftgyhujik	fghjkgvbhj	frtghyjk	7777777777	esdrftgyhuji@gmail.com	derftgyhujik	17	2025-08-06 15:02:14	2025-08-06 15:02:14
82	sxdcfvghjk	derftgyhujik	derftgyhuj	8888888888	drftgyhujik@gmail.com	swedrftgyhujik	17	2025-08-06 15:03:45	2025-08-06 15:03:45
83	swedrftgyhuj	derftgyhuj	sdefrgthyj	8888888888	defrgtyhujik@gmail.com	defrgthyjuk	17	2025-08-06 15:06:05	2025-08-06 15:06:05
84	swedrftgyhuji	sedrftgyhuj	derftgyhuj	3333333333	edrftgyhujiko@gmail.com	derftgyhuji	17	2025-08-06 15:07:54	2025-08-06 15:07:54
85	sedrftghyjk	derftghyju	derfgthnjm	6666666666	dfghj@gmail.com	derftgyhujiko	17	2025-08-06 15:10:09	2025-08-06 15:10:09
86	Carlos	Antonio	Pedro	9511882259	pedro@gmail.com	porfirio diaz No.112	17	2025-08-06 19:52:41	2025-08-06 19:52:41
87	Carlos	Antonio	Pedro	9511882259	pedro@gmail.com	porfirio diaz No.112	17	2025-08-06 20:11:03	2025-08-06 20:11:03
88	cfvgbhnjmk	fcvgbhnjmk	fcvgbhj	7777777777	rftgyhuji@gmail.com	rftgyhuji	17	2025-08-06 23:30:08	2025-08-06 23:30:08
89	drfghjkhyg	dfcvgbhnjmknjhbgv	dfrgthyjhgf	6666666666	drftgyhuj@gmail.com	nhbgvcfdxcfvgbhnjkmjnhg	17	2025-08-07 02:23:45	2025-08-07 02:23:45
90	jhygtrfed	jhygtfred	jyhtrgfded	1234567891	fcvghjk@gmail.com	drfgthyjkh	17	2025-08-07 04:15:37	2025-08-07 04:15:37
91	dfcvgbhnjkmhgfgtyh	fgtjkmhgyftyhuji	drftgyhujikuhygtf	1111111111	fghyjuikoijuhgytf@gmail.com	dfrgthyujikhug54	17	2025-08-07 04:18:25	2025-08-07 04:18:25
92	nhgfdsfgthyujyh	derftghyjuhgtdfsrt	sfgthytgrfdsrty	2222222222	sdfghjuhgfrd@gmail.com	wergthyjhtgrfe23	18	2025-08-07 07:53:14	2025-08-07 07:53:14
93	sdfghjuhgfdsfrgt	sdfghjgfdsfrgt	sdfghjfdsf	1111111111	sdfghyjyhgfd@gmail.com	wdefrgthgyjhtgfrdsergt23	18	2025-08-07 07:55:26	2025-08-07 07:55:26
94	drftgyhjk	mkjnhbgf	kjhgfg	2222222222	ftgyhujikjuhyg@gmail.com	jhygtfrdtgyhuj23	18	2025-08-07 07:57:10	2025-08-07 07:57:10
95	dfghjgfdsfgh	sdfrgthyjggtrfedfr	erdtfghyrefrgt	1111111111	sdfghjgtr@gmail.com	kjhgfghj21	18	2025-08-07 07:58:20	2025-08-07 07:58:20
96	dfghjhgfdgh	dfghjgfdg	dfghjgftfrthgy	1234567891	dfghjytgr@gmail.com	jhgfgh23	19	2025-08-07 08:03:27	2025-08-07 08:03:27
97	sdfgthjgfdsaf	sdfrgthygdfs	sdfgthygfds	1234567891	dfgthjkhytgr@gmail.com	drgthtygjhtgrfe12	19	2025-08-07 08:04:56	2025-08-07 08:04:56
98	mjhgtfrd	mjnhgytfrde	mkjnhbg	1234567890	mjnhgtf@gmail.com	mnjhbgvfcg12	19	2025-08-07 08:15:16	2025-08-07 08:15:16
48	ÑKLJIHUGYVFHYUJIO	LNJBHVGCFDFVGBHJKL	LKJHVGCFGVHJK	3333333333	KJFGCDGTHYUJIKO@gmail.com	bhgvfcdswajhugyftrd	16	2025-08-01 00:32:38	2025-08-01 00:32:38
49	kjihugyftgthyjukilpkjihgvfcvhjk	iudsdfrgthyjukiihugyftdr	jhugyftcdrcgthyjukihgf	8888888888	jihugyftdrftgyhui@gmail.com	lkjihuyftrdftgyhlp	16	2025-08-01 00:34:48	2025-08-01 00:34:48
53	mkjnhbgvfgbhnjmk	kmjnhbgvfgbhnjmk	lkijuhygtfyhjuik	222222222	njhuygtfrderfgt@gmail.com	jnhbgvfrcdrghnjh	16	2025-08-01 01:13:15	2025-08-01 01:13:15
54	njbhvgcfghjhg	hbgvfdefrvgthyygtfr	hgfrdefrgtyhujygtf	nhygtfrdeftgyhu	kjhgfdghjhg@gmail.com	nhbgtfvrderftghygtfr	16	2025-08-01 01:15:27	2025-08-01 01:15:27
55	nhbgvfcdfvgbhnbgvf	nhbgvfcvgbhnjbgvf	nhbgvfcdvgbhnjbgvf	1111111111	hgbvfdfghn@gmail.com	nhbgvfcdefvgbhgvfc	16	2025-08-01 01:19:10	2025-08-01 01:19:10
56	jnhgfdfgh	njhbgvfcdxszxdcfvgbh	mjkhygtfrdesdrftgyh	7777777777	njhbgvfcdxsdcf@gmail.com	asdcfgthyjuhygtfdsfrgthy	16	2025-08-01 01:23:40	2025-08-01 01:23:40
58	Carlos	Antonio	Pedro	9511882259	pedro@gmail.com	porfirio diaz No.112	17	2025-08-01 23:32:40	2025-08-01 23:32:40
59	Carlos	Antonio	Pedro	9511882259	pedro@gmail.com	porfirio diaz No.112	17	2025-08-01 23:32:41	2025-08-01 23:32:41
114	jnhbgvfrderfgt	njhbgvfcdfvgbh	njhbgvtfrdftgyhu	1111111111	njhygtfr@gmail.com	mjnhbgvfbhnj12	19	2025-08-07 19:53:43	2025-08-07 19:53:43
115	mnjbhgvfcdfvgbh	mjnhbgvfcvgbhn	njhbgvfgbh	7777777777	nhygtfrtgyh@gmail.com	njhbgvfgbh12	17	2025-08-07 23:04:49	2025-08-07 23:04:49
116	jnhbgvfrderfgt	njhbgvfcdfvgbh	njhbgvtfrdftgyhu	1111111111	njhygtfr@gmail.com	mjnhbgvfbhnj12	19	2025-08-07 23:28:09	2025-08-07 23:28:09
117	jnhbgvfrderfgt	njhbgvfcdfvgbh	njhbgvtfrdftgyhu	1111111111	njhygtfr@gmail.com	mjnhbgvfbhnj12	19	2025-08-07 23:30:43	2025-08-07 23:30:43
118	jnhbgvfrderfgt	njhbgvfcdfvgbh	njhbgvtfrdftgyhu	1111111111	njhygtfr@gmail.com	mjnhbgvfbhnj12	19	2025-08-07 23:32:13	2025-08-07 23:32:13
119	hgfdrerftgyhu	mjnhbgvfcrghyjui	kjhuygtfgyhuji	3333333333	jiuhygtfgyhuji@gmail.com	mnjhbgvftrgthyuj23	20	2025-08-08 00:19:56	2025-08-08 00:19:56
120	hgfdrerftgyhu	mjnhbgvfcrghyjui	kjhuygtfgyhuji	3333333333	jiuhygtfgyhuji@gmail.com	mnjhbgvftrgthyuj23	20	2025-08-08 00:20:22	2025-08-08 00:20:22
121	hgfdrerftgyhu	mjnhbgvfcrghyjui	kjhuygtfgyhuji	3333333333	\N	mnjhbgvftrgthyuj23	20	2025-08-08 00:21:24	2025-08-08 02:09:15
122	MKNJBHVGCF	JIHUGYFTD	JIHUGYFTDR	7777777777	JKIHUGYFTR@GMAIL.COM	KMJGTVFR12	21	2025-08-08 03:15:16	2025-08-08 03:15:16
\.


--
-- TOC entry 5051 (class 0 OID 29462)
-- Dependencies: 220
-- Data for Name: usuario; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usuario (id, curp, contrasena, role, created_at, updated_at) FROM stdin;
7	COHB950103MOCRRL05	$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa1aUwvY3E4aG/2e2kFx0df5LF6	maestro	2025-07-31 17:40:00	2025-07-31 17:40:00
8	PEGA870724HOCRRB04	$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa1aUwvY3E4aG/2e2kFx0df5LF6	maestro	2025-07-31 17:40:00	2025-07-31 17:40:00
9	ROSH881020HOCBNR00	$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa1aUwvY3E4aG/2e2kFx0df5LF6	maestro	2025-07-31 17:40:00	2025-07-31 17:40:00
10	BASM890817HOCTMN08	$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa1aUwvY3E4aG/2e2kFx0df5LF6	maestro	2025-07-31 17:40:00	2025-07-31 17:40:00
11	IICC970520HOCSRS09	$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa1aUwvY3E4aG/2e2kFx0df5LF6	maestro	2025-07-31 17:40:00	2025-07-31 17:40:00
12	OIMC870326HOCRRR03	$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa1aUwvY3E4aG/2e2kFx0df5LF6	maestro	2025-07-31 17:40:00	2025-07-31 17:40:00
13	COOJ620130HOCNGV06	$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa1aUwvY3E4aG/2e2kFx0df5LF6	maestro	2025-07-31 17:40:00	2025-07-31 17:40:00
14	MESF910921HOCRTR03	$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa1aUwvY3E4aG/2e2kFx0df5LF6	maestro	2025-07-31 17:40:00	2025-07-31 17:40:00
15	CUHF620514HOCRRL01	$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa1aUwvY3E4aG/2e2kFx0df5LF6	maestro	2025-07-31 17:40:00	2025-07-31 17:40:00
16	CURP12345678909876	$2y$12$e9sxQMPneFKfwmCwVlEtY.1Fmkm6SPO6rd.khW1J9/YOVA6JY99uq	Usuario	2025-08-01 00:30:30	2025-08-01 00:30:30
17	USUARIO12345678909	$2y$12$Gf4Jph68xjsZebjq5ROMKOJCbDnXdXq0JJ9xKVzV0ljEFjV2cOrO.	Usuario	2025-08-01 23:30:57	2025-08-01 23:30:57
18	USUARIO12345678986	$2y$12$gHdt8EHg8SFlGVKpC2jD3ucU19EsyC9S29Khe0211EOP5TORrwWeq	Usuario	2025-08-06 20:30:26	2025-08-06 20:30:26
19	USUARIO12345678945	$2y$12$C84VQ0JQR5G5RIRPtUrrF.Lr/di70STRFitjK2qQjTIwdNbgC38JG	Usuario	2025-08-07 08:01:29	2025-08-07 08:01:29
20	USUARIO12345678987	$2y$12$oJjFnqsnfidCvzOTsuWcMew6pdNCtoCVTpNv6IIXFiXE.klqfhK3q	Usuario	2025-08-08 00:18:02	2025-08-08 00:18:02
21	123456789098765432	$2y$12$uV35bBZPqXQiHKqJuBXXee2eQaU2KswLq7ezVdgPrOSqibXwVnPSy	Usuario	2025-08-08 03:13:32	2025-08-08 03:13:32
\.


--
-- TOC entry 5101 (class 0 OID 0)
-- Dependencies: 237
-- Name: administrador_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.administrador_id_seq', 1, false);


--
-- TOC entry 5102 (class 0 OID 0)
-- Dependencies: 231
-- Name: alumno_academico_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.alumno_academico_id_seq', 115, true);


--
-- TOC entry 5103 (class 0 OID 0)
-- Dependencies: 235
-- Name: alumno_dato_medico_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.alumno_dato_medico_id_seq', 78, true);


--
-- TOC entry 5104 (class 0 OID 0)
-- Dependencies: 233
-- Name: alumno_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.alumno_id_seq', 110, true);


--
-- TOC entry 5105 (class 0 OID 0)
-- Dependencies: 225
-- Name: edificios_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.edificios_id_seq', 5, true);


--
-- TOC entry 5106 (class 0 OID 0)
-- Dependencies: 241
-- Name: inscripcion_reinscripcion_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.inscripcion_reinscripcion_id_seq', 82, true);


--
-- TOC entry 5107 (class 0 OID 0)
-- Dependencies: 223
-- Name: maestros_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.maestros_id_seq', 19, true);


--
-- TOC entry 5108 (class 0 OID 0)
-- Dependencies: 243
-- Name: mensualidad_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.mensualidad_id_seq', 1, false);


--
-- TOC entry 5109 (class 0 OID 0)
-- Dependencies: 217
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.migrations_id_seq', 19, true);


--
-- TOC entry 5110 (class 0 OID 0)
-- Dependencies: 239
-- Name: pagos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pagos_id_seq', 1, false);


--
-- TOC entry 5111 (class 0 OID 0)
-- Dependencies: 248
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.personal_access_tokens_id_seq', 41, true);


--
-- TOC entry 5112 (class 0 OID 0)
-- Dependencies: 227
-- Name: salones_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.salones_id_seq', 9, true);


--
-- TOC entry 5113 (class 0 OID 0)
-- Dependencies: 229
-- Name: talleres_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.talleres_id_seq', 3, true);


--
-- TOC entry 5114 (class 0 OID 0)
-- Dependencies: 221
-- Name: tutor_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tutor_id_seq', 122, true);


--
-- TOC entry 5115 (class 0 OID 0)
-- Dependencies: 219
-- Name: usuario_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuario_id_seq', 21, true);


--
-- TOC entry 4864 (class 2606 OID 29602)
-- Name: administrador administrador_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.administrador
    ADD CONSTRAINT administrador_pkey PRIMARY KEY (id);


--
-- TOC entry 4858 (class 2606 OID 29549)
-- Name: alumno_academico alumno_academico_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno_academico
    ADD CONSTRAINT alumno_academico_pkey PRIMARY KEY (id);


--
-- TOC entry 4862 (class 2606 OID 29588)
-- Name: alumno_dato_medico alumno_dato_medico_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno_dato_medico
    ADD CONSTRAINT alumno_dato_medico_pkey PRIMARY KEY (id);


--
-- TOC entry 4860 (class 2606 OID 29558)
-- Name: alumno alumno_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno
    ADD CONSTRAINT alumno_pkey PRIMARY KEY (id);


--
-- TOC entry 4880 (class 2606 OID 29682)
-- Name: cache_locks cache_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);


--
-- TOC entry 4878 (class 2606 OID 29675)
-- Name: cache cache_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);


--
-- TOC entry 4852 (class 2606 OID 29508)
-- Name: edificios edificios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.edificios
    ADD CONSTRAINT edificios_pkey PRIMARY KEY (id);


--
-- TOC entry 4870 (class 2606 OID 29627)
-- Name: inscripcion_reinscripcion inscripcion_reinscripcion_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripcion_reinscripcion
    ADD CONSTRAINT inscripcion_reinscripcion_pkey PRIMARY KEY (id);


--
-- TOC entry 4850 (class 2606 OID 29494)
-- Name: maestros maestros_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.maestros
    ADD CONSTRAINT maestros_pkey PRIMARY KEY (id);


--
-- TOC entry 4872 (class 2606 OID 29649)
-- Name: mensualidad mensualidad_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mensualidad
    ADD CONSTRAINT mensualidad_pkey PRIMARY KEY (id);


--
-- TOC entry 4842 (class 2606 OID 29460)
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- TOC entry 4866 (class 2606 OID 29618)
-- Name: pagos pagos_folio_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pagos
    ADD CONSTRAINT pagos_folio_unique UNIQUE (folio);


--
-- TOC entry 4868 (class 2606 OID 29616)
-- Name: pagos pagos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pagos
    ADD CONSTRAINT pagos_pkey PRIMARY KEY (id);


--
-- TOC entry 4883 (class 2606 OID 29692)
-- Name: personal_access_tokens personal_access_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_pkey PRIMARY KEY (id);


--
-- TOC entry 4885 (class 2606 OID 29695)
-- Name: personal_access_tokens personal_access_tokens_token_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_token_unique UNIQUE (token);


--
-- TOC entry 4854 (class 2606 OID 29515)
-- Name: salones salones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.salones
    ADD CONSTRAINT salones_pkey PRIMARY KEY (id);


--
-- TOC entry 4875 (class 2606 OID 29666)
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- TOC entry 4856 (class 2606 OID 29530)
-- Name: talleres talleres_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.talleres
    ADD CONSTRAINT talleres_pkey PRIMARY KEY (id);


--
-- TOC entry 4848 (class 2606 OID 29480)
-- Name: tutor tutor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tutor
    ADD CONSTRAINT tutor_pkey PRIMARY KEY (id);


--
-- TOC entry 4844 (class 2606 OID 29471)
-- Name: usuario usuario_curp_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_curp_unique UNIQUE (curp);


--
-- TOC entry 4846 (class 2606 OID 29469)
-- Name: usuario usuario_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_pkey PRIMARY KEY (id);


--
-- TOC entry 4881 (class 1259 OID 29696)
-- Name: personal_access_tokens_expires_at_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX personal_access_tokens_expires_at_index ON public.personal_access_tokens USING btree (expires_at);


--
-- TOC entry 4886 (class 1259 OID 29693)
-- Name: personal_access_tokens_tokenable_type_tokenable_id_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX personal_access_tokens_tokenable_type_tokenable_id_index ON public.personal_access_tokens USING btree (tokenable_type, tokenable_id);


--
-- TOC entry 4873 (class 1259 OID 29668)
-- Name: sessions_last_activity_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX sessions_last_activity_index ON public.sessions USING btree (last_activity);


--
-- TOC entry 4876 (class 1259 OID 29667)
-- Name: sessions_user_id_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX sessions_user_id_index ON public.sessions USING btree (user_id);


--
-- TOC entry 4897 (class 2606 OID 29603)
-- Name: administrador administrador_usuario_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.administrador
    ADD CONSTRAINT administrador_usuario_id_foreign FOREIGN KEY (usuario_id) REFERENCES public.usuario(id) ON DELETE CASCADE;


--
-- TOC entry 4892 (class 2606 OID 29569)
-- Name: alumno alumno_academico_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno
    ADD CONSTRAINT alumno_academico_id_foreign FOREIGN KEY (academico_id) REFERENCES public.alumno_academico(id) ON DELETE SET NULL;


--
-- TOC entry 4896 (class 2606 OID 29589)
-- Name: alumno_dato_medico alumno_dato_medico_alumno_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno_dato_medico
    ADD CONSTRAINT alumno_dato_medico_alumno_id_foreign FOREIGN KEY (alumno_id) REFERENCES public.alumno(id) ON DELETE CASCADE;


--
-- TOC entry 4893 (class 2606 OID 29574)
-- Name: alumno alumno_taller_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno
    ADD CONSTRAINT alumno_taller_id_foreign FOREIGN KEY (taller_id) REFERENCES public.talleres(id) ON DELETE SET NULL;


--
-- TOC entry 4894 (class 2606 OID 29564)
-- Name: alumno alumno_tutor_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno
    ADD CONSTRAINT alumno_tutor_id_foreign FOREIGN KEY (tutor_id) REFERENCES public.tutor(id) ON DELETE CASCADE;


--
-- TOC entry 4895 (class 2606 OID 29559)
-- Name: alumno alumno_usuario_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alumno
    ADD CONSTRAINT alumno_usuario_id_foreign FOREIGN KEY (usuario_id) REFERENCES public.usuario(id) ON DELETE CASCADE;


--
-- TOC entry 4898 (class 2606 OID 29628)
-- Name: inscripcion_reinscripcion inscripcion_reinscripcion_alumno_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripcion_reinscripcion
    ADD CONSTRAINT inscripcion_reinscripcion_alumno_id_foreign FOREIGN KEY (alumno_id) REFERENCES public.alumno(id) ON DELETE CASCADE;


--
-- TOC entry 4899 (class 2606 OID 29638)
-- Name: inscripcion_reinscripcion inscripcion_reinscripcion_pago_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripcion_reinscripcion
    ADD CONSTRAINT inscripcion_reinscripcion_pago_id_foreign FOREIGN KEY (pago_id) REFERENCES public.pagos(id) ON DELETE CASCADE;


--
-- TOC entry 4900 (class 2606 OID 29633)
-- Name: inscripcion_reinscripcion inscripcion_reinscripcion_taller_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripcion_reinscripcion
    ADD CONSTRAINT inscripcion_reinscripcion_taller_id_foreign FOREIGN KEY (taller_id) REFERENCES public.talleres(id) ON DELETE CASCADE;


--
-- TOC entry 4888 (class 2606 OID 29495)
-- Name: maestros maestros_usuario_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.maestros
    ADD CONSTRAINT maestros_usuario_id_foreign FOREIGN KEY (usuario_id) REFERENCES public.usuario(id) ON DELETE CASCADE;


--
-- TOC entry 4901 (class 2606 OID 29650)
-- Name: mensualidad mensualidad_alumno_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mensualidad
    ADD CONSTRAINT mensualidad_alumno_id_foreign FOREIGN KEY (alumno_id) REFERENCES public.alumno(id) ON DELETE CASCADE;


--
-- TOC entry 4902 (class 2606 OID 29655)
-- Name: mensualidad mensualidad_pago_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mensualidad
    ADD CONSTRAINT mensualidad_pago_id_foreign FOREIGN KEY (pago_id) REFERENCES public.pagos(id) ON DELETE CASCADE;


--
-- TOC entry 4889 (class 2606 OID 29516)
-- Name: salones salones_edificio_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.salones
    ADD CONSTRAINT salones_edificio_id_foreign FOREIGN KEY (edificio_id) REFERENCES public.edificios(id) ON DELETE CASCADE;


--
-- TOC entry 4890 (class 2606 OID 29531)
-- Name: talleres talleres_maestro_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.talleres
    ADD CONSTRAINT talleres_maestro_id_foreign FOREIGN KEY (maestro_id) REFERENCES public.maestros(id) ON DELETE CASCADE;


--
-- TOC entry 4891 (class 2606 OID 29536)
-- Name: talleres talleres_salon_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.talleres
    ADD CONSTRAINT talleres_salon_id_foreign FOREIGN KEY (salon_id) REFERENCES public.salones(id) ON DELETE SET NULL;


--
-- TOC entry 4887 (class 2606 OID 29481)
-- Name: tutor tutor_usuario_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tutor
    ADD CONSTRAINT tutor_usuario_id_foreign FOREIGN KEY (usuario_id) REFERENCES public.usuario(id) ON DELETE CASCADE;


-- Completed on 2025-08-08 08:51:40

--
-- PostgreSQL database dump complete
--

