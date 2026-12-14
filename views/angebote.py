import streamlit as st
from sqlalchemy import text
from sqlalchemy.exc import IntegrityError

conn = st.connection("postgresql", type="sql")

if "success_message" in st.session_state:
    st.success(st.session_state.pop("success_message"))

st.header("Erhältliche angebote")
angebote_df = conn.query(
    """SELECT a.angebot_id, s.bild_url, s.name, a.preis, s2.name AS seltenheit,
i.float_value, i.is_stattrak, i.is_souvenir, w.name AS waffenname, w.kategorie
FROM angebote AS a
JOIN wird_verkauft AS wv ON wv.angebot_id = a.angebot_id
JOIN inventar AS i ON i.inventar_id = wv.inventar_id
JOIN ist_exemplar_von AS iev ON iev.inventar_id = i.inventar_id
JOIN skin AS s ON s.skin_id = iev.skin_id
JOIN hat AS h ON h.skin_id = s.skin_id
JOIN seltenheit AS s2 ON s2.seltenheit_id = h.seltenheit_id
JOIN gehoert_zu AS g ON g.skin_id = s.skin_id
JOIN waffe AS w ON w.waffe_id = g.waffe_id
WHERE a.status = 'aktiv';""",
    ttl=0,
)
st.dataframe(
    angebote_df,
    column_config={"bild_url": st.column_config.ImageColumn("Preview Image")},
    hide_index=True,
)

st.header("Angebot kaufen")
with st.form("Angebot kaufen"):
    benutzername = st.session_state.benutzername
    angebot_id = st.number_input("Angebot ID eingeben", min_value=1, step=1)

    submitted = st.form_submit_button("Kaufen")

    if submitted:
        try:
            with conn.session as s:
                # Angebot prüfen
                angebot = s.execute(
                    text("""
                        SELECT a.preis, v.verkaeufer_id
                        FROM angebote a
                        JOIN verkauft v ON v.angebot_id = a.angebot_id
                        WHERE a.angebot_id = :p1 AND a.status = 'aktiv'
                    """),
                    {"p1": int(angebot_id)},
                ).fetchone()
                if angebot is None:
                    raise ValueError(
                        "Angebot existiert nicht oder ist nicht mehr aktiv."
                    )
                preis, verkaeufer_id = angebot

                kaeufer = s.execute(
                    text(
                        "SELECT account_id, kontostand FROM account WHERE benutzername = :p1"
                    ),
                    {"p1": benutzername},
                ).fetchone()
                if kaeufer is None:
                    raise ValueError("Benutzer nicht gefunden.")
                kaeufer_id, kontostand = kaeufer

                if kaeufer_id == verkaeufer_id:
                    raise ValueError("Du kannst dein eigenes Angebot nicht kaufen.")
                if kontostand is None or kontostand < preis:
                    raise ValueError("Nicht genug Guthaben.")

                # Geld überweisen
                s.execute(
                    text(
                        "UPDATE account SET kontostand = kontostand - :p1 WHERE account_id = :p2"
                    ),
                    {"p1": preis, "p2": kaeufer_id},
                )
                s.execute(
                    text(
                        "UPDATE account SET kontostand = COALESCE(kontostand, 0) + :p1 WHERE account_id = :p2"
                    ),
                    {"p1": preis, "p2": verkaeufer_id},
                )

                s.execute(
                    text(
                        "INSERT INTO kauft (angebot_id, kaeufer_id) VALUES (:p1, :p2)"
                    ),
                    {"p1": int(angebot_id), "p2": kaeufer_id},
                )
                s.execute(
                    text(
                        "UPDATE angebote SET status = 'verkauft', verkauft_am = CURRENT_DATE WHERE angebot_id = :p1"
                    ),
                    {"p1": int(angebot_id)},
                )
                s.execute(
                    text("""
                        UPDATE besitzt b
                        SET account_id = :p1
                        FROM wird_verkauft w
                        WHERE w.angebot_id = :p2
                        AND b.inventar_id = w.inventar_id
                    """),
                    {"p1": kaeufer_id, "p2": int(angebot_id)},
                )

                s.execute(text("DELETE FROM wird_verkauft WHERE angebot_id = :p1"), {"p1": int(angebot_id)},)

                s.commit()
        except ValueError as e:
            st.error(str(e))
        except IntegrityError:
            st.error("Das Angebot wurde bereits gekauft.")
        except Exception as e:
            st.error(f"Fehler beim Kauf: {e}")
        else:
            st.session_state["success_message"] = "Kauf erfolgreich."
            st.rerun()
