--
-- PostgreSQL database dump
--

\restrict MRI3aOAa3OxlIrl3zAPW4eUWfhdmY0YEGlRnOSrh2FJ3CwZicrhAEeBYSCOXK9n

-- Dumped from database version 18.1
-- Dumped by pg_dump version 18.1

-- Started on 2026-12-16 10:37:51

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
-- TOC entry 226 (class 1259 OID 16449)
-- Name: category; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.category (
    id_category integer NOT NULL,
    category character varying NOT NULL
);


ALTER TABLE public.category OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16448)
-- Name: category_id_category_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.category ALTER COLUMN id_category ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.category_id_category_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 230 (class 1259 OID 16469)
-- Name: manufacturer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.manufacturer (
    id_manufacturer integer NOT NULL,
    manufacturer character varying NOT NULL
);


ALTER TABLE public.manufacturer OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 16468)
-- Name: manufacturer_id_manufacturer_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.manufacturer ALTER COLUMN id_manufacturer ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.manufacturer_id_manufacturer_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 235 (class 1259 OID 16592)
-- Name: order_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_items (
    id_order integer NOT NULL,
    id_stock_items integer NOT NULL,
    count integer NOT NULL,
    price integer NOT NULL,
    id_order_items integer NOT NULL
);


ALTER TABLE public.order_items OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 16599)
-- Name: order_items_id_order_items_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.order_items ALTER COLUMN id_order_items ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.order_items_id_order_items_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 237 (class 1259 OID 16663)
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    num_order integer NOT NULL,
    data_order date NOT NULL,
    id_user integer NOT NULL,
    id_orders integer NOT NULL
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- TOC entry 238 (class 1259 OID 16672)
-- Name: orders_id_orders_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.orders ALTER COLUMN id_orders ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.orders_id_orders_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 231 (class 1259 OID 16547)
-- Name: product; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product (
    category integer NOT NULL,
    subcategory integer NOT NULL,
    image character varying(256) NOT NULL,
    name_product character varying(64) NOT NULL,
    manufacturer integer NOT NULL,
    description character varying(256) NOT NULL,
    composition character varying(256) NOT NULL,
    price integer NOT NULL,
    id_product integer NOT NULL
);


ALTER TABLE public.product OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 16570)
-- Name: product_id_product_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.product ALTER COLUMN id_product ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.product_id_product_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 222 (class 1259 OID 16403)
-- Name: role; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.role (
    id_role integer NOT NULL,
    role character varying NOT NULL
);


ALTER TABLE public.role OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16402)
-- Name: role_id_role_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.role ALTER COLUMN id_role ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.role_id_role_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 224 (class 1259 OID 16413)
-- Name: sizes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sizes (
    id_sizes integer NOT NULL,
    sizes character varying NOT NULL
);


ALTER TABLE public.sizes OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16412)
-- Name: sizes_id_sizes_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.sizes ALTER COLUMN id_sizes ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.sizes_id_sizes_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 233 (class 1259 OID 16579)
-- Name: stock_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.stock_items (
    id_product integer NOT NULL,
    id_sizes integer NOT NULL,
    count integer NOT NULL,
    id_stock_items integer NOT NULL
);


ALTER TABLE public.stock_items OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 16585)
-- Name: stock_items_id_stock_items_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.stock_items ALTER COLUMN id_stock_items ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.stock_items_id_stock_items_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 228 (class 1259 OID 16459)
-- Name: subcategory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.subcategory (
    id_subcategory integer NOT NULL,
    subcategory character varying NOT NULL
);


ALTER TABLE public.subcategory OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 16458)
-- Name: subcategory_id_subcategory_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.subcategory ALTER COLUMN id_subcategory ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.subcategory_id_subcategory_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 220 (class 1259 OID 16389)
-- Name: user; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."user" (
    id_user integer NOT NULL,
    last_name character varying NOT NULL,
    name character varying NOT NULL,
    patronymic character varying NOT NULL,
    login character varying NOT NULL,
    role integer NOT NULL
);


ALTER TABLE public."user" OWNER TO postgres;

