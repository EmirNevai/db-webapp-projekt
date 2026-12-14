import streamlit as st
from sqlalchemy import text
from sqlalchemy.exc import IntegrityError

if st.session_state.logged_in:
    conn = st.connection("postgresql", type="sql")

    if "success_message" in st.session_state:
        st.success(st.session_state.pop("success_message"))

    st.header("Mein Profil:")
    profil_df = conn.query(
        "SELECT * FROM account WHERE benutzername = :u;",
        params={"u": st.session_state.benutzername},
        ttl=0,
    )
    st.dataframe(profil_df, hide_index=True)

    st.header("Meine Skins:")
    meine_skins_df = conn.query(
        """SELECT s.bild_url, i.inventar_id, s.skin_id, s.name AS skin_name, w.name AS waffe, w.kategorie,
        s2.name AS seltenheit, s2.farbe, i.float_value, i.is_stattrak, i.is_souvenir
        FROM besitzt AS b
        JOIN inventar AS i ON i.inventar_id = b.inventar_id
        JOIN ist_exemplar_von AS iev ON iev.inventar_id = i.inventar_id
        JOIN skin AS s ON s.skin_id = iev.skin_id
        JOIN gehoert_zu AS g ON g.skin_id = s.skin_id
        JOIN waffe AS w ON w.waffe_id = g.waffe_id
        JOIN hat AS h ON h.skin_id = s.skin_id
        JOIN seltenheit AS s2 ON s2.seltenheit_id = h.seltenheit_id
        JOIN account AS a ON a.account_id = b.account_id
        WHERE a.benutzername = :u;""",
        params={"u": st.session_state.benutzername},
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
        inventar_id = st.text_input("Inventar ID eingeben")
        preis = st.text_input("Verkaufspreis eingeben")

        submitted = st.form_submit_button("Angebot veröffentlichen")

        if submitted:
            inventar_ids = conn.query(
                "SELECT w.inventar_id FROM wird_verkauft w JOIN angebote a ON a.angebot_id = w.angebot_id WHERE a.status = 'aktiv'",
                ttl=0,
            )
            inventar_ids_list = inventar_ids["inventar_id"].tolist()
            if not inventar_id.isdigit() or int(inventar_id) not in inventar_ids_list:
                if not (inventar_id and preis):
                    st.error("Bitte füllen Sie alle Felder aus.")
                else:
                    try:
                        with conn.session as s:
                            besitzer = s.execute(
                                text("""
                                    SELECT 1 FROM besitzt b
                                    JOIN account a ON a.account_id = b.account_id
                                    WHERE b.inventar_id = :inv AND a.benutzername = :user
                                """),
                                {"inv": int(inventar_id), "user": benutzername},
                            ).fetchone()
                            if besitzer is None:
                                raise ValueError("Dieser Skin gehört dir nicht.")
                            if float(preis) <= 0:
                                raise ValueError("Der Preis muss grösser als 0 sein.")
                            angebot_id = s.execute(
                                text(
                                    "INSERT INTO angebote (preis, status) VALUES (:p, 'aktiv') RETURNING angebot_id"
                                ),
                                {"p": float(preis)},
                            ).scalar_one()
                            s.execute(
                                text(
                                    "INSERT INTO wird_verkauft (angebot_id, inventar_id) VALUES (:a, :i)"
                                ),
                                {"a": angebot_id, "i": int(inventar_id)},
                            )
                            s.execute(
                                text(
                                    """INSERT INTO verkauft (angebot_id, verkaeufer_id)
                                        SELECT :a, account_id FROM account WHERE benutzername = :u"""
                                ),
                                {"a": angebot_id, "u": benutzername},
                            )
                            s.commit()
                    except ValueError as e:
                        st.error(f"Ungültige Eingabe: {e}")
                    except IntegrityError:
                        st.error("Dieser Skin wird bereits angeboten.")
                    except Exception as e:
                        st.error(f"Fehler beim Speichern: {e}")
                    else:
                        st.session_state["success_message"] = (
                            "Das Angebot wurde erstellt."
                        )
                        st.rerun()
            else:
                st.error("Der Skin wird bereits angeboten.")
