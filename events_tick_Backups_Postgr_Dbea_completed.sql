--
-- PostgreSQL database dump
--

\restrict Sxx0CjlDbx01dB0mhE7lYLdh9JYBXc2L4X2HkwH5rFCoyMG2LZfjbyzhJP4DUxs

-- Dumped from database version 16.10 (Debian 16.10-1.pgdg13+1)
-- Dumped by pg_dump version 16.10

-- Started on 2025-10-16 01:31:44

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

--
-- TOC entry 3620 (class 1262 OID 24577)
-- Name: eventss_tick_annd; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE eventss_tick_annd WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


ALTER DATABASE eventss_tick_annd OWNER TO postgres;

\unrestrict Sxx0CjlDbx01dB0mhE7lYLdh9JYBXc2L4X2HkwH5rFCoyMG2LZfjbyzhJP4DUxs
\connect eventss_tick_annd
\restrict Sxx0CjlDbx01dB0mhE7lYLdh9JYBXc2L4X2HkwH5rFCoyMG2LZfjbyzhJP4DUxs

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

--
-- TOC entry 925 (class 1247 OID 49170)
-- Name: customers_audit_action; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.customers_audit_action AS ENUM (
    'INSERT',
    'UPDATE',
    'DELETE'
);


ALTER TYPE public.customers_audit_action OWNER TO postgres;

--
-- TOC entry 937 (class 1247 OID 57376)
-- Name: payments_audit_action; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.payments_audit_action AS ENUM (
    'INSERT',
    'UPDATE',
    'DELETE'
);


ALTER TYPE public.payments_audit_action OWNER TO postgres;

--
-- TOC entry 931 (class 1247 OID 57346)
-- Name: tickets_audit_action; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.tickets_audit_action AS ENUM (
    'INSERT',
    'UPDATE',
    'DELETE'
);


ALTER TYPE public.tickets_audit_action OWNER TO postgres;

--
-- TOC entry 266 (class 1255 OID 49153)
-- Name: ap_apply_promotion(integer, integer); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.ap_apply_promotion(p_ticket_id integer, p_promotion_id integer) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_discount NUMERIC(5,2);
    v_amount NUMERIC(10,2);
    v_exists INT;
BEGIN
    -- Verificar si ya existe la promoción aplicada
    SELECT COUNT(*)
    INTO v_exists
    FROM ticket_promotions
    WHERE ticket_id = p_ticket_id
      AND promotion_id = p_promotion_id;

    -- Obtener descuento
    SELECT discount
    INTO v_discount
    FROM promotions
    WHERE id = p_promotion_id;

    -- Obtener monto original
    SELECT amount
    INTO v_amount
    FROM payments
    WHERE ticket_id = p_ticket_id;

    -- Aplicar descuento al pago
    UPDATE payments
    SET amount = v_amount - (v_amount * v_discount / 100)
    WHERE ticket_id = p_ticket_id;

    -- Insertar en ticket_promotions si no existe
    IF v_exists = 0 THEN
        INSERT INTO ticket_promotions (ticket_id, promotion_id)
        VALUES (p_ticket_id, p_promotion_id);
    END IF;
END;
$$;


ALTER FUNCTION public.ap_apply_promotion(p_ticket_id integer, p_promotion_id integer) OWNER TO postgres;

