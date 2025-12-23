--
-- PostgreSQL database dump
--

-- Dumped from database version 10.1
-- Dumped by pg_dump version 17.5 (Homebrew)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;
SET default_tablespace = '';

--
-- Name: menu_customuser; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE IF NOT EXISTS public.menu_customuser (
    id integer NOT NULL,
    password character varying(128) NOT NULL,
    last_login timestamp with time zone,
    is_superuser boolean NOT NULL,
    username character varying(150) NOT NULL,
    first_name character varying(150) NOT NULL,
    last_name character varying(150) NOT NULL,
    email character varying(254) NOT NULL,
    is_staff boolean NOT NULL,
    is_active boolean NOT NULL,
    date_joined timestamp with time zone NOT NULL,
    must_change_password boolean DEFAULT true NOT NULL
);


--
-- Name: menu_customuser_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE IF NOT EXISTS public.menu_customuser_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: menu_customuser_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.menu_customuser_id_seq OWNED BY public.menu_customuser.id;


--
-- Name: menu_designtemplate; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE IF NOT EXISTS public.menu_designtemplate (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    background_image character varying(100),
    layout_config jsonb DEFAULT '{}'::jsonb NOT NULL,
    is_active boolean DEFAULT false NOT NULL
);


--
-- Name: menu_designtemplate_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE IF NOT EXISTS public.menu_designtemplate_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: menu_designtemplate_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.menu_designtemplate_id_seq OWNED BY public.menu_designtemplate.id;


--
-- Name: menu_menuitem; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE IF NOT EXISTS public.menu_menuitem (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    price numeric(10,2) NOT NULL,
    unit character varying(20) NOT NULL,
    image character varying(100),
    is_available boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    section_id integer NOT NULL,
    CONSTRAINT check_positive_price CHECK ((price >= (0)::numeric))
);


--
-- Name: menu_menuitem_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE IF NOT EXISTS public.menu_menuitem_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: menu_menuitem_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.menu_menuitem_id_seq OWNED BY public.menu_menuitem.id;


