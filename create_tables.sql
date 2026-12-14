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

-- Skins (m) : Waffe (1)
CREATE TABLE gehoert_zu (
  skin_id VARCHAR(50),
  waffe_id VARCHAR(50),
  CONSTRAINT pk_gehoert_zu PRIMARY KEY (skin_id),
  CONSTRAINT fk_gehoert_zu_skin FOREIGN KEY (skin_id)
    REFERENCES skin (skin_id),
  CONSTRAINT fk_gehoert_zu_waffe FOREIGN KEY (waffe_id)
    REFERENCES waffe (waffe_id));

-- Skins (m) : Seltenheit (1)
CREATE TABLE hat (
  skin_id VARCHAR(50),
  seltenheit_id VARCHAR(50),
  CONSTRAINT pk_hat PRIMARY KEY (skin_id),
  CONSTRAINT fk_hat_skin FOREIGN KEY (skin_id)
    REFERENCES skin (skin_id),
  CONSTRAINT fk_hat_seltenheit FOREIGN KEY (seltenheit_id)
    REFERENCES seltenheit (seltenheit_id));

-- Inventar (m) : Skins (1)
CREATE TABLE ist_exemplar_von (
  inventar_id INTEGER,
  skin_id VARCHAR(50),
  CONSTRAINT pk_ist_exemplar_von PRIMARY KEY (inventar_id),
  CONSTRAINT fk_ist_exemplar_von_inventar FOREIGN KEY (inventar_id)
    REFERENCES inventar (inventar_id),
  CONSTRAINT fk_ist_exemplar_von_skin FOREIGN KEY (skin_id)
    REFERENCES skin (skin_id));

-- Angebote (m) : Account (1) – Verkäufer
CREATE TABLE verkauft (
  angebot_id INTEGER,
  verkaeufer_id INTEGER,
  CONSTRAINT pk_verkauft PRIMARY KEY (angebot_id),
  CONSTRAINT fk_verkauft_angebot FOREIGN KEY (angebot_id)
    REFERENCES angebote (angebot_id),
  CONSTRAINT fk_verkauft_verkaeufer FOREIGN KEY (verkaeufer_id)
    REFERENCES account (account_id));

-- Angebote (m) : Account (1) – Käufer
CREATE TABLE kauft (
  angebot_id INTEGER,
  kaeufer_id INTEGER,
  CONSTRAINT pk_kauft PRIMARY KEY (angebot_id),
  CONSTRAINT fk_kauft_angebot FOREIGN KEY (angebot_id)
    REFERENCES angebote (angebot_id),
  CONSTRAINT fk_kauft_kaeufer FOREIGN KEY (kaeufer_id)
    REFERENCES account (account_id));

-- Angebote (m) : Inventar (1)
CREATE TABLE wird_verkauft (
  angebot_id INTEGER,
  inventar_id INTEGER,
  CONSTRAINT pk_wird_verkauft PRIMARY KEY (angebot_id),
  CONSTRAINT fk_wird_verkauft_angebot FOREIGN KEY (angebot_id)
    REFERENCES angebote (angebot_id),
  CONSTRAINT fk_wird_verkauft_inventar FOREIGN KEY (inventar_id)
    REFERENCES inventar (inventar_id));

-- Inventar (m) : Account (1)
CREATE TABLE besitzt (
  inventar_id INTEGER,
  account_id INTEGER,
  CONSTRAINT pk_besitzt PRIMARY KEY (inventar_id),
  CONSTRAINT fk_besitzt_inventar FOREIGN KEY (inventar_id)
    REFERENCES inventar (inventar_id),
  CONSTRAINT fk_besitzt_account FOREIGN KEY (account_id)
    REFERENCES account (account_id));