--
-- TOC entry 5102 (class 0 OID 0)
-- Dependencies: 220
-- Name: COLUMN "user".id_user; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public."user".id_user IS 'SELECT prod.id_product, prod.name_product, prod.description, prod.composition, prod.price, " +
                "prod.image, cat.category, man.manufacturer, SUM(st.count) AS total_count, " +
                "EXISTS ( " +
                "   SELECT 1 FROM order_items oi " +
                "   JOIN orders o ON oi.id_order = o.id_orders " +
                "   JOIN stock_items si ON oi.id_stock_items = si.id_stock_items " +
                "   WHERE si.id_product = prod.id_product " +
                "   AND CAST(o.data_order AS DATE) >= DATE_TRUNC(''month'', CURRENT_DATE - INTERVAL ''1 month'') " +
                "   AND CAST(o.data_order AS DATE) < DATE_TRUNC(''month'', CURRENT_DATE) " +
                ") AS has_recent_orders " +
                "FROM product prod " +
                "JOIN category cat ON prod.category = cat.id_category " +
                "JOIN manufacturer man ON prod.manufacturer = man.id_manufacturer " +
                "LEFT JOIN stock_items st ON prod.id_product = st.id_product " +
                "WHERE (prod.name_product ILIKE ? OR prod.description ILIKE ?) " +
                "GROUP BY prod.id_product, prod.name_product, prod.description, prod.composition, " +
                "prod.price, prod.image, cat.category, man.manufacturer';


--
-- TOC entry 219 (class 1259 OID 16388)
-- Name: user_id_user_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public."user" ALTER COLUMN id_user ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.user_id_user_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 5084 (class 0 OID 16449)
-- Dependencies: 226
-- Data for Name: category; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (1, 'Детская обувь');
INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (2, 'Женская обувь');
INSERT INTO public.category OVERRIDING SYSTEM VALUE VALUES (3, 'Мужская обувь');


--
-- TOC entry 5088 (class 0 OID 16469)
-- Dependencies: 230
-- Data for Name: manufacturer; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.manufacturer OVERRIDING SYSTEM VALUE VALUES (1, 'Малыш-Спорт');
INSERT INTO public.manufacturer OVERRIDING SYSTEM VALUE VALUES (2, 'Топ-Топ');
INSERT INTO public.manufacturer OVERRIDING SYSTEM VALUE VALUES (3, 'Лапушка');
INSERT INTO public.manufacturer OVERRIDING SYSTEM VALUE VALUES (4, 'Тёплые ножки');
INSERT INTO public.manufacturer OVERRIDING SYSTEM VALUE VALUES (5, 'Северята');
INSERT INTO public.manufacturer OVERRIDING SYSTEM VALUE VALUES (6, 'Весна');
INSERT INTO public.manufacturer OVERRIDING SYSTEM VALUE VALUES (7, 'Здоровый шаг');
INSERT INTO public.manufacturer OVERRIDING SYSTEM VALUE VALUES (8, 'Карапуз');
INSERT INTO public.manufacturer OVERRIDING SYSTEM VALUE VALUES (9, 'Маленький франт');
INSERT INTO public.manufacturer OVERRIDING SYSTEM VALUE VALUES (10, 'Барбари');
INSERT INTO public.manufacturer OVERRIDING SYSTEM VALUE VALUES (11, 'Твой комфорт');
INSERT INTO public.manufacturer OVERRIDING SYSTEM VALUE VALUES (12, 'Стиль и комфорт');
INSERT INTO public.manufacturer OVERRIDING SYSTEM VALUE VALUES (13, 'Кожевенные традиции');
INSERT INTO public.manufacturer OVERRIDING SYSTEM VALUE VALUES (14, 'Модный силуэт');
INSERT INTO public.manufacturer OVERRIDING SYSTEM VALUE VALUES (15, 'Азимут');
INSERT INTO public.manufacturer OVERRIDING SYSTEM VALUE VALUES (16, 'Берестов');


--
-- TOC entry 5093 (class 0 OID 16592)
-- Dependencies: 235
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (1, 1, 1, 2190, 1);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (2, 20, 1, 2790, 2);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (3, 30, 1, 25000, 3);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (4, 39, 1, 7500, 4);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (8, 50, 1, 7757, 8);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (9, 48, 1, 12340, 9);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (10, 44, 1, 7130, 10);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (11, 62, 1, 8765, 11);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (12, 32, 1, 15000, 12);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (13, 77, 1, 9567, 13);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (14, 87, 1, 21500, 14);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (15, 73, 1, 7890, 15);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (16, 80, 1, 24569, 16);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (17, 89, 1, 14567, 17);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (18, 91, 1, 15670, 18);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (19, 16, 1, 4290, 19);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (20, 2, 2, 2190, 20);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (21, 24, 1, 1690, 21);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (22, 86, 1, 25625, 22);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (23, 75, 3, 7890, 23);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (24, 70, 2, 6550, 24);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (25, 7, 1, 2490, 25);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (26, 14, 2, 3190, 26);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (27, 53, 1, 7550, 27);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (28, 43, 1, 7130, 28);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (29, 46, 1, 12340, 29);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (30, 61, 2, 8765, 30);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (31, 58, 1, 6424, 34);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (31, 16, 1, 3218, 35);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (32, 17, 1, 3218, 37);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (35, 47, 2, 9255, 41);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (35, 66, 2, 5846, 42);
INSERT INTO public.order_items OVERRIDING SYSTEM VALUE VALUES (32, 60, 2, 6424, 36);


