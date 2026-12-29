--
-- PostgreSQL database dump
--

\restrict cno4hEjK1xDXU2Oihy27h4OJGlD78LFBBYV9o1LJYvLWbQur8dpPWlKne95DarL

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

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

--
-- Name: jenis_mutasi; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.jenis_mutasi AS ENUM (
    'masuk',
    'keluar',
    'sesuai'
);


ALTER TYPE public.jenis_mutasi OWNER TO postgres;

--
-- Name: metode_bayar_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.metode_bayar_enum AS ENUM (
    'tunai',
    'qris'
);


ALTER TYPE public.metode_bayar_enum OWNER TO postgres;

--
-- Name: peran_pengguna; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.peran_pengguna AS ENUM (
    'Admin',
    'Kasir',
    'Barista'
);


ALTER TYPE public.peran_pengguna OWNER TO postgres;

--
-- Name: status_pembayaran; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.status_pembayaran AS ENUM (
    'lunas'
);


ALTER TYPE public.status_pembayaran OWNER TO postgres;

--
-- Name: status_pesanan_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.status_pesanan_enum AS ENUM (
    'tunggu',
    'proses',
    'selesai'
);


ALTER TYPE public.status_pesanan_enum OWNER TO postgres;

--
-- Name: fn_kurangi_stok_penjualan(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_kurangi_stok_penjualan() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE produk
    SET stok = stok - NEW.jumlah
    WHERE id = NEW.id_produk;

    INSERT INTO mutasi_stok (id_produk, jenis, jumlah, catatan, dibuat_pada)
    VALUES (NEW.id_produk, 'keluar'::jenis_mutasi, NEW.jumlah, 'Terjual pada transaksi #' || NEW.id_penjualan, NOW());

    RETURN NEW;
END;
$$;


ALTER FUNCTION public.fn_kurangi_stok_penjualan() OWNER TO postgres;

--
-- Name: fn_total_pendapatan_tanggal(date); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_total_pendapatan_tanggal(p_tanggal date) RETURNS numeric
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_total NUMERIC;
BEGIN
    SELECT COALESCE(SUM(total), 0) INTO v_total
    FROM penjualan
    WHERE DATE(tanggal_penjualan) = p_tanggal;

    RETURN v_total;
END;
$$;


ALTER FUNCTION public.fn_total_pendapatan_tanggal(p_tanggal date) OWNER TO postgres;

--
-- Name: fn_update_total_penjualan(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_update_total_penjualan() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    UPDATE penjualan
    SET total = (
        SELECT COALESCE(SUM(subtotal), 0)
        FROM detail_penjualan
        WHERE id_penjualan = NEW.id_penjualan
    )
    WHERE id = NEW.id_penjualan;

    RETURN NEW;
END;
$$;


ALTER FUNCTION public.fn_update_total_penjualan() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: detail_penjualan; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.detail_penjualan (
    id integer NOT NULL,
    id_penjualan integer NOT NULL,
    id_produk integer NOT NULL,
    jumlah integer NOT NULL,
    harga numeric(12,2) NOT NULL,
    subtotal numeric(12,2) NOT NULL
);


ALTER TABLE public.detail_penjualan OWNER TO postgres;

--
-- Name: detail_penjualan_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.detail_penjualan ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.detail_penjualan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: kategori; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.kategori (
    id integer NOT NULL,
    nama character varying(100) NOT NULL
);


ALTER TABLE public.kategori OWNER TO postgres;

--
-- Name: kategori_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.kategori ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.kategori_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: mutasi_stok; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.mutasi_stok (
    id integer NOT NULL,
    id_produk integer NOT NULL,
    jenis public.jenis_mutasi NOT NULL,
    jumlah integer NOT NULL,
    catatan character varying(255),
    dibuat_pada timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.mutasi_stok OWNER TO postgres;

--
-- Name: mutasi_stok_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.mutasi_stok ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.mutasi_stok_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: pemasok; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pemasok (
    id integer NOT NULL,
    nama character varying(150) NOT NULL,
    telepon character varying(20),
    alamat text
);


ALTER TABLE public.pemasok OWNER TO postgres;

--
-- Name: pemasok_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.pemasok ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.pemasok_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: pengguna; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pengguna (
    id integer NOT NULL,
    nama character varying(100) NOT NULL,
    username character varying(50) NOT NULL,
    kata_sandi character varying(255) NOT NULL,
    peran public.peran_pengguna NOT NULL
);


ALTER TABLE public.pengguna OWNER TO postgres;

--
-- Name: pengguna_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.pengguna ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.pengguna_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: penjualan; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.penjualan (
    id integer NOT NULL,
    no_faktur character varying(50) NOT NULL,
    id_pengguna integer NOT NULL,
    no_meja character varying(20),
    subtotal numeric(12,2) DEFAULT 0.00 NOT NULL,
    diskon numeric(12,2) DEFAULT 0.00 NOT NULL,
    total numeric(12,2) DEFAULT 0.00 NOT NULL,
    jumlah_bayar numeric(12,2) DEFAULT 0.00 NOT NULL,
    kembalian numeric(12,2) DEFAULT 0.00 NOT NULL,
    metode_bayar public.metode_bayar_enum NOT NULL,
    status public.status_pembayaran DEFAULT 'lunas'::public.status_pembayaran NOT NULL,
    status_pesanan public.status_pesanan_enum DEFAULT 'tunggu'::public.status_pesanan_enum NOT NULL,
    tanggal_penjualan timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.penjualan OWNER TO postgres;

--
-- Name: penjualan_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.penjualan ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.penjualan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: produk; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.produk (
    id integer NOT NULL,
    id_kategori integer NOT NULL,
    id_pemasok integer NOT NULL,
    nama character varying(150) NOT NULL,
    harga_pokok numeric(12,2) DEFAULT 0.00 NOT NULL,
    harga_jual numeric(12,2) DEFAULT 0.00 NOT NULL,
    stok integer DEFAULT 0 NOT NULL,
    stok_minimum integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.produk OWNER TO postgres;

--
-- Name: produk_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.produk ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.produk_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: detail_penjualan; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.detail_penjualan (id, id_penjualan, id_produk, jumlah, harga, subtotal) FROM stdin;
2	2	1	2	18000.00	36000.00
\.


--
-- Data for Name: kategori; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.kategori (id, nama) FROM stdin;
1	Kopi
2	Non-Kopi
3	Makanan Ringan
\.


--
-- Data for Name: mutasi_stok; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.mutasi_stok (id, id_produk, jenis, jumlah, catatan, dibuat_pada) FROM stdin;
1	1	keluar	2	Terjual pada transaksi #2	2026-12-27 19:41:00.146709
\.


--
-- Data for Name: pemasok; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pemasok (id, nama, telepon, alamat) FROM stdin;
1	PT Kopi Nusantara	081234567890	Pacitan, Jawa Timur
\.


--
-- Data for Name: pengguna; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pengguna (id, nama, username, kata_sandi, peran) FROM stdin;
1	Elsa	elsa123	elsa1234	Barista
2	Restu	restu123	restu1234	Barista
3	Sugeng	sugeng123	sugeng1234	Kasir
4	Bambang	bambang123	bambang1234	Kasir
5	Eko	eko123	eko1234	Admin
\.


--
-- Data for Name: penjualan; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.penjualan (id, no_faktur, id_pengguna, no_meja, subtotal, diskon, total, jumlah_bayar, kembalian, metode_bayar, status, status_pesanan, tanggal_penjualan) FROM stdin;
2	INV-TEST-001	1	M01	0.00	0.00	36000.00	0.00	0.00	tunai	lunas	tunggu	2026-12-27 19:36:39.485345
\.


--
-- Data for Name: produk; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.produk (id, id_kategori, id_pemasok, nama, harga_pokok, harga_jual, stok, stok_minimum) FROM stdin;
2	1	1	Americano	8000.00	15000.00	40	10
3	2	1	Matcha Latte	12000.00	22000.00	30	5
1	1	1	Kopi Susu Gula Aren	10000.00	18000.00	48	10
\.


--
-- Name: detail_penjualan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.detail_penjualan_id_seq', 3, true);


--
-- Name: kategori_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.kategori_id_seq', 3, true);


--
-- Name: mutasi_stok_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.mutasi_stok_id_seq', 2, true);


--
-- Name: pemasok_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pemasok_id_seq', 1, true);


--
-- Name: pengguna_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pengguna_id_seq', 5, true);


--
-- Name: penjualan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.penjualan_id_seq', 3, true);


--
-- Name: produk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.produk_id_seq', 3, true);


--
-- Name: detail_penjualan detail_penjualan_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.detail_penjualan
    ADD CONSTRAINT detail_penjualan_pkey PRIMARY KEY (id);


--
-- Name: kategori kategori_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.kategori
    ADD CONSTRAINT kategori_pkey PRIMARY KEY (id);


--
-- Name: mutasi_stok mutasi_stok_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mutasi_stok
    ADD CONSTRAINT mutasi_stok_pkey PRIMARY KEY (id);


--
-- Name: pemasok pemasok_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pemasok
    ADD CONSTRAINT pemasok_pkey PRIMARY KEY (id);


--
-- Name: pengguna pengguna_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pengguna
    ADD CONSTRAINT pengguna_pkey PRIMARY KEY (id);


--
-- Name: pengguna pengguna_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pengguna
    ADD CONSTRAINT pengguna_username_key UNIQUE (username);


--
-- Name: penjualan penjualan_no_faktur_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.penjualan
    ADD CONSTRAINT penjualan_no_faktur_key UNIQUE (no_faktur);


--
-- Name: penjualan penjualan_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.penjualan
    ADD CONSTRAINT penjualan_pkey PRIMARY KEY (id);


--
-- Name: produk produk_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.produk
    ADD CONSTRAINT produk_pkey PRIMARY KEY (id);


--
-- Name: idx_detail_penjualan; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_detail_penjualan ON public.detail_penjualan USING btree (id_penjualan);


--
-- Name: idx_detail_produk; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_detail_produk ON public.detail_penjualan USING btree (id_produk);


--
-- Name: idx_mutasi_produk; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_mutasi_produk ON public.mutasi_stok USING btree (id_produk);


--
-- Name: idx_penjualan_pengguna; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_penjualan_pengguna ON public.penjualan USING btree (id_pengguna);


--
-- Name: idx_produk_kategori; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_produk_kategori ON public.produk USING btree (id_kategori);


--
-- Name: idx_produk_pemasok; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_produk_pemasok ON public.produk USING btree (id_pemasok);


--
-- Name: detail_penjualan trg_after_insert_detail_penjualan; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_after_insert_detail_penjualan AFTER INSERT ON public.detail_penjualan FOR EACH ROW EXECUTE FUNCTION public.fn_kurangi_stok_penjualan();


--
-- Name: detail_penjualan trg_update_total_penjualan; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_update_total_penjualan AFTER INSERT OR UPDATE ON public.detail_penjualan FOR EACH ROW EXECUTE FUNCTION public.fn_update_total_penjualan();


--
-- Name: detail_penjualan fk_detail_penjualan; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.detail_penjualan
    ADD CONSTRAINT fk_detail_penjualan FOREIGN KEY (id_penjualan) REFERENCES public.penjualan(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: detail_penjualan fk_detail_produk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.detail_penjualan
    ADD CONSTRAINT fk_detail_produk FOREIGN KEY (id_produk) REFERENCES public.produk(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: mutasi_stok fk_mutasi_produk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mutasi_stok
    ADD CONSTRAINT fk_mutasi_produk FOREIGN KEY (id_produk) REFERENCES public.produk(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: penjualan fk_penjualan_pengguna; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.penjualan
    ADD CONSTRAINT fk_penjualan_pengguna FOREIGN KEY (id_pengguna) REFERENCES public.pengguna(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: produk fk_produk_kategori; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.produk
    ADD CONSTRAINT fk_produk_kategori FOREIGN KEY (id_kategori) REFERENCES public.kategori(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: produk fk_produk_pemasok; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.produk
    ADD CONSTRAINT fk_produk_pemasok FOREIGN KEY (id_pemasok) REFERENCES public.pemasok(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- PostgreSQL database dump complete
--

\unrestrict cno4hEjK1xDXU2Oihy27h4OJGlD78LFBBYV9o1LJYvLWbQur8dpPWlKne95DarL

