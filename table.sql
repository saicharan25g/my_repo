-- Table: ucd.customer

-- DROP TABLE IF EXISTS ucd.customer;

CREATE TABLE IF NOT EXISTS ucd.customer1
(
    customer_id integer,
    customer_name character varying(100),
    city "char",
    address character varying(200) COLLATE pg_catalog."default",
    country character varying(200) COLLATE pg_catalog."default",
    gender character(1) COLLATE pg_catalog."default",
    date_of_birth date,
    state character varying(100) COLLATE pg_catalog."default",
    postal_code character varying(20) COLLATE pg_catalog."default",
    kyc_status character varying(20) COLLATE pg_catalog."default",
    customer_status character varying(20) COLLATE pg_catalog."default",
    email character varying(200) COLLATE pg_catalog."default",
    updated_date timestamp without time zone,
    phone_type character varying(20) COLLATE pg_catalog."default",
    country_code character varying(10) COLLATE pg_catalog."default",
    is_primary boolean,
    phone_status character varying(20) COLLATE pg_catalog."default",
    created_date timestamp without time zone
    
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS ucd.customer
    OWNER to postgres;