--
-- TOC entry 5095 (class 0 OID 16663)
-- Dependencies: 237
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (1, '2026-04-02', 3, 1);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (1, '2026-04-02', 3, 2);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (2, '2026-04-05', 17, 3);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (2, '2026-04-05', 17, 4);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (4, '2026-04-12', 15, 8);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (4, '2026-04-12', 15, 9);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (4, '2026-04-12', 15, 10);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (4, '2026-04-12', 15, 11);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (4, '2026-04-12', 15, 12);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (5, '2026-04-18', 12, 13);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (5, '2026-04-18', 12, 14);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (5, '2026-04-18', 12, 15);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (6, '2026-04-22', 9, 16);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (6, '2026-04-22', 9, 17);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (6, '2026-04-22', 9, 18);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (7, '2026-04-25', 14, 19);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (7, '2026-04-25', 14, 20);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (7, '2026-04-25', 14, 21);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (8, '2026-04-28', 20, 22);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (8, '2026-04-28', 20, 23);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (8, '2026-04-28', 20, 24);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (9, '2026-05-05', 5, 25);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (9, '2026-05-05', 5, 26);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (10, '2026-05-08', 17, 27);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (10, '2026-05-08', 17, 28);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (10, '2026-05-08', 17, 29);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (10, '2026-05-08', 17, 30);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (11, '2026-12-07', 12, 31);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (12, '2026-12-08', 9, 32);
INSERT INTO public.orders OVERRIDING SYSTEM VALUE VALUES (14, '2026-12-16', 15, 35);


