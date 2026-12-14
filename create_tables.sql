-- ==========================================
-- SQL DDL Statements
-- ==========================================

-- ==========================================
-- RESET (Drop tables in reverse order of dependency)
-- ==========================================
DROP TABLE IF EXISTS besitzt;
DROP TABLE IF EXISTS wird_verkauft;
DROP TABLE IF EXISTS kauft;
DROP TABLE IF EXISTS verkauft;
DROP TABLE IF EXISTS ist_exemplar_von;
DROP TABLE IF EXISTS hat;
DROP TABLE IF EXISTS gehoert_zu;
DROP TABLE IF EXISTS angebote;
DROP TABLE IF EXISTS inventar;
DROP TABLE IF EXISTS skin;
DROP TABLE IF EXISTS waffe;
DROP TABLE IF EXISTS seltenheit;
DROP TABLE IF EXISTS account;

-- ==========================================
-- CREATE Tables (Entitäten)
-- ==========================================

CREATE TABLE account (
    account_id SERIAL PRIMARY KEY,
    benutzername VARCHAR(50) NOT NULL UNIQUE,
    passwort VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    kontostand NUMERIC(16,2) NOT NULL DEFAULT 0 CHECK (kontostand >= 0)
);

CREATE TABLE seltenheit (
    seltenheit_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    farbe CHAR(7) NOT NULL
);

CREATE TABLE waffe (
    waffe_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    kategorie VARCHAR(50) NOT NULL
);

CREATE TABLE skin (
    skin_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    min_float NUMERIC(6,5) NOT NULL CHECK (min_float >= 0),
    max_float NUMERIC(6,5) NOT NULL CHECK (max_float <= 1),
    stattrak BOOLEAN NOT NULL DEFAULT FALSE,
    souvenir BOOLEAN NOT NULL DEFAULT FALSE,
    bild_url TEXT,
    CONSTRAINT chk_float_range CHECK (min_float <= max_float)
);

CREATE TABLE inventar (
    inventar_id SERIAL PRIMARY KEY,
    float_value NUMERIC(6,5) NOT NULL CHECK (float_value BETWEEN 0 AND 1),
    is_stattrak BOOLEAN NOT NULL,
    is_souvenir BOOLEAN NOT NULL,
    CONSTRAINT chk_stattrak_souvenir CHECK (NOT (is_stattrak AND is_souvenir))
);

CREATE TABLE angebote (
    angebot_id SERIAL PRIMARY KEY,
    preis NUMERIC(10,2) NOT NULL CHECK (preis > 0),
    status TEXT NOT NULL CHECK (status IN ('aktiv', 'verkauft', 'storniert')),
    erstellt_am DATE NOT NULL DEFAULT CURRENT_DATE,
    verkauft_am DATE,
    CONSTRAINT chk_verkauft_am CHECK ((status = 'verkauft') = (verkauft_am IS NOT NULL)),
    CONSTRAINT chk_datum CHECK (verkauft_am >= erstellt_am)
);

-- ==========================================
-- CREATE Tables (Beziehungen)
-- ==========================================

CREATE TABLE gehoert_zu (
    skin_id VARCHAR(50) PRIMARY KEY REFERENCES skin (skin_id),
    waffe_id VARCHAR(50) NOT NULL REFERENCES waffe (waffe_id)
);

CREATE TABLE hat (
    skin_id VARCHAR(50) PRIMARY KEY REFERENCES skin (skin_id),
    seltenheit_id VARCHAR(50) NOT NULL REFERENCES seltenheit (seltenheit_id)
);

CREATE TABLE ist_exemplar_von (
    inventar_id INTEGER PRIMARY KEY REFERENCES inventar (inventar_id),
    skin_id VARCHAR(50) NOT NULL REFERENCES skin (skin_id)
);

CREATE TABLE verkauft (
    angebot_id INTEGER PRIMARY KEY REFERENCES angebote (angebot_id),
    verkaeufer_id INTEGER NOT NULL REFERENCES account (account_id)
);

CREATE TABLE kauft (
    angebot_id INTEGER PRIMARY KEY REFERENCES angebote (angebot_id),
    kaeufer_id INTEGER NOT NULL REFERENCES account (account_id)
);

CREATE TABLE wird_verkauft (
    angebot_id INTEGER PRIMARY KEY REFERENCES angebote (angebot_id),
    inventar_id INTEGER NOT NULL REFERENCES inventar (inventar_id)
);

CREATE TABLE besitzt (
    inventar_id INTEGER PRIMARY KEY REFERENCES inventar (inventar_id),
    account_id INTEGER NOT NULL REFERENCES account (account_id)
);