import streamlit as st
from sqlalchemy import text
from sqlalchemy.exc import IntegrityError

if st.session_state.logged_in:
    conn = st.connection("postgresql", type="sql")

    st.header("Mein Profil:")
    profil_df = conn.query(
        f"""SELECT * FROM account WHERE benutzername = '{st.session_state.benutzername}';""",
        ttl=0,
    )
    st.dataframe(profil_df, hide_index=True)

    st.header("Meine Skins:")
    meine_skins_df = conn.query(
        f"""SELECT s.bild_url, i.inventar_id, i.skin_id, s.name AS skin_name, w.name AS waffe, w.kategorie,
s2.name AS seltenheit, s2.farbe, i.float_value, i.is_stattrak, i.is_souvenir
FROM besitzt AS b
JOIN inventar AS i ON i.inventar_id = b.inventar_id AND i.skin_id = b.skin_id
JOIN skin AS s ON s.skin_id = b.skin_id
JOIN waffe AS w ON w.waffe_id = s.waffe_id
JOIN seltenheit AS s2 ON s2.seltenheit_id = s.seltenheit_id
JOIN account AS a ON a.account_id = b.account_id
WHERE a.benutzername = '{st.session_state.benutzername}';""",
        ttl=0,
    )
    st.dataframe(
        meine_skins_df,
        column_config={"bild_url": st.column_config.ImageColumn("Preview Image")},
        hide_index=True,
    )

    st.header("Angebot erstellen")
    with st.form("Angebot Erstellen"):
        benutzername = st.session_state.benutzername
        skin_id = st.text_input("Skin ID eingeben")
        inventar_id = st.text_input("Inventar ID eingeben")
        preis = st.text_input("Verkaufspreis eingeben")

        submitted = st.form_submit_button("Angebot veröffentlichen")

        if submitted:
            if benutzername and skin_id and inventar_id and preis:
                try:
                    with conn.session as s:
                        with conn.session as s:
                            angebot_id = s.execute(
                                text("""
                                    INSERT INTO angebote (preis, status)
                                    VALUES (:p1, :p2)
                                    RETURNING angebot_id
                                """),
                                {"p1": float(preis), "p2": "aktiv"},
                            ).scalar_one()

                            s.execute(
                                text("""
                                    INSERT INTO wird_verkauft (angebot_id, inventar_id, skin_id)
                                    VALUES (:p1, :p2, :p3)
                                """),
                                {"p1": angebot_id, "p2": inventar_id, "p3": skin_id},
                            )
                            s.commit()

                            s.execute(
                                text("""
                                        INSERT INTO verkauft (angebot_id, verkaeufer_id)
                                        SELECT :p1, account_id
                                        FROM account
                                        WHERE benutzername = :p2
                                    """),
                                {"p1": angebot_id, "p2": benutzername},
                            )

                            s.commit()
                except IntegrityError:
                    # e.g. a UNIQUE constraint is violated
                    st.error(f"Student number --- already exists")
                except Exception as e:
                    st.error(f"Error while saving: {e}")
                else:
                    st.session_state["success_message"] = f"Das Angebot wurde erstellt."
                    st.rerun()
            else:
                st.error("Bitte füllen Sie alle Felder aus.")
