import streamlit as st
from sqlalchemy import text
from sqlalchemy.exc import IntegrityError

st.title("CS:GO Marktplatz")

st.image(
    "image.png",
    width="stretch",
    alt="Banner"
)

with st.container(horizontal=True, wrap=True):
    with st.container(border=True):
        st.page_link("./pages/angebote.py", label="**Marktplatz**", width="stretch")
    with st.container(border=True):
        st.page_link("./pages/profil.py", label="**Profil**", width="stretch")
