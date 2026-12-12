# [Project Name]

- Emircan Akyürek
- Kevin Stern

## Projektidee

Im CS:GO- bzw. CS:GO-2-Community haben Benutzer grosse Freude, die virtuellen Skins zu gewinnen  oder zu kaufen. Der Preis für einen Skin kann bis zu einer Million Dollar hochgehen. Die vorliegende App wurde entwickelt, um den Benutzerinnen und Benutzern zu ermöglichen, ausserhalb des Steam Marketplace mit diesen Skins zu handeln.

## ER Modell

Account:
1. **`account_id`**
2. **`benutzername`**
3. **`passwort`**
4. **`email`**
5. **`kontostand`**

Skins:
1. **`skin_id`**
2. **`name`**
3. **`waffe_id`**
4. **`seltenheit_id`**
5. **`min_float`**
6. **`max_float`**
7. **`stattrak`**
8. **`souvenir`**
9. **`bild_url`**

Seltenheit:
1. **`seltenheit_id`**
2. **`name`**
3. **`farbe`**

Waffe:
1. **`waffe_id`**
2. **`name`**
3. **`kategorie`**

Inventar:
1. **`inventar_id`**
2. **`skin_id`**
3. **`float_value`**
4. **`is_stattrak`**
5. **`is_souvenir`**

Angebote:
1. **`angebot_id`**
2. **`preis`**
3. **`status`**
4. **`erstellt_am`**
5. **`verkauft_am`**

![ER-Design Mini Projekt](er-design.png "ER-Design Mini Projekt")

## Datenquelle

Die Skin-Daten stammen aus der inoffiziellen, frei verfügbaren
[CSGO-API von ByMykel](https://github.com/ByMykel/CSGO-API).

Endpoint: `https://raw.githubusercontent.com/ByMykel/CSGO-API/main/public/api/en/skins.json`

## Beschreibung der Streamlit-App

Wichtig sind folgende zwei Punkte:

### 1. Eingabeformular (was wird erfasst?)
Über ein Formular kann eine Benutzerin oder ein Benutzer ein neues Angebot für einen Skin aus dem eigenen Inventar erstellen.
### 2. Datenanzeige (welche Abfrage wird angezeigt?)
In der Hauptansicht werden alle offenen Angebote als Tabelle angezeigt.

## Auführen der App

**Wichtig:** Testet dass folgende Schritte funktionieren:

1. `pip install -r requirements.txt`
2. `python setup_db.py`
3. `streamlit run streamlit_app.py`