--
-- TOC entry 5089 (class 0 OID 16547)
-- Dependencies: 231
-- Data for Name: product; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (1, 1, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_KS_195213.png', 'Кроссовки детские «Гонщик» экокожа', 2, 'Кроссовки детские «Гонщик» экокожа. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — экокожа (микрофибра), подкладка — текстиль сетчатый (полиэстер), подошва — термопластичная резина (ТЭП)', 2490, 2);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (1, 2, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_KB_185501.png', 'Сапожки детские «Снежинка» зимние на меху', 4, 'Сапожки детские «Снежинка» зимние на меху. Производитель: ООО «Тёплые ножки», г. Новосибирск', 'Верх — экокожа морозостойкая, утеплитель — искусственный мех (акрил 70%, полиэстер 30%), подкладка — флис, подошва — термоэластопласт (ТЭП)', 3490, 4);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (1, 2, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_KB_164816.png', 'Сапожки детские «Медвежонок» демисезонные непромокаемые', 5, 'Сапожки детские «Медвежонок» демисезонные непромокаемые. Производитель: Компания «Северята», г. Архангельск', 'Верх — плащёвая ткань с водоотталкивающей пропиткой (полиэстер 100%), отделка — экокожа, подкладка — микрофибра, мембрана — AirTex, подошва — резина', 3190, 5);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (1, 2, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_KB_164811.png', 'Сапожки детские «Принцесса» кожаные', 6, 'Сапожки детские «Принцесса» кожаные. Производитель: Мастерская «Весна», г. Тула', 'Верх — натуральная кожа (КРС), подкладка — шерсть натуральная (70%), байка (30%), стелька — войлочная, подошва — полиуретан', 4290, 6);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (1, 3, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_KSd_195207.png', 'Сандалии детские «Пчёлка» ортопедические летние', 7, 'Сандалии детские «Пчёлка» ортопедические летние. Производитель: ООО «Здоровый шаг», г. Воронеж', 'Верх — нубук натуральный, подкладка — кожа растительного дубления, стелька — анатомическая с супинатором (латекс + пробка), подошва — каучук', 2790, 7);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (1, 3, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_KSd_185508.png', 'Сандалии детские «Морячок» текстильные с фиксатором', 8, 'Сандалии детские «Морячок» текстильные с фиксатором. Производитель: ИП Кузнецов А.Д. (бренд «Карапуз»), г. Краснодар', 'Верх — джинсовая ткань (хлопок 100%), окантовка — искусственная кожа, подкладка — хлопок, подошва — ЭВА лёгкая', 1690, 8);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (1, 4, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_KSho_185512.png', 'Туфли детские «Бантик» лаковые праздничные', 9, 'Туфли детские «Бантик» лаковые праздничные. Производитель: Дом обуви «Маленький франт», г. Москва', 'Верх — искусственная лаковая кожа (ПВХ), носок усиленный — термопластичный полиуретан, подкладка — кожа искусственная дышащая, стелька — анатомическая с амортизацией, подошва — полиуретан', 2390, 9);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (2, 2, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_WB_170905.png', 'Сапоги зимние натуральная кожа', 10, 'Сапоги женские зимние, нескользящая, устойчивая подошва, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — евромех, натуральный мех, текстильный утеплитель, подошва — резина', 25000, 10);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (2, 2, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_WB_170859.png', 'Сапоги осенние натуральная кожа', 10, 'Сапоги женские демисезонные из высококачественной натуральной кожи. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — текстильный утеплитель, стелька — текстиль, подошва — ТПР', 15000, 11);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (2, 2, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_WB_170906.png', 'Сапоги трубы демисезонные замшевые', 11, 'Сапоги женские демисезонные замшевые. Производитель: ОАО «Твой комфорт», г. Ярославль', 'Верх — натуральная замша, утепленные, тракторная подошва, стелька — байка, подошва — резина', 17000, 12);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (2, 3, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_WSd_174332.png', 'Босоножки «Песчаный берег» коричневые', 12, 'Коричневая кожаная модель с открытым носком, боковой пряжкой и закрытым каблуком. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — 100% козья кожа, подкладка — 100% кожа; подошва: 100% кожа', 7500, 13);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (2, 3, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_WSd_185156.png', 'Женские босоножки «Черный кофе» со скульптурным каблуком', 13, 'Открытый носок и ремешок со сборной пряжкой, низкий каблук и резиновая подошва гарантируют комфорт. Производитель: ЗАО «Кожевенные традиции», г. Вятка', 'Верх — кожа собственного производств, подкладка — кожа; подошва: резина', 5600, 14);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (2, 4, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_WSho_174409.png', 'Демисезонные туфли натуральная кожа', 14, 'Комфортные лаконичные лодочки, классический дизайна с современными акцентами. Производитель: ООО «Модный силуэт», г. Кострома', 'Верх — натуральная овечья кожа, подкладка и стелька — натуральная овечья кожа, подошва — резина', 12340, 16);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (2, 4, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_WSho_185202.png', 'Туфли женские натуральная кожа с металлическими вставками', 13, 'Стильные туфли для весеннего и летнего сезона. Производитель: ЗАО «Кожевенные традиции», г. Вятка', 'Верх — натуральная телячьей кожа, металлическая пряжка, подкладка и стелька— натуральная овечья кожа, подошва — резина', 7757, 17);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (2, 4, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_WSho_185545.png', 'Туфли классические лодочки натуральная кожа', 12, 'Модель из натуральной кожи, классический острый носок и изящная шпилька. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — натуральная кожа, подкладка и стелька — натуральная кожа, подошва — тунит', 7550, 18);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (2, 1, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_WS_174110.png', 'Кроссовки белые с оранжевым и красным', 2, 'Многослойный верх из кожи и текстиля. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — 70% кожа, 30% текстиль, подкладка — текстиль, подошва — резина', 9450, 19);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (2, 1, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_WS_185528.png', 'Кроссовки летние кожаные', 2, 'Уверенность на каждом шагу. Материал обеспечивает долговечность и комфорт при носке. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — 87% кожа, 11% текстиль, 2% синтетика; подкладка: 100% текстиль; подошва: резина, пластик', 8565, 20);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (2, 1, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_WS_185535.png', 'Кроссовки кожаные', 12, 'Кроссовки женские из натуральной кожи. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — натуральная кожа, подкладка — кожа, подошва — полиуретан', 8765, 21);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (2, 1, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_WS_185538.png', 'Кроссовки «Стиль и комфорт»', 12, 'Кроссовки женские из натуральной кожи и синтетических материалов, сетчатые вставки. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — 70% кожа, 20% полиамид, 10% полиуретан; подкладка — текстиль, подошва — ТПУ', 7795, 22);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (3, 1, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_MS_185531.png', 'Кроссовки для бега «Драйв»', 15, 'Сочетание стиля, комфорта и современных технологий. Производитель: Фабрика «Азимут», г. Санкт-Петербург', 'Верх —  сетка, подкладка — текстиль, подошва —  резина', 6550, 23);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (3, 1, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_MS_185532.png', 'Кроссовки «Азимут Бег»', 15, 'Универсальный выбор для повседневного использования. Производитель: Фабрика «Азимут», г. Санкт-Петербург', 'Верх — 6% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина', 7890, 24);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (3, 1, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_MS_185533.png', 'Кроссовки', 2, 'Кроссовки для мужчин, идеальное сочетание стиля и комфорта. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — 56% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина', 9567, 25);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (3, 4, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_MSho_190518.png', 'Туфли мужские светлые классика демисезонные', 16, 'Туфли на низком каблуке кожаные', 'Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — ТЭП', 10155, 27);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (3, 4, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_MSho_191612.png', 'Туфли из натуральной кожи', 16, 'Модель выполнена из натуральной кожи, на резиновой подошве, поддеживает классический и деловой стиль образов. Производитель: Дом обуви «Берестов», г. Москва', 'Верх — натуральная кожа, подкладка — натуральная кожа, стелька — натуральная кожа, подошва — резина', 25625, 28);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (3, 6, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_MB_174349.png', 'Ботинки мужские демисезонные', 10, 'Ботинки из натуральной кожи темно-коричневого и черного цвета на шнурках. Производитель: Дом обуви «Берестов», г. Москва', 'Верх — натуральная кожа, подкладка — текстиль, подошва — искусственный материал', 21500, 29);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (3, 6, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_MB_191200.png', 'Ботинки черные из натуральной кожи', 13, 'Ботинки представляют баланс традиций и современности. Выполнены из натуральной кожи насыщенного черного цвета. Производитель: ЗАО «Кожевенные традиции», г. Вятка', 'Верх — натуральная кожа, подкладка — ворсин, стелька — ворсин, подошва — тунит', 14567, 30);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (3, 6, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_MB_191205.png', 'Ботинки зимние классические', 10, 'Выбор на каждый день — натуральная кожа, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — натуральный мех, стелька — натуральный мех, подошва — ТЭП', 15670, 31);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (1, 1, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_KS_195217.png', 'Кроссовки детские «Звёздочка» экокожа', 1, 'Кроссовки детские «Звёздочка» экокожа. Производитель: ООО «Малыш-Спорт», г. Смоленск', 'Верх — экокожа (полиуретан на хлопковой основе), подкладка — хлопок 100%, подошва — ПВХ', 2190, 1);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (1, 1, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_KS_195222.png', 'Кроссовки детские «Радуга» экокожа перфорированная', 3, 'Кроссовки детские «Радуга» экокожа перфорированная. Производитель: ИП Смирнова Л.В. (бренд «Лапушка»), г. Вологда', 'Верх — экокожа перфорированная, вставки — нейлон, стелька — ортопедическая с латексной подушкой, подошва — ЭВА', 1990, 3);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (2, 3, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_WSd_185551.png', 'Босоножки женские «Летний бриз»', 14, 'Босоножки женские кожаные белые, регулируемый ремешок, закрытый каблук и кожаная подошва. Производитель: ООО «Модный силуэт», г. Кострома', 'Верх — натуральная кожа, подкладка — натуральная кожа, подошва — кожа', 7130, 15);
INSERT INTO public.product OVERRIDING SYSTEM VALUE VALUES (3, 4, 'C:\Users\anastasia\Desktop\INSTRUMENT\Images\IMG_MSho_190514.png', 'Черные туфли в классическом стиле', 10, 'Модель выполнена из натуральной кожи, на резиновой подошве. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — резина', 24569, 26);