--
-- Name: menu_restaurant; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE IF NOT EXISTS public.menu_restaurant (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    address text NOT NULL,
    phone character varying(20) NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: menu_restaurant_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE IF NOT EXISTS public.menu_restaurant_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: menu_restaurant_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.menu_restaurant_id_seq OWNED BY public.menu_restaurant.id;


--
-- Name: menu_section; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE IF NOT EXISTS public.menu_section (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    sort_order integer DEFAULT 0 NOT NULL,
    restaurant_id integer NOT NULL
);


--
-- Name: menu_section_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE IF NOT EXISTS public.menu_section_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: menu_section_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.menu_section_id_seq OWNED BY public.menu_section.id;


--
-- Name: menu_customuser id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_customuser ALTER COLUMN id SET DEFAULT nextval('public.menu_customuser_id_seq'::regclass);


--
-- Name: menu_designtemplate id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_designtemplate ALTER COLUMN id SET DEFAULT nextval('public.menu_designtemplate_id_seq'::regclass);


--
-- Name: menu_menuitem id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_menuitem ALTER COLUMN id SET DEFAULT nextval('public.menu_menuitem_id_seq'::regclass);


--
-- Name: menu_restaurant id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_restaurant ALTER COLUMN id SET DEFAULT nextval('public.menu_restaurant_id_seq'::regclass);


--
-- Name: menu_section id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_section ALTER COLUMN id SET DEFAULT nextval('public.menu_section_id_seq'::regclass);


--
-- Data for Name: menu_customuser; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.menu_customuser VALUES (2, 'pbkdf2_sha256$260000$LldGYk6yV3hwfK9SnOpMqy$zDQJmNHBxoaiR9r4zNkTjCZwYLPWWaTk+ZxQhBAIO+8=', NULL, false, 'alexyolo', 'Алексей', 'Белопольский', 'maximbelopolskiy2@gmail.com', false, true, '2025-12-09 00:05:02+03', true);
INSERT INTO public.menu_customuser VALUES (3, 'pbkdf2_sha256$260000$Tsf01sVOVrVYnaY3pfDTpZ$EjuDOLEZ9qtwy6PpG/Mldo8ZaAyormAE7pwP+fvmNBU=', '2025-12-09 02:12:48+03', true, 'pbutov', 'Павел', 'Бутов', 'pbutov@gmail.com', true, true, '2025-12-09 02:11:05+03', false);
INSERT INTO public.menu_customuser VALUES (1, 'pbkdf2_sha256$260000$AMCAVnd00Sehk10bqcPCyi$qx2iWDCWXiw5fI7A/06IFXBnW7Cq9crqF/0j4xYOQSk=', '2025-12-11 01:43:11.138148+03', true, 'admin', '', '', 'admin@example.com', true, true, '2025-12-08 23:24:46.61704+03', false);
INSERT INTO public.menu_customuser VALUES (4, 'pbkdf2_sha256$260000$Mkqo4xLqCooGF0D9aGilbO$Ahi3D1RDdDeLON1uKITwBxelP+KLpDOSHRjwmDt7Fi8=', '2025-12-11 04:25:32+03', true, 'Durov', 'Павел', 'Дуров', 'fpired@mail.ru', true, true, '2025-12-11 03:39:07+03', false);


--
-- Data for Name: menu_designtemplate; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.menu_designtemplate VALUES (3, 'Шаблон новогодний 2', 'designs/Captura_de_pantalla_2025-08-15_202649.png', '{"nested": {"empty": true}, "comment": "This JSON does nothing intentionally", "operations": 0}', false);
INSERT INTO public.menu_designtemplate VALUES (2, 'Шаблон Новогодний', 'designs/Captura_de_pantalla_2025-08-16_111628.png', '{"nested": {"empty": true}, "comment": "This JSON does nothing intentionally", "operations": 0}', false);
INSERT INTO public.menu_designtemplate VALUES (1, 'Шаблон', '', '{"nested": {"empty": true}, "comment": "This JSON does nothing intentionally", "operations": 0}', true);


--
-- Data for Name: menu_menuitem; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.menu_menuitem VALUES (7, 'Шаверма "Огненная"', 'С острым соусом карри и перцем халапеньо', 280.00, 'portion', NULL, true, '2025-12-08 23:04:13.565146+03', 2);
INSERT INTO public.menu_menuitem VALUES (8, 'Шаверма "Мексиканская"', 'С кукурузой, фасолью и соусом сальса', 260.00, 'portion', NULL, true, '2025-12-08 23:04:13.565146+03', 2);
INSERT INTO public.menu_menuitem VALUES (9, 'Шаверма "Карри"', 'С индийским соусом карри и кинзой', 290.00, 'portion', NULL, true, '2025-12-08 23:04:13.565146+03', 2);
INSERT INTO public.menu_menuitem VALUES (10, 'Шаверма "Черный дракон"', 'С соусом терияки, васаби и кунжутом', 310.00, 'portion', NULL, true, '2025-12-08 23:04:13.565146+03', 2);
INSERT INTO public.menu_menuitem VALUES (11, 'Шаверма "Адская"', 'Для настоящих смельчаков с острым перцем скорпион', 320.00, 'portion', NULL, false, '2025-12-08 23:04:13.565146+03', 2);
INSERT INTO public.menu_menuitem VALUES (12, 'Шаверма с грибами', 'С шампиньонами гриль, луком и сметанным соусом', 270.00, 'portion', NULL, true, '2025-12-08 23:04:13.565146+03', 3);
INSERT INTO public.menu_menuitem VALUES (13, 'Шаверма с беконом', 'Хрустящий бекон, сыр чеддер и соус барбекю', 320.00, 'portion', NULL, true, '2025-12-08 23:04:13.565146+03', 3);
INSERT INTO public.menu_menuitem VALUES (14, 'Шаверма с ананасом', 'Экзотическое сочетание с курицей и ананасом гриль', 290.00, 'portion', NULL, true, '2025-12-08 23:04:13.565146+03', 3);
INSERT INTO public.menu_menuitem VALUES (15, 'Шаверма "Цезарь"', 'С соусом цезарь, сухариками и пармезаном', 300.00, 'portion', NULL, true, '2025-12-08 23:04:13.565146+03', 3);
INSERT INTO public.menu_menuitem VALUES (16, 'Шаверма "Гурман"', 'С трюфельным соусом и пармской ветчиной', 350.00, 'portion', NULL, false, '2025-12-08 23:04:13.565146+03', 3);
INSERT INTO public.menu_menuitem VALUES (17, 'Шаверма "Морская"', 'С тигровыми креветками и кальмаром', 380.00, 'portion', NULL, false, '2025-12-08 23:04:13.565146+03', 3);
INSERT INTO public.menu_menuitem VALUES (18, 'Чай черный/зеленый', 'Ароматный чай на выбор с лимоном или медом', 100.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 4);
INSERT INTO public.menu_menuitem VALUES (19, 'Кофе американо', 'Крепкий черный кофе из свежемолотых зерен', 120.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 4);
INSERT INTO public.menu_menuitem VALUES (20, 'Кофе капучино', 'С нежной молочной пенкой и корицей', 150.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 4);
INSERT INTO public.menu_menuitem VALUES (22, 'Фанта/Спрайт 0.5л', 'Освежающий газированный напиток со льдом', 150.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 4);
INSERT INTO public.menu_menuitem VALUES (26, 'Энергетик', 'Для бодрости и энергии, 250 мл', 200.00, 'portion', NULL, false, '2025-12-08 23:04:24.000738+03', 4);
INSERT INTO public.menu_menuitem VALUES (27, 'Картофель фри', 'Хрустящая картошечка с сырным соусом', 180.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 5);
INSERT INTO public.menu_menuitem VALUES (28, 'Картофель по-деревенски', 'С зеленью, чесноком и сметаной', 200.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 5);
INSERT INTO public.menu_menuitem VALUES (29, 'Луковые кольца', 'Хрустящие кольца в пивной панировке', 220.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 5);
INSERT INTO public.menu_menuitem VALUES (30, 'Наггетсы куриные', '6 штук с соусом барбекю или чесночным', 190.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 5);
INSERT INTO public.menu_menuitem VALUES (31, 'Сырные палочки', 'С моцареллой и пармезаном, с клюквенным соусом', 250.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 5);
INSERT INTO public.menu_menuitem VALUES (32, 'Кукуруза в початках', 'С маслом и специями на гриле', 150.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 5);
INSERT INTO public.menu_menuitem VALUES (33, 'Рис с овощами', 'Диетический гарнир с болгарским перцем', 170.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 5);
INSERT INTO public.menu_menuitem VALUES (34, 'Греческий салат', 'Свежие овощи, оливки, фета, оливковое масло', 220.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 5);
INSERT INTO public.menu_menuitem VALUES (35, 'Цезарь с курицей', 'Классический салат с соусом цезарь и крутонами', 280.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 6);
INSERT INTO public.menu_menuitem VALUES (36, 'Греческий', 'С фетой, оливками, перцем и оливковым маслом', 250.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 6);
INSERT INTO public.menu_menuitem VALUES (37, 'Оливье', 'Традиционный новогодний салат с докторской колбасой', 220.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 6);
INSERT INTO public.menu_menuitem VALUES (38, 'Крабовый', 'С крабовыми палочками, кукурузой и рисом', 230.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 6);
INSERT INTO public.menu_menuitem VALUES (39, 'Винегрет', 'Овощной салат с растительным маслом', 180.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 6);
INSERT INTO public.menu_menuitem VALUES (40, 'Мимоза', 'Слоеный рыбный салат с консервированной горбушей', 260.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 6);
INSERT INTO public.menu_menuitem VALUES (41, 'Салат с тунцом', 'С консервированным тунцом, яйцом и луком', 270.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 6);
INSERT INTO public.menu_menuitem VALUES (42, 'Тирамису', 'Итальянский десерт с кофе и маскарпоне', 250.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 7);
INSERT INTO public.menu_menuitem VALUES (43, 'Чизкейк Нью-Йорк', 'Нежный сырный десерт с ягодным соусом', 220.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 7);
INSERT INTO public.menu_menuitem VALUES (44, 'Медовик', 'Традиционный русский торт со сметанным кремом', 200.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 7);
INSERT INTO public.menu_menuitem VALUES (45, 'Эклеры', '3 штуки с заварным кремом и глазурью', 180.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 7);
INSERT INTO public.menu_menuitem VALUES (46, 'Мороженое пломбир', 'Шарик 100г, топинг на выбор (шоколад, карамель, ягоды)', 120.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 7);
INSERT INTO public.menu_menuitem VALUES (3, 'Шаверма говяжья', 'Сочная говядина томленая с луком и специями', 280.00, 'portion', 'menu_images/Шаверма_говяжья.jpg', true, '2025-12-08 23:04:13.565146+03', 1);
INSERT INTO public.menu_menuitem VALUES (2, 'Шаверма куриная', 'Нежная курочка на гриле с овощами и сыром', 220.00, 'portion', 'menu_images/Шаверма_куриная.webp', true, '2025-12-08 23:04:13.565146+03', 1);
INSERT INTO public.menu_menuitem VALUES (1, 'Шаверма классическая', 'Свежее мясо, маринованные овощи, фирменный соус на выбор, лаваш
ням ням нямка купи', 250.00, 'portion', 'menu_images/шава_классик_Izjs1hn.jpg', true, '2025-12-08 23:04:13.565146+03', 1);
INSERT INTO public.menu_menuitem VALUES (4, 'Шаверма свиная', 'Ароматная свинина с корейской морковью', 270.00, 'portion', 'menu_images/i_k5xRImB.webp', true, '2025-12-08 23:04:13.565146+03', 1);
INSERT INTO public.menu_menuitem VALUES (47, 'Блинчики с вареньем', '3 штуки с домашним вареньем и сметаной', 150.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 7);
INSERT INTO public.menu_menuitem VALUES (48, 'Панкейки', 'С кленовым сиропом и взбитыми сливками', 170.00, 'portion', NULL, true, '2025-12-08 23:04:24.000738+03', 7);
INSERT INTO public.menu_menuitem VALUES (49, 'Шоколадный фондан', 'С жидкой шоколадной начинкой и ванильным мороженым', 230.00, 'portion', NULL, false, '2025-12-08 23:04:24.000738+03', 7);
INSERT INTO public.menu_menuitem VALUES (50, 'Чай черный/зеленый', 'Ароматный чай на выбор с лимоном или медом', 100.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 4);
INSERT INTO public.menu_menuitem VALUES (52, 'Кофе капучино', 'С нежной молочной пенкой и корицей', 150.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 4);
INSERT INTO public.menu_menuitem VALUES (53, 'Кола/Пепси 0.5л', 'Освежающий газированный напиток со льдом', 150.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 4);
INSERT INTO public.menu_menuitem VALUES (54, 'Фанта/Спрайт 0.5л', 'Освежающий газированный напиток со льдом', 150.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 4);
INSERT INTO public.menu_menuitem VALUES (55, 'Сок апельсиновый', 'Свежевыжатый сок, 250 мл', 180.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 4);
INSERT INTO public.menu_menuitem VALUES (56, 'Морс клюквенный', 'Традиционный русский напиток, 300 мл', 160.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 4);
INSERT INTO public.menu_menuitem VALUES (57, 'Минеральная вода', 'Газированная или без газа, 0.5л', 80.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 4);
INSERT INTO public.menu_menuitem VALUES (58, 'Энергетик', 'Для бодрости и энергии, 250 мл', 200.00, 'portion', NULL, false, '2025-12-08 23:04:32.162723+03', 4);
INSERT INTO public.menu_menuitem VALUES (59, 'Картофель фри', 'Хрустящая картошечка с сырным соусом', 180.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 5);
INSERT INTO public.menu_menuitem VALUES (60, 'Картофель по-деревенски', 'С зеленью, чесноком и сметаной', 200.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 5);
INSERT INTO public.menu_menuitem VALUES (61, 'Луковые кольца', 'Хрустящие кольца в пивной панировке', 220.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 5);
INSERT INTO public.menu_menuitem VALUES (62, 'Наггетсы куриные', '6 штук с соусом барбекю или чесночным', 190.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 5);
INSERT INTO public.menu_menuitem VALUES (63, 'Сырные палочки', 'С моцареллой и пармезаном, с клюквенным соусом', 250.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 5);
INSERT INTO public.menu_menuitem VALUES (64, 'Кукуруза в початках', 'С маслом и специями на гриле', 150.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 5);
INSERT INTO public.menu_menuitem VALUES (65, 'Рис с овощами', 'Диетический гарнир с болгарским перцем', 170.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 5);
INSERT INTO public.menu_menuitem VALUES (66, 'Греческий салат', 'Свежие овощи, оливки, фета, оливковое масло', 220.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 5);
INSERT INTO public.menu_menuitem VALUES (67, 'Цезарь с курицей', 'Классический салат с соусом цезарь и крутонами', 280.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 6);
INSERT INTO public.menu_menuitem VALUES (68, 'Греческий', 'С фетой, оливками, перцем и оливковым маслом', 250.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 6);
INSERT INTO public.menu_menuitem VALUES (69, 'Оливье', 'Традиционный новогодний салат с докторской колбасой', 220.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 6);
INSERT INTO public.menu_menuitem VALUES (70, 'Крабовый', 'С крабовыми палочками, кукурузой и рисом', 230.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 6);
INSERT INTO public.menu_menuitem VALUES (71, 'Винегрет', 'Овощной салат с растительным маслом', 180.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 6);
INSERT INTO public.menu_menuitem VALUES (72, 'Мимоза', 'Слоеный рыбный салат с консервированной горбушей', 260.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 6);
INSERT INTO public.menu_menuitem VALUES (73, 'Салат с тунцом', 'С консервированным тунцом, яйцом и луком', 270.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 6);
INSERT INTO public.menu_menuitem VALUES (74, 'Тирамису', 'Итальянский десерт с кофе и маскарпоне', 250.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 7);
INSERT INTO public.menu_menuitem VALUES (75, 'Чизкейк Нью-Йорк', 'Нежный сырный десерт с ягодным соусом', 220.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 7);
INSERT INTO public.menu_menuitem VALUES (76, 'Медовик', 'Традиционный русский торт со сметанным кремом', 200.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 7);
INSERT INTO public.menu_menuitem VALUES (77, 'Эклеры', '3 штуки с заварным кремом и глазурью', 180.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 7);
INSERT INTO public.menu_menuitem VALUES (78, 'Мороженое пломбир', 'Шарик 100г, топинг на выбор (шоколад, карамель, ягоды)', 120.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 7);
INSERT INTO public.menu_menuitem VALUES (79, 'Блинчики с вареньем', '3 штуки с домашним вареньем и сметаной', 150.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 7);
INSERT INTO public.menu_menuitem VALUES (80, 'Панкейки', 'С кленовым сиропом и взбитыми сливками', 170.00, 'portion', NULL, true, '2025-12-08 23:04:32.162723+03', 7);
INSERT INTO public.menu_menuitem VALUES (81, 'Шоколадный фондан', 'С жидкой шоколадной начинкой и ванильным мороженым', 230.00, 'portion', NULL, false, '2025-12-08 23:04:32.162723+03', 7);
INSERT INTO public.menu_menuitem VALUES (82, 'Чизбургер', 'С говяжьей котлетой, сыром чеддер и соусом', 220.00, 'portion', NULL, true, '2025-12-08 23:04:38.507956+03', 8);
INSERT INTO public.menu_menuitem VALUES (83, 'Чикенбургер', 'С куриной котлетой, салатом и соусом тар-тар', 200.00, 'portion', NULL, true, '2025-12-08 23:04:38.507956+03', 8);
INSERT INTO public.menu_menuitem VALUES (84, 'Бургер "Биг Босс"', 'Двойная котлета, бекон, сыр, яйцо, грибы', 350.00, 'portion', NULL, true, '2025-12-08 23:04:38.507956+03', 8);
INSERT INTO public.menu_menuitem VALUES (85, 'Вегетарианский бургер', 'С овощной котлетой из нута и овощей', 190.00, 'portion', NULL, true, '2025-12-08 23:04:38.507956+03', 8);
INSERT INTO public.menu_menuitem VALUES (86, 'Сэндвич с ветчиной', 'С ветчиной, сыром, огурцом и горчицей', 180.00, 'portion', NULL, true, '2025-12-08 23:04:38.507956+03', 8);
INSERT INTO public.menu_menuitem VALUES (87, 'Сэндвич с тунцом', 'С тунцом, кукурузой, яйцом и майонезом', 210.00, 'portion', NULL, true, '2025-12-08 23:04:38.507956+03', 8);
INSERT INTO public.menu_menuitem VALUES (88, 'Клаб-сэндвич', 'Трехслойный сэндвич с индейкой, беконом и сыром', 240.00, 'portion', NULL, true, '2025-12-08 23:04:38.507956+03', 8);
INSERT INTO public.menu_menuitem VALUES (89, 'Хот-дог классический', 'С сосиской, горчицей, кетчупом и луком', 150.00, 'portion', NULL, true, '2025-12-08 23:04:38.507956+03', 8);
INSERT INTO public.menu_menuitem VALUES (90, 'ШАВУХА ИМЕНИ ЙОЛО', 'вай лучшая шаурма специально для тебя брат
ее будем есть с Глебом Кистановичем когда он автомат получит (не по БД, а в руки просто)', 69.00, 'item', 'menu_images/XXXL.webp', true, '2025-12-08 23:57:56.275193+03', 1);
INSERT INTO public.menu_menuitem VALUES (21, 'Кола/Пепси 1л', 'Освежающий газированный напиток', 150.00, 'item', 'menu_images/100061384369b0.webp', true, '2025-12-08 23:04:24.000738+03', 4);
INSERT INTO public.menu_menuitem VALUES (91, 'Кекс', 'Кекс со вкусом кекса, специально для тех кто ждал видео в ВК: {  Тимур ''
 ''Рашидович, Марта Французова, Ева Литвин, Борис Гергель, Юля Маштакова, Юля ''
 ''Горшкова, Азалия Молтоева, Мария Константинова, Александр Володченко, Баин ''
 ''Будаев, Павел Кижаев, Vadim Larionov, Мариами Меликишвили }', 59.00, 'item', '', true, '2025-12-09 02:43:58.25903+03', 7);
INSERT INTO public.menu_menuitem VALUES (51, 'Кофе американо', 'Крепкий черный кофе из свежемолотых зерен', 120.00, 'portion', 'menu_images/100074693798b0.webp', true, '2025-12-08 23:04:32.162723+03', 4);
INSERT INTO public.menu_menuitem VALUES (92, 'Red Bull', 'Легендарный энергетический напиток,  производитель которого подарил не только в прямом смысле экстремальный маркетинг через спорт, но и невероятную команду в вершине автоспорта.  Обеспечит ярким впечатлением и зарядом бодрости. тун тун тун тун макс ферстаппен', 300.00, 'item', 'menu_images/ред_булл.jpg', true, '2025-12-11 04:18:47.466952+03', 4);
INSERT INTO public.menu_menuitem VALUES (5, 'Шаверма вегетарианская', 'Эм, зачем вообще она нужна, ладно...
всем привет', 200.00, 'portion', 'menu_images/веганы_фу.png', true, '2025-12-08 23:04:13.565146+03', 1);
INSERT INTO public.menu_menuitem VALUES (93, 'Шаверма сырная', 'аааа', 300.00, 'portion', '', true, '2025-12-11 09:59:29.139204+03', 1);


--
-- Data for Name: menu_restaurant; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.menu_restaurant VALUES (1, 'Вкусная Шаверма', 'ул. Бауманская, д. 1', '+7 (495) 123-45-67', '2025-12-08 23:04:06.013697+03');
INSERT INTO public.menu_restaurant VALUES (2, '🍔 Вкусная Шаверма Premium', 'ул. Бауманская, д. 1, Москва', '+7 (495) 123-45-67', '2025-12-08 23:04:13.565146+03');
INSERT INTO public.menu_restaurant VALUES (3, 'ШАВУХА У НАРЕКА', 'г. Фрязино, улица Нахимова, д. 52', '+71231236952', '2025-12-09 01:44:21.481308+03');


--
-- Data for Name: menu_section; Type: TABLE DATA; Schema: public; Owner: -
--

-- SQL Academy не о чём, лучше на пары ходите.

INSERT INTO public.menu_section VALUES (1, '🔥 Классическая шаверма', 1, 1);
INSERT INTO public.menu_section VALUES (2, '🌶 Острая шаверма', 2, 1);
INSERT INTO public.menu_section VALUES (3, '🍗 Шаверма с добавками', 3, 1);
INSERT INTO public.menu_section VALUES (4, '🥤 Напитки', 4, 1);
INSERT INTO public.menu_section VALUES (5, '🍟 Закуски и гарниры', 5, 1);
INSERT INTO public.menu_section VALUES (6, '🥗 Салаты', 6, 1);
INSERT INTO public.menu_section VALUES (7, '🧁 Десерты', 7, 1);
INSERT INTO public.menu_section VALUES (8, '🍔 Бургеры и сэндвичи', 8, 1);


--
-- Name: menu_customuser_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.menu_customuser_id_seq', 4, true);


--
-- Name: menu_designtemplate_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.menu_designtemplate_id_seq', 3, true);


--
-- Name: menu_menuitem_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.menu_menuitem_id_seq', 93, true);


--
-- Name: menu_restaurant_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.menu_restaurant_id_seq', 3, true);


--
-- Name: menu_section_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.menu_section_id_seq', 9, true);


--
-- Name: menu_customuser menu_customuser_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_customuser
    ADD CONSTRAINT menu_customuser_pkey PRIMARY KEY (id);


--
-- Name: menu_customuser menu_customuser_username_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_customuser
    ADD CONSTRAINT menu_customuser_username_key UNIQUE (username);


--
-- Name: menu_designtemplate menu_designtemplate_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_designtemplate
    ADD CONSTRAINT menu_designtemplate_pkey PRIMARY KEY (id);


--
-- Name: menu_menuitem menu_menuitem_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_menuitem
    ADD CONSTRAINT menu_menuitem_pkey PRIMARY KEY (id);


--
-- Name: menu_restaurant menu_restaurant_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_restaurant
    ADD CONSTRAINT menu_restaurant_pkey PRIMARY KEY (id);


--
-- Name: menu_section menu_section_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_section
    ADD CONSTRAINT menu_section_pkey PRIMARY KEY (id);


--
-- Name: menu_section unique_section_per_restaurant; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_section
    ADD CONSTRAINT unique_section_per_restaurant UNIQUE (restaurant_id, name);


--
-- Name: menu_customuser_email_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX menu_customuser_email_idx ON public.menu_customuser USING btree (email);


--
-- Name: menu_customuser_username_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX menu_customuser_username_idx ON public.menu_customuser USING btree (username);


--
-- Name: menu_menuitem_is_available_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX menu_menuitem_is_available_idx ON public.menu_menuitem USING btree (is_available);


--
-- Name: menu_menuitem_name_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX menu_menuitem_name_idx ON public.menu_menuitem USING btree (name);


--
-- Name: menu_menuitem_section_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX menu_menuitem_section_id_idx ON public.menu_menuitem USING btree (section_id);


--
-- Name: menu_section_restaurant_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX menu_section_restaurant_id_idx ON public.menu_section USING btree (restaurant_id);


--
-- Name: menu_section_sort_order_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX menu_section_sort_order_idx ON public.menu_section USING btree (sort_order);


--
-- Name: menu_menuitem menu_menuitem_section_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu_menuitem
    ADD CONSTRAINT menu_menuitem_section_id_fkey FOREIGN KEY (section_id) REFERENCES public.menu_section(id) ON DELETE CASCADE;


--
-- Name: menu_section menu_section_restaurant_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--


--
-- PostgreSQL database dump complete
--