--
-- TOC entry 254 (class 1255 OID 49154)
-- Name: ap_consulta_between(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.ap_consulta_between() RETURNS TABLE(category_name text, event_title text, function_name text, customer_name text, checkin_time timestamp without time zone)
    LANGUAGE sql
    AS $$
    SELECT 
        c.name AS category_name,
        e.title AS event_title,
        f.name AS function_name,
        cu.full_name AS customer_name,
        ch.checkin_time
    FROM categories c
    INNER JOIN events e ON c.id = e.category_id
    INNER JOIN functions f ON e.id = f.event_id
    INNER JOIN tickets t ON f.id = t.function_id
    INNER JOIN customers cu ON t.customer_id = cu.id
    INNER JOIN checkins ch ON t.id = ch.ticket_id
    WHERE ch.checkin_time BETWEEN '2026-01-05' AND '2026-02-13';
$$;


ALTER FUNCTION public.ap_consulta_between() OWNER TO postgres;

--
-- TOC entry 271 (class 1255 OID 49167)
-- Name: ap_get_completed_payments(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.ap_get_completed_payments() RETURNS TABLE(payment_id integer, ticket_id integer, amount numeric, payment_date timestamp without time zone, payment_status character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT id, ticket_id, amount, payment_date, status
    FROM payments
    WHERE status = 'completed';
END;
$$;


ALTER FUNCTION public.ap_get_completed_payments() OWNER TO postgres;

--
-- TOC entry 272 (class 1255 OID 49168)
-- Name: ap_get_payments_by_status(character varying); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.ap_get_payments_by_status(p_status character varying) RETURNS TABLE(payment_id integer, ticket_id integer, amount numeric, payment_date timestamp without time zone, payment_status character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT p.id, p.ticket_id, p.amount, p.payment_date, p.status
    FROM payments p
    WHERE p.status = p_status;
END;
$$;


ALTER FUNCTION public.ap_get_payments_by_status(p_status character varying) OWNER TO postgres;

--
-- TOC entry 270 (class 1255 OID 49165)
-- Name: ap_get_tickets_by_customer(integer); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.ap_get_tickets_by_customer(p_customer_id integer) RETURNS TABLE(ticket_id integer, event_title character varying, function_name character varying, seat_number character varying, ticket_price numeric)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT t.id, e.title, f.name, t.seat_number, t.price
    FROM tickets t
    INNER JOIN functions f ON f.id = t.function_id
    INNER JOIN events e ON e.id = f.event_id
    WHERE t.customer_id = p_customer_id;
END;
$$;


ALTER FUNCTION public.ap_get_tickets_by_customer(p_customer_id integer) OWNER TO postgres;

--
-- TOC entry 269 (class 1255 OID 49161)
-- Name: ap_register_customer_ticket(text, text, text, integer, numeric, text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.ap_register_customer_ticket(p_full_name text, p_email text, p_phone text, p_function_id integer, p_price numeric, p_seat_number text) RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_customer_id INT;
    v_ticket_id INT;
BEGIN
    -- Insertar cliente
    INSERT INTO customers (full_name, email, phone, created_at)
    VALUES (p_full_name, p_email, p_phone, CURRENT_TIMESTAMP)
    RETURNING id INTO v_customer_id;

    -- Insertar ticket
    INSERT INTO tickets (function_id, customer_id, price, seat_number)
    VALUES (p_function_id, v_customer_id, p_price, p_seat_number)
    RETURNING id INTO v_ticket_id;

    RETURN v_ticket_id;
END;
$$;


ALTER FUNCTION public.ap_register_customer_ticket(p_full_name text, p_email text, p_phone text, p_function_id integer, p_price numeric, p_seat_number text) OWNER TO postgres;

--
-- TOC entry 268 (class 1255 OID 49160)
-- Name: ap_register_ticket_payment(integer, integer, numeric, text, text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.ap_register_ticket_payment(p_function_id integer, p_customer_id integer, p_price numeric, p_seat_number text, p_payment_status text) RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_ticket_id INT;
BEGIN
    -- Insertar ticket
    INSERT INTO tickets (function_id, customer_id, price, seat_number)
    VALUES (p_function_id, p_customer_id, p_price, p_seat_number)
    RETURNING id INTO v_ticket_id;

    -- Insertar pago relacionado
    INSERT INTO payments (ticket_id, amount, payment_date, status)
    VALUES (v_ticket_id, p_price, CURRENT_TIMESTAMP, p_payment_status);

    RETURN v_ticket_id;
END;
$$;


ALTER FUNCTION public.ap_register_ticket_payment(p_function_id integer, p_customer_id integer, p_price numeric, p_seat_number text, p_payment_status text) OWNER TO postgres;

--
-- TOC entry 267 (class 1255 OID 49163)
-- Name: ap_search_customers(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.ap_search_customers(p_name text) RETURNS TABLE(id integer, full_name character varying, email character varying, phone character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT c.id, c.full_name, c.email, c.phone
    FROM customers c
    WHERE c.full_name ILIKE '%' || p_name || '%';
END;
$$;


ALTER FUNCTION public.ap_search_customers(p_name text) OWNER TO postgres;

--
-- TOC entry 242 (class 1255 OID 49187)
-- Name: customers_ai_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.customers_ai_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  PERFORM set_config('app.from_customers_trigger','1', true);

  INSERT INTO customers_audit (customer_id, action_customer, before_data, after_data)
  VALUES (
    NEW.id,
    'INSERT',
    NULL,
    jsonb_build_object(
      'id', NEW.id,
      'full_name', NEW.full_name,
      'email', NEW.email,
      'phone', NEW.phone,
      'created_at', NEW.created_at
    )
  );

  PERFORM set_config('app.from_customers_trigger','', true);
  RETURN NEW;
END$$;


ALTER FUNCTION public.customers_ai_audit() OWNER TO postgres;

--
-- TOC entry 247 (class 1255 OID 49188)
-- Name: customers_au_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.customers_au_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  PERFORM set_config('app.from_customers_trigger','1', true);

  INSERT INTO customers_audit (customer_id, action_customer, before_data, after_data)
  VALUES (
    NEW.id,
    'UPDATE',
    jsonb_build_object(
      'id', OLD.id,
      'full_name', OLD.full_name,
      'email', OLD.email,
      'phone', OLD.phone,
      'created_at', OLD.created_at
    ),
    jsonb_build_object(
      'id', NEW.id,
      'full_name', NEW.full_name,
      'email', NEW.email,
      'phone', NEW.phone,
      'created_at', NEW.created_at
    )
  );

  PERFORM set_config('app.from_customers_trigger','', true);
  RETURN NEW;
END$$;


ALTER FUNCTION public.customers_au_audit() OWNER TO postgres;

--
-- TOC entry 251 (class 1255 OID 49195)
-- Name: customers_audit_block_bd(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.customers_audit_block_bd() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  RAISE EXCEPTION 'customers_audit es inmutable: DELETE prohibido.';
  RETURN OLD;
END$$;


ALTER FUNCTION public.customers_audit_block_bd() OWNER TO postgres;

--
-- TOC entry 250 (class 1255 OID 49194)
-- Name: customers_audit_block_bu(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.customers_audit_block_bu() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  RAISE EXCEPTION 'customers_audit es inmutable: UPDATE prohibido.';
  RETURN NEW;
END$$;


ALTER FUNCTION public.customers_audit_block_bu() OWNER TO postgres;

--
-- TOC entry 249 (class 1255 OID 49193)
-- Name: customers_audit_guard_bi(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.customers_audit_guard_bi() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
  flag text;
BEGIN
  flag := current_setting('app.from_customers_trigger', true);
  IF COALESCE(flag, '0') <> '1' THEN
    RAISE EXCEPTION 'INSERT en customers_audit solo permitido desde triggers de customers.';
  END IF;
  RETURN NEW;
END$$;


ALTER FUNCTION public.customers_audit_guard_bi() OWNER TO postgres;

--
-- TOC entry 248 (class 1255 OID 49189)
-- Name: customers_bd_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.customers_bd_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  PERFORM set_config('app.from_customers_trigger','1', true);

  INSERT INTO customers_audit (customer_id, action_customer, before_data, after_data)
  VALUES (
    OLD.id,
    'DELETE',
    jsonb_build_object(
      'id', OLD.id,
      'full_name', OLD.full_name,
      'email', OLD.email,
      'phone', OLD.phone,
      'created_at', OLD.created_at
    ),
    NULL
  );

  PERFORM set_config('app.from_customers_trigger','', true);
  RETURN OLD;
END$$;


ALTER FUNCTION public.customers_bd_audit() OWNER TO postgres;

--
-- TOC entry 253 (class 1255 OID 57393)
-- Name: payments_ai_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.payments_ai_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  PERFORM set_config('app.from_payments_trigger','1', true);

  INSERT INTO payments_audit (payment_id, action_payment, before_data, after_data)
  VALUES (
    NEW.id,
    'INSERT',
    NULL,
    jsonb_build_object(
      'id', NEW.id,
      'ticket_id', NEW.ticket_id,
      'amount', NEW.amount,
      'payment_date', NEW.payment_date,
      'status', NEW.status
    )
  );

  PERFORM set_config('app.from_payments_trigger','', true);
  RETURN NEW;
END$$;


ALTER FUNCTION public.payments_ai_audit() OWNER TO postgres;

--
-- TOC entry 274 (class 1255 OID 57394)
-- Name: payments_au_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.payments_au_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  PERFORM set_config('app.from_payments_trigger','1', true);

  INSERT INTO payments_audit (payment_id, action_payment, before_data, after_data)
  VALUES (
    NEW.id,
    'UPDATE',
    jsonb_build_object(
      'id', OLD.id,
      'ticket_id', OLD.ticket_id,
      'amount', OLD.amount,
      'payment_date', OLD.payment_date,
      'status', OLD.status
    ),
    jsonb_build_object(
      'id', NEW.id,
      'ticket_id', NEW.ticket_id,
      'amount', NEW.amount,
      'payment_date', NEW.payment_date,
      'status', NEW.status
    )
  );

  PERFORM set_config('app.from_payments_trigger','', true);
  RETURN NEW;
END$$;


ALTER FUNCTION public.payments_au_audit() OWNER TO postgres;

--
-- TOC entry 278 (class 1255 OID 57401)
-- Name: payments_audit_block_bd(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.payments_audit_block_bd() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  RAISE EXCEPTION 'payments_audit es inmutable: DELETE prohibido.';
  RETURN OLD;
END$$;


ALTER FUNCTION public.payments_audit_block_bd() OWNER TO postgres;

--
-- TOC entry 277 (class 1255 OID 57400)
-- Name: payments_audit_block_bu(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.payments_audit_block_bu() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  RAISE EXCEPTION 'payments_audit es inmutable: UPDATE prohibido.';
  RETURN NEW;
END$$;


ALTER FUNCTION public.payments_audit_block_bu() OWNER TO postgres;

--
-- TOC entry 276 (class 1255 OID 57399)
-- Name: payments_audit_guard_bi(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.payments_audit_guard_bi() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
  flag text;
BEGIN
  flag := current_setting('app.from_payments_trigger', true);
  IF COALESCE(flag, '0') <> '1' THEN
    RAISE EXCEPTION 'INSERT en payments_audit solo permitido desde triggers de payments.';
  END IF;
  RETURN NEW;
END$$;


ALTER FUNCTION public.payments_audit_guard_bi() OWNER TO postgres;

--
-- TOC entry 275 (class 1255 OID 57395)
-- Name: payments_bd_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.payments_bd_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  PERFORM set_config('app.from_payments_trigger','1', true);

  INSERT INTO payments_audit (payment_id, action_payment, before_data, after_data)
  VALUES (
    OLD.id,
    'DELETE',
    jsonb_build_object(
      'id', OLD.id,
      'ticket_id', OLD.ticket_id,
      'amount', OLD.amount,
      'payment_date', OLD.payment_date,
      'status', OLD.status
    ),
    NULL
  );

  PERFORM set_config('app.from_payments_trigger','', true);
  RETURN OLD;
END$$;


ALTER FUNCTION public.payments_bd_audit() OWNER TO postgres;

--
-- TOC entry 252 (class 1255 OID 57363)
-- Name: tickets_ai_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.tickets_ai_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  PERFORM set_config('app.from_tickets_trigger','1', true);

  INSERT INTO tickets_audit (ticket_id, action_ticket, before_data, after_data)
  VALUES (
    NEW.id,
    'INSERT',
    NULL,
    jsonb_build_object(
      'id', NEW.id,
      'function_id', NEW.function_id,
      'customer_id', NEW.customer_id,
      'seat_number', NEW.seat_number,
      'price', NEW.price,
      'status', NEW.status
    )
  );

  PERFORM set_config('app.from_tickets_trigger','', true);
  RETURN NEW;
END$$;


ALTER FUNCTION public.tickets_ai_audit() OWNER TO postgres;

--
-- TOC entry 273 (class 1255 OID 57364)
-- Name: tickets_au_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.tickets_au_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  PERFORM set_config('app.from_tickets_trigger','1', true);

  INSERT INTO tickets_audit (ticket_id, action_ticket, before_data, after_data)
  VALUES (
    NEW.id,
    'UPDATE',
    jsonb_build_object(
      'id', OLD.id,
      'function_id', OLD.function_id,
      'customer_id', OLD.customer_id,
      'seat_number', OLD.seat_number,
      'price', OLD.price,
      'status', OLD.status
    ),
    jsonb_build_object(
      'id', NEW.id,
      'function_id', NEW.function_id,
      'customer_id', NEW.customer_id,
      'seat_number', NEW.seat_number,
      'price', NEW.price,
      'status', NEW.status
    )
  );

  PERFORM set_config('app.from_tickets_trigger','', true);
  RETURN NEW;
END$$;


ALTER FUNCTION public.tickets_au_audit() OWNER TO postgres;

--
-- TOC entry 246 (class 1255 OID 57371)
-- Name: tickets_audit_block_bd(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.tickets_audit_block_bd() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  RAISE EXCEPTION 'tickets_audit es inmutable: DELETE prohibido.';
  RETURN OLD;
END$$;


ALTER FUNCTION public.tickets_audit_block_bd() OWNER TO postgres;

--
-- TOC entry 245 (class 1255 OID 57370)
-- Name: tickets_audit_block_bu(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.tickets_audit_block_bu() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  RAISE EXCEPTION 'tickets_audit es inmutable: UPDATE prohibido.';
  RETURN NEW;
END$$;


ALTER FUNCTION public.tickets_audit_block_bu() OWNER TO postgres;

--
-- TOC entry 244 (class 1255 OID 57369)
-- Name: tickets_audit_guard_bi(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.tickets_audit_guard_bi() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
  flag text;
BEGIN
  flag := current_setting('app.from_tickets_trigger', true);
  IF COALESCE(flag, '0') <> '1' THEN
    RAISE EXCEPTION 'INSERT en tickets_audit solo permitido desde triggers de tickets.';
  END IF;
  RETURN NEW;
END$$;


ALTER FUNCTION public.tickets_audit_guard_bi() OWNER TO postgres;

--
-- TOC entry 243 (class 1255 OID 57365)
-- Name: tickets_bd_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.tickets_bd_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  PERFORM set_config('app.from_tickets_trigger','1', true);

  INSERT INTO tickets_audit (ticket_id, action_ticket, before_data, after_data)
  VALUES (
    OLD.id,
    'DELETE',
    jsonb_build_object(
      'id', OLD.id,
      'function_id', OLD.function_id,
      'customer_id', OLD.customer_id,
      'seat_number', OLD.seat_number,
      'price', OLD.price,
      'status', OLD.status
    ),
    NULL
  );

  PERFORM set_config('app.from_tickets_trigger','', true);
  RETURN OLD;
END$$;


ALTER FUNCTION public.tickets_bd_audit() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 216 (class 1259 OID 24579)
-- Name: categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories (
    id integer NOT NULL,
    name character varying(100) NOT NULL
);


ALTER TABLE public.categories OWNER TO postgres;

--
-- TOC entry 215 (class 1259 OID 24578)
-- Name: categories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_id_seq OWNER TO postgres;

--
-- TOC entry 3621 (class 0 OID 0)
-- Dependencies: 215
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categories_id_seq OWNED BY public.categories.id;


--
-- TOC entry 235 (class 1259 OID 24701)
-- Name: checkins; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.checkins (
    id integer NOT NULL,
    ticket_id integer,
    checkin_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.checkins OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 24700)
-- Name: checkins_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.checkins_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.checkins_id_seq OWNER TO postgres;

--
-- TOC entry 3622 (class 0 OID 0)
-- Dependencies: 234
-- Name: checkins_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.checkins_id_seq OWNED BY public.checkins.id;


--
-- TOC entry 224 (class 1259 OID 24626)
-- Name: customers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customers (
    id integer NOT NULL,
    full_name character varying(150) NOT NULL,
    email character varying(100) NOT NULL,
    phone character varying(20),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.customers OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 49178)
-- Name: customers_audit; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customers_audit (
    audit_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    action_customer public.customers_audit_action NOT NULL,
    changed_at timestamp with time zone DEFAULT now() NOT NULL,
    changed_by text DEFAULT 'Admin'::text NOT NULL,
    before_data jsonb,
    after_data jsonb
);


ALTER TABLE public.customers_audit OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 49177)
-- Name: customers_audit_audit_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.customers_audit ALTER COLUMN audit_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.customers_audit_audit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 223 (class 1259 OID 24625)
-- Name: customers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.customers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.customers_id_seq OWNER TO postgres;

--
-- TOC entry 3623 (class 0 OID 0)
-- Dependencies: 223
-- Name: customers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.customers_id_seq OWNED BY public.customers.id;


--
-- TOC entry 220 (class 1259 OID 24593)
-- Name: events; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.events (
    id integer NOT NULL,
    category_id integer,
    venue_id integer,
    title character varying(150) NOT NULL,
    description text,
    event_date date
);


ALTER TABLE public.events OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 24592)
-- Name: events_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.events_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.events_id_seq OWNER TO postgres;

--
-- TOC entry 3624 (class 0 OID 0)
-- Dependencies: 219
-- Name: events_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.events_id_seq OWNED BY public.events.id;


--
-- TOC entry 222 (class 1259 OID 24612)
-- Name: functions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.functions (
    id integer NOT NULL,
    event_id integer NOT NULL,
    name character varying(100) NOT NULL,
    function_date timestamp without time zone NOT NULL,
    description text
);


ALTER TABLE public.functions OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 24611)
-- Name: functions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.functions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.functions_id_seq OWNER TO postgres;

--
-- TOC entry 3625 (class 0 OID 0)
-- Dependencies: 221
-- Name: functions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.functions_id_seq OWNED BY public.functions.id;


--
-- TOC entry 230 (class 1259 OID 24666)
-- Name: payments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payments (
    id integer NOT NULL,
    ticket_id integer NOT NULL,
    amount numeric(10,2) NOT NULL,
    payment_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    status character varying(20) NOT NULL
);


ALTER TABLE public.payments OWNER TO postgres;

--
-- TOC entry 241 (class 1259 OID 57384)
-- Name: payments_audit; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payments_audit (
    id bigint NOT NULL,
    payment_id bigint NOT NULL,
    action_payment public.payments_audit_action NOT NULL,
    changed_at timestamp with time zone DEFAULT now() NOT NULL,
    changed_by text DEFAULT 'Admin'::text NOT NULL,
    before_data jsonb,
    after_data jsonb
);


ALTER TABLE public.payments_audit OWNER TO postgres;

--
-- TOC entry 240 (class 1259 OID 57383)
-- Name: payments_audit_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.payments_audit ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.payments_audit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 229 (class 1259 OID 24665)
-- Name: payments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payments_id_seq OWNER TO postgres;

--
-- TOC entry 3626 (class 0 OID 0)
-- Dependencies: 229
-- Name: payments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payments_id_seq OWNED BY public.payments.id;


--
-- TOC entry 232 (class 1259 OID 24679)
-- Name: promotions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.promotions (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    discount numeric(5,2) NOT NULL,
    start_date date,
    end_date date
);


ALTER TABLE public.promotions OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 24678)
-- Name: promotions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.promotions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.promotions_id_seq OWNER TO postgres;

--
-- TOC entry 3627 (class 0 OID 0)
-- Dependencies: 231
-- Name: promotions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.promotions_id_seq OWNED BY public.promotions.id;


--
-- TOC entry 228 (class 1259 OID 24653)
-- Name: seats; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.seats (
    id integer NOT NULL,
    function_id integer NOT NULL,
    seat_number character varying(10) NOT NULL,
    status character varying(20) DEFAULT 'available'::character varying
);


ALTER TABLE public.seats OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 24652)
-- Name: seats_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.seats_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.seats_id_seq OWNER TO postgres;

--
-- TOC entry 3628 (class 0 OID 0)
-- Dependencies: 227
-- Name: seats_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.seats_id_seq OWNED BY public.seats.id;


--
-- TOC entry 233 (class 1259 OID 24685)
-- Name: ticket_promotions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ticket_promotions (
    ticket_id integer NOT NULL,
    promotion_id integer NOT NULL
);


ALTER TABLE public.ticket_promotions OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 24636)
-- Name: tickets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tickets (
    id integer NOT NULL,
    function_id integer NOT NULL,
    customer_id integer NOT NULL,
    price numeric(10,2) NOT NULL,
    seat_number character varying(10)
);


ALTER TABLE public.tickets OWNER TO postgres;

--
-- TOC entry 239 (class 1259 OID 57354)
-- Name: tickets_audit; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tickets_audit (
    id bigint NOT NULL,
    ticket_id bigint NOT NULL,
    action_ticket public.tickets_audit_action NOT NULL,
    changed_at timestamp with time zone DEFAULT now() NOT NULL,
    changed_by text DEFAULT 'Admin'::text NOT NULL,
    before_data jsonb,
    after_data jsonb
);


ALTER TABLE public.tickets_audit OWNER TO postgres;

--
-- TOC entry 238 (class 1259 OID 57353)
-- Name: tickets_audit_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.tickets_audit ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tickets_audit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 225 (class 1259 OID 24635)
-- Name: tickets_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tickets_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tickets_id_seq OWNER TO postgres;

--
-- TOC entry 3629 (class 0 OID 0)
-- Dependencies: 225
-- Name: tickets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tickets_id_seq OWNED BY public.tickets.id;


--
-- TOC entry 218 (class 1259 OID 24586)
-- Name: venues; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.venues (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    location character varying(150),
    capacity integer
);


ALTER TABLE public.venues OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 24585)
-- Name: venues_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.venues_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.venues_id_seq OWNER TO postgres;

--
-- TOC entry 3630 (class 0 OID 0)
-- Dependencies: 217
-- Name: venues_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.venues_id_seq OWNED BY public.venues.id;


--
-- TOC entry 3366 (class 2604 OID 24582)
-- Name: categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories ALTER COLUMN id SET DEFAULT nextval('public.categories_id_seq'::regclass);


--
-- TOC entry 3378 (class 2604 OID 24704)
-- Name: checkins id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.checkins ALTER COLUMN id SET DEFAULT nextval('public.checkins_id_seq'::regclass);


--
-- TOC entry 3370 (class 2604 OID 24629)
-- Name: customers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers ALTER COLUMN id SET DEFAULT nextval('public.customers_id_seq'::regclass);


--
-- TOC entry 3368 (class 2604 OID 24596)
-- Name: events id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.events ALTER COLUMN id SET DEFAULT nextval('public.events_id_seq'::regclass);


--
-- TOC entry 3369 (class 2604 OID 24615)
-- Name: functions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.functions ALTER COLUMN id SET DEFAULT nextval('public.functions_id_seq'::regclass);


--
-- TOC entry 3375 (class 2604 OID 24669)
-- Name: payments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments ALTER COLUMN id SET DEFAULT nextval('public.payments_id_seq'::regclass);


--
-- TOC entry 3377 (class 2604 OID 24682)
-- Name: promotions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.promotions ALTER COLUMN id SET DEFAULT nextval('public.promotions_id_seq'::regclass);


--
-- TOC entry 3373 (class 2604 OID 24656)
-- Name: seats id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.seats ALTER COLUMN id SET DEFAULT nextval('public.seats_id_seq'::regclass);


--
-- TOC entry 3372 (class 2604 OID 24639)
-- Name: tickets id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tickets ALTER COLUMN id SET DEFAULT nextval('public.tickets_id_seq'::regclass);


--
-- TOC entry 3367 (class 2604 OID 24589)
-- Name: venues id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.venues ALTER COLUMN id SET DEFAULT nextval('public.venues_id_seq'::regclass);


--
-- TOC entry 3589 (class 0 OID 24579)
-- Dependencies: 216
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categories (id, name) FROM stdin;
1	Concierto de Rock
2	Concierto de Pop
3	Concierto de Jazz
4	Concierto de Salsa
5	Concierto de Reguetón
6	Concierto de Electrónica
7	Concierto de Vallenato
8	Concierto de Tango
9	Concierto de Música Clásica
10	Concierto de Rap
11	Obra de Teatro Clásica
12	Obra de Teatro Contemporánea
13	Musical
14	Comedia Teatral
15	Drama Teatral
16	Stand Up Comedy
17	Festival de Cine
18	Proyección de Película
19	Documental
20	Estreno de Película
21	Partido de Fútbol
22	Partido de Baloncesto
23	Partido de Vóley
24	Partido de Tenis
25	Partido de Béisbol
26	Competencia de Natación
27	Maratón
28	Ciclismo
29	Atletismo
30	Artes Marciales
31	Exposición de Arte
32	Exposición de Fotografía
33	Exposición de Escultura
34	Feria del Libro
35	Feria Gastronómica
36	Feria de Tecnología
37	Convención de Anime
38	Convención de Cómics
39	Convención de Videojuegos
40	Convención de Ciencia
41	Taller de Pintura
42	Taller de Cocina
43	Taller de Escritura
44	Taller de Fotografía
45	Taller de Música
46	Conferencia de Ciencia
47	Conferencia de Negocios
48	Conferencia de Salud
49	Conferencia de Educación
50	Conferencia de Tecnología
51	Seminario de Liderazgo
52	Seminario de Finanzas
53	Seminario de Marketing
54	Seminario de Innovación
55	Concierto Benéfico
56	Obra Benéfica
57	Gala de Caridad
58	Subasta Benéfica
59	Concierto Infantil
60	Teatro Infantil
61	Festival Infantil
62	Circo
63	Show de Magia
64	Show de Talentos
65	Show de Danza
66	Competencia de Baile
67	Festival de Música
68	Festival de Danza
69	Festival Cultural
70	Festival de Gastronomía
71	Exposición Universitaria
72	Exposición Escolar
73	Graduación
74	Ceremonia Oficial
75	Concurso de Belleza
76	Concurso de Talentos
77	Competencia de Robótica
78	Competencia de Programación
79	Competencia de Matemáticas
80	Competencia de Debate
81	Competencia de Ajedrez
82	Competencia de Poesía
83	Competencia de Oratoria
84	Competencia de Canto
85	Competencia de Pintura
86	Competencia de Fotografía
87	Competencia de Escritura
88	Competencia de Baile Urbano
89	Competencia de Teatro
90	Competencia de Cine
91	Competencia de Gastronomía
92	Evento Corporativo
93	Evento Empresarial
94	Evento Académico
95	Evento Político
96	Evento Religioso
97	Evento Comunitario
98	Evento Deportivo
99	Evento Cultural
100	Evento Musical
\.


--
-- TOC entry 3608 (class 0 OID 24701)
-- Dependencies: 235
-- Data for Name: checkins; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.checkins (id, ticket_id, checkin_time) FROM stdin;
1	101	2026-01-05 18:05:00
2	102	2026-01-05 18:10:00
3	103	2026-01-06 09:15:00
4	104	2026-01-06 09:20:00
5	105	2026-01-07 14:30:00
6	106	2026-01-07 14:35:00
7	107	2026-01-08 16:40:00
8	108	2026-01-08 16:45:00
9	109	2026-01-09 19:00:00
10	110	2026-01-09 19:05:00
11	111	2026-01-10 10:15:00
12	112	2026-01-10 10:20:00
13	113	2026-01-11 12:25:00
14	114	2026-01-11 12:30:00
15	115	2026-01-12 17:00:00
16	116	2026-01-12 17:05:00
17	117	2026-01-13 20:10:00
18	118	2026-01-13 20:15:00
19	119	2026-01-14 09:30:00
20	120	2026-01-14 09:35:00
21	121	2026-01-15 15:40:00
22	122	2026-01-15 15:45:00
23	123	2026-01-16 18:50:00
24	124	2026-01-16 18:55:00
25	125	2026-01-17 13:00:00
26	126	2026-01-17 13:05:00
27	127	2026-01-18 19:10:00
28	128	2026-01-18 19:15:00
29	129	2026-01-19 10:20:00
30	130	2026-01-19 10:25:00
31	131	2026-01-20 12:30:00
32	132	2026-01-20 12:35:00
33	133	2026-01-21 14:40:00
34	134	2026-01-21 14:45:00
35	135	2026-01-22 16:50:00
36	136	2026-01-22 16:55:00
37	137	2026-01-23 09:00:00
38	138	2026-01-23 09:05:00
39	139	2026-01-24 18:10:00
40	140	2026-01-24 18:15:00
41	141	2026-01-25 19:20:00
42	142	2026-01-25 19:25:00
43	143	2026-01-26 11:30:00
44	144	2026-01-26 11:35:00
45	145	2026-01-27 13:40:00
46	146	2026-01-27 13:45:00
47	147	2026-01-28 15:50:00
48	148	2026-01-28 15:55:00
49	149	2026-01-29 17:00:00
50	150	2026-01-29 17:05:00
51	151	2026-01-30 18:10:00
52	152	2026-01-30 18:15:00
53	153	2026-01-31 20:20:00
54	154	2026-01-31 20:25:00
55	155	2026-02-01 09:30:00
56	156	2026-02-01 09:35:00
57	157	2026-02-02 11:40:00
58	158	2026-02-02 11:45:00
59	159	2026-02-03 13:50:00
60	160	2026-02-03 13:55:00
61	161	2026-02-04 15:00:00
62	162	2026-02-04 15:05:00
63	163	2026-02-05 16:10:00
64	164	2026-02-05 16:15:00
65	165	2026-02-06 18:20:00
66	166	2026-02-06 18:25:00
67	167	2026-02-07 20:30:00
68	168	2026-02-07 20:35:00
69	169	2026-02-08 10:40:00
70	170	2026-02-08 10:45:00
71	171	2026-02-09 12:50:00
72	172	2026-02-09 12:55:00
73	173	2026-02-10 15:00:00
74	174	2026-02-10 15:05:00
75	175	2026-02-11 17:10:00
76	176	2026-02-11 17:15:00
77	177	2026-02-12 19:20:00
78	178	2026-02-12 19:25:00
79	179	2026-02-13 09:30:00
80	180	2026-02-13 09:35:00
81	181	2026-02-14 11:40:00
82	182	2026-02-14 11:45:00
83	183	2026-02-15 13:50:00
84	184	2026-02-15 13:55:00
85	185	2026-02-16 16:00:00
86	186	2026-02-16 16:05:00
87	187	2026-02-17 18:10:00
88	188	2026-02-17 18:15:00
89	189	2026-02-18 20:20:00
90	190	2026-02-18 20:25:00
91	191	2026-02-19 09:30:00
92	192	2026-02-19 09:35:00
93	193	2026-02-20 12:40:00
94	194	2026-02-20 12:45:00
95	195	2026-02-21 15:50:00
96	196	2026-02-21 15:55:00
97	197	2026-02-22 18:00:00
98	198	2026-02-22 18:05:00
99	199	2026-02-23 20:10:00
100	200	2026-02-23 20:15:00
\.


--
-- TOC entry 3597 (class 0 OID 24626)
-- Dependencies: 224
-- Data for Name: customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customers (id, full_name, email, phone, created_at) FROM stdin;
1	Andrés Gómez	andres.gomez1@example.com	+57-3001111111	2025-01-05 09:15:00
2	María Rodríguez	maria.rodriguez2@example.com	+57-3001111112	2025-01-06 14:30:00
3	Carlos Pérez	carlos.perez3@example.com	+57-3001111113	2025-01-07 10:45:00
4	Laura Fernández	laura.fernandez4@example.com	+57-3001111114	2025-01-08 17:20:00
5	Juan Martínez	juan.martinez5@example.com	+57-3001111115	2025-01-09 11:05:00
6	Camila Torres	camila.torres6@example.com	+57-3001111116	2025-01-10 08:50:00
7	Felipe Ramírez	felipe.ramirez7@example.com	+57-3001111117	2025-01-11 15:00:00
8	Valentina Castro	valentina.castro8@example.com	+57-3001111118	2025-01-12 09:25:00
9	David Morales	david.morales9@example.com	+57-3001111119	2025-01-13 19:40:00
10	Sofía Rojas	sofia.rojas10@example.com	+57-3001111120	2025-01-14 12:10:00
11	Julián Herrera	julian.herrera11@example.com	+57-3001111121	2025-01-15 10:00:00
12	Isabella Mendoza	isabella.mendoza12@example.com	+57-3001111122	2025-01-16 18:15:00
13	Mateo Ruiz	mateo.ruiz13@example.com	+57-3001111123	2025-01-17 16:45:00
14	Daniela Jiménez	daniela.jimenez14@example.com	+57-3001111124	2025-01-18 11:35:00
15	Samuel Cárdenas	samuel.cardenas15@example.com	+57-3001111125	2025-01-19 14:25:00
16	Gabriela Vargas	gabriela.vargas16@example.com	+57-3001111126	2025-01-20 08:55:00
17	José Álvarez	jose.alvarez17@example.com	+57-3001111127	2025-01-21 20:00:00
18	Natalia Castillo	natalia.castillo18@example.com	+57-3001111128	2025-01-22 09:10:00
19	Sebastián López	sebastian.lopez19@example.com	+57-3001111129	2025-01-23 13:30:00
20	Paula Silva	paula.silva20@example.com	+57-3001111130	2025-01-24 15:45:00
21	Diego Ortega	diego.ortega21@example.com	+57-3001111131	2025-01-25 17:10:00
22	Manuela León	manuela.leon22@example.com	+57-3001111132	2025-01-26 12:25:00
23	Tomás Arias	tomas.arias23@example.com	+57-3001111133	2025-01-27 19:15:00
24	Lucía Peña	lucia.pena24@example.com	+57-3001111134	2025-01-28 08:50:00
25	Santiago Cabrera	santiago.cabrera25@example.com	+57-3001111135	2025-01-29 11:40:00
26	Ana Moreno	ana.moreno26@example.com	+57-3001111136	2025-01-30 16:20:00
27	Martín Gil	martin.gil27@example.com	+57-3001111137	2025-02-01 10:10:00
28	Juliana Duarte	juliana.duarte28@example.com	+57-3001111138	2025-02-02 09:05:00
29	Esteban Molina	esteban.molina29@example.com	+57-3001111139	2025-02-03 20:30:00
30	Daniel Torres	daniel.torres30@example.com	+57-3001111140	2025-02-04 12:15:00
31	Mariana Pineda	mariana.pineda31@example.com	+57-3001111141	2025-02-05 13:25:00
32	Andrés Salazar	andres.salazar32@example.com	+57-3001111142	2025-02-06 15:35:00
33	Claudia Figueroa	claudia.figueroa33@example.com	+57-3001111143	2025-02-07 18:20:00
34	Ricardo Rincón	ricardo.rincon34@example.com	+57-3001111144	2025-02-08 09:00:00
35	Diana Beltrán	diana.beltran35@example.com	+57-3001111145	2025-02-09 17:40:00
36	Fernando Acosta	fernando.acosta36@example.com	+57-3001111146	2025-02-10 10:50:00
37	Alejandra Bonilla	alejandra.bonilla37@example.com	+57-3001111147	2025-02-11 12:45:00
38	Cristian Lozano	cristian.lozano38@example.com	+57-3001111148	2025-02-12 14:35:00
39	Vanessa Gutiérrez	vanessa.gutierrez39@example.com	+57-3001111149	2025-02-13 09:15:00
40	Hernán Méndez	hernan.mendez40@example.com	+57-3001111150	2025-02-14 20:00:00
41	Melissa Pardo	melissa.pardo41@example.com	+57-3001111151	2025-02-15 10:00:00
42	Rodrigo Mejía	rodrigo.mejia42@example.com	+57-3001111152	2025-02-16 11:50:00
43	Adriana Castaño	adriana.castano43@example.com	+57-3001111153	2025-02-17 13:40:00
44	Mauricio Velasco	mauricio.velasco44@example.com	+57-3001111154	2025-02-18 15:30:00
45	Valeria Niño	valeria.nino45@example.com	+57-3001111155	2025-02-19 17:20:00
46	Camilo Cifuentes	camilo.cifuentes46@example.com	+57-3001111156	2025-02-20 09:45:00
47	Liliana Rueda	liliana.rueda47@example.com	+57-3001111157	2025-02-21 19:10:00
48	Oscar Bernal	oscar.bernal48@example.com	+57-3001111158	2025-02-22 08:30:00
49	Patricia Londoño	patricia.londono49@example.com	+57-3001111159	2025-02-23 18:40:00
50	Nicolás Fuentes	nicolas.fuentes50@example.com	+57-3001111160	2025-02-24 10:20:00
51	Angela Rivas	angela.rivas51@example.com	+57-3001111161	2025-02-25 09:15:00
52	Wilson Torres	wilson.torres52@example.com	+57-3001111162	2025-02-26 11:40:00
53	Catalina Páez	catalina.paez53@example.com	+57-3001111163	2025-02-27 13:00:00
54	Jorge Marín	jorge.marin54@example.com	+57-3001111164	2025-02-28 14:15:00
55	Carolina Ríos	carolina.rios55@example.com	+57-3001111165	2025-03-01 17:25:00
56	Sergio Parra	sergio.parra56@example.com	+57-3001111166	2025-03-02 18:50:00
57	Andrea Vera	andrea.vera57@example.com	+57-3001111167	2025-03-03 09:05:00
58	Pablo Andrade	pablo.andrade58@example.com	+57-3001111168	2025-03-04 19:20:00
59	Mónica Caro	monica.caro59@example.com	+57-3001111169	2025-03-05 11:10:00
60	Álvaro Rueda	alvaro.rueda60@example.com	+57-3001111170	2025-03-06 15:25:00
61	Karen Becerra	karen.becerra61@example.com	+57-3001111171	2025-03-07 12:40:00
62	Iván Duarte	ivan.duarte62@example.com	+57-3001111172	2025-03-08 14:30:00
63	Tatiana Serna	tatiana.serna63@example.com	+57-3001111173	2025-03-09 10:20:00
64	Hugo Jaramillo	hugo.jaramillo64@example.com	+57-3001111174	2025-03-10 16:00:00
65	Marisol Lozano	marisol.lozano65@example.com	+57-3001111175	2025-03-11 17:40:00
66	Orlando Quintero	orlando.quintero66@example.com	+57-3001111176	2025-03-12 19:15:00
67	Elena Cifuentes	elena.cifuentes67@example.com	+57-3001111177	2025-03-13 11:30:00
68	Jhon Castillo	jhon.castillo68@example.com	+57-3001111178	2025-03-14 12:25:00
69	Rosa Torres	rosa.torres69@example.com	+57-3001111179	2025-03-15 14:20:00
70	Camilo Ávila	camilo.avila70@example.com	+57-3001111180	2025-03-16 09:45:00
71	María Eugenia Díaz	mariae.diaz71@example.com	+57-3001111181	2025-03-17 18:00:00
72	Andrés Nieto	andres.nieto72@example.com	+57-3001111182	2025-03-18 15:20:00
73	Estefanía Ríos	estefania.rios73@example.com	+57-3001111183	2025-03-19 09:30:00
74	Gustavo Correa	gustavo.correa74@example.com	+57-3001111184	2025-03-20 11:15:00
75	Ximena Duarte	ximena.duarte75@example.com	+57-3001111185	2025-03-21 12:40:00
76	Julián Medina	julian.medina76@example.com	+57-3001111186	2025-03-22 14:50:00
77	Lorena Pardo	lorena.pardo77@example.com	+57-3001111187	2025-03-23 16:10:00
78	Néstor Acuña	nestor.acuna78@example.com	+57-3001111188	2025-03-24 09:00:00
79	Daira Restrepo	daira.restrepo79@example.com	+57-3001111189	2025-03-25 17:35:00
80	Jairo Lozano	jairo.lozano80@example.com	+57-3001111190	2025-03-26 13:20:00
81	Verónica Peña	veronica.pena81@example.com	+57-3001111191	2025-03-27 18:45:00
82	Cristóbal Cárdenas	cristobal.cardenas82@example.com	+57-3001111192	2025-03-28 09:10:00
83	Luisa Vargas	luisa.vargas83@example.com	+57-3001111193	2025-03-29 20:30:00
84	Rafael Herrera	rafael.herrera84@example.com	+57-3001111194	2025-03-30 10:40:00
85	Silvia Cordero	silvia.cordero85@example.com	+57-3001111195	2025-04-01 14:20:00
86	Pedro Villalba	pedro.villalba86@example.com	+57-3001111196	2025-04-02 12:00:00
87	Gloria Lozano	gloria.lozano87@example.com	+57-3001111197	2025-04-03 19:10:00
88	Oscar Pinto	oscar.pinto88@example.com	+57-3001111198	2025-04-04 09:35:00
89	Marcela Molina	marcela.molina89@example.com	+57-3001111199	2025-04-05 11:50:00
90	Jorge Sierra	jorge.sierra90@example.com	+57-3001111200	2025-04-06 17:20:00
91	Diana Reyes	diana.reyes91@example.com	+57-3001111201	2025-04-07 13:15:00
92	Santiago Gaitán	santiago.gaitan92@example.com	+57-3001111202	2025-04-08 15:40:00
93	Paola Méndez	paola.mendez93@example.com	+57-3001111203	2025-04-09 18:50:00
94	Alfonso Navarro	alfonso.navarro94@example.com	+57-3001111204	2025-04-10 09:25:00
95	Daniel Suárez	daniel.suarez95@example.com	+57-3001111205	2025-04-11 19:15:00
96	Maritza Ortiz	maritza.ortiz96@example.com	+57-3001111206	2025-04-12 11:20:00
97	Camilo Rincón	camilo.rincon97@example.com	+57-3001111207	2025-04-13 14:35:00
98	Florencia Roldán	florencia.roldan98@example.com	+57-3001111208	2025-04-14 16:10:00
99	Antonio Mejía	antonio.mejia99@example.com	+57-3001111209	2025-04-15 12:50:00
100	Clara Romero	clara.romero100@example.com	+57-3001111210	2025-04-16 13:30:00
101	Juan Pérez	juan@example.com	3001234567	2025-10-13 21:26:49.092935
102	Olga	olgaelen@example.com	3215818317	2025-10-13 21:59:53.648621
\.


--
-- TOC entry 3610 (class 0 OID 49178)
-- Dependencies: 237
-- Data for Name: customers_audit; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customers_audit (audit_id, customer_id, action_customer, changed_at, changed_by, before_data, after_data) FROM stdin;
\.


--
-- TOC entry 3593 (class 0 OID 24593)
-- Dependencies: 220
-- Data for Name: events; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.events (id, category_id, venue_id, title, description, event_date) FROM stdin;
1	1	1	Rock Festival	Gran festival de rock con bandas nacionales.	2025-02-15
2	2	2	Obra de Teatro Clásica	Presentación de una obra clásica en el teatro.	2025-03-10
3	3	3	Conferencia de Tecnología	Evento de innovación y startups.	2025-04-05
4	4	4	Ballet Nacional	Espectáculo de danza clásica.	2025-04-22
5	5	5	Concierto de Jazz	Músicos internacionales de jazz.	2025-05-03
6	6	6	Feria del Libro	Exposición literaria con autores invitados.	2025-05-12
7	7	7	Partido de Baloncesto	Encuentro entre equipos regionales.	2025-06-01
8	8	8	Cine al Aire Libre	Proyección de películas clásicas.	2025-06-18
9	9	9	Festival Gastronómico	Degustaciones y shows en vivo.	2025-07-07
10	10	10	Conferencia de Medicina	Avances en la salud y la ciencia.	2025-07-20
11	11	11	Exposición Fotográfica	Galería con artistas emergentes.	2025-08-02
12	12	12	Concierto Sinfónico	Orquesta interpretando clásicos.	2025-08-15
13	13	13	Evento de Stand Up Comedy	Noche de risas con comediantes.	2025-08-28
14	14	14	Competencia de Baile	Parejas de diferentes regiones.	2025-09-05
15	15	15	Festival de Salsa	Orquestas internacionales invitadas.	2025-09-18
16	16	16	Conferencia de Historia	Expertos en historia mundial.	2025-10-01
17	17	17	Exposición de Arte Moderno	Colecciones de arte contemporáneo.	2025-10-14
18	18	18	Partido de Fútbol	Clásico regional en estadio local.	2025-10-25
19	19	19	Festival de Cine	Cineastas presentan cortometrajes.	2025-11-03
20	20	20	Concierto de Reguetón	Artistas urbanos en vivo.	2025-11-15
21	21	21	Ópera Internacional	Presentación de ópera en vivo.	2025-11-28
22	22	22	Festival de Folclor	Danzas típicas y música tradicional.	2025-12-10
23	23	23	Conferencia de Negocios	Foro empresarial y networking.	2025-12-18
24	24	24	Noche de Poesía	Lectura de poesía contemporánea.	2026-01-08
25	25	25	Competencia de Esports	Torneo de videojuegos.	2026-01-21
26	26	26	Evento de Magia	Show de ilusionismo.	2026-02-05
27	27	27	Festival de Tango	Parejas de baile internacionales.	2026-02-20
28	28	28	Concierto de Pop	Cantantes juveniles en vivo.	2026-03-03
29	29	29	Evento de Ciencia	Talleres y charlas científicas.	2026-03-15
30	30	30	Festival de Rock	Bandas de rock alternativo.	2026-03-29
31	31	31	Conferencia de Inteligencia Artificial	Últimos avances en IA.	2026-04-10
32	32	32	Competencia de Natación	Jóvenes talentos del deporte.	2026-04-22
33	33	33	Feria de Artesanías	Exposición de productos artesanales.	2026-05-04
34	34	34	Concierto de Música Clásica	Piezas de Mozart y Beethoven.	2026-05-18
35	35	35	Noche de Salsa	Ritmos latinos en vivo.	2026-06-01
36	36	36	Festival de Innovación	Emprendimientos tecnológicos.	2026-06-14
37	37	37	Partido de Voleibol	Competencia nacional femenina.	2026-06-28
38	38	38	Maratón Anual	Competencia de atletismo.	2026-07-05
39	39	39	Exposición de Ciencia Espacial	Exploración y descubrimientos.	2026-07-19
40	40	40	Concierto de Metal	Bandas locales e internacionales.	2026-08-01
41	41	41	Festival de Comida Callejera	Platos típicos y música.	2026-08-14
42	42	42	Obra de Teatro Contemporáneo	Nuevas propuestas escénicas.	2026-08-28
43	43	43	Competencia de Ajedrez	Jugadores profesionales.	2026-09-11
44	44	44	Festival de Danzas Urbanas	Breakdance, hip hop y más.	2026-09-25
45	45	45	Conferencia de Astronomía	Nuevos hallazgos del universo.	2026-10-09
46	46	46	Exposición de Pintura	Artistas plásticos reconocidos.	2026-10-23
47	47	47	Festival de Música Indie	Bandas emergentes.	2026-11-06
48	48	48	Noche de Jazz	Improvisaciones en vivo.	2026-11-20
49	49	49	Evento de Robótica	Competencias de robots autónomos.	2026-12-04
50	50	50	Partido de Tenis	Exhibición de jugadores internacionales.	2026-12-18
51	51	51	Festival Navideño	Conciertos y feria de Navidad.	2025-12-24
52	52	52	Conferencia de Psicología	Charlas sobre salud mental.	2026-01-12
53	53	53	Feria Universitaria	Opciones académicas internacionales.	2026-01-26
54	54	54	Concierto de Música Urbana	Artistas invitados de rap y trap.	2026-02-09
55	55	55	Competencia de Skateboarding	Exhibición de deportes extremos.	2026-02-23
56	56	56	Obra de Teatro Infantil	Presentación para niños.	2026-03-08
57	57	57	Conferencia de Educación	Nuevos métodos pedagógicos.	2026-03-22
58	58	58	Festival del Café	Exposición de productores de café.	2026-04-05
59	59	59	Evento de Fotografía Digital	Talleres y concursos.	2026-04-19
60	60	60	Concierto de Música Electrónica	DJ internacionales.	2026-05-03
61	61	61	Exposición de Autos Clásicos	Colección de autos antiguos.	2026-05-17
62	62	62	Competencia de Ciclismo	Ruta nacional de ciclismo.	2026-05-31
63	63	63	Feria de Tecnología	Empresas presentan innovaciones.	2026-06-14
64	64	64	Conferencia de Finanzas	Tendencias en economía global.	2026-06-28
65	65	65	Festival de Música Country	Bandas country en vivo.	2026-07-12
66	66	66	Evento de Pintura en Vivo	Artistas crean frente al público.	2026-07-26
67	67	67	Partido de Rugby	Competencia internacional.	2026-08-09
68	68	68	Conferencia de Derecho	Foro de juristas internacionales.	2026-08-23
69	69	69	Festival de Música Electrónica	Edición especial de verano.	2026-09-06
70	70	70	Concurso de Gastronomía	Chefs presentan creaciones.	2026-09-20
71	71	71	Festival Internacional de Danza	Compilado de coreografías.	2026-10-04
72	72	72	Concierto de Baladas	Cantantes románticos en vivo.	2026-10-18
73	73	73	Competencia de Surf	Evento en playa reconocida.	2026-11-01
74	74	74	Conferencia de Energía	Avances en energías renovables.	2026-11-15
75	75	75	Festival de Rock Progresivo	Bandas de trayectoria internacional.	2026-11-29
76	76	76	Evento de Literatura Infantil	Cuentacuentos y talleres.	2026-12-13
77	77	77	Partido de Hockey	Competencia nacional.	2026-12-27
78	78	78	Concierto de Góspel	Coro internacional en vivo.	2026-01-09
79	79	79	Competencia de Karate	Torneo internacional de artes marciales.	2026-01-23
80	80	80	Exposición de Realidad Virtual	Demostraciones de VR.	2026-02-06
81	81	81	Festival de Música Tropical	Ritmos del Caribe.	2026-02-20
82	82	82	Evento de Innovación Educativa	Charlas sobre futuro educativo.	2026-03-06
83	83	83	Conferencia de Marketing	Estrategias digitales actuales.	2026-03-20
84	84	84	Competencia de Patinaje	Niños y jóvenes participan.	2026-04-03
85	85	85	Festival de Jazz Fusión	Estilos modernos y clásicos.	2026-04-17
86	86	86	Concierto de Indie Rock	Bandas alternativas.	2026-05-01
87	87	87	Feria de Innovación Agrícola	Tecnología en el campo.	2026-05-15
88	88	88	Partido de Boxeo	Título nacional en disputa.	2026-05-29
89	89	89	Conferencia de Medio Ambiente	Foro sobre sostenibilidad.	2026-06-12
90	90	90	Noche de Flamenco	Danza y música española.	2026-06-26
91	91	91	Festival de Música Clásica	Orquestas invitadas.	2026-07-10
92	92	92	Conferencia de Salud Pública	Prevención y cuidado comunitario.	2026-07-24
93	93	93	Competencia de Atletismo	Categorías juveniles e infantiles.	2026-08-07
94	94	94	Obra de Teatro Musical	Presentación con música en vivo.	2026-08-21
95	95	95	Festival de Música Alternativa	Bandas de indie y pop alternativo.	2026-09-04
96	96	96	Evento de Arquitectura	Tendencias de diseño moderno.	2026-09-18
97	97	97	Concierto de Rap	Artistas emergentes de hip hop.	2026-10-02
98	98	98	Competencia de Gimnasia	Atletas internacionales.	2026-10-16
99	99	99	Festival de Música Latina	Sonidos de Latinoamérica.	2026-10-30
100	100	1	Conferencia de Ingeniería	Proyectos de infraestructura.	2026-11-13
\.


--
-- TOC entry 3595 (class 0 OID 24612)
-- Dependencies: 222
-- Data for Name: functions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.functions (id, event_id, name, function_date, description) FROM stdin;
1	1	Ceremonia de Apertura	2025-02-15 10:00:00	Inicio oficial del evento con presentaciones.
2	2	Conferencia Magistral	2025-03-10 09:00:00	Charla principal de apertura.
3	3	Competencia de Baile	2025-04-05 14:00:00	Participación de grupos locales.
4	4	Mesa Redonda de Tecnología	2025-04-22 11:00:00	Expertos discuten sobre IA.
5	5	Partido de Exhibición	2025-05-03 17:00:00	Encuentro amistoso entre equipos.
6	6	Presentación Musical	2025-05-12 19:30:00	Banda local invitada.
7	7	Feria Gastronómica	2025-06-01 12:00:00	Exposición de comida regional.
8	8	Competencia de Natación	2025-06-18 09:00:00	Clasificatoria nacional.
9	9	Exposición de Pintura	2025-07-07 10:00:00	Galería de artistas jóvenes.
10	10	Concierto Principal	2025-07-20 20:00:00	Artista internacional invitado.
11	11	Charla Motivacional	2025-08-02 15:00:00	Líder empresarial invitado.
12	12	Proyección de Película	2025-08-15 18:00:00	Cine al aire libre.
13	13	Competencia de Atletismo	2025-08-28 09:00:00	Categoría 100m planos.
14	14	Sesión de Networking	2025-09-05 16:00:00	Conexión entre emprendedores.
15	15	Festival Infantil	2025-09-18 13:00:00	Juegos y actividades para niños.
16	16	Charla de Innovación	2025-10-01 11:00:00	Presentación de startups.
17	17	Competencia de Robótica	2025-10-14 14:00:00	Exhibición de proyectos escolares.
18	18	Torneo de Ajedrez	2025-10-25 09:30:00	Categorías infantil y juvenil.
19	19	Desfile de Moda	2025-11-03 18:00:00	Nuevas colecciones de diseñadores.
20	20	Obra de Teatro	2025-11-15 19:00:00	Presentación de compañía local.
21	21	Charla de Historia	2025-11-28 10:00:00	Conferencia sobre patrimonio cultural.
22	22	Partido de Fútbol	2025-12-10 16:00:00	Encuentro de semifinales.
23	23	Festival de Danza Folclórica	2025-12-18 15:00:00	Presentaciones regionales.
24	24	Presentación de Stand-up	2026-01-08 20:00:00	Comediante invitado.
25	25	Competencia de Canto	2026-01-21 14:00:00	Voces jóvenes en concurso.
26	26	Exposición Fotográfica	2026-02-05 09:00:00	Muestra de fotógrafos emergentes.
27	27	Panel de Expertos	2026-02-20 10:00:00	Discusión sobre energía renovable.
28	28	Clase de Cocina en Vivo	2026-03-03 12:00:00	Chef invitado prepara recetas.
29	29	Maratón de Ciudad	2026-03-15 07:00:00	Carrera 10K.
30	30	Concierto de Rock	2026-03-29 21:00:00	Bandas nacionales.
31	31	Competencia de Breakdance	2026-04-10 16:00:00	Bailarines urbanos.
32	32	Charla de Liderazgo	2026-04-22 11:00:00	Ejecutivo reconocido.
33	33	Presentación de Cortometrajes	2026-05-04 14:00:00	Estudiantes universitarios.
34	34	Exhibición de Arte Digital	2026-05-18 09:00:00	Artistas contemporáneos.
35	35	Competencia de Ciclismo	2026-06-01 08:00:00	Categoría juvenil.
36	36	Charla sobre Salud	2026-06-14 15:00:00	Prevención de enfermedades.
37	37	Festival de Jazz	2026-06-28 19:00:00	Conciertos al aire libre.
38	38	Torneo de Tenis	2026-07-05 17:00:00	Final masculina.
39	39	Competencia de K-pop	2026-07-19 16:00:00	Grupos de baile coreano.
40	40	Obra Infantil	2026-08-01 11:00:00	Teatro para toda la familia.
41	41	Conferencia de Finanzas	2026-08-14 09:00:00	Mercados emergentes.
42	42	Feria de Ciencia	2026-08-28 10:00:00	Proyectos escolares.
43	43	Competencia de Gimnasia	2026-09-11 13:00:00	Ejercicios de piso.
44	44	Exposición de Autos Clásicos	2026-09-25 10:00:00	Vehículos antiguos.
45	45	Competencia de Skate	2026-10-09 15:00:00	Ronda de semifinales.
46	46	Charla de Psicología	2026-10-23 11:00:00	Bienestar emocional.
47	47	Festival de Poesía	2026-11-06 16:00:00	Lecturas de autores.
48	48	Maratón de Series	2026-11-20 19:00:00	Proyección de capítulos.
49	49	Charla de Arquitectura	2026-12-04 10:00:00	Tendencias modernas.
50	50	Competencia de Voleibol	2026-12-18 17:00:00	Final femenina.
51	51	Presentación Coral	2025-12-24 18:00:00	Coro infantil invitado.
52	52	Exposición Tecnológica	2026-01-12 09:00:00	Nuevos dispositivos.
53	53	Competencia de Piano	2026-01-26 14:00:00	Jóvenes talentos.
54	54	Conferencia de Derechos Humanos	2026-02-09 09:00:00	Invitados internacionales.
55	55	Festival de Tango	2026-02-23 20:00:00	Parejas de baile.
56	56	Competencia de Robótica Escolar	2026-03-08 13:00:00	Alumnos de secundaria.
57	57	Charla de Emprendimiento	2026-03-22 10:00:00	Casos de éxito locales.
58	58	Competencia de Natación Infantil	2026-04-05 09:00:00	Categorías menores.
59	59	Exposición de Diseño Gráfico	2026-04-19 09:00:00	Estudiantes universitarios.
60	60	Concierto Sinfónico	2026-05-03 19:00:00	Orquesta regional.
61	61	Torneo de Baloncesto	2026-05-17 18:00:00	Final nacional.
62	62	Charla sobre Inteligencia Artificial	2026-05-31 09:30:00	Futuro de la tecnología.
63	63	Festival de Comida Vegana	2026-06-14 12:00:00	Recetas y degustaciones.
64	64	Competencia de Canto Escolar	2026-06-28 14:00:00	Niños de primaria.
65	65	Obra Clásica	2026-07-12 19:00:00	Teatro tradicional.
66	66	Charla de Astronomía	2026-07-26 10:00:00	Exploración espacial.
67	67	Exposición de Moda Juvenil	2026-08-09 15:00:00	Diseñadores emergentes.
68	68	Competencia de Esgrima	2026-08-23 13:00:00	Torneo regional.
69	69	Festival de Humor	2026-09-06 20:00:00	Monólogos cómicos.
70	70	Concierto de Pop	2026-09-20 21:00:00	Artista nacional.
71	71	Charla sobre Medio Ambiente	2026-10-04 09:00:00	Sostenibilidad y reciclaje.
72	72	Competencia de Baile Juvenil	2026-10-18 14:00:00	Parejas de secundaria.
73	73	Feria Universitaria	2026-11-01 10:00:00	Oferta académica.
74	74	Competencia de Maratón	2026-11-15 06:00:00	42K internacional.
75	75	Conferencia de Economía	2026-11-29 11:00:00	Mercados internacionales.
76	76	Concierto de Salsa	2026-12-13 20:00:00	Bandas locales.
77	77	Competencia de Dibujo	2026-12-27 13:00:00	Niños y jóvenes.
78	78	Charla de Medicina	2026-01-09 09:00:00	Nuevos tratamientos.
79	79	Festival Gastronómico	2026-01-23 12:00:00	Comida internacional.
80	80	Concierto de Reggaetón	2026-02-06 21:00:00	Artista internacional.
81	81	Competencia de Debate	2026-02-20 15:00:00	Estudiantes universitarios.
82	82	Charla de Ciencias Políticas	2026-03-06 10:00:00	Democracia moderna.
83	83	Competencia de Cómics	2026-03-20 14:00:00	Creadores independientes.
84	84	Festival de Ballet	2026-04-03 19:00:00	Compañías nacionales.
85	85	Charla sobre Educación	2026-04-17 09:30:00	Innovación educativa.
86	86	Competencia de Robótica Avanzada	2026-05-01 13:00:00	Nivel universitario.
87	87	Exposición de Fotografía Urbana	2026-05-15 09:00:00	Arte en la ciudad.
88	88	Festival de Rock Alternativo	2026-05-29 20:00:00	Bandas emergentes.
89	89	Charla sobre Derecho	2026-06-12 11:00:00	Leyes contemporáneas.
90	90	Concurso de Pintura	2026-06-26 14:00:00	Artistas jóvenes.
91	91	Feria de Empleo	2026-07-10 10:00:00	Empresas reclutando.
92	92	Competencia de Danza Moderna	2026-07-24 15:00:00	Estilos contemporáneos.
93	93	Festival de Teatro	2026-08-07 19:00:00	Obras clásicas y modernas.
94	94	Charla sobre Robótica	2026-08-21 09:30:00	Avances actuales.
95	95	Exposición de Escultura	2026-09-04 10:00:00	Artistas nacionales.
96	96	Concierto de Música Indie	2026-09-18 20:00:00	Bandas emergentes.
97	97	Charla de Antropología	2026-10-02 11:00:00	Cultura y sociedad.
98	98	Festival de Música Electrónica	2026-10-16 22:00:00	DJ invitados.
99	99	Competencia de Matemáticas	2026-10-30 09:00:00	Estudiantes universitarios.
100	100	Ceremonia de Clausura	2026-11-13 18:00:00	Evento de cierre con premiaciones.
\.


--
-- TOC entry 3603 (class 0 OID 24666)
-- Dependencies: 230
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payments (id, ticket_id, amount, payment_date, status) FROM stdin;
3	103	40.00	2025-01-07 00:00:00	completed
6	106	90.00	2025-01-10 00:00:00	completed
7	107	35.00	2025-01-11 00:00:00	completed
8	108	60.00	2025-01-12 00:00:00	refunded
9	109	80.00	2025-01-13 00:00:00	completed
11	111	100.00	2025-01-15 00:00:00	completed
12	112	70.00	2025-01-16 00:00:00	pending
13	113	85.00	2025-01-17 00:00:00	completed
14	114	95.00	2025-01-18 00:00:00	completed
15	115	30.00	2025-01-19 00:00:00	completed
16	116	65.00	2025-01-20 00:00:00	completed
17	117	40.00	2025-01-21 00:00:00	refunded
18	118	75.00	2025-01-22 00:00:00	completed
19	119	55.00	2025-01-23 00:00:00	completed
20	120	90.00	2025-01-24 00:00:00	completed
21	121	60.00	2025-01-25 00:00:00	pending
22	122	85.00	2025-01-26 00:00:00	completed
23	123	50.00	2025-01-27 00:00:00	completed
24	124	100.00	2025-01-28 00:00:00	completed
25	125	45.00	2025-01-29 00:00:00	completed
26	126	70.00	2025-01-30 00:00:00	completed
27	127	95.00	2025-01-31 00:00:00	completed
28	128	35.00	2025-02-01 00:00:00	completed
29	129	80.00	2025-02-02 00:00:00	pending
30	130	65.00	2025-02-03 00:00:00	completed
31	131	55.00	2025-02-04 00:00:00	completed
32	132	75.00	2025-02-05 00:00:00	completed
33	133	40.00	2025-02-06 00:00:00	completed
34	134	90.00	2025-02-07 00:00:00	completed
35	135	100.00	2025-02-08 00:00:00	completed
36	136	70.00	2025-02-09 00:00:00	completed
37	137	60.00	2025-02-10 00:00:00	refunded
38	138	85.00	2025-02-11 00:00:00	completed
39	139	95.00	2025-02-12 00:00:00	completed
40	140	50.00	2025-02-13 00:00:00	completed
41	141	65.00	2025-02-14 00:00:00	completed
42	142	75.00	2025-02-15 00:00:00	completed
43	143	30.00	2025-02-16 00:00:00	completed
44	144	55.00	2025-02-17 00:00:00	pending
45	145	45.00	2025-02-18 00:00:00	completed
46	146	100.00	2025-02-19 00:00:00	completed
47	147	60.00	2025-02-20 00:00:00	completed
48	148	80.00	2025-02-21 00:00:00	completed
49	149	90.00	2025-02-22 00:00:00	completed
50	150	85.00	2025-02-23 00:00:00	completed
51	151	40.00	2025-02-24 00:00:00	completed
52	152	95.00	2025-02-25 00:00:00	completed
53	153	50.00	2025-02-26 00:00:00	completed
54	154	65.00	2025-02-27 00:00:00	completed
55	155	70.00	2025-02-28 00:00:00	completed
56	156	100.00	2025-03-01 00:00:00	completed
57	157	35.00	2025-03-02 00:00:00	refunded
58	158	80.00	2025-03-03 00:00:00	completed
59	159	60.00	2025-03-04 00:00:00	completed
60	160	75.00	2025-03-05 00:00:00	completed
61	161	55.00	2025-03-06 00:00:00	completed
62	162	90.00	2025-03-07 00:00:00	completed
63	163	85.00	2025-03-08 00:00:00	completed
64	164	70.00	2025-03-09 00:00:00	pending
65	165	95.00	2025-03-10 00:00:00	completed
66	166	45.00	2025-03-11 00:00:00	completed
67	167	65.00	2025-03-12 00:00:00	completed
68	168	100.00	2025-03-13 00:00:00	completed
69	169	60.00	2025-03-14 00:00:00	completed
70	170	50.00	2025-03-15 00:00:00	completed
71	171	90.00	2025-03-16 00:00:00	completed
72	172	80.00	2025-03-17 00:00:00	completed
73	173	40.00	2025-03-18 00:00:00	completed
74	174	55.00	2025-03-19 00:00:00	completed
75	175	85.00	2025-03-20 00:00:00	completed
76	176	95.00	2025-03-21 00:00:00	completed
77	177	35.00	2025-03-22 00:00:00	completed
78	178	75.00	2025-03-23 00:00:00	completed
79	179	65.00	2025-03-24 00:00:00	completed
80	180	100.00	2025-03-25 00:00:00	completed
81	181	60.00	2025-03-26 00:00:00	pending
82	182	70.00	2025-03-27 00:00:00	completed
83	183	85.00	2025-03-28 00:00:00	completed
84	184	50.00	2025-03-29 00:00:00	completed
85	185	45.00	2025-03-30 00:00:00	completed
86	186	95.00	2025-03-31 00:00:00	completed
87	187	90.00	2025-04-01 00:00:00	completed
88	188	55.00	2025-04-02 00:00:00	completed
89	189	75.00	2025-04-03 00:00:00	completed
90	190	100.00	2025-04-04 00:00:00	completed
91	191	40.00	2025-04-05 00:00:00	refunded
92	192	80.00	2025-04-06 00:00:00	completed
93	193	65.00	2025-04-07 00:00:00	completed
94	194	70.00	2025-04-08 00:00:00	completed
95	195	85.00	2025-04-09 00:00:00	completed
96	196	60.00	2025-04-10 00:00:00	completed
97	197	95.00	2025-04-11 00:00:00	completed
98	198	90.00	2025-04-12 00:00:00	completed
99	199	55.00	2025-04-13 00:00:00	pending
100	200	75.00	2025-04-14 00:00:00	completed
1	101	42.50	2025-01-05 00:00:00	completed
4	104	11.63	2025-01-08 00:00:00	pending
101	201	50000.00	2025-10-13 21:44:30.984939	Pagado
102	202	50000.00	2025-10-13 21:46:10.034721	Pagado
10	110	29.25	2025-01-14 00:00:00	completed
2	102	39.92	2025-01-06 00:00:00	completed
5	105	46.75	2025-01-09 00:00:00	completed
\.


--
-- TOC entry 3614 (class 0 OID 57384)
-- Dependencies: 241
-- Data for Name: payments_audit; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payments_audit (id, payment_id, action_payment, changed_at, changed_by, before_data, after_data) FROM stdin;
\.


--
-- TOC entry 3605 (class 0 OID 24679)
-- Dependencies: 232
-- Data for Name: promotions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.promotions (id, name, discount, start_date, end_date) FROM stdin;
1	Promo 1	10.00	2025-01-01	2025-01-15
2	Promo 2	15.00	2025-01-16	2025-01-31
3	Promo 3	20.00	2025-02-01	2025-02-14
4	Promo 4	25.00	2025-02-15	2025-02-28
5	Promo 5	30.00	2025-03-01	2025-03-15
6	Promo 6	12.00	2025-03-16	2025-03-31
7	Promo 7	18.00	2025-04-01	2025-04-15
8	Promo 8	22.00	2025-04-16	2025-04-30
9	Promo 9	28.00	2025-05-01	2025-05-15
10	Promo 10	35.00	2025-05-16	2025-05-31
11	Promo 11	40.00	2025-06-01	2025-06-15
12	Promo 12	15.00	2025-06-16	2025-06-30
13	Promo 13	27.00	2025-07-01	2025-07-15
14	Promo 14	33.00	2025-07-16	2025-07-31
15	Promo 15	45.00	2025-08-01	2025-08-15
16	Promo 16	50.00	2025-08-16	2025-08-31
17	Promo 17	19.00	2025-09-01	2025-09-15
18	Promo 18	23.00	2025-09-16	2025-09-30
19	Promo 19	37.00	2025-10-01	2025-10-15
20	Promo 20	42.00	2025-10-16	2025-10-31
21	Promo 21	14.00	2025-11-01	2025-11-15
22	Promo 22	29.00	2025-11-16	2025-11-30
23	Promo 23	31.00	2025-12-01	2025-12-15
24	Promo 24	47.00	2025-12-16	2025-12-31
25	Promo 25	11.00	2025-01-01	2025-01-10
26	Promo 26	16.00	2025-01-11	2025-01-20
27	Promo 27	21.00	2025-01-21	2025-01-30
28	Promo 28	26.00	2025-02-01	2025-02-10
29	Promo 29	32.00	2025-02-11	2025-02-20
30	Promo 30	38.00	2025-02-21	2025-02-28
31	Promo 31	43.00	2025-03-01	2025-03-10
32	Promo 32	48.00	2025-03-11	2025-03-20
33	Promo 33	13.00	2025-03-21	2025-03-31
34	Promo 34	17.00	2025-04-01	2025-04-10
35	Promo 35	24.00	2025-04-11	2025-04-20
36	Promo 36	36.00	2025-04-21	2025-04-30
37	Promo 37	41.00	2025-05-01	2025-05-10
38	Promo 38	46.00	2025-05-11	2025-05-20
39	Promo 39	20.00	2025-05-21	2025-05-31
40	Promo 40	30.00	2025-06-01	2025-06-10
41	Promo 41	34.00	2025-06-11	2025-06-20
42	Promo 42	39.00	2025-06-21	2025-06-30
43	Promo 43	44.00	2025-07-01	2025-07-10
44	Promo 44	49.00	2025-07-11	2025-07-20
45	Promo 45	15.00	2025-07-21	2025-07-31
46	Promo 46	25.00	2025-08-01	2025-08-10
47	Promo 47	28.00	2025-08-11	2025-08-20
48	Promo 48	33.00	2025-08-21	2025-08-31
49	Promo 49	37.00	2025-09-01	2025-09-10
50	Promo 50	50.00	2025-09-11	2025-09-20
51	Promo 51	10.00	2025-09-21	2025-09-30
52	Promo 52	18.00	2025-10-01	2025-10-10
53	Promo 53	22.00	2025-10-11	2025-10-20
54	Promo 54	27.00	2025-10-21	2025-10-31
55	Promo 55	35.00	2025-11-01	2025-11-10
56	Promo 56	40.00	2025-11-11	2025-11-20
57	Promo 57	12.00	2025-11-21	2025-11-30
58	Promo 58	19.00	2025-12-01	2025-12-10
59	Promo 59	26.00	2025-12-11	2025-12-20
60	Promo 60	45.00	2025-12-21	2025-12-31
61	Promo 61	14.00	2025-01-01	2025-01-07
62	Promo 62	23.00	2025-01-08	2025-01-15
63	Promo 63	29.00	2025-01-16	2025-01-23
64	Promo 64	38.00	2025-01-24	2025-01-31
65	Promo 65	42.00	2025-02-01	2025-02-07
66	Promo 66	47.00	2025-02-08	2025-02-15
67	Promo 67	11.00	2025-02-16	2025-02-23
68	Promo 68	17.00	2025-02-24	2025-02-28
69	Promo 69	21.00	2025-03-01	2025-03-07
70	Promo 70	28.00	2025-03-08	2025-03-15
71	Promo 71	32.00	2025-03-16	2025-03-23
72	Promo 72	39.00	2025-03-24	2025-03-31
73	Promo 73	44.00	2025-04-01	2025-04-07
74	Promo 74	49.00	2025-04-08	2025-04-15
75	Promo 75	13.00	2025-04-16	2025-04-23
76	Promo 76	20.00	2025-04-24	2025-04-30
77	Promo 77	25.00	2025-05-01	2025-05-07
78	Promo 78	30.00	2025-05-08	2025-05-15
79	Promo 79	36.00	2025-05-16	2025-05-23
80	Promo 80	41.00	2025-05-24	2025-05-31
81	Promo 81	48.00	2025-06-01	2025-06-07
82	Promo 82	15.00	2025-06-08	2025-06-15
83	Promo 83	27.00	2025-06-16	2025-06-23
84	Promo 84	34.00	2025-06-24	2025-06-30
85	Promo 85	40.00	2025-07-01	2025-07-07
86	Promo 86	46.00	2025-07-08	2025-07-15
87	Promo 87	19.00	2025-07-16	2025-07-23
88	Promo 88	24.00	2025-07-24	2025-07-31
89	Promo 89	31.00	2025-08-01	2025-08-07
90	Promo 90	37.00	2025-08-08	2025-08-15
91	Promo 91	43.00	2025-08-16	2025-08-23
92	Promo 92	50.00	2025-08-24	2025-08-31
93	Promo 93	16.00	2025-09-01	2025-09-07
94	Promo 94	22.00	2025-09-08	2025-09-15
95	Promo 95	28.00	2025-09-16	2025-09-23
96	Promo 96	35.00	2025-09-24	2025-09-30
97	Promo 97	41.00	2025-10-01	2025-10-07
98	Promo 98	47.00	2025-10-08	2025-10-15
99	Promo 99	12.00	2025-10-16	2025-10-23
100	Promo 100	26.00	2025-10-24	2025-10-31
101	Promo 1	10.00	2025-01-01	2025-01-15
102	Promo 2	15.00	2025-01-16	2025-01-31
103	Promo 3	20.00	2025-02-01	2025-02-14
104	Promo 4	25.00	2025-02-15	2025-02-28
105	Promo 5	30.00	2025-03-01	2025-03-15
106	Promo 6	12.00	2025-03-16	2025-03-31
107	Promo 7	18.00	2025-04-01	2025-04-15
108	Promo 8	22.00	2025-04-16	2025-04-30
109	Promo 9	28.00	2025-05-01	2025-05-15
110	Promo 10	35.00	2025-05-16	2025-05-31
111	Promo 11	40.00	2025-06-01	2025-06-15
112	Promo 12	15.00	2025-06-16	2025-06-30
113	Promo 13	27.00	2025-07-01	2025-07-15
114	Promo 14	33.00	2025-07-16	2025-07-31
115	Promo 15	45.00	2025-08-01	2025-08-15
116	Promo 16	50.00	2025-08-16	2025-08-31
117	Promo 17	19.00	2025-09-01	2025-09-15
118	Promo 18	23.00	2025-09-16	2025-09-30
119	Promo 19	37.00	2025-10-01	2025-10-15
120	Promo 20	42.00	2025-10-16	2025-10-31
121	Promo 21	14.00	2025-11-01	2025-11-15
122	Promo 22	29.00	2025-11-16	2025-11-30
123	Promo 23	31.00	2025-12-01	2025-12-15
124	Promo 24	47.00	2025-12-16	2025-12-31
125	Promo 25	11.00	2025-01-01	2025-01-10
126	Promo 26	16.00	2025-01-11	2025-01-20
127	Promo 27	21.00	2025-01-21	2025-01-30
128	Promo 28	26.00	2025-02-01	2025-02-10
129	Promo 29	32.00	2025-02-11	2025-02-20
130	Promo 30	38.00	2025-02-21	2025-02-28
131	Promo 31	43.00	2025-03-01	2025-03-10
132	Promo 32	48.00	2025-03-11	2025-03-20
133	Promo 33	13.00	2025-03-21	2025-03-31
134	Promo 34	17.00	2025-04-01	2025-04-10
135	Promo 35	24.00	2025-04-11	2025-04-20
136	Promo 36	36.00	2025-04-21	2025-04-30
137	Promo 37	41.00	2025-05-01	2025-05-10
138	Promo 38	46.00	2025-05-11	2025-05-20
139	Promo 39	20.00	2025-05-21	2025-05-31
140	Promo 40	30.00	2025-06-01	2025-06-10
141	Promo 41	34.00	2025-06-11	2025-06-20
142	Promo 42	39.00	2025-06-21	2025-06-30
143	Promo 43	44.00	2025-07-01	2025-07-10
144	Promo 44	49.00	2025-07-11	2025-07-20
145	Promo 45	15.00	2025-07-21	2025-07-31
146	Promo 46	25.00	2025-08-01	2025-08-10
147	Promo 47	28.00	2025-08-11	2025-08-20
148	Promo 48	33.00	2025-08-21	2025-08-31
149	Promo 49	37.00	2025-09-01	2025-09-10
150	Promo 50	50.00	2025-09-11	2025-09-20
151	Promo 51	10.00	2025-09-21	2025-09-30
152	Promo 52	18.00	2025-10-01	2025-10-10
153	Promo 53	22.00	2025-10-11	2025-10-20
154	Promo 54	27.00	2025-10-21	2025-10-31
155	Promo 55	35.00	2025-11-01	2025-11-10
156	Promo 56	40.00	2025-11-11	2025-11-20
157	Promo 57	12.00	2025-11-21	2025-11-30
158	Promo 58	19.00	2025-12-01	2025-12-10
159	Promo 59	26.00	2025-12-11	2025-12-20
160	Promo 60	45.00	2025-12-21	2025-12-31
161	Promo 61	14.00	2025-01-01	2025-01-07
162	Promo 62	23.00	2025-01-08	2025-01-15
163	Promo 63	29.00	2025-01-16	2025-01-23
164	Promo 64	38.00	2025-01-24	2025-01-31
165	Promo 65	42.00	2025-02-01	2025-02-07
166	Promo 66	47.00	2025-02-08	2025-02-15
167	Promo 67	11.00	2025-02-16	2025-02-23
168	Promo 68	17.00	2025-02-24	2025-02-28
169	Promo 69	21.00	2025-03-01	2025-03-07
170	Promo 70	28.00	2025-03-08	2025-03-15
171	Promo 71	32.00	2025-03-16	2025-03-23
172	Promo 72	39.00	2025-03-24	2025-03-31
173	Promo 73	44.00	2025-04-01	2025-04-07
174	Promo 74	49.00	2025-04-08	2025-04-15
175	Promo 75	13.00	2025-04-16	2025-04-23
176	Promo 76	20.00	2025-04-24	2025-04-30
177	Promo 77	25.00	2025-05-01	2025-05-07
178	Promo 78	30.00	2025-05-08	2025-05-15
179	Promo 79	36.00	2025-05-16	2025-05-23
180	Promo 80	41.00	2025-05-24	2025-05-31
181	Promo 81	48.00	2025-06-01	2025-06-07
182	Promo 82	15.00	2025-06-08	2025-06-15
183	Promo 83	27.00	2025-06-16	2025-06-23
184	Promo 84	34.00	2025-06-24	2025-06-30
185	Promo 85	40.00	2025-07-01	2025-07-07
186	Promo 86	46.00	2025-07-08	2025-07-15
187	Promo 87	19.00	2025-07-16	2025-07-23
188	Promo 88	24.00	2025-07-24	2025-07-31
189	Promo 89	31.00	2025-08-01	2025-08-07
190	Promo 90	37.00	2025-08-08	2025-08-15
191	Promo 91	43.00	2025-08-16	2025-08-23
192	Promo 92	50.00	2025-08-24	2025-08-31
193	Promo 93	16.00	2025-09-01	2025-09-07
194	Promo 94	22.00	2025-09-08	2025-09-15
195	Promo 95	28.00	2025-09-16	2025-09-23
196	Promo 96	35.00	2025-09-24	2025-09-30
197	Promo 97	41.00	2025-10-01	2025-10-07
198	Promo 98	47.00	2025-10-08	2025-10-15
199	Promo 99	12.00	2025-10-16	2025-10-23
200	Promo 100	26.00	2025-10-24	2025-10-31
\.


--
-- TOC entry 3601 (class 0 OID 24653)
-- Dependencies: 228
-- Data for Name: seats; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.seats (id, function_id, seat_number, status) FROM stdin;
101	1	A1	available
102	2	A2	available
103	3	A3	reserved
104	4	A4	available
105	5	A5	booked
106	6	B1	available
107	7	B2	reserved
108	8	B3	available
109	9	B4	booked
110	10	B5	available
111	11	C1	available
112	12	C2	reserved
113	13	C3	available
114	14	C4	booked
115	15	C5	available
116	16	D1	available
117	17	D2	reserved
118	18	D3	available
119	19	D4	booked
120	20	D5	available
121	21	E1	available
122	22	E2	reserved
123	23	E3	available
124	24	E4	booked
125	25	E5	available
126	26	F1	available
127	27	F2	reserved
128	28	F3	available
129	29	F4	booked
130	30	F5	available
131	31	G1	available
132	32	G2	reserved
133	33	G3	available
134	34	G4	booked
135	35	G5	available
136	36	H1	available
137	37	H2	reserved
138	38	H3	available
139	39	H4	booked
140	40	H5	available
141	41	I1	available
142	42	I2	reserved
143	43	I3	available
144	44	I4	booked
145	45	I5	available
146	46	J1	available
147	47	J2	reserved
148	48	J3	available
149	49	J4	booked
150	50	J5	available
151	51	K1	available
152	52	K2	reserved
153	53	K3	available
154	54	K4	booked
155	55	K5	available
156	56	L1	available
157	57	L2	reserved
158	58	L3	available
159	59	L4	booked
160	60	L5	available
161	61	M1	available
162	62	M2	reserved
163	63	M3	available
164	64	M4	booked
165	65	M5	available
166	66	N1	available
167	67	N2	reserved
168	68	N3	available
169	69	N4	booked
170	70	N5	available
171	71	O1	available
172	72	O2	reserved
173	73	O3	available
174	74	O4	booked
175	75	O5	available
176	76	P1	available
177	77	P2	reserved
178	78	P3	available
179	79	P4	booked
180	80	P5	available
181	81	Q1	available
182	82	Q2	reserved
183	83	Q3	available
184	84	Q4	booked
185	85	Q5	available
186	86	R1	available
187	87	R2	reserved
188	88	R3	available
189	89	R4	booked
190	90	R5	available
191	91	S1	available
192	92	S2	reserved
193	93	S3	available
194	94	S4	booked
195	95	S5	available
196	96	T1	available
197	97	T2	reserved
198	98	T3	available
199	99	T4	booked
200	100	T5	available
\.


--
-- TOC entry 3606 (class 0 OID 24685)
-- Dependencies: 233
-- Data for Name: ticket_promotions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ticket_promotions (ticket_id, promotion_id) FROM stdin;
101	1
102	2
103	3
104	4
105	5
106	6
107	7
108	8
109	9
110	10
111	11
112	12
113	13
114	14
115	15
116	16
117	17
118	18
119	19
120	20
121	21
122	22
123	23
124	24
125	25
126	26
127	27
128	28
129	29
130	30
131	31
132	32
133	33
134	34
135	35
136	36
137	37
138	38
139	39
140	40
141	41
142	42
143	43
144	44
145	45
146	46
147	47
148	48
149	49
150	50
151	51
152	52
153	53
154	54
155	55
156	56
157	57
158	58
159	59
160	60
161	61
162	62
163	63
164	64
165	65
166	66
167	67
168	68
169	69
170	70
171	71
172	72
173	73
174	74
175	75
176	76
177	77
178	78
179	79
180	80
181	81
182	82
183	83
184	84
185	85
186	86
187	87
188	88
189	89
190	90
191	91
192	92
193	93
194	94
195	95
196	96
197	97
198	98
199	99
200	100
101	2
104	5
105	2
\.


--
-- TOC entry 3599 (class 0 OID 24636)
-- Dependencies: 226
-- Data for Name: tickets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tickets (id, function_id, customer_id, price, seat_number) FROM stdin;
101	1	1	45.00	A1
102	2	2	60.00	B3
103	3	3	55.00	C5
104	4	4	70.00	D7
105	5	5	35.00	E10
106	6	6	80.00	F12
107	7	7	42.00	G2
108	8	8	65.00	H4
109	9	9	75.00	I6
110	10	10	50.00	J8
111	11	11	90.00	A9
112	12	12	38.00	B11
113	13	13	100.00	C13
114	14	14	47.00	D15
115	15	15	62.00	E17
116	16	16	58.00	F19
117	17	17	85.00	G20
118	18	18	33.00	H2
119	19	19	110.00	I5
120	20	20	77.00	J7
121	21	21	49.00	A10
122	22	22	66.00	B12
123	23	23	88.00	C14
124	24	24	72.00	D16
125	25	25	53.00	E18
126	26	26	44.00	F3
127	27	27	59.00	G6
128	28	28	93.00	H9
129	29	29	64.00	I11
130	30	30	78.00	J13
131	31	31	55.00	A15
132	32	32	68.00	B17
133	33	33	84.00	C19
134	34	34	46.00	D2
135	35	35	73.00	E4
136	36	36	95.00	F6
137	37	37	40.00	G8
138	38	38	82.00	H10
139	39	39	60.00	I12
140	40	40	76.00	J14
141	41	41	52.00	A16
142	42	42	89.00	B18
143	43	43	67.00	C20
144	44	44	54.00	D3
145	45	45	92.00	E5
146	46	46	63.00	F7
147	47	47	74.00	G9
148	48	48	48.00	H11
149	49	49	99.00	I13
150	50	50	56.00	J15
151	51	51	83.00	A17
152	52	52	37.00	B19
153	53	53	69.00	C1
154	54	54	79.00	D4
155	55	55	51.00	E6
156	56	56	87.00	F8
157	57	57	61.00	G10
158	58	58	43.00	H12
159	59	59	96.00	I14
160	60	60	71.00	J16
161	61	61	41.00	A18
162	62	62	57.00	B20
163	63	63	81.00	C2
164	64	64	36.00	D5
165	65	65	94.00	E7
166	66	66	62.00	F9
167	67	67	47.00	G11
168	68	68	85.00	H13
169	69	69	39.00	I15
170	70	70	75.00	J17
171	71	71	50.00	A19
172	72	72	86.00	B1
173	73	73	65.00	C3
174	74	74	91.00	D6
175	75	75	42.00	E8
176	76	76	77.00	F10
177	77	77	55.00	G12
178	78	78	98.00	H14
179	79	79	68.00	I16
180	80	80	34.00	J18
181	81	81	82.00	A20
182	82	82	59.00	B2
183	83	83	100.00	C4
184	84	84	66.00	D7
185	85	85	88.00	E9
186	86	86	35.00	F11
187	87	87	73.00	G13
188	88	88	97.00	H15
189	89	89	48.00	I17
190	90	90	70.00	J19
191	91	91	63.00	A2
192	92	92	90.00	B4
193	93	93	41.00	C6
194	94	94	76.00	D8
195	95	95	54.00	E10
196	96	96	83.00	F12
197	97	97	45.00	G14
198	98	98	72.00	H16
199	99	99	38.00	I18
200	100	100	60.00	J20
201	1	5	50000.00	A1
202	1	5	50000.00	B1
\.


--
-- TOC entry 3612 (class 0 OID 57354)
-- Dependencies: 239
-- Data for Name: tickets_audit; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tickets_audit (id, ticket_id, action_ticket, changed_at, changed_by, before_data, after_data) FROM stdin;
\.


--
-- TOC entry 3591 (class 0 OID 24586)
-- Dependencies: 218
-- Data for Name: venues; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.venues (id, name, location, capacity) FROM stdin;
1	Auditorio Central	Bogotá	500
2	Coliseo Mayor	Medellín	1200
3	Centro Cultural del Caribe	Barranquilla	800
4	Teatro Municipal	Cali	600
5	Estadio Metropolitano	Barranquilla	40000
6	Auditorio del Pacífico	Buenaventura	450
7	Coliseo Deportivo Norte	Cartagena	1500
8	Teatro Nacional	Bogotá	700
9	Estadio Atanasio Girardot	Medellín	42000
10	Centro de Convenciones del Valle	Cali	2500
11	Teatro Experimental	Manizales	350
12	Coliseo San Antonio	Pereira	1800
13	Centro Cultural Universitario	Tunja	550
14	Auditorio de la Costa	Santa Marta	900
15	Teatro Popular	Neiva	400
16	Estadio La Independencia	Tunja	20000
17	Centro de Eventos del Café	Armenia	1300
18	Coliseo Olímpico	Ibagué	2200
19	Auditorio Metropolitano	Villavicencio	750
20	Teatro Histórico	Popayán	380
21	Estadio Olímpico del Sol	Cúcuta	25000
22	Coliseo Central	Montería	1600
23	Centro Cultural Andino	Pasto	600
24	Teatro Moderno	Valledupar	500
25	Auditorio de Innovación	Medellín	400
26	Estadio El Campín	Bogotá	36000
27	Centro de Eventos Caribe	Cartagena	3000
28	Teatro Colón	Bogotá	900
29	Coliseo Universitario	Palmira	1100
30	Centro Cultural del Llano	Villavicencio	700
31	Teatro del Río	Barrancabermeja	350
32	Estadio Departamental	Popayán	18000
33	Coliseo Arena Norte	Sincelejo	1400
34	Auditorio de Artes	Medellín	500
35	Teatro La Aurora	Santa Marta	450
36	Centro de Eventos Nacional	Bogotá	5000
37	Coliseo Regional	Tunja	1700
38	Auditorio Académico	Cali	300
39	Teatro del Sol	Pereira	550
40	Estadio del Pueblo	Cali	33000
41	Coliseo El Dorado	Armenia	1200
42	Centro Cultural Bolivariano	Cartagena	650
43	Teatro Estelar	Manizales	420
44	Auditorio del Saber	Bogotá	280
45	Coliseo Internacional	Medellín	2400
46	Estadio de la Cordialidad	Santa Marta	17000
47	Centro de Eventos Global	Cali	2700
48	Teatro Los Andes	Tunja	320
49	Coliseo Popular	Valledupar	1000
50	Auditorio Sur	Pasto	450
51	Teatro de la Cultura	Neiva	370
52	Centro de Convenciones Andino	Bogotá	4800
53	Coliseo Capital	Villavicencio	2000
54	Auditorio del Lago	Guatapé	260
55	Teatro Colonial	Cartagena	410
56	Estadio Municipal	Yopal	15000
57	Coliseo Primavera	Leticia	800
58	Centro Cultural del Sur	Ipiales	430
59	Auditorio Los Libertadores	Ocaña	390
60	Teatro del Mar	San Andrés	480
61	Estadio Insular	San Andrés	12000
62	Coliseo Deportivo del Sol	Sincelejo	1300
63	Centro de Eventos Universitarios	Montería	900
64	Auditorio Norte	Cúcuta	340
65	Teatro Principal	Riohacha	460
66	Estadio Regional Caribe	Cartagena	28000
67	Coliseo Costa Azul	Barranquilla	1500
68	Auditorio Estudiantil	Medellín	200
69	Teatro Montaña	Manizales	330
70	Centro Cultural Histórico	Popayán	570
71	Coliseo Dorado	Bogotá	2100
72	Auditorio Eco	Cali	260
73	Teatro Plaza	Pereira	500
74	Estadio Llanero	Villavicencio	14000
75	Coliseo del Río	Neiva	900
76	Centro de Eventos Cafetero	Armenia	1200
77	Auditorio Futuro	Medellín	400
78	Teatro Aurora	Tunja	280
79	Coliseo Estudiantil	Cali	1000
80	Centro Cultural Llanero	Yopal	430
81	Auditorio San Pedro	Cartagena	600
82	Teatro Real	Bogotá	520
83	Estadio Primavera	Ibagué	19000
84	Coliseo Arena Caribe	Barranquilla	2000
85	Centro de Eventos del Norte	Santa Marta	800
86	Auditorio de Ciencias	Cali	300
87	Teatro Latino	Medellín	370
88	Coliseo Olímpico Junior	Cartagena	1500
89	Centro Cultural Universitario	Neiva	450
90	Auditorio Juvenil	Manizales	250
91	Teatro Horizonte	Tunja	340
92	Estadio Panamericano	Cali	42000
93	Coliseo Deportivo Oriental	Cúcuta	1800
94	Auditorio del Arte	Bogotá	600
95	Teatro Musical	Medellín	550
96	Centro de Eventos Internacional	Barranquilla	3500
97	Coliseo Llanero	Villavicencio	1300
98	Auditorio Popular	Sincelejo	300
99	Teatro Académico	Cartagena	420
\.


--
-- TOC entry 3631 (class 0 OID 0)
-- Dependencies: 215
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_id_seq', 100, true);


--
-- TOC entry 3632 (class 0 OID 0)
-- Dependencies: 234
-- Name: checkins_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.checkins_id_seq', 100, true);


--
-- TOC entry 3633 (class 0 OID 0)
-- Dependencies: 236
-- Name: customers_audit_audit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.customers_audit_audit_id_seq', 1, false);


--
-- TOC entry 3634 (class 0 OID 0)
-- Dependencies: 223
-- Name: customers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.customers_id_seq', 102, true);


--
-- TOC entry 3635 (class 0 OID 0)
-- Dependencies: 219
-- Name: events_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.events_id_seq', 100, true);


--
-- TOC entry 3636 (class 0 OID 0)
-- Dependencies: 221
-- Name: functions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.functions_id_seq', 100, true);


--
-- TOC entry 3637 (class 0 OID 0)
-- Dependencies: 240
-- Name: payments_audit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payments_audit_id_seq', 1, false);


--
-- TOC entry 3638 (class 0 OID 0)
-- Dependencies: 229
-- Name: payments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payments_id_seq', 102, true);


--
-- TOC entry 3639 (class 0 OID 0)
-- Dependencies: 231
-- Name: promotions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.promotions_id_seq', 200, true);


--
-- TOC entry 3640 (class 0 OID 0)
-- Dependencies: 227
-- Name: seats_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.seats_id_seq', 200, true);


--
-- TOC entry 3641 (class 0 OID 0)
-- Dependencies: 238
-- Name: tickets_audit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tickets_audit_id_seq', 1, false);


--
-- TOC entry 3642 (class 0 OID 0)
-- Dependencies: 225
-- Name: tickets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tickets_id_seq', 203, true);


--
-- TOC entry 3643 (class 0 OID 0)
-- Dependencies: 217
-- Name: venues_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.venues_id_seq', 99, true);


--
-- TOC entry 3387 (class 2606 OID 24584)
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- TOC entry 3409 (class 2606 OID 24707)
-- Name: checkins checkins_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.checkins
    ADD CONSTRAINT checkins_pkey PRIMARY KEY (id);


--
-- TOC entry 3411 (class 2606 OID 24709)
-- Name: checkins checkins_ticket_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.checkins
    ADD CONSTRAINT checkins_ticket_id_key UNIQUE (ticket_id);


--
-- TOC entry 3413 (class 2606 OID 49186)
-- Name: customers_audit customers_audit_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers_audit
    ADD CONSTRAINT customers_audit_pkey PRIMARY KEY (audit_id);


--
-- TOC entry 3395 (class 2606 OID 24634)
-- Name: customers customers_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_email_key UNIQUE (email);


--
-- TOC entry 3397 (class 2606 OID 24632)
-- Name: customers customers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_pkey PRIMARY KEY (id);


--
-- TOC entry 3391 (class 2606 OID 24600)
-- Name: events events_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.events
    ADD CONSTRAINT events_pkey PRIMARY KEY (id);


--
-- TOC entry 3393 (class 2606 OID 24619)
-- Name: functions functions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.functions
    ADD CONSTRAINT functions_pkey PRIMARY KEY (id);


--
-- TOC entry 3417 (class 2606 OID 57392)
-- Name: payments_audit payments_audit_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments_audit
    ADD CONSTRAINT payments_audit_pkey PRIMARY KEY (id);


--
-- TOC entry 3403 (class 2606 OID 24672)
-- Name: payments payments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_pkey PRIMARY KEY (id);


--
-- TOC entry 3405 (class 2606 OID 24684)
-- Name: promotions promotions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.promotions
    ADD CONSTRAINT promotions_pkey PRIMARY KEY (id);


--
-- TOC entry 3401 (class 2606 OID 24659)
-- Name: seats seats_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.seats
    ADD CONSTRAINT seats_pkey PRIMARY KEY (id);


--
-- TOC entry 3407 (class 2606 OID 24689)
-- Name: ticket_promotions ticket_promotions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_promotions
    ADD CONSTRAINT ticket_promotions_pkey PRIMARY KEY (ticket_id, promotion_id);


--
-- TOC entry 3415 (class 2606 OID 57362)
-- Name: tickets_audit tickets_audit_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tickets_audit
    ADD CONSTRAINT tickets_audit_pkey PRIMARY KEY (id);


--
-- TOC entry 3399 (class 2606 OID 24641)
-- Name: tickets tickets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT tickets_pkey PRIMARY KEY (id);


--
-- TOC entry 3389 (class 2606 OID 24591)
-- Name: venues venues_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.venues
    ADD CONSTRAINT venues_pkey PRIMARY KEY (id);


--
-- TOC entry 3428 (class 2620 OID 49190)
-- Name: customers ai_customers_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER ai_customers_audit AFTER INSERT ON public.customers FOR EACH ROW EXECUTE FUNCTION public.customers_ai_audit();


--
-- TOC entry 3434 (class 2620 OID 57396)
-- Name: payments ai_payments_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER ai_payments_audit AFTER INSERT ON public.payments FOR EACH ROW EXECUTE FUNCTION public.payments_ai_audit();


--
-- TOC entry 3431 (class 2620 OID 57366)
-- Name: tickets ai_tickets_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER ai_tickets_audit AFTER INSERT ON public.tickets FOR EACH ROW EXECUTE FUNCTION public.tickets_ai_audit();


--
-- TOC entry 3429 (class 2620 OID 49191)
-- Name: customers au_customers_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER au_customers_audit AFTER UPDATE ON public.customers FOR EACH ROW EXECUTE FUNCTION public.customers_au_audit();


--
-- TOC entry 3435 (class 2620 OID 57397)
-- Name: payments au_payments_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER au_payments_audit AFTER UPDATE ON public.payments FOR EACH ROW EXECUTE FUNCTION public.payments_au_audit();


--
-- TOC entry 3432 (class 2620 OID 57367)
-- Name: tickets au_tickets_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER au_tickets_audit AFTER UPDATE ON public.tickets FOR EACH ROW EXECUTE FUNCTION public.tickets_au_audit();


--
-- TOC entry 3430 (class 2620 OID 49192)
-- Name: customers bd_customers_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bd_customers_audit BEFORE DELETE ON public.customers FOR EACH ROW EXECUTE FUNCTION public.customers_bd_audit();


--
-- TOC entry 3436 (class 2620 OID 57398)
-- Name: payments bd_payments_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bd_payments_audit BEFORE DELETE ON public.payments FOR EACH ROW EXECUTE FUNCTION public.payments_bd_audit();


--
-- TOC entry 3442 (class 2620 OID 57404)
-- Name: payments_audit bd_payments_audit_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bd_payments_audit_block BEFORE DELETE ON public.payments_audit FOR EACH ROW EXECUTE FUNCTION public.payments_audit_block_bd();


--
-- TOC entry 3433 (class 2620 OID 57368)
-- Name: tickets bd_tickets_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bd_tickets_audit BEFORE DELETE ON public.tickets FOR EACH ROW EXECUTE FUNCTION public.tickets_bd_audit();


--
-- TOC entry 3439 (class 2620 OID 57374)
-- Name: tickets_audit bd_tickets_audit_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bd_tickets_audit_block BEFORE DELETE ON public.tickets_audit FOR EACH ROW EXECUTE FUNCTION public.tickets_audit_block_bd();


--
-- TOC entry 3437 (class 2620 OID 49196)
-- Name: customers_audit bi_customers_audit_guard; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bi_customers_audit_guard BEFORE INSERT ON public.customers_audit FOR EACH ROW EXECUTE FUNCTION public.customers_audit_guard_bi();


--
-- TOC entry 3443 (class 2620 OID 57402)
-- Name: payments_audit bi_payments_audit_guard; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bi_payments_audit_guard BEFORE INSERT ON public.payments_audit FOR EACH ROW EXECUTE FUNCTION public.payments_audit_guard_bi();


--
-- TOC entry 3440 (class 2620 OID 57372)
-- Name: tickets_audit bi_tickets_audit_guard; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bi_tickets_audit_guard BEFORE INSERT ON public.tickets_audit FOR EACH ROW EXECUTE FUNCTION public.tickets_audit_guard_bi();


--
-- TOC entry 3438 (class 2620 OID 49197)
-- Name: customers_audit bu_customers_audit_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bu_customers_audit_block BEFORE UPDATE ON public.customers_audit FOR EACH ROW EXECUTE FUNCTION public.customers_audit_block_bu();


--
-- TOC entry 3444 (class 2620 OID 57403)
-- Name: payments_audit bu_payments_audit_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bu_payments_audit_block BEFORE UPDATE ON public.payments_audit FOR EACH ROW EXECUTE FUNCTION public.payments_audit_block_bu();


--
-- TOC entry 3441 (class 2620 OID 57373)
-- Name: tickets_audit bu_tickets_audit_block; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bu_tickets_audit_block BEFORE UPDATE ON public.tickets_audit FOR EACH ROW EXECUTE FUNCTION public.tickets_audit_block_bu();


--
-- TOC entry 3418 (class 2606 OID 24601)
-- Name: events fk_category; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.events
    ADD CONSTRAINT fk_category FOREIGN KEY (category_id) REFERENCES public.categories(id) ON DELETE SET NULL;


--
-- TOC entry 3421 (class 2606 OID 24647)
-- Name: tickets fk_customer; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT fk_customer FOREIGN KEY (customer_id) REFERENCES public.customers(id) ON DELETE CASCADE;


--
-- TOC entry 3420 (class 2606 OID 24620)
-- Name: functions fk_event; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.functions
    ADD CONSTRAINT fk_event FOREIGN KEY (event_id) REFERENCES public.events(id) ON DELETE CASCADE;


--
-- TOC entry 3422 (class 2606 OID 24642)
-- Name: tickets fk_function; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT fk_function FOREIGN KEY (function_id) REFERENCES public.functions(id) ON DELETE CASCADE;


--
-- TOC entry 3423 (class 2606 OID 24660)
-- Name: seats fk_function_seat; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.seats
    ADD CONSTRAINT fk_function_seat FOREIGN KEY (function_id) REFERENCES public.functions(id) ON DELETE CASCADE;


--
-- TOC entry 3425 (class 2606 OID 24695)
-- Name: ticket_promotions fk_promotion_tp; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_promotions
    ADD CONSTRAINT fk_promotion_tp FOREIGN KEY (promotion_id) REFERENCES public.promotions(id) ON DELETE CASCADE;


--
-- TOC entry 3427 (class 2606 OID 24710)
-- Name: checkins fk_ticket_checkin; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.checkins
    ADD CONSTRAINT fk_ticket_checkin FOREIGN KEY (ticket_id) REFERENCES public.tickets(id) ON DELETE CASCADE;


--
-- TOC entry 3424 (class 2606 OID 24673)
-- Name: payments fk_ticket_payment; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT fk_ticket_payment FOREIGN KEY (ticket_id) REFERENCES public.tickets(id) ON DELETE CASCADE;


--
-- TOC entry 3426 (class 2606 OID 24690)
-- Name: ticket_promotions fk_ticket_tp; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_promotions
    ADD CONSTRAINT fk_ticket_tp FOREIGN KEY (ticket_id) REFERENCES public.tickets(id) ON DELETE CASCADE;


--
-- TOC entry 3419 (class 2606 OID 24606)
-- Name: events fk_venue; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.events
    ADD CONSTRAINT fk_venue FOREIGN KEY (venue_id) REFERENCES public.venues(id) ON DELETE CASCADE;


-- Completed on 2025-10-16 01:31:49

--
-- PostgreSQL database dump complete
--

\unrestrict Sxx0CjlDbx01dB0mhE7lYLdh9JYBXc2L4X2HkwH5rFCoyMG2LZfjbyzhJP4DUxs

