# SkinTradeDB

- Emircan Akyürek
- Kevin Stern

## Projektidee

In der CS:GO- bzw. CS:GO-2-Community haben Benutzer grosse Freude daran, die virtuellen Skins zu gewinnen oder zu kaufen. Der Preis für einen Skin kann bis zu einer Million Dollar hochgehen. Die vorliegende App wurde entwickelt, um den Benutzerinnen und Benutzern zu ermöglichen, ausserhalb des Steam Marketplace mit diesen Skins zu handeln.

## ER Modell

Account (Benutzerkonto auf dem Marktplatz):
1. **`account_id`** (PK)
2. **`benutzername`** (eindeutig)
3. **`passwort`** (ohne Verschlüsselung, da nur ein Demoprojekt und keine Möglichkeit zur Passwort-Zurücksetzung)
4. **`email`** (eindeutig)
5. **`kontostand`** (darf nicht negativ sein)

Skins (Vorlage eines Skins, unabhängig vom Besitzer):
1. **`skin_id`** (PK)
2. **`name`**
3. **`min_float`** (kleinster möglicher Float-Wert)
4. **`max_float`** (grösster möglicher Float-Wert, `min_float <= max_float`)
5. **`stattrak`** (ob es den Skin als StatTrak gibt)
6. **`souvenir`** (ob es den Skin als Souvenir gibt)
7. **`bild_url`**

Seltenheit (Seltenheitsstufe eines Skins, z. B. „Covert“):

Da CS:GO eine feste Anzahl Seltenheitsstufen vorgibt, enthält die Tabelle nur 7 Einträge.
1. **`seltenheit_id`** (PK)
2. **`name`**
3. **`farbe`** (Hex-Farbcode der Stufe, z. B. `#eb4b4b`)


Waffe (Waffe, für die ein Skin gemacht ist):
1. **`waffe_id`** (PK)
2. **`name`**
3. **`kategorie`** (z. B. Rifles, Pistols, Knives)

Inventar (konkretes Exemplar eines Skins):
1. **`inventar_id`** (PK)
2. **`skin_id`**
3. **`float_value`** (Abnutzung des Exemplars, zwischen 0 und 1)
4. **`is_stattrak`**
5. **`is_souvenir`**

Angebote (Verkaufsangebot für ein Inventar-Exemplar):
1. **`angebot_id`** (PK)
2. **`preis`** (muss grösser als 0 sein)
3. **`status`** (`aktiv`, `verkauft` oder `storniert`)
4. **`erstellt_am`**
5. **`verkauft_am`** (nur gesetzt, wenn das Angebot verkauft wurde)

### Beziehungstypen und Kardinalitäten

gehört zu (Skin – Waffe), **m : 1**
1. **`skin_id`** (PK, FK → Skins)
2. **`waffe_id`** (FK → Waffe)

hat (Skin – Seltenheit), **m : 1**
1. **`skin_id`** (PK, FK → Skins)
2. **`seltenheit_id`** (FK → Seltenheit)

ist Exemplar von (Inventar – Skin), **m : 1**
1. **`inventar_id`** (PK, FK → Inventar)
2. **`skin_id`** (FK → Skins)

besitzt (Inventar – Account), **m : 1**
1. **`inventar_id`** (PK, FK → Inventar)
2. **`account_id`** (FK → Account)

wird verkauft (Angebot – Inventar), **m : 1**
1. **`angebot_id`** (PK, FK → Angebote)
2. **`inventar_id`** (FK → Inventar)

verkauft (Angebot – Account als Verkäufer), **m : 1**
1. **`angebot_id`** (PK, FK → Angebote)
2. **`verkaeufer_id`** (FK → Account)

kauft (Angebot – Account als Käufer), **m : 1**
1. **`angebot_id`** (PK, FK → Angebote)
2. **`kaeufer_id`** (FK → Account)

### ER-Diagramm

![ER-Design Mini Projekt](er-design.png "ER-Design Mini Projekt")

## Datenquelle

Die Skin-Daten stammen aus der inoffiziellen, frei verfügbaren
[CSGO-API von ByMykel](https://github.com/ByMykel/CSGO-API).

Endpoint: `https://raw.githubusercontent.com/ByMykel/CSGO-API/main/public/api/en/skins.json`

## Beschreibung der Streamlit-App

Wichtig sind folgende zwei Punkte:

### 1. Eingabeformular

Auf der Profilseite können eingeloggte Benutzer ein Angebot für einen eigenen Skin erstellen.

Erfasst werden:
- **Inventar-ID**
- **Verkaufspreis**

Vor dem Speichern prüft die App den Besitz über `besitzt`. In einer Transaktion werden erstellt:
- Angebot in `angebote` (Status `aktiv`, Erstelldatum = heute)
- Verknüpfung in `wird_verkauft`
- Verknüpfung in `verkauft`

Auf dem Marktplatz gibt es ein Kaufformular: Kauf über Angebots-ID. Dabei wird das Guthaben übertragen, der Käufer in `kauft` eingetragen, der Status auf `verkauft` gesetzt und der Besitz in `besitzt` auf den Käufer umgeschrieben.

### 2. Datenanzeige

Auf dem Marktplatz werden alle aktiven Angebote als Tabelle angezeigt mit:
- Vorschaubild, Skin-Name, Waffe, Waffenkategorie
- Seltenheit
- Preis
- Float-Wert, StatTrak- und Souvenir-Status

Die Abfrage verbindet `angebote` über `wird_verkauft`, `ist_exemplar_von`, `gehoert_zu` und `hat` mit `inventar`, `skin`, `waffe` und `seltenheit`.

Auf der Profilseite werden die eigenen Kontodaten und alle besessenen Skins angezeigt.

## Ausführen der App

**Wichtig:** Testet dass folgende Schritte funktionieren:

1. `pip install -r requirements.txt`
2. `python setup_db.py`
3. `streamlit run streamlit_app.py`
