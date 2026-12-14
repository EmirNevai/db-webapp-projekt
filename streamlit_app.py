import streamlit as st
from sqlalchemy import text
from sqlalchemy.exc import IntegrityError


def check_credentials(user, pw, connection):
    df = connection.query(
        "SELECT * FROM account WHERE benutzername = :u AND passwort = :p",
        params={"u": user, "p": pw},
        ttl=0,
    )
    return len(df) > 0


def main():
    conn = st.connection("postgresql", type="sql")

    if "logged_in" not in st.session_state:
        st.session_state.logged_in = False
        st.session_state.benutzername = None

    if not st.session_state.logged_in:
        user = st.text_input("Name")
        pw = st.text_input("Passwort", type="password")
        st.write("Test-Login:")
        st.write("Benutzername: test")
        st.write("Passwort: test")
        if st.button("Login"):
            if check_credentials(user, pw, conn):
                st.session_state.logged_in = True
                st.session_state.benutzername = user
                st.rerun()
            else:
                st.error("Falscher Benutzername oder falsches Passwort!")
        st.stop()

    main_page = st.Page("./views/main_page.py", title="Startseite")
    marktplatz_seite = st.Page("./views/angebote.py", title="Marktplatz")
    profil_seite = st.Page("./views/profil.py", title="Profilseite")

    pg = st.navigation([main_page, marktplatz_seite, profil_seite])
    pg.run()


if __name__ == "__main__":
    main()
