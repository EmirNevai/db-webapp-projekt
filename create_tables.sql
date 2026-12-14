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
DROP TABLE IF EXISTS angebote;
DROP TABLE IF EXISTS inventar;
DROP TABLE IF EXISTS skin;
DROP TABLE IF EXISTS waffe;
DROP TABLE IF EXISTS seltenheit;
DROP TABLE IF EXISTS account;

-- ==========================================
-- CREATE Tables (in order of dependency)
-- ==========================================

CREATE TABLE account (
    account_id SERIAL PRIMARY KEY,
    benutzername VARCHAR(50) UNIQUE NOT NULL,
    passwort VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    kontostand NUMERIC(16, 2)
);

CREATE TABLE seltenheit (
    seltenheit_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    farbe CHAR(7)
);

CREATE TABLE waffe (
    waffe_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    kategorie VARCHAR(50)
);

CREATE TABLE skin (
    skin_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    waffe_id VARCHAR(50) REFERENCES waffe(waffe_id),
    seltenheit_id VARCHAR(50) REFERENCES seltenheit(seltenheit_id),
    min_float NUMERIC(6,5),
    max_float NUMERIC(6,5),
    stattrak BOOLEAN NOT NULL DEFAULT FALSE,
    souvenir BOOLEAN NOT NULL DEFAULT FALSE,
    bild_url TEXT
);

CREATE TABLE inventar (
    inventar_id SERIAL,
    skin_id VARCHAR(50) REFERENCES skin(skin_id),
    float_value NUMERIC(6,5),
    is_stattrak BOOLEAN, 
    is_souvenir BOOLEAN,
    PRIMARY KEY (inventar_id, skin_id)
);

CREATE TABLE angebote (
    angebot_id SERIAL PRIMARY KEY,
    preis NUMERIC(10,2) NOT NULL,
    status TEXT NOT NULL CHECK (status in ('aktiv', 'verkauft', 'storniert')),
    erstellt_am DATE DEFAULT CURRENT_DATE,
    verkauft_am DATE
);

CREATE TABLE verkauft (
    angebot_id INTEGER,
    verkaeufer_id INTEGER,
    CONSTRAINT pk_verkauft PRIMARY KEY (angebot_id),
    CONSTRAINT fk_verkauft FOREIGN KEY (angebot_id) REFERENCES angebote (angebot_id),
    CONSTRAINT fk_verkaeufer_id FOREIGN KEY (verkaeufer_id) REFERENCES account (account_id)
);

CREATE TABLE kauft (
    angebot_id INTEGER,
    kaeufer_id INTEGER,
    CONSTRAINT pk_kauft PRIMARY KEY (angebot_id),
    CONSTRAINT fk_kauft FOREIGN KEY (angebot_id) REFERENCES angebote (angebot_id),
    CONSTRAINT fk_kaeufer_id FOREIGN KEY (kaeufer_id) REFERENCES account (account_id)
);

CREATE TABLE wird_verkauft (
    angebot_id INTEGER,
    inventar_id INTEGER,
    skin_id VARCHAR(50),
    CONSTRAINT pk_wird_verkauft PRIMARY KEY (angebot_id),
    CONSTRAINT fk_wird_verkauft FOREIGN KEY (angebot_id) REFERENCES angebote (angebot_id),
    CONSTRAINT fk_inventar_skin_id FOREIGN KEY (inventar_id, skin_id) REFERENCES inventar (inventar_id, skin_id)
);

CREATE TABLE besitzt (
    inventar_id INTEGER,
    skin_id VARCHAR(50),
    account_id INTEGER,
    CONSTRAINT pk_besitzt PRIMARY KEY (inventar_id, skin_id),
    CONSTRAINT fk_besitzt FOREIGN KEY (inventar_id, skin_id) REFERENCES inventar (inventar_id, skin_id),
    CONSTRAINT fk_account_id FOREIGN KEY (account_id) REFERENCES account (account_id)
);