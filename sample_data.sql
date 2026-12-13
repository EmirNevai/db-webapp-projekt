-- ==========================================
-- SQL DML Statements
-- ==========================================

-- Insert sample students
INSERT INTO seltenheit (seltenheit_id, name, farbe) VALUES
    ('rarity_ancient', 'Extraordinary', '#eb4b4b'),
    ('rarity_ancient_weapon', 'Covert', '#eb4b4b'),
    ('rarity_common_weapon', 'Consumer Grade', '#b0c3d9'),
    ('rarity_legendary_weapon', 'Classified', '#d32ce6'),
    ('rarity_mythical_weapon', 'Restricted', '#8847ff'),
    ('rarity_rare_weapon', 'Mil-Spec Grade', '#4b69ff'),
    ('rarity_uncommon_weapon', 'Industrial Grade', '#5e98d9');
    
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


INSERT INTO skin (skin_id, name, waffe_id, seltenheit_id, min_float, max_float, stattrak, souvenir, bild_url) VALUES
    ('skin-9197715f9f3f', 'AK-47 | Aphrodite', 'weapon_ak47', 'rarity_ancient_weapon', 0, 1, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiVI7PqRaa9SJPqaB2mvzedxuPUnGCi3wktzt2rRn92pdXuXbA4iDcdxQOIMsBK4k9S2Zeiw4lTdjdhNyTK-0H1wmrL4zA'),
    ('skin-24736fc09703', 'AK-47 | Black Laminate', 'weapon_ak47', 'rarity_rare_weapon', 0.06, 0.8, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wipC0POlPPNhIf2sDHCvzedxuPUnGnzjlh51sTyAzomrICnEbQByWcciTOQIsBG_m9LiZOLh7wfdi91DnzK-0H1Z7oynag'),
    ('skin-ba052cf18c66', 'AK-47 | Bloodsport', 'weapon_ak47', 'rarity_ancient_weapon', 0, 0.45, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiVI0POlPPNSIvycAWOD0eFkpN5lRi67gVN15mmDw9egci_EPFAkDMQlTeZe4EXplNa0Yrvr5wbd345GyHioiC4b8G81tFuqg_k_'),
    ('skin-a92d1a70ebc1', 'AK-47 | Breakthrough', 'weapon_ak47', 'rarity_mythical_weapon', 0, 0.75, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wipC6s20baB-H_yaCW-Ej-olseI8Gyq1kBkh4GrVz4queXySPAd0XJEkQ7UMu0TrldaxYbzjsw3Ay9USrh0CgFA'),
    ('skin-2a8ebacc14e8', 'AK-47 | Cartel', 'weapon_ak47', 'rarity_legendary_weapon', 0, 0.75, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiNK0POlPPNSI_GBGmKc_uJ_t-l9ASuywktwtW3dwt79eX6fZlUiCJJ1RbUPtkW8w4LiZe_i4ATYjN8WmH7gznQeZkk4ehM'),
    ('skin-5fd3ee42a6c4', 'AK-47 | Case Hardened', 'weapon_ak47', 'rarity_legendary_weapon', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiNK0P2nZKFpH_yaCW-Ej7sk5bE8Sn-2lEpz4zndzoyvdHuUPwFzWZYiE7EK4Bi4k9TlY-y24FbAy9USGSiZd5Q'),
    ('skin-2599a8720f89', 'AK-47 | Fire Serpent', 'weapon_ak47', 'rarity_ancient_weapon', 0.06, 0.76, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiFO0PSneqF-JeKDC2mE_u995LZWTTuygxIYvzSCkpu3cnvFPQB2DpUkROFY4Rntw93lP7i241DbiI1BxSuviHlKunk_6-sHU71lpPMTRLyP4Q'),
    ('skin-37e8f87eff72', 'AK-47 | First Class', 'weapon_ak47', 'rarity_mythical_weapon', 0, 1, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiFO0PW8baFjH_yWD3OYxPxJseo9GBa_nBovp3PXmNmpdymUZwMnX8EhEeBbtBnrk4LjZLzi7wbe3opNmCn8iH8YvX5i_a9cBikeWj5H'),
    ('skin-1e9f98a04b79', 'AK-47 | Frontside Misty', 'weapon_ak47', 'rarity_legendary_weapon', 0.02, 0.87, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiFO0POlPPNSN_mdGmKC_v1mv_N9cCW6khUz_WvRm9r8JS-SaFMmWcN5ReMD4BDsltDkN-Prs1DfjN9Cn3r_jC4YvHl1o7FVgJsyBlQ'),
    ('skin-1f95db2031e4', 'AK-47 | Head Shot', 'weapon_ak47', 'rarity_ancient_weapon', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiFO0POlV6xoIfSsHW-f1dF-v-1mcCW6khUz_TzRnNigd3-SOg4lAsF1QOQN4xS4wdHnMu-0swaMjIxExSSoiyof6ih1o7FVGHIdVhw'),
    ('skin-96efe50cceb6', 'AK-47 | Leet Museo', 'weapon_ak47', 'rarity_ancient_weapon', 0, 0.65, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiVI0POlPPNSIfKAGnWRwvpJvOhuRz39xEly6jmHmdiqeS6UawMmCsBzFrRb4BLtx9DgPr635A3Xj45GySj5jzQJsHjwtGRbjQ'),
    ('skin-74e670c4b279', 'AK-47 | Neon Rider', 'weapon_ak47', 'rarity_ancient_weapon', 0, 0.8, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiFO0POlV6poL_6sHG6UxPxJvOhuRz39xkQhsTnVzoygdy7Ea1UoCZQkRe9bs0brl9TvN-m0tVHYjY5CyS35jjQJsHhk4o5zcA'),
    ('skin-81d44fd69bbd', 'AK-47 | Olive Polycam', 'weapon_ak47', 'rarity_uncommon_weapon', 0, 0.5, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wipP0OKhZL1SI_GeAViRyrohj-1gSCGn201-4G7dyo2oeXORaAIpCcFwTeEK4ELskNa0NeKxtVTXiItDySms3XxXrnE8JD9gyYo'),
    ('skin-2faa35fd1c44', 'AK-47 | Panthera onca', 'weapon_ak47', 'rarity_legendary_weapon', 0, 1, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiFO0POlV65sJ-WSHFicyOl-pK9sSS-2wEV25z_Qw4mqcn3EOgclCpJ3TbRctELtm9HmNLix4wHc3o5H02yg2Q50xEQx'),
    ('skin-45686ca4a063', 'AK-47 | Phantom Disruptor', 'weapon_ak47', 'rarity_legendary_weapon', 0, 0.65, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiFO0POlJfA6H-CbD2mEzuNJtOh6XTyjgRI1jDGMnYftb3qTbQMpCZVxF-8Ku0Xtw4XkYu2xtQSL3d5FxSz-3H5Ovy895epRA6E7uvqAsbzZtpo'),
    ('skin-af287037575b', 'AK-47 | Predator', 'weapon_ak47', 'rarity_uncommon_weapon', 0.06, 0.8, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wjFL0OirarZsI_GeMWuZxuZi_uMwF3i3xkh25W_VzNevICqTP1QoXpJ2E-MM40bpldXvY7yw4wXb3olbjXKpy8jW9Xo'),
    ('skin-9a7c16468868', 'AK-47 | Uncharted', 'weapon_ak47', 'rarity_rare_weapon', 0, 0.75, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiFO0POlPPNSIeqHC2SvzedxuPUnFnCwwBl_5D_Syon8dnyUaQUlD5oiQ7ECuxW7l920ZL-w4AfX2IlByTK-0H0PRM7cOA'),
    ('skin-ee1ab67b6434', 'AK-47 | Wasteland Rebel', 'weapon_ak47', 'rarity_ancient_weapon', 0.05, 0.7, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wiFO0Oa8YaZ4NPWsD2zEltF6ueZhW2fgkEh35m3cmIusIn6TbwMpWJJxReMKtBHsw4HhM7nh4gTc3YJCxXr2kGoXudZyw1tq'),
    ('skin-e027a11f0d46', 'AK-47 | Wintergreen', 'weapon_ak47', 'rarity_rare_weapon', 0, 0.75, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwlcK3wjFU6s2jbbBsLPyaDViX0-tzvt47cCW6khUz_W-Ay96seSrBaQcnDJRyTbMDuxTsw9bmNLy0sQPb34JNyn_-jS9N6n51o7FVK4Nkj6A'),
    ('skin-571dcb1f6c86', 'AUG | Bengal Tiger', 'weapon_aug', 'rarity_legendary_weapon', 0.06, 0.8, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwi5Hf9Ttk-_upbbZSLPmUBnPeme1z5LU7F3_gxk9xtj6Em4yveCrDOgIiW5cjRrIL5hnuk9TkM-rr5hue1dxoTofnTA'),
    ('skin-0e56be318449', 'AUG | Eye of Zapems', 'weapon_aug', 'rarity_mythical_weapon', 0, 0.85, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwi5Hf_jdk4OSrerRsM-OsCXWRx9F3peZWQyC0nQlp6m7WyNescHuQOlIiXMd3F7UMtxfuwdSxMunh5waMjdhAzSutj3hBvTErvbhjFS7Ncw'),
    ('skin-25d91e72e4d5', 'AUG | Hot Rod', 'weapon_aug', 'rarity_rare_weapon', 0, 0.08, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwi5Hf_Cxk_feqV6hkJ_iHQDCVkuxz5bY_H3znlhtz5jzTztigeXLBbwRyD8ckTOZbt0G8wNOyZuL8p1uJa1KD__k'),
    ('skin-8c086e8406f0', 'AUG | Lapis Lazuli', 'weapon_aug', 'rarity_mythical_weapon', 0, 1, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwi5Hf_Ddc0P6veK1-H_ySFHKcyNF6ueZhW2frwkUi426Dw9asIHuSbQZxA5VyQ-MPsxjtkNexMOnk4QCL2YxByCn5kGoXuRkVR5wo'),
    ('skin-0ddb388d79ff', 'AUG | Navy Murano', 'weapon_aug', 'rarity_common_weapon', 0, 1, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwi5Hf9Ttk4ue8aapiH_KfG2KvzedxuPUnF3rgl0R-5DjXn4z7Ii_GbQEhC5VzQrNZuxW5l9ayY77g4gDa2tgWmzK-0H0vbAfLTQ'),
    ('skin-93c8fbff4fb5', 'AUG | Radiation Hazard', 'weapon_aug', 'rarity_uncommon_weapon', 0, 0.55, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwi5Hf7jJk4eelbbd5MvmDC1if0-94t-RWTjy0qhEutDWR1N__dX2WOlIoX8N4QOYDu0K6kILuM-m05ASP3YJFz3r3jy0buio_4uYcEf1yDazvhM4'),
    ('skin-54693187ad0f', 'AUG | Spalted Wood', 'weapon_aug', 'rarity_uncommon_weapon', 0, 0.48, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwi5Hf9Ttk6-C3V7NiL_SsAm6Xyfo44-JsFiy3wBkl6miBmNz9IHrEbAZxDZciEO8Kuxbtm93gP-Lgtlbe35UFk3vZ4ja9kg'),
    ('skin-b4a128e52d9e', 'AUG | Wings', 'weapon_aug', 'rarity_rare_weapon', 0, 0.14, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwi5Hf9Ttk6fevfKxoMuOsD3KX_uJ_t-l9AX7qzE5_sGmEw9uoJCrBOgMoDsN2ReMI4EPrm4fvY-m04ASPgt8Uz3_gznQePzx-iqc'),
    ('skin-e668bc5f90c6', 'AWP | BOOM', 'weapon_awp', 'rarity_legendary_weapon', 0.06, 0.28, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf9Ttk7f6vZZt-Kf2DAmKvzedxuPUnTX7mkxhy62iDzYqhdiqXbw4oWZEkE-IDsRa9lIXlMejktFOMi49MmDK-0H2AgUnw_w'),
    ('skin-6c02d562ff70', 'AWP | Desert Hydra', 'weapon_awp', 'rarity_ancient_weapon', 0, 0.6, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf-jFk7uW-V6x0JOKSMWuZxuZi_uA7Syu2w0Ry4mqGzYypeH3DaAEnCpt0FuAK4RjrkoDgMb7mtFfcit5bjXKpX4RFZcA'),
    ('skin-d42f9ca97ef6', 'AWP | Duality', 'weapon_awp', 'rarity_legendary_weapon', 0, 0.8, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf-jFk7uW-V6hkLfKcMXSewOVzj-1gSCGn20p_62-HnN7_cH-XblQjDZYhR-FZsETqmoXjYry2s1DX3d5AyyT62ipXrnE8bpg5yZk'),
    ('skin-278adf18c50e', 'AWP | Graphite', 'weapon_awp', 'rarity_legendary_weapon', 0, 0.12, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf_C9k7OC7ZbRhJc-RHGaGztF6ueZhW2e2k0l2sW_WzN7_cS6SbgV1CsF3TOEI4EOwloGzNLzg5g3fiIpHxC78kGoXuTqeOjwH'),
    ('skin-f787cc672771', 'AWP | Hyper Beast', 'weapon_awp', 'rarity_ancient_weapon', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf_jdk7uW-V6x0MPWBMWWVwP1ij-1gSCGn20pxtm_WzNuoeHKeaFAnCZUiTe5bt0HqxofmZOrm5Q2IjoMQzS_5iShXrnE8NzWs__c'),
    ('skin-42c6a7e245d3', 'AWP | LongDog', 'weapon_awp', 'rarity_ancient_weapon', 0, 1, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf_DVL0P6hZqNpL_esAm6Xyfo44rNtFi_kxhx-4WvWnImoJ3mTblJzDJFzR-QP4EK4m9XjZbvk7lCLiZUFk3u2JoT1UA'),
    ('skin-8af685c49feb', 'AWP | Medusa', 'weapon_awp', 'rarity_ancient_weapon', 0, 1, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf_jdk4veqfbdsH_GEHlicyOl-pK85TC23wk12tWSGnNr6JXqRPVUnA5J5RLIKshS-l4HuYbji7lfajdgU02yg2bOcOBD3'),
    ('skin-7b1ef066823d', 'AWP | Neo-Noir', 'weapon_awp', 'rarity_ancient_weapon', 0, 0.5, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf_jdk7uW-V6poL_6cB3WvzedxuPUnHirrxR4l423SyI39I3KXPwdxWZclQeNZ5EXskYfnNeyw71OMi9lNzDK-0H3r66pOTw'),
    ('skin-ec9d6cd13e48', 'AWP | Pit Viper', 'weapon_awp', 'rarity_mythical_weapon', 0.08, 0.5, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf9Ttk_PyvY6F-K_mdMWuZxuZi_rQ_GS3mxRwk4jvTyNv6eC-RPQV1W5AlTOZb4xLtw9fuNriw51Hd3otbjXKp4cSTTIs'),
    ('skin-66197377b028', 'AWP | Queen''s Gambit', 'weapon_awp', 'rarity_ancient_weapon', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf_DVL0OO7baFjM8-UD2qSyPpJvOhuRz39kUpw42zWntiteSiVaQYhCJJzEeIOukSwl4XmPrmw4VHXjtpExC_33zQJsHjNnJgjQA'),
    ('skin-be9ae71d9e43', 'AWP | Sun in Leo', 'weapon_awp', 'rarity_uncommon_weapon', 0, 0.5, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLwiYbf9Ttk9f2qYaVucs-fB2CY1aAnteVqHCzgkRsh4TnXyY2vIH-QaVcpA5F3TOdct0S_wNO0Zri05wbXlcsbmn9hB4gb'),
    ('skin-0e1e6b491759', 'CZ75-Auto | Army Sheen', 'weapon_cz75a', 'rarity_common_weapon', 0, 0.3, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLyhMG1_B1a4s2veql0H-ObB2mV_uJ_t-l9ASrgl0lzsWSDytatICnDaVQmWZt3Q-MJsxS4m4DgYuuz7w2L3ogRyivgznQeVdjncD8'),
    ('skin-eb5c3a076134', 'CZ75-Auto | Chalice', 'weapon_cz75a', 'rarity_mythical_weapon', 0, 0.1, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLyhMG1_B1a4s28Z71sLM-fB2CY1aBzsrQ5HnyyzBh25jzcyI3_dyqXaFcmC8ByReBZuxi-lYXlMei05FSPlcsbmsOlfuvI'),
    ('skin-56333a38bf41', 'CZ75-Auto | Honey Paisley', 'weapon_cz75a', 'rarity_common_weapon', 0, 0.6, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLyhMG1_B1T9veReKVkM_yWF1iUxP13pN5lRi67gVN2tW3Sntuvd3OROFUoXsB2Q-9Zs0Hqlta0Pujr7waIiYJAxS-sjy0c8G81tBzzAWSY'),
    ('skin-6dbbf1e46f10', 'CZ75-Auto | Midnight Palm', 'weapon_cz75a', 'rarity_uncommon_weapon', 0, 0.5, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLyhMG1_B1I_82-aahgH_6aCW-E_uJ_t-l9ASiwl0lw5z_Unt_9IHqRbwV1X5QmFuJZtxi-l9HuML7htgGN3t1NzSjgznQe0h5WimA'),
    ('skin-a7feff53ac53', 'CZ75-Auto | The Fuschia Is Now', 'weapon_cz75a', 'rarity_legendary_weapon', 0, 0.4, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLyhMG1_B1a4s2ofbduKPmSMWuZxuZi_uM-Sn_hlhgi4D_RnImrJC3COFIoApB3FLUP4RS9mtSzYu_r7wHZjopbjXKpFZZFzGk'),
    ('skin-5fc8e75d4fa5', 'CZ75-Auto | Tuxedo', 'weapon_cz75a', 'rarity_rare_weapon', 0, 0.8, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLyhMG1_B1I4M2heqdsH_yaCW-Ej7lz6Oc9GXC3zEwh4D_VzY36eHvDaQYkXJV3FLMJtEG_kNHiZLmxtAPAy9USE1srPao'),
    ('skin-d1f0620f06f3', 'CZ75-Auto | Xiangliu', 'weapon_cz75a', 'rarity_legendary_weapon', 0, 0.56, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLyhMG1_B1c_M2tcpt-LvGYC3Sv0ftkoO1scCW6khUz_WTcw9r7JH7BOgApApojQuBb5kO5lNO1ZO_h4VaM2o5Gm36s3HgbvH51o7FVgkdxNDg'),
    ('skin-e33988dc3569', 'CZ75-Auto | Yellow Jacket', 'weapon_cz75a', 'rarity_legendary_weapon', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyLyhMG1_B1Y-s2tcvM4Ic-QBmaD1edstfNWQyC0nQlptjjRn9z8cHjBbgB2WccmFOAPukbux9zlP77nsQXf3YxFzSX9iy9AvDErvbgg0Q8tFg'),
    ('skin-48039a85c871', 'Desert Eagle | Calligraffiti', 'weapon_deagle', 'rarity_rare_weapon', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk6_evb6hoH_OSAmuZxvx3tudWQyC0nQlp52rQmNv_IC7DaFR0ApB4QbMKs0W8k9zuPr6xtAGMjoITmymohyMa6jErvbhrxmEjWA'),
    ('skin-3efd2f4af3ac', 'Desert Eagle | Emerald Jörmungandr', 'weapon_deagle', 'rarity_mythical_weapon', 0, 0.5, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk7v-RYqt_Lc-UHGKVz9F6ueZhW2fqzB51sGiGzNqrJXqWbAYmCpJ0RuYDshm_xNPmZuy07wDY3YwXni6okGoXuekvMmaE'),
    ('skin-4d9b6a2f7a10', 'Desert Eagle | Fennec Fox', 'weapon_deagle', 'rarity_legendary_weapon', 0, 0.8, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk6OGRbKFsJ_yWMWGVz-Bzs95lRi67gVN14GvRyt77cnKfagRyXsMiTeUNtRO5kYWyYr7i4lfZgoIUzX722CpO8G81tMpbNfMB'),
    ('skin-6730ed01353f', 'Desert Eagle | Heirloom', 'weapon_deagle', 'rarity_mythical_weapon', 0, 0.8, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk7uORbapqMvGFC2Ovxet3t-1scCW6khUz_W3czNegeXueO1N2WZIkE-RY4EGxlNSxZLnn5gfai4oTniSoiStA6y91o7FVItTkIhw'),
    ('skin-3b1a5d288858', 'Desert Eagle | Meteorite', 'weapon_deagle', 'rarity_rare_weapon', 0, 0.18, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk7v-Ra7Z0M-SSAmuZ2-tyj-VoXSKMmRQguynLyN-qIH3Daw4mCZR3EeBbsUO-l4a2Prvm7gzWg4MXnymq2H8Yui9usfFCD_RyA7Mmlw'),
    ('skin-369bc4160c35', 'Desert Eagle | Midnight Storm', 'weapon_deagle', 'rarity_uncommon_weapon', 0, 0.75, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk7v-Re6FsM-ScHGqvzedxuPUnGXC3kR904myGyd79eXmUZwYlDsNyQe4JtkWxx9LgYuPrsVaNg99HzDK-0H3GwZY3mA'),
    ('skin-75138a0c07b3', 'Desert Eagle | Naga', 'weapon_deagle', 'rarity_mythical_weapon', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk7uORbKFsJ_yWMWmRxu9JvOhuRz39zEx06jjWm4n8Ii6WPFQhA5YjE7MJskPrwdTuZb7htlHbg9oTzCn2hjQJsHhQd9ynBw'),
    ('skin-d13cfff64bcd', 'Desert Eagle | Pilot', 'weapon_deagle', 'rarity_mythical_weapon', 0, 1, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk7uOReK1hL-SsCmKRxuJzj-1gSCGn2x8jtWncyIupJH2TPwYlCJZyF-Rct0XplNfiYuy2tAeIiItEz36ointXrnE8Ks-4_Fs'),
    ('skin-be36aa1159cb', 'Desert Eagle | Sputnik', 'weapon_deagle', 'rarity_rare_weapon', 0, 0.5, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk_OKRe7RsI_WBD2SV_ux6peRWQyC0nQlp5W6Hydz_In7CPQMjWcYmQrZZ5xLumtCxZrnhsQ2I3dkTmCz5jyoaujErvbhRuDcF4A'),
    ('skin-544a3d0462c1', 'Desert Eagle | Starcade', 'weapon_deagle', 'rarity_legendary_weapon', 0, 0.75, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk7OeRb6hkNOSWHFiUxO9xvORWQyC0nQlpsD_SnN79JX2WbQ8pXMNwRO5ZsRK8lt21Nb7r4wPXgtgWmCz7hylJ6jErvbgNUrm8Kg'),
    ('skin-dff5f10fed23', 'Desert Eagle | Sunset Storm 弐', 'weapon_deagle', 'rarity_mythical_weapon', 0, 0.75, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk7v-Re6FsM-ScHGqv0uZ5uu5WQyC0nQlp4DiDyov6JH7FZgAmX5N5F-RZ5hntw9HlNuPkswLa2d1NzCv63S0cvTErvbieIVxaew'),
    ('skin-708b065ba04a', 'Desert Eagle | Tilted', 'weapon_deagle', 'rarity_uncommon_weapon', 0, 0.75, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk7OeRZ7JoMuCSHXSvwP9jsd5tSii0mRgYvzSCkpu3cH-UOgV2D8RyQrMKsRW-mtWyPunr4VeNjIhMmX6ojigY7y9v5ehUA71lpPMO4MWI5A'),
    ('skin-612659d976ea', 'Desert Eagle | Urban Rubble', 'weapon_deagle', 'rarity_rare_weapon', 0, 0.5, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL1m5fn8Sdk5-uRfqV_KfOSA2iv1Px0se9WQyC0nQlp52nWmduhIn-QaQIpX5RyF-ZY5BS4l9TjZOPmsleN34wWnir73yJI7zErvbj27zddPg'),
    ('skin-94f44ac08438', 'Dual Berettas | Angel Eyes', 'weapon_elite', 'rarity_mythical_weapon', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1f-vOiV6FhKeSWMWWZw-J_s-BlcCi9khgrjDGMnYftb32WZlN1W8B5R7UN50brwYDlPrm3s1CPjYoXmCn3hnlJuCpi574EAqA7uvqAcmHsw_M'),
    ('skin-ddc4aeda27ca', 'Dual Berettas | Anodized Navy', 'weapon_elite', 'rarity_rare_weapon', 0, 0.08, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1a4c2gabJ0H_yaCW-Ej7ci4blsTi_kwkki62yAnN6tcHLGZg4iAsF1FLULuhPuxtTiMOnn4gzAy9USUx32_HM'),
    ('skin-6f46742a68e4', 'Dual Berettas | Balance', 'weapon_elite', 'rarity_rare_weapon', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1c_M2qfaVhH_WfB3OV0tFkv_JscCW6khUz_W2Dyon_dimePA8lWJclQrMJthm-kYW2NbzrtQ3eioJCnyWo33wa7Hl1o7FV2r7YJY0'),
    ('skin-df294c189613', 'Dual Berettas | Cartel', 'weapon_elite', 'rarity_rare_weapon', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1a_s2qfaVhIvWBC3OEwP1Js-B7Wyy_qhEutDWR1I38I3yROgAmDZIjFuEJ50S6lNLvMuKx5lPbj9gRySz92HhKuiZp5ekcEf1yPnX3Fyc'),
    ('skin-87624ab1abed', 'Dual Berettas | Contractor', 'weapon_elite', 'rarity_common_weapon', 0.06, 0.8, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1I4M2-ZadSLPmUBnPekb8g5LI8Hyi2l01z42Tdmdj9cXiRaA4jXJp4E7YJ4Ra8lILmP-7itBue1dzkV1WWjA'),
    ('skin-e019fef33708', 'Dual Berettas | Demolition', 'weapon_elite', 'rarity_mythical_weapon', 0.26, 0.6, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1I4M26aapqJeKaAGKvzOtyufRkASrhkEV-sWXRy4qudH-XbAJ1WZF1E7EDt0G8k4e2M-_q5FOLi4NHzX7gznQeYfmGzpI'),
    ('skin-f6e2834cc427', 'Dual Berettas | Dezastre', 'weapon_elite', 'rarity_mythical_weapon', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1c_M2qfaVhH_WfB3OV0tFytftoXD2hkCIrujqNjsH4c3qeOgR2XpJzFOcD4BK_m4HmN7mx5wGIjthDxHn23yhLv31u6u4HT-N7rWmjRO8T'),
    ('skin-2643362b3ca1', 'Dual Berettas | Elite 1.6', 'weapon_elite', 'rarity_rare_weapon', 0, 0.7, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1c_M2qfaVhH_WfB3OV0tF1vOB6XCCwqhEutDWR1Ir4JS2UbQRxW5J5QLICsxi8ld3mY7jq4AeKj99FzCSsiy1M5y9q6r0cEf1yqEZuIxI'),
    ('skin-5eadf3687ff5', 'Dual Berettas | Hemoglobin', 'weapon_elite', 'rarity_mythical_weapon', 0, 0.2, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1a4s2he7dkJumsHGKU_uJ_t-l9ASjjxEgm4mWHzYuhdi-RPVByD5pxF-ULshS6xofjMrzgs1eIiIxHnnrgznQe0T5dj0k'),
    ('skin-8300a7de7ac6', 'Dual Berettas | Hydro Strike', 'weapon_elite', 'rarity_mythical_weapon', 0, 0.801418, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1f-vOiV6FhKeSWMW-Jxfx5j_J9XSC4kCIrujqNjsGgeHrGa1B2W5t1Q7NetkOwk4C2Ybzq4FDWjI0TzS6viilLv3tp6rwLT-N7rWtjCU_P'),
    ('skin-21943029cea7', 'Dual Berettas | Moon in Libra', 'weapon_elite', 'rarity_common_weapon', 0, 0.5, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1T9s20Z6BkIfPCMWuZxuZi_rFtFnC1zB9-tW_cz9z6dnvEbw4jD5MiRbMDs0Xqm9G1Ybvgs1bc3oJbjXKpy-pewO4'),
    ('skin-8ec2f49d34a9', 'Dual Berettas | Oil Change', 'weapon_elite', 'rarity_common_weapon', 0, 0.5, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1I_82rZqNkLvWsCm6C1fdJvOhuRz39x0txtzuHn9j_cn6VbVMiCpJ4Q-MCuhDukYXnN-7q4wTbjIlGzij9jzQJsHgVbYzf3Q'),
    ('skin-f52c5b815155', 'Dual Berettas | Shred', 'weapon_elite', 'rarity_rare_weapon', 0, 0.5, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL0kp_0-B1I_82rZK15JeOsGW6e1etkj_NoRi22hyIrujqNjsGrJ3rGbQAgDsEhE-YJ5he7w9TgZOnrtgWI2oNNxCv6hixP7SZitrpRT-N7rUuDq4Qp'),
    ('skin-3cc5305a5141', 'FAMAS | Afterimage', 'weapon_famas', 'rarity_legendary_weapon', 0.02, 0.4, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3n5vh7h1Y-s2seqtmJf6sHmaEydFwsexoXBa_nBovp3PQn46ucH_COwcoCMchTe4CshG7loG2NrmztFTajoIXyiitiCpLvSk6_a9cBkMHi1qM'),
    ('skin-f9f850e1e389', 'FAMAS | Byproduct', 'weapon_famas', 'rarity_common_weapon', 0, 0.55, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3n5vh7h1T9veRbq1_JeecHGyv0e9is-lsXBa1lBAmoAKJk4jxNWWUaVN2DsB5Re4D4BLuxoDvP-PmsQffioJFnnqv3y1A7C9r5-tUUPd35OSJ2E5Oe0pX'),
    ('skin-5f1459fc89ae', 'FAMAS | Decommissioned', 'weapon_famas', 'rarity_rare_weapon', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3n5vh7h1Y-s2oaalsM8-dG2yV_vpzvvJgQCeMmRQguynLnouqJC-VbwciD5J3QORYshftkIXlPuzrtlCP2NlCySmvin9B7Xo_5_FCD_RaCEWnyQ'),
    ('skin-feb04bb1e0da', 'FAMAS | Half Sleeve', 'weapon_famas', 'rarity_uncommon_weapon', 0, 1, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3n5vh7h1c_M2paaloIuKWCliWwON3o95lRi67gVN35TyBy42pcS6ROAUkWJJ3FOMK50TswNzjPuPh71fYjYoWmX_33CtB8G81tAX5qatv'),
    ('skin-c93cab7179a8', 'FAMAS | Hexane', 'weapon_famas', 'rarity_rare_weapon', 0, 0.4, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3n5vh7h1T9s2sZLFoKPWLMWuZxuZi_udoFn-2wBh04GXXnIr6dS2RbwUnDZNxQ-8D50OwkdK1ZOzi41OPiI9bjXKpn0lbjaM'),
    ('skin-4d0cb66e0e31', 'FAMAS | Neural Net', 'weapon_famas', 'rarity_mythical_weapon', 0, 0.6, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3n5vh7h1a4s2oaalsM8-XAXOD_uJ_t-l9AX_lzB8ltmXcnoqvInjEPQEoC5AjELRY4Rm_lIDmM7zlsQ2L3YsQxHngznQe8yNao04'),
    ('skin-c89faba1f03b', 'FAMAS | Night Borre', 'weapon_famas', 'rarity_common_weapon', 0, 0.55, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3n5vh7h1I_82lZqt5M8-RAnKV_uJ_t-l9AXHrxEV-sT-Ez9j7eHuVPQQgXpIhEOQPtxa_wd3gZbnm4QHXi49FxCXgznQeEWoLaGo'),
    ('skin-eb2b0b6bcfd8', 'FAMAS | Palm', 'weapon_famas', 'rarity_common_weapon', 0, 0.75, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3n5vh7h1I__2ReKVhLc-fB2CY1aB06LgwSX_qkx914G7UyI2hI3KfaQYhWMRzRbMMshS8wYLkZenk51bdlcsbmgtj5aMJ'),
    ('skin-4903c02b2512', 'Five-SeveN | Anodized Gunmetal', 'weapon_fiveseven', 'rarity_common_weapon', 0, 0.08, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3l4Dl7idN6vyRaapSJ-WdA2KEwOJJsvNoWSaMmRQguynLy9v_J3qTPAYmX8Z5F-YCskG5xtHgNe22sgTYjIIXmSX5jX5L6Ck-t_FCD_SvybkrEQ'),
    ('skin-f0c6c7583a15', 'Five-SeveN | Autumn Thicket', 'weapon_fiveseven', 'rarity_common_weapon', 0, 0.636986, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3l4Dl7idN6vyRe6tiH_KBD2mTyetlj-1gSCGn2xsl5Tvdm9itJy_DaFUoDJYhRuVZsBm9lobiNeiz71HcgoNGyHr4jypXrnE8g0nYtGk'),
    ('skin-31de22ad9746', 'Five-SeveN | Buddy', 'weapon_fiveseven', 'rarity_mythical_weapon', 0, 0.55, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3l4Dl7idN6vyRa7FSJvmFC3SV1-t4j-Z6SHCMmRQguynLw4r9IHiRbFdzA8FzELYL4xntw9e1Mu7q5laMjN5AzXiqinxI6iw_t_FCD_TZbg2oLg'),
    ('skin-133e4c36778f', 'Five-SeveN | Case Hardened', 'weapon_fiveseven', 'rarity_mythical_weapon', 0, 1, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3l4Dl7idN6vyRabVSL_mfC2OvzedxuPUnH3C1kRsi4jiAw4qtdXjCO1V2WcZxF-EO5xLsxtHmMeKw5g3fit4TnDK-0H1W4XC76Q'),
    ('skin-36008b7f9240', 'Five-SeveN | Contractor', 'weapon_fiveseven', 'rarity_common_weapon', 0.06, 0.8, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3l4Dl7idN6vyRe6tSMP2QMWuZxuZi_rRtTXjkxE115DjdmNn7ciieaVAkAsN4ELVc40Htx4fmPrng51DXj95bjXKpZ_EmD5Y'),
    ('skin-2e2b5cf9fae7', 'Five-SeveN | Fairy Tale', 'weapon_fiveseven', 'rarity_legendary_weapon', 0.02, 0.9, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3l4Dl7idN6vyRa7FSJvmFC1iDxPhzvt5tRiihjCIrujqNjsGtdi-UbVUgXJAlRrFfuxi-lNbuPr7ltA3cjtkRzyit2H8c7H1t4O9TT-N7rZbBTJfn'),
    ('skin-42a677e4f00a', 'Five-SeveN | Flame Test', 'weapon_fiveseven', 'rarity_rare_weapon', 0, 0.65, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3l4Dl7idN6vyRb7dSJvmFC3SV1-t4j-lmWxahmhkYpTSKlortHifOOV5kFJt1FOVYsBC_lobmNe3q4AOK3dhDnimrhyoa7i9ssO4CU6F0rvWBiwvfcepqcNk1MwM'),
    ('skin-2cf756866c61', 'Five-SeveN | Jungle', 'weapon_fiveseven', 'rarity_common_weapon', 0.06, 0.8, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3l4Dl7idN6vyRe6tSKuWdCWuV_uJ_t-l9AXy3wEok5G6Gw9uocnKfbQRzXpJzQ-Ne4BLsm9LnNrzk7wWKiIxNxSngznQeNadjO4s'),
    ('skin-b2a5203033ee', 'Five-SeveN | Monkey Business', 'weapon_fiveseven', 'rarity_legendary_weapon', 0.1, 0.9, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3l4Dl7idN6vyRa7FSJvmFC3SV1-t4j-NoQSi9lCIrujqNjsGheXmXPQcoWMFzEO5ZtUOwkILjY7yzsg3ci91DySiohn4buCht4eYET-N7rZVO80Su'),
    ('skin-64f26cedec6c', 'Five-SeveN | Withered Vine', 'weapon_fiveseven', 'rarity_uncommon_weapon', 0, 0.5, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL3l4Dl7idN6vyRe7RSLf-BAViExPZiue1scDmmhw0rtgKcn4P1Ljz4Ml93UtZuReJcshe5m9HuYunhsQ3dgowWnCqviSgduC1q5OgGBKN0r6Le2gnHZKp9v8fcyxvZMw'),
    ('skin-c9fe23913c83', 'G3SG1 | Ancient Ritual', 'weapon_g3sg1', 'rarity_uncommon_weapon', 0, 0.76, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL2zYXnrB1a4s2vZqdkJf6HMXCZz-tJvOhuRz39zE5ysWjSyterJX-VZ1UgX8EhTeVf5EOxlN3jYemwsw3WjtgQzi7-2zQJsHjSk9PLGw'),
    ('skin-89ea65b63946', 'G3SG1 | Chronos', 'weapon_g3sg1', 'rarity_mythical_weapon', 0, 0.4, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL2zYXnrB1Y-s2tYLZiLv-AMWDD0uknj-1gSCGn20R1sG3dyt2qdyiWbwB2A8R0QeJcska6x9znNurrsgWNjooWxX37iyhXrnE8dtReaHc'),
    ('skin-4b2f09d6708c', 'G3SG1 | Jungle Dashed', 'weapon_g3sg1', 'rarity_common_weapon', 0.06, 0.8, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL2zYXnrB1I_826abRoH-ObAXWE_uRjvuZlSha_nBovp3PRz92tJSrFOw4oAsYmFucLsxaxkdfiNejj5gPX349BmXmqhnlPun5i_a9cBim8k1Zw'),
    ('skin-844716d091ce', 'G3SG1 | New Roots', 'weapon_g3sg1', 'rarity_rare_weapon', 0, 0.55, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL2zYXnrB1I_82jZ7ZiH_OSHHGZz-lJvOhuRz2xmQgijDGMnYftby2eOgEiDsMmReUDs0G5m4fhM7zm4ADY2d9FzyT_33kfvylp4utQV6E7uvqAlSn4mj4'),
    ('skin-5b81f5848973', 'G3SG1 | Red Jasper', 'weapon_g3sg1', 'rarity_common_weapon', 0, 0.637288, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL2zYXnrB1I4P2Rb_d-J6GsGmidwPp5j-1gSCGn20Ql62_Tztz8dymWPwYoXpYjQ-8Ds0TpmoHnYbzh51aKjYhBzXn23CpXrnE8L3fMNjQ'),
    ('skin-00b8673938d7', 'G3SG1 | Stinger', 'weapon_g3sg1', 'rarity_mythical_weapon', 0, 0.7, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL2zYXnrB1c_M2pO7dqcc-FB3eV09Fvte1lQD6MmRQguynLyo6rdH-RPAZ0D8chQeIL50TukdK2P-_rtFPejN8WmH34jylJvHtq5fFCD_TvHmnxYA'),
    ('skin-6dc36be1c90e', 'Galil AR | Aqua Terrace', 'weapon_galilar', 'rarity_rare_weapon', 0, 0.7, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL2n5rp8SNJ0POjV6NoL_2WGnWZwtFlpOR5XBa_nBovp3Pdzo6hcH6Ta1RxWZslRuYC4xG9x4bgP-zj4wfY2YoQzyT43XhA7Shq_a9cBkjd5CSZ'),
    ('skin-81dd750d8bc9', 'Galil AR | Cerberus', 'weapon_galilar', 'rarity_mythical_weapon', 0, 0.9, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL2n5rp8SNJ0PG7V6doMvKBG3Svxu96ue1WQyC0nQlpsTjVzdb8IH-UOw8lX8B5EeYJ40a8k4XnPuvqsgzYjt0QnCyqh3wb7DErvbjusqqqdw'),
    ('skin-5224ccf55371', 'Galil AR | Eco', 'weapon_galilar', 'rarity_legendary_weapon', 0.1, 0.85, TRUE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL2n5rp8SNJ0PG7V6NsLPmfMWKTztF6ueZhW2exwExw4WrcyImrcHmTbQAlWcQkQudYt0O5lNfgP-nh5AOL3otAziz7kGoXua-HTb4P'),
    ('skin-6d3d5d849392', 'Galil AR | Grey Smoke', 'weapon_galilar', 'rarity_common_weapon', 0, 0.6, FALSE, TRUE, 'https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu5Dx60noTyL2n5rp8SNJ0OGha6xSIvycHGWvw_lJt-BlRiWyhyIrujqNjsH9dimTZgAmCMMhRuEL5xCxkNa0Pum3sgzX3osWyH362ixL7HlqtehUT-N7rUWzKN8P');

INSERT INTO account (account_id, benutzername, passwort, email, kontostand) VALUES
    (1, 'test',  'test', 'emir@example.com',   5200.00),
    (2, 'skinqueen',    'qwerty', 'queen@example.com',  1350.50),
    (3, 'awp_god',      'abcdef', 'awp@example.com',    8900.00),
    (4, 'silver_elite', '1a2b3c4d', 'silver@example.com',   42.10),
    (5, 'knife_hunter', 'passwort', 'hunter@example.com',  760.00),
    (6, 'emir_trader', '1234567890', 'test@example.com', 1459.00);

INSERT INTO inventar (inventar_id, skin_id, float_value, is_stattrak, is_souvenir) VALUES
    (1,  'skin-9197715f9f3f', 0.12345, FALSE, FALSE),  -- AK-47 | Aphrodite
    (2,  'skin-ba052cf18c66', 0.03210, TRUE,  FALSE),  -- AK-47 | Bloodsport
    (3,  'skin-2599a8720f89', 0.25000, FALSE, FALSE),  -- AK-47 | Fire Serpent
    (4,  'skin-f787cc672771', 0.45678, TRUE,  FALSE),  -- AWP | Hyper Beast
    (5,  'skin-8af685c49feb', 0.08000, FALSE, TRUE),   -- AWP | Medusa
    (6,  'skin-e668bc5f90c6', 0.07500, FALSE, FALSE),  -- AWP | BOOM
    (7,  'skin-571dcb1f6c86', 0.30000, FALSE, FALSE),  -- AUG | Bengal Tiger
    (8,  'skin-75138a0c07b3', 0.01500, TRUE,  FALSE),  -- Desert Eagle | Naga
    (9,  'skin-3b1a5d288858', 0.05000, FALSE, TRUE),   -- Desert Eagle | Meteorite
    (10, 'skin-f9f850e1e389', 0.40000, FALSE, FALSE),  -- FAMAS | Byproduct
    (11, 'skin-0e1e6b491759', 0.15000, FALSE, FALSE),  -- CZ75-Auto | Army Sheen
    (12, 'skin-5224ccf55371', 0.60000, TRUE,  FALSE);  -- Galil AR | Eco

INSERT INTO besitzt (inventar_id, skin_id, account_id) VALUES
    (1,  'skin-9197715f9f3f', 1),
    (2,  'skin-ba052cf18c66', 1),
    (3,  'skin-2599a8720f89', 2),
    (4,  'skin-f787cc672771', 2),
    (5,  'skin-8af685c49feb', 1),  -- von Account 3 an Account 1 verkauft (Angebot 2)
    (6,  'skin-e668bc5f90c6', 3),
    (7,  'skin-571dcb1f6c86', 4),
    (8,  'skin-75138a0c07b3', 5),  -- von Account 4 an Account 5 verkauft (Angebot 3)
    (9,  'skin-3b1a5d288858', 5),
    (10, 'skin-f9f850e1e389', 5),
    (11, 'skin-0e1e6b491759', 1),
    (12, 'skin-5224ccf55371', 2);

INSERT INTO angebote (angebot_id, preis, status, erstellt_am, verkauft_am) VALUES
    (1, 1850.00, 'aktiv',     '2026-11-20', NULL),
    (2, 4200.00, 'verkauft',  '2026-11-02', '2026-11-05'),
    (3,   95.50, 'verkauft',  '2026-11-10', '2026-11-12'),
    (4,  320.00, 'storniert', '2026-11-15', NULL),
    (5,  290.00, 'aktiv',     '2026-11-25', NULL),  -- gleicher Skin wie Angebot 4, neu eingestellt
    (6,   12.80, 'aktiv',     '2026-12-01', NULL),
    (7,    0.45, 'aktiv',     '2026-12-03', NULL);

INSERT INTO verkauft (angebot_id, verkaeufer_id) VALUES
    (1, 1),
    (2, 3),
    (3, 4),
    (4, 2),
    (5, 2),
    (6, 5),
    (7, 1);

INSERT INTO kauft (angebot_id, kaeufer_id) VALUES
    (2, 1),
    (3, 5);

INSERT INTO wird_verkauft (angebot_id, inventar_id, skin_id) VALUES
    (1, 2,  'skin-ba052cf18c66'),
    (2, 5,  'skin-8af685c49feb'),
    (3, 8,  'skin-75138a0c07b3'),
    (4, 4,  'skin-f787cc672771'),
    (5, 4,  'skin-f787cc672771'),
    (6, 10, 'skin-f9f850e1e389'),
    (7, 11, 'skin-0e1e6b491759');

-- ==========================================
-- ERWEITERUNG: mehr Inventar + mehr Angebote von verschiedenen Accounts
-- ==========================================

-- Neues Inventar (IDs 13-36)
INSERT INTO inventar (inventar_id, skin_id, float_value, is_stattrak, is_souvenir) VALUES
    -- Account 1 (test)
    (13, 'skin-a92d1a70ebc1', 0.21000, FALSE, FALSE),  -- AK-47 | Breakthrough
    (14, 'skin-d42f9ca97ef6', 0.09500, TRUE,  FALSE),  -- AWP | Duality
    (15, 'skin-6730ed01353f', 0.33000, FALSE, FALSE),  -- Desert Eagle | Heirloom
    -- Account 2 (skinqueen)
    (16, 'skin-2faa35fd1c44', 0.18000, FALSE, FALSE),  -- AK-47 | Panthera onca
    (17, 'skin-3cc5305a5141', 0.11000, TRUE,  FALSE),  -- FAMAS | Afterimage
    (18, 'skin-4d0cb66e0e31', 0.27000, FALSE, FALSE),  -- FAMAS | Neural Net
    -- Account 3 (awp_god)
    (19, 'skin-6c02d562ff70', 0.14000, FALSE, FALSE),  -- AWP | Desert Hydra
    (20, 'skin-278adf18c50e', 0.04800, TRUE,  FALSE),  -- AWP | Graphite
    (21, 'skin-7b1ef066823d', 0.22000, FALSE, FALSE),  -- AWP | Neo-Noir
    (22, 'skin-ec9d6cd13e48', 0.19000, FALSE, FALSE),  -- AWP | Pit Viper
    (23, 'skin-be9ae71d9e43', 0.35000, FALSE, FALSE),  -- AWP | Sun in Leo
    -- Account 4 (silver_elite)
    (24, 'skin-0ddb388d79ff', 0.52000, FALSE, FALSE),  -- AUG | Navy Murano
    (25, 'skin-93c8fbff4fb5', 0.31000, FALSE, FALSE),  -- AUG | Radiation Hazard
    (26, 'skin-54693187ad0f', 0.12000, FALSE, FALSE),  -- AUG | Spalted Wood
    (27, 'skin-0e56be318449', 0.44000, FALSE, FALSE),  -- AUG | Eye of Zapems
    -- Account 5 (knife_hunter)
    (28, 'skin-1e9f98a04b79', 0.07000, TRUE,  FALSE),  -- AK-47 | Frontside Misty
    (29, 'skin-af287037575b', 0.38000, FALSE, FALSE),  -- AK-47 | Predator
    (30, 'skin-be36aa1159cb', 0.16000, FALSE, FALSE),  -- Desert Eagle | Sputnik
    (31, 'skin-544a3d0462c1', 0.29000, FALSE, FALSE),  -- Desert Eagle | Starcade
    -- Account 6 (emir_trader)
    (32, 'skin-5fd3ee42a6c4', 0.24000, TRUE,  FALSE),  -- AK-47 | Case Hardened
    (33, 'skin-133e4c36778f', 0.13000, TRUE,  FALSE),  -- Five-SeveN | Case Hardened
    (34, 'skin-eb5c3a076134', 0.06000, FALSE, FALSE),  -- CZ75-Auto | Chalice
    (35, 'skin-5eadf3687ff5', 0.09000, TRUE,  FALSE),  -- Dual Berettas | Hemoglobin
    (36, 'skin-6dc36be1c90e', 0.41000, FALSE, FALSE);  -- Galil AR | Aqua Terrace

-- Besitzer (bei bereits verkauften Angeboten steht hier der Käufer)
INSERT INTO besitzt (inventar_id, skin_id, account_id) VALUES
    (13, 'skin-a92d1a70ebc1', 1),
    (14, 'skin-d42f9ca97ef6', 1),
    (15, 'skin-6730ed01353f', 3),  -- von Account 1 an Account 3 verkauft (Angebot 27)
    (16, 'skin-2faa35fd1c44', 2),
    (17, 'skin-3cc5305a5141', 2),
    (18, 'skin-4d0cb66e0e31', 3),  -- von Account 2 an Account 3 verkauft (Angebot 24)
    (19, 'skin-6c02d562ff70', 3),
    (20, 'skin-278adf18c50e', 3),
    (21, 'skin-7b1ef066823d', 3),
    (22, 'skin-ec9d6cd13e48', 6),  -- von Account 3 an Account 6 verkauft (Angebot 21)
    (23, 'skin-be9ae71d9e43', 3),
    (24, 'skin-0ddb388d79ff', 4),
    (25, 'skin-93c8fbff4fb5', 4),
    (26, 'skin-54693187ad0f', 2),  -- von Account 4 an Account 2 verkauft (Angebot 22)
    (27, 'skin-0e56be318449', 4),
    (28, 'skin-1e9f98a04b79', 5),
    (29, 'skin-af287037575b', 1),  -- von Account 5 an Account 1 verkauft (Angebot 23)
    (30, 'skin-be36aa1159cb', 5),
    (31, 'skin-544a3d0462c1', 6),  -- von Account 5 an Account 6 verkauft (Angebot 25)
    (32, 'skin-5fd3ee42a6c4', 6),
    (33, 'skin-133e4c36778f', 6),
    (34, 'skin-eb5c3a076134', 6),
    (35, 'skin-5eadf3687ff5', 5),  -- von Account 6 an Account 5 verkauft (Angebot 26)
    (36, 'skin-6dc36be1c90e', 6);

-- Neue Angebote (IDs 8-31)
INSERT INTO angebote (angebot_id, preis, status, erstellt_am, verkauft_am) VALUES
    -- aktiv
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
    -- verkauft
    (21,  310.00, 'verkauft',  '2026-11-18', '2026-11-20'),
    (22,    2.10, 'verkauft',  '2026-11-22', '2026-11-23'),
    (23,   38.00, 'verkauft',  '2026-11-25', '2026-11-27'),
    (24,   95.00, 'verkauft',  '2026-12-01', '2026-12-02'),
    (25,  150.00, 'verkauft',  '2026-12-02', '2026-12-04'),
    (26,   60.00, 'verkauft',  '2026-12-03', '2026-12-05'),
    (27,  520.00, 'verkauft',  '2026-12-06', '2026-12-08'),
    -- storniert
    (28,  700.00, 'storniert', '2026-11-28', NULL),
    (29,    8.50, 'storniert', '2026-12-04', NULL),
    (30,  999.00, 'storniert', '2026-12-09', NULL),
    (31,  850.00, 'aktiv',     '2026-12-10', NULL);  -- gleicher Skin wie Angebot 30, neu eingestellt

-- Verkäufer
INSERT INTO verkauft (angebot_id, verkaeufer_id) VALUES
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
    (31, 6);

-- Käufer (nur bei verkauften Angeboten)
INSERT INTO kauft (angebot_id, kaeufer_id) VALUES
    (21, 6),
    (22, 2),
    (23, 1),
    (24, 3),
    (25, 6),
    (26, 5),
    (27, 3);

-- Welches Inventar-Item wird in welchem Angebot verkauft
INSERT INTO wird_verkauft (angebot_id, inventar_id, skin_id) VALUES
    (8,  13, 'skin-a92d1a70ebc1'),
    (9,  16, 'skin-2faa35fd1c44'),
    (10, 19, 'skin-6c02d562ff70'),
    (11, 20, 'skin-278adf18c50e'),
    (12, 24, 'skin-0ddb388d79ff'),
    (13, 25, 'skin-93c8fbff4fb5'),
    (14, 28, 'skin-1e9f98a04b79'),
    (15, 32, 'skin-5fd3ee42a6c4'),
    (16, 34, 'skin-eb5c3a076134'),
    (17, 17, 'skin-3cc5305a5141'),
    (18, 21, 'skin-7b1ef066823d'),
    (19, 30, 'skin-be36aa1159cb'),
    (20, 14, 'skin-d42f9ca97ef6'),
    (21, 22, 'skin-ec9d6cd13e48'),
    (22, 26, 'skin-54693187ad0f'),
    (23, 29, 'skin-af287037575b'),
    (24, 18, 'skin-4d0cb66e0e31'),
    (25, 31, 'skin-544a3d0462c1'),
    (26, 35, 'skin-5eadf3687ff5'),
    (27, 15, 'skin-6730ed01353f'),
    (28, 23, 'skin-be9ae71d9e43'),
    (29, 27, 'skin-0e56be318449'),
    (30, 33, 'skin-133e4c36778f'),
    (31, 33, 'skin-133e4c36778f');


SELECT setval('account_account_id_seq',   (SELECT MAX(account_id)  FROM account));
SELECT setval('inventar_inventar_id_seq', (SELECT MAX(inventar_id) FROM inventar));
SELECT setval('angebote_angebot_id_seq',  (SELECT MAX(angebot_id)  FROM angebote));