--
-- TOC entry 5080 (class 0 OID 16403)
-- Dependencies: 222
-- Data for Name: role; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.role OVERRIDING SYSTEM VALUE VALUES (1, 'Администратор');
INSERT INTO public.role OVERRIDING SYSTEM VALUE VALUES (2, 'Менеджер');
INSERT INTO public.role OVERRIDING SYSTEM VALUE VALUES (3, 'Авторизованный пользователь');


--
-- TOC entry 5082 (class 0 OID 16413)
-- Dependencies: 224
-- Data for Name: sizes; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (1, '18');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (2, '19');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (3, '20');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (4, '21');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (5, '22');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (6, '23');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (7, '24');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (8, '25');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (9, '26');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (10, '27');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (11, '28');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (12, '29');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (13, '30');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (14, '31');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (15, '32');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (16, '33');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (17, '34');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (18, '35');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (19, '36');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (20, '36.5');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (21, '37');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (22, '37.5');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (23, '38');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (24, '38.5');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (25, '39');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (26, '39.5');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (27, '40');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (28, '40.5');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (29, '41');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (30, '41.5');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (31, '42');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (32, '42.5');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (33, '43');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (34, '44');
INSERT INTO public.sizes OVERRIDING SYSTEM VALUE VALUES (35, '45');


