-- ==========================================
-- SQL DML Statements
-- ==========================================
-- Erstellt mit KI
-- Beispieldaten: Seltenheiten, Waffen, Skins, Accounts, Inventar, Angebote und Beziehungen

-- Seltenheiten
INSERT INTO seltenheit (seltenheit_id, name, farbe) VALUES
    ('rarity_ancient', 'Extraordinary', '#eb4b4b'),
    ('rarity_ancient_weapon', 'Covert', '#eb4b4b'),
    ('rarity_common_weapon', 'Consumer Grade', '#b0c3d9'),
    ('rarity_legendary_weapon', 'Classified', '#d32ce6'),
    ('rarity_mythical_weapon', 'Restricted', '#8847ff'),
    ('rarity_rare_weapon', 'Mil-Spec Grade', '#4b69ff'),
    ('rarity_uncommon_weapon', 'Industrial Grade', '#5e98d9');

-- Waffen
INSERT INTO waffe (waffe_id, name, kategorie) VALUES
    ('leather_handwraps', 'Hand Wraps', 'Gloves'),
    ('motorcycle_gloves', 'Moto Gloves', 'Gloves'),
    ('sfui_wpnhud_knife_falchion_advanced', 'Falchion Knife', 'Knives'),
    ('sfui_wpnhud_knife_gypsy_jackknife', 'Navaja Knife', 'Knives'),
    ('sfui_wpnhud_knife_kukri', 'Kukri Knife', 'Knives'),
    ('sfui_wpnhud_knife_skeleton', 'Skeleton Knife', 'Knives'),
    ('sfui_wpnhud_knifebayonet', 'Bayonet', 'Knives'),
    ('sfui_wpnhud_knifeflip', 'Flip Knife', 'Knives'),
    ('sfui_wpnhud_knifekaram', 'Karambit', 'Knives'),
    ('slick_gloves', 'Driver Gloves', 'Gloves'),
    ('specialist_gloves', 'Specialist Gloves', 'Gloves'),
    ('sporty_gloves', 'Sport Gloves', 'Gloves'),
    ('studded_bloodhound_gloves', 'Bloodhound Gloves', 'Gloves'),
    ('studded_brokenfang_gloves', 'Broken Fang Gloves', 'Gloves'),
    ('studded_hydra_gloves', 'Hydra Gloves', 'Gloves'),
    ('weapon_ak47', 'AK-47', 'Rifles'),
    ('weapon_aug', 'AUG', 'Rifles'),
    ('weapon_awp', 'AWP', 'Rifles'),
    ('weapon_bayonet', 'Bayonet', 'Knives'),
    ('weapon_bizon', 'PP-Bizon', 'SMGs'),
    ('weapon_cz75a', 'CZ75-Auto', 'Pistols'),
    ('weapon_deagle', 'Desert Eagle', 'Pistols'),
    ('weapon_elite', 'Dual Berettas', 'Pistols'),
    ('weapon_famas', 'FAMAS', 'Rifles'),
    ('weapon_fiveseven', 'Five-SeveN', 'Pistols'),
    ('weapon_g3sg1', 'G3SG1', 'Rifles'),
    ('weapon_galilar', 'Galil AR', 'Rifles'),
    ('weapon_glock', 'Glock-18', 'Pistols'),
    ('weapon_hkp2000', 'P2000', 'Pistols'),
    ('weapon_knife_butterfly', 'Butterfly Knife', 'Knives'),
    ('weapon_knife_canis', 'Survival Knife', 'Knives'),
    ('weapon_knife_cord', 'Paracord Knife', 'Knives'),
    ('weapon_knife_css', 'Classic Knife', 'Knives'),
    ('weapon_knife_falchion', 'Falchion Knife', 'Knives'),
    ('weapon_knife_flip', 'Flip Knife', 'Knives'),
    ('weapon_knife_gut', 'Gut Knife', 'Knives'),
    ('weapon_knife_gypsy_jackknife', 'Navaja Knife', 'Knives'),
    ('weapon_knife_karambit', 'Karambit', 'Knives'),
    ('weapon_knife_kukri', 'Kukri Knife', 'Knives'),
    ('weapon_knife_m9_bayonet', 'M9 Bayonet', 'Knives'),
    ('weapon_knife_outdoor', 'Nomad Knife', 'Knives'),
    ('weapon_knife_push', 'Shadow Daggers', 'Knives'),
    ('weapon_knife_skeleton', 'Skeleton Knife', 'Knives'),
    ('weapon_knife_stiletto', 'Stiletto Knife', 'Knives'),
    ('weapon_knife_survival_bowie', 'Bowie Knife', 'Knives'),
    ('weapon_knife_tactical', 'Huntsman Knife', 'Knives'),
    ('weapon_knife_ursus', 'Ursus Knife', 'Knives'),
    ('weapon_knife_widowmaker', 'Talon Knife', 'Knives'),
    ('weapon_m249', 'M249', 'Heavy'),
    ('weapon_m4a1', 'M4A4', 'Rifles'),
    ('weapon_m4a1_silencer', 'M4A1-S', 'Rifles'),
    ('weapon_mac10', 'MAC-10', 'SMGs'),
    ('weapon_mag7', 'MAG-7', 'Heavy'),
    ('weapon_mp5sd', 'MP5-SD', 'SMGs'),
    ('weapon_mp7', 'MP7', 'SMGs'),
    ('weapon_mp9', 'MP9', 'SMGs'),
    ('weapon_negev', 'Negev', 'Heavy'),
    ('weapon_nova', 'Nova', 'Heavy'),
    ('weapon_p250', 'P250', 'Pistols'),
    ('weapon_p90', 'P90', 'SMGs'),
    ('weapon_revolver', 'R8 Revolver', 'Pistols'),
    ('weapon_sawedoff', 'Sawed-Off', 'Heavy'),
    ('weapon_scar20', 'SCAR-20', 'Rifles'),
    ('weapon_sg556', 'SG 553', 'Rifles'),
    ('weapon_ssg08', 'SSG 08', 'Rifles'),
    ('weapon_taser', 'Zeus x27', 'Equipment'),
    ('weapon_tec9', 'Tec-9', 'Pistols'),
    ('weapon_ump45', 'UMP-45', 'SMGs'),
    ('weapon_usp_silencer', 'USP-S', 'Pistols'),
    ('weapon_xm1014', 'XM1014', 'Heavy');

