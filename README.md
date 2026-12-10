# [Project Name]

- Emircan Akyürek
- Kevin Stern

## Projektidee

- In der Kultur von CS:GO bzw. CS:GO 2 haben Benutzer grosse Freude, die virtuellen Skins zu gewinnen  oder zu kaufen. Der Preis für einen Skin kann bis zu einer Million Dollar hochgehen. Die vorliegende App wurde entwickelt, um den Benutzerinnen und Benutzern zu ermöglichen, ausserhalb des Steam Marketplace mit diesen Skins zu handeln.

## ER Modell

Account:
1. **`account_id`**
2. **`benutzername`**
3. **`passwort`**
4. **`email`**
5. **`kontostand`**

Skins:
> **TODO:** Hier kommen noch die entsprechenden Attributen dazu.

Inventar:
1. **`inventar_id`**
2. **`account_id`**
3. **`skin_id`**
4. **`float_value`**
5. **`is_stattrak`**
6. **`is_souvenir`**

Angebote:
1. **`angebot_id`**
2. **`inventar_id`**
3. **`kaeufer_id`**
4. **`verkaeufer_id`**
5. **`preis`**
6. **`status`**
7. **`erstellt_am`**
8. **`verkauft_am`**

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