--
-- TOC entry 5091 (class 0 OID 16579)
-- Dependencies: 233
-- Data for Name: stock_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (1, 3, 20, 1);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (1, 4, 20, 2);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (1, 5, 20, 3);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (1, 6, 20, 4);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (1, 7, 20, 5);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (1, 8, 20, 6);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (2, 16, 2, 7);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (2, 17, 2, 8);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (3, 2, 30, 9);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (3, 3, 30, 10);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (4, 3, 15, 12);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (5, 4, 5, 13);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (5, 5, 5, 14);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (5, 6, 5, 15);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (6, 3, 4, 18);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (7, 4, 4, 19);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (7, 5, 4, 20);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (7, 7, 4, 22);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (8, 10, 7, 23);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (8, 11, 7, 24);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (8, 12, 7, 25);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (8, 13, 7, 26);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (9, 1, 7, 27);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (9, 2, 7, 28);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (9, 3, 7, 29);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (10, 19, 12, 30);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (10, 21, 12, 31);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (11, 25, 2, 32);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (11, 27, 2, 33);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (12, 25, 5, 35);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (12, 27, 5, 36);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (13, 21, 10, 38);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (13, 23, 10, 39);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (13, 25, 10, 40);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (13, 27, 10, 41);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (14, 18, 3, 42);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (15, 21, 23, 43);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (15, 27, 23, 45);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (16, 19, 25, 46);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (16, 23, 25, 48);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (17, 23, 4, 50);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (17, 25, 4, 51);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (17, 27, 4, 52);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (18, 18, 9, 53);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (18, 23, 9, 54);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (19, 18, 2, 55);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (19, 19, 2, 56);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (21, 18, 16, 61);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (21, 19, 16, 62);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (21, 23, 16, 63);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (21, 25, 16, 64);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (23, 31, 18, 68);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (23, 32, 18, 69);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (23, 33, 18, 70);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (24, 23, 50, 71);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (24, 24, 50, 72);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (24, 25, 50, 73);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (24, 26, 50, 74);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (24, 27, 50, 75);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (24, 29, 50, 76);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (25, 29, 3, 77);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (25, 31, 3, 78);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (25, 34, 3, 79);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (26, 27, 23, 80);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (26, 29, 23, 81);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (26, 33, 23, 82);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (27, 31, 15, 83);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (27, 33, 15, 84);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (27, 34, 15, 85);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (28, 34, 3, 86);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (29, 29, 1, 87);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (29, 31, 1, 88);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (30, 31, 20, 89);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (30, 33, 20, 90);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (31, 29, 30, 91);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (31, 31, 30, 92);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (15, 25, 21, 44);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (17, 19, 3, 49);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (20, 22, 4, 58);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (6, 1, 3, 16);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (6, 2, 3, 17);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (13, 19, 10, 37);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (7, 6, 4, 21);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (22, 18, 4, 65);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (12, 21, 6, 34);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (20, 21, 4, 57);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (16, 21, 23, 47);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (22, 23, 1, 66);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (4, 2, 15, 11);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (23, 30, 18, 67);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (20, 23, 5, 59);
INSERT INTO public.stock_items OVERRIDING SYSTEM VALUE VALUES (20, 24, 3, 60);


--
-- TOC entry 5086 (class 0 OID 16459)
-- Dependencies: 228
-- Data for Name: subcategory; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.subcategory OVERRIDING SYSTEM VALUE VALUES (1, 'Кроссовки');
INSERT INTO public.subcategory OVERRIDING SYSTEM VALUE VALUES (2, 'Сапоги');
INSERT INTO public.subcategory OVERRIDING SYSTEM VALUE VALUES (3, 'Босоножки');
INSERT INTO public.subcategory OVERRIDING SYSTEM VALUE VALUES (4, 'Туфли');
INSERT INTO public.subcategory OVERRIDING SYSTEM VALUE VALUES (5, 'Босоножки');
INSERT INTO public.subcategory OVERRIDING SYSTEM VALUE VALUES (6, 'Ботинки');


--
-- TOC entry 5078 (class 0 OID 16389)
-- Dependencies: 220
-- Data for Name: user; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."user" OVERRIDING SYSTEM VALUE VALUES (1, 'Иванов', 'Иван', 'Сергеевич', 'isivanov', 1);
INSERT INTO public."user" OVERRIDING SYSTEM VALUE VALUES (2, 'Петров', 'Пётр', 'Алексеевич', 'papetrov', 2);
INSERT INTO public."user" OVERRIDING SYSTEM VALUE VALUES (3, 'Сидорова', 'Анна', 'Дмитриевна', 'asidorova', 3);
INSERT INTO public."user" OVERRIDING SYSTEM VALUE VALUES (4, 'Кузнецова', 'Екатерина', 'Андреевна', 'ekuznetsova', 2);
INSERT INTO public."user" OVERRIDING SYSTEM VALUE VALUES (5, 'Смирнов', 'Дмитрий', 'Владимирович', 'dsmirnov', 3);
INSERT INTO public."user" OVERRIDING SYSTEM VALUE VALUES (6, 'Попов', 'Алексей', 'Николаевич', 'apopov', 1);
INSERT INTO public."user" OVERRIDING SYSTEM VALUE VALUES (7, 'Васильева', 'Ольга', 'Игоревна', 'ovasileva', 3);
INSERT INTO public."user" OVERRIDING SYSTEM VALUE VALUES (8, 'Соколов', 'Павел', 'Викторович', 'psokolov', 2);
INSERT INTO public."user" OVERRIDING SYSTEM VALUE VALUES (9, 'Михайлова', 'Татьяна', 'Юрьевна', 'tmikhailova', 3);
INSERT INTO public."user" OVERRIDING SYSTEM VALUE VALUES (10, 'Новикова', 'Наталья', 'Сергеевна', 'nnovikova', 2);
INSERT INTO public."user" OVERRIDING SYSTEM VALUE VALUES (11, 'Фёдоров', 'Андрей', 'Максимович', 'afedorov', 1);
INSERT INTO public."user" OVERRIDING SYSTEM VALUE VALUES (12, 'Морозов', 'Сергей', 'Павлович', 'smorozov', 3);
INSERT INTO public."user" OVERRIDING SYSTEM VALUE VALUES (13, 'Волкова', 'Юлия', 'Александровна', 'jvolkova', 2);
INSERT INTO public."user" OVERRIDING SYSTEM VALUE VALUES (14, 'Алексеев', 'Артём', 'Евгеньевич', 'aalekseev', 3);
INSERT INTO public."user" OVERRIDING SYSTEM VALUE VALUES (15, 'Лебедева', 'Ирина', 'Владимировна', 'ilebedeva', 3);
INSERT INTO public."user" OVERRIDING SYSTEM VALUE VALUES (16, 'Егоров', 'Никита', 'Денисович', 'negorov', 2);
INSERT INTO public."user" OVERRIDING SYSTEM VALUE VALUES (17, 'Павлова', 'Елена', 'Петровна', 'epavlova', 3);
INSERT INTO public."user" OVERRIDING SYSTEM VALUE VALUES (18, 'Козлов', 'Роман', 'Олегович', 'rkozlov', 1);
INSERT INTO public."user" OVERRIDING SYSTEM VALUE VALUES (19, 'Степанова', 'Виктория', 'Романовна', 'vstepanova', 2);
INSERT INTO public."user" OVERRIDING SYSTEM VALUE VALUES (20, 'Николаев', 'Владимир', 'Иванович', 'vnikolaev', 3);


--
-- TOC entry 5103 (class 0 OID 0)
-- Dependencies: 225
-- Name: category_id_category_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.category_id_category_seq', 3, true);


--
-- TOC entry 5104 (class 0 OID 0)
-- Dependencies: 229
-- Name: manufacturer_id_manufacturer_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.manufacturer_id_manufacturer_seq', 16, true);


--
-- TOC entry 5105 (class 0 OID 0)
-- Dependencies: 236
-- Name: order_items_id_order_items_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_items_id_order_items_seq', 44, true);


--
-- TOC entry 5106 (class 0 OID 0)
-- Dependencies: 238
-- Name: orders_id_orders_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orders_id_orders_seq', 36, true);


--
-- TOC entry 5107 (class 0 OID 0)
-- Dependencies: 232
-- Name: product_id_product_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_id_product_seq', 31, true);


--
-- TOC entry 5108 (class 0 OID 0)
-- Dependencies: 221
-- Name: role_id_role_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.role_id_role_seq', 3, true);


--
-- TOC entry 5109 (class 0 OID 0)
-- Dependencies: 223
-- Name: sizes_id_sizes_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sizes_id_sizes_seq', 35, true);