-- Skins
INSERT INTO skin (skin_id, name, min_float, max_float, stattrak, souvenir, bild_url) VALUES
    ('skin-9197715f9f3f', 'AK-47 | Aphrodite', 0, 1, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiVI7PqRaa9SJPqaB2mvzedxuPUnGCi3wktzt2rRn92pdXuXbA4iDcdxQOIMsBK4k9S2Zeiw4lTdjdhNyTK-0H1wmrL4zA'),
    ('skin-24736fc09703', 'AK-47 | Black Laminate', 0.06, 0.8, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wipC0POlPPNhIf2sDHCvzedxuPUnGnzjlh51sTyAzomrICnEbQByWcciTOQIsBG_m9LiZOLh7wfdi91DnzK-0H1Z7oynag'),
    ('skin-ba052cf18c66', 'AK-47 | Bloodsport', 0, 0.45, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiVI0POlPPNSIvycAWOD0eFkpN5lRi67gVN15mmDw9egci_EPFAkDMQlTeZe4EXplNa0Yrvr5wbd345GyHioiC4b8G81tFuqg_k_'),
    ('skin-a92d1a70ebc1', 'AK-47 | Breakthrough', 0, 0.75, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wipC6s20baB-H_yaCW-Ej-olseI8Gyq1kBkh4GrVz4queXySPAd0XJEkQ7UMu0TrldaxYbzjsw3Ay9USrh0CgFA'),
    ('skin-2a8ebacc14e8', 'AK-47 | Cartel', 0, 0.75, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiNK0POlPPNSI_GBGmKc_uJ_t-l9ASuywktwtW3dwt79eX6fZlUiCJJ1RbUPtkW8w4LiZe_i4ATYjN8WmH7gznQeZkk4ehM'),
    ('skin-5fd3ee42a6c4', 'AK-47 | Case Hardened', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiNK0P2nZKFpH_yaCW-Ej7sk5bE8Sn-2lEpz4zndzoyvdHuUPwFzWZYiE7EK4Bi4k9TlY-y24FbAy9USGSiZd5Q'),
    ('skin-2599a8720f89', 'AK-47 | Fire Serpent', 0.06, 0.76, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiFO0PSneqF-JeKDC2mE_u995LZWTTuygxIYvzSCkpu3cnvFPQB2DpUkROFY4Rntw93lP7i241DbiI1BxSuviHlKunk_6-sHU71lpPMTRLyP4Q'),
    ('skin-37e8f87eff72', 'AK-47 | First Class', 0, 1, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiFO0PW8baFjH_yWD3OYxPxJseo9GBa_nBovp3PXmNmpdymUZwMnX8EhEeBbtBnrk4LjZLzi7wbe3opNmCn8iH8YvX5i_a9cBikeWj5H'),
    ('skin-1e9f98a04b79', 'AK-47 | Frontside Misty', 0.02, 0.87, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiFO0POlPPNSN_mdGmKC_v1mv_N9cCW6khUz_WvRm9r8JS-SaFMmWcN5ReMD4BDsltDkN-Prs1DfjN9Cn3r_jC4YvHl1o7FVgJsyBlQ'),
    ('skin-1f95db2031e4', 'AK-47 | Head Shot', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiFO0POlV6xoIfSsHW-f1dF-v-1mcCW6khUz_TzRnNigd3-SOg4lAsF1QOQN4xS4wdHnMu-0swaMjIxExSSoiyof6ih1o7FVGHIdVhw'),
    ('skin-96efe50cceb6', 'AK-47 | Leet Museo', 0, 0.65, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiVI0POlPPNSIfKAGnWRwvpJvOhuRz39xEly6jmHmdiqeS6UawMmCsBzFrRb4BLtx9DgPr635A3Xj45GySj5jzQJsHjwtGRbjQ'),
    ('skin-74e670c4b279', 'AK-47 | Neon Rider', 0, 0.8, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiFO0POlV6poL_6sHG6UxPxJvOhuRz39xkQhsTnVzoygdy7Ea1UoCZQkRe9bs0brl9TvN-m0tVHYjY5CyS35jjQJsHhk4o5zcA'),
    ('skin-81d44fd69bbd', 'AK-47 | Olive Polycam', 0, 0.5, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wipP0OKhZL1SI_GeAViRyrohj-1gSCGn201-4G7dyo2oeXORaAIpCcFwTeEK4ELskNa0NeKxtVTXiItDySms3XxXrnE8JD9gyYo'),
    ('skin-2faa35fd1c44', 'AK-47 | Panthera onca', 0, 1, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiFO0POlV65sJ-WSHFicyOl-pK9sSS-2wEV25z_Qw4mqcn3EOgclCpJ3TbRctELtm9HmNLix4wHc3o5H02yg2Q50xEQx'),
    ('skin-45686ca4a063', 'AK-47 | Phantom Disruptor', 0, 0.65, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiFO0POlJfA6H-CbD2mEzuNJtOh6XTyjgRI1jDGMnYftb3qTbQMpCZVxF-8Ku0Xtw4XkYu2xtQSL3d5FxSz-3H5Ovy895epRA6E7uvqAsbzZtpo'),
    ('skin-af287037575b', 'AK-47 | Predator', 0.06, 0.8, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wjFL0OirarZsI_GeMWuZxuZi_uMwF3i3xkh25W_VzNevICqTP1QoXpJ2E-MM40bpldXvY7yw4wXb3olbjXKpy8jW9Xo'),
    ('skin-9a7c16468868', 'AK-47 | Uncharted', 0, 0.75, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiFO0POlPPNSIeqHC2SvzedxuPUnFnCwwBl_5D_Syon8dnyUaQUlD5oiQ7ECuxW7l920ZL-w4AfX2IlByTK-0H0PRM7cOA'),
    ('skin-ee1ab67b6434', 'AK-47 | Wasteland Rebel', 0.05, 0.7, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiFO0Oa8YaZ4NPWsD2zEltF6ueZhW2fgkEh35m3cmIusIn6TbwMpWJJxReMKtBHsw4HhM7nh4gTc3YJCxXr2kGoXudZyw1tq'),
    ('skin-e027a11f0d46', 'AK-47 | Wintergreen', 0, 0.75, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wjFU6s2jbbBsLPyaDViX0-tzvt47cCW6khUz_W-Ay96seSrBaQcnDJRyTbMDuxTsw9bmNLy0sQPb34JNyn_-jS9N6n51o7FVK4Nkj6A'),
    ('skin-571dcb1f6c86', 'AUG | Bengal Tiger', 0.06, 0.8, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwi5Hf9Ttk-_upbbZSLPmUBnPeme1z5LU7F3_gxk9xtj6Em4yveCrDOgIiW5cjRrIL5hnuk9TkM-rr5hue1dxoTofnTA'),
    ('skin-0e56be318449', 'AUG | Eye of Zapems', 0, 0.85, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwi5Hf_jdk4OSrerRsM-OsCXWRx9F3peZWQyC0nQlp6m7WyNescHuQOlIiXMd3F7UMtxfuwdSxMunh5waMjdhAzSutj3hBvTErvbhjFS7Ncw'),
    ('skin-25d91e72e4d5', 'AUG | Hot Rod', 0, 0.08, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwi5Hf_Cxk_feqV6hkJ_iHQDCVkuxz5bY_H3znlhtz5jzTztigeXLBbwRyD8ckTOZbt0G8wNOyZuL8p1uJa1KD__k'),
    ('skin-8c086e8406f0', 'AUG | Lapis Lazuli', 0, 1, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwi5Hf_Ddc0P6veK1-H_ySFHKcyNF6ueZhW2frwkUi426Dw9asIHuSbQZxA5VyQ-MPsxjtkNexMOnk4QCL2YxByCn5kGoXuRkVR5wo'),
    ('skin-0ddb388d79ff', 'AUG | Navy Murano', 0, 1, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwi5Hf9Ttk4ue8aapiH_KfG2KvzedxuPUnF3rgl0R-5DjXn4z7Ii_GbQEhC5VzQrNZuxW5l9ayY77g4gDa2tgWmzK-0H0vbAfLTQ'),
    ('skin-93c8fbff4fb5', 'AUG | Radiation Hazard', 0, 0.55, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwi5Hf7jJk4eelbbd5MvmDC1if0-94t-RWTjy0qhEutDWR1N__dX2WOlIoX8N4QOYDu0K6kILuM-m05ASP3YJFz3r3jy0buio_4uYcEf1yDazvhM4'),
    ('skin-54693187ad0f', 'AUG | Spalted Wood', 0, 0.48, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwi5Hf9Ttk6-C3V7NiL_SsAm6Xyfo44-JsFiy3wBkl6miBmNz9IHrEbAZxDZciEO8Kuxbtm93gP-Lgtlbe35UFk3vZ4ja9kg'),
    ('skin-b4a128e52d9e', 'AUG | Wings', 0, 0.14, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwi5Hf9Ttk6fevfKxoMuOsD3KX_uJ_t-l9AX7qzE5_sGmEw9uoJCrBOgMoDsN2ReMI4EPrm4fvY-m04ASPgt8Uz3_gznQePzx-iqc'),
    ('skin-e668bc5f90c6', 'AWP | BOOM', 0.06, 0.28, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf9Ttk7f6vZZt-Kf2DAmKvzedxuPUnTX7mkxhy62iDzYqhdiqXbw4oWZEkE-IDsRa9lIXlMejktFOMi49MmDK-0H2AgUnw_w'),
    ('skin-6c02d562ff70', 'AWP | Desert Hydra', 0, 0.6, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf-jFk7uW-V6x0JOKSMWuZxuZi_uA7Syu2w0Ry4mqGzYypeH3DaAEnCpt0FuAK4RjrkoDgMb7mtFfcit5bjXKpX4RFZcA'),
    ('skin-d42f9ca97ef6', 'AWP | Duality', 0, 0.8, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf-jFk7uW-V6hkLfKcMXSewOVzj-1gSCGn20p_62-HnN7_cH-XblQjDZYhR-FZsETqmoXjYry2s1DX3d5AyyT62ipXrnE8bpg5yZk'),
    ('skin-278adf18c50e', 'AWP | Graphite', 0, 0.12, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf_C9k7OC7ZbRhJc-RHGaGztF6ueZhW2e2k0l2sW_WzN7_cS6SbgV1CsF3TOEI4EOwloGzNLzg5g3fiIpHxC78kGoXuTqeOjwH'),
    ('skin-f787cc672771', 'AWP | Hyper Beast', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf_jdk7uW-V6x0MPWBMWWVwP1ij-1gSCGn20pxtm_WzNuoeHKeaFAnCZUiTe5bt0HqxofmZOrm5Q2IjoMQzS_5iShXrnE8NzWs__c'),
    ('skin-42c6a7e245d3', 'AWP | LongDog', 0, 1, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf_DVL0P6hZqNpL_esAm6Xyfo44rNtFi_kxhx-4WvWnImoJ3mTblJzDJFzR-QP4EK4m9XjZbvk7lCLiZUFk3u2JoT1UA'),
    ('skin-8af685c49feb', 'AWP | Medusa', 0, 1, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf_jdk4veqfbdsH_GEHlicyOl-pK85TC23wk12tWSGnNr6JXqRPVUnA5J5RLIKshS-l4HuYbji7lfajdgU02yg2bOcOBD3'),
    ('skin-7b1ef066823d', 'AWP | Neo-Noir', 0, 0.5, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf_jdk7uW-V6poL_6cB3WvzedxuPUnHirrxR4l423SyI39I3KXPwdxWZclQeNZ5EXskYfnNeyw71OMi9lNzDK-0H3r66pOTw'),
    ('skin-ec9d6cd13e48', 'AWP | Pit Viper', 0.08, 0.5, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf9Ttk_PyvY6F-K_mdMWuZxuZi_rQ_GS3mxRwk4jvTyNv6eC-RPQV1W5AlTOZb4xLtw9fuNriw51Hd3otbjXKp4cSTTIs'),
    ('skin-66197377b028', 'AWP | Queen''s Gambit', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf_DVL0OO7baFjM8-UD2qSyPpJvOhuRz39kUpw42zWntiteSiVaQYhCJJzEeIOukSwl4XmPrmw4VHXjtpExC_33zQJsHjNnJgjQA'),
    ('skin-be9ae71d9e43', 'AWP | Sun in Leo', 0, 0.5, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf9Ttk9f2qYaVucs-fB2CY1aAnteVqHCzgkRsh4TnXyY2vIH-QaVcpA5F3TOdct0S_wNO0Zri05wbXlcsbmn9hB4gb'),
    ('skin-0e1e6b491759', 'CZ75-Auto | Army Sheen', 0, 0.3, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLyhMG1_B1a4s2veql0H-ObB2mV_uJ_t-l9ASrgl0lzsWSDytatICnDaVQmWZt3Q-MJsxS4m4DgYuuz7w2L3ogRyivgznQeVdjncD8'),
    ('skin-eb5c3a076134', 'CZ75-Auto | Chalice', 0, 0.1, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLyhMG1_B1a4s28Z71sLM-fB2CY1aBzsrQ5HnyyzBh25jzcyI3_dyqXaFcmC8ByReBZuxi-lYXlMei05FSPlcsbmsOlfuvI'),
    ('skin-56333a38bf41', 'CZ75-Auto | Honey Paisley', 0, 0.6, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLyhMG1_B1T9veReKVkM_yWF1iUxP13pN5lRi67gVN2tW3Sntuvd3OROFUoXsB2Q-9Zs0Hqlta0Pujr7waIiYJAxS-sjy0c8G81tBzzAWSY'),
    ('skin-6dbbf1e46f10', 'CZ75-Auto | Midnight Palm', 0, 0.5, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLyhMG1_B1I_82-aahgH_6aCW-E_uJ_t-l9ASiwl0lw5z_Unt_9IHqRbwV1X5QmFuJZtxi-l9HuML7htgGN3t1NzSjgznQe0h5WimA'),
    ('skin-a7feff53ac53', 'CZ75-Auto | The Fuschia Is Now', 0, 0.4, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLyhMG1_B1a4s2ofbduKPmSMWuZxuZi_uM-Sn_hlhgi4D_RnImrJC3COFIoApB3FLUP4RS9mtSzYu_r7wHZjopbjXKpFZZFzGk'),
    ('skin-5fc8e75d4fa5', 'CZ75-Auto | Tuxedo', 0, 0.8, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLyhMG1_B1I4M2heqdsH_yaCW-Ej7lz6Oc9GXC3zEwh4D_VzY36eHvDaQYkXJV3FLMJtEG_kNHiZLmxtAPAy9USE1srPao'),
    ('skin-d1f0620f06f3', 'CZ75-Auto | Xiangliu', 0, 0.56, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLyhMG1_B1c_M2tcpt-LvGYC3Sv0ftkoO1scCW6khUz_WTcw9r7JH7BOgApApojQuBb5kO5lNO1ZO_h4VaM2o5Gm36s3HgbvH51o7FVgkdxNDg'),
    ('skin-e33988dc3569', 'CZ75-Auto | Yellow Jacket', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLyhMG1_B1Y-s2tcvM4Ic-QBmaD1edstfNWQyC0nQlptjjRn9z8cHjBbgB2WccmFOAPukbux9zlP77nsQXf3YxFzSX9iy9AvDErvbgg0Q8tFg'),
    ('skin-48039a85c871', 'Desert Eagle | Calligraffiti', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk6_evb6hoH_OSAmuZxvx3tudWQyC0nQlp52rQmNv_IC7DaFR0ApB4QbMKs0W8k9zuPr6xtAGMjoITmymohyMa6jErvbhrxmEjWA'),
    ('skin-3efd2f4af3ac', 'Desert Eagle | Emerald Jörmungandr', 0, 0.5, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk7v-RYqt_Lc-UHGKVz9F6ueZhW2fqzB51sGiGzNqrJXqWbAYmCpJ0RuYDshm_xNPmZuy07wDY3YwXni6okGoXuekvMmaE'),
    ('skin-4d9b6a2f7a10', 'Desert Eagle | Fennec Fox', 0, 0.8, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk6OGRbKFsJ_yWMWGVz-Bzs95lRi67gVN14GvRyt77cnKfagRyXsMiTeUNtRO5kYWyYr7i4lfZgoIUzX722CpO8G81tMpbNfMB'),
    ('skin-6730ed01353f', 'Desert Eagle | Heirloom', 0, 0.8, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk7uORbapqMvGFC2Ovxet3t-1scCW6khUz_W3czNegeXueO1N2WZIkE-RY4EGxlNSxZLnn5gfai4oTniSoiStA6y91o7FVItTkIhw'),
    ('skin-3b1a5d288858', 'Desert Eagle | Meteorite', 0, 0.18, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk7v-Ra7Z0M-SSAmuZ2-tyj-VoXSKMmRQguynLyN-qIH3Daw4mCZR3EeBbsUO-l4a2Prvm7gzWg4MXnymq2H8Yui9usfFCD_RyA7Mmlw'),
    ('skin-369bc4160c35', 'Desert Eagle | Midnight Storm', 0, 0.75, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk7v-Re6FsM-ScHGqvzedxuPUnGXC3kR904myGyd79eXmUZwYlDsNyQe4JtkWxx9LgYuPrsVaNg99HzDK-0H3GwZY3mA'),
    ('skin-75138a0c07b3', 'Desert Eagle | Naga', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk7uORbKFsJ_yWMWmRxu9JvOhuRz39zEx06jjWm4n8Ii6WPFQhA5YjE7MJskPrwdTuZb7htlHbg9oTzCn2hjQJsHhQd9ynBw'),
    ('skin-d13cfff64bcd', 'Desert Eagle | Pilot', 0, 1, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk7uOReK1hL-SsCmKRxuJzj-1gSCGn2x8jtWncyIupJH2TPwYlCJZyF-Rct0XplNfiYuy2tAeIiItEz36ointXrnE8Ks-4_Fs'),
    ('skin-be36aa1159cb', 'Desert Eagle | Sputnik', 0, 0.5, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk_OKRe7RsI_WBD2SV_ux6peRWQyC0nQlp5W6Hydz_In7CPQMjWcYmQrZZ5xLumtCxZrnhsQ2I3dkTmCz5jyoaujErvbhRuDcF4A'),
    ('skin-544a3d0462c1', 'Desert Eagle | Starcade', 0, 0.75, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk7OeRb6hkNOSWHFiUxO9xvORWQyC0nQlpsD_SnN79JX2WbQ8pXMNwRO5ZsRK8lt21Nb7r4wPXgtgWmCz7hylJ6jErvbgNUrm8Kg'),
    ('skin-dff5f10fed23', 'Desert Eagle | Sunset Storm 弐', 0, 0.75, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk7v-Re6FsM-ScHGqv0uZ5uu5WQyC0nQlp4DiDyov6JH7FZgAmX5N5F-RZ5hntw9HlNuPkswLa2d1NzCv63S0cvTErvbieIVxaew'),
    ('skin-708b065ba04a', 'Desert Eagle | Tilted', 0, 0.75, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk7OeRZ7JoMuCSHXSvwP9jsd5tSii0mRgYvzSCkpu3cH-UOgV2D8RyQrMKsRW-mtWyPunr4VeNjIhMmX6ojigY7y9v5ehUA71lpPMO4MWI5A'),
    ('skin-612659d976ea', 'Desert Eagle | Urban Rubble', 0, 0.5, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk5-uRfqV_KfOSA2iv1Px0se9WQyC0nQlp52nWmduhIn-QaQIpX5RyF-ZY5BS4l9TjZOPmsleN34wWnir73yJI7zErvbj27zddPg'),
    ('skin-94f44ac08438', 'Dual Berettas | Angel Eyes', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1f-vOiV6FhKeSWMWWZw-J_s-BlcCi9khgrjDGMnYftb32WZlN1W8B5R7UN50brwYDlPrm3s1CPjYoXmCn3hnlJuCpi574EAqA7uvqAcmHsw_M'),
    ('skin-ddc4aeda27ca', 'Dual Berettas | Anodized Navy', 0, 0.08, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1a4c2gabJ0H_yaCW-Ej7ci4blsTi_kwkki62yAnN6tcHLGZg4iAsF1FLULuhPuxtTiMOnn4gzAy9USUx32_HM'),
    ('skin-6f46742a68e4', 'Dual Berettas | Balance', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1c_M2qfaVhH_WfB3OV0tFkv_JscCW6khUz_W2Dyon_dimePA8lWJclQrMJthm-kYW2NbzrtQ3eioJCnyWo33wa7Hl1o7FV2r7YJY0'),
    ('skin-df294c189613', 'Dual Berettas | Cartel', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1a_s2qfaVhIvWBC3OEwP1Js-B7Wyy_qhEutDWR1I38I3yROgAmDZIjFuEJ50S6lNLvMuKx5lPbj9gRySz92HhKuiZp5ekcEf1yPnX3Fyc'),
    ('skin-87624ab1abed', 'Dual Berettas | Contractor', 0.06, 0.8, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1I4M2-ZadSLPmUBnPekb8g5LI8Hyi2l01z42Tdmdj9cXiRaA4jXJp4E7YJ4Ra8lILmP-7itBue1dzkV1WWjA'),
    ('skin-e019fef33708', 'Dual Berettas | Demolition', 0.26, 0.6, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1I4M26aapqJeKaAGKvzOtyufRkASrhkEV-sWXRy4qudH-XbAJ1WZF1E7EDt0G8k4e2M-_q5FOLi4NHzX7gznQeYfmGzpI'),
    ('skin-f6e2834cc427', 'Dual Berettas | Dezastre', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1c_M2qfaVhH_WfB3OV0tFytftoXD2hkCIrujqNjsH4c3qeOgR2XpJzFOcD4BK_m4HmN7mx5wGIjthDxHn23yhLv31u6u4HT-N7rWmjRO8T'),
    ('skin-2643362b3ca1', 'Dual Berettas | Elite 1.6', 0, 0.7, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1c_M2qfaVhH_WfB3OV0tF1vOB6XCCwqhEutDWR1Ir4JS2UbQRxW5J5QLICsxi8ld3mY7jq4AeKj99FzCSsiy1M5y9q6r0cEf1yqEZuIxI'),
    ('skin-5eadf3687ff5', 'Dual Berettas | Hemoglobin', 0, 0.2, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1a4s2he7dkJumsHGKU_uJ_t-l9ASjjxEgm4mWHzYuhdi-RPVByD5pxF-ULshS6xofjMrzgs1eIiIxHnnrgznQe0T5dj0k'),
    ('skin-8300a7de7ac6', 'Dual Berettas | Hydro Strike', 0, 0.801418, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1f-vOiV6FhKeSWMW-Jxfx5j_J9XSC4kCIrujqNjsGgeHrGa1B2W5t1Q7NetkOwk4C2Ybzq4FDWjI0TzS6viilLv3tp6rwLT-N7rWtjCU_P'),
    ('skin-21943029cea7', 'Dual Berettas | Moon in Libra', 0, 0.5, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1T9s20Z6BkIfPCMWuZxuZi_rFtFnC1zB9-tW_cz9z6dnvEbw4jD5MiRbMDs0Xqm9G1Ybvgs1bc3oJbjXKpy-pewO4'),
    ('skin-8ec2f49d34a9', 'Dual Berettas | Oil Change', 0, 0.5, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1I_82rZqNkLvWsCm6C1fdJvOhuRz39x0txtzuHn9j_cn6VbVMiCpJ4Q-MCuhDukYXnN-7q4wTbjIlGzij9jzQJsHgVbYzf3Q'),
    ('skin-f52c5b815155', 'Dual Berettas | Shred', 0, 0.5, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1I_82rZK15JeOsGW6e1etkj_NoRi22hyIrujqNjsGrJ3rGbQAgDsEhE-YJ5he7w9TgZOnrtgWI2oNNxCv6hixP7SZitrpRT-N7rUuDq4Qp'),
    ('skin-3cc5305a5141', 'FAMAS | Afterimage', 0.02, 0.4, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3n5vh7h1Y-s2seqtmJf6sHmaEydFwsexoXBa_nBovp3PQn46ucH_COwcoCMchTe4CshG7loG2NrmztFTajoIXyiitiCpLvSk6_a9cBkMHi1qM'),
    ('skin-f9f850e1e389', 'FAMAS | Byproduct', 0, 0.55, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3n5vh7h1T9veRbq1_JeecHGyv0e9is-lsXBa1lBAmoAKJk4jxNWWUaVN2DsB5Re4D4BLuxoDvP-PmsQffioJFnnqv3y1A7C9r5-tUUPd35OSJ2E5Oe0pX'),
    ('skin-5f1459fc89ae', 'FAMAS | Decommissioned', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3n5vh7h1Y-s2oaalsM8-dG2yV_vpzvvJgQCeMmRQguynLnouqJC-VbwciD5J3QORYshftkIXlPuzrtlCP2NlCySmvin9B7Xo_5_FCD_RaCEWnyQ'),
    ('skin-feb04bb1e0da', 'FAMAS | Half Sleeve', 0, 1, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3n5vh7h1c_M2paaloIuKWCliWwON3o95lRi67gVN35TyBy42pcS6ROAUkWJJ3FOMK50TswNzjPuPh71fYjYoWmX_33CtB8G81tAX5qatv'),
    ('skin-c93cab7179a8', 'FAMAS | Hexane', 0, 0.4, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3n5vh7h1T9s2sZLFoKPWLMWuZxuZi_udoFn-2wBh04GXXnIr6dS2RbwUnDZNxQ-8D50OwkdK1ZOzi41OPiI9bjXKpn0lbjaM'),
    ('skin-4d0cb66e0e31', 'FAMAS | Neural Net', 0, 0.6, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3n5vh7h1a4s2oaalsM8-XAXOD_uJ_t-l9AX_lzB8ltmXcnoqvInjEPQEoC5AjELRY4Rm_lIDmM7zlsQ2L3YsQxHngznQe8yNao04'),
    ('skin-c89faba1f03b', 'FAMAS | Night Borre', 0, 0.55, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3n5vh7h1I_82lZqt5M8-RAnKV_uJ_t-l9AXHrxEV-sT-Ez9j7eHuVPQQgXpIhEOQPtxa_wd3gZbnm4QHXi49FxCXgznQeEWoLaGo'),
    ('skin-eb2b0b6bcfd8', 'FAMAS | Palm', 0, 0.75, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3n5vh7h1I__2ReKVhLc-fB2CY1aB06LgwSX_qkx914G7UyI2hI3KfaQYhWMRzRbMMshS8wYLkZenk51bdlcsbmgtj5aMJ'),
    ('skin-4903c02b2512', 'Five-SeveN | Anodized Gunmetal', 0, 0.08, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3l4Dl7idN6vyRaapSJ-WdA2KEwOJJsvNoWSaMmRQguynLy9v_J3qTPAYmX8Z5F-YCskG5xtHgNe22sgTYjIIXmSX5jX5L6Ck-t_FCD_SvybkrEQ'),
    ('skin-f0c6c7583a15', 'Five-SeveN | Autumn Thicket', 0, 0.636986, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3l4Dl7idN6vyRe6tiH_KBD2mTyetlj-1gSCGn2xsl5Tvdm9itJy_DaFUoDJYhRuVZsBm9lobiNeiz71HcgoNGyHr4jypXrnE8g0nYtGk'),
    ('skin-31de22ad9746', 'Five-SeveN | Buddy', 0, 0.55, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3l4Dl7idN6vyRa7FSJvmFC3SV1-t4j-Z6SHCMmRQguynLw4r9IHiRbFdzA8FzELYL4xntw9e1Mu7q5laMjN5AzXiqinxI6iw_t_FCD_TZbg2oLg'),
    ('skin-133e4c36778f', 'Five-SeveN | Case Hardened', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3l4Dl7idN6vyRabVSL_mfC2OvzedxuPUnH3C1kRsi4jiAw4qtdXjCO1V2WcZxF-EO5xLsxtHmMeKw5g3fit4TnDK-0H1W4XC76Q'),
    ('skin-36008b7f9240', 'Five-SeveN | Contractor', 0.06, 0.8, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3l4Dl7idN6vyRe6tSMP2QMWuZxuZi_rRtTXjkxE115DjdmNn7ciieaVAkAsN4ELVc40Htx4fmPrng51DXj95bjXKpZ_EmD5Y'),
    ('skin-2e2b5cf9fae7', 'Five-SeveN | Fairy Tale', 0.02, 0.9, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3l4Dl7idN6vyRa7FSJvmFC1iDxPhzvt5tRiihjCIrujqNjsGtdi-UbVUgXJAlRrFfuxi-lNbuPr7ltA3cjtkRzyit2H8c7H1t4O9TT-N7rZbBTJfn'),
    ('skin-42a677e4f00a', 'Five-SeveN | Flame Test', 0, 0.65, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3l4Dl7idN6vyRb7dSJvmFC3SV1-t4j-lmWxahmhkYpTSKlortHifOOV5kFJt1FOVYsBC_lobmNe3q4AOK3dhDnimrhyoa7i9ssO4CU6F0rvWBiwvfcepqcNk1MwM'),
    ('skin-2cf756866c61', 'Five-SeveN | Jungle', 0.06, 0.8, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3l4Dl7idN6vyRe6tSKuWdCWuV_uJ_t-l9AXy3wEok5G6Gw9uocnKfbQRzXpJzQ-Ne4BLsm9LnNrzk7wWKiIxNxSngznQeNadjO4s'),
    ('skin-b2a5203033ee', 'Five-SeveN | Monkey Business', 0.1, 0.9, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3l4Dl7idN6vyRa7FSJvmFC3SV1-t4j-NoQSi9lCIrujqNjsGheXmXPQcoWMFzEO5ZtUOwkILjY7yzsg3ci91DySiohn4buCht4eYET-N7rZVO80Su'),
    ('skin-64f26cedec6c', 'Five-SeveN | Withered Vine', 0, 0.5, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3l4Dl7idN6vyRe7RSLf-BAViExPZiue1scDmmhw0rtgKcn4P1Ljz4Ml93UtZuReJcshe5m9HuYunhsQ3dgowWnCqviSgduC1q5OgGBKN0r6Le2gnHZKp9v8fcyxvZMw'),
    ('skin-c9fe23913c83', 'G3SG1 | Ancient Ritual', 0, 0.76, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL2zYXnrB1a4s2vZqdkJf6HMXCZz-tJvOhuRz39zE5ysWjSyterJX-VZ1UgX8EhTeVf5EOxlN3jYemwsw3WjtgQzi7-2zQJsHjSk9PLGw'),
    ('skin-89ea65b63946', 'G3SG1 | Chronos', 0, 0.4, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL2zYXnrB1Y-s2tYLZiLv-AMWDD0uknj-1gSCGn20R1sG3dyt2qdyiWbwB2A8R0QeJcska6x9znNurrsgWNjooWxX37iyhXrnE8dtReaHc'),
    ('skin-4b2f09d6708c', 'G3SG1 | Jungle Dashed', 0.06, 0.8, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL2zYXnrB1I_826abRoH-ObAXWE_uRjvuZlSha_nBovp3PRz92tJSrFOw4oAsYmFucLsxaxkdfiNejj5gPX349BmXmqhnlPun5i_a9cBim8k1Zw'),
    ('skin-844716d091ce', 'G3SG1 | New Roots', 0, 0.55, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL2zYXnrB1I_82jZ7ZiH_OSHHGZz-lJvOhuRz2xmQgijDGMnYftby2eOgEiDsMmReUDs0G5m4fhM7zm4ADY2d9FzyT_33kfvylp4utQV6E7uvqAlSn4mj4'),
    ('skin-5b81f5848973', 'G3SG1 | Red Jasper', 0, 0.637288, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL2zYXnrB1I4P2Rb_d-J6GsGmidwPp5j-1gSCGn20Ql62_Tztz8dymWPwYoXpYjQ-8Ds0TpmoHnYbzh51aKjYhBzXn23CpXrnE8L3fMNjQ'),
    ('skin-00b8673938d7', 'G3SG1 | Stinger', 0, 0.7, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL2zYXnrB1c_M2pO7dqcc-FB3eV09Fvte1lQD6MmRQguynLyo6rdH-RPAZ0D8chQeIL50TukdK2P-_rtFPejN8WmH34jylJvHtq5fFCD_TvHmnxYA'),
    ('skin-6dc36be1c90e', 'Galil AR | Aqua Terrace', 0, 0.7, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL2n5rp8SNJ0POjV6NoL_2WGnWZwtFlpOR5XBa_nBovp3Pdzo6hcH6Ta1RxWZslRuYC4xG9x4bgP-zj4wfY2YoQzyT43XhA7Shq_a9cBkjd5CSZ'),
    ('skin-81dd750d8bc9', 'Galil AR | Cerberus', 0, 0.9, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL2n5rp8SNJ0PG7V6doMvKBG3Svxu96ue1WQyC0nQlpsTjVzdb8IH-UOw8lX8B5EeYJ40a8k4XnPuvqsgzYjt0QnCyqh3wb7DErvbjusqqqdw'),
    ('skin-5224ccf55371', 'Galil AR | Eco', 0.1, 0.85, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL2n5rp8SNJ0PG7V6NsLPmfMWKTztF6ueZhW2exwExw4WrcyImrcHmTbQAlWcQkQudYt0O5lNfgP-nh5AOL3otAziz7kGoXua-HTb4P'),
    ('skin-6d3d5d849392', 'Galil AR | Grey Smoke', 0, 0.6, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL2n5rp8SNJ0OGha6xSIvycHGWvw_lJt-BlRiWyhyIrujqNjsH9dimTZgAmCMMhRuEL5xCxkNa0Pum3sgzX3osWyH362ixL7HlqtehUT-N7rUWzKN8P');

-- Beziehung "gehört zu" (Skin -> Waffe)
INSERT INTO gehoert_zu (skin_id, waffe_id) VALUES
    ('skin-9197715f9f3f', 'weapon_ak47'),  -- AK-47 | Aphrodite
    ('skin-24736fc09703', 'weapon_ak47'),  -- AK-47 | Black Laminate
    ('skin-ba052cf18c66', 'weapon_ak47'),  -- AK-47 | Bloodsport
    ('skin-a92d1a70ebc1', 'weapon_ak47'),  -- AK-47 | Breakthrough
    ('skin-2a8ebacc14e8', 'weapon_ak47'),  -- AK-47 | Cartel
    ('skin-5fd3ee42a6c4', 'weapon_ak47'),  -- AK-47 | Case Hardened
    ('skin-2599a8720f89', 'weapon_ak47'),  -- AK-47 | Fire Serpent
    ('skin-37e8f87eff72', 'weapon_ak47'),  -- AK-47 | First Class
    ('skin-1e9f98a04b79', 'weapon_ak47'),  -- AK-47 | Frontside Misty
    ('skin-1f95db2031e4', 'weapon_ak47'),  -- AK-47 | Head Shot
    ('skin-96efe50cceb6', 'weapon_ak47'),  -- AK-47 | Leet Museo
    ('skin-74e670c4b279', 'weapon_ak47'),  -- AK-47 | Neon Rider
    ('skin-81d44fd69bbd', 'weapon_ak47'),  -- AK-47 | Olive Polycam
    ('skin-2faa35fd1c44', 'weapon_ak47'),  -- AK-47 | Panthera onca
    ('skin-45686ca4a063', 'weapon_ak47'),  -- AK-47 | Phantom Disruptor
    ('skin-af287037575b', 'weapon_ak47'),  -- AK-47 | Predator
    ('skin-9a7c16468868', 'weapon_ak47'),  -- AK-47 | Uncharted
    ('skin-ee1ab67b6434', 'weapon_ak47'),  -- AK-47 | Wasteland Rebel
    ('skin-e027a11f0d46', 'weapon_ak47'),  -- AK-47 | Wintergreen
    ('skin-571dcb1f6c86', 'weapon_aug'),  -- AUG | Bengal Tiger
    ('skin-0e56be318449', 'weapon_aug'),  -- AUG | Eye of Zapems
    ('skin-25d91e72e4d5', 'weapon_aug'),  -- AUG | Hot Rod
    ('skin-8c086e8406f0', 'weapon_aug'),  -- AUG | Lapis Lazuli
    ('skin-0ddb388d79ff', 'weapon_aug'),  -- AUG | Navy Murano
    ('skin-93c8fbff4fb5', 'weapon_aug'),  -- AUG | Radiation Hazard
    ('skin-54693187ad0f', 'weapon_aug'),  -- AUG | Spalted Wood
    ('skin-b4a128e52d9e', 'weapon_aug'),  -- AUG | Wings
    ('skin-e668bc5f90c6', 'weapon_awp'),  -- AWP | BOOM
    ('skin-6c02d562ff70', 'weapon_awp'),  -- AWP | Desert Hydra
    ('skin-d42f9ca97ef6', 'weapon_awp'),  -- AWP | Duality
    ('skin-278adf18c50e', 'weapon_awp'),  -- AWP | Graphite
    ('skin-f787cc672771', 'weapon_awp'),  -- AWP | Hyper Beast
    ('skin-42c6a7e245d3', 'weapon_awp'),  -- AWP | LongDog
    ('skin-8af685c49feb', 'weapon_awp'),  -- AWP | Medusa
    ('skin-7b1ef066823d', 'weapon_awp'),  -- AWP | Neo-Noir
    ('skin-ec9d6cd13e48', 'weapon_awp'),  -- AWP | Pit Viper
    ('skin-66197377b028', 'weapon_awp'),  -- AWP | Queen's Gambit
    ('skin-be9ae71d9e43', 'weapon_awp'),  -- AWP | Sun in Leo
    ('skin-0e1e6b491759', 'weapon_cz75a'),  -- CZ75-Auto | Army Sheen
    ('skin-eb5c3a076134', 'weapon_cz75a'),  -- CZ75-Auto | Chalice
    ('skin-56333a38bf41', 'weapon_cz75a'),  -- CZ75-Auto | Honey Paisley
    ('skin-6dbbf1e46f10', 'weapon_cz75a'),  -- CZ75-Auto | Midnight Palm
    ('skin-a7feff53ac53', 'weapon_cz75a'),  -- CZ75-Auto | The Fuschia Is Now
    ('skin-5fc8e75d4fa5', 'weapon_cz75a'),  -- CZ75-Auto | Tuxedo
    ('skin-d1f0620f06f3', 'weapon_cz75a'),  -- CZ75-Auto | Xiangliu
    ('skin-e33988dc3569', 'weapon_cz75a'),  -- CZ75-Auto | Yellow Jacket
    ('skin-48039a85c871', 'weapon_deagle'),  -- Desert Eagle | Calligraffiti
    ('skin-3efd2f4af3ac', 'weapon_deagle'),  -- Desert Eagle | Emerald Jörmungandr
    ('skin-4d9b6a2f7a10', 'weapon_deagle'),  -- Desert Eagle | Fennec Fox
    ('skin-6730ed01353f', 'weapon_deagle'),  -- Desert Eagle | Heirloom
    ('skin-3b1a5d288858', 'weapon_deagle'),  -- Desert Eagle | Meteorite
    ('skin-369bc4160c35', 'weapon_deagle'),  -- Desert Eagle | Midnight Storm
    ('skin-75138a0c07b3', 'weapon_deagle'),  -- Desert Eagle | Naga
    ('skin-d13cfff64bcd', 'weapon_deagle'),  -- Desert Eagle | Pilot
    ('skin-be36aa1159cb', 'weapon_deagle'),  -- Desert Eagle | Sputnik
    ('skin-544a3d0462c1', 'weapon_deagle'),  -- Desert Eagle | Starcade
    ('skin-dff5f10fed23', 'weapon_deagle'),  -- Desert Eagle | Sunset Storm 弐
    ('skin-708b065ba04a', 'weapon_deagle'),  -- Desert Eagle | Tilted
    ('skin-612659d976ea', 'weapon_deagle'),  -- Desert Eagle | Urban Rubble
    ('skin-94f44ac08438', 'weapon_elite'),  -- Dual Berettas | Angel Eyes
    ('skin-ddc4aeda27ca', 'weapon_elite'),  -- Dual Berettas | Anodized Navy
    ('skin-6f46742a68e4', 'weapon_elite'),  -- Dual Berettas | Balance
    ('skin-df294c189613', 'weapon_elite'),  -- Dual Berettas | Cartel
    ('skin-87624ab1abed', 'weapon_elite'),  -- Dual Berettas | Contractor
    ('skin-e019fef33708', 'weapon_elite'),  -- Dual Berettas | Demolition
    ('skin-f6e2834cc427', 'weapon_elite'),  -- Dual Berettas | Dezastre
    ('skin-2643362b3ca1', 'weapon_elite'),  -- Dual Berettas | Elite 1.6
    ('skin-5eadf3687ff5', 'weapon_elite'),  -- Dual Berettas | Hemoglobin
    ('skin-8300a7de7ac6', 'weapon_elite'),  -- Dual Berettas | Hydro Strike
    ('skin-21943029cea7', 'weapon_elite'),  -- Dual Berettas | Moon in Libra
    ('skin-8ec2f49d34a9', 'weapon_elite'),  -- Dual Berettas | Oil Change
    ('skin-f52c5b815155', 'weapon_elite'),  -- Dual Berettas | Shred
    ('skin-3cc5305a5141', 'weapon_famas'),  -- FAMAS | Afterimage
    ('skin-f9f850e1e389', 'weapon_famas'),  -- FAMAS | Byproduct
    ('skin-5f1459fc89ae', 'weapon_famas'),  -- FAMAS | Decommissioned
    ('skin-feb04bb1e0da', 'weapon_famas'),  -- FAMAS | Half Sleeve
    ('skin-c93cab7179a8', 'weapon_famas'),  -- FAMAS | Hexane
    ('skin-4d0cb66e0e31', 'weapon_famas'),  -- FAMAS | Neural Net
    ('skin-c89faba1f03b', 'weapon_famas'),  -- FAMAS | Night Borre
    ('skin-eb2b0b6bcfd8', 'weapon_famas'),  -- FAMAS | Palm
    ('skin-4903c02b2512', 'weapon_fiveseven'),  -- Five-SeveN | Anodized Gunmetal
    ('skin-f0c6c7583a15', 'weapon_fiveseven'),  -- Five-SeveN | Autumn Thicket
    ('skin-31de22ad9746', 'weapon_fiveseven'),  -- Five-SeveN | Buddy
    ('skin-133e4c36778f', 'weapon_fiveseven'),  -- Five-SeveN | Case Hardened
    ('skin-36008b7f9240', 'weapon_fiveseven'),  -- Five-SeveN | Contractor
    ('skin-2e2b5cf9fae7', 'weapon_fiveseven'),  -- Five-SeveN | Fairy Tale
    ('skin-42a677e4f00a', 'weapon_fiveseven'),  -- Five-SeveN | Flame Test
    ('skin-2cf756866c61', 'weapon_fiveseven'),  -- Five-SeveN | Jungle
    ('skin-b2a5203033ee', 'weapon_fiveseven'),  -- Five-SeveN | Monkey Business
    ('skin-64f26cedec6c', 'weapon_fiveseven'),  -- Five-SeveN | Withered Vine
    ('skin-c9fe23913c83', 'weapon_g3sg1'),  -- G3SG1 | Ancient Ritual
    ('skin-89ea65b63946', 'weapon_g3sg1'),  -- G3SG1 | Chronos
    ('skin-4b2f09d6708c', 'weapon_g3sg1'),  -- G3SG1 | Jungle Dashed
    ('skin-844716d091ce', 'weapon_g3sg1'),  -- G3SG1 | New Roots
    ('skin-5b81f5848973', 'weapon_g3sg1'),  -- G3SG1 | Red Jasper
    ('skin-00b8673938d7', 'weapon_g3sg1'),  -- G3SG1 | Stinger
    ('skin-6dc36be1c90e', 'weapon_galilar'),  -- Galil AR | Aqua Terrace
    ('skin-81dd750d8bc9', 'weapon_galilar'),  -- Galil AR | Cerberus
    ('skin-5224ccf55371', 'weapon_galilar'),  -- Galil AR | Eco
    ('skin-6d3d5d849392', 'weapon_galilar');  -- Galil AR | Grey Smoke

-- Beziehung "hat" (Skin -> Seltenheit)
INSERT INTO hat (skin_id, seltenheit_id) VALUES
    ('skin-9197715f9f3f', 'rarity_ancient_weapon'),  -- AK-47 | Aphrodite
    ('skin-24736fc09703', 'rarity_rare_weapon'),  -- AK-47 | Black Laminate
    ('skin-ba052cf18c66', 'rarity_ancient_weapon'),  -- AK-47 | Bloodsport
    ('skin-a92d1a70ebc1', 'rarity_mythical_weapon'),  -- AK-47 | Breakthrough
    ('skin-2a8ebacc14e8', 'rarity_legendary_weapon'),  -- AK-47 | Cartel
    ('skin-5fd3ee42a6c4', 'rarity_legendary_weapon'),  -- AK-47 | Case Hardened
    ('skin-2599a8720f89', 'rarity_ancient_weapon'),  -- AK-47 | Fire Serpent
    ('skin-37e8f87eff72', 'rarity_mythical_weapon'),  -- AK-47 | First Class
    ('skin-1e9f98a04b79', 'rarity_legendary_weapon'),  -- AK-47 | Frontside Misty
    ('skin-1f95db2031e4', 'rarity_ancient_weapon'),  -- AK-47 | Head Shot
    ('skin-96efe50cceb6', 'rarity_ancient_weapon'),  -- AK-47 | Leet Museo
    ('skin-74e670c4b279', 'rarity_ancient_weapon'),  -- AK-47 | Neon Rider
    ('skin-81d44fd69bbd', 'rarity_uncommon_weapon'),  -- AK-47 | Olive Polycam
    ('skin-2faa35fd1c44', 'rarity_legendary_weapon'),  -- AK-47 | Panthera onca
    ('skin-45686ca4a063', 'rarity_legendary_weapon'),  -- AK-47 | Phantom Disruptor
    ('skin-af287037575b', 'rarity_uncommon_weapon'),  -- AK-47 | Predator
    ('skin-9a7c16468868', 'rarity_rare_weapon'),  -- AK-47 | Uncharted
    ('skin-ee1ab67b6434', 'rarity_ancient_weapon'),  -- AK-47 | Wasteland Rebel
    ('skin-e027a11f0d46', 'rarity_rare_weapon'),  -- AK-47 | Wintergreen
    ('skin-571dcb1f6c86', 'rarity_legendary_weapon'),  -- AUG | Bengal Tiger
    ('skin-0e56be318449', 'rarity_mythical_weapon'),  -- AUG | Eye of Zapems
    ('skin-25d91e72e4d5', 'rarity_rare_weapon'),  -- AUG | Hot Rod
    ('skin-8c086e8406f0', 'rarity_mythical_weapon'),  -- AUG | Lapis Lazuli
    ('skin-0ddb388d79ff', 'rarity_common_weapon'),  -- AUG | Navy Murano
    ('skin-93c8fbff4fb5', 'rarity_uncommon_weapon'),  -- AUG | Radiation Hazard
    ('skin-54693187ad0f', 'rarity_uncommon_weapon'),  -- AUG | Spalted Wood
    ('skin-b4a128e52d9e', 'rarity_rare_weapon'),  -- AUG | Wings
    ('skin-e668bc5f90c6', 'rarity_legendary_weapon'),  -- AWP | BOOM
    ('skin-6c02d562ff70', 'rarity_ancient_weapon'),  -- AWP | Desert Hydra
    ('skin-d42f9ca97ef6', 'rarity_legendary_weapon'),  -- AWP | Duality
    ('skin-278adf18c50e', 'rarity_legendary_weapon'),  -- AWP | Graphite
    ('skin-f787cc672771', 'rarity_ancient_weapon'),  -- AWP | Hyper Beast
    ('skin-42c6a7e245d3', 'rarity_ancient_weapon'),  -- AWP | LongDog
    ('skin-8af685c49feb', 'rarity_ancient_weapon'),  -- AWP | Medusa
    ('skin-7b1ef066823d', 'rarity_ancient_weapon'),  -- AWP | Neo-Noir
    ('skin-ec9d6cd13e48', 'rarity_mythical_weapon'),  -- AWP | Pit Viper
    ('skin-66197377b028', 'rarity_ancient_weapon'),  -- AWP | Queen's Gambit
    ('skin-be9ae71d9e43', 'rarity_uncommon_weapon'),  -- AWP | Sun in Leo
    ('skin-0e1e6b491759', 'rarity_common_weapon'),  -- CZ75-Auto | Army Sheen
    ('skin-eb5c3a076134', 'rarity_mythical_weapon'),  -- CZ75-Auto | Chalice
    ('skin-56333a38bf41', 'rarity_common_weapon'),  -- CZ75-Auto | Honey Paisley
    ('skin-6dbbf1e46f10', 'rarity_uncommon_weapon'),  -- CZ75-Auto | Midnight Palm
    ('skin-a7feff53ac53', 'rarity_legendary_weapon'),  -- CZ75-Auto | The Fuschia Is Now
    ('skin-5fc8e75d4fa5', 'rarity_rare_weapon'),  -- CZ75-Auto | Tuxedo
    ('skin-d1f0620f06f3', 'rarity_legendary_weapon'),  -- CZ75-Auto | Xiangliu
    ('skin-e33988dc3569', 'rarity_legendary_weapon'),  -- CZ75-Auto | Yellow Jacket
    ('skin-48039a85c871', 'rarity_rare_weapon'),  -- Desert Eagle | Calligraffiti
    ('skin-3efd2f4af3ac', 'rarity_mythical_weapon'),  -- Desert Eagle | Emerald Jörmungandr
    ('skin-4d9b6a2f7a10', 'rarity_legendary_weapon'),  -- Desert Eagle | Fennec Fox
    ('skin-6730ed01353f', 'rarity_mythical_weapon'),  -- Desert Eagle | Heirloom
    ('skin-3b1a5d288858', 'rarity_rare_weapon'),  -- Desert Eagle | Meteorite
    ('skin-369bc4160c35', 'rarity_uncommon_weapon'),  -- Desert Eagle | Midnight Storm
    ('skin-75138a0c07b3', 'rarity_mythical_weapon'),  -- Desert Eagle | Naga
    ('skin-d13cfff64bcd', 'rarity_mythical_weapon'),  -- Desert Eagle | Pilot
    ('skin-be36aa1159cb', 'rarity_rare_weapon'),  -- Desert Eagle | Sputnik
    ('skin-544a3d0462c1', 'rarity_legendary_weapon'),  -- Desert Eagle | Starcade
    ('skin-dff5f10fed23', 'rarity_mythical_weapon'),  -- Desert Eagle | Sunset Storm 弐
    ('skin-708b065ba04a', 'rarity_uncommon_weapon'),  -- Desert Eagle | Tilted
    ('skin-612659d976ea', 'rarity_rare_weapon'),  -- Desert Eagle | Urban Rubble
    ('skin-94f44ac08438', 'rarity_mythical_weapon'),  -- Dual Berettas | Angel Eyes
    ('skin-ddc4aeda27ca', 'rarity_rare_weapon'),  -- Dual Berettas | Anodized Navy
    ('skin-6f46742a68e4', 'rarity_rare_weapon'),  -- Dual Berettas | Balance
    ('skin-df294c189613', 'rarity_rare_weapon'),  -- Dual Berettas | Cartel
    ('skin-87624ab1abed', 'rarity_common_weapon'),  -- Dual Berettas | Contractor
    ('skin-e019fef33708', 'rarity_mythical_weapon'),  -- Dual Berettas | Demolition
    ('skin-f6e2834cc427', 'rarity_mythical_weapon'),  -- Dual Berettas | Dezastre
    ('skin-2643362b3ca1', 'rarity_rare_weapon'),  -- Dual Berettas | Elite 1.6
    ('skin-5eadf3687ff5', 'rarity_mythical_weapon'),  -- Dual Berettas | Hemoglobin
    ('skin-8300a7de7ac6', 'rarity_mythical_weapon'),  -- Dual Berettas | Hydro Strike
    ('skin-21943029cea7', 'rarity_common_weapon'),  -- Dual Berettas | Moon in Libra
    ('skin-8ec2f49d34a9', 'rarity_common_weapon'),  -- Dual Berettas | Oil Change
    ('skin-f52c5b815155', 'rarity_rare_weapon'),  -- Dual Berettas | Shred
    ('skin-3cc5305a5141', 'rarity_legendary_weapon'),  -- FAMAS | Afterimage
    ('skin-f9f850e1e389', 'rarity_common_weapon'),  -- FAMAS | Byproduct
    ('skin-5f1459fc89ae', 'rarity_rare_weapon'),  -- FAMAS | Decommissioned
    ('skin-feb04bb1e0da', 'rarity_uncommon_weapon'),  -- FAMAS | Half Sleeve
    ('skin-c93cab7179a8', 'rarity_rare_weapon'),  -- FAMAS | Hexane
    ('skin-4d0cb66e0e31', 'rarity_mythical_weapon'),  -- FAMAS | Neural Net
    ('skin-c89faba1f03b', 'rarity_common_weapon'),  -- FAMAS | Night Borre
    ('skin-eb2b0b6bcfd8', 'rarity_common_weapon'),  -- FAMAS | Palm
    ('skin-4903c02b2512', 'rarity_common_weapon'),  -- Five-SeveN | Anodized Gunmetal
    ('skin-f0c6c7583a15', 'rarity_common_weapon'),  -- Five-SeveN | Autumn Thicket
    ('skin-31de22ad9746', 'rarity_mythical_weapon'),  -- Five-SeveN | Buddy
    ('skin-133e4c36778f', 'rarity_mythical_weapon'),  -- Five-SeveN | Case Hardened
    ('skin-36008b7f9240', 'rarity_common_weapon'),  -- Five-SeveN | Contractor
    ('skin-2e2b5cf9fae7', 'rarity_legendary_weapon'),  -- Five-SeveN | Fairy Tale
    ('skin-42a677e4f00a', 'rarity_rare_weapon'),  -- Five-SeveN | Flame Test
    ('skin-2cf756866c61', 'rarity_common_weapon'),  -- Five-SeveN | Jungle
    ('skin-b2a5203033ee', 'rarity_legendary_weapon'),  -- Five-SeveN | Monkey Business
    ('skin-64f26cedec6c', 'rarity_uncommon_weapon'),  -- Five-SeveN | Withered Vine
    ('skin-c9fe23913c83', 'rarity_uncommon_weapon'),  -- G3SG1 | Ancient Ritual
    ('skin-89ea65b63946', 'rarity_mythical_weapon'),  -- G3SG1 | Chronos
    ('skin-4b2f09d6708c', 'rarity_common_weapon'),  -- G3SG1 | Jungle Dashed
    ('skin-844716d091ce', 'rarity_rare_weapon'),  -- G3SG1 | New Roots
    ('skin-5b81f5848973', 'rarity_common_weapon'),  -- G3SG1 | Red Jasper
    ('skin-00b8673938d7', 'rarity_mythical_weapon'),  -- G3SG1 | Stinger
    ('skin-6dc36be1c90e', 'rarity_rare_weapon'),  -- Galil AR | Aqua Terrace
    ('skin-81dd750d8bc9', 'rarity_mythical_weapon'),  -- Galil AR | Cerberus
    ('skin-5224ccf55371', 'rarity_legendary_weapon'),  -- Galil AR | Eco
    ('skin-6d3d5d849392', 'rarity_common_weapon');  -- Galil AR | Grey Smoke

-- Accounts
INSERT INTO account (account_id, benutzername, passwort, email, kontostand) VALUES
    (1, 'test',  'test', 'emir@example.com',   5200.00),
    (2, 'skinqueen',    'qwerty', 'queen@example.com',  1350.50),
    (3, 'awp_god',      'abcdef', 'awp@example.com',    8900.00),
    (4, 'silver_elite', '1a2b3c4d', 'silver@example.com',   42.10),
    (5, 'knife_hunter', 'passwort', 'hunter@example.com',  760.00),
    (6, 'emir_trader', '1234567890', 'test@example.com', 1459.00),
    (7, 'glock_guru',    'hunter2',  'guru@example.com',   2300.00),
    (8, 'scout_sniper',  'sniper99', 'scout@example.com',   615.75),
    (9, 'pistol_pete',   'pete1234', 'pete@example.com',    180.00),
    (10, 'rifle_rick',   'rick2026', 'rick@example.com',   3400.00);

-- Inventar (konkrete Exemplare der Skins)
INSERT INTO inventar (inventar_id, skin_id, float_value, is_stattrak, is_souvenir) VALUES
    (1,  'skin-9197715f9f3f', 0.12345, FALSE, FALSE),  -- AK-47 | Aphrodite
    (2,  'skin-ba052cf18c66', 0.03210, TRUE,  FALSE),  -- AK-47 | Bloodsport
    (3,  'skin-2599a8720f89', 0.25000, FALSE, FALSE),  -- AK-47 | Fire Serpent
    (4,  'skin-f787cc672771', 0.45678, TRUE,  FALSE),  -- AWP | Hyper Beast
    (5,  'skin-8af685c49feb', 0.08000, FALSE, TRUE),  -- AWP | Medusa
    (6,  'skin-e668bc5f90c6', 0.07500, FALSE, FALSE),  -- AWP | BOOM
    (7,  'skin-571dcb1f6c86', 0.30000, FALSE, FALSE),  -- AUG | Bengal Tiger
    (8,  'skin-75138a0c07b3', 0.01500, TRUE,  FALSE),  -- Desert Eagle | Naga
    (9,  'skin-3b1a5d288858', 0.05000, FALSE, TRUE),  -- Desert Eagle | Meteorite
    (10, 'skin-f9f850e1e389', 0.40000, FALSE, FALSE),  -- FAMAS | Byproduct
    (11, 'skin-0e1e6b491759', 0.15000, FALSE, FALSE),  -- CZ75-Auto | Army Sheen
    (12, 'skin-5224ccf55371', 0.60000, TRUE,  FALSE),  -- Galil AR | Eco
    (13, 'skin-a92d1a70ebc1', 0.21000, FALSE, FALSE),  -- AK-47 | Breakthrough
    (14, 'skin-d42f9ca97ef6', 0.09500, TRUE,  FALSE),  -- AWP | Duality
    (15, 'skin-6730ed01353f', 0.33000, FALSE, FALSE),  -- Desert Eagle | Heirloom
    (16, 'skin-2faa35fd1c44', 0.18000, FALSE, FALSE),  -- AK-47 | Panthera onca
    (17, 'skin-3cc5305a5141', 0.11000, TRUE,  FALSE),  -- FAMAS | Afterimage
    (18, 'skin-4d0cb66e0e31', 0.27000, FALSE, FALSE),  -- FAMAS | Neural Net
    (19, 'skin-6c02d562ff70', 0.14000, FALSE, FALSE),  -- AWP | Desert Hydra
    (20, 'skin-278adf18c50e', 0.04800, TRUE,  FALSE),  -- AWP | Graphite
    (21, 'skin-7b1ef066823d', 0.22000, FALSE, FALSE),  -- AWP | Neo-Noir
    (22, 'skin-ec9d6cd13e48', 0.19000, FALSE, FALSE),  -- AWP | Pit Viper
    (23, 'skin-be9ae71d9e43', 0.35000, FALSE, FALSE),  -- AWP | Sun in Leo
    (24, 'skin-0ddb388d79ff', 0.52000, FALSE, FALSE),  -- AUG | Navy Murano
    (25, 'skin-93c8fbff4fb5', 0.31000, FALSE, FALSE),  -- AUG | Radiation Hazard
    (26, 'skin-54693187ad0f', 0.12000, FALSE, FALSE),  -- AUG | Spalted Wood
    (27, 'skin-0e56be318449', 0.44000, FALSE, FALSE),  -- AUG | Eye of Zapems
    (28, 'skin-1e9f98a04b79', 0.07000, TRUE,  FALSE),  -- AK-47 | Frontside Misty
    (29, 'skin-af287037575b', 0.38000, FALSE, FALSE),  -- AK-47 | Predator
    (30, 'skin-be36aa1159cb', 0.16000, FALSE, FALSE),  -- Desert Eagle | Sputnik
    (31, 'skin-544a3d0462c1', 0.29000, FALSE, FALSE),  -- Desert Eagle | Starcade
    (32, 'skin-5fd3ee42a6c4', 0.24000, TRUE,  FALSE),  -- AK-47 | Case Hardened
    (33, 'skin-133e4c36778f', 0.13000, TRUE,  FALSE),  -- Five-SeveN | Case Hardened
    (34, 'skin-eb5c3a076134', 0.06000, FALSE, FALSE),  -- CZ75-Auto | Chalice
    (35, 'skin-5eadf3687ff5', 0.09000, TRUE,  FALSE),  -- Dual Berettas | Hemoglobin
    (36, 'skin-6dc36be1c90e', 0.41000, FALSE, FALSE),  -- Galil AR | Aqua Terrace
    (37, 'skin-f6e2834cc427', 0.20000, FALSE, FALSE),  -- Dual Berettas | Dezastre
    (38, 'skin-2e2b5cf9fae7', 0.10000, TRUE,  FALSE),  -- Five-SeveN | Fairy Tale
    (39, 'skin-ee1ab67b6434', 0.17000, FALSE, FALSE),  -- AK-47 | Wasteland Rebel
    (40, 'skin-00b8673938d7', 0.26000, FALSE, FALSE),  -- G3SG1 | Stinger
    (41, 'skin-844716d091ce', 0.33000, FALSE, FALSE),  -- G3SG1 | New Roots
    (42, 'skin-6d3d5d849392', 0.23000, FALSE, FALSE),  -- Galil AR | Grey Smoke
    (43, 'skin-96efe50cceb6', 0.05500, TRUE,  FALSE),  -- AK-47 | Leet Museo
    (44, 'skin-e33988dc3569', 0.14000, FALSE, FALSE);  -- CZ75-Auto | Yellow Jacket

-- Beziehung "ist Exemplar von" (Inventar -> Skin)
INSERT INTO ist_exemplar_von (inventar_id, skin_id) VALUES
    (1, 'skin-9197715f9f3f'),  -- AK-47 | Aphrodite
    (2, 'skin-ba052cf18c66'),  -- AK-47 | Bloodsport
    (3, 'skin-2599a8720f89'),  -- AK-47 | Fire Serpent
    (4, 'skin-f787cc672771'),  -- AWP | Hyper Beast
    (5, 'skin-8af685c49feb'),  -- AWP | Medusa
    (6, 'skin-e668bc5f90c6'),  -- AWP | BOOM
    (7, 'skin-571dcb1f6c86'),  -- AUG | Bengal Tiger
    (8, 'skin-75138a0c07b3'),  -- Desert Eagle | Naga
    (9, 'skin-3b1a5d288858'),  -- Desert Eagle | Meteorite
    (10, 'skin-f9f850e1e389'),  -- FAMAS | Byproduct
    (11, 'skin-0e1e6b491759'),  -- CZ75-Auto | Army Sheen
    (12, 'skin-5224ccf55371'),  -- Galil AR | Eco
    (13, 'skin-a92d1a70ebc1'),  -- AK-47 | Breakthrough
    (14, 'skin-d42f9ca97ef6'),  -- AWP | Duality
    (15, 'skin-6730ed01353f'),  -- Desert Eagle | Heirloom
    (16, 'skin-2faa35fd1c44'),  -- AK-47 | Panthera onca
    (17, 'skin-3cc5305a5141'),  -- FAMAS | Afterimage
    (18, 'skin-4d0cb66e0e31'),  -- FAMAS | Neural Net
    (19, 'skin-6c02d562ff70'),  -- AWP | Desert Hydra
    (20, 'skin-278adf18c50e'),  -- AWP | Graphite
    (21, 'skin-7b1ef066823d'),  -- AWP | Neo-Noir
    (22, 'skin-ec9d6cd13e48'),  -- AWP | Pit Viper
    (23, 'skin-be9ae71d9e43'),  -- AWP | Sun in Leo
    (24, 'skin-0ddb388d79ff'),  -- AUG | Navy Murano
    (25, 'skin-93c8fbff4fb5'),  -- AUG | Radiation Hazard
    (26, 'skin-54693187ad0f'),  -- AUG | Spalted Wood
    (27, 'skin-0e56be318449'),  -- AUG | Eye of Zapems
    (28, 'skin-1e9f98a04b79'),  -- AK-47 | Frontside Misty
    (29, 'skin-af287037575b'),  -- AK-47 | Predator
    (30, 'skin-be36aa1159cb'),  -- Desert Eagle | Sputnik
    (31, 'skin-544a3d0462c1'),  -- Desert Eagle | Starcade
    (32, 'skin-5fd3ee42a6c4'),  -- AK-47 | Case Hardened
    (33, 'skin-133e4c36778f'),  -- Five-SeveN | Case Hardened
    (34, 'skin-eb5c3a076134'),  -- CZ75-Auto | Chalice
    (35, 'skin-5eadf3687ff5'),  -- Dual Berettas | Hemoglobin
    (36, 'skin-6dc36be1c90e'),  -- Galil AR | Aqua Terrace
    (37, 'skin-f6e2834cc427'),  -- Dual Berettas | Dezastre
    (38, 'skin-2e2b5cf9fae7'),  -- Five-SeveN | Fairy Tale
    (39, 'skin-ee1ab67b6434'),  -- AK-47 | Wasteland Rebel
    (40, 'skin-00b8673938d7'),  -- G3SG1 | Stinger
    (41, 'skin-844716d091ce'),  -- G3SG1 | New Roots
    (42, 'skin-6d3d5d849392'),  -- Galil AR | Grey Smoke
    (43, 'skin-96efe50cceb6'),  -- AK-47 | Leet Museo
    (44, 'skin-e33988dc3569');  -- CZ75-Auto | Yellow Jacket

-- Beziehung "besitzt" (Inventar -> Account, bei verkauften Angeboten steht hier der Käufer)
INSERT INTO besitzt (inventar_id, account_id) VALUES
    (1, 1),
    (2, 1),
    (3, 2),
    (4, 2),
    (5, 1),
    (6, 3),
    (7, 4),
    (8, 5),
    (9, 5),
    (10, 5),
    (11, 1),
    (12, 2),
    (13, 1),
    (14, 1),
    (15, 3),  -- von Account 1 an Account 3 verkauft (Angebot 27)
    (16, 2),
    (17, 2),
    (18, 3),  -- von Account 2 an Account 3 verkauft (Angebot 24)
    (19, 3),
    (20, 3),
    (21, 3),
    (22, 6),  -- von Account 3 an Account 6 verkauft (Angebot 21)
    (23, 3),
    (24, 4),
    (25, 4),
    (26, 2),  -- von Account 4 an Account 2 verkauft (Angebot 22)
    (27, 4),
    (28, 5),
    (29, 1),  -- von Account 5 an Account 1 verkauft (Angebot 23)
    (30, 5),
    (31, 6),  -- von Account 5 an Account 6 verkauft (Angebot 25)
    (32, 6),
    (33, 6),
    (34, 6),
    (35, 5),  -- von Account 6 an Account 5 verkauft (Angebot 26)
    (36, 6),
    (37, 7),
    (38, 7),
    (39, 8),
    (40, 10),  -- von Account 8 an Account 10 verkauft (Angebot 36)
    (41, 9),
    (42, 7),  -- von Account 9 an Account 7 verkauft (Angebot 37)
    (43, 10),
    (44, 10);

-- Angebote
INSERT INTO angebote (angebot_id, preis, status, erstellt_am, verkauft_am) VALUES
    (1, 1850.00, 'aktiv',     '2026-11-20', NULL),
    (2, 4200.00, 'verkauft',  '2026-11-02', '2026-11-05'),
    (3,   95.50, 'verkauft',  '2026-11-10', '2026-11-12'),
    (4,  320.00, 'storniert', '2026-11-15', NULL),
    (5,  290.00, 'aktiv',     '2026-11-25', NULL),  -- gleicher Skin wie Angebot 4, neu eingestellt
    (6,   12.80, 'aktiv',     '2026-12-01', NULL),
    (7,    0.45, 'aktiv',     '2026-12-03', NULL),
    (8,   480.00, 'aktiv',     '2026-12-05', NULL),
    (9,   640.00, 'aktiv',     '2026-12-06', NULL),
    (10, 1250.00, 'aktiv',     '2026-12-07', NULL),
    (11, 3100.00, 'aktiv',     '2026-12-08', NULL),
    (12,    3.20, 'aktiv',     '2026-12-08', NULL),
    (13,    5.90, 'aktiv',     '2026-12-09', NULL),
    (14,  410.00, 'aktiv',     '2026-12-09', NULL),
    (15, 1990.00, 'aktiv',     '2026-12-10', NULL),
    (16,   75.00, 'aktiv',     '2026-12-11', NULL),
    (17,  260.00, 'aktiv',     '2026-12-11', NULL),
    (18,  880.00, 'aktiv',     '2026-12-12', NULL),
    (19,   55.00, 'aktiv',     '2026-12-12', NULL),
    (20, 2450.00, 'aktiv',     '2026-12-13', NULL),
    (21,  310.00, 'verkauft',  '2026-11-18', '2026-11-20'),
    (22,    2.10, 'verkauft',  '2026-11-22', '2026-11-23'),
    (23,   38.00, 'verkauft',  '2026-11-25', '2026-11-27'),
    (24,   95.00, 'verkauft',  '2026-12-01', '2026-12-02'),
    (25,  150.00, 'verkauft',  '2026-12-02', '2026-12-04'),
    (26,   60.00, 'verkauft',  '2026-12-03', '2026-12-05'),
    (27,  520.00, 'verkauft',  '2026-12-06', '2026-12-08'),
    (28,  700.00, 'storniert', '2026-11-28', NULL),
    (29,    8.50, 'storniert', '2026-12-04', NULL),
    (30,  999.00, 'storniert', '2026-12-09', NULL),
    (31,  850.00, 'aktiv',     '2026-12-10', NULL),  -- gleicher Skin wie Angebot 30, neu eingestellt
    (32,  120.00, 'aktiv',    '2026-12-12', NULL),
    (33,  340.00, 'aktiv',    '2026-12-12', NULL),
    (34,    7.40, 'aktiv',    '2026-12-13', NULL),
    (35, 1680.00, 'aktiv',    '2026-12-13', NULL),
    (36,   45.00, 'verkauft', '2026-12-06', '2026-12-09'),
    (37,   18.00, 'verkauft', '2026-12-07', '2026-12-10');

-- Beziehung "verkauft" (Angebot -> Verkäufer)
INSERT INTO verkauft (angebot_id, verkaeufer_id) VALUES
    (1, 1),
    (2, 3),
    (3, 4),
    (4, 2),
    (5, 2),
    (6, 5),
    (7, 1),
    (8,  1),
    (9,  2),
    (10, 3),
    (11, 3),
    (12, 4),
    (13, 4),
    (14, 5),
    (15, 6),
    (16, 6),
    (17, 2),
    (18, 3),
    (19, 5),
    (20, 1),
    (21, 3),
    (22, 4),
    (23, 5),
    (24, 2),
    (25, 5),
    (26, 6),
    (27, 1),
    (28, 3),
    (29, 4),
    (30, 6),
    (31, 6),
    (32, 7),
    (33, 8),
    (34, 9),
    (35, 10),
    (36, 8),
    (37, 9);

-- Beziehung "kauft" (Angebot -> Käufer, nur bei verkauften Angeboten)
INSERT INTO kauft (angebot_id, kaeufer_id) VALUES
    (2, 1),
    (3, 5),
    (21, 6),
    (22, 2),
    (23, 1),
    (24, 3),
    (25, 6),
    (26, 5),
    (27, 3),
    (36, 10),
    (37, 7);

-- Beziehung "wird verkauft" (Angebot -> Inventar)
INSERT INTO wird_verkauft (angebot_id, inventar_id) VALUES
    (1, 2),
    (2, 5),
    (3, 8),
    (4, 4),
    (5, 4),
    (6, 10),
    (7, 11),
    (8,  13),
    (9,  16),
    (10, 19),
    (11, 20),
    (12, 24),
    (13, 25),
    (14, 28),
    (15, 32),
    (16, 34),
    (17, 17),
    (18, 21),
    (19, 30),
    (20, 14),
    (21, 22),
    (22, 26),
    (23, 29),
    (24, 18),
    (25, 31),
    (26, 35),
    (27, 15),
    (28, 23),
    (29, 27),
    (30, 33),
    (31, 33),
    (32, 37),
    (33, 39),
    (34, 41),
    (35, 43),
    (36, 40),
    (37, 42);

-- Sequenzen auf die höchste vergebene ID setzen
SELECT setval('account_account_id_seq',   (SELECT MAX(account_id)  FROM account));
SELECT setval('inventar_inventar_id_seq', (SELECT MAX(inventar_id) FROM inventar));
SELECT setval('angebote_angebot_id_seq',  (SELECT MAX(angebot_id)  FROM angebote));