--
-- TOC entry 5110 (class 0 OID 0)
-- Dependencies: 234
-- Name: stock_items_id_stock_items_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.stock_items_id_stock_items_seq', 92, true);


--
-- TOC entry 5111 (class 0 OID 0)
-- Dependencies: 227
-- Name: subcategory_id_subcategory_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.subcategory_id_subcategory_seq', 6, true);


--
-- TOC entry 5112 (class 0 OID 0)
-- Dependencies: 219
-- Name: user_id_user_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_id_user_seq', 20, true);


--
-- TOC entry 4908 (class 2606 OID 16457)
-- Name: category category_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.category
    ADD CONSTRAINT category_pk PRIMARY KEY (id_category);


--
-- TOC entry 4912 (class 2606 OID 16477)
-- Name: manufacturer manufacturer_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.manufacturer
    ADD CONSTRAINT manufacturer_pk PRIMARY KEY (id_manufacturer);


--
-- TOC entry 4918 (class 2606 OID 16605)
-- Name: order_items order_items_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pk PRIMARY KEY (id_order_items);


--
-- TOC entry 4920 (class 2606 OID 16678)
-- Name: orders orders_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pk PRIMARY KEY (id_orders);


--
-- TOC entry 4914 (class 2606 OID 16578)
-- Name: product product_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_pk PRIMARY KEY (id_product);


--
-- TOC entry 4904 (class 2606 OID 16411)
-- Name: role role_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role
    ADD CONSTRAINT role_pk PRIMARY KEY (id_role);


--
-- TOC entry 4906 (class 2606 OID 16421)
-- Name: sizes sizes_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sizes
    ADD CONSTRAINT sizes_pk PRIMARY KEY (id_sizes);


--
-- TOC entry 4916 (class 2606 OID 16591)
-- Name: stock_items stock_items_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stock_items
    ADD CONSTRAINT stock_items_pk PRIMARY KEY (id_stock_items);


--
-- TOC entry 4910 (class 2606 OID 16467)
-- Name: subcategory subcategory_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subcategory
    ADD CONSTRAINT subcategory_pk PRIMARY KEY (id_subcategory);


--
-- TOC entry 4902 (class 2606 OID 16401)
-- Name: user user_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT user_pk PRIMARY KEY (id_user);


--
-- TOC entry 4927 (class 2606 OID 16689)
-- Name: order_items order_items_orders_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_orders_fk FOREIGN KEY (id_order) REFERENCES public.orders(id_orders);


--
-- TOC entry 4928 (class 2606 OID 16621)
-- Name: order_items order_items_stock_items_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_stock_items_fk FOREIGN KEY (id_stock_items) REFERENCES public.stock_items(id_stock_items);


--
-- TOC entry 4929 (class 2606 OID 16679)
-- Name: orders orders_user_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_user_fk FOREIGN KEY (id_user) REFERENCES public."user"(id_user);


--
-- TOC entry 4922 (class 2606 OID 16606)
-- Name: product product_category_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_category_fk FOREIGN KEY (category) REFERENCES public.category(id_category);


--
-- TOC entry 4923 (class 2606 OID 16611)
-- Name: product product_manufacturer_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_manufacturer_fk FOREIGN KEY (manufacturer) REFERENCES public.manufacturer(id_manufacturer);


--
-- TOC entry 4924 (class 2606 OID 16616)
-- Name: product product_subcategory_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_subcategory_fk FOREIGN KEY (subcategory) REFERENCES public.subcategory(id_subcategory);


--
-- TOC entry 4925 (class 2606 OID 16636)
-- Name: stock_items stock_items_product_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stock_items
    ADD CONSTRAINT stock_items_product_fk FOREIGN KEY (id_product) REFERENCES public.product(id_product);


--
-- TOC entry 4926 (class 2606 OID 16651)
-- Name: stock_items stock_items_sizes_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stock_items
    ADD CONSTRAINT stock_items_sizes_fk FOREIGN KEY (id_sizes) REFERENCES public.sizes(id_sizes);


--
-- TOC entry 4921 (class 2606 OID 16499)
-- Name: user user_role_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT user_role_fk FOREIGN KEY (role) REFERENCES public.role(id_role);


-- Completed on 2026-12-16 10:37:51

--
-- PostgreSQL database dump complete
--

\unrestrict MRI3aOAa3OxlIrl3zAPW4eUWfhdmY0YEGlRnOSrh2FJ3CwZicrhAEeBYSCOXK9n

