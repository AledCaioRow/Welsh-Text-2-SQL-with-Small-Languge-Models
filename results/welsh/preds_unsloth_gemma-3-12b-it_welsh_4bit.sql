SELECT count(*) FROM clwb
SELECT COUNT(*) FROM clwb
SELECT enw FROM clwb ORDER BY id_clwb ASC
SELECT enw FROM clwb ORDER BY id_clwb
SELECT rheolwr, capten FROM clwb
SELECT rheolwr, capten FROM clwb
SELECT DISTINCT enw FROM clwb WHERE gwneuthurwr != 'Nike'
SELECT enw FROM clwb WHERE gwneuthurwr IS NOT 'Nike'
SELECT enw FROM chwaraewr ORDER BY nifer_buddugoliaethau ASC
SELECT enw FROM chwaraewr ORDER BY nifer_buddugoliaethau ASC
SELECT enw FROM chwaraewr ORDER BY enillion DESC LIMIT 1
SELECT enw FROM chwaraewr ORDER BY enillion DESC LIMIT 1
SELECT DISTINCT gwlad FROM chwaraewr WHERE enillion > 1200000
SELECT DISTINCT Gwlad FROM chwaraewr WHERE Enillion > 1200000
SELECT gwlad FROM chwaraewr WHERE nifer_buddugoliaethau > 2 ORDER BY enillion DESC LIMIT 1
SELECT Gwlad FROM chwaraewr WHERE nifer_buddugoliaethau > 2 ORDER BY enillion DESC LIMIT 1
SELECT T1.enw, T2.enw FROM chwaraewr AS T1 INNER JOIN clwb AS T2 ON T1.id_clwb = T2.id_clwb
SELECT T1.enw, T2.enw FROM chwaraewr AS T1 INNER JOIN clwb AS T2 ON T1.id_clwb = T2.id_clwb
SELECT DISTINCT T1.enw FROM clwb AS T1 INNER JOIN chwaraewr AS T2 ON T1.id_clwb = T2.id_clwb WHERE T2.nifer_buddugoliaethau > 2
SELECT DISTINCT T1.enw FROM clwb AS T1 INNER JOIN chwaraewr AS T2 ON T1.id_clwb = T2.id_clwb WHERE T2.enillion > 2
SELECT T1.enw FROM chwaraewr AS T1 INNER JOIN clwb AS T2 ON T1.id_clwb = T2.id_clwb WHERE T2.rheolwr = 'Sam Allardyce'
SELECT T1.enw FROM chwaraewr AS T1 INNER JOIN clwb AS T2 ON T1.id_clwb = T2.id_clwb WHERE T2.rheolwr = 'Sam Allardyce'
SELECT T1.enw FROM clwb AS T1 INNER JOIN chwaraewr AS T2 ON T1.id_clwb = T2.id_clwb GROUP BY T1.id_clwb ORDER BY AVG(T2.enillion) DESC
SELECT T1.enw FROM clwb AS T1 INNER JOIN chwaraewr AS T2 ON T1.id_clwb = T2.id_clwb GROUP BY T1.id_clwb ORDER BY AVG(T2.enillion) DESC
SELECT Gwneuthurwr, COUNT(id_clwb) FROM clwb GROUP BY Gwneuthurwr
SELECT COUNT(DISTINCT id_clwb) FROM clwb WHERE gwneuthurwr IS NOT NULL
SELECT gwneuthurwr FROM clwb GROUP BY gwneuthurwr ORDER BY COUNT(*) DESC LIMIT 1
SELECT gwneuthurwr FROM clwb GROUP BY gwneuthurwr ORDER BY COUNT(*) DESC LIMIT 1
SELECT Gwneuthurwr FROM clwb GROUP BY Gwneuthurwr HAVING COUNT(DISTINCT id_clwb) > 1
SELECT gwneuthurwr FROM clwb GROUP BY gwneuthurwr HAVING COUNT(id_clwb) > 1
SELECT Gwlad FROM chwaraewr GROUP BY Gwlad HAVING COUNT(*) > 1
SELECT gwlad FROM chwaraewr GROUP BY gwlad HAVING COUNT(*) > 1
SELECT enw FROM clwb WHERE id_clwb NOT IN (SELECT id_clwb FROM chwaraewr)
SELECT enw FROM clwb WHERE id_clwb NOT IN (SELECT id_clwb FROM chwaraewr)
SELECT DISTINCT Gwlad FROM chwaraewr WHERE Enillion > 1400000 UNION SELECT DISTINCT Gwlad FROM chwaraewr WHERE Enillion < 1100000
SELECT DISTINCT gwlad FROM chwaraewr WHERE enillion > 1400000 OR enillion < 1100000
SELECT COUNT(DISTINCT gwlad) FROM chwaraewr
SELECT COUNT(DISTINCT gwlad) FROM chwaraewr
SELECT enillion FROM chwaraewr WHERE gwlad = "Awstralia" OR gwlad = "Zimbabwe"
SELECT enillion FROM chwaraewr WHERE gwlad = 'Awstralia' OR gwlad = 'Zimbabwe'
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cyntaf_cwsmer, cwsmeriaid.cyfenw_cwsmer FROM cwsmeriaid INNER JOIN archebion ON cwsmeriaid.id_cwsmer = archebion.id_cwsmer GROUP BY cwsmeriaid.id_cwsmer HAVING COUNT(archebion.id_archeb) > 2 AND (SELECT COUNT(*) FROM eitemau_archeb WHERE eitemau_archeb.id_cwsmer = cwsmeriaid.id_cwsmer) >= 3
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cyntaf_cwsmer, cwsmeriaid.cyfenw_cwsmer FROM cwsmeriaid INNER JOIN archebion ON cwsmeriaid.id_cwsmer = archebion.id_cwsmer GROUP BY cwsmeriaid.id_cwsmer HAVING COUNT(archebion.id_archeb) > 2 AND SUM(SELECT COUNT(*) FROM eitemau_archeb WHERE eitemau_archeb.id_archeb = archebion.id_archeb) >= 3
SELECT T1.id_archeb, T1.cod_statws_archeb, COUNT(T2.id_cynnyrch) FROM archebion AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb GROUP BY T1.id_archeb, T1.cod_statws_archeb
SELECT COUNT(T1.id_cynnyrch) AS "Cynyrchion", T2.cod_statws_archeb AS "Statws Archeb", T2.id_archeb AS "Id Archeb" FROM eitemau_archeb AS T1 INNER JOIN archebion AS T2 ON T1.id_archeb = T2.id_archeb GROUP BY T2.id_archeb
SELECT DISTINCT Dyddiad_gosod_archeb FROM archebion WHERE id_archeb IN (SELECT id_archeb FROM eitemau_archeb GROUP BY id_archeb HAVING COUNT(*) > 1) ORDER BY Dyddiad_gosod_archeb ASC LIMIT 1
SELECT MIN(T1.dyddiad_gosod_archeb), MAX(T1.dyddiad_gosod_archeb) FROM archebion AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb GROUP BY T1.id_archeb HAVING COUNT(T2.id_eitem_archeb) > 1
SELECT enw_cyntaf_cwsmer, llythyren_ganol_cwsmer, cyfenw_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion)
SELECT enw_cyntaf_cwsmer, cyfenw_cwsmer, llythyren_ganol_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion)
SELECT id_cynnyrch, enw_cynnyrch, pris_cynnyrch, lliw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT id_cynnyrch FROM eitemau_archeb GROUP BY id_cynnyrch HAVING COUNT(*) < 2)
SELECT id_cynnyrch, enw_cynnyrch, pris_cynnyrch, lliw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch IN (SELECT id_cynnyrch FROM eitemau_archeb GROUP BY id_cynnyrch HAVING COUNT(id_archeb) < 2)
SELECT T1.id_archeb, T1.dyddiad_gosod_archeb FROM archebion AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb GROUP BY T1.id_archeb HAVING COUNT(*) >= 2
SELECT id_archeb, dyddiad_gosod_archeb FROM archebion WHERE id_archeb IN (SELECT id_archeb FROM eitemau_archeb GROUP BY id_archeb HAVING COUNT(*) >= 2)
SELECT T1.id_cynnyrch, T1.enw_cynnyrch, T1.pris_cynnyrch FROM cynyrchion AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch GROUP BY T1.id_cynnyrch ORDER BY COUNT(T2.id_eitem_archeb) DESC LIMIT 1
SELECT id_cynnyrch, enw_cynnyrch, pris_cynnyrch FROM cynhyrchion WHERE id_cynnyrch IN (SELECT id_cynnyrch FROM eitemau_archeb GROUP BY id_cynnyrch ORDER BY COUNT(*) DESC LIMIT 1)
SELECT T1.id_archeb, SUM(T2.pris_cynnyrch) FROM archebion AS T1 INNER JOIN eitemau_archeb AS T3 ON T1.id_archeb = T3.id_archeb INNER JOIN cynhyrchion AS T2 ON T3.id_cynnyrch = T2.id_cynnyrch GROUP BY T1.id_archeb ORDER BY SUM(T2.pris_cynnyrch) ASC LIMIT 1
SELECT T1.id_archeb, SUM(T2.pris_cynnyrch) FROM archebion AS T1 INNER JOIN eitemau_archeb AS T3 ON T1.id_archeb = T3.id_archeb INNER JOIN cynyrchion AS T2 ON T3.id_cynnyrch = T2.id_cynnyrch GROUP BY T1.id_archeb ORDER BY SUM(T2.pris_cynnyrch) LIMIT 1
SELECT cod_dull_talu FROM dulliau_talu_cwsmer GROUP BY cod_dull_talu ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_dull_talu FROM dulliau_talu_cwsmer GROUP BY cod_dull_talu ORDER BY COUNT(id_cwsmer) DESC LIMIT 1
SELECT C.cod_rhyw, COUNT(DISTINCT E.id_cynnyrch) FROM cwsmeriaid AS C JOIN archebion AS A ON C.id_cwsmer = A.id_cwsmer JOIN eitemau_archeb AS E ON A.id_archeb = E.id_archeb GROUP BY C.cod_rhyw
SELECT T1.enw_cynnyrch FROM cynhyrchion AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch INNER JOIN archebion AS T3 ON T2.id_archeb = T3.id_archeb INNER JOIN cwsmeriaid AS T4 ON T3.id_cwsmer = T4.id_cwsmer GROUP BY T1.enw_cynnyrch
SELECT COUNT(T1.id_archeb) FROM archebion AS T1 INNER JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T2.cod_rhyw
SELECT COUNT(DISTINCT T1.id_cwsmer) FROM cwsmeriaid AS T1 INNER JOIN archebion AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.cod_rhyw
SELECT cwsmeriaid.enw_cyntaf_cwsmer, cwsmeriaid.llythyren_ganol_cwsmer, cwsmeriaid.cyfenw_cwsmer, dulliau_talu_cwsmer.cod_dull_talu FROM cwsmeriaid JOIN dulliau_talu_cwsmer ON cwsmeriaid.id_cwsmer = dulliau_talu_cwsmer.id_cwsmer
SELECT cwsmeriaid.enw_cyntaf_cwsmer, cwsmeriaid.llythyren_ganol_cwsmer, cwsmeriaid.cyfenw_cwsmer, dulliau_talu_cwsmer.cod_dull_talu FROM cwsmeriaid JOIN dulliau_talu_cwsmer ON cwsmeriaid.id_cwsmer = dulliau_talu_cwsmer.id_cwsmer
SELECT T1.cod_statws_anfoneb, T1.dyddiad_anfoneb, T2.dyddiad_llwyth FROM anfonebau AS T1 INNER JOIN llwythi AS T2 ON T1.rhif_anfoneb = T2.rhif_anfoneb
SELECT "cod_statws_anfoneb", "dyddiad_anfoneb" FROM anfonebau
SELECT T1.enw_cynnyrch, T3.dyddiad_llwyth FROM cynhyrchion AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch INNER JOIN llwythi AS T3 ON T2.id_archeb = T3.id_archeb
SELECT T1.enw_cynnyrch, T3.dyddiad_llwyth FROM cynhyrchion AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch INNER JOIN llwythi AS T3 ON T2.id_archeb = T3.id_archeb
SELECT T1.cod_statws_eitem_archeb, T2.rhif_olrhain_llwyth FROM eitemau_archeb AS T1 INNER JOIN llwythi AS T2 ON T1.id_eitem_archeb = T2.id_eitem_archeb
SELECT T1.cod_statws_eitem_archeb, T3.rhif_olrhain_llwyth FROM eitemau_archeb AS T1 INNER JOIN llwythi AS T2 ON T1.id_archeb = T2.id_archeb INNER JOIN eitemau_llwyth AS T3 ON T1.id_eitem_archeb = T3.id_eitem_archeb
SELECT T1.enw_cynnyrch, T1.lliw_cynnyrch FROM cynyrchion AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch INNER JOIN llwythi AS T3 ON T2.id_archeb = T3.id_archeb
SELECT T1.enw_cynnyrch, T1.lliw_cynnyrch FROM cynhyrchion AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch INNER JOIN llwythi AS T3 ON T2.id_archeb = T3.id_archeb
SELECT DISTINCT T1.enw_cynnyrch, T1.pris_cynnyrch, T1.disgrifiad_cynnyrch FROM cynyrchion AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch INNER JOIN archebion AS T3 ON T2.id_archeb = T3.id_archeb INNER JOIN cwsmeriaid AS T4 ON T3.id_cwsmer = T4.id_cwsmer WHERE T4.enw_cyntaf_cwsmer = 'Benyw'
SELECT cynhyrchion.enw_cynnyrch, cynhyrchion.pris_cynnyrch, cynhyrchion.disgrifiad_cynnyrch FROM cynhyrchion JOIN eitemau_archeb ON cynhyrchion.id_cynnyrch = eitemau_archeb.id_cynnyrch JOIN archebion ON eitemau_archeb.id_archeb = archebion.id_archeb JOIN cwsmeriaid ON archebion.id_cwsmer = cwsmeriaid.id_cwsmer WHERE cwsmeriaid.enw_cyntaf_cwsmer = 'Benyw'
SELECT T1.cod_statws_anfoneb FROM anfonebau AS T1 INNER JOIN llwythi AS T2 ON T1.rhif_anfoneb = T2.rhif_anfoneb WHERE T2.rhif_olrhain_llwyth IS NULL
SELECT DISTINCT T1.cod_statws_anfoneb FROM anfonebau AS T1 INNER JOIN llwythi AS T2 ON T1.rhif_anfoneb = T2.rhif_anfoneb INNER JOIN archebion AS T3 ON T2.id_archeb = T3.id_archeb WHERE T3.cod_statws_archeb <> 'Claddwyd'
SELECT T1.id_archeb, T1.dyddiad_gosod_archeb, SUM(T2.pris_cynnyrch) FROM archebion AS T1 INNER JOIN eitemau_archeb AS T3 ON T1.id_archeb = T3.id_archeb INNER JOIN cynhyrchion AS T2 ON T3.id_cynnyrch = T2.id_cynnyrch GROUP BY T1.id_archeb ORDER BY T1.id_archeb
SELECT T1.id_archeb, T1.dyddiad_gosod_archeb, SUM(T3.pris_cynnyrch) FROM archebion AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb INNER JOIN cynyrchion AS T3 ON T2.id_cynnyrch = T3.id_cynnyrch GROUP BY T1.id_archeb
SELECT COUNT(DISTINCT id_cwsmer) FROM archebion
SELECT COUNT(DISTINCT id_cwsmer) FROM archebion
SELECT COUNT(*) FROM eitemau_archeb
SELECT COUNT(DISTINCT cod_statws_eitem_archeb) FROM eitemau_archeb
SELECT COUNT(DISTINCT cod_dull_talu) FROM dulliau_talu_cwsmer
SELECT COUNT(DISTINCT cod_dull_talu) FROM dulliau_talu_cwsmer
SELECT enw_mewngofnodi, cyfrinair_mewngofnodi FROM cwsmeriaid WHERE rhif_ffon LIKE '+12%'
SELECT enw_mewngofnodi, cyfrinair_mewngofnodi FROM cwsmeriaid WHERE rhif_ffon LIKE '+12%'
SELECT maint_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE '%Dell%'
SELECT maint_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE '%Dell%'
SELECT pris_cynnyrch, maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion)
SELECT pris_cynnyrch, maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion)
SELECT T1.enw_cynnyrch FROM cynhyrchion AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch WHERE T2.cod_statws_eitem_archeb = 'Cancelled'
SELECT COUNT(*) FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT id_cynnyrch FROM eitemau_archeb)
SELECT COUNT(id_cwsmer) FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM dulliau_talu_cwsmer)
SELECT COUNT(id_cwsmer) FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM dulliau_talu_cwsmer)
SELECT cod_statws_archeb, dyddiad_gosod_archeb FROM archebion
SELECT cod_statws_archeb, dyddiad_gosod_archeb FROM archebion
SELECT llif_gyfeiriad_1, tref_dinas, sir FROM cwsmeriaid WHERE gwlad = 'USA'
SELECT "llinell_gyfeiriad_1", "tref_dinas", "sir" FROM "cwsmeriaid" WHERE "gwlad" = 'United States'
SELECT T1.enw_cyntaf_cwsmer, T2.enw_cynnyrch FROM cwsmeriaid AS T1 INNER JOIN archebion AS T3 ON T1.id_cwsmer = T3.id_cwsmer INNER JOIN eitemau_archeb AS T4 ON T3.id_archeb = T4.id_archeb INNER JOIN cynhyrchion AS T2 ON T4.id_cynnyrch = T2.id_cynnyrch
SELECT T1.enw_cyntaf_cwsmer, T2.enw_cynnyrch FROM cwsmeriaid AS T1 INNER JOIN archebion AS T3 ON T1.id_cwsmer = T3.id_cwsmer INNER JOIN eitemau_archeb AS T4 ON T3.id_archeb = T4.id_archeb INNER JOIN cynhyrchion AS T2 ON T4.id_cynnyrch = T2.id_cynnyrch
SELECT COUNT(*) FROM eitemau_llwyth
SELECT COUNT(T1.id_cynnyrch) FROM eitemau_archeb AS T1 INNER JOIN llwythi AS T2 ON T1.id_archeb = T2.id_archeb
SELECT AVG(pris_cynnyrch) FROM cynhyrchion
SELECT AVG(pris_cynnyrch) FROM cynhyrchion
SELECT AVG(pris_cynnyrch) FROM cynhyrchion WHERE id_cynnyrch IN (SELECT id_cynnyrch FROM eitemau_archeb)
SELECT AVG(pris_cynnyrch) FROM cynhyrchion
SELECT cyfeiriad_e_bost, tref_dinas, sir FROM cwsmeriaid WHERE cod_rhyw = (SELECT cod_rhyw FROM cwsmeriaid GROUP BY cod_rhyw ORDER BY COUNT(*) ASC LIMIT 1)
SELECT cyfeiriad_e_bost, tref_dinas, sir FROM cwsmeriaid WHERE cod_rhyw = (SELECT cod_rhyw FROM archebion GROUP BY cod_rhyw ORDER BY COUNT(id_cwsmer) ASC LIMIT 1)
SELECT T1.dyddiad_gosod_archeb FROM archebion AS T1 INNER JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer INNER JOIN dulliau_talu_cwsmer AS T3 ON T2.id_cwsmer = T3.id_cwsmer GROUP BY T1.id_archeb HAVING COUNT(T3.cod_dull_talu) >= 2
SELECT T1.dyddiad_gosod_archeb FROM archebion AS T1 INNER JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer INNER JOIN dulliau_talu_cwsmer AS T3 ON T2.id_cwsmer = T3.id_cwsmer WHERE (SELECT COUNT(*) FROM dulliau_talu_cwsmer WHERE id_cwsmer = T2.id_cwsmer) >= 2
SELECT DISTINCT cod_statws_archeb FROM archebion ORDER BY cod_statws_archeb DESC LIMIT 1
SELECT cod_statws_archeb FROM archebion GROUP BY cod_statws_archeb ORDER BY COUNT(*) ASC LIMIT 1
SELECT T1.id_cynnyrch, T1.disgrifiad_cynnyrch FROM cynyrchion AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch GROUP BY T1.id_cynnyrch HAVING COUNT(T2.id_eitem_archeb) > 3
SELECT T1.id_cynnyrch, T1.disgrifiad_cynnyrch FROM cynyrchion AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch GROUP BY T1.id_cynnyrch HAVING COUNT(T2.id_eitem_archeb) > 3
SELECT rhif_anfoneb, dyddiad_anfoneb FROM anfonebau WHERE rhif_anfoneb IN (SELECT rhif_anfoneb FROM llwythi GROUP BY rhif_anfoneb HAVING COUNT(*) >= 2)
SELECT rhif_anfoneb, dyddiad_anfoneb FROM anfonebau WHERE rhif_anfoneb IN (SELECT rhif_anfoneb FROM llwythi GROUP BY rhif_anfoneb HAVING COUNT(*) >= 2)
SELECT rhif_olrhain_llwyth, dyddiad_llwyth FROM llwythi
SELECT "rhif_olrhain_llwyth", "dyddiad_llwyth" FROM "llwythi"
SELECT lliw_cynnyrch, disgrifiad_cynnyrch, maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch < (SELECT MAX(pris_cynnyrch) FROM cynhyrchion)
SELECT lliw_cynnyrch, disgrifiad_cynnyrch, maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch < (SELECT MAX(pris_cynnyrch) FROM cynhyrchion)
SELECT enw FROM cyfarwyddwr WHERE oedran > (SELECT AVG(oedran) FROM cyfarwyddwr)
SELECT enw FROM cyfarwyddwr ORDER BY oedran ASC LIMIT 1
SELECT COUNT(*) FROM sianel WHERE rhyngrwyd LIKE '%bbc%'
SELECT COUNT(DISTINCT sianel_ddaearol_ddigidol) FROM sianel
SELECT titel FROM rhaglen ORDER BY blwyddyn_dechrau DESC
SELECT T1.enw FROM cyfarwyddwr AS T1 JOIN rhaglen AS T2 ON T1.id_cyfarwyddwr = T2.id_cyfarwyddwr GROUP BY T1.id_cyfarwyddwr ORDER BY COUNT(T2.id_rhaglen) DESC LIMIT 1
SELECT enw, oedran FROM cyfarwyddwr WHERE id_cyfarwyddwr = (SELECT id_cyfarwyddwr FROM rhaglen GROUP BY id_cyfarwyddwr ORDER BY COUNT(*) DESC LIMIT 1)
SELECT titel FROM rhaglen ORDER BY blwyddyn_dechrau DESC LIMIT 1
SELECT T1.enw, T1.sianel_ddaearol_analog FROM sianel AS T1 INNER JOIN rhaglen AS T2 ON T1.id_sianel = T2.id_sianel GROUP BY T1.id_sianel HAVING COUNT(T2.id_rhaglen) > 1
SELECT T1.enw, COUNT(T2.id_rhaglen) FROM sianel AS T1 INNER JOIN rhaglen AS T2 ON T1.id_sianel = T2.id_sianel GROUP BY T1.enw
SELECT COUNT(id_sianel) FROM sianel WHERE id_sianel NOT IN (SELECT id_sianel FROM rhaglen)
SELECT T1.enw FROM cyfarwyddwr AS T1 INNER JOIN rhaglen AS T2 ON T1.id_cyfarwyddwr = T2.id_cyfarwyddwr WHERE T2.teitl = 'Dracula'
SELECT T1.enw, T1.rhyngrwyd FROM sianel AS T1 INNER JOIN rhaglen AS T2 ON T1.id_sianel = T2.id_sianel GROUP BY T1.id_sianel ORDER BY COUNT(T2.id_cyfarwyddwr) DESC LIMIT 1
SELECT enw FROM cyfarwyddwr WHERE oedran BETWEEN 30 AND 60
SELECT DISTINCT T1.enw FROM sianel AS T1 INNER JOIN rhaglen AS T2 ON T1.id_sianel = T2.id_sianel INNER JOIN cyfarwyddwr AS T3 ON T2.id_cyfarwyddwr = T3.id_cyfarwyddwr WHERE T3.oedran < 40 INTERSECT SELECT DISTINCT T1.enw FROM sianel AS T1 INNER JOIN rhaglen AS T2 ON T1.id_sianel = T2.id_sianel INNER JOIN cyfarwyddwr AS T3 ON T2.id_cyfarwyddwr = T3.id_cyfarwyddwr WHERE T3.oedran > 60
SELECT id_sianel, enw FROM sianel WHERE id_sianel NOT IN (SELECT id_sianel FROM gweinyddiaeth_cyfarwyddwr WHERE air_cyfarwyddwr_cyntaf = 'Hank Baskett')
SELECT count(*) FROM radio
SELECT trosglwyddydd FROM radio ORDER BY erp_kw ASC
SELECT enw_sioe_deledu, dyddiad_darlledu_gwreiddiol FROM sioe_deledu
SELECT DISTINCT enw_gorsaf FROM sianel_dinas WHERE cysylltiad != 'ABC'
SELECT trosglwyddydd FROM radio WHERE erp_kw > '150' OR erp_kw < '30'
SELECT trosglwyddydd FROM radio ORDER BY erp_kw DESC LIMIT 1
SELECT AVG(erp_kw) FROM radio
SELECT cysylltiad, COUNT(id) FROM sianel_dinas GROUP BY cysylltiad
SELECT cysylltiad FROM sianel_dinas ORDER BY cysylltiad DESC LIMIT 1
SELECT cysylltiad FROM sianel_dinas GROUP BY cysylltiad HAVING COUNT(id) > 3
SELECT dinas, enw_gorsaf FROM sianel_dinas ORDER BY enw_gorsaf ASC
SELECT T1.trosglwyddydd, T2.dinas FROM radio AS T1 INNER JOIN radio_sianel_dinas AS T3 ON T1.id_radio = T3.id_radio INNER JOIN sianel_dinas AS T2 ON T3.id_sianel_dinas = T2.id
SELECT T1.trosglwyddydd, T2.enw_gorsaf FROM radio AS T1 INNER JOIN radio_sianel_dinas AS T3 ON T1.id_radio = T3.id_radio INNER JOIN sianel_dinas AS T2 ON T3.id_sianel_dinas = T2.id ORDER BY T1.erp_kw DESC
SELECT T1.trosglwyddydd, COUNT(T2.id_radio) FROM radio AS T1 INNER JOIN radio_sianel_dinas AS T2 ON T1.id_radio = T2.id_radio GROUP BY T1.trosglwyddydd
SELECT DISTINCT trosglwyddydd FROM radio WHERE id_radio NOT IN (SELECT id_radio FROM radio_sianel_dinas)
SELECT model FROM cerbyd WHERE cyflymder_brig = (SELECT MAX(cyflymder_brig) FROM cerbyd WHERE pwer > 6000)
SELECT model FROM cerbyd WHERE pwer > 6000 ORDER BY cyflymder_brig DESC LIMIT 1
SELECT enw FROM gyrwr WHERE dinasyddiaeth = 'Yr Unol Daleithiau'
SELECT enw FROM gyrwr WHERE dinasyddiaeth = 'Yr Unol Daleithiau'
SELECT COUNT(T1.id_cerbyd), T1.id_gyrrwr FROM gyrrwr_cerbyd AS T1 GROUP BY T1.id_gyrrwr ORDER BY COUNT(T1.id_cerbyd) DESC LIMIT 1
SELECT T1.id_gyrrwr, COUNT(T2.id_cerbyd) FROM gyrrwr_cerbyd AS T1 INNER JOIN cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd GROUP BY T1.id_gyrrwr ORDER BY COUNT(T2.id_cerbyd) DESC LIMIT 1
SELECT MAX(pwer), AVG(pwer) FROM cerbyd WHERE adeiladwr = 'Zhuzhou'
SELECT MAX(pwer), AVG(pwer) FROM cerbyd WHERE adeiladwr = 'Zhuzhou'
SELECT id_cerbyd FROM gyrrwyr_cerbyd GROUP BY id_cerbyd ORDER BY COUNT(*) ASC LIMIT 1
SELECT id_cerbyd FROM gyrrwyr_cerbyd GROUP BY id_cerbyd ORDER BY COUNT(id_cerbyd) ASC LIMIT 1
SELECT "cyflymder_brig", "pwer" FROM cerbyd WHERE "blwyddyn_adeiladu" = '1996'
SELECT cyflymder_brig, pwer FROM cerbyd WHERE blwyddyn_adeiladu = '1996'
SELECT model, blwyddyn_adeiladu, adeiladwr FROM cerbyd
SELECT blwyddyn_adeiladu, model, adeiladwr FROM cerbyd
SELECT COUNT(T1.id_gyrrwr) FROM gyrwr_cerbyd AS T1 INNER JOIN cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd WHERE T2.blwyddyn_adeiladu = '2012'
SELECT COUNT(DISTINCT T1.id_gyrrwr) FROM gyrwr_cerbyd AS T1 INNER JOIN cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd WHERE T2.blwyddyn_adeiladu = '2012'
SELECT COUNT(DISTINCT id_gyrrwr) FROM gyrwr WHERE cyfres_rasio = 'NASCAR'
SELECT COUNT(DISTINCT id_gyrrwr) FROM gyrwr WHERE cyfres_rasio = 'NASCAR'
SELECT AVG(cyflymder_brig) FROM cerbyd
SELECT AVG(cyflymder_brig) FROM cerbyd
SELECT DISTINCT T1.enw FROM gyrwr AS T1 INNER JOIN gyrwr_cerbyd AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr INNER JOIN cerbyd AS T3 ON T2.id_cerbyd = T3.id_cerbyd WHERE T3.pwer > 5000
SELECT T1.enw FROM gyrwr AS T1 INNER JOIN gyrwr_cerbyd AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr INNER JOIN cerbyd AS T3 ON T2.id_cerbyd = T3.id_cerbyd WHERE T3.pwer > 5000
SELECT DISTINCT model FROM cerbyd WHERE cyfanswm_cynhyrchu > '100' OR cyflymder_brig > 150
SELECT model FROM cerbyd WHERE cyfanswm_cynhyrchu > '100' OR cyflymder_brig > 150
SELECT model, blwyddyn_adeiladu FROM cerbyd WHERE model LIKE '%DJ%'
SELECT model, blwyddyn_adeiladu FROM cerbyd WHERE model LIKE '%DJ%'
SELECT model FROM cerbyd WHERE id_cerbyd NOT IN (SELECT id_cerbyd FROM gyrwr_cerbyd)
SELECT T1.model FROM cerbyd AS T1 INNER JOIN gyrwr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd GROUP BY T1.model HAVING COUNT(T2.id_gyrrwr) = 0
SELECT T1.id_cerbyd, T1.model FROM cerbyd AS T1 INNER JOIN gyrrwrcerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd INNER JOIN gyrrwrcerbyd AS T3 ON T1.id_cerbyd = T3.id_cerbyd WHERE T2.id_gyrrwr IS NOT NULL AND T3.id_gyrrwr IS NOT NULL AND T1.adeiladwr = 'Ziyang'
SELECT T1.id_cerbyd, T1.model FROM cerbyd AS T1 INNER JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd GROUP BY T1.id_cerbyd HAVING COUNT(T2.id_gyrrwr) = 2 OR T1.adeiladwr = 'Ziyang'
SELECT T1.id_cerbyd, T1.model FROM cerbyd AS T1 INNER JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd WHERE T2.id_gyrrwr IN (SELECT id_gyrrwr FROM gyrrwr_cerbyd GROUP BY id_gyrrwr HAVING COUNT(*) > 2) OR T2.id_gyrrwr IN (SELECT id_gyrrwr FROM gyrrwr WHERE enw = 'Jeff Gordon')
SELECT T1.id_cerbyd, T1.model FROM cerbyd AS T1 INNER JOIN gyrwr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd WHERE T2.id_gyrrwr IN (SELECT id_gyrrwr FROM gyrwr_cerbyd GROUP BY id_gyrrwr HAVING COUNT(*) > 2) OR T1.id_cerbyd IN (SELECT id_cerbyd FROM gyrwr_cerbyd WHERE id_gyrrwr IN (SELECT id_gyrrwr FROM gyrwr WHERE enw = 'Jeff Gordon'))
SELECT COUNT(*) FROM cerbyd WHERE cyflymder_brig = (SELECT MAX(cyflymder_brig) FROM cerbyd)
SELECT COUNT(*) FROM cerbyd WHERE cyflymder_brig = (SELECT MAX(cyflymder_brig) FROM cerbyd)
SELECT enw FROM gyrwr ORDER BY enw
SELECT enw FROM gyrwr ORDER BY id_gyrrwr
SELECT COUNT(DISTINCT T1.id_gyrrwr) FROM gyrwr AS T1 INNER JOIN cyfres_rasio AS T2 ON T1.cyfres_rasio = T2.enw
SELECT COUNT(DISTINCT id_gyrrwr) FROM gyrwr_cerbyd GROUP BY cyfres_rasio
SELECT T1.enw, T1.dinasyddiaeth FROM gyrwr AS T1 INNER JOIN gyrwr_cerbyd AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr INNER JOIN cerbyd AS T3 ON T2.id_cerbyd = T3.id_cerbyd WHERE T3.model = 'DJ1'
SELECT T1.enw, T1.dinasyddiaeth FROM gyrwr AS T1 INNER JOIN gyrwr_cerbyd AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr INNER JOIN cerbyd AS T3 ON T2.id_cerbyd = T3.id_cerbyd WHERE T3.model = 'DJ1'
SELECT COUNT(id_gyrrwr) FROM gyrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM gyrwr_cerbyd)
SELECT COUNT(id_gyrrwr) FROM gyrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM gyrwr_cerbyd)
SELECT COUNT(*) FROM arholiadau
SELECT COUNT(*) FROM arholiadau
SELECT DISTINCT cod_pwnc FROM arholiadau ORDER BY id_arholiad ASC
SELECT DISTINCT cod_pwnc FROM arholiadau ORDER BY cod_pwnc
SELECT enw_arholiad, dyddiad_arholiad FROM arholiadau WHERE cod_pwnc != "Cronfa Ddata"
SELECT "dyddiad_arholiad", "enw_arholiad" FROM "arholiadau" WHERE "cod_pwnc" != 'Cronfa Ddata'
SELECT dyddiad_arholiad FROM arholiadau WHERE cod_pwnc LIKE '%data%' ORDER BY dyddiad_arholiad DESC
SELECT dyddiad_arholiad FROM arholiadau WHERE cod_pwnc LIKE '%data%' ORDER BY dyddiad_arholiad DESC
SELECT "cod_math_cwestiwn", COUNT(*) FROM "cwestiynau" GROUP BY "cod_math_cwestiwn"
SELECT cod_math_cwestiwn, COUNT(*) FROM cwestiynau GROUP BY cod_math_cwestiwn
SELECT DISTINCT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau = 'Arferol'
SELECT DISTINCT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau = 'Arferol'
SELECT COUNT(DISTINCT sylwadau) FROM atebion_myfyriwr
SELECT COUNT(DISTINCT sylwadau) FROM atebion_myfyriwr
SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr ORDER BY id_arholiad DESC
SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr GROUP BY testun_ateb_myfyriwr ORDER BY COUNT(*) DESC
SELECT T1.enw_cyntaf, T2.dyddiad_ateb FROM myfyrwyr AS T1 INNER JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT T1.enw_cyntaf, T2.dyddiad_ateb FROM myfyrwyr AS T1 INNER JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT cyfeiriad_e_bost, dyddiad_ateb FROM myfyrwyr JOIN atebion_myfyriwr ON myfyrwyr.id_myfyriwr = atebion_myfyriwr.id_myfyriwr ORDER BY dyddiad_ateb DESC
SELECT T1.cyfeiriad_e_bost, T2.dyddiad_ateb FROM myfyrwyr AS T1 INNER JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr ORDER BY T2.dyddiad_ateb DESC
SELECT asesiad FROM asesiadau_myfyriwr GROUP BY asesiad ORDER BY COUNT(asesiad) ASC LIMIT 1
SELECT asesiad FROM asesiadau_myfyriwr GROUP BY asesiad ORDER BY COUNT(*) ASC LIMIT 1
SELECT enw_cyntaf FROM myfyrwyr WHERE id_myfyriwr IN (SELECT id_myfyriwr FROM atebion_myfyriwr GROUP BY id_myfyriwr HAVING COUNT(*) >= 2)
SELECT T1.enw_cyntaf FROM myfyrwyr AS T1 INNER JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING COUNT(T2.id_ateb_myfyriwr) >= 2
SELECT testun_ateb_dilys FROM atebion_dilys GROUP BY testun_ateb_dilys ORDER BY COUNT(*) DESC LIMIT 1
SELECT testun_ateb_dilys FROM atebion_dilys GROUP BY testun_ateb_dilys ORDER BY COUNT(*) DESC LIMIT 1
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu != 'M'
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu != 'M'
SELECT rhywedd_mfu, COUNT(*) FROM myfyrwyr GROUP BY rhywedd_mfu
SELECT rhywedd_mfu, COUNT(id_myfyriwr) FROM myfyrwyr GROUP BY rhywedd_mfu
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu IN ('F', 'M')
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu IN ('F', 'M')
SELECT enw_cyntaf FROM myfyrwyr WHERE id_myfyriwr NOT IN (SELECT id_myfyriwr FROM atebion_myfyriwr)
SELECT T1.enw_cyntaf FROM myfyrwyr AS T1 WHERE T1.id_myfyriwr NOT IN (SELECT id_myfyriwr FROM atebion_myfyriwr)
SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau = 'Arferol' OR sylwadau = 'Absennol'
SELECT DISTINCT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau = 'Arferol' AND sylwadau = 'Absennol'
SELECT cod_math_cwestiwn FROM cwestiynau GROUP BY cod_math_cwestiwn HAVING COUNT(*) >= 3
SELECT cod_math_cwestiwn FROM cwestiynau GROUP BY cod_math_cwestiwn HAVING COUNT(*) >= 3
SELECT * FROM myfyrwyr
SELECT * FROM myfyrwyr
SELECT count(*) FROM cyfeiriadau
SELECT COUNT(*) FROM cyfeiriadau
SELECT id_cyfeiriad, manylion_cyfeiriad FROM cyfeiriadau
SELECT "id_cyfeiriad", "manylion_cyfeiriad" FROM "cyfeiriadau"
SELECT COUNT(*) FROM cynhyrchion
SELECT COUNT(*) FROM cynhyrchion
SELECT "id_cynnyrch", "cod_math_cynnyrch", "enw_cynnyrch" FROM cynhyrchion
SELECT id_cynnyrch, cod_math_cynnyrch, enw_cynnyrch FROM cynhyrchion
SELECT "pris_cynnyrch" FROM "cynhyrchion" WHERE "enw_cynnyrch" = 'Monitor'
SELECT "pris_cynnyrch" FROM "cynhyrchion" WHERE "enw_cynnyrch" = 'Monitor'
SELECT min(pris_cynnyrch), avg(pris_cynnyrch), max(pris_cynnyrch) FROM cynhyrchion
SELECT min(pris_cynnyrch), avg(pris_cynnyrch), max(pris_cynnyrch) FROM cynhyrchion
SELECT AVG(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch = 'Dillad'
SELECT AVG(pris_cynnyrch) FROM cynhyrchion WHERE enw_cynnyrch = 'Dillad'
SELECT COUNT(*) FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd'
SELECT COUNT(*) FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd'
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion)
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion)
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd')
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' AND pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd')
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Dillad' LIMIT 1
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch ASC LIMIT 1
SELECT id_cynnyrch, enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' ORDER BY id_cynnyrch DESC LIMIT 1
SELECT id_cynnyrch, enw_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE '%Caledwedd%' LIMIT 1
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch DESC
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch DESC
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' ORDER BY pris_cynnyrch ASC
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' ORDER BY pris_cynnyrch ASC
SELECT cod_math_cynnyrch, COUNT(*) FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT COUNT(id_cynnyrch) FROM cynhyrchion
SELECT cod_math_cynnyrch, AVG(pris_cynnyrch) FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT T1.cod_math_cynnyrch, AVG(T1.pris_cynnyrch) FROM cynhyrchion AS T1 GROUP BY T1.cod_math_cynnyrch
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch HAVING COUNT(*) >= 2
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch HAVING COUNT(*) >= 2
SELECT T1.cod_math_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch GROUP BY T1.cod_math_cynnyrch ORDER BY COUNT(T2.id_cynnyrch) DESC LIMIT 1
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY COUNT(*) DESC LIMIT 1
SELECT count(*) FROM cwsmeriaid
SELECT COUNT(*) FROM cwsmeriaid
SELECT id_cwsmer, enw_cwsmer FROM cwsmeriaid
SELECT id_cwsmer, enw_cwsmer FROM cwsmeriaid
SELECT cyfeiriad_cwsmer, ffon_cwsmer, e_bost_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = 'Jeromy'
SELECT cyfeiriad_cwsmer, ffon_cwsmer, e_bost_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = 'Jeromy'
SELECT cod_dull_talu, COUNT(id_cwsmer) FROM cwsmeriaid GROUP BY cod_dull_talu
SELECT COUNT(DISTINCT T1.cod_dull_talu) FROM cwsmeriaid AS T1
SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY COUNT(*) DESC LIMIT 1
SELECT enw_cwsmer FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY COUNT(*) ASC LIMIT 1
SELECT T1.enw_cwsmer FROM cwsmeriaid AS T1 JOIN archebion_cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.cod_dull_talu ORDER BY COUNT(T1.cod_dull_talu) DESC LIMIT 1
SELECT cod_dull_talu, rhif_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = 'Jeromy'
SELECT cod_dull_talu, rhif_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = 'Jeromy'
SELECT DISTINCT cod_dull_talu FROM cwsmeriaid
SELECT DISTINCT cod_dull_talu FROM cwsmeriaid
SELECT id_cynnyrch, cod_math_cynnyrch FROM cynyrchion ORDER BY enw_cynnyrch
SELECT id_cynnyrch, cod_math_cynnyrch FROM cynyrchion ORDER BY enw_cynnyrch
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch ASC LIMIT 1
SELECT cod_math_cynnyrch FROM cynhyrchion LIMIT 1
SELECT COUNT(*) FROM archebion_cwsmeriaid
SELECT COUNT(*) FROM archebion_cwsmeriaid
SELECT "id_archeb", "dyddiad_archeb", "cod_statws_archeb" FROM "archebion_cwsmeriaid" WHERE "id_cwsmer" = (SELECT "id_cwsmer" FROM "cwsmeriaid" WHERE "enw_cwsmer" = 'Jeromy')
SELECT id_archeb, dyddiad_archeb, cod_statws_archeb FROM archebion_cwsmeriaid WHERE id_cwsmer IN (SELECT id_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = 'Jeromy')
SELECT cwsmeriaid.enw_cwsmer, cwsmeriaid.id_cwsmer, COUNT(archebion_cwsmeriaid.id_archeb) FROM cwsmeriaid LEFT JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer GROUP BY cwsmeriaid.id_cwsmer
SELECT T1.enw_cwsmer, T1.id_cwsmer, COUNT(T2.id_archeb) FROM cwsmeriaid AS T1 INNER JOIN archebion_cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer
SELECT id_cwsmer, enw_cwsmer, ffon_cwsmer, e_bost_cwsmer FROM cwsmeriaid WHERE id_cwsmer IN (SELECT id_cwsmer FROM archebion_cwsmeriaid GROUP BY id_cwsmer ORDER BY COUNT(*) DESC LIMIT 1)
SELECT id_cwsmer, enw_cwsmer, ffon_cwsmer, e_bost_cwsmer FROM cwsmeriaid WHERE id_cwsmer IN (SELECT id_cwsmer FROM archebion_cwsmeriaid GROUP BY id_cwsmer ORDER BY COUNT(*) DESC LIMIT 1)
SELECT cod_statws_archeb, COUNT(*) FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb
SELECT COUNT(DISTINCT id_archeb) FROM archebion_cwsmeriaid
SELECT cod_statws_archeb FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_statws_archeb FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(id_cwsmer) FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion_cwsmeriaid)
SELECT COUNT(id_cwsmer) FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion_cwsmeriaid)
SELECT T1.enw_cynnyrch FROM cynhyrchion AS T1 WHERE T1.id_cynnyrch NOT IN (SELECT id_cynnyrch FROM eitemau_archeb)
SELECT enw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT id_cynnyrch FROM eitemau_archeb)
SELECT COUNT(T1.id_cynnyrch) FROM cynhyrchion AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch WHERE T1.enw_cynnyrch = 'Monitor'
SELECT SUM(T1.maint_archeb) FROM eitemau_archeb AS T1 INNER JOIN cynhyrchion AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch WHERE T2.enw_cynnyrch = 'Monitor'
SELECT COUNT(T1.id_cwsmer) FROM cwsmeriaid AS T1 INNER JOIN archebion_cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer INNER JOIN eitemau_archeb AS T3 ON T2.id_archeb = T3.id_archeb INNER JOIN cynhyrchion AS T4 ON T3.id_cynnyrch = T4.id_cynnyrch WHERE T4.enw_cynnyrch = 'Monitor'
SELECT COUNT(DISTINCT T1.id_cwsmer) FROM archebion_cwsmeriaid AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_cwsmer = T2.id_cwsmer INNER JOIN cynhyrchion AS T3 ON T2.id_cynnyrch = T3.id_cynnyrch WHERE T3.enw_cynnyrch = 'Monitor'
SELECT COUNT(DISTINCT id_cwsmer) FROM archebion_cwsmeriaid
SELECT COUNT(DISTINCT id_cwsmer) FROM archebion_cwsmeriaid
SELECT id_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion_cwsmeriaid)
SELECT id_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion_cwsmeriaid)
SELECT T1.dyddiad_archeb, T1.id_archeb FROM archebion_cwsmeriaid AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb WHERE T2.maint_archeb > '6' OR (SELECT COUNT(*) FROM eitemau_archeb AS T3 WHERE T3.id_archeb = T1.id_archeb) > 3
SELECT id_archeb, dyddiad_archeb FROM archebion_cwsmeriaid WHERE id_archeb IN (SELECT id_archeb FROM eitemau_archeb GROUP BY id_archeb HAVING COUNT(id_cynnyrch) > 3) OR id_archeb IN (SELECT id_archeb FROM eitemau_archeb WHERE maint_archeb > '6')
SELECT count(*) FROM adeilad
SELECT COUNT(*) FROM adeilad
SELECT enw FROM adeilad ORDER BY nifer_lloriau ASC
SELECT enw FROM adeilad ORDER BY nifer_lloriau ASC
SELECT cyfeiriad FROM adeilad ORDER BY blwyddyn_cwblhau DESC
SELECT cyfeiriad FROM adeilad ORDER BY blwyddyn_cwblhau DESC
SELECT MAX(nifer_lloriau) FROM adeilad WHERE blwyddyn_cwblhau = 1980
SELECT MAX(nifer_lloriau) FROM adeilad WHERE blwyddyn_cwblhau != 1980
SELECT avg(poblogaeth) FROM rhanbarth
SELECT AVG(poblogaeth) FROM rhanbarth
SELECT enw FROM rhanbarth ORDER BY id_rhanbarth ASC
SELECT enw FROM rhanbarth ORDER BY enw
SELECT prifddinas FROM rhanbarth WHERE arwynebedd > 10000
SELECT prifddinas FROM rhanbarth WHERE arwynebedd > 10000
SELECT prifddinas FROM rhanbarth ORDER BY poblogaeth DESC LIMIT 1
SELECT prifddinas FROM rhanbarth ORDER BY poblogaeth DESC LIMIT 1
SELECT enw FROM rhanbarth ORDER BY arwynebedd DESC LIMIT 5
SELECT enw FROM rhanbarth ORDER BY arwynebedd DESC LIMIT 5
SELECT T1.enw, T2.enw FROM adeilad AS T1 INNER JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth
SELECT T1.enw, T2.enw FROM adeilad AS T1 INNER JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth
SELECT T1.enw FROM rhanbarth AS T1 INNER JOIN adeilad AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth GROUP BY T1.id_rhanbarth HAVING COUNT(T2.id_adeilad) > 1
SELECT DISTINCT r.enw FROM rhanbarth AS r JOIN adeilad AS a ON r.id_rhanbarth = a.id_rhanbarth GROUP BY r.id_rhanbarth HAVING COUNT(*) > 1
SELECT T1.prifddinas FROM rhanbarth AS T1 INNER JOIN adeilad AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth ORDER BY COUNT(T2.id_adeilad) DESC LIMIT 1
SELECT T1.prifddinas FROM rhanbarth AS T1 INNER JOIN adeilad AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth GROUP BY T1.id_rhanbarth ORDER BY COUNT(T2.id_adeilad) DESC LIMIT 1
SELECT T1.cyfeiriad, T2.prifddinas FROM adeilad AS T1 INNER JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth
SELECT T1.cyfeiriad, T2.enw FROM adeilad AS T1 INNER JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth
SELECT SUM(T1.nifer_lloriau) FROM adeilad AS T1 INNER JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth WHERE T2.enw = "Abruzzo"
SELECT T1.nifer_lloriau FROM adeilad AS T1 INNER JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth WHERE T2.enw = 'Abruzzo'
SELECT blwyddyn_cwblhau, COUNT(*) FROM adeilad GROUP BY blwyddyn_cwblhau
SELECT blwyddyn_cwblhau, COUNT(*) FROM adeilad GROUP BY blwyddyn_cwblhau
SELECT blwyddyn_cwblhau FROM adeilad GROUP BY blwyddyn_cwblhau ORDER BY COUNT(*) DESC LIMIT 1
SELECT blwyddyn_cwblhau FROM adeilad ORDER BY nifer_lloriau DESC LIMIT 1
SELECT T1.enw FROM rhanbarth AS T1 WHERE T1.id_rhanbarth NOT IN (SELECT id_rhanbarth FROM adeilad)
SELECT T1.enw FROM rhanbarth AS T1 LEFT OUTER JOIN adeilad AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth WHERE T2.id_adeilad IS NULL
SELECT DISTINCT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau > 20 OR nifer_lloriau < 15
SELECT DISTINCT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau > 20 OR nifer_lloriau < 15
SELECT DISTINCT cyfeiriad FROM adeilad
SELECT DISTINCT cyfeiriad FROM adeilad
SELECT blwyddyn_cwblhau FROM adeilad ORDER BY nifer_lloriau DESC
SELECT blwyddyn_cwblhau FROM adeilad ORDER BY nifer_lloriau DESC
SELECT manylion_sianel FROM sianeli ORDER BY id_sianel
SELECT manylion_sianel FROM sianeli ORDER BY id_sianel ASC
SELECT count(*) FROM gwasanaethau
SELECT COUNT(*) FROM gwasanaethau
SELECT cod_math_haen_ddadansoddol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_math_haen_ddadansoddol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol ORDER BY COUNT(*) DESC LIMIT 1
SELECT T1.manylion_gwasanaeth FROM gwasanaethau AS T1 INNER JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth INNER JOIN cwsmeriaid AS T3 ON T2.id_cwsmer = T3.id_cwsmer WHERE T3.manylion_cwsmer = 'Hardy Kutch'
SELECT T1.manylion_gwasanaeth FROM gwasanaethau AS T1 INNER JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth INNER JOIN cwsmeriaid AS T3 ON T2.id_cwsmer = T3.id_cwsmer WHERE T3.manylion_cwsmer = 'Hardy Kutch'
SELECT manylion_gwasanaeth FROM gwasanaethau WHERE id_gwasanaeth IN (SELECT id_gwasanaeth FROM cwsmeriaid_a_gwasanaethau GROUP BY id_gwasanaeth HAVING COUNT(*) > 3)
SELECT T1.manylion_gwasanaeth FROM gwasanaethau AS T1 INNER JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth GROUP BY T1.id_gwasanaeth HAVING COUNT(T2.id_cwsmer) > 3
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 INNER JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer ORDER BY COUNT(T2.id_gwasanaeth) DESC LIMIT 1
SELECT cwsmeriaid.manylion_cwsmer FROM cwsmeriaid JOIN cwsmeriaid_a_gwasanaethau ON cwsmeriaid.id_cwsmer = cwsmeriaid_a_gwasanaethau.id_cwsmer GROUP BY cwsmeriaid.id_cwsmer ORDER BY COUNT(cwsmeriaid_a_gwasanaethau.id_gwasanaeth) DESC LIMIT 1
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer ORDER BY COUNT(T2.id_gwasanaeth) DESC LIMIT 1
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 INNER JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer ORDER BY COUNT(T2.id_gwasanaeth) DESC LIMIT 1
SELECT manylion_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM cwsmeriaid_a_gwasanaethau)
SELECT manylion_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM cwsmeriaid_a_gwasanaethau)
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 INNER JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_cwsmer = T2.id_cwsmer INNER JOIN gwasanaethau AS T3 ON T2.id_gwasanaeth = T3.id_gwasanaeth GROUP BY T3.id_gwasanaeth ORDER BY COUNT(T3.id_gwasanaeth) ASC LIMIT 1
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 INNER JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer ORDER BY COUNT(T2.id_gwasanaeth) ASC LIMIT 1
SELECT COUNT(*) FROM cwsmeriaid_a_gwasanaethau
SELECT SUM(LENGTH(manylion_cwsmer)) FROM cwsmeriaid UNION ALL SELECT SUM(LENGTH(manylion_gwasanaeth)) FROM gwasanaethau
SELECT manylion_cwsmer FROM cwsmeriaid WHERE manylion_cwsmer LIKE '%Kutch%'
SELECT manylion_cwsmer FROM cwsmeriaid WHERE manylion_cwsmer LIKE '%Kutch%'
SELECT DISTINCT T1.manylion_gwasanaeth FROM gwasanaethau AS T1 INNER JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth INNER JOIN rhyngweithiadau_cwsmer AS T3 ON T2.id_cwsmer = T3.id_cwsmer WHERE T3.cod_statws = 'da' OR T2.id_cwsmer = (SELECT id_cwsmer FROM cwsmeriaid WHERE manylion_cwsmer = 'Hardy Kutch')
SELECT T1.manylion_gwasanaeth FROM gwasanaethau AS T1 INNER JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth INNER JOIN rhyngweithiadau_cwsmer AS T3 ON T2.id_cwsmer = T3.id_cwsmer WHERE T3.cod_statws = 'da' OR T2.manylion_cwsmer = 'Hardy Kutch'
SELECT T1.manylion_gwasanaeth FROM gwasanaethau AS T1 INNER JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth INNER JOIN rhyngweithiadau_cwsmer AS T3 ON T2.id_cwsmer = T3.id_cwsmer WHERE T3.cod_statws = 'gwael' AND T2.manylion_cwsmer = 'Hardy Kutch'
SELECT T1.manylion_gwasanaeth FROM gwasanaethau AS T1 INNER JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth INNER JOIN rhyngweithiadau_cwsmer AS T3 ON T2.id_cwsmer = T3.id_cwsmer WHERE T3.cod_statws = 'gwael' AND T2.manylion_cwsmer = 'Hardy Kutch'
SELECT T1.manylion_gwasanaeth FROM gwasanaethau AS T1 INNER JOIN rhyngweithiadau_cwsmer AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth INNER JOIN sianeli AS T3 ON T2.id_sianel = T3.id_sianel WHERE T3.manylion_sianel = '15 ij'
SELECT T1.manylion_gwasanaeth FROM gwasanaethau AS T1 INNER JOIN rhyngweithiadau_cwsmer AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth INNER JOIN sianeli AS T3 ON T2.id_sianel = T3.id_sianel WHERE T3.manylion_sianel = '15 ij'
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 INNER JOIN rhyngweithiadau_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer WHERE T2.cod_statws = 'Sownd' AND T2.manylion_gwasanaethau_a_sianeli = 'gwael'
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 INNER JOIN rhyngweithiadau_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer WHERE T2.cod_statws = 'Sownd' AND T2.manylion_gwasanaethau_a_sianeli = 'gwael'
SELECT COUNT(*) FROM rhyngweithiadau_cwsmer WHERE cod_statws = 'Llwyddiannus'
SELECT COUNT(*) FROM platfform_integreiddio WHERE manylion_platfform_integreiddio LIKE '%Llwyddiant%'
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 INNER JOIN rhyngweithiadau_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer INNER JOIN platfform_integreiddio AS T3 ON T2.id_rhyngweithiad_cwsmer = T3.id_rhyngweithiad_cwsmer WHERE T2.cod_statws = 'aflwyddiannus'
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 INNER JOIN rhyngweithiadau_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer INNER JOIN platfform_integreiddio AS T3 ON T2.id_rhyngweithiad_cwsmer = T3.id_rhyngweithiad_cwsmer WHERE T3.manylion_platfform_integreiddio = 'Methu'
SELECT manylion_gwasanaeth FROM gwasanaethau WHERE id_gwasanaeth NOT IN (SELECT id_gwasanaeth FROM cwsmeriaid_a_gwasanaethau)
SELECT manylion_gwasanaeth FROM gwasanaethau WHERE id_gwasanaeth NOT IN (SELECT id_gwasanaeth FROM cwsmeriaid_a_gwasanaethau)
SELECT cod_math_haen_ddadansoddol, COUNT(*) FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol
SELECT cod_math_haen_ddadansoddol, COUNT(*) FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol
SELECT manylion_gwasanaeth FROM gwasanaethau WHERE id_gwasanaeth IN (SELECT id_gwasanaeth FROM cwsmeriaid_a_gwasanaethau WHERE manylion_cwsmeriaid_a_gwasanaethau = 'anfodlon')
SELECT manylion_gwasanaeth FROM gwasanaethau WHERE id_gwasanaeth IN (SELECT id_gwasanaeth FROM cwsmeriaid_a_gwasanaethau WHERE manylion_cwsmeriaid_a_gwasanaethau = 'anfodlon')
SELECT count(*) FROM cerbydau
SELECT COUNT(*) FROM cerbydau
SELECT enw FROM cerbydau ORDER BY blwyddyn_model DESC
SELECT enw FROM cerbydau ORDER BY blwyddyn_model DESC
SELECT DISTINCT "math_o_system_yriant" FROM cerbydau
SELECT DISTINCT "math_o_system_yriant" FROM cerbydau
SELECT enw, math_o_system_yriant, cost_flynyddol_tanwydd FROM cerbydau WHERE blwyddyn_model IN (2013, 2014)
SELECT enw, math_o_system_yriant, cost_flynyddol_tanwydd FROM cerbydau WHERE blwyddyn_model IN (2013, 2014)
SELECT DISTINCT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model = 2014 OR blwyddyn_model = 2013
SELECT DISTINCT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model IN (2013, 2014)
SELECT math_o_system_yriant, COUNT(*) FROM cerbydau GROUP BY math_o_system_yriant
SELECT COUNT(DISTINCT id) FROM cerbydau
SELECT math_o_system_yriant FROM cerbydau GROUP BY math_o_system_yriant ORDER BY COUNT(*) DESC LIMIT 1
SELECT math_o_system_yriant FROM cerbydau GROUP BY math_o_system_yriant ORDER BY COUNT(*) DESC LIMIT 1
SELECT MIN(cost_flynyddol_tanwydd), MAX(cost_flynyddol_tanwydd), AVG(cost_flynyddol_tanwydd) FROM cerbydau
SELECT MIN(cost_flynyddol_tanwydd), MAX(cost_flynyddol_tanwydd), AVG(cost_flynyddol_tanwydd) FROM cerbydau
SELECT enw, blwyddyn_model FROM cerbydau WHERE cyfradd_economi_tanwydd_dinas <= cyfradd_economi_tanwydd_priffordd
SELECT enw, blwyddyn_model FROM cerbydau WHERE cyfradd_economi_tanwydd_dinas < cyfradd_economi_tanwydd_priffordd
SELECT T1.math_o_system_yriant, AVG(T2.cost_flynyddol_tanwydd) FROM cerbydau AS T1 INNER JOIN gostyngiad AS T3 ON T1.id = T3.id GROUP BY T1.math_o_system_yriant HAVING COUNT(T1.id) >= 2
SELECT T1.math_o_system_yriant, AVG(T1.cost_flynyddol_tanwydd) FROM cerbydau AS T1 GROUP BY T1.math_o_system_yriant HAVING COUNT(T1.id) >= 2
SELECT enw, oedran, credyd_aelodaeth FROM cwsmeriaid
SELECT enw, oedran, credyd_aelodaeth FROM cwsmeriaid
SELECT enw, oedran FROM cwsmeriaid ORDER BY credyd_aelodaeth DESC LIMIT 1
SELECT T1.enw, T1.oedran FROM cwsmeriaid AS T1 ORDER BY T1.credyd_aelodaeth DESC LIMIT 1
SELECT AVG(oedran) FROM cwsmeriaid WHERE credyd_aelodaeth > (SELECT AVG(credyd_aelodaeth) FROM cwsmeriaid)
SELECT AVG(oedran) FROM cwsmeriaid WHERE credyd_aelodaeth > (SELECT AVG(credyd_aelodaeth) FROM cwsmeriaid)
SELECT * FROM gostyngiad
SELECT * FROM gostyngiad
SELECT T1.enw, SUM(T2.cyfanswm_oriau) FROM cerbydau AS T1 INNER JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau GROUP BY T1.enw
SELECT T1.enw, SUM(T2.cyfanswm_oriau) FROM cerbydau AS T1 INNER JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau GROUP BY T1.enw
SELECT enw FROM cerbydau WHERE id NOT IN (SELECT id_cerbydau FROM hanes_rhentu)
SELECT enw FROM cerbydau WHERE id NOT IN (SELECT id_cerbydau FROM hanes_rhentu)
SELECT T1.enw FROM cwsmeriaid AS T1 INNER JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cwsmer GROUP BY T1.enw HAVING COUNT(T2.id) >= 2
SELECT T1.enw FROM cwsmeriaid AS T1 INNER JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cwsmer GROUP BY T1.id HAVING COUNT(T2.id) >= 2
SELECT T1.enw, T1.blwyddyn_model FROM cerbydau AS T1 INNER JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau GROUP BY T1.id ORDER BY COUNT(T2.id) DESC LIMIT 1
SELECT T1.enw, T1.blwyddyn_model FROM cerbydau AS T1 INNER JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau ORDER BY T2.cyfanswm_oriau DESC LIMIT 1
SELECT T1.enw FROM cerbydau AS T1 INNER JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau ORDER BY T2.cyfanswm_oriau DESC
SELECT T1.enw FROM cerbydau AS T1 INNER JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau ORDER BY T2.cyfanswm_oriau DESC
SELECT T1.enw FROM gostyngiad AS T1 INNER JOIN hanes_rhentu AS T2 ON T1.id = T2.id_gostyngiad GROUP BY T1.enw ORDER BY COUNT(T2.id) DESC LIMIT 1
SELECT T1.enw FROM gostyngiad AS T1 INNER JOIN hanes_rhentu AS T2 ON T1.id = T2.id_gostyngiad GROUP BY T1.enw ORDER BY COUNT(T2.id) DESC LIMIT 1
SELECT T1.enw, T1.math_o_system_yriant FROM cerbydau AS T1 INNER JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau WHERE T2.cyfanswm_oriau > 30
SELECT T1.enw, T1.math_o_system_yriant FROM cerbydau AS T1 INNER JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau WHERE T2.cyfanswm_oriau > 30
SELECT AVG(cyfradd_economi_tanwydd_dinas), AVG(cyfradd_economi_tanwydd_priffordd) FROM cerbydau GROUP BY math_o_system_yriant
SELECT avg(CASE WHEN T1.math_o_system_yriant = 'gas' THEN T1.cyfradd_economi_tanwydd_dinas ELSE NULL END), avg(CASE WHEN T1.math_o_system_yriant = 'gas' THEN T1.cyfradd_economi_tanwydd_priffordd ELSE NULL END) FROM cerbydau AS T1
SELECT AVG(swm_benthyciad) FROM benthyciadau_myfyriwr
SELECT AVG(swm_benthyciad) FROM benthyciadau_myfyriwr
SELECT data_bywgraffyddol, id_myfyriwr FROM myfyrwyr WHERE id_myfyriwr IN (SELECT id_myfyriwr FROM dosbarthiadau GROUP BY id_myfyriwr HAVING COUNT(*) >= 2) AND id_myfyriwr NOT IN (SELECT id_myfyriwr FROM cadwn_ol GROUP BY id_myfyriwr HAVING COUNT(*) >= 2)
SELECT T1.data_bywgraffyddol, T1.id_myfyriwr FROM myfyrwyr AS T1 WHERE T1.id_myfyriwr IN (SELECT T3.id_myfyriwr FROM dosbarthiadau AS T3 GROUP BY T3.id_myfyriwr HAVING COUNT(T3.id_dosbarth) >= 2) OR T1.id_myfyriwr IN (SELECT T4.id_myfyriwr FROM cadwn_ol AS T4 GROUP BY T4.id_myfyriwr HAVING COUNT(T4.id_cadwn_ol) < 2)
SELECT T1.manylion_athro FROM athrawon AS T1 INNER JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro WHERE T2.manylion_dosbarth LIKE '%data%' AND T2.manylion_dosbarth NOT LIKE '%rhwyd%'
SELECT T1.manylion_athro FROM athrawon AS T1 INNER JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro WHERE T2.manylion_dosbarth LIKE '%data%' AND T1.id_athro NOT IN (SELECT T3.id_athro FROM dosbarthiadau AS T3 WHERE T3.manylion_dosbarth LIKE '%rhwyd%')
SELECT data_bywgraffyddol FROM myfyrwyr WHERE id_myfyriwr NOT IN (SELECT id_myfyriwr FROM cadwn_ol) AND id_myfyriwr NOT IN (SELECT id_myfyriwr FROM benthyciad_myfyriwr)
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 LEFT JOIN cadwn_ol AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr LEFT JOIN benthyciadau_myfyriwr AS T3 ON T1.id_myfyriwr = T3.id_myfyriwr WHERE T2.id_cadwn_ol IS NULL AND T3.id_benthyciad_myfyriwr IS NULL
SELECT B.swm_benthyciad, B.dyddiad_benthyciad FROM benthyciadau_myfyriwr AS B JOIN myfyrwyr AS M ON B.id_myfyriwr = M.id_myfyriwr JOIN cyflawniadau AS C ON M.id_myfyriwr = C.id_myfyriwr GROUP BY M.id_myfyriwr HAVING COUNT(C.id_cyflawniad) >= 2
SELECT SUM(Benthyciadau_myfyriwr.swm_benthyciad), Benthyciadau_myfyriwr.dyddiad_benthyciad FROM Benthyciadau_myfyriwr WHERE Benthyciadau_myfyriwr.id_myfyriwr IN ( SELECT id_myfyriwr FROM Cyflawniadau GROUP BY id_myfyriwr HAVING COUNT(*) >= 2 )
SELECT id_athro, manylion_athro FROM athrawon WHERE id_athro IN (SELECT id_athro FROM dosbarthiadau GROUP BY id_athro ORDER BY COUNT(*) DESC LIMIT 1)
SELECT T1.manylion_athro, T1.id_athro FROM athrawon AS T1 INNER JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro GROUP BY T1.id_athro ORDER BY COUNT(T2.id_dosbarth) DESC LIMIT 1
SELECT DISTINCT "disgrifiad_math_cadwn_ol" FROM "math_cadwn_ol_cyfeirio"
SELECT DISTINCT "disgrifiad_math_cadwn_ol" FROM "math_cadwn_ol_cyfeirio"
SELECT T1.manylion_myfyriwr, T2.disgrifiad_math_cyfeiriad FROM myfyrwyr AS T1 INNER JOIN mathau_cyfeiriad_cyfeirio AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT T1.manylion_myfyriwr, T2.disgrifiad_math_cyfeiriad FROM myfyrwyr AS T1 INNER JOIN mathau_cyfeiriad_cyfeirio AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT T1.manylion_cyfeiriad, T2.data_bywgraffyddol FROM cyfeiriadau AS T1 INNER JOIN myfyrwyr AS T2 ON T1.id_cyfeiriad = T2.id_myfyriwr
SELECT T1.manylion_cyfeiriad, T2.data_bywgraffyddol FROM cyfeiriadau AS T1 INNER JOIN myfyrwyr AS T2 ON T1.id_cyfeiriad = T2.id_myfyriwr
SELECT data_bywgraffyddol, dyddiad_trawsgrifiad FROM myfyrwyr INNER JOIN trawsgrifiadau ON myfyrwyr.id_myfyriwr = trawsgrifiadau.id_myfyriwr
SELECT T1.data_bywgraffyddol, T2.dyddiad_trawsgrifiad FROM myfyrwyr AS T1 INNER JOIN trawsgrifiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT COUNT(T1.id_monitro_ymddygiad), T1.manylion_monitro_ymddygiad FROM monitro_ymddygiad AS T1 GROUP BY T1.manylion_monitro_ymddygiad ORDER BY COUNT(T1.id_monitro_ymddygiad) DESC LIMIT 1
SELECT COUNT(T1.manylion_monitro_ymddygiad), T1.manylion_monitro_ymddygiad FROM monitro_ymddygiad AS T1 GROUP BY T1.manylion_monitro_ymddygiad ORDER BY COUNT(T1.manylion_monitro_ymddygiad) DESC LIMIT 1
SELECT T1.data_bywgraffyddol, T1.manylion_myfyriwr FROM myfyrwyr AS T1 INNER JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T1.id_myfyriwr IN (SELECT id_myfyriwr FROM monitro_ymddygiad GROUP BY id_myfyriwr HAVING COUNT(*) = 3)
SELECT T1.data_bywgraffyddol, T1.manylion_myfyriwr FROM myfyrwyr AS T1 INNER JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T2.manylion_monitro_ymddygiad ORDER BY COUNT(T2.id_monitro_ymddygiad) DESC LIMIT 1
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr ORDER BY COUNT(T2.id_monitro_ymddygiad) DESC LIMIT 1
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 INNER JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr ORDER BY COUNT(T2.id_monitro_ymddygiad) DESC LIMIT 1
SELECT T1.data_bywgraffyddol, T2.dyddiad_digwyddiad FROM myfyrwyr AS T1 INNER JOIN digwyddiadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT T1.data_bywgraffyddol, T2.dyddiad_digwyddiad FROM myfyrwyr AS T1 INNER JOIN digwyddiadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT COUNT(T1.id_myfyriwr) FROM digwyddiadau_myfyriwr AS T1 INNER JOIN mathau_digwyddiad_cyfeirio AS T2 ON T1.cod_math_digwyddiad = T2.cod_math_digwyddiad GROUP BY T1.cod_math_digwyddiad ORDER BY COUNT(T1.id_myfyriwr) DESC LIMIT 1
SELECT COUNT(T1.id_myfyriwr), T2.disgrifiad_math_digwyddiad FROM digwyddiadau_myfyriwr AS T1 INNER JOIN mathau_digwyddiad_cyfeirio AS T2 ON T1.cod_math_digwyddiad = T2.cod_math_digwyddiad GROUP BY T1.cod_math_digwyddiad ORDER BY COUNT(T1.id_myfyriwr) DESC LIMIT 1
SELECT T1.manylion_cyflawniad, T2.disgrifiad_math_cyflawniad FROM cyflawniadau AS T1 INNER JOIN math_cyflawniad_cyfeirio AS T2 ON T1.cod_math_cyflawniad = T2.cod_math_cyflawniad
SELECT T1.manylion_cyflawniad, T2.disgrifiad_math_cyflawniad FROM cyflawniadau AS T1 INNER JOIN math_cyflawniad_cyfeirio AS T2 ON T1.cod_math_cyflawniad = T2.cod_math_cyflawniad
SELECT COUNT(DISTINCT T1.id_athro) FROM athrawon AS T1 INNER JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro WHERE T2.id_myfyriwr NOT IN (SELECT id_myfyriwr FROM cyflawniadau)
SELECT COUNT(DISTINCT T1.id_athro) FROM athrawon AS T1 INNER JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro WHERE T2.id_myfyriwr NOT IN (SELECT id_myfyriwr FROM cyflawniadau)
SELECT dyddiad_trawsgrifiad, manylion_trawsgrifiad FROM trawsgrifiadau
SELECT dyddiad_trawsgrifiad, manylion_trawsgrifiad FROM trawsgrifiadau
SELECT "cod_math_cyflawniad", "manylion_cyflawniad", "dyddiad_cyflawniad" FROM "cyflawniadau"
SELECT T1.cod_math_cyflawniad, T1.manylion_cyflawniad, T1.dyddiad_cyflawniad FROM cyflawniadau AS T1
SELECT "dyddiad_ac_amser_dechrau_cadwn_ol", "dyddiad_ac_amser_gorffen_cadwn_ol" FROM cadwn_ol
SELECT dyddiad_ac_amser_dechrau_cadwn_ol, dyddiad_ac_amser_gorffen_cadwn_ol FROM cadwn_ol
SELECT data_bywgraffyddol FROM myfyrwyr WHERE manylion_myfyriwr LIKE '%Suite%'
SELECT data_bywgraffyddol FROM myfyrwyr WHERE manylion_myfyriwr LIKE '%Suite%'
SELECT T1.manylion_athro, T2.manylion_myfyriwr FROM athrawon AS T1 INNER JOIN dosbarthiadau AS T3 ON T1.id_athro = T3.id_athro INNER JOIN myfyrwyr AS T2 ON T3.id_myfyriwr = T2.id_myfyriwr
SELECT COUNT(T1.id_myfyriwr) FROM Dosbarthiadau AS T1 INNER JOIN Athrawon AS T2 ON T1.id_athro = T2.id_athro
SELECT COUNT(T1.id_dosbarth), T2.id_athro FROM Dosbarthiadau AS T1 INNER JOIN Athrawon AS T2 ON T1.id_athro = T2.id_athro GROUP BY T2.id_athro ORDER BY COUNT(T1.id_dosbarth) DESC LIMIT 1
SELECT T1.id_athro, COUNT(T2.id_dosbarth) FROM athrawon AS T1 INNER JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro GROUP BY T1.id_athro ORDER BY COUNT(T2.id_dosbarth) DESC LIMIT 1
SELECT T1.id_myfyriwr, COUNT(T2.id_dosbarth) AS max_courses FROM myfyrwyr AS T1 INNER JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr ORDER BY max_courses DESC LIMIT 1
SELECT T1.id_myfyriwr, COUNT(T2.id_dosbarth) FROM myfyrwyr AS T1 INNER JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr ORDER BY COUNT(T2.id_dosbarth) DESC LIMIT 1
SELECT T1.id_myfyriwr, T1.manylion_myfyriwr FROM myfyrwyr AS T1 INNER JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING COUNT(T2.id_dosbarth) = 2
SELECT T1.id_myfyriwr, T1.manylion_myfyriwr FROM myfyrwyr AS T1 INNER JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING COUNT(T2.id_dosbarth) = 2
SELECT T1.cod_math_cadwn_ol, T1.disgrifiad_math_cadwn_ol FROM math_cadwn_ol_cyfeirio AS T1 ORDER BY COUNT(T1.cod_math_cadwn_ol) LIMIT 1
SELECT T1.cod_math_cadwn_ol, T1.disgrifiad_math_cadwn_ol FROM math_cadwn_ol_cyfeirio AS T1 ORDER BY COUNT(T1.cod_math_cadwn_ol) LIMIT 1
SELECT T1.data_bywgraffyddol, T1.manylion_myfyriwr FROM myfyrwyr AS T1 INNER JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T2.swm_benthyciad > (SELECT AVG(swm_benthyciad) FROM benthyciadau_myfyriwr)
SELECT data_bywgraffyddol, manylion_myfyriwr FROM myfyrwyr WHERE id_myfyriwr IN (SELECT id_myfyriwr FROM benthyciadau_myfyriwr WHERE swm_benthyciad > (SELECT AVG(swm_benthyciad) FROM benthyciadau_myfyriwr))
SELECT MIN(dyddiad_benthyciad) FROM benthyciadau_myfyriwr
SELECT MIN(dyddiad_benthyciad) FROM benthyciadau_myfyriwr
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 INNER JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr ORDER BY T2.swm_benthyciad ASC LIMIT 1
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 INNER JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr ORDER BY T2.swm_benthyciad ASC LIMIT 1
SELECT Dyddiad_trawsgrifiad FROM Trawsgrifiadau WHERE id_myfyriwr = (SELECT id_myfyriwr FROM Benthyciadau_myfyriwr ORDER BY Swm_benthyciad DESC LIMIT 1)
SELECT Trawsgrifiadau.dyddiad_trawsgrifiad FROM Trawsgrifiadau JOIN Myfyrwyr ON Trawsgrifiadau.id_myfyriwr = Myfyrwyr.id_myfyriwr JOIN Benthyciadau_myfyriwr ON Myfyrwyr.id_myfyriwr = Benthyciadau_myfyriwr.id_myfyriwr ORDER BY Benthyciadau_myfyriwr.swm_benthyciad DESC LIMIT 1
SELECT T1.manylion_athro FROM athrawon AS T1 INNER JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro WHERE T2.id_myfyriwr = (SELECT id_myfyriwr FROM trawsgrifiadau ORDER BY id_trawsgrifiad ASC LIMIT 1)
SELECT T1.manylion_athro FROM athrawon AS T1 INNER JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro INNER JOIN myfyrwyr AS T3 ON T2.id_myfyriwr = T3.id_myfyriwr INNER JOIN trawsgrifiadau AS T4 ON T3.id_myfyriwr = T4.id_myfyriwr ORDER BY T4.dyddiad_trawsgrifiad ASC LIMIT 1
SELECT T1.id_myfyriwr, SUM(T1.swm_benthyciad) FROM benthyciadau_myfyriwr AS T1 GROUP BY T1.id_myfyriwr
SELECT T1.id_myfyriwr, SUM(T2.swm_benthyciad) FROM myfyrwyr AS T1 INNER JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr
SELECT T1.id_myfyriwr, T1.data_bywgraffyddol, COUNT(T2.id_dosbarth) AS Cyfrif_Cwrs FROM myfyrwyr AS T1 INNER JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr
SELECT T1.id_myfyriwr, T1.data_bywgraffyddol, COUNT(T2.id_dosbarth) FROM myfyrwyr AS T1 INNER JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr
SELECT COUNT(DISTINCT id_myfyriwr) FROM cadwn_ol
SELECT COUNT(DISTINCT id_myfyriwr) FROM cadwn_ol
SELECT T1.cod_math_cyfeiriad, T2.disgrifiad_math_cyfeiriad FROM cyfeiriadau_myfyrwyr AS T1 INNER JOIN mathau_cyfeiriad_cyfeirio AS T2 ON T1.cod_math_cyfeiriad = T2.cod_math_cyfeiriad GROUP BY T1.cod_math_cyfeiriad ORDER BY COUNT(T1.id_cyfeiriad_myfyriwr) DESC LIMIT 1
SELECT T1.cod_math_cyfeiriad, T2.disgrifiad_math_cyfeiriad FROM cyfeiriadau_myfyrwyr AS T1 INNER JOIN mathau_cyfeiriad_cyfeirio AS T2 ON T1.cod_math_cyfeiriad = T2.cod_math_cyfeiriad GROUP BY T1.cod_math_cyfeiriad ORDER BY COUNT(T1.id_cyfeiriad_myfyriwr) DESC LIMIT 1
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 INNER JOIN digwyddiadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr LEFT JOIN benthyciadau_myfyriwr AS T3 ON T1.id_myfyriwr = T3.id_myfyriwr WHERE T3.id_benthyciad_myfyriwr IS NULL
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 INNER JOIN digwyddiadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr LEFT JOIN benthyciadau_myfyriwr AS T3 ON T1.id_myfyriwr = T3.id_myfyriwr WHERE T3.id_benthyciad_myfyriwr IS NULL
SELECT T1.dyddiad_o, T1.dyddiad_tan FROM Cyfeiriadau_myfyrwyr AS T1 INNER JOIN Trawsgrifiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE (SELECT COUNT(*) FROM Trawsgrifiadau WHERE id_myfyriwr = T1.id_myfyriwr) = 2
SELECT T1.dyddiad_o, T1.dyddiad_tan FROM Cyfeiriadau_myfyrwyr AS T1 INNER JOIN Trawsgrifiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE ( SELECT COUNT(id_trawsgrifiad) FROM Trawsgrifiadau WHERE id_myfyriwr = T1.id_myfyriwr ) = 2
SELECT dyddiad_ac_amser_dechrau_cadwn_ol FROM cadwn_ol
SELECT dyddiad_ac_amser_dechrau_cadwn_ol FROM cadwn_ol
SELECT enw FROM awdur
SELECT enw FROM awdur
SELECT enw, cyfeiriad FROM cleient
SELECT enw, cyfeiriad FROM cleient
SELECT title, isbn, price_selling FROM book
SELECT titol, isbn, pris_gwerthu FROM llyfr
SELECT COUNT(*) FROM llyfr
SELECT COUNT(*) FROM llyfr
SELECT COUNT(*) FROM awdur
SELECT COUNT(*) FROM awdur
SELECT COUNT(*) FROM cleient
SELECT COUNT(*) FROM cleient
SELECT enw, cyfeiriad FROM cleient ORDER BY enw
SELECT enw, cyfeiriad FROM cleient ORDER BY enw
SELECT T1.teitl, T2.enw FROM llyfr AS T1 INNER JOIN awdur AS T2 ON T1.awdur = T2.id_awdur
SELECT llyfr.teitl, awdur.enw FROM llyfr INNER JOIN awdur ON llyfr.awdur = awdur.id_awdur
SELECT T1.id_archeb, T2.enw FROM archebion AS T1 INNER JOIN cleient AS T2 ON T1.id_cleient = T2.id_cleient
SELECT T1.id_archeb, T2.enw FROM archebion AS T1 INNER JOIN cleient AS T2 ON T1.id_cleient = T2.id_cleient
SELECT T1.enw, COUNT(T2.isbn) FROM awdur AS T1 INNER JOIN llyfr_awdur AS T3 ON T1.id_awdur = T3.awdur INNER JOIN llyfr AS T2 ON T3.isbn = T2.isbn GROUP BY T1.enw
SELECT T1.enw, COUNT(T2.isbn) FROM awdur AS T1 INNER JOIN llyfr_awdur AS T3 ON T1.id_awdur = T3.awdur INNER JOIN llyfr AS T2 ON T3.isbn = T2.isbn GROUP BY T1.enw
SELECT isbn FROM archeb_lyfrau GROUP BY isbn
SELECT T1.isbn, COUNT(T2.id_archeb) FROM llyfr AS T1 INNER JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn GROUP BY T1.isbn
SELECT T1.isbn, SUM(T2.swm) FROM llyfr AS T1 INNER JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn GROUP BY T1.isbn
SELECT T1.isbn, SUM(T2.swm) FROM llyfr AS T1 INNER JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn GROUP BY T1.isbn
SELECT T1.teitl FROM llyfr AS T1 INNER JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn GROUP BY T1.isbn ORDER BY COUNT(T2.isbn) DESC LIMIT 1
SELECT T1.teitl FROM llyfr AS T1 INNER JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn GROUP BY T1.isbn ORDER BY COUNT(T2.isbn) DESC LIMIT 1
SELECT llyfr.teitl, llyfr.pris_prynu FROM llyfr INNER JOIN archeb_lyfrau ON llyfr.isbn = archeb_lyfrau.isbn ORDER BY archeb_lyfrau.swm DESC LIMIT 1
SELECT llyfr.teitl, llyfr.pris_prynu FROM llyfr JOIN archeb_lyfrau ON llyfr.isbn = archeb_lyfrau.isbn ORDER BY archeb_lyfrau.swm DESC LIMIT 1
SELECT T1.teitl FROM llyfr AS T1 INNER JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn
SELECT DISTINCT T1.teitl FROM llyfr AS T1 INNER JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn
SELECT DISTINCT enw FROM cleient WHERE id_cleient IN (SELECT id_cleient FROM archebion)
SELECT DISTINCT enw FROM cleient WHERE id_cleient IN (SELECT id_cleient FROM archebion)
SELECT T1.enw, COUNT(T2.id_archeb) FROM cleient AS T1 INNER JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.enw
SELECT T1.enw, COUNT(T2.id_archeb) FROM cleient AS T1 INNER JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.enw
SELECT T1.enw FROM cleient AS T1 INNER JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.id_cleient ORDER BY COUNT(T2.id_archeb) DESC LIMIT 1
SELECT T1.enw FROM cleient AS T1 INNER JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.id_cleient ORDER BY COUNT(T2.id_archeb) DESC LIMIT 1
SELECT T1.enw, SUM(T3.swm) FROM cleient AS T1 INNER JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient INNER JOIN archeb_lyfrau AS T3 ON T2.id_archeb = T3.id_archeb GROUP BY T1.enw
SELECT T1.enw, SUM(T3.swm) FROM cleient AS T1 INNER JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient INNER JOIN archeb_lyfrau AS T3 ON T2.id_archeb = T3.id_archeb GROUP BY T1.enw
SELECT T1.enw FROM cleient AS T1 INNER JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient INNER JOIN archeb_lyfrau AS T3 ON T2.id_archeb = T3.id_archeb GROUP BY T1.id_cleient ORDER BY SUM(T3.swm) DESC LIMIT 1
SELECT T1.enw FROM cleient AS T1 INNER JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient INNER JOIN archeb_lyfrau AS T3 ON T2.id_archeb = T3.id_archeb GROUP BY T1.id_cleient ORDER BY SUM(T3.swm) DESC LIMIT 1
SELECT Titl FROM llyfr WHERE isbn NOT IN (SELECT isbn FROM archeb_lyfrau)
SELECT "teitl" FROM "llyfr" WHERE "isbn" NOT IN (SELECT "isbn" FROM "archeb_lyfrau")
SELECT enw FROM cleient WHERE id_cleient NOT IN (SELECT id_cleient FROM archebion)
SELECT enw FROM cleient WHERE id_cleient NOT IN (SELECT id_cleient FROM archebion)
SELECT MAX(pris_gwerthu), MIN(pris_gwerthu) FROM llyfr
SELECT MAX(pris_gwerthu), MIN(pris_gwerthu) FROM llyfr
SELECT avg(pris_prynu), avg(pris_gwerthu) FROM llyfr
SELECT pris_prynu, pris_gwerthu FROM llyfr
SELECT MAX(pris_gwerthu - pris_prynu) FROM llyfr
SELECT MAX(pris_gwerthu - pris_prynu) FROM llyfr
SELECT "teitl" FROM "llyfr" WHERE "pris_gwerthu" > (SELECT AVG("pris_gwerthu") FROM "llyfr")
SELECT titl FROM llyfr WHERE pris_gwerthu > (SELECT AVG(pris_gwerthu) FROM llyfr)
SELECT Titl FROM Llyfr ORDER BY Pris_gwerthu ASC LIMIT 1
SELECT Titl FROM Llyfr WHERE Pris_gwerthu = (SELECT MIN(Pris_gwerthu) FROM Llyfr)
SELECT titel FROM llyfr ORDER BY pris_prynu DESC LIMIT 1
SELECT titl FROM llyfr ORDER BY pris_prynu DESC LIMIT 1
SELECT avg(pris_gwerthu) FROM llyfr WHERE awdur = 'George Orwell'
SELECT avg(pris_gwerthu) FROM llyfr WHERE awdur = 'George Orwell'
SELECT "pris_gwerthu" FROM "llyfr" WHERE "awdur" = "Plato"
SELECT T1.pris_gwerthu FROM llyfr AS T1 INNER JOIN awdur AS T2 ON T1.awdur = T2.enw WHERE T2.enw = 'Plato'
SELECT titel FROM llyfr WHERE awdur = 'George Orwell' ORDER BY pris_gwerthu ASC LIMIT 1
SELECT Titl FROM Llyfr WHERE Awdur = "George Orwell" ORDER BY Pris_gwerthu ASC LIMIT 1
SELECT Titl FROM llyfr WHERE awdur = 'Plato' AND pris_prynu < (SELECT AVG(pris_gwerthu) FROM llyfr)
SELECT Titl FROM llyfr WHERE Awdur = 'Plato' AND Pris_gwerthu < (SELECT AVG(Pris_gwerthu) FROM llyfr)
SELECT T1.enw FROM awdur AS T1 INNER JOIN llyfr AS T2 ON T1.id_awdur = T2.awdur WHERE T2.teitl = "Balchder a Rhagfarn"
SELECT T1.enw FROM awdur AS T1 INNER JOIN llyfr AS T2 ON T1.id_awdur = T2.awdur WHERE T2.teitl = 'Balchder a Rhagfarn'
SELECT Titl FROM llyfr WHERE Awdur LIKE '%Plato%'
SELECT Titl FROM Llyfr WHERE Awdur IN (SELECT Enw FROM Awdur WHERE Enw LIKE '%Plato%')
SELECT COUNT(T1.id_archeb) FROM archeb_lyfrau AS T1 INNER JOIN llyfr AS T2 ON T1.isbn = T2.isbn WHERE T2.teitl = "Balchder a Rhagfarn"
SELECT COUNT(T1.id_archeb) FROM archebion AS T1 INNER JOIN llyfr_awdur AS T2 ON T1.id_archeb = T2.id_archeb INNER JOIN llyfr AS T3 ON T2.isbn = T3.isbn WHERE T3.teitl = 'Balchder a Rhagfarn'
SELECT DISTINCT T1.id_archeb FROM archeb_lyfrau T1 INNER JOIN llyfr T2 ON T1.isbn = T2.isbn WHERE T2.teitl = 'Balchder a Rhagfarn' INTERSECT SELECT DISTINCT T1.id_archeb FROM archeb_lyfrau T1 INNER JOIN llyfr T2 ON T1.isbn = T2.isbn WHERE T2.teitl = 'Y Tywysog Bach'
SELECT DISTINCT T1.id_archeb FROM archeb_lyfrau T1 INNER JOIN llyfr T2 ON T1.isbn = T2.isbn WHERE T2.teitl = 'Balchder a Rhagfarn' OR T2.teitl = 'Y Tywysog Bach'
SELECT DISTINCT T1.isbn FROM archeb_lyfrau AS T1 INNER JOIN archebion AS T2 ON T1.id_archeb = T2.id_archeb INNER JOIN cleient AS T3 ON T2.id_cleient = T3.id_cleient WHERE T3.enw = 'Peter Doe' INTERSECT SELECT DISTINCT T1.isbn FROM archeb_lyfrau AS T1 INNER JOIN archebion AS T2 ON T1.id_archeb = T2.id_archeb INNER JOIN cleient AS T3 ON T2.id_cleient = T3.id_cleient WHERE T3.enw = 'James Smith'
SELECT DISTINCT T1.isbn FROM archeb_lyfrau AS T1 INNER JOIN archebion AS T2 ON T1.id_archeb = T2.id_archeb INNER JOIN cleient AS T3 ON T2.id_cleient = T3.id_cleient WHERE T3.enw = 'Peter Doe' OR T3.enw = 'James Smith'
SELECT T1.teitl FROM llyfr AS T1 INNER JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn INNER JOIN archebion AS T3 ON T2.id_archeb = T3.id_archeb INNER JOIN cleient AS T4 ON T3.id_cleient = T4.id_cleient WHERE T4.enw = 'Peter Doe' AND T4.enw != 'James Smith'
SELECT T1.teitl FROM llyfr AS T1 INNER JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn INNER JOIN archebion AS T3 ON T2.id_archeb = T3.id_archeb INNER JOIN cleient AS T4 ON T3.id_cleient = T4.id_cleient WHERE T4.enw = 'Peter Doe' AND T4.id_cleient NOT IN (SELECT T4.id_cleient FROM llyfr AS T1 INNER JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn INNER JOIN archebion AS T3 ON T2.id_archeb = T3.id_archeb INNER JOIN cleient AS T4 ON T3.id_cleient = T4.id_cleient WHERE T4.enw = 'James Smith')
SELECT T1.enw FROM cleient AS T1 INNER JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient INNER JOIN archeb_lyfrau AS T3 ON T2.id_archeb = T3.id_archeb INNER JOIN llyfr AS T4 ON T3.isbn = T4.isbn WHERE T4.teitl = 'Balchder a Rhagfarn'
SELECT DISTINCT T1.enw FROM cleient AS T1 INNER JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient INNER JOIN archeb_lyfrau AS T3 ON T2.id_archeb = T3.id_archeb INNER JOIN llyfr AS T4 ON T3.isbn = T4.isbn WHERE T4.teitl = 'Balchder a Rhagfarn'
SELECT count(*) FROM llyfr
SELECT teitl FROM llyfr ORDER BY tudalennau ASC
SELECT teitl FROM llyfr ORDER BY tudalennau DESC
SELECT math, rhyddhau FROM llyfr
SELECT titl, MAX(penodau), MIN(penodau) FROM llyfr GROUP BY titl
SELECT teitl FROM llyfr WHERE teitl != 'Bardd'
SELECT AVG(sgor) FROM adolygiad
SELECT llyfr.teitl, adolygiad.sgor FROM llyfr INNER JOIN adolygiad ON llyfr.id_llyfr = adolygiad.id_llyfr
SELECT T1.sgor FROM adolygiad AS T1 INNER JOIN llyfr AS T2 ON T1.id_llyfr = T2.id_llyfr ORDER BY T2.penodau DESC LIMIT 1
SELECT MIN(tudalennau) FROM llyfr
SELECT T1.teitl FROM llyfr AS T1 INNER JOIN adolygiad AS T2 ON T1.id_llyfr = T2.id_llyfr ORDER BY T2.safle DESC LIMIT 1
SELECT AVG(darllenwyr_mewn_miliynau) FROM adolygiad WHERE id_llyfr IN (SELECT id_llyfr FROM llyfr WHERE math = "Nofel")
SELECT math, COUNT(*) FROM llyfr GROUP BY math
SELECT math FROM llyfr GROUP BY math ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT math FROM llyfr WHERE id_llyfr IN (SELECT id_llyfr FROM adolygiad GROUP BY id_llyfr HAVING COUNT(*) >= 3)
SELECT T1.teitl FROM llyfr AS T1 INNER JOIN adolygiad AS T2 ON T1.id_llyfr = T2.id_llyfr ORDER BY T2.sgor ASC
SELECT Llyfr.teitl, Llyfr.sain FROM Llyfr INNER JOIN Adolygiad ON Llyfr.id_llyfr = Adolygiad.id_llyfr ORDER BY Adolygiad.darllenwyr_mewn_miliynau DESC
SELECT COUNT(T1.id_llyfr) FROM llyfr AS T1 LEFT JOIN adolygiad AS T2 ON T1.id_llyfr = T2.id_llyfr WHERE T2.id_adolygiad IS NULL
SELECT DISTINCT math FROM llyfr WHERE penodau > 75 OR penodau < 50
SELECT COUNT(DISTINCT math) FROM llyfr
SELECT math, teitl FROM llyfr WHERE id_llyfr NOT IN (SELECT id_llyfr FROM adolygiad)
SELECT COUNT(*) FROM cwsmer
SELECT COUNT(id_cwsmer) FROM cwsmer
SELECT enw FROM cwsmer ORDER BY lefel_aelodaeth ASC
SELECT enw FROM cwsmer ORDER BY lefel_aelodaeth ASC
SELECT cenedligrwydd, credyd_cerdyn FROM cwsmer
SELECT cenedligrwydd, credyd_cerdyn FROM cwsmer
SELECT enw FROM cwsmer WHERE cenedligrwydd IN ('Lloegr', 'Awstralia')
SELECT enw FROM cwsmer WHERE cenedligrwydd IN ('Lloegr', 'Awstralia')
SELECT AVG(credyd_cerdyn) FROM cwsmer WHERE lefel_aelodaeth > 1
SELECT avg(credyd_cerdyn) FROM cwsmer WHERE lefel_aelodaeth > 1
SELECT credyd_cerdyn FROM cwsmer WHERE lefel_aelodaeth = (SELECT MAX(lefel_aelodaeth) FROM cwsmer)
SELECT credyd_cerdyn FROM cwsmer ORDER BY lefel_aelodaeth DESC LIMIT 1
SELECT cenedligrwydd, COUNT(*) FROM cwsmer GROUP BY cenedligrwydd
SELECT cenedligrwydd, COUNT(id_cwsmer) FROM cwsmer GROUP BY cenedligrwydd
SELECT cenedligrwydd FROM cwsmer GROUP BY cenedligrwydd ORDER BY COUNT(*) DESC LIMIT 1
SELECT cenedligrwydd FROM cwsmer GROUP BY cenedligrwydd ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT cenedligrwydd FROM cwsmer WHERE credyd_cerdyn < 50 OR credyd_cerdyn > 75
SELECT DISTINCT lefel_aelodaeth FROM cwsmer WHERE credyd_cerdyn > 50 OR credyd_cerdyn < 75
SELECT T1.enw, T2.enw_saig FROM cwsmer AS T1 INNER JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer
SELECT T1.enw, T2.enw_saig FROM cwsmer AS T1 INNER JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer
SELECT T1.enw, T2.enw_saig FROM cwsmer AS T1 INNER JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer ORDER BY T2.maint DESC
SELECT T1.enw AS cwsmer, T2.enw_saig FROM cwsmer AS T1 INNER JOIN archeb_cwsmer AS T3 ON T1.id_cwsmer = T3.id_cwsmer INNER JOIN saig AS T2 ON T3.enw_saig = T2.enw_saig ORDER BY T2.maint DESC
SELECT T1.enw, SUM(T2.maint) FROM cwsmer AS T1 INNER JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.enw
SELECT T1.enw, SUM(T2.maint) FROM cwsmer AS T1 INNER JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.enw
SELECT T1.enw FROM cwsmer AS T1 INNER JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer WHERE T2.maint > 1
SELECT T1.enw FROM cwsmer AS T1 INNER JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer WHERE T2.maint > 1
SELECT DISTINCT rheolwr FROM cangen
SELECT DISTINCT rheolwr FROM cangen
SELECT T1.enw FROM cwsmer AS T1 WHERE T1.id_cwsmer NOT IN (SELECT id_cwsmer FROM archeb_cwsmer)
SELECT T1.enw FROM cwsmer AS T1 WHERE T1.id_cwsmer NOT IN (SELECT id_cwsmer FROM archeb_cwsmer)
SELECT COUNT(*) FROM aelod
SELECT enw FROM aelod ORDER BY oedran ASC
SELECT enw, cenedligrwydd FROM aelod
SELECT enw FROM aelod WHERE cenedligrwydd != 'Lloegr'
SELECT enw FROM aelod WHERE oedran = 19 OR oedran = 20
SELECT enw FROM aelod ORDER BY oedran ASC LIMIT 1
SELECT cenedligrwydd, COUNT(*) FROM aelod GROUP BY cenedligrwydd
SELECT cenedligrwydd FROM aelod GROUP BY cenedligrwydd ORDER BY COUNT(*) DESC LIMIT 1
SELECT cenedligrwydd FROM aelod GROUP BY cenedligrwydd HAVING COUNT(*) >= 2
SELECT T1.enw, T2.enw_clwb FROM aelod AS T1 INNER JOIN arweinydd_clwb AS T3 ON T1.id_aelod = T3.id_aelod INNER JOIN clwb AS T2 ON T3.id_clwb = T2.id_clwb
SELECT T1.arweinydd_tim FROM clwb AS T1 WHERE T1.safle_cyffredinol > 100
SELECT T1.arweinydd_tim FROM clwb AS T1 INNER JOIN arweinydd_clwb AS T2 ON T1.id_clwb = T2.id_clwb WHERE T2.blwyddyn_ymuno < '2018'
SELECT T1.arweinydd_tim FROM clwb AS T1 WHERE T1.enw_clwb = "Houston"
SELECT enw FROM aelod WHERE id_aelod NOT IN (SELECT id_aelod FROM arweinydd_clwb)
SELECT DISTINCT cenedligrwydd FROM aelod WHERE oedran > 22 OR oedran < 19
SELECT AVG(oedran) FROM aelod WHERE id_aelod IN (SELECT id_aelod FROM arweinydd_clwb)
SELECT enw_clwb FROM clwb WHERE enw_clwb LIKE '%state%'
SELECT enw_is_set_casgliad FROM is_setiau_casgliad
SELECT enw_is_set_casgliad FROM is_setiau_casgliad
SELECT manylion_is_set_casgliad FROM is_setiau_casgliad WHERE enw_is_set_casgliad = 'Prif gasgliad'
SELECT T1.manylion_is_set_casgliad FROM is_setiau_casgliad AS T1 INNER JOIN aelodau_is_set_casgliad AS T2 ON T1.id_is_set_casgliad = T2.id_is_set_casgliad WHERE T1.enw_is_set_casgliad = 'Prif gasgliad'
SELECT enw_is_set_dogfen FROM is_setiau_dogfen
SELECT enw_is_set_dogfen FROM is_setiau_dogfen
SELECT manylion_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT manylion_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen
SELECT T1.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T1 WHERE T1.perchennog = 'Marlin'
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT T1.perchennog FROM gwrthrychau_dogfen AS T1 INNER JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen INNER JOIN casgliadau AS T3 ON T2.id_casgliad = T3.id_casgliad WHERE T3.disgrifiad_casgliad = 'Casgliad Braeden'
SELECT DISTINCT T1.perchennog FROM gwrthrychau_dogfen AS T1 INNER JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen INNER JOIN casgliadau AS T3 ON T2.id_casgliad = T3.id_casgliad WHERE T3.disgrifiad_casgliad = 'Casgliad Braeden'
SELECT T1.perchennog FROM gwrthrychau_dogfen AS T1 INNER JOIN is_setiau_dogfen AS T2 ON T1.id_gwrthrych_dogfen_rhiant = T2.id_is_set_dogfen WHERE T2.enw_is_set_dogfen = 'Marlin'
SELECT DISTINCT Perchennog FROM gwrthrychau_dogfen WHERE Perchennog = 'Marlin'
SELECT DISTINCT disgrifiad FROM gwrthrychau_dogfen
SELECT DISTINCT T1.disgrifiad FROM gwrthrychau_dogfen AS T1
SELECT COUNT(*) FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT COUNT(*) FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NULL
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NULL
SELECT T1.id_gwrthrych_dogfen, COUNT(T2.id_gwrthrych_dogfen) FROM gwrthrychau_dogfen AS T1 INNER JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen GROUP BY T1.id_gwrthrych_dogfen
SELECT T1.id_gwrthrych_dogfen_rhiant, COUNT(T1.id_gwrthrych_dogfen) FROM gwrthrychau_dogfen AS T1 WHERE T1.perchennog = 'plentyn' GROUP BY T1.id_gwrthrych_dogfen_rhiant
SELECT enw_casgliad FROM casgliadau
SELECT enw_casgliad FROM casgliadau
SELECT "disgrifiad_casgliad" FROM "casgliadau" WHERE "enw_casgliad" = 'Gorau'
SELECT disgrifiad_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau'
SELECT T1.id_casgliad_rhiant FROM casgliadau AS T1 INNER JOIN is_setiau_casgliad AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T2.enw_is_set_casgliad = 'Braf'
SELECT T1.enw_casgliad FROM casgliadau AS T1 INNER JOIN is_setiau_casgliad AS T2 ON T1.id_casgliad = T2.id_casgliad_cysylltiedig INNER JOIN is_setiau_dogfen AS T3 ON T2.id_is_set_casgliad = T3.id_is_set_dogfen WHERE T3.enw_is_set_dogfen = 'Braf'
SELECT enw_casgliad FROM casgliadau WHERE id_casgliad_rhiant IS NULL
SELECT enw_casgliad FROM casgliadau WHERE id_casgliad_rhiant IS NULL
SELECT DISTINCT T1.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen AS T1 INNER JOIN is_setiau_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen WHERE T2.enw_is_set_dogfen = 'plentyn'
SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_gwrthrych_dogfen_cysylltiedig IS NOT NULL GROUP BY id_gwrthrych_dogfen HAVING COUNT(id_gwrthrych_dogfen_cysylltiedig) > 1
SELECT COUNT(T1.id_casgliad) FROM casgliadau AS T1 INNER JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = 'Gorau'
SELECT COUNT(T1.id_casgliad) FROM casgliadau AS T1 WHERE T1.enw_casgliad = 'Gorau'
SELECT T1.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T1 INNER JOIN gwrthrychau_dogfen AS T2 ON T1.id_gwrthrych_dogfen_rhiant = T2.id_gwrthrych_dogfen WHERE T2.perchennog = 'Ransom'
SELECT T1.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T1 INNER JOIN aelodau_is_set_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen WHERE T1.perchennog = 'Ransom'
SELECT T1.id_is_set_casgliad, T1.enw_is_set_casgliad, COUNT(T2.id_casgliad) FROM is_setiau_casgliad AS T1 INNER JOIN casgliadau AS T2 ON T1.id_is_set_casgliad = T2.id_casgliad_rhiant GROUP BY T1.id_is_set_casgliad
SELECT T1.id_is_set_casgliad, T1.enw_is_set_casgliad, COUNT(T2.id_casgliad) FROM is_setiau_casgliad AS T1 INNER JOIN casgliadau AS T2 ON T1.id_is_set_casgliad = T2.id_casgliad_rhiant GROUP BY T1.id_is_set_casgliad
SELECT T1.id_gwrthrych_dogfen, COUNT(T2.id_gwrthrych_dogfen_cysylltiedig) FROM gwrthrychau_dogfen AS T1 INNER JOIN aelodau_is_set_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen GROUP BY T1.id_gwrthrych_dogfen ORDER BY COUNT(T2.id_gwrthrych_dogfen_cysylltiedig) DESC LIMIT 1
SELECT COUNT(id_gwrthrych_dogfen_cysylltiedig) FROM aelodau_is_set_dogfen GROUP BY id_gwrthrych_dogfen
SELECT T1.id_gwrthrych_dogfen, COUNT(T2.id_gwrthrych_dogfen_cysylltiedig) FROM gwrthrychau_dogfen AS T1 INNER JOIN aelodau_is_set_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen GROUP BY T1.id_gwrthrych_dogfen ORDER BY COUNT(T2.id_gwrthrych_dogfen_cysylltiedig) ASC LIMIT 1
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen ORDER BY (SELECT COUNT(*) FROM dogfennau_mewn_casgliadau WHERE id_gwrthrych_dogfen = gwrthrychau_dogfen.id_gwrthrych_dogfen) ASC LIMIT 1
SELECT T1.id_gwrthrych_dogfen, COUNT(T2.id_gwrthrych_dogfen) FROM gwrthrychau_dogfen AS T1 INNER JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen GROUP BY T1.id_gwrthrych_dogfen HAVING COUNT(T2.id_gwrthrych_dogfen) BETWEEN 2 AND 4
SELECT T1.id_gwrthrych_dogfen, COUNT(T2.id_gwrthrych_dogfen_cysylltiedig) FROM gwrthrychau_dogfen AS T1 INNER JOIN aelodau_is_set_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen GROUP BY T1.id_gwrthrych_dogfen HAVING COUNT(T2.id_gwrthrych_dogfen_cysylltiedig) BETWEEN 2 AND 4
SELECT DISTINCT gwrthrychau_dogfen.perchennog FROM gwrthrychau_dogfen WHERE gwrthrychau_dogfen.perchennog = 'Braeden'
SELECT DISTINCT T1.perchennog FROM gwrthrychau_dogfen AS T1 INNER JOIN gwrthrychau_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen_rhiant WHERE T2.perchennog = 'Braeden'
SELECT T1.enw_is_set_dogfen FROM is_setiau_dogfen AS T1 INNER JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen INNER JOIN gwrthrychau_dogfen AS T3 ON T2.id_gwrthrych_dogfen = T3.id_gwrthrych_dogfen WHERE T3.perchennog = 'Braeden' LIMIT 1
SELECT DISTINCT T1.enw_is_set_dogfen FROM is_setiau_dogfen AS T1 INNER JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen INNER JOIN gwrthrychau_dogfen AS T3 ON T2.id_gwrthrych_dogfen = T3.id_gwrthrych_dogfen WHERE T3.perchennog = 'Braeden'
SELECT T1.id_is_set_dogfen, T1.enw_is_set_dogfen, COUNT(T2.id_gwrthrych_dogfen) FROM is_setiau_dogfen AS T1 INNER JOIN aelodau_is_set_dogfen AS T3 ON T1.id_is_set_dogfen = T3.id_is_set_dogfen INNER JOIN gwrthrychau_dogfen AS T2 ON T3.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen GROUP BY T1.id_is_set_dogfen
SELECT T1.id_is_set_dogfen, T1.enw_is_set_dogfen, COUNT(T2.id_gwrthrych_dogfen) FROM is_setiau_dogfen AS T1 INNER JOIN aelodau_is_set_dogfen AS T3 ON T1.id_is_set_dogfen = T3.id_is_set_dogfen INNER JOIN gwrthrychau_dogfen AS T2 ON T3.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen GROUP BY T1.id_is_set_dogfen
SELECT T1.id_is_set_dogfen, T1.enw_is_set_dogfen, COUNT(T2.id_gwrthrych_dogfen) FROM is_setiau_dogfen AS T1 INNER JOIN aelodau_is_set_dogfen AS T3 ON T1.id_is_set_dogfen = T3.id_is_set_dogfen INNER JOIN gwrthrychau_dogfen AS T2 ON T3.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen GROUP BY T1.id_is_set_dogfen ORDER BY COUNT(T2.id_gwrthrych_dogfen) DESC LIMIT 1
SELECT T1.id_is_set_dogfen, T1.enw_is_set_dogfen, COUNT(T2.id_gwrthrych_dogfen) FROM is_setiau_dogfen AS T1 INNER JOIN aelodau_is_set_dogfen AS T3 ON T1.id_is_set_dogfen = T3.id_is_set_dogfen INNER JOIN gwrthrychau_dogfen AS T2 ON T3.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen GROUP BY T1.id_is_set_dogfen ORDER BY COUNT(T2.id_gwrthrych_dogfen) DESC LIMIT 1
SELECT T1.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen T1 JOIN is_setiau_dogfen T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen WHERE T2.enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT T1.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau T1 JOIN casgliadau T2 ON T1.id_casgliad = T2.id_casgliad JOIN is_setiau_dogfen T3 ON T2.id_casgliad_rhiant = T3.id_is_set_dogfen WHERE T3.enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT T1.enw_is_set_dogfen, T2.id_gwrthrych_dogfen FROM is_setiau_dogfen AS T1 INNER JOIN aelodau_is_set_dogfen AS T3 ON T1.id_is_set_dogfen = T3.id_is_set_dogfen INNER JOIN gwrthrychau_dogfen AS T2 ON T3.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen
SELECT T1.enw_is_set_dogfen, T3.id_gwrthrych_dogfen FROM is_setiau_dogfen AS T1 INNER JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen INNER JOIN gwrthrychau_dogfen AS T3 ON T2.id_gwrthrych_dogfen = T3.id_gwrthrych_dogfen
SELECT T1.enw_casgliad FROM casgliadau AS T1 INNER JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad INNER JOIN gwrthrychau_dogfen AS T3 ON T2.id_gwrthrych_dogfen = T3.id_gwrthrych_dogfen WHERE T3.perchennog = 'Ransom'
SELECT T1.enw_casgliad FROM casgliadau AS T1 INNER JOIN gwrthrychau_dogfen AS T2 ON T1.id_casgliad = T2.id_casgliad_rhiant WHERE T2.perchennog = 'Ransom'
SELECT COUNT(T1.id_casgliad), T1.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau AS T1 GROUP BY T1.id_gwrthrych_dogfen
SELECT COUNT(T1.id_casgliad) FROM dogfennau_mewn_casgliadau AS T1 GROUP BY T1.id_gwrthrych_dogfen
SELECT COUNT(T1.id_gwrthrych_dogfen) FROM dogfennau_mewn_casgliadau AS T1 INNER JOIN casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T2.enw_casgliad = 'Gorau'
SELECT COUNT(T1.id_gwrthrych_dogfen) FROM dogfennau_mewn_casgliadau AS T1 INNER JOIN casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T2.enw_casgliad = 'Gorau'
SELECT T1.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau AS T1 INNER JOIN casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T2.enw_casgliad = 'Gorau'
SELECT COUNT(id_gwrthrych_dogfen) FROM dogfennau_mewn_casgliadau WHERE id_casgliad IN (SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau')
SELECT T1.enw_casgliad, T1.id_casgliad, COUNT(T2.id_gwrthrych_dogfen) AS NumberOfDocuments FROM casgliadau AS T1 INNER JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad GROUP BY T1.id_casgliad ORDER BY NumberOfDocuments DESC LIMIT 1
SELECT T1.enw_casgliad, T1.id_casgliad, COUNT(T2.id_gwrthrych_dogfen) AS Dogfennau FROM casgliadau AS T1 INNER JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = 'Gorau' GROUP BY T1.id_casgliad ORDER BY Dogfennau DESC LIMIT 1
SELECT T1.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau AS T1 INNER JOIN casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad INNER JOIN is_setiau_dogfen AS T3 ON T1.id_gwrthrych_dogfen = T3.id_is_set_dogfen WHERE T3.enw_is_set_dogfen = 'Gorau' AND T2.enw_casgliad = 'Gorau'
SELECT DISTINCT T1.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen AS T1 INNER JOIN is_setiau_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen INNER JOIN dogfennau_mewn_casgliadau AS T3 ON T1.id_gwrthrych_dogfen = T3.id_gwrthrych_dogfen INNER JOIN casgliadau AS T4 ON T3.id_casgliad = T4.id_casgliad WHERE T2.enw_is_set_dogfen = 'Gorau for 2000' AND T4.enw_casgliad = 'Gorau'
SELECT T1.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau AS T1 INNER JOIN casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T2.enw_casgliad = 'Gorau' AND T1.id_gwrthrych_dogfen NOT IN (SELECT T3.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen AS T3 INNER JOIN is_setiau_dogfen AS T4 ON T3.id_is_set_dogfen = T4.id_is_set_dogfen WHERE T4.enw_is_set_dogfen = 'Gorau for 2000')
SELECT DISTINCT T1.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T1 INNER JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen INNER JOIN casgliadau AS T3 ON T2.id_casgliad = T3.id_casgliad WHERE T3.enw_casgliad = 'Gorau' AND T1.id_gwrthrych_dogfen NOT IN (SELECT T5.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen AS T5 INNER JOIN is_setiau_dogfen AS T4 ON T5.id_is_set_dogfen = T4.id_is_set_dogfen WHERE T4.enw_is_set_dogfen = 'Gorau for 2000')
SELECT T1.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau AS T1 INNER JOIN casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T2.enw_casgliad = 'Gorau' OR T1.id_gwrthrych_dogfen IN (SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_is_set_dogfen IN (SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau for 2000'))
SELECT DISTINCT T1.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen AS T1 INNER JOIN is_setiau_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen WHERE T2.enw_is_set_dogfen = 'Gorau for 2000' UNION SELECT DISTINCT T1.id_gwrthrych_dogfen FROM aelodau_is_set_casgliad AS T1 INNER JOIN casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T2.enw_casgliad = 'Gorau'
SELECT T1.enw_is_set_casgliad FROM is_setiau_casgliad AS T1 INNER JOIN aelodau_is_set_casgliad AS T2 ON T1.id_is_set_casgliad = T2.id_is_set_casgliad INNER JOIN casgliadau AS T3 ON T2.id_casgliad = T3.id_casgliad WHERE T3.enw_casgliad = 'Gorau'
SELECT T1.enw_is_set_casgliad FROM is_setiau_casgliad AS T1 INNER JOIN aelodau_is_set_casgliad AS T2 ON T1.id_is_set_casgliad = T2.id_is_set_casgliad INNER JOIN casgliadau AS T3 ON T2.id_casgliad = T3.id_casgliad WHERE T3.enw_casgliad = 'Gorau'
SELECT COUNT(T1.id_casgliad) FROM casgliadau AS T1 WHERE T1.enw_casgliad = 'Gorau'
SELECT COUNT(DISTINCT T1.id_casgliad) FROM casgliadau AS T1 INNER JOIN aelodau_is_set_casgliad AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = 'Gorau'
SELECT T1.enw_is_set_casgliad FROM is_setiau_casgliad AS T1 INNER JOIN aelodau_is_set_casgliad AS T2 ON T1.id_is_set_casgliad = T2.id_is_set_casgliad INNER JOIN casgliadau AS T3 ON T2.id_casgliad = T3.id_casgliad WHERE T3.enw_casgliad = 'Gorau'
SELECT T1.enw_is_set_casgliad FROM is_setiau_casgliad AS T1 INNER JOIN aelodau_is_set_casgliad AS T2 ON T1.id_is_set_casgliad = T2.id_is_set_casgliad INNER JOIN casgliadau AS T3 ON T2.id_casgliad = T3.id_casgliad WHERE T3.enw_casgliad = 'Gorau'
SELECT COUNT(*) FROM caneuon WHERE enw LIKE '%Cariad%'
SELECT enw FROM caneuon ORDER BY enw ASC
SELECT enw, iaith FROM caneuon
SELECT MAX(ansawdd_sain_llais), MIN(ansawdd_sain_llais) FROM sgor_perfformiad
SELECT T1.ansawdd_sain_llais, T1.tempo_rhythm, T1.presenoldeb_llwyfan FROM sgor_perfformiad AS T1 INNER JOIN cyfranogwyr AS T2 ON T1.id_cyfranogwr = T2.id WHERE T2.enw = 'Freeway'
SELECT id, iaith, artist_gwreiddiol FROM caneuon WHERE enw != 'Love'
SELECT enw, artist_gwreiddiol FROM caneuon WHERE cyfieithiad_saesneg = 'All the streets of love'
SELECT DISTINCT presenoldeb_llwyfan FROM sgor_perfformiad WHERE id_caneuon IN (SELECT id FROM caneuon WHERE iaith = 'Saesneg')
SELECT T1.id, T1.enw FROM cyfranogwyr AS T1 INNER JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr GROUP BY T1.id HAVING COUNT(T2.id_caneuon) >= 2
SELECT T1.id, T1.enw, T1.poblogrwydd FROM cyfranogwyr AS T1 INNER JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr GROUP BY T1.id ORDER BY COUNT(T2.id_caneuon)
SELECT T1.id, T1.enw FROM cyfranogwyr AS T1 INNER JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr WHERE T2.ansawdd_sain_llais = 5 OR T2.tempo_rhythm = 5
SELECT T1.ansawdd_sain_llais FROM sgor_perfformiad AS T1 INNER JOIN caneuon AS T2 ON T1.id_caneuon = T2.id WHERE T2.enw = 'Merched y Balcanau' AND T2.iaith = 'Saesneg'
SELECT T1.id, T1.enw FROM caneuon AS T1 INNER JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_caneuon GROUP BY T1.id ORDER BY COUNT(T2.id_cyfranogwr) DESC LIMIT 1
SELECT COUNT(*) FROM sgor_perfformiad WHERE presenoldeb_llwyfan < 7 OR presenoldeb_llwyfan > 9
SELECT COUNT(id) FROM caneuon WHERE id NOT IN (SELECT id_caneuon FROM sgor_perfformiad)
SELECT iaith, AVG(tempo_rhythm) FROM caneuon INNER JOIN sgor_perfformiad ON caneuon.id = sgor_perfformiad.id_caneuon GROUP BY iaith
SELECT DISTINCT T1.enw FROM cyfranogwyr AS T1 INNER JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr INNER JOIN caneuon AS T3 ON T2.id_caneuon = T3.id WHERE T3.iaith = 'Saesneg'
SELECT T1.enw, T1.poblogrwydd FROM cyfranogwyr AS T1 INNER JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr INNER JOIN caneuon AS T3 ON T2.id_caneuon = T3.id WHERE T3.iaith = 'Croateg' AND T3.iaith = 'Saesneg'
SELECT enw FROM caneuon WHERE cyfieithiad_saesneg LIKE '%Yw%'
SELECT T1.artist_gwreiddiol FROM caneuon AS T1 INNER JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_caneuon WHERE T2.tempo_rhythm > 5 ORDER BY T2.ansawdd_sain_llais DESC
SELECT count(*) FROM dinas
SELECT count(*) FROM dinas
SELECT DISTINCT talaith FROM dinas
SELECT DISTINCT talaith FROM dinas
SELECT COUNT(DISTINCT gwlad) FROM dinas
SELECT COUNT(DISTINCT gwlad) FROM dinas
SELECT enw_dinas, cod_dinas, talaith, gwlad FROM dinas
SELECT enw_dinas, cod_dinas, talaith, gwlad FROM dinas
SELECT "lledred", "hydred" FROM dinas WHERE "enw_dinas" = 'Baltimore'
SELECT "lledred", "hydred" FROM dinas WHERE "enw_dinas" = 'Baltimore'
SELECT "enw_dinas" FROM "dinas" WHERE "talaith" = 'PA'
SELECT "enw_dinas" FROM "dinas" WHERE "talaith" = 'PA'
SELECT COUNT(*) FROM dinas WHERE gwlad = 'Canada'
SELECT COUNT(*) FROM dinas WHERE gwlad = 'Canada'
SELECT enw_dinas FROM dinas WHERE gwlad = 'USA' ORDER BY lledred
SELECT enw_dinas FROM dinas WHERE gwlad = 'USA' ORDER BY lledred
SELECT talaith, COUNT(cod_dinas) FROM dinas GROUP BY talaith
SELECT COUNT(DISTINCT talaith) FROM dinas
SELECT gwlad, COUNT(*) FROM dinas GROUP BY gwlad
SELECT COUNT(DISTINCT cod_dinas) FROM dinas
SELECT talaith FROM dinas GROUP BY talaith HAVING COUNT(*) >= 2
SELECT talaith FROM dinas GROUP BY talaith HAVING COUNT(*) >= 2
SELECT talaith FROM dinas GROUP BY talaith ORDER BY COUNT(*) DESC LIMIT 1
SELECT talaith FROM dinas GROUP BY talaith ORDER BY COUNT(*) DESC LIMIT 1
SELECT gwlad FROM dinas GROUP BY gwlad ORDER BY COUNT(cod_dinas) ASC LIMIT 1
SELECT gwlad FROM dinas GROUP BY gwlad ORDER BY COUNT(cod_dinas) ASC LIMIT 1
SELECT enw_cyntaf, cyfenw FROM myfyriwr WHERE cod_dinas IN (SELECT cod_dinas FROM dinas WHERE talaith = 'MD')
SELECT cyfenw FROM myfyriwr WHERE cod_dinas = 'MD'
SELECT COUNT(T1.id_myfyriwr) FROM myfyriwr AS T1 JOIN dinas AS T2 ON T1.cod_dinas = T2.cod_dinas WHERE T2.gwlad = 'China'
SELECT COUNT(T1.id_myfyriwr) FROM myfyriwr AS T1 JOIN dinas AS T2 ON T1.cod_dinas = T2.cod_dinas WHERE T2.gwlad = 'China'
SELECT enw_cyntaf, prif_bwnc FROM myfyriwr WHERE cod_dinas = 'Baltimore'
SELECT enw_cyntaf, prif_bwnc FROM myfyriwr WHERE cod_dinas = 'Baltimore'
SELECT T1.gwlad, COUNT(T1.cod_dinas) FROM dinas AS T1 INNER JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T1.gwlad
SELECT COUNT(T1.id_myfyriwr) FROM myfyriwr AS T1 INNER JOIN dinas AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T2.gwlad
SELECT COUNT(T1.id_myfyriwr) FROM myfyriwr AS T1 JOIN dinas AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T2.enw_dinas
SELECT COUNT(T1.id_myfyriwr) FROM myfyriwr AS T1 GROUP BY T1.cod_dinas
SELECT T1.talaith FROM dinas AS T1 INNER JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T1.talaith ORDER BY COUNT(T2.id_myfyriwr) DESC LIMIT 1
SELECT T1.talaith FROM dinas AS T1 INNER JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T1.talaith ORDER BY COUNT(T2.id_myfyriwr) DESC LIMIT 1
SELECT T1.gwlad FROM dinas AS T1 INNER JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T1.gwlad ORDER BY COUNT(T2.id_myfyriwr) ASC LIMIT 1
SELECT T1.gwlad FROM dinas AS T1 INNER JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T1.gwlad ORDER BY COUNT(T2.id_myfyriwr) ASC LIMIT 1
SELECT T1.enw_dinas FROM dinas AS T1 INNER JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T1.cod_dinas HAVING count(*) >= 3
SELECT T1.enw_dinas FROM dinas AS T1 INNER JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T1.cod_dinas HAVING count(*) >= 3
SELECT talaith FROM myfyriwr GROUP BY talaith HAVING COUNT(*) > 5
SELECT talaith FROM myfyriwr GROUP BY talaith HAVING COUNT(*) > 5
SELECT id_myfyriwr FROM myfyriwr WHERE cod_dinas NOT IN (SELECT cod_dinas FROM dinas WHERE gwlad = 'USA')
SELECT id_myfyriwr FROM myfyriwr WHERE cod_dinas NOT IN (SELECT cod_dinas FROM dinas WHERE gwlad = 'USA')
SELECT id_myfyriwr FROM myfyriwr WHERE rhyw = 'F' AND cod_dinas IN (SELECT cod_dinas FROM dinas WHERE talaith = 'PA')
SELECT id_myfyriwr FROM myfyriwr WHERE rhyw = 'F' AND cod_dinas IN (SELECT cod_dinas FROM dinas WHERE talaith = 'PA')
SELECT id_myfyriwr FROM myfyriwr WHERE rhyw = 'gwryd' AND cod_dinas NOT IN (SELECT cod_dinas FROM dinas WHERE gwlad = 'USA')
SELECT id_myfyriwr FROM myfyriwr WHERE rhyw = 'Male' AND cod_dinas NOT IN (SELECT cod_dinas FROM dinas WHERE gwlad = 'USA')
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = 'BAL' AND cod_dinas2 = 'CHI'
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = 'BAL' AND cod_dinas2 = 'CHI'
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = 'Boston' AND cod_dinas2 = 'Newark'
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = 'Boston' AND cod_dinas2 = 'Newark'
SELECT MIN(pellter), MAX(pellter), AVG(pellter) FROM pellter_uniongyrchol
SELECT min(pellter), max(pellter), avg(pellter) FROM pellter_uniongyrchol
SELECT T1.cod_dinas FROM pellter_uniongyrchol AS T1 JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas1 = T2.cod_dinas2 ORDER BY T1.pellter DESC LIMIT 2
SELECT DISTINCT cod_dinas FROM pellter_uniongyrchol ORDER BY pellter DESC LIMIT 1
SELECT DISTINCT T1.cod_dinas1 FROM pellter_uniongyrchol AS T1 WHERE T1.pellter > ( SELECT AVG(pellter) FROM pellter_uniongyrchol )
SELECT DISTINCT T1.cod_dinas FROM pellter_uniongyrchol AS T1 WHERE T1.pellter > (SELECT AVG(pellter) FROM pellter_uniongyrchol)
SELECT DISTINCT T1.cod_dinas1 FROM pellter_uniongyrchol AS T1 WHERE T1.pellter < 1000
SELECT DISTINCT T1.cod_dinas FROM pellter_uniongyrchol AS T1 WHERE T1.pellter < 1000
SELECT SUM(pellter) FROM pellter_uniongyrchol WHERE cod_dinas1 = 'BAL'
SELECT SUM(pellter) FROM pellter_uniongyrchol WHERE cod_dinas1 = 'BAL'
SELECT AVG(pellter) FROM pellter_uniongyrchol WHERE cod_dinas1 = 'Boston'
SELECT AVG(pellter) FROM pellter_uniongyrchol WHERE cod_dinas1 = 'Boston'
SELECT T1.enw_dinas FROM dinas AS T1 INNER JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas = T2.cod_dinas2 WHERE T2.cod_dinas1 = 'CH' ORDER BY T2.pellter ASC LIMIT 1
SELECT T1.enw_dinas FROM dinas AS T1 INNER JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas = T2.cod_dinas2 WHERE T2.cod_dinas1 = 'CH' ORDER BY T2.pellter ASC LIMIT 1
SELECT T1.enw_dinas FROM dinas AS T1 INNER JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas = T2.cod_dinas2 WHERE T2.cod_dinas1 = 'BO' ORDER BY T2.pellter DESC LIMIT 1
SELECT T1.enw_dinas FROM dinas AS T1 INNER JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas = T2.cod_dinas2 WHERE T2.cod_dinas1 = 'Boston' ORDER BY T2.pellter DESC LIMIT 1
SELECT cod_dinas1, SUM(pellter) FROM pellter_uniongyrchol GROUP BY cod_dinas1
SELECT T1.enw_dinas, T1.cod_dinas, SUM(T2.pellter) FROM dinas AS T1 INNER JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas = T2.cod_dinas2 GROUP BY T1.cod_dinas
SELECT T1.enw_dinas, AVG(T2.pellter) FROM dinas AS T1 INNER JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas = T2.cod_dinas1 GROUP BY T1.enw_dinas
SELECT T1.enw_dinas, T2.pellter FROM dinas AS T1 INNER JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas = T2.cod_dinas1
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 IN (SELECT cod_dinas FROM myfyriwr WHERE enw_cyntaf = 'Linda' AND cyfenw = 'Smith') AND cod_dinas2 IN (SELECT cod_dinas FROM myfyriwr WHERE enw_cyntaf = 'Tracy' AND cyfenw = 'Kim')
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 IN (SELECT cod_dinas FROM myfyriwr WHERE enw_cyntaf = 'Linda' AND cyfenw = 'Smith') AND cod_dinas2 IN (SELECT cod_dinas FROM myfyriwr WHERE enw_cyntaf = 'Tracy' AND cyfenw = 'Kim')
SELECT enw_cyntaf, cyfenw FROM myfyriwr WHERE cod_dinas = (SELECT cod_dinas FROM myfyriwr WHERE cyfenw = 'Linda Smith' LIMIT 1)
SELECT cyfenw FROM myfyriwr WHERE cod_dinas = (SELECT cod_dinas FROM myfyriwr WHERE cyfenw = 'Linda Smith')
SELECT T1.talaith FROM dinas AS T1 INNER JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas WHERE T2.enw_cyntaf = 'Linda'
SELECT T1.talaith FROM dinas AS T1 INNER JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas WHERE T2.enw_cyntaf = 'Linda'
SELECT * FROM morwyr WHERE oedran > 30
SELECT * FROM morwyr WHERE oedran > 30
SELECT enw, oedran FROM morwyr WHERE oedran < 30
SELECT enw, oedran FROM morwyr WHERE oedran < 30
SELECT T2.enw FROM morwyr AS T1 INNER JOIN archebion AS T3 ON T1.id_morwr = T3.id_morwr INNER JOIN cychod AS T2 ON T3.id_cwch = T2.id_cwch WHERE T1.id_morwr = 1
SELECT DISTINCT id_cwch FROM archebion WHERE id_morwr = 1
SELECT T1.enw FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T2.id_cwch = 102
SELECT T1.enw FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T2.id_cwch = 102
SELECT DISTINCT id_cwch FROM archebion
SELECT DISTINCT id_cwch FROM archebion
SELECT enw FROM morwyr WHERE enw LIKE '%e%'
SELECT enw FROM morwyr WHERE enw LIKE '%e%'
SELECT DISTINCT id_morwr FROM morwyr WHERE oedran > (SELECT MAX(oedran) FROM morwyr)
SELECT DISTINCT id_morwr FROM morwyr WHERE oedran > (SELECT MIN(oedran) FROM morwyr)
SELECT DISTINCT T1.enw FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr INNER JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T1.oedran > (SELECT MAX(oedran) FROM morwyr WHERE sgor > 7)
SELECT DISTINCT T1.enw FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T1.oedran > (SELECT MAX(T3.oedran FROM morwyr AS T3 INNER JOIN archebion AS T4 ON T3.id_morwr = T4.id_morwr WHERE T3.sgor > 7)
SELECT T1.enw, T1.id_morwr FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr GROUP BY T1.id_morwr HAVING COUNT(T2.id_cwch) >= 1
SELECT T1.enw, T1.id_morwr FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr GROUP BY T1.id_morwr
SELECT T1.id_morwr, T1.enw FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr GROUP BY T1.id_morwr HAVING COUNT(T2.id_cwch) > 1
SELECT DISTINCT T1.enw FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr GROUP BY T1.id_morwr HAVING count(T2.id_cwch) >= 2
SELECT T1.id_morwr FROM archebion AS T1 INNER JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.lliw = 'coch' OR T2.lliw = 'glas'
SELECT DISTINCT T1.id_morwr FROM archebion AS T1 INNER JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.lliw = 'coch' OR T2.lliw = 'glas'
SELECT T1.enw, T1.id_morwr FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr INNER JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.lliw = 'coch' OR T3.lliw = 'glas'
SELECT T1.enw, T1.id_morwr FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr INNER JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.lliw = 'coch' OR T3.lliw = 'glas'
SELECT DISTINCT T1.id_morwr FROM archebion AS T1 INNER JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.lliw = 'coch' AND T1.id_cwch IN (SELECT id_cwch FROM cychod WHERE lliw = 'glas')
SELECT DISTINCT T1.id_morwr FROM archebion AS T1 INNER JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.lliw = 'coch' OR T2.lliw = 'glas'
SELECT T1.enw, T1.id_morwr FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr INNER JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.lliw = 'coch' OR T3.lliw = 'glas'
SELECT T1.enw, T1.id_morwr FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr INNER JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.lliw IN ('coch', 'glas')
SELECT id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT enw, id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT id_morwr, enw FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT T1.enw FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T2.id_cwch = 103
SELECT T1.enw FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T2.id_cwch = 103
SELECT T1.enw FROM morwyr AS T1 WHERE T1.sgor > (SELECT sgor FROM morwyr WHERE enw = 'Luis')
SELECT T1.enw FROM morwyr AS T1 WHERE T1.sgor > (SELECT MAX(sgor) FROM morwyr WHERE enw = 'Luis')
SELECT T1.enw FROM morwyr AS T1 WHERE T1.sgor > (SELECT sgor FROM morwyr WHERE enw = 'Luis')
SELECT DISTINCT T1.enw FROM morwyr AS T1 WHERE T1.sgor > (SELECT sgor FROM morwyr WHERE enw = 'Luis')
SELECT T1.enw, T1.id_morwr FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T1.sgor > 2
SELECT T1.enw, T1.id_morwr FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T1.sgor >= 3
SELECT enw, oedran FROM morwyr ORDER BY oedran DESC LIMIT 1
SELECT enw, oedran FROM morwyr ORDER BY oedran DESC LIMIT 1
SELECT COUNT(*) FROM morwyr
SELECT COUNT(*) FROM morwyr
SELECT AVG(oedran) FROM morwyr WHERE sgor = 7
SELECT AVG(oedran) FROM morwyr WHERE sgor = 7
SELECT COUNT(*) FROM morwyr WHERE enw LIKE 'D%'
SELECT COUNT(*) FROM morwyr WHERE enw LIKE 'D%'
SELECT AVG(Sgor), MAX(Oedran) FROM morwyr
SELECT AVG(Sgor), MAX(Oedran) FROM morwyr
SELECT COUNT(T1.id_morwr) FROM archebion AS T1 GROUP BY T1.id_cwch
SELECT COUNT(*) FROM archebion GROUP BY id_cwch
SELECT COUNT(T1.id_cwch) FROM archebion AS T1 INNER JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.id_cwch > 50 GROUP BY T1.id_cwch
SELECT COUNT(*) FROM archebion WHERE id_cwch > 50
SELECT COUNT(T1.id_morwr) FROM archebion AS T1 GROUP BY T1.id_cwch HAVING COUNT(T1.id_morwr) > 1
SELECT COUNT(T1.id_cwch) FROM cychod AS T1 INNER JOIN archebion AS T2 ON T1.id_cwch = T2.id_cwch GROUP BY T1.id_cwch HAVING COUNT(T2.id_cwch) > 1
SELECT COUNT(T1.id_morwr) FROM archebion AS T1 INNER JOIN morwyr AS T2 ON T1.id_morwr = T2.id_morwr WHERE T2.id_morwr > 1 GROUP BY T1.id_cwch
SELECT COUNT(T1.id_morwr) FROM archebion AS T1 INNER JOIN morwyr AS T2 ON T1.id_morwr = T2.id_morwr WHERE T2.id_morwr > 1 GROUP BY T1.id_cwch
SELECT avg(T1.sgor), avg(T1.oedran) FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr INNER JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.lliw = 'coch' GROUP BY T1.sgor
SELECT T1.sgor, AVG(T1.oedran) FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr INNER JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.lliw = 'coch' GROUP BY T1.sgor
SELECT enw, sgor, oedran FROM morwyr ORDER BY sgor, oedran
SELECT enw, sgor, oedran FROM morwyr ORDER BY sgor, oedran
SELECT COUNT(id_cwch) FROM cychod
SELECT COUNT(*) FROM cychod
SELECT COUNT(*) FROM cychod WHERE lliw = 'coch'
SELECT COUNT(*) FROM cychod WHERE lliw = 'coch'
SELECT T2.enw FROM morwyr AS T1 INNER JOIN archebion AS T3 ON T1.id_morwr = T3.id_morwr INNER JOIN cychod AS T2 ON T3.id_cwch = T2.id_cwch WHERE T1.oedran BETWEEN 20 AND 30
SELECT T2.enw FROM morwyr AS T1 INNER JOIN archebion AS T3 ON T1.id_morwr = T3.id_morwr INNER JOIN cychod AS T2 ON T3.id_cwch = T2.id_cwch WHERE T1.oedran BETWEEN 20 AND 30
SELECT DISTINCT T1.enw FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr INNER JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T1.sgor > (SELECT MAX(sgor) FROM morwyr WHERE id_morwr IN (SELECT id_morwr FROM archebion WHERE id_cwch IN (SELECT id_cwch FROM cychod WHERE lliw = 'coch')))
SELECT DISTINCT T1.enw FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr INNER JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T1.sgor > (SELECT MAX(sgor) FROM morwyr WHERE id_morwr IN (SELECT id_morwr FROM archebion WHERE id_cwch IN (SELECT id_cwch FROM cychod WHERE lliw = 'coch')))
SELECT MAX(sgor) FROM morwyr
SELECT MAX(sgor) FROM morwyr
SELECT T1.enw FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr INNER JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.enw = 'Melon'
SELECT T1.enw FROM morwyr AS T1 INNER JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr INNER JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.enw = 'Melon'
SELECT enw, oedran FROM morwyr ORDER BY sgor DESC
SELECT enw, oedran FROM morwyr ORDER BY sgor DESC
SELECT model FROM clustffon ORDER BY pris ASC LIMIT 1
SELECT model FROM clustffon ORDER BY pris DESC LIMIT 1
SELECT DISTINCT model FROM clustffon ORDER BY model
SELECT DISTINCT model FROM clustffon ORDER BY model
SELECT dosbarth FROM clustffon GROUP BY dosbarth ORDER BY COUNT(*) DESC LIMIT 1
SELECT dosbarth FROM clustffon GROUP BY dosbarth ORDER BY COUNT(*) DESC LIMIT 1
SELECT dosbarth FROM clustffon GROUP BY dosbarth HAVING COUNT(*) > 2
SELECT dosbarth FROM clustffon WHERE padiau_clust = '2'
SELECT dosbarth, COUNT(*) FROM clustffon WHERE pris > 200 GROUP BY dosbarth
SELECT COUNT(T1.id_clustffon) FROM clustffon AS T1 GROUP BY T1.dosbarth
SELECT COUNT(DISTINCT padiau_clust) FROM clustffon
SELECT COUNT(DISTINCT padiau_clust) FROM clustffon
SELECT padiau_clust FROM clustffon GROUP BY padiau_clust ORDER BY COUNT(*) DESC LIMIT 2
SELECT padiau_clust FROM clustffon ORDER BY db_gyrrwr_gyfatebol DESC LIMIT 2
SELECT model, dosbarth, gwneuthuriad FROM clustffon ORDER BY id_clustffon DESC LIMIT 1
SELECT model, dosbarth, gwneuthuriad FROM clustffon ORDER BY pris ASC LIMIT 1
SELECT avg(pris), gwneuthuriad FROM clustffon GROUP BY gwneuthuriad
SELECT gwneuthuriad, AVG(pris) FROM clustffon GROUP BY gwneuthuriad
SELECT DISTINCT dosbarth FROM clustffon WHERE padiau_clust = 'Powlenni' INTERSECT SELECT DISTINCT dosbarth FROM clustffon WHERE padiau_clust = 'Padiau Cysur'
SELECT DISTINCT dosbarth FROM clustffon WHERE padiau_clust = 'Powlenni' UNION SELECT DISTINCT dosbarth FROM clustffon WHERE padiau_clust = 'Padiau Cysur'
SELECT padiau_clust FROM clustffon WHERE gwneuthuriad != 'Plastig'
SELECT padiau_clust FROM clustffon WHERE gwneuthuriad != 'Plastig'
SELECT model FROM clustffon WHERE pris < (SELECT AVG(pris) FROM clustffon)
SELECT model FROM clustffon WHERE pris < (SELECT AVG(pris) FROM clustffon)
SELECT enw FROM siop ORDER BY dyddiad_agor
SELECT enw FROM siop ORDER BY dyddiad_agor
SELECT enw, parcio FROM siop WHERE cymdogaeth = 'Tarzana'
SELECT enw, parcio FROM siop WHERE cymdogaeth = "Tarzana"
SELECT COUNT(DISTINCT cymdogaeth FROM siop)
SELECT COUNT(DISTINCT cymdogaeth) FROM siop
SELECT cymdogaeth, COUNT(id_siop) FROM siop GROUP BY cymdogaeth
SELECT COUNT(DISTINCT id_siop) FROM siop GROUP BY cymdogaeth
SELECT T1.enw, T2.nifer FROM siop AS T1 INNER JOIN stoc AS T2 ON T1.id_siop = T2.id_siop ORDER BY T2.nifer DESC LIMIT 1
SELECT T1.enw, SUM(T2.nifer) FROM siop AS T1 INNER JOIN stoc AS T2 ON T1.id_siop = T2.id_siop GROUP BY T1.enw
SELECT T1.enw FROM siop AS T1 WHERE T1.id_siop NOT IN (SELECT id_siop FROM stoc)
SELECT enw FROM siop WHERE id_siop NOT IN (SELECT id_siop FROM stoc)
SELECT model FROM clustffon WHERE id_clustffon NOT IN (SELECT id_clustffon FROM stoc)
SELECT T1.model FROM clustffon AS T1 INNER JOIN stoc AS T2 ON T1.id_clustffon = T2.id_clustffon GROUP BY T1.model HAVING COUNT(T2.id_siop) = 0
SELECT T1.model FROM clustffon AS T1 INNER JOIN stoc AS T2 ON T1.id_clustffon = T2.id_clustffon GROUP BY T1.model ORDER BY SUM(T2.nifer) DESC LIMIT 1
SELECT T1.model FROM clustffon AS T1 INNER JOIN stoc AS T2 ON T1.id_clustffon = T2.id_clustffon GROUP BY T1.model ORDER BY SUM(T2.nifer) DESC LIMIT 1
SELECT SUM(T1.nifer) FROM stoc AS T1 INNER JOIN siop AS T2 ON T1.id_siop = T2.id_siop WHERE T2.enw = 'Woodman'
SELECT SUM(T1.nifer) FROM stoc AS T1 INNER JOIN siop AS T2 ON T1.id_siop = T2.id_siop WHERE T2.enw = 'Woodman'
SELECT DISTINCT cymdogaeth FROM siop WHERE id_siop NOT IN (SELECT id_siop FROM stoc WHERE nifer > 0)
SELECT cymdogaeth FROM siop WHERE id_siop NOT IN (SELECT id_siop FROM stoc WHERE nifer > 0)
SELECT COUNT(*) FROM cynhadledd
SELECT COUNT(*) FROM cynhadledd
SELECT DISTINCT enw_cynhadledd FROM cynhadledd
SELECT DISTINCT enw_cynhadledd FROM cynhadledd
SELECT enw_cynhadledd, blwyddyn, lleoliad FROM cynhadledd
SELECT enw_cynhadledd, blwyddyn, lleoliad FROM cynhadledd
SELECT T1.enw_cynhadledd, COUNT(T2.id_cynhadledd) FROM cynhadledd AS T1 INNER JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd = T2.id_cynhadledd GROUP BY T1.enw_cynhadledd
SELECT enw_cynhadledd, COUNT(*) FROM cynhadledd GROUP BY enw_cynhadledd
SELECT blwyddyn, COUNT(*) FROM cynhadledd GROUP BY blwyddyn
SELECT COUNT(*) FROM cynhadledd GROUP BY blwyddyn
SELECT blwyddyn FROM cynhadledd GROUP BY blwyddyn ORDER BY COUNT(*) ASC LIMIT 1
SELECT blwyddyn FROM cynhadledd GROUP BY blwyddyn ORDER BY COUNT(*) ASC LIMIT 1
SELECT lleoliad FROM cynhadledd GROUP BY lleoliad HAVING COUNT(*) >= 2
SELECT lleoliad FROM cynhadledd GROUP BY lleoliad HAVING COUNT(*) >= 2
SELECT enw_sefydliad, lleoliad, sefydlwyd FROM sefydliad
SELECT enw_sefydliad, lleoliad, sefydlwyd FROM sefydliad
SELECT COUNT(id_sefydliad) FROM sefydliad WHERE sefydlwyd BETWEEN 1850 AND 1900
SELECT COUNT(id_sefydliad) FROM sefydliad WHERE sefydlwyd BETWEEN 1850 AND 1900
SELECT enw_sefydliad, lleoliad FROM sefydliad ORDER BY sefydlwyd DESC LIMIT 1
SELECT enw_sefydliad, lleoliad FROM sefydliad ORDER BY sefydlwyd DESC LIMIT 1
SELECT enw_sefydliad, COUNT(id_staff) FROM sefydliad JOIN staff ON sefydliad.id_sefydliad = staff.id_sefydliad WHERE sefydlwyd > 1800 GROUP BY enw_sefydliad
SELECT T1.enw_sefydliad, COUNT(T2.id_staff) FROM sefydliad AS T1 INNER JOIN staff AS T2 ON T1.id_sefydliad = T2.id_sefydliad WHERE T1.sefydlwyd > 1800 GROUP BY T1.id_sefydliad
SELECT enw_sefydliad FROM sefydliad WHERE id_sefydliad NOT IN (SELECT id_sefydliad FROM staff)
SELECT enw_sefydliad FROM sefydliad WHERE id_sefydliad NOT IN (SELECT id_sefydliad FROM staff)
SELECT enw FROM staff WHERE oedran > (SELECT AVG(oedran) FROM staff)
SELECT enw FROM staff WHERE oedran > (SELECT AVG(oedran) FROM staff)
SELECT min(oedran), max(oedran) FROM staff WHERE cenedligrwydd = 'Unol Daleithiau'
SELECT min(oedran), max(oedran) FROM staff
SELECT T1.enw_cynhadledd FROM cynhadledd AS T1 INNER JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd = T2.id_cynhadledd INNER JOIN staff AS T3 ON T2.id_staff = T3.id_staff WHERE T3.cenedligrwydd = 'Canada'
SELECT T1.enw_cynhadledd FROM cynhadledd AS T1 INNER JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd = T2.id_cynhadledd INNER JOIN staff AS T3 ON T2.id_staff = T3.id_staff WHERE T3.cenedligrwydd = 'Canada'
SELECT DISTINCT T1.enw FROM staff AS T1 INNER JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.rol = 'Siaradwr' AND T2.rol = 'Noddwr'
SELECT DISTINCT T1.enw FROM staff AS T1 INNER JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.rol = 'Siaradwr' AND T2.rol = 'Noddwr'
SELECT T1.enw FROM staff AS T1 INNER JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.rol = 'ACL' AND T2.rol = 'Naccl'
SELECT DISTINCT T1.enw FROM staff AS T1 INNER JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff INNER JOIN cynhadledd AS T3 ON T2.id_cynhadledd = T3.id_cynhadledd WHERE T3.enw_cynhadledd = 'ACL' OR T3.enw_cynhadledd = 'NACCL'
SELECT T1.enw FROM staff AS T1 INNER JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff INNER JOIN cynhadledd AS T3 ON T2.id_cynhadledd = T3.id_cynhadledd WHERE T3.blwyddyn = 2003 OR T3.blwyddyn = 2004
SELECT T1.enw FROM staff AS T1 INNER JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff INNER JOIN cynhadledd AS T3 ON T2.id_cynhadledd = T3.id_cynhadledd WHERE T3.blwyddyn = 2003 OR T3.blwyddyn = 2004
SELECT T1.enw_cynhadledd, T1.blwyddyn, COUNT(T2.id_staff) FROM cynhadledd AS T1 INNER JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd = T2.id_cynhadledd GROUP BY T1.id_cynhadledd
SELECT T1.enw_cynhadledd, T1.blwyddyn, COUNT(T2.id_staff) FROM cynhadledd AS T1 INNER JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd = T2.id_cynhadledd GROUP BY T1.id_cynhadledd
SELECT T1.enw_cynhadledd FROM cynhadledd AS T1 INNER JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd = T2.id_cynhadledd GROUP BY T1.id_cynhadledd ORDER BY COUNT(T2.id_staff) DESC LIMIT 2
SELECT T1.enw_cynhadledd FROM cynhadledd AS T1 INNER JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd = T2.id_cynhadledd GROUP BY T1.id_cynhadledd ORDER BY COUNT(T2.id_staff) DESC LIMIT 2
SELECT enw, cenedligrwydd FROM staff WHERE id_staff NOT IN (SELECT id_staff FROM cyfranogiad_cynhadledd WHERE id_cynhadledd IN (SELECT id_cynhadledd FROM cynhadledd WHERE enw_cynhadledd = 'ACL'))
SELECT enw, cenedligrwydd FROM staff WHERE id_staff NOT IN (SELECT id_staff FROM cyfranogiad_cynhadledd WHERE id_cynhadledd IN (SELECT id_cynhadledd FROM cynhadledd WHERE enw_cynhadledd = 'ACL'))
SELECT T1.enw_sefydliad, T1.lleoliad FROM sefydliad AS T1 INNER JOIN staff AS T2 ON T1.id_sefydliad = T2.id_sefydliad INNER JOIN cyfranogiad_cynhadledd AS T3 ON T2.id_staff = T3.id_staff INNER JOIN cynhadledd AS T4 ON T3.id_cynhadledd = T4.id_cynhadledd WHERE T4.blwyddyn = 2004 GROUP BY T1.id_sefydliad HAVING COUNT(T3.id_staff) = 0
SELECT T1.enw_sefydliad, T1.lleoliad FROM sefydliad AS T1 INNER JOIN staff AS T2 ON T1.id_sefydliad = T2.id_sefydliad WHERE T1.sefydlwyd = 2004 AND T1.id_sefydliad NOT IN (SELECT id_sefydliad FROM staff WHERE id_staff IN (SELECT id_staff FROM cyfranogiad_cynhadledd WHERE id_cynhadledd IN (SELECT id_cynhadledd FROM cynhadledd WHERE blwyddyn = 2004)))
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran ASC LIMIT 1
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran ASC LIMIT 1
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran < (SELECT AVG(oedran) FROM sgiliau_peilot) ORDER BY oedran
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran < (SELECT AVG(oedran) FROM sgiliau_peilot) ORDER BY oedran ASC
SELECT * FROM sgiliau_peilot WHERE oedran < 30
SELECT * FROM sgiliau_peilot WHERE oedran < 30
SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.enw_awyren = 'Piper Cub' AND T1.oedran < 35
SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T1.oedran < 35 AND T2.enw_awyren = 'Piper Cub'
SELECT Lleoliad FROM awyrendy WHERE enw_awyren = 'F-14 Fighter'
SELECT T2.lleoliad FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T1.enw_peilot = 'F-14 Fighter'
SELECT COUNT(DISTINCT lleoliad) FROM awyrendy
SELECT COUNT(DISTINCT lleoliad FROM awyrendy)
SELECT T1.enw_awyren FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T1.enw_peilot = 'Jones' AND T1.oedran = 32
SELECT T1.enw_awyren FROM awyrendy AS T1 INNER JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.enw_peilot = 'Jones' AND T2.oedran = 32
SELECT COUNT(enw_peilot) FROM sgiliau_peilot WHERE oedran > 40
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > 40
SELECT T1.lleoliad FROM awyrendy AS T1 INNER JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.oedran < 35 AND T1.enw_awyren = 'B-52 Bomber'
SELECT COUNT(*) FROM sgiliau_peilot WHERE enw_peilot IN (SELECT enw_peilot FROM sgiliau_peilot WHERE oedran < 35) AND enw_awyren = 'B-52 Bomber'
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' ORDER BY oedran ASC LIMIT 1
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' ORDER BY oedran ASC LIMIT 1
SELECT T1.enw_awyren FROM awyrendy AS T1 JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren GROUP BY T1.enw_awyren ORDER BY COUNT(T2.enw_peilot) DESC LIMIT 1
SELECT T1.enw_awyren FROM sgiliau_peilot AS T1 GROUP BY T1.enw_awyren ORDER BY COUNT(T1.oedran) DESC LIMIT 1
SELECT enw_awyren FROM awyrendy ORDER BY lleoliad ASC LIMIT 1
SELECT T1.enw_awyren FROM awyrendy AS T1 JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren GROUP BY T1.enw_awyren ORDER BY COUNT(T2.oedran) ASC LIMIT 1
SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = 'Chicago'
SELECT COUNT(T1.enw_peilot) FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = 'Chicago'
SELECT T1.enw_awyren FROM awyrendy AS T1 INNER JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.enw_peilot = 'Smith' AND T2.oedran = 41
SELECT T1.enw_awyren FROM awyrendy AS T1 INNER JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.enw_peilot = 'Smith' AND T2.oedran = 41
SELECT COUNT(DISTINCT T1.enw_awyren) FROM sgiliau_peilot AS T1
SELECT COUNT(DISTINCT enw_awyren) FROM sgiliau_peilot
SELECT COUNT(T1.enw_awyren) FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T1.enw_peilot = 'Smith'
SELECT COUNT(*) FROM sgiliau_peilot WHERE enw_peilot = 'Smith'
SELECT COUNT(T1.enw_awyren) FROM awyrendy AS T1 INNER JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.oedran > 40
SELECT COUNT(T1.enw_awyren) FROM awyrendy AS T1 INNER JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.oedran > 40
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran BETWEEN 30 AND 40 ORDER BY oedran ASC
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran BETWEEN 30 AND 40 ORDER BY oedran ASC
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC
SELECT Lleoliad FROM awyrendy ORDER BY enw_awyren
SELECT Lleoliad FROM awyrendy ORDER BY enw_awyren
SELECT DISTINCT T1.enw_awyren FROM awyrendy AS T1 INNER JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren ORDER BY T1.lleoliad
SELECT DISTINCT enw_awyren FROM awyrendy ORDER BY enw_awyren
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > 40 OR oedran < 30
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > 40 OR oedran < 30
SELECT enw_peilot, oedran FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' AND oedran > 35 OR enw_awyren = 'F-14 Fighter' AND oedran < 30
SELECT enw_peilot, oedran FROM sgiliau_peilot WHERE (enw_awyren = 'Piper Cub' AND oedran > 35) OR (enw_awyren = 'F-14 Fighter' AND oedran < 30)
SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.enw_awyren = 'Piper Cub' AND T1.enw_peilot NOT IN (SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'B-52 Bomber')
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' AND enw_peilot NOT IN (SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'B-52 Bomber')
SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.enw_awyren = 'Piper Cub' OR T2.enw_awyren = 'B-52 Bomber'
SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.enw_awyren = 'Piper Cub' OR T2.enw_awyren = 'B-52 Bomber'
SELECT AVG(oedran), MIN(oedran) FROM sgiliau_peilot
SELECT AVG(oedran), MIN(oedran) FROM sgiliau_peilot
SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = 'Austin' OR T2.lleoliad = 'Boston'
SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = 'Austin' OR T2.lleoliad = 'Boston'
SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.enw_awyren IN ('Piper Cub', 'F-14 Fighter')
SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.enw_awyren = 'Piper Cub' OR T2.enw_awyren = 'F-14 Fighter'
SELECT avg(T1.oedran) FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren GROUP BY T2.lleoliad
SELECT avg(T1.oedran), T2.enw_awyren FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren GROUP BY T2.enw_awyren
SELECT Lleoliad, COUNT(Enw_peilot) FROM awyrendy INNER JOIN sgiliau_peilot ON awyrendy.Enw_awyren = sgiliau_peilot.Enw_awyren GROUP BY Lleoliad
SELECT COUNT(*) FROM sgiliau_peilot GROUP BY enw_awyren
SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren GROUP BY T2.enw_awyren ORDER BY T2.enw_awyren
SELECT T1.enw_awyren, T2.enw_peilot FROM awyrendy AS T1 INNER JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren ORDER BY T1.enw_awyren
SELECT T1.enw_peilot, T2.lleoliad FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren ORDER BY T1.oedran
SELECT T1.enw_awyren, T2.enw_peilot FROM awyrendy AS T1 INNER JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren
SELECT enw_peilot, MAX(oedran) FROM sgiliau_peilot GROUP BY enw_peilot
SELECT DISTINCT sgiliau_peilot.enw_peilot, MAX(sgiliau_peilot.oedran) FROM sgiliau_peilot GROUP BY sgiliau_peilot.enw_peilot
SELECT T1.lleoliad, COUNT(T2.enw_peilot), AVG(T2.oedran) FROM awyrendy AS T1 INNER JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren GROUP BY T1.lleoliad
SELECT T1.lleoliad, COUNT(T2.enw_peilot), AVG(T2.oedran) FROM awyrendy AS T1 INNER JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren GROUP BY T1.lleoliad
SELECT COUNT(T1.enw_peilot) FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T1.oedran < 35
SELECT T1.enw_awyren, COUNT(T2.enw_peilot) FROM awyrendy AS T1 INNER JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.oedran < 35 GROUP BY T1.enw_awyren
SELECT T2.lleoliad FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren ORDER BY T1.oedran ASC LIMIT 1
SELECT T2.lleoliad FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren ORDER BY T1.oedran ASC LIMIT 1
SELECT T1.enw_peilot, T1.oedran FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = 'Austin'
SELECT T1.enw_peilot, T1.oedran FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = 'Austin'
SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T1.oedran > (SELECT MAX(oedran) FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub') ORDER BY T1.enw_peilot
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran > (SELECT MAX(oedran) FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub') ORDER BY enw_peilot
SELECT COUNT(T1.enw_peilot) FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.enw_awyren = 'F-14 Fighter'
SELECT COUNT(T1.enw_peilot) FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.enw_awyren = 'F-14 Fighter'
SELECT DISTINCT enw_awyren FROM awyrendy WHERE enw_awyren LIKE '%Bomber%'
SELECT DISTINCT enw_awyren FROM awyrendy WHERE enw_awyren LIKE '%Bomber%'
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > (SELECT MAX(oedran) FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub')
SELECT COUNT(T1.enw_peilot) FROM sgiliau_peilot AS T1 INNER JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.enw_awyren = 'Piper Cub' ORDER BY T1.oedran ASC LIMIT 1
SELECT enw FROM dosbarth ORDER BY arwynebedd_km DESC LIMIT 1
SELECT arwynebedd_km, gwefan_llywodraeth FROM dosbarth ORDER BY poblogaeth ASC LIMIT 1
SELECT enw, poblogaeth FROM dosbarth WHERE arwynebedd_km > (SELECT AVG(arwynebedd_km) FROM dosbarth)
SELECT MAX(arwynebedd_km), AVG(arwynebedd_km) FROM dosbarth
SELECT SUM(poblogaeth) FROM dosbarth WHERE arwynebedd_km IN (SELECT arwynebedd_km FROM dosbarth ORDER BY arwynebedd_km DESC LIMIT 3)
SELECT id_dosbarth, enw, gwefan_llywodraeth FROM dosbarth ORDER BY poblogaeth
SELECT enw FROM dosbarth WHERE gwefan_llywodraeth LIKE '%gov%'
SELECT id_dosbarth, enw FROM dosbarth WHERE poblogaeth > 4000 OR arwynebedd_km > 3000
SELECT T1.enw, T1.teitl_araith FROM llefarydd AS T1
SELECT AVG(Points), AVG(Age) FROM Lecturer WHERE Site = 1
SELECT enw, pwyntiau FROM llefarydd WHERE oedran < 40
SELECT enw FROM llefarydd ORDER BY oedran ASC LIMIT 1
SELECT enw FROM llefarydd WHERE pwyntiau < ( SELECT AVG(pwyntiau) FROM llefarydd )
SELECT T1.enw FROM dosbarth AS T1 INNER JOIN dosbarth_llefarydd AS T2 ON T1.id_dosbarth = T2.id_dosbarth GROUP BY T1.id_dosbarth ORDER BY COUNT(T2.id_llefarydd) DESC LIMIT 1
SELECT T1.enw FROM llefarydd AS T1 INNER JOIN dosbarth_llefarydd AS T2 ON T1.id_llefarydd = T2.id_llefarydd WHERE T2.blwyddyn_dechrau < '2004'
SELECT T1.enw, COUNT(T2.id_llefarydd) FROM dosbarth AS T1 INNER JOIN dosbarth_llefarydd AS T2 ON T1.id_dosbarth = T2.id_dosbarth GROUP BY T1.enw
SELECT DISTINCT T1.enw FROM dosbarth INNER JOIN dosbarth_llefarydd ON dosbarth.id_dosbarth = dosbarth_llefarydd.id_dosbarth INNER JOIN llefarydd ON dosbarth_llefarydd.id_llefarydd = llefarydd.id_llefarydd WHERE llefarydd.safle = 1 OR llefarydd.safle = 2
SELECT T1.enw FROM dosbarth INNER JOIN dosbarth_llefarydd AS T2 ON T1.id_dosbarth = T2.id_dosbarth GROUP BY T1.id_dosbarth HAVING COUNT(T2.id_llefarydd) > 1
SELECT COUNT(id_dosbarth) FROM dosbarth WHERE id_dosbarth NOT IN (SELECT id_dosbarth FROM dosbarth_llefarydd)
SELECT enw FROM llefarydd WHERE id_llefarydd NOT IN (SELECT id_llefarydd FROM dosbarth_llefarydd)
SELECT SUM(T1.poblogaeth), AVG(T1.poblogaeth) FROM dosbarth T1 INNER JOIN dosbarth_llefarydd T2 ON T1.id_dosbarth = T2.id_dosbarth
SELECT titel FROM cerfluniau ORDER BY blwyddyn DESC LIMIT 1
SELECT titel FROM cerfluniau ORDER BY blwyddyn DESC LIMIT 1
SELECT "teitl", "lleoliad" FROM "paentiadau" ORDER BY "blwyddyn" LIMIT 1
SELECT Titl, Lleoliad FROM paentiadau ORDER BY Blwyddyn ASC LIMIT 1
SELECT Title FROM Cerfluniau WHERE lleoliad = 'Oriel 226'
SELECT "teitl" FROM "cerfluniau" WHERE "lleoliad" = 'Oriel 226'
SELECT titel, lleoliad FROM paentiadau
SELECT "teitl", "lleoliad" FROM "paentiadau"
SELECT "teitl", "lleoliad" FROM "cerfluniau"
SELECT "teitl", "lleoliad" FROM "cerfluniau"
SELECT cyfrwng FROM paentiadau WHERE id_paentiad = 80
SELECT cyfrwng FROM paentiadau WHERE id_paentiad = 80
SELECT cyfenw, enw_cyntaf FROM artistiaid WHERE blwyddyn_geni > 1850
SELECT cyfenw FROM artistiaid WHERE blwyddyn_geni > 1850
SELECT teitl, blwyddyn FROM cerfluniau WHERE lleoliad != 'Oriel 226'
SELECT teitl, blwyddyn FROM cerfluniau WHERE lleoliad != 'Oriel 226'
SELECT DISTINCT T1.enw_cyntaf, T1.cyfenw FROM artistiaid AS T1 INNER JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.blwyddyn < 1900
SELECT T1.enw_cyntaf, T1.cyfenw FROM artistiaid AS T1 INNER JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.blwyddyn < 1900
SELECT DISTINCT T1.blwyddyn_geni FROM artistiaid AS T1 INNER JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.blwyddyn > 1920
SELECT DISTINCT T1.blwyddyn_geni FROM artistiaid AS T1 INNER JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.blwyddyn > 1920
SELECT enw_cyntaf, cyfenw FROM artistiaid ORDER BY blwyddyn_marwolaeth DESC LIMIT 1
SELECT cyfenw FROM artistiaid ORDER BY blwyddyn_marwolaeth DESC LIMIT 1
SELECT blwyddyn_geni FROM artistiaid WHERE blwyddyn_marwolaeth - blwyddyn_geni IS NULL OR blwyddyn_marwolaeth - blwyddyn_geni = (SELECT MIN(blwyddyn_marwolaeth - blwyddyn_geni) FROM artistiaid)
SELECT MIN(blwyddyn_marwolaeth - blwyddyn_geni) FROM artistiaid
SELECT enw_cyntaf, (blwyddyn_marwolaeth - blwyddyn_geni) FROM artistiaid ORDER BY blwyddyn_marwolaeth - blwyddyn_geni DESC LIMIT 1
SELECT enw_cyntaf, (blwyddyn_geni - blwyddyn_marwolaeth) FROM artistiaid ORDER BY blwyddyn_geni ASC LIMIT 1
SELECT COUNT(*) FROM paentiadau WHERE lleoliad = 'Oriel 240'
SELECT COUNT(*) FROM paentiadau WHERE lleoliad = 'Oriel 240'
SELECT COUNT(*) FROM paentiadau WHERE id_peintiwr = (SELECT id_artist FROM artistiaid ORDER BY blwyddyn_marwolaeth - blwyddyn_geni DESC LIMIT 1)
SELECT COUNT(*) FROM paentiadau WHERE id_peintiwr = (SELECT id_artist FROM artistiaid ORDER BY blwyddyn_marwolaeth - blwyddyn_geni DESC LIMIT 1)
SELECT paentiadau.teitl, paentiadau.blwyddyn FROM paentiadau JOIN artistiaid ON paentiadau.id_peintiwr = artistiaid.id_artist WHERE artistiaid.enw_cyntaf = 'Mary'
SELECT paentiadau.teitl, paentiadau.blwyddyn FROM paentiadau JOIN artistiaid ON paentiadau.id_peintiwr = artistiaid.id_artist WHERE artistiaid.enw_cyntaf = 'Mary'
SELECT lled_mm FROM paentiadau WHERE id_peintiwr IN (SELECT id_artist FROM artistiaid WHERE blwyddyn_geni < 1850)
SELECT max(lled_mm) FROM paentiadau WHERE id_peintiwr IN (SELECT id_artist FROM artistiaid WHERE blwyddyn_geni < 1850)
SELECT Lleoliad, Cyfrwng FROM paentiadau WHERE id_peintiwr IN (SELECT id_artist FROM artistiaid WHERE enw_cyntaf = 'Pablo')
SELECT Lleoliad, Cyfrwng FROM paentiadau WHERE id_peintiwr IN (SELECT id_artist FROM artistiaid WHERE enw_cyntaf = 'Pablo')
SELECT DISTINCT T1.enw_cyntaf, T1.cyfenw FROM artistiaid AS T1 INNER JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr INNER JOIN cerfluniau AS T3 ON T1.id_artist = T3.id_cerflunydd
SELECT DISTINCT T1.cyfenw FROM artistiaid AS T1 INNER JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr INNER JOIN cerfluniau AS T3 ON T1.id_artist = T3.id_cerflunydd
SELECT DISTINCT T1.enw_cyntaf, T1.cyfenw FROM artistiaid AS T1 INNER JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'olew' INTERSECT SELECT DISTINCT T1.enw_cyntaf, T1.cyfenw FROM artistiaid AS T1 INNER JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'lithograffig'
SELECT DISTINCT T1.enw_cyntaf, T1.cyfenw FROM artistiaid AS T1 INNER JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'olew' AND T2.cyfrwng_ar = 'lithograffig'
SELECT T1.blwyddyn_geni FROM artistiaid AS T1 INNER JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.blwyddyn = 1884 AND T2.cyfrwng = 'cynfas'
SELECT T1.blwyddyn_geni FROM artistiaid AS T1 INNER JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.blwyddyn = 1884
SELECT DISTINCT enw_cyntaf FROM artistiaid WHERE id_artist IN (SELECT id_peintiwr FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = 'Oriel 241')
SELECT T1.enw_cyntaf FROM artistiaid AS T1 INNER JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'olew' AND T2.lleoliad = 'Oriel 241'
SELECT COUNT(id_paentiad) FROM paentiadau GROUP BY cyfrwng
SELECT cyfrwng, COUNT(*) FROM paentiadau GROUP BY cyfrwng UNION SELECT cyfrwng, COUNT(*) FROM cerfluniau GROUP BY cyfrwng
SELECT cyfrwng, AVG(uchder_mm) FROM paentiadau GROUP BY cyfrwng
SELECT cyfrwng, AVG(uchder_mm) FROM paentiadau GROUP BY cyfrwng
SELECT lleoliad, COUNT(id_paentiad) FROM paentiadau WHERE blwyddyn < 1900 GROUP BY lleoliad
SELECT COUNT(T1.id_paentiad), T1.lleoliad FROM paentiadau AS T1 WHERE T1.blwyddyn < 1900 GROUP BY T1.lleoliad
SELECT titl FROM paentiadau WHERE blwyddyn > 1910 AND cyfrwng = 'olew'
SELECT Title FROM Paintings WHERE Medium = 'Olew' AND Year > 1910
SELECT DISTINCT id_peintiwr FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = 'Oriel 240'
SELECT DISTINCT T1.id_artist FROM artistiaid AS T1 INNER JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'olew' AND T2.lleoliad = 'Oriel 240'
SELECT DISTINCT paentiadau.teitl FROM paentiadau WHERE paentiadau.uchder_mm > (SELECT uchder_mm FROM paentiadau WHERE paentiadau.cyfrwng = 'cynfas')
SELECT DISTINCT paentiadau.teitl FROM paentiadau WHERE paentiadau.uchder_mm > (SELECT uchder_mm FROM paentiadau WHERE paentiadau.cyfrwng = 'cynfas')
SELECT DISTINCT id_paentiad FROM paentiadau WHERE blwyddyn < (SELECT blwyddyn FROM paentiadau WHERE lleoliad = 'Oriel 240')
SELECT DISTINCT id_paentiad FROM paentiadau WHERE blwyddyn > (SELECT blwyddyn FROM paentiadau WHERE lleoliad = 'Oriel 240')
SELECT id_paentiad FROM paentiadau ORDER BY blwyddyn ASC LIMIT 1
SELECT id_paentiad FROM paentiadau ORDER BY blwyddyn ASC LIMIT 1
SELECT T1.enw_cyntaf, T1.cyfenw FROM artistiaid AS T1 INNER JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.teitl LIKE '%benyw%'
SELECT T1.cyfenw FROM artistiaid AS T1 INNER JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.teitl LIKE '%benyw%'
SELECT DISTINCT titel FROM paentiadau ORDER BY titel
SELECT DISTINCT titel FROM paentiadau ORDER BY titel
SELECT DISTINCT title FROM paentiadau ORDER BY uchder_mm
SELECT titel FROM paentiadau ORDER BY uchder_mm ASC
SELECT T1.teitl FROM paentiadau AS T1 INNER JOIN cerfluniau AS T2 ON T1.blwyddyn = T2.blwyddyn WHERE T1.blwyddyn BETWEEN 1900 AND 1950 OR T2.blwyddyn BETWEEN 1900 AND 1950
SELECT T1.teitl FROM paentiadau AS T1 INNER JOIN cerfluniau AS T2 ON T1.blwyddyn = T2.blwyddyn WHERE T1.blwyddyn BETWEEN 1900 AND 1950 OR T2.blwyddyn BETWEEN 1900 AND 1950
SELECT T1.teitl FROM paentiadau AS T1 INNER JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist WHERE T2.id_artist = 222 UNION SELECT T1.teitl FROM cerfluniau AS T1 INNER JOIN artistiaid AS T2 ON T1.id_cerflunydd = T2.id_artist WHERE T2.id_artist = 222
SELECT T1.teitl FROM paentiadau AS T1 INNER JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist WHERE T2.id_artist = 222 UNION SELECT T1.teitl FROM cerfluniau AS T1 INNER JOIN artistiaid AS T2 ON T1.id_cerflunydd = T2.id_artist WHERE T2.id_artist = 222
SELECT id_artist FROM paentiadau WHERE blwyddyn < 1900 GROUP BY id_artist ORDER BY COUNT(*) DESC LIMIT 1
SELECT T1.id_artist FROM artistiaid AS T1 INNER JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.blwyddyn < 1900 GROUP BY T1.id_artist ORDER BY COUNT(T2.id_paentiad) DESC LIMIT 1
SELECT T1.enw_cyntaf FROM artistiaid AS T1 INNER JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd GROUP BY T1.id_artist ORDER BY COUNT(T2.id_cerflun) DESC LIMIT 1
SELECT T1.enw_cyntaf FROM artistiaid AS T1 INNER JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd GROUP BY T1.id_artist ORDER BY COUNT(T2.id_cerflun) DESC LIMIT 1
SELECT titl FROM paentiadau WHERE lled_mm < 600 OR uchder_mm > 800
SELECT titl FROM paentiadau WHERE lled_mm < 600 OR uchder_mm > 800
SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn < 1885 OR blwyddyn > 1930
SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn < 1885 OR blwyddyn > 1930
SELECT id_paentiad FROM paentiadau WHERE uchder_mm > 500 AND uchder_mm < 2000
SELECT id_paentiad FROM paentiadau WHERE uchder_mm > 500 AND lled_mm < 2000
SELECT Lleoliad FROM paentiadau WHERE cyfrwng_ar = 'panel' AND cyfrwng = 'panel' UNION SELECT Lleoliad FROM paentiadau WHERE cyfrwng_ar = 'canvas' AND cyfrwng = 'canvas'
SELECT DISTINCT lleoliad FROM paentiadau WHERE cyfrwng_ar = 'panel' AND cyfrwng = 'oil' OR cyfrwng_ar = 'canvas' AND cyfrwng = 'oil'
SELECT Lleoliad FROM paentiadau WHERE blwyddyn < 1885 OR blwyddyn > 1930
SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn < 1885 OR blwyddyn > 1930
SELECT avg(uchder_mm), avg(lled_mm) FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = 'Oriel 241'
SELECT avg(uchder_mm), avg(lled_mm) FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = 'Oriel 241'
SELECT MAX(uchder_mm), id_paentiad FROM paentiadau WHERE blwyddyn < 1900
SELECT uchder_mm, id_paentiad FROM paentiadau WHERE blwyddyn < 1900 ORDER BY blwyddyn DESC LIMIT 1
SELECT blwyddyn, MAX(uchder_mm), MAX(lled_mm) FROM paentiadau GROUP BY blwyddyn
SELECT blwyddyn, MAX(uchder_mm), MAX(lled_mm) FROM paentiadau GROUP BY blwyddyn
SELECT AVG(uchder_mm), AVG(lled_mm) FROM paentiadau GROUP BY id_peintiwr ORDER BY cyfrwng
SELECT avg(uchder_mm), avg(lled_mm) FROM paentiadau GROUP BY id_peintiwr ORDER BY cyfrwng
SELECT enw_cyntaf, COUNT(id_artist) FROM artistiaid JOIN paentiadau ON artistiaid.id_artist = paentiadau.id_peintiwr GROUP BY enw_cyntaf HAVING COUNT(paentiadau.id_paentiad) >= 2
SELECT T1.enw_cyntaf, COUNT(T2.id_paentiad) FROM artistiaid AS T1 INNER JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr GROUP BY T1.enw_cyntaf HAVING COUNT(T2.id_paentiad) >= 2
SELECT T1.blwyddyn_marwolaeth FROM artistiaid AS T1 INNER JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr GROUP BY T1.id_artist HAVING count(T2.id_paentiad) >= 3
SELECT blwyddyn_marwolaeth FROM artistiaid WHERE id_artist IN (SELECT id_peintiwr FROM paentiadau GROUP BY id_peintiwr HAVING COUNT(*) < 4)
SELECT T1.blwyddyn_marwolaeth FROM artistiaid AS T1 INNER JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd GROUP BY T1.id_artist ORDER BY COUNT(T2.id_cerflun) ASC LIMIT 1
SELECT blwyddyn_marwolaeth FROM artistiaid WHERE id_artist = (SELECT id_artist FROM artistiaid JOIN cerfluniau ON artistiaid.id_artist = cerfluniau.id_cerflunydd GROUP BY id_artist ORDER BY COUNT(id_cerflun) ASC LIMIT 1)
SELECT id_paentiad, uchder_mm FROM paentiadau WHERE lleoliad = 'Oriel 240' ORDER BY lled_mm DESC LIMIT 1
SELECT uchder_mm, id_paentiad FROM paentiadau WHERE lleoliad = 'Oriel 240' ORDER BY uchder_mm DESC LIMIT 1
SELECT DISTINCT id_paentiad FROM paentiadau WHERE blwyddyn < (SELECT blwyddyn FROM paentiadau WHERE lleoliad = 'Oriel 240')
SELECT id_paentiad FROM paentiadau WHERE lleoliad = 'Oriel 240' AND blwyddyn < (SELECT MIN(blwyddyn) FROM paentiadau WHERE lleoliad = 'Oriel 240')
SELECT id_paentiad FROM paentiadau WHERE uchder_mm > (SELECT MAX(uchder_mm) FROM paentiadau WHERE blwyddyn > 1900)
SELECT id_paentiad FROM paentiadau WHERE uchder_mm > (SELECT MAX(uchder_mm) FROM paentiadau WHERE blwyddyn > 1900)
SELECT T1.cyfenw FROM artistiaid AS T1 INNER JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'olew' GROUP BY T1.cyfenw ORDER BY COUNT(T2.id_paentiad) DESC LIMIT 3
SELECT T1.cyfenw FROM artistiaid AS T1 INNER JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'olew' GROUP BY T1.id_artist ORDER BY COUNT(T2.id_paentiad) DESC LIMIT 1
SELECT id_paentiad, lleoliad, teitl FROM paentiadau WHERE cyfrwng = 'olew' ORDER BY blwyddyn
SELECT id_paentiad, lleoliad, teitl FROM paentiadau WHERE cyfrwng = 'Olew' ORDER BY blwyddyn
SELECT blwyddyn, lleoliad, teitl FROM paentiadau WHERE uchder_mm > 1000 ORDER BY teitl
SELECT blwyddyn, lleoliad, titl FROM paentiadau WHERE (uchder_mm * lled_mm) > 1000 ORDER BY blwyddyn
SELECT T1.enw_cyntaf, T1.cyfenw FROM artistiaid AS T1 INNER JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T1.id_artist NOT IN (SELECT id_cerflunydd FROM cerfluniau)
SELECT enw_cyntaf, cyfenw FROM artistiaid WHERE id_artist NOT IN (SELECT id_cerflunydd FROM cerfluniau) AND id_artist IN (SELECT id_peintiwr FROM paentiadau)
SELECT Lleoliad FROM paentiadau WHERE blwyddyn < 1885 AND cyfrwng_ar = 'cynfas'
SELECT lleoliad FROM paentiadau WHERE blwyddyn < 1885 AND cyfrwng != 'cynfas'
SELECT COUNT(*) FROM ras
SELECT COUNT(*) FROM ras
SELECT gyrrwr_buddugol, tim_buddugol FROM ras ORDER BY ffordd ASC
SELECT DISTINCT T1.gyrrwr_buddugol, T1.tim_buddugol FROM ras AS T1 ORDER BY T1.tim_buddugol
SELECT DISTINCT gyrrwr_buddugol FROM ras WHERE safle_blaen != 'Junior Strous'
SELECT DISTINCT T1.gyrrwr_buddugol FROM ras AS T1 WHERE T1.safle_blaen <> 'Junior Strous'
SELECT Gwneuthurwr FROM gyrwrwr ORDER BY oedran ASC
SELECT DISTINCT gwneuthurwr FROM gyrwr ORDER BY oedran ASC
SELECT DISTINCT cystadleuydd FROM gyrwr WHERE oedran >= 20
SELECT DISTINCT cystadleuydd FROM gyrwr WHERE oedran >= 20
SELECT MIN(oedran), MAX(oedran) FROM gyrwr
SELECT MIN(oedran), MAX(oedran) FROM gyrwr
SELECT DISTINCT peiriant FROM gyrrwr WHERE oedran > 30 OR oedran < 20
SELECT COUNT(DISTINCT peiriant) FROM gyrrwr WHERE oedran > 30 OR oedran < 20
SELECT enw_gyrrwr FROM gyrwr ORDER BY id_gyrrwr DESC
SELECT enw_gyrrwr FROM gyrwr ORDER BY id_gyrrwr DESC
SELECT T1.enw_gyrrwr, T2.enw_ras FROM gyrwr AS T1 INNER JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr
SELECT T1.enw_gyrrwr, T2.enw_ras FROM gyrwr AS T1 INNER JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr
SELECT T1.enw_gyrrwr, COUNT(T2.ffordd) FROM gyrwr AS T1 INNER JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.enw_gyrrwr
SELECT COUNT(T1.ffordd) FROM ras AS T1 GROUP BY T1.id_gyrrwr
SELECT T1.oedran FROM gyrwr AS T1 INNER JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.id_gyrrwr ORDER BY COUNT(T2.ffordd) DESC LIMIT 1
SELECT T1.oedran FROM gyrrwr AS T1 INNER JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.id_gyrrwr ORDER BY COUNT(T2.ffordd) DESC LIMIT 1
SELECT T1.enw_gyrrwr, T1.oedran FROM gyrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.id_gyrrwr HAVING COUNT(T2.ffordd) >= 2
SELECT T1.enw_gyrrwr, T1.oedran FROM gyrwr AS T1 INNER JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.id_gyrrwr HAVING COUNT(T2.ffordd) >= 2
SELECT T1.enw_ras FROM ras AS T1 INNER JOIN gyrrwr AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T2.oedran >= 26
SELECT T1.enw_ras FROM ras AS T1 INNER JOIN gyrrwr AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T2.oedran >= 26
SELECT enw_gyrrwr FROM gyrwr WHERE gwneuthurwr != 'Bugatti'
SELECT DISTINCT enw_gyrrwr FROM gyrrwr WHERE gwneuthurwr != 'Bugatti'
SELECT gwneuthurwr, COUNT(id_gyrrwr) FROM gyrrwr GROUP BY gwneuthurwr
SELECT DISTINCT gwneuthurwr FROM gyrrwr
SELECT peiriant FROM gyrrwr GROUP BY peiriant ORDER BY COUNT(*) DESC LIMIT 1
SELECT peiriant FROM gyrrwr GROUP BY peiriant ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT peiriant FROM gyrrwr WHERE id_gyrrwr IN (SELECT id_gyrrwr FROM gyrrwr GROUP BY id_gyrrwr HAVING COUNT(*) >= 2)
SELECT peiriant FROM gyrrwr GROUP BY peiriant HAVING COUNT(id_gyrrwr) >= 2
SELECT enw_gyrrwr FROM gyrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM ras)
SELECT DISTINCT enw_gyrrwr FROM gyrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM ras)
SELECT DISTINCT gwneuthurwr FROM gyrrwr WHERE oedran < 20 OR oedran > 30
SELECT DISTINCT Gwneuthurwr FROM gyrrwr WHERE Oedran < 20 INTERSECT SELECT DISTINCT Gwneuthurwr FROM gyrrwr WHERE Oedran > 30
SELECT Tim_buddugol FROM ras GROUP BY Tim_buddugol HAVING COUNT(*) > 1
SELECT tim_buddugol FROM ras GROUP BY tim_buddugol HAVING COUNT(ffordd) > 1
SELECT DISTINCT T1.enw_gyrrwr FROM gyrwr AS T1 INNER JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T2.safle_blaen = 'James Hinchcliffe' AND T2.safle_blaen = 'Carl Skerlong'
SELECT DISTINCT T1.enw_gyrrwr FROM gyrwr AS T1 INNER JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T2.safle_blaen = 'James Hinchcliffe' OR T2.safle_blaen = 'Carl Skerlong'
SELECT DISTINCT T1.enw_gyrrwr FROM gyrwr AS T1 INNER JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T2.safle_blaen = 'James Hinchcliffe'
SELECT DISTINCT enw_gyrrwr FROM gyrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM ras WHERE safle_blaen = 'James Hinchcliffe')
SELECT count(*) FROM ieithoedd
SELECT COUNT(*) FROM ieithoedd
SELECT enw FROM ieithoedd ORDER BY enw ASC
SELECT enw FROM ieithoedd ORDER BY id ASC
SELECT enw FROM ieithoedd WHERE enw LIKE '%eg%'
SELECT enw FROM ieithoedd WHERE enw LIKE '%eg%'
SELECT enw FROM gwledydd ORDER BY sgor_gyffredinol DESC
SELECT enw FROM gwledydd ORDER BY sgor_gyffredinol DESC
SELECT AVG(sgor_cyfiawnder) FROM gwledydd
SELECT AVG(sgor_cyfiawnder) FROM gwledydd
SELECT MAX(sgor_iechyd), MIN(sgor_iechyd) FROM gwledydd WHERE enw != "Norwy"
SELECT MIN(sgor_iechyd), MAX(sgor_iechyd) FROM gwledydd WHERE enw != 'Norwy'
SELECT COUNT(DISTINCT id_iaith) FROM ieithoedd_swyddogol
SELECT COUNT(DISTINCT id_iaith) FROM ieithoedd_swyddogol
SELECT enw FROM gwledydd ORDER BY sgor_addysg DESC
SELECT enw FROM gwledydd ORDER BY sgor_addysg DESC
SELECT enw FROM gwledydd ORDER BY sgor_gwleidyddiaeth DESC LIMIT 1
SELECT enw FROM gwledydd ORDER BY sgor_gwleidyddiaeth DESC LIMIT 1
SELECT T1.enw, T2.enw FROM gwledydd AS T1 INNER JOIN ieithoedd_swyddogol AS T3 ON T1.id = T3.id_gwlad INNER JOIN ieithoedd AS T2 ON T3.id_iaith = T2.id
SELECT T1.enw, T2.enw FROM gwledydd AS T1 INNER JOIN ieithoedd_swyddogol AS T3 ON T1.id = T3.id_gwlad INNER JOIN ieithoedd AS T2 ON T3.id_iaith = T2.id
SELECT T1.enw, COUNT(T2.id_gwlad) FROM ieithoedd AS T1 INNER JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith GROUP BY T1.enw
SELECT T1.enw, COUNT(T2.id_gwlad) FROM ieithoedd AS T1 INNER JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith GROUP BY T1.enw
SELECT T1.enw FROM ieithoedd AS T1 INNER JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith GROUP BY T1.id ORDER BY COUNT(T2.id_gwlad) DESC LIMIT 1
SELECT T1.enw FROM ieithoedd AS T1 INNER JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith ORDER BY T2.id_gwlad DESC LIMIT 1
SELECT T1.enw FROM ieithoedd AS T1 INNER JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith GROUP BY T1.id HAVING COUNT(T2.id_gwlad) >= 2
SELECT T1.enw FROM ieithoedd AS T1 INNER JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith GROUP BY T1.enw HAVING COUNT(T2.id_gwlad) >= 2
SELECT AVG(G.sgor_gyffredinol) FROM gwledydd AS G JOIN ieithoedd_swyddogol AS IS ON G.id = IS.id_gwlad JOIN ieithoedd AS I ON IS.id_iaith = I.id WHERE I.enw = 'Saesneg'
SELECT AVG(G.sgor_gyffredinol) FROM gwledydd AS G JOIN ieithoedd_swyddogol AS IS ON G.id = IS.id_gwlad JOIN ieithoedd AS I ON IS.id_iaith = I.id WHERE I.enw = 'Saisneseg'
SELECT T1.enw FROM ieithoedd AS T1 INNER JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith LIMIT 3
SELECT T1.enw FROM ieithoedd AS T1 INNER JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith GROUP BY T1.id ORDER BY COUNT(T2.id_gwlad) DESC LIMIT 3
SELECT T1.enw FROM ieithoedd AS T1 INNER JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith INNER JOIN gwledydd AS T3 ON T2.id_gwlad = T3.id GROUP BY T1.enw ORDER BY AVG(T3.sgor_gyffredinol) DESC
SELECT T1.enw FROM ieithoedd AS T1 INNER JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith INNER JOIN gwledydd AS T3 ON T2.id_gwlad = T3.id ORDER BY T3.sgor_gyffredinol DESC
SELECT T1.enw FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_gwlad GROUP BY T1.id ORDER BY COUNT(T2.id_iaith) DESC LIMIT 1
SELECT T1.enw FROM gwledydd AS T1 INNER JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_gwlad GROUP BY T1.id ORDER BY COUNT(T2.id_iaith) DESC LIMIT 1
SELECT enw FROM ieithoedd WHERE id NOT IN (SELECT id_iaith FROM ieithoedd_swyddogol)
SELECT enw FROM ieithoedd WHERE id NOT IN (SELECT id_iaith FROM ieithoedd_swyddogol)
SELECT T1.enw FROM gwledydd AS T1 WHERE T1.id NOT IN (SELECT id_gwlad FROM ieithoedd_swyddogol)
SELECT T1.enw FROM gwledydd AS T1 LEFT OUTER JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_gwlad WHERE T2.id_gwlad IS NULL
SELECT DISTINCT T1.enw FROM ieithoedd AS T1 INNER JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith INNER JOIN gwledydd AS T3 ON T2.id_gwlad = T3.id WHERE T3.sgor_gyffredinol > 95 OR T3.sgor_gyffredinol < 90
SELECT DISTINCT T1.enw FROM ieithoedd AS T1 INNER JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith INNER JOIN gwledydd AS T3 ON T2.id_gwlad = T3.id WHERE T3.sgor_gyffredinol > 95 OR T3.sgor_gyffredinol < 90
SELECT DISTINCT gwlad, tref_dinas FROM cyfeiriadau
SELECT DISTINCT gwlad, tref_dinas FROM cyfeiriadau
SELECT DISTINCT T1.sir_talaith_rhanbarth FROM cyfeiriadau AS T1 INNER JOIN eiddo AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_eiddo
SELECT T1.sir_talaith_rhanbarth FROM cyfeiriadau AS T1 INNER JOIN eiddo AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_eiddo
SELECT disgrifiad_nodwedd FROM nodweddion WHERE enw_nodwedd = 'pen to'
SELECT disgrifiad_nodwedd FROM nodweddion WHERE enw_nodwedd = 'pen to'
SELECT T1.enw_nodwedd, T1.disgrifiad_nodwedd FROM nodweddion AS T1 INNER JOIN nodweddion_eiddo AS T2 ON T1.id_nodwedd = T2.id_nodwedd GROUP BY T1.id_nodwedd ORDER BY COUNT(T2.id_eiddo) DESC LIMIT 1
SELECT T1.enw_nodwedd, T1.disgrifiad_nodwedd FROM nodweddion AS T1 INNER JOIN nodweddion_eiddo AS T2 ON T1.id_nodwedd = T2.id_nodwedd GROUP BY T1.id_nodwedd ORDER BY COUNT(T2.id_eiddo) DESC LIMIT 1
SELECT MIN(nifer_ystafelloedd) FROM eiddo
SELECT MIN(nifer_ystafelloedd) FROM eiddo
SELECT COUNT(*) FROM eiddo WHERE mannau_parcio = '1' OR garej_ie_na = '1'
SELECT COUNT(*) FROM eiddo WHERE garej_ie_na = 'Ia' OR mannau_parcio = '1'
SELECT DISTINCT T1.disgrifiad_categori_oedran FROM categoriau_oedran_cyf AS T1 INNER JOIN defnyddwyr AS T2 ON T1.cod_categori_oedran = T2.cod_categori_oedran WHERE T2.manylion_defnyddiwr_eraill LIKE '%Mam%'
SELECT T1.disgrifiad_categori_oedran FROM categoriau_oedran_cyf AS T1 WHERE T1.disgrifiad_categori_oedran LIKE '%Mam%'
SELECT T1.enw_cyntaf FROM defnyddwyr AS T1 INNER JOIN eiddo AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr_perchennog GROUP BY T1.id_defnyddiwr ORDER BY COUNT(T2.id_eiddo) DESC LIMIT 1
SELECT T1.enw_cyntaf FROM defnyddwyr AS T1 INNER JOIN eiddo AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr_perchennog GROUP BY T1.id_defnyddiwr ORDER BY COUNT(T2.id_eiddo) DESC LIMIT 1
SELECT AVG(CAST(REPLACE(T1.nifer_ystafelloedd, ',', '') AS REAL)) FROM eiddo AS T1 INNER JOIN nodweddion_eiddo AS T2 ON T1.id_eiddo = T2.id_eiddo INNER JOIN nodweddion AS T3 ON T2.id_nodwedd = T3.id_nodwedd WHERE T3.enw_nodwedd = 'Gerddi'
SELECT AVG(T1.nifer_ystafelloedd) FROM eiddo AS T1 INNER JOIN nodweddion_eiddo AS T2 ON T1.id_eiddo = T2.id_eiddo INNER JOIN nodweddion AS T3 ON T2.id_nodwedd = T3.id_nodwedd WHERE T3.enw_nodwedd = 'gardd'
SELECT DISTINCT T1.tref_dinas FROM cyfeiriadau AS T1 INNER JOIN eiddo AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_eiddo INNER JOIN nodweddion_eiddo AS T3 ON T2.id_eiddo = T3.id_eiddo INNER JOIN nodweddion AS T4 ON T3.id_nodwedd = T4.id_nodwedd WHERE T4.enw_nodwedd = 'pwll nofio'
SELECT DISTINCT T1.tref_dinas FROM cyfeiriadau AS T1 INNER JOIN eiddo AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_eiddo INNER JOIN nodweddion_eiddo AS T3 ON T2.id_eiddo = T3.id_eiddo INNER JOIN nodweddion AS T4 ON T3.id_nodwedd = T4.id_nodwedd WHERE T4.enw_nodwedd = 'swimming pool'
SELECT id_eiddo, pris_gofynnol_gwerthwr FROM eiddo ORDER BY pris_gofynnol_gwerthwr ASC LIMIT 1
SELECT id_eiddo, pris_gofynnol_gwerthwr FROM eiddo ORDER BY pris_gofynnol_gwerthwr ASC LIMIT 1
SELECT AVG(CAST(nifer_ystafelloedd AS REAL)) FROM eiddo
SELECT AVG(CAST(nifer_ystafelloedd AS REAL)) FROM eiddo
SELECT COUNT(DISTINCT manylion_ystafell_eraill) FROM ystafelloedd
SELECT COUNT(DISTINCT manylion_ystafell_eraill) FROM ystafelloedd
SELECT T1.id_defnyddiwr, T2.llinyn_chwilio FROM chwiliadau_defnyddiwr AS T1 INNER JOIN defnyddwyr AS T3 ON T1.id_defnyddiwr = T3.id_defnyddiwr GROUP BY T1.id_defnyddiwr HAVING COUNT(T1.dilyniant_chwilio) >= 2
SELECT id_defnyddiwr, dilyniant_chwilio FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING COUNT(*) >= 2
SELECT dyddiad_ac_amser_chwilio FROM chwiliadau_defnyddiwr ORDER BY dyddiad_ac_amser_chwilio DESC LIMIT 1
SELECT dyddiad_ac_amser_chwilio FROM chwiliadau_defnyddiwr ORDER BY dyddiad_ac_amser_chwilio DESC LIMIT 1
SELECT llinyn_chwilio, dyddiad_ac_amser_chwilio FROM chwiliadau_defnyddiwr ORDER BY llinyn_chwilio DESC
SELECT llinyn_chwilio, dyddiad_ac_amser_chwilio FROM chwiliadau_defnyddiwr ORDER BY llinyn_chwilio DESC
SELECT DISTINCT T1.cod_post_zip FROM cyfeiriadau AS T1 INNER JOIN eiddo AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_eiddo WHERE T2.id_defnyddiwr_perchennog IN (SELECT id_defnyddiwr FROM eiddo GROUP BY id_defnyddiwr HAVING COUNT(*) <= 2)
SELECT DISTINCT T1.cod_post_zip FROM cyfeiriadau AS T1 INNER JOIN eiddo AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_eiddo WHERE T2.id_defnyddiwr_perchennog IN (SELECT id_defnyddiwr FROM eiddo GROUP BY id_defnyddiwr HAVING COUNT(*) > 2)
SELECT T1.disgrifiad_categori_defnyddiwr, T2.id_defnyddiwr FROM categoriau_defnyddiwr_cyf AS T1 INNER JOIN defnyddwyr AS T2 ON T1.cod_categori_defnyddiwr = T2.cod_categori_defnyddiwr WHERE T2.id_defnyddiwr IN (SELECT id_defnyddiwr FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING COUNT(*) = 1)
SELECT T1.id_defnyddiwr, T1.cod_categori_defnyddiwr FROM defnyddwyr AS T1 INNER JOIN chwiliadau_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr GROUP BY T1.id_defnyddiwr HAVING COUNT(T2.dilyniant_chwilio) = 1
SELECT T1.disgrifiad_categori_oedran FROM categoriau_oedran_cyf AS T1 INNER JOIN defnyddwyr AS T2 ON T1.cod_categori_oedran = T2.cod_categori_oedran ORDER BY T2.dyddiad_cofrestru ASC LIMIT 1
SELECT T1.disgrifiad_categori_oedran FROM categoriau_oedran_cyf AS T1 INNER JOIN defnyddwyr AS T2 ON T1.cod_categori_oedran = T2.cod_categori_oedran INNER JOIN chwiliadau_defnyddiwr AS T3 ON T2.id_defnyddiwr = T3.id_defnyddiwr ORDER BY T3.dilyniant_chwilio ASC LIMIT 1
SELECT enw_mewngofnodi FROM defnyddwyr WHERE cod_categori_defnyddiwr = 'Dinesydd Hŷn' ORDER BY enw_cyntaf
SELECT enw_mewngofnodi FROM defnyddwyr ORDER BY enw_cyntaf
SELECT COUNT(*) FROM chwiliadau_defnyddiwr WHERE llif_defnyddiwr = 'true'
SELECT COUNT(*) FROM defnyddwyr WHERE yn_brynwr = 'Y'
SELECT dyddiad_cofrestru FROM defnyddwyr WHERE enw_mewngofnodi = 'ratione'
SELECT dyddiad_cofrestru FROM defnyddwyr WHERE enw_mewngofnodi = 'ratione'
SELECT enw_cyntaf, enw_canol, cyfenw, enw_mewngofnodi FROM defnyddwyr WHERE yn_werthwr = '1'
SELECT enw_cyntaf, enw_canol, cyfenw, enw_mewngofnodi FROM defnyddwyr WHERE yn_werthwr = 'TRUE'
SELECT T1.llinell_1_rhif_adeilad, T1.llinell_2_rhif_stryd, T1.tref_dinas FROM cyfeiriadau AS T1 INNER JOIN eiddo AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_eiddo INNER JOIN defnyddwyr AS T3 ON T2.id_defnyddiwr_perchennog = T3.id_defnyddiwr INNER JOIN categoriau_oedran_cyf AS T4 ON T3.cod_categori_oedran = T4.cod_categori_oedran WHERE T4.disgrifiad_categori_oedran = 'Hen'
SELECT Llinell_1_rhif_adeilad, Llinell_2_rhif_stryd, Tref_dinas FROM Cyfeiriadau WHERE Sir_talaith_rhanbarth = 'Sir Abertawe a Siân Morgannwg'
SELECT COUNT(T1.id_eiddo) FROM eiddo AS T1 INNER JOIN nodweddion_eiddo AS T2 ON T1.id_eiddo = T2.id_eiddo GROUP BY T1.id_eiddo HAVING COUNT(T2.id_nodwedd) >= 2
SELECT COUNT(*) FROM eiddo WHERE id_eiddo IN (SELECT id_eiddo FROM nodweddion_eiddo GROUP BY id_eiddo HAVING COUNT(*) >= 2)
SELECT COUNT(T1.dilyniant_llun) FROM lluniau_eiddo AS T1 GROUP BY T1.id_eiddo
SELECT id_eiddo, COUNT(*) FROM lluniau_eiddo GROUP BY id_eiddo
SELECT T1.id_defnyddiwr, COUNT(T2.id_eiddo) AS NumberOfPhotos FROM defnyddwyr AS T1 INNER JOIN eiddo AS T3 ON T1.id_defnyddiwr = T3.id_defnyddiwr_perchennog INNER JOIN lluniau_eiddo AS T2 ON T3.id_eiddo = T2.id_eiddo GROUP BY T1.id_defnyddiwr
SELECT T1.id_defnyddiwr, COUNT(T2.id_eiddo) FROM defnyddwyr AS T1 INNER JOIN eiddo AS T3 ON T1.id_defnyddiwr = T3.id_defnyddiwr_perchennog INNER JOIN lluniau_eiddo AS T2 ON T3.id_eiddo = T2.id_eiddo GROUP BY T1.id_defnyddiwr
SELECT SUM(T1.pris_uchaf) FROM eiddo AS T1 INNER JOIN defnyddwyr AS T2 ON T1.id_defnyddiwr_perchennog = T2.id_defnyddiwr WHERE T2.cod_categori_defnyddiwr = 'mamau sengl' OR T2.cod_categori_defnyddiwr = 'fyfyrwyr'
SELECT SUM(T1.pris_uchaf) FROM eiddo AS T1 INNER JOIN defnyddwyr AS T2 ON T1.id_defnyddiwr_perchennog = T2.id_defnyddiwr INNER JOIN categoriau_defnyddiwr_cyf AS T3 ON T2.cod_categori_defnyddiwr = T3.cod_categori_defnyddiwr WHERE T3.disgrifiad_categori_defnyddiwr = 'Mamau Sengl' OR T3.disgrifiad_categori_defnyddiwr = 'Fyfyrwyr'
SELECT T1.stamp_dyddiad, T2.enw_eiddo FROM hanes_eiddo_defnyddiwr AS T1 INNER JOIN eiddo AS T2 ON T1.id_eiddo = T2.id_eiddo ORDER BY T1.stamp_dyddiad
SELECT T1.stamp_dyddiad, T2.enw_eiddo FROM hanes_eiddo_defnyddiwr AS T1 INNER JOIN eiddo AS T2 ON T1.id_eiddo = T2.id_eiddo ORDER BY T1.stamp_dyddiad
SELECT T1.disgrifiad_math_eiddo, T1.cod_math_eiddo FROM mathau_eiddo_cyf AS T1 ORDER BY T1.cod_math_eiddo LIMIT 1
SELECT T1.disgrifiad_math_eiddo FROM mathau_eiddo_cyf AS T1 JOIN eiddo AS T2 ON T1.cod_math_eiddo = T2.cod_math_eiddo GROUP BY T1.cod_math_eiddo ORDER BY COUNT(T2.id_eiddo) DESC LIMIT 1
SELECT "disgrifiad_categori_oedran" FROM "categoriau_oedran_cyf" WHERE "cod_categori_oedran" = 'Dros 60'
SELECT "disgrifiad_categori_oedran" FROM "categoriau_oedran_cyf" WHERE "cod_categori_oedran" = 'Dros 60'
SELECT maint_ystafell FROM ystafelloedd GROUP BY maint_ystafell
SELECT maint_ystafell, COUNT(*) FROM ystafelloedd GROUP BY maint_ystafell
SELECT T1.gwlad FROM defnyddwyr AS T1 INNER JOIN cyfeiriadau AS T2 ON T1.id_cyfeiriad_defnyddiwr = T2.id_cyfeiriad WHERE T1.enw_cyntaf = 'Robbie'
SELECT T1.gwlad FROM defnyddwyr AS T1 INNER JOIN cyfeiriadau AS T2 ON T1.id_cyfeiriad_defnyddiwr = T2.id_cyfeiriad WHERE T1.enw_cyntaf = 'Robbie'
SELECT T1.enw_cyntaf, T1.enw_canol, T1.cyfenw FROM defnyddwyr AS T1 INNER JOIN eiddo AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr_perchennog
SELECT T1.enw_cyntaf, T1.enw_canol, T1.cyfenw FROM defnyddwyr AS T1 INNER JOIN eiddo AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr_perchennog
SELECT llinyn_chwilio FROM chwiliadau_defnyddiwr WHERE id_defnyddiwr NOT IN ( SELECT id_defnyddiwr FROM hanes_eiddo_defnyddiwr )
SELECT Llinyn_chwilio FROM Chwiliadau_defnyddiwr WHERE id_defnyddiwr NOT IN ( SELECT id_defnyddiwr FROM Hanes_eiddo_defnyddiwr )
SELECT T1.cyfenw, T1.id_defnyddiwr FROM defnyddwyr AS T1 INNER JOIN hanes_eiddo_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr GROUP BY T1.id_defnyddiwr HAVING COUNT(T2.id_eiddo) >= 2 AND COUNT(T2.id_defnyddiwr) <= 2
SELECT T1.cyfenw, T1.id_defnyddiwr FROM defnyddwyr AS T1 INNER JOIN hanes_eiddo_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr GROUP BY T1.id_defnyddiwr HAVING COUNT(T2.id_eiddo) >= 2 AND COUNT(T1.id_defnyddiwr) <= 2
SELECT COUNT(*) FROM beic WHERE pwysau < 780
SELECT enw_cynnyrch, pwysau FROM beic ORDER BY pris ASC
SELECT rhagras, enw, cenedl FROM beiciwr
SELECT MAX(pwysau), MIN(pwysau) FROM beic
SELECT AVG(pris) FROM beic WHERE deunydd = 'Carbon CC'
SELECT enw, canlyniad FROM beiciwr WHERE cenedl != 'Rwsia'
SELECT DISTINCT T1.id, T1.enw_cynnyrch FROM beic T1 INNER JOIN beiciwr_yn_berchen_ar_feiciau T2 ON T1.id = T2.id_beic WHERE T2.blwyddyn_brynu > 2015
SELECT T1.id, T1.enw_cynnyrch FROM beic AS T1 INNER JOIN beiciwr_yn_berchen_ar_feiciau AS T2 ON T1.id = T2.id_beic GROUP BY T1.id HAVING COUNT(T2.id_beiciwr) >= 4
SELECT T1.id, T1.enw FROM beiciwr AS T1 INNER JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T1.id = T2.id_beiciwr GROUP BY T1.id ORDER BY COUNT(T2.id_beic) DESC LIMIT 1
SELECT DISTINCT enw_cynnyrch FROM beic WHERE id IN (SELECT id_beic FROM beicwyr_yn_berchen_ar_feiciau WHERE id_beiciwr IN (SELECT id FROM beiciwr WHERE cenedl IN ('Rwsia', 'Prydain Fawr')))
SELECT COUNT(DISTINCT rhagras) FROM beiciwr
SELECT COUNT(DISTINCT id_beiciwr) FROM beiciwr_yn_berchen_ar_feiciau WHERE blwyddyn_brynu <= 2015
SELECT DISTINCT T1.enw_cynnyrch FROM beic AS T1 INNER JOIN beiciwr_yn_berchen_ar_feiciau AS T2 ON T1.id = T2.id_beic INNER JOIN beiciwr AS T3 ON T2.id_beiciwr = T3.id WHERE T3.canlyniad < '4:21.558'
SELECT T1.enw_cynnyrch, T1.pris FROM beic AS T1 INNER JOIN beiciwr_yn_berchen_ar_feiciau AS T2 ON T1.id = T2.id_beic INNER JOIN beiciwr AS T3 ON T2.id_beiciwr = T3.id WHERE T3.enw = 'Bradley Wiggins' OR T3.enw = 'Antonio Tauler'
SELECT enw, cenedl, canlyniad FROM beiciwr WHERE id NOT IN (SELECT id_beiciwr FROM beicwyr_yn_berchen_ar_feiciau WHERE id_beic IN (SELECT id FROM beic WHERE enw_cynnyrch LIKE '%rasio%'))
SELECT enw_cynnyrch FROM beic WHERE deunydd LIKE '%ffibr%'
SELECT COUNT(T1.id_beic) FROM beiciwr_yn_berchen_ar_feiciau AS T1 GROUP BY T1.id_beiciwr ORDER BY T1.id_beiciwr
SELECT T1.blas FROM nwyddau AS T1 INNER JOIN eitemau AS T2 ON T1.id = T2.eitem WHERE T1.bwyd = 'Cacen' ORDER BY T2.trefnol ASC LIMIT 1
SELECT T1.id, T1.blas FROM nwyddau AS T1 WHERE T1.bwyd = 'Cacen' LIMIT 1
SELECT bwyd, blas FROM nwyddau WHERE bwyd = 'Cwci' ORDER BY pris DESC LIMIT 1
SELECT T1.id, T1.blas FROM nwyddau AS T1 WHERE T1.bwyd = 'Cwci' ORDER BY T1.pris DESC LIMIT 1
SELECT id FROM nwyddau WHERE blas = 'Afal'
SELECT id FROM nwyddau WHERE blas = 'Afal'
SELECT id FROM nwyddau WHERE pris < 3
SELECT id FROM nwyddau WHERE pris < 3
SELECT DISTINCT T1.id FROM cwsmeriaid AS T1 INNER JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer INNER JOIN eitemau AS T3 ON T2.rhif_derbynneb = T3.derbynneb INNER JOIN nwyddau AS T4 ON T3.eitem = T4.id WHERE T4.bwyd = 'Cacen' AND T4.blas = 'Lemwn'
SELECT DISTINCT T1.id_cwsmer FROM derbynebau AS T1 INNER JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.derbynneb INNER JOIN nwyddau AS T3 ON T2.eitem = T3.id WHERE T3.bwyd = 'Cacen' AND T3.blas = 'Lemwn'
SELECT T1.bwyd, COUNT(T2.id_cwsmer) FROM nwyddau AS T1 INNER JOIN eitemau AS T3 ON T1.id = T3.eitem INNER JOIN derbynebau AS T2 ON T3.derbynneb = T2.rhif_derbynneb GROUP BY T1.bwyd
SELECT COUNT(DISTINCT T1.id_cwsmer) FROM derbynebau AS T1 INNER JOIN nwyddau AS T2 ON T1.id_cwsmer IN (SELECT id_cwsmer FROM derbynebau GROUP BY id_cwsmer HAVING COUNT(DISTINCT eitem) = (SELECT COUNT(*) FROM nwyddau))
SELECT id FROM derbynebau GROUP BY id_cwsmer HAVING COUNT(*) >= 15
SELECT id FROM cwsmeriaid WHERE id IN (SELECT id_cwsmer FROM derbynebau GROUP BY id_cwsmer HAVING COUNT(*) >= 15)
SELECT T1.cyfenw FROM cwsmeriaid AS T1 INNER JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer GROUP BY T1.cyfenw HAVING COUNT(T2.rhif_derbynneb) > 10
SELECT T1.cyfenw FROM cwsmeriaid AS T1 INNER JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer GROUP BY T1.cyfenw HAVING COUNT(T2.rhif_derbynneb) > 10
SELECT COUNT(DISTINCT T1.blas) FROM nwyddau AS T1 INNER JOIN eitemau AS T2 ON T1.id = T2.eitem WHERE T1.bwyd = 'Cacen'
SELECT COUNT(DISTINCT T1.blas) FROM nwyddau AS T1 INNER JOIN eitemau AS T2 ON T1.id = T2.eitem WHERE T1.bwyd = 'Cacen'
SELECT DISTINCT T1.blas FROM nwyddau AS T1 INNER JOIN eitemau AS T2 ON T1.id = T2.eitem WHERE T1.bwyd = 'Croissant'
SELECT DISTINCT blas FROM nwyddau WHERE bwyd = 'croissant'
SELECT DISTINCT T1.eitem FROM eitemau AS T1 INNER JOIN derbynebau AS T2 ON T1.derbynneb = T2.rhif_derbynneb WHERE T2.id_cwsmer = 15
SELECT DISTINCT T1.eitem FROM eitemau AS T1 INNER JOIN derbynebau AS T2 ON T1.derbynneb = T2.rhif_derbynneb WHERE T2.id_cwsmer = 15
SELECT bwyd, AVG(pris) AS cyfartalog, MAX(pris) AS uchaf, MIN(pris) AS isaf FROM nwyddau GROUP BY bwyd
SELECT bwyd, AVG(pris) AS cyfartalog, MIN(pris) AS isaf, MAX(pris) AS uchaf FROM nwyddau GROUP BY bwyd
SELECT Derbynebau.rhif_derbynneb FROM Derbynebau JOIN Eitemau ON Derbynebau.rhif_derbynneb = Eitemau.derbynneb JOIN Nwyddau ON Eitemau.eitem = Nwyddau.id WHERE Nwyddau.bwyd = 'Cacen' AND Nwyddau.bwyd = 'Cwci'
SELECT Derbynebau.rhif_derbynneb FROM Derbynebau JOIN Eitemau ON Derbynebau.rhif_derbynneb = Eitemau.derbynneb JOIN Nwyddau ON Eitemau.eitem = Nwyddau.id WHERE Nwyddau.bwyd = 'cacennau' AND Nwyddau.bwyd = 'chwcis'
SELECT Derbynebau.rhif_derbynneb FROM Derbynebau JOIN Cwsmeriaid ON Derbynebau.id_cwsmer = Cwsmeriaid.id WHERE Cwsmeriaid.cyfenw = 'LOGAN'
SELECT T1.rhif_derbynneb FROM derbynebau AS T1 INNER JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id INNER JOIN eitemau AS T3 ON T1.rhif_derbynneb = T3.derbynneb INNER JOIN nwyddau AS T4 ON T3.eitem = T4.id WHERE T2.cyfenw = 'Logan' AND T4.bwyd = 'croissant'
SELECT Rhif_derbynneb, Dyddiad FROM Derbynebau WHERE id_cwsmer IN (SELECT id_cwsmer FROM Eitemau WHERE Eitem = (SELECT id FROM Nwyddau ORDER BY Blas ASC LIMIT 1))
SELECT Derbynebau.rhif_derbynneb, Derbynebau.dyddiad FROM Derbynebau JOIN Eitemau ON Derbynebau.rhif_derbynneb = Eitemau.derbynneb ORDER BY Eitemau.trefnol ASC LIMIT 1
SELECT T1.eitem FROM eitemau AS T1 GROUP BY T1.eitem ORDER BY COUNT(T1.eitem) ASC LIMIT 1
SELECT T1.bwyd FROM nwyddau AS T1 JOIN eitemau AS T2 ON T1.id = T2.eitem GROUP BY T1.bwyd ORDER BY COUNT(T2.eitem) ASC LIMIT 1
SELECT bwyd, COUNT(id) FROM nwyddau GROUP BY bwyd
SELECT bwyd, COUNT(id) FROM nwyddau GROUP BY bwyd
SELECT bwyd, AVG(pris) FROM nwyddau GROUP BY bwyd
SELECT bwyd, AVG(pris) FROM nwyddau GROUP BY bwyd
SELECT id FROM nwyddau WHERE blas = 'Bricyllen' AND pris > 5
SELECT id FROM nwyddau WHERE blas = 'Bricyllen' AND pris < 5
SELECT blas FROM nwyddau WHERE bwyd = 'cacennau' AND pris > 10
SELECT DISTINCT blas FROM nwyddau WHERE bwyd = 'cacennau' AND pris > 10
SELECT DISTINCT T1.id, T1.pris FROM nwyddau AS T1 WHERE T1.pris < (SELECT AVG(pris) FROM nwyddau)
SELECT id, pris FROM nwyddau WHERE pris < (SELECT AVG(pris) FROM nwyddau)
SELECT DISTINCT T.id FROM nwyddau AS T, nwyddau AS N WHERE T.pris > N.pris AND N.blas = 'Tarten'
SELECT DISTINCT T1.id FROM nwyddau AS T1 WHERE T1.pris < (SELECT T2.pris FROM nwyddau AS T2 WHERE T2.bwyd = 'Tarten')
SELECT DISTINCT Derbynebau.rhif_derbynneb FROM Derbynebau JOIN Eitemau ON Derbynebau.rhif_derbynneb = Eitemau.derbynneb JOIN Nwyddau ON Eitemau.eitem = Nwyddau.id WHERE Nwyddau.pris > 13
SELECT DISTINCT Derbynebau.rhif_derbynneb FROM Derbynebau JOIN Cwsmeriaid ON Derbynebau.id_cwsmer = Cwsmeriaid.id JOIN Eitemau ON Derbynebau.rhif_derbynneb = Eitemau.derbynneb JOIN Nwyddau ON Eitemau.eitem = Nwyddau.id WHERE Nwyddau.pris > 13
SELECT T1.dyddiad FROM derbynebau AS T1 INNER JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.derbynneb INNER JOIN nwyddau AS T3 ON T2.eitem = T3.id WHERE T3.pris > 15
SELECT T1.dyddiad FROM derbynebau AS T1 INNER JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.derbynneb INNER JOIN nwyddau AS T3 ON T2.eitem = T3.id WHERE T3.pris > 15
SELECT id FROM nwyddau WHERE id LIKE '%APP%'
SELECT id FROM nwyddau WHERE id LIKE '%APP%'
SELECT bwyd, pris FROM nwyddau WHERE id = '70'
SELECT id, pris FROM nwyddau WHERE id = '70'
SELECT cyfenw FROM cwsmeriaid ORDER BY id ASC
SELECT T1.cyfenw FROM cwsmeriaid AS T1 ORDER BY T1.cyfenw
SELECT id FROM nwyddau ORDER BY id
SELECT DISTINCT id FROM nwyddau
SELECT * FROM derbynebau WHERE id_cwsmer = 12 OR nwyddau.blas = 'Afal' AND nwyddau.bwyd = 'Pastai'
SELECT DISTINCT Derbynebau.rhif_derbynneb FROM Derbynebau INNER JOIN Cwsmeriaid ON Derbynebau.id_cwsmer = Cwsmeriaid.id INNER JOIN Eitemau ON Derbynebau.rhif_derbynneb = Eitemau.derbynneb INNER JOIN Nwyddau ON Eitemau.eitem = Nwyddau.id WHERE Nwyddau.blas = 'Afal' OR Cwsmeriaid.id = 12
SELECT Derbynebau.dyddiad FROM Derbynebau ORDER BY Derbynebau.dyddiad DESC LIMIT 1
SELECT rhif_derbynneb, dyddiad FROM derbynebau ORDER BY dyddiad DESC LIMIT 1
SELECT * FROM derbynebau WHERE dyddiad = (SELECT MIN(dyddiad) FROM derbynebau) OR id_cwsmer IN (SELECT id_cwsmer FROM derbynebau INNER JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb INNER JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE pris > 10)
SELECT DISTINCT Derbynebau.rhif_derbynneb FROM Derbynebau JOIN Eitemau ON Derbynebau.rhif_derbynneb = Eitemau.derbynneb JOIN Nwyddau ON Eitemau.eitem = Nwyddau.id WHERE Nwyddau.pris > 10 OR Derbynebau.dyddiad = (SELECT MIN(dyddiad) FROM Derbynebau)
SELECT T1.id FROM nwyddau AS T1 WHERE T1.blas = 'Cwci' AND T1.pris BETWEEN 3 AND 7 OR T1.blas = 'Cacen' AND T1.pris BETWEEN 3 AND 7
SELECT T1.id FROM nwyddau AS T1 WHERE T1.bwyd = 'cacennau' AND T1.pris BETWEEN 3 AND 7 OR T1.bwyd = 'cwcis' AND T1.pris BETWEEN 3 AND 7
SELECT T1.enw_cyntaf, T1.cyfenw FROM cwsmeriaid AS T1 INNER JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer ORDER BY T2.dyddiad ASC LIMIT 1
SELECT T1.cyfenw FROM cwsmeriaid AS T1 INNER JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer ORDER BY T2.dyddiad ASC LIMIT 1
SELECT AVG(N.pris) FROM nwyddau AS N WHERE N.blas = 'Mwyaren Ddu' OR N.blas = 'Llusen'
SELECT AVG(pris) FROM nwyddau WHERE blas = 'Mwyaren Ddu' OR blas = 'Llusen'
SELECT MAX(pris) FROM nwyddau WHERE blas = 'Caws'
SELECT bwyd FROM nwyddau WHERE blas = 'Caws' LIMIT 1
SELECT blas, MAX(pris), MIN(pris), AVG(pris) FROM nwyddau GROUP BY blas ORDER BY blas
SELECT blas, MAX(pris) AS pwysaf, MIN(pris) AS leiaf, AVG(pris) AS cyfartalog FROM nwyddau GROUP BY blas ORDER BY blas
SELECT MIN(pris), MAX(pris) FROM nwyddau GROUP BY bwyd
SELECT min(pris), max(pris) FROM nwyddau ORDER BY bwyd
SELECT dyddiad FROM derbynebau GROUP BY dyddiad ORDER BY COUNT(*) DESC LIMIT 3
SELECT Dyddiad FROM Derbynebau GROUP BY Dyddiad ORDER BY COUNT(*) DESC LIMIT 3
SELECT T1.cyfenw, COUNT(T2.rhif_derbynneb) FROM cwsmeriaid AS T1 INNER JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer GROUP BY T1.cyfenw ORDER BY COUNT(T2.rhif_derbynneb) DESC LIMIT 1
SELECT T1.id, COUNT(T2.rhif_derbynneb) FROM cwsmeriaid AS T1 INNER JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer GROUP BY T1.id ORDER BY COUNT(T2.rhif_derbynneb) DESC LIMIT 1
SELECT dyddiad, COUNT(DISTINCT id_cwsmer) FROM derbynebau GROUP BY dyddiad
SELECT COUNT(T1.id_cwsmer) FROM derbynebau AS T1 GROUP BY T1.dyddiad
SELECT T1.enw_cyntaf, T1.cyfenw FROM cwsmeriaid AS T1 INNER JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer INNER JOIN eitemau AS T3 ON T2.rhif_derbynneb = T3.derbynneb INNER JOIN nwyddau AS T4 ON T3.eitem = T4.id WHERE T4.blas = 'Afal' AND T4.bwyd = 'Tarten'
SELECT T1.cyfenw FROM cwsmeriaid AS T1 INNER JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer INNER JOIN eitemau AS T3 ON T2.rhif_derbynneb = T3.derbynneb INNER JOIN nwyddau AS T4 ON T3.eitem = T4.id WHERE T4.blas = 'Afal'
SELECT T1.id FROM nwyddau AS T1, nwyddau AS T2 WHERE T1.bwyd = 'Cwcis' AND T2.bwyd = 'Croissant' AND T1.pris < T2.pris
SELECT T1.id FROM cwsmeriaid AS T1, nwyddau AS T2 WHERE T1.id = T3.id_cwsmer AND T3.rhif_derbynneb = T4.derbynneb AND T4.eitem = T2.id AND T2.bwyd = 'croissant' AND T1.id > (SELECT MAX(pris) FROM nwyddau WHERE bwyd = 'croissant')
SELECT T1.id FROM nwyddau AS T1 INNER JOIN derbynebau AS T2 ON T1.id = T2.eitem INNER JOIN cwsmeriaid AS T3 ON T2.id_cwsmer = T3.id WHERE T1.bwyd = 'cacennau' AND T1.pris >= (SELECT AVG(pris) FROM nwyddau WHERE blas = 'Tarten')
SELECT T.id FROM nwyddau AS T WHERE T.blas = 'cacennau' AND T.pris <= (SELECT AVG(pris) FROM nwyddau WHERE blas = 'Tarten')
SELECT id FROM nwyddau WHERE pris > (SELECT AVG(pris) FROM nwyddau) * 2
SELECT id FROM nwyddau WHERE pris > (SELECT AVG(pris) * 2 FROM nwyddau)
SELECT id, blas, bwyd FROM nwyddau ORDER BY pris
SELECT id, blas, bwyd FROM nwyddau ORDER BY pris
SELECT T1.id, T1.blas FROM nwyddau AS T1 WHERE T1.bwyd = 'cacennau' ORDER BY T1.blas
SELECT T1.id, T1.blas FROM nwyddau AS T1 WHERE T1.bwyd = 'cacennau' ORDER BY T1.blas
SELECT T1.eitem FROM eitemau AS T1 INNER JOIN nwyddau AS T2 ON T1.eitem = T2.id WHERE T2.blas = 'Siocled' AND T1.derbynneb NOT IN (SELECT rhif_derbynneb FROM derbynebau GROUP BY rhif_derbynneb HAVING COUNT(*) > 10)
SELECT T1.eitem FROM eitemau AS T1 INNER JOIN derbynebau AS T2 ON T1.derbynneb = T2.rhif_derbynneb GROUP BY T1.eitem ORDER BY COUNT(T1.eitem) DESC LIMIT 10
SELECT DISTINCT T1.blas FROM nwyddau AS T1 WHERE T1.bwyd = 'Cacen' AND T1.id NOT IN (SELECT T2.eitem FROM eitemau AS T2 WHERE T2.eitem IN (SELECT T3.id FROM nwyddau AS T3 WHERE T3.bwyd = 'Tarten'))
SELECT T.blas FROM nwyddau AS T WHERE T.bwyd = 'cacennau' AND T.id NOT IN (SELECT E.eitem FROM eitemau AS E WHERE E.derbynneb IN (SELECT D.rhif_derbynneb FROM derbynebau AS D WHERE D.id_cwsmer IN (SELECT C.id FROM cwsmeriaid AS C WHERE C.cyfenw = 'Tarten')))
SELECT bwyd FROM nwyddau ORDER BY pris DESC LIMIT 3
SELECT T1.eitem FROM eitemau AS T1 GROUP BY T1.eitem ORDER BY COUNT(T1.eitem) DESC LIMIT 3
SELECT T1.id FROM cwsmeriaid AS T1 INNER JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer INNER JOIN eitemau AS T3 ON T2.rhif_derbynneb = T3.derbynneb INNER JOIN nwyddau AS T4 ON T3.eitem = T4.id GROUP BY T1.id HAVING SUM(T4.pris) > 150
SELECT T1.id FROM cwsmeriaid AS T1 INNER JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer INNER JOIN nwyddau AS T3 ON T2.derbynneb = T3.id GROUP BY T1.id HAVING SUM(T3.pris) > 150
SELECT T1.id FROM cwsmeriaid AS T1 INNER JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer INNER JOIN eitemau AS T3 ON T2.rhif_derbynneb = T3.derbynneb INNER JOIN nwyddau AS T4 ON T3.eitem = T4.id GROUP BY T1.id HAVING AVG(T4.pris) > 5
SELECT T1.id FROM cwsmeriaid AS T1 INNER JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer INNER JOIN eitemau AS T3 ON T2.rhif_derbynneb = T3.derbynneb INNER JOIN nwyddau AS T4 ON T3.eitem = T4.id GROUP BY T1.id HAVING AVG(T4.pris) > 5
SELECT Dyddiad FROM Derbynebau WHERE id_cwsmer IN (SELECT id FROM Cwsmeriaid WHERE cyfenw = 'becws') AND Pris > 100
SELECT DISTINCT Derbynebau.dyddiad FROM Derbynebau JOIN Eitemau ON Derbynebau.rhif_derbynneb = Eitemau.derbynneb JOIN Nwyddau ON Eitemau.eitem = Nwyddau.id WHERE Nwyddau.pris > 100
SELECT COUNT(id_gyrrwr) FROM gyrrwyr
SELECT COUNT(id_gyrrwr) FROM gyrwr
SELECT COUNT(T1.id_gyrrwr) FROM gyrwr AS T1 WHERE T1.pwyntiau > '150' GROUP BY T1.gwneuthuriad
SELECT gwneuthuriad, COUNT(id_gyrrwr) FROM gyrwr GROUP BY gwneuthuriad HAVING SUM(CAST(SUBSTR(pwyntiau, 1, LENGTH(pwyntiau) - 1) AS INTEGER)) > 150
SELECT avg(T1.oedran) FROM gyrwr AS T1 GROUP BY T1.gwneuthuriad
SELECT AVG(T1.oedran), T1.gwneuthuriad FROM gyrwr AS T1 GROUP BY T1.gwneuthuriad
SELECT AVG(lapiau) FROM gyrrwyr WHERE oedran < 20
SELECT AVG(lapiau) FROM gyrwr WHERE oedran < 20
SELECT T1.rheolwr, T1.noddwr FROM tim AS T1 ORDER BY T1.perchennog_car
SELECT tim, rheolwr, noddwr FROM tim ORDER BY perchennog_car
SELECT gwneuthuriad FROM tim GROUP BY gwneuthuriad HAVING COUNT(id_tim) > 1
SELECT gwneuthuriad FROM tim GROUP BY gwneuthuriad HAVING COUNT(id_tim) > 1
SELECT DISTINCT gwneuthuriad FROM tim WHERE perchennog_car = "Buddy Arrington"
SELECT T.gwneuthuriad FROM tim AS T WHERE T.perchennog_car = "Buddy Arrington"
SELECT MAX(Pwyntiau), MIN(Pwyntiau) FROM gyrwr
SELECT MAX(pwyntiau), MIN(pwyntiau) FROM gyrwr
SELECT COUNT(id_gyrrwr) FROM gyrrwyr WHERE pwyntiau < '150'
SELECT COUNT(*) FROM gyrwr WHERE pwyntiau < '150'
SELECT gyrwr FROM gyrwr ORDER BY oedran ASC
SELECT gyrwr FROM gyrwr ORDER BY oedran ASC
SELECT gyrwr FROM gyrwr ORDER BY pwyntiau DESC
SELECT gyrwr FROM gyrwr ORDER BY pwyntiau DESC
SELECT gyrwr, gwlad FROM gyrwr
SELECT gyrwr, gwlad FROM gyrrwr
SELECT max(T1.pwyntiau) FROM gyrwr AS T1 INNER JOIN gwlad AS T2 ON T1.gwlad = T2.id_gwlad WHERE T2.prifddinas = 'Dulyn'
SELECT MAX(Pwyntiau) FROM Gyrwr WHERE Gwlad = (SELECT id_gwlad FROM Gwlad WHERE Prifddinas = "Dulyn")
SELECT AVG(oedran) FROM gyrwr WHERE gwlad IN (SELECT id_gwlad FROM gwlad WHERE iaith_frodorol_swyddogol = 'Saesneg')
SELECT AVG(oedran) FROM gyrwr WHERE gwlad IN (SELECT id_gwlad FROM gwlad WHERE iaith_frodorol_swyddogol = 'Saesneg')
SELECT DISTINCT Gwlad FROM gyrwr WHERE pwyntiau > '150'
SELECT DISTINCT gwlad FROM gyrwr WHERE pwyntiau > '150'
SELECT T1.prifddinas FROM gwlad AS T1 INNER JOIN gyrrwr AS T2 ON T1.id_gwlad = T2.gwlad ORDER BY T2.pwyntiau DESC LIMIT 1
SELECT T1.prifddinas FROM gwlad AS T1 INNER JOIN gyrrwr AS T2 ON T1.id_gwlad = T2.gwlad ORDER BY T2.pwyntiau DESC LIMIT 1
SELECT gwneuthuriad, COUNT(id_gyrrwr) FROM gyrwr GROUP BY gwneuthuriad
SELECT gwneuthuriad, COUNT(id_gyrrwr) FROM gyrwr GROUP BY gwneuthuriad
SELECT gwneuthuriad FROM gyrwr GROUP BY gwneuthuriad ORDER BY COUNT(id_gyrrwr) DESC LIMIT 1
SELECT gwneuthuriad FROM gyrwr GROUP BY gwneuthuriad ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT gwneuthuriad FROM gyrwr WHERE id_gyrrwr IN (SELECT id_gyrrwr FROM gyrwr_tim GROUP BY id_gyrrwr HAVING COUNT(*) >= 3)
SELECT gwneuthuriad FROM gyrwr GROUP BY gwneuthuriad HAVING COUNT(id_gyrrwr) >= 3
SELECT tim FROM tim WHERE id_tim NOT IN (SELECT id_tim FROM gyrwr_tim)
SELECT T1.tim FROM tim AS T1 WHERE T1.id_tim NOT IN ( SELECT id_tim FROM gyrwr_tim )
SELECT DISTINCT Gwlad FROM gyrwr WHERE gwneuthuriad = 'Dodge' INTERSECT SELECT DISTINCT Gwlad FROM gyrwr WHERE gwneuthuriad = 'Chevrolet'
SELECT DISTINCT Gwlad FROM gyrwr WHERE gwneuthuriad = 'Dodge' INTERSECT SELECT DISTINCT Gwlad FROM gyrwr WHERE gwneuthuriad = 'Chevrolet'
SELECT sum(pwyntiau), avg(pwyntiau) FROM gyrrwyr
SELECT SUM(pwyntiau), AVG(pwyntiau) FROM gyrwr
SELECT Gwlad FROM gwlad WHERE id_gwlad NOT IN (SELECT gwlad FROM gyrrwyr)
SELECT Gwlad FROM gyrwr GROUP BY Gwlad HAVING COUNT(*) = 0
SELECT T.rheolwr, T.noddwr FROM Tim AS T JOIN Gyrwr_tim AS GT ON T.id_tim = GT.id_tim GROUP BY T.id_tim ORDER BY COUNT(GT.id_gyrrwr) DESC LIMIT 1
SELECT T.rheolwr, T.noddwr FROM Tim AS T JOIN Gyrwr_tim AS GT ON T.id_tim = GT.id_tim GROUP BY T.id_tim ORDER BY COUNT(GT.id_gyrrwr) DESC LIMIT 1
SELECT T.rheolwr, T.perchennog_car FROM Tim AS T JOIN Gyrwr_Tim AS GT ON T.id_tim = GT.id_tim GROUP BY T.id_tim HAVING COUNT(GT.id_gyrrwr) >= 2
SELECT T.rheolwr, T.perchennog_car FROM tim AS T JOIN gyrrwr_tim AS GT ON T.id_tim = GT.id_tim GROUP BY T.id_tim HAVING COUNT(GT.id_gyrrwr) >= 2
SELECT count(*) FROM sefydliad
SELECT COUNT(*) FROM sefydliad
SELECT enw FROM sefydliad ORDER BY id_sefydliad ASC
SELECT enw FROM sefydliad ORDER BY enw
SELECT enw FROM sefydliad ORDER BY sefydlwyd ASC
SELECT enw FROM sefydliad ORDER BY sefydlwyd
SELECT DISTINCT dinas, talaith FROM sefydliad
SELECT DISTINCT dinas, talaith FROM sefydliad
SELECT MAX(cofrestriad), MIN(cofrestriad) FROM sefydliad
SELECT MIN(cofrestriad), MAX(cofrestriad) FROM sefydliad
SELECT cysylltiad FROM sefydliad WHERE dinas != 'Vancouver'
SELECT cysylltiad FROM sefydliad WHERE dinas != 'Vancouver'
SELECT stadiwm FROM sefydliad ORDER BY capaciti DESC
SELECT stadiwm FROM sefydliad ORDER BY capaciti DESC
SELECT stadiwm FROM sefydliad ORDER BY cofrestriad DESC LIMIT 1
SELECT stadiwm FROM sefydliad ORDER BY cofrestriad DESC LIMIT 1
SELECT enw, llysenw FROM sefydliad JOIN pencampwriaeth ON sefydliad.id_sefydliad = pencampwriaeth.id_sefydliad
SELECT T1.enw, T2.llysenw FROM sefydliad AS T1 INNER JOIN pencampwriaeth AS T2 ON T1.id_sefydliad = T2.id_sefydliad
SELECT T1.llysenw FROM pencampwriaeth AS T1 INNER JOIN sefydliad AS T2 ON T1.id_sefydliad = T2.id_sefydliad ORDER BY T2.cofrestriad ASC LIMIT 1
SELECT Llysenw FROM pencampwriaeth ORDER BY id_sefydliad ASC LIMIT 1
SELECT T1.enw FROM sefydliad AS T1 INNER JOIN pencampwriaeth AS T2 ON T1.id_sefydliad = T2.id_sefydliad ORDER BY T2.nifer_pencampwriaethau DESC
SELECT T1.enw FROM sefydliad AS T1 INNER JOIN pencampwriaeth AS T2 ON T1.id_sefydliad = T2.id_sefydliad ORDER BY T2.nifer_pencampwriaethau DESC
SELECT DISTINCT T1.enw FROM sefydliad AS T1 INNER JOIN pencampwriaeth AS T2 ON T1.id_sefydliad = T2.id_sefydliad
SELECT enw FROM sefydliad WHERE id_sefydliad IN (SELECT id_sefydliad FROM pencampwriaeth WHERE nifer_pencampwriaethau >= 1)
SELECT SUM(nifer_pencampwriaethau) FROM pencampwriaeth WHERE id_sefydliad IN (SELECT id_sefydliad FROM sefydliad WHERE cysylltiad = 'Cyhoeddus')
SELECT SUM(nifer_pencampwriaethau) FROM pencampwriaeth WHERE id_sefydliad IN (SELECT id_sefydliad FROM sefydliad WHERE cysylltiad = 'Cyhoeddus')
SELECT cysylltiad, COUNT(id_sefydliad) FROM sefydliad GROUP BY cysylltiad
SELECT cysylltiad, COUNT(id_sefydliad) FROM sefydliad GROUP BY cysylltiad
SELECT cysylltiad FROM sefydliad GROUP BY cysylltiad ORDER BY COUNT(*) DESC LIMIT 1
SELECT cysylltiad FROM sefydliad GROUP BY cysylltiad ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(DISTINCT sefydlwyd) FROM sefydliad WHERE sefydlwyd IN (SELECT sefydlwyd FROM sefydliad GROUP BY sefydlwyd HAVING COUNT(*) > 1)
SELECT sefydlwyd, COUNT(id_sefydliad) FROM sefydliad GROUP BY sefydlwyd HAVING COUNT(id_sefydliad) > 1
SELECT Llysenw FROM pencampwriaeth ORDER BY sefydliad.capasiti DESC
SELECT Llysenw FROM pencampwriaeth ORDER BY sefydliad.capasiti DESC
SELECT SUM(cofrestriad) FROM sefydliad WHERE dinas = 'Vancouver' OR dinas = 'Calgary'
SELECT cofrestriad FROM sefydliad WHERE dinas = 'Vancouver' OR dinas = 'Calgary'
SELECT DISTINCT talaith FROM sefydliad WHERE sefydlwyd < 1920 OR sefydlwyd > 1950
SELECT DISTINCT talaith FROM sefydliad WHERE sefydlwyd < 1920 OR sefydlwyd > 1950
SELECT COUNT(DISTINCT talaith) FROM sefydliad
SELECT COUNT(DISTINCT talaith) FROM sefydliad
SELECT * FROM warysau
SELECT * FROM warysau
SELECT DISTINCT T1.cynnwys FROM bocsys AS T1 INNER JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = 'Efrog Newydd'
SELECT DISTINCT cynnwys FROM bocsys WHERE warws IN (SELECT cod FROM warysau WHERE lleoliad = 'Efrog Newydd')
SELECT cynnwys FROM bocsys WHERE gwerth > 150
SELECT cynnwys FROM bocsys WHERE gwerth > 150
SELECT T1.cod, AVG(T2.gwerth) FROM warysau AS T1 INNER JOIN bocsys AS T2 ON T1.cod = T2.warws GROUP BY T1.cod
SELECT T1.warws, AVG(T1.gwerth) FROM bocsys AS T1 GROUP BY T1.warws
SELECT AVG(Gwerth), SUM(Gwerth) FROM bocsys
SELECT AVG(Gwerth), SUM(Gwerth) FROM bocsys
SELECT AVG(capasiti), SUM(capasiti) FROM warysau
SELECT AVG(capasiti), SUM(capasiti) FROM warysau
SELECT cynnwys, AVG(gwerth), MAX(gwerth) FROM bocsys GROUP BY cynnwys
SELECT cynnwys, AVG(gwerth), MAX(gwerth) FROM bocsys GROUP BY cynnwys
SELECT cynnwys FROM bocsys GROUP BY cynnwys ORDER BY SUM(gwerth) DESC LIMIT 1
SELECT cynnwys FROM bocsys ORDER BY gwerth DESC LIMIT 1
SELECT AVG(gwerth) FROM bocsys
SELECT AVG(gwerth) FROM bocsys
SELECT DISTINCT cynnwys FROM bocsys
SELECT DISTINCT cynnwys FROM bocsys
SELECT COUNT(DISTINCT cynnwys) FROM bocsys
SELECT COUNT(DISTINCT cynnwys) FROM bocsys
SELECT DISTINCT lleoliad FROM warysau
SELECT DISTINCT lleoliad FROM warysau
SELECT T1.cod FROM bocsys AS T1 INNER JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = 'Chicago' OR T2.lleoliad = 'Efrog Newydd'
SELECT T1.cod FROM bocsys AS T1 INNER JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = 'Chicago' OR T2.lleoliad = 'Efrog Newydd'
SELECT sum(T1.gwerth) FROM bocsys AS T1 INNER JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = 'Chicago' OR T2.lleoliad = 'Efrog Newydd'
SELECT SUM(T1.gwerth) FROM bocsys AS T1 INNER JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = 'Chicago' OR T2.lleoliad = 'Efrog Newydd'
SELECT T1.cynnwys FROM bocsys AS T1 INNER JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = 'Chicago' OR T2.lleoliad = 'Efrog Newydd'
SELECT Cynnwys FROM bocsys WHERE warws IN (SELECT cod FROM warysau WHERE lleoliad = 'Chicago' UNION SELECT cod FROM warysau WHERE lleoliad = 'Efrog Newydd')
SELECT DISTINCT cynnwys FROM bocsys WHERE warws NOT IN (SELECT cod FROM warysau WHERE lleoliad = 'Efrog Newydd')
SELECT DISTINCT Cynnwys FROM bocsys WHERE warws IN (SELECT cod FROM warysau WHERE lleoliad = 'Efrog Newydd')
SELECT T1.lleoliad FROM warysau AS T1 INNER JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T2.cynnwys = 'Cerrig' AND T2.cynnwys NOT LIKE '%Siswrn%'
SELECT DISTINCT warysau.lleoliad FROM warysau JOIN bocsys ON warysau.cod = bocsys.warws WHERE bocsys.cynnwys = 'Cerrig' AND bocsys.cynnwys NOT LIKE '%Siswrn%'
SELECT DISTINCT T1.lleoliad FROM warysau AS T1 INNER JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T2.cynnwys = 'Cerrig' OR T2.cynnwys = 'Siswrn'
SELECT DISTINCT T1.lleoliad FROM warysau AS T1 INNER JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T2.cynnwys LIKE 'Cerrig%' OR T2.cynnwys LIKE 'Siswrn%'
SELECT T1.lleoliad FROM warysau AS T1 INNER JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T2.cynnwys = 'Cerrig' OR T2.cynnwys = 'Siswrn'
SELECT DISTINCT warysau.lleoliad FROM warysau JOIN bocsys ON warysau.cod = bocsys.warws WHERE bocsys.cynnwys = 'Cerrig' AND bocsys.cynnwys = 'Siswrn'
SELECT cod, cynnywys FROM bocsys ORDER BY gwerth
SELECT cod, cynnwys FROM bocsys ORDER BY gwerth
SELECT bocsys.cod, bocsys.cynnwys FROM bocsys ORDER BY bocsys.gwerth ASC LIMIT 1
SELECT cod, cynnywys FROM bocsys ORDER BY gwerth ASC LIMIT 1
SELECT DISTINCT cynnwys FROM bocsys WHERE gwerth > (SELECT AVG(gwerth) FROM bocsys)
SELECT DISTINCT cynnwys FROM bocsys WHERE gwerth > (SELECT AVG(gwerth) FROM bocsys)
SELECT DISTINCT cynnwys FROM bocsys ORDER BY cynnwys
SELECT cynnwys FROM bocsys ORDER BY gwerth DESC
SELECT cod FROM bocsys WHERE gwerth > (SELECT gwerth FROM bocsys WHERE cynnwys = 'Cerrig')
SELECT DISTINCT T1.cod FROM bocsys AS T1 WHERE T1.gwerth > (SELECT MAX(gwerth) FROM bocsys WHERE cynnwys = 'Cerrig')
SELECT cod, cynnwys FROM bocsys WHERE gwerth > (SELECT MAX(gwerth) FROM bocsys WHERE cynnwys = 'Siswrn')
SELECT T1.cod, T1.cynnwys FROM bocsys AS T1 WHERE T1.gwerth > (SELECT MAX(gwerth) FROM bocsys WHERE cynnwys = 'Siswrn')
SELECT SUM(T1.gwerth) FROM bocsys AS T1 INNER JOIN warysau AS T2 ON T1.warws = T2.cod ORDER BY T2.capasiti DESC LIMIT 1
SELECT SUM(T1.gwerth) FROM bocsys AS T1 INNER JOIN warysau AS T2 ON T1.warws = T2.cod ORDER BY T2.capasiti DESC LIMIT 1
SELECT T1.cod FROM warysau AS T1 INNER JOIN bocsys AS T2 ON T1.cod = T2.warws GROUP BY T1.cod HAVING AVG(T2.gwerth) > 150
SELECT AVG(T1.gwerth) FROM bocsys AS T1 GROUP BY T1.warws HAVING AVG(T1.gwerth) > 150
SELECT cynnwys, SUM(gwerth), SUM(warws) FROM bocsys GROUP BY cynnwys
SELECT cynnwys, SUM(gwerth), SUM(warws) FROM bocsys GROUP BY cynnwys
SELECT lleoliad, SUM(capasiti), AVG(capasiti), MAX(capasiti) FROM warysau GROUP BY lleoliad
SELECT lleoliad, SUM(capasiti), AVG(capasiti), MAX(capasiti) FROM warysau GROUP BY lleoliad
SELECT SUM(capasiti) FROM warysau
SELECT SUM(capasiti) FROM warysau
SELECT min(Gwerth) FROM bocsys GROUP BY warws
SELECT T1.gwerth FROM bocsys AS T1 INNER JOIN warysau AS T2 ON T1.warws = T2.cod ORDER BY T1.gwerth ASC LIMIT 1
SELECT T1.lleoliad, COUNT(T2.cod) FROM warysau AS T1 INNER JOIN bocsys AS T2 ON T1.cod = T2.warws GROUP BY T1.lleoliad
SELECT COUNT(T1.cod) FROM bocsys AS T1 GROUP BY T1.warws
SELECT COUNT(DISTINCT T1.lleoliad) FROM warysau AS T1 INNER JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T2.cynnwys = 'Cerrig'
SELECT COUNT(DISTINCT T1.cod) FROM warysau AS T1 INNER JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T2.cynnwys = 'Cerrig'
SELECT bocsys.cynnwys, warysau.lleoliad FROM bocsys INNER JOIN warysau ON bocsys.warws = warysau.cod
SELECT bocsys.cod, warysau.lleoliad FROM bocsys INNER JOIN warysau ON bocsys.warws = warysau.cod
SELECT T1.cynnwys FROM bocsys AS T1 INNER JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = 'Chicago'
SELECT T1.cod FROM bocsys AS T1 INNER JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = 'Chicago'
SELECT T1.lleoliad, COUNT(T2.cod) FROM warysau AS T1 INNER JOIN bocsys AS T2 ON T1.cod = T2.warws GROUP BY T1.lleoliad
SELECT T1.capasiti FROM warysau AS T1 INNER JOIN bocsys AS T2 ON T1.cod = T2.warws GROUP BY T1.cod
SELECT COUNT(DISTINCT cynnwys) FROM bocsys
SELECT COUNT(DISTINCT cynnwys) FROM bocsys
SELECT cod FROM warysau WHERE capaciti < (SELECT warws FROM bocsys)
SELECT T1.cod FROM warysau AS T1 INNER JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T2.warws IN (SELECT cod FROM warysau) AND T2.warws IS NOT NULL AND T2.gwerth > T1.capasiti
SELECT SUM(Gwerth) FROM bocsys WHERE warws NOT IN (SELECT cod FROM warysau WHERE lleoliad = 'Chicago')
SELECT SUM(T1.gwerth) FROM bocsys AS T1 INNER JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad != 'Chicago'
SELECT enw_prifysgol, dinas, talaith FROM prifysgol ORDER BY enw_prifysgol
SELECT enw_prifysgol, dinas, talaith FROM prifysgol ORDER BY enw_prifysgol
SELECT COUNT(T1.id_prifysgol) FROM prifysgol AS T1 WHERE T1.talaith = 'Illinois' OR T1.talaith = 'Ohio'
SELECT SUM(cofrestriad) FROM prifysgol WHERE talaith = 'Illinois' OR talaith = 'Ohio'
SELECT MIN(cofrestriad), AVG(cofrestriad), MAX(cofrestriad) FROM prifysgol
SELECT MIN(cofrestriad), AVG(cofrestriad), MAX(cofrestriad) FROM prifysgol
SELECT T1.enw_tim FROM prifysgol AS T1 WHERE T1.cofrestriad > (SELECT AVG(cofrestriad) FROM prifysgol)
SELECT enw_tim FROM prifysgol WHERE cofrestriad > (SELECT AVG(cofrestriad) FROM prifysgol)
SELECT cynhadledd_gartref FROM prifysgol
SELECT DISTINCT cynhadledd_gartref FROM prifysgol
SELECT cynhadledd_gartref, COUNT(id_prifysgol) FROM prifysgol GROUP BY cynhadledd_gartref
SELECT cynhadledd_gartref, COUNT(id_prifysgol) FROM prifysgol GROUP BY cynhadledd_gartref
SELECT talaith FROM prifysgol GROUP BY talaith ORDER BY COUNT(id_prifysgol) DESC LIMIT 1
SELECT talaith FROM prifysgol GROUP BY talaith ORDER BY COUNT(id_prifysgol) DESC LIMIT 1
SELECT cynhadledd_gartref FROM prifysgol WHERE cofrestriad > 2000
SELECT cynhadledd_gartref FROM prifysgol WHERE cofrestriad > 2000
SELECT cynhadledd_gartref FROM prifysgol ORDER BY cofrestriad ASC LIMIT 1
SELECT cynhadledd_gartref FROM prifysgol ORDER BY cofrestriad ASC LIMIT 1
SELECT enw_prif_bwnc, cod_prif_bwnc FROM prif_bwnc ORDER BY cod_prif_bwnc
SELECT enw_prif_bwnc, cod_prif_bwnc FROM prif_bwnc ORDER BY cod_prif_bwnc
SELECT T1.enw_prif_bwnc, T2.safle FROM prif_bwnc AS T1 INNER JOIN safle_prif_bwnc AS T3 ON T1.id_prif_bwnc = T3.id_prif_bwnc INNER JOIN prifysgol AS T4 ON T3.id_prifysgol = T4.id_prifysgol WHERE T4.enw_prifysgol = 'Augustana College'
SELECT T1.safle, T3.enw_prif_bwnc FROM safle_prif_bwnc AS T1 INNER JOIN prifysgol AS T2 ON T1.id_prifysgol = T2.id_prifysgol INNER JOIN prif_bwnc AS T3 ON T1.id_prif_bwnc = T3.id_prif_bwnc WHERE T2.enw_prifysgol = 'Augustana College'
SELECT T1.enw_prifysgol, T1.dinas, T1.talaith FROM prifysgol AS T1 INNER JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol INNER JOIN prif_bwnc AS T3 ON T2.id_prif_bwnc = T3.id_prif_bwnc WHERE T3.enw_prif_bwnc = 'Cyfrifeg' AND T2.safle = 1
SELECT T1.enw_prifysgol, T1.dinas, T1.talaith FROM prifysgol AS T1 INNER JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol INNER JOIN prif_bwnc AS T3 ON T2.id_prif_bwnc = T3.id_prif_bwnc WHERE T3.enw_prif_bwnc = 'Cyfrifeg' AND T2.safle = 1
SELECT T1.enw_prifysgol FROM prifysgol AS T1 INNER JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.safle = 1 ORDER BY COUNT(T2.id_prif_bwnc) DESC LIMIT 1
SELECT T1.enw_prifysgol FROM prifysgol AS T1 INNER JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.safle = 1 ORDER BY (SELECT COUNT(*) FROM safle_prif_bwnc AS T3 WHERE T3.id_prifysgol = T1.id_prifysgol) DESC LIMIT 1
SELECT T1.enw_prifysgol FROM prifysgol AS T1 WHERE T1.id_prifysgol NOT IN (SELECT id_prifysgol FROM safle_prif_bwnc WHERE safle = 1)
SELECT enw_prifysgol FROM prifysgol WHERE id_prifysgol NOT IN (SELECT id_prifysgol FROM safle_prif_bwnc WHERE safle = 1)
SELECT DISTINCT T1.enw_prifysgol FROM prifysgol AS T1 INNER JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol INNER JOIN prif_bwnc AS T3 ON T2.id_prif_bwnc = T3.id_prif_bwnc WHERE T3.enw_prif_bwnc = 'Cyfrifeg' INNER JOIN safle_prif_bwnc AS T4 ON T1.id_prifysgol = T4.id_prifysgol INNER JOIN prif_bwnc AS T5 ON T4.id_prif_bwnc = T5.id_prif_bwnc WHERE T5.enw_prif_bwnc = 'Addysg Drefol'
SELECT DISTINCT T1.enw_prifysgol FROM prifysgol AS T1 INNER JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol INNER JOIN prif_bwnc AS T3 ON T2.id_prif_bwnc = T3.id_prif_bwnc WHERE T3.enw_prif_bwnc = 'Cyfrifeg' INNER JOIN safle_prif_bwnc AS T4 ON T1.id_prifysgol = T4.id_prifysgol INNER JOIN prif_bwnc AS T5 ON T4.id_prif_bwnc = T5.id_prif_bwnc WHERE T5.enw_prif_bwnc = 'Addysg Drefol'
SELECT prifysgol.enw_prifysgol, safle_cyffredinol.safle FROM prifysgol INNER JOIN safle_cyffredinol ON prifysgol.id_prifysgol = safle_cyffredinol.id_prifysgol WHERE prifysgol.talaith = 'Wisconsin'
SELECT enw_prifysgol, talaith FROM prifysgol WHERE talaith = 'Wisconsin'
SELECT enw_prifysgol FROM prifysgol WHERE id_prifysgol = (SELECT id_prifysgol FROM safle_cyffredinol ORDER BY pwynt_ymchwil DESC LIMIT 1)
SELECT prifysgol.enw_prifysgol FROM prifysgol JOIN safle_cyffredinol ON prifysgol.id_prifysgol = safle_cyffredinol.id_prifysgol ORDER BY safle_cyffredinol.pwynt_ymchwil DESC LIMIT 1
SELECT T1.enw_prifysgol FROM prifysgol AS T1 INNER JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol = T2.id_prifysgol ORDER BY T2.pwynt_enw_da ASC
SELECT prifysgol.enw_prifysgol FROM prifysgol INNER JOIN safle_cyffredinol ON prifysgol.id_prifysgol = safle_cyffredinol.id_prifysgol ORDER BY safle_cyffredinol.pwynt_enw_da ASC
SELECT T1.enw_prifysgol FROM prifysgol AS T1 INNER JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol INNER JOIN prif_bwnc AS T3 ON T2.id_prif_bwnc = T3.id_prif_bwnc WHERE T3.enw_prif_bwnc = 'Cyfrifeg' AND T2.safle >= 3
SELECT T1.enw_prifysgol FROM prifysgol AS T1 INNER JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol INNER JOIN prif_bwnc AS T3 ON T2.id_prif_bwnc = T3.id_prif_bwnc WHERE T3.enw_prif_bwnc = 'Cyfrifeg' AND T2.safle >= 3
SELECT SUM(cofrestriad) FROM prifysgol WHERE id_prifysgol IN (SELECT id_prifysgol FROM safle_cyffredinol WHERE safle <= 5)
SELECT SUM(cofrestriad) FROM prifysgol WHERE id_prifysgol IN (SELECT id_prifysgol FROM safle_cyffredinol WHERE safle <= 5)
SELECT T1.enw_prifysgol, T2.pwynt_dyfynnu FROM prifysgol AS T1 INNER JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.pwynt_enw_da >= (SELECT MAX(pwynt_enw_da) FROM safle_cyffredinol)
SELECT enw_prifysgol, pwynt_dyfynnu FROM prifysgol JOIN safle_cyffredinol ON prifysgol.id_prifysgol = safle_cyffredinol.id_prifysgol ORDER BY pwynt_enw_da DESC LIMIT 3
SELECT DISTINCT talaith FROM prifysgol WHERE cofrestriad < 3000 LIMIT 2
SELECT DISTINCT talaith FROM prifysgol WHERE cofrestriad < 3000 LIMIT 2
SELECT "teitl" FROM "ffilmiau" WHERE "gradd" IS NULL
SELECT teitl FROM ffilmiau WHERE gradd IS NULL
SELECT teitl FROM ffilmiau WHERE gradd = 'G'
SELECT teitl FROM ffilmiau WHERE gradd = 'G'
SELECT T1.teitl FROM ffilmiau AS T1 INNER JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = 'Odeon'
SELECT T1.teitl FROM ffilmiau AS T1 INNER JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = 'Odeon'
SELECT T1.teitl, T2.enw FROM ffilmiau AS T1 INNER JOIN sinemau AS T2 ON T1.cod = T2.ffilm
SELECT T1.teitl, T2.enw FROM ffilmiau AS T1 INNER JOIN sinemau AS T2 ON T1.cod = T2.ffilm
SELECT COUNT(*) FROM ffilmiau WHERE gradd = 'G'
SELECT teitl FROM ffilmiau WHERE gradd = 'G'
SELECT T1.teitl FROM ffilmiau AS T1 INNER JOIN sinemau AS T2 ON T1.cod = T2.ffilm GROUP BY T1.teitl
SELECT T1.teitl FROM ffilmiau AS T1 INNER JOIN sinemau AS T2 ON T1.cod = T2.ffilm
SELECT COUNT(DISTINCT ffilm) FROM sinemau
SELECT COUNT(DISTINCT ffilmiau.cod) FROM ffilmiau
SELECT DISTINCT enw FROM sinemau
SELECT DISTINCT enw FROM sinemau
SELECT T1.gradd FROM ffilmiau AS T1 INNER JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw LIKE '%Dinesydd%'
SELECT T1.gradd FROM ffilmiau AS T1 INNER JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw LIKE '%Dinesydd%'
SELECT T1.enw FROM sinemau AS T1 INNER JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod WHERE T2.gradd = 'G' OR T2.gradd = 'PG'
SELECT T1.enw FROM sinemau AS T1 INNER JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod WHERE T2.gradd IN ('G','PG')
SELECT T1.teitl FROM ffilmiau AS T1 INNER JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = 'Odeon' OR T2.enw = 'Imperial'
SELECT T1.teitl FROM ffilmiau AS T1 INNER JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw IN ('Odeon', 'Imperial')
SELECT T1.teitl FROM ffilmiau AS T1 INNER JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = 'Odeon' UNION SELECT T1.teitl FROM ffilmiau AS T1 INNER JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = 'Imperial'
SELECT T1.teitl FROM ffilmiau AS T1 INNER JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = 'Odeon' INTERSECT SELECT T1.teitl FROM ffilmiau AS T1 INNER JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = 'Imperial'
SELECT T1.teitl FROM ffilmiau AS T1 INNER JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw != 'Odeon'
SELECT T1.teitl FROM ffilmiau AS T1 INNER JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw != 'Odeon'
SELECT teitl FROM ffilmiau ORDER BY teitl
SELECT teitl FROM ffilmiau ORDER BY teitl
SELECT teitl FROM ffilmiau ORDER BY gradd
SELECT teitl FROM ffilmiau ORDER BY gradd
SELECT T1.enw FROM sinemau AS T1 GROUP BY T1.enw ORDER BY COUNT(T1.cod) DESC LIMIT 1
SELECT T1.enw FROM sinemau AS T1 INNER JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod GROUP BY T1.enw ORDER BY COUNT(T1.cod) DESC LIMIT 1
SELECT T1.teitl FROM ffilmiau AS T1 INNER JOIN sinemau AS T2 ON T1.cod = T2.ffilm GROUP BY T1.teitl ORDER BY COUNT(T2.cod) DESC LIMIT 1
SELECT T1.teitl FROM ffilmiau AS T1 INNER JOIN sinemau AS T2 ON T1.cod = T2.ffilm GROUP BY T1.cod ORDER BY COUNT(T2.cod) DESC LIMIT 1
SELECT gradd, COUNT(cod) FROM ffilmiau GROUP BY gradd
SELECT DISTINCT gradd FROM ffilmiau
SELECT COUNT(*) FROM ffilmiau WHERE gradd != '0'
SELECT * FROM ffilmiau WHERE gradd IS NOT NULL
SELECT T1.enw FROM sinemau AS T1 INNER JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod
SELECT DISTINCT enw FROM sinemau
SELECT enw FROM sinemau WHERE ffilm IS NULL
SELECT enw FROM sinemau WHERE ffilm IS NULL
SELECT T1.enw FROM sinemau AS T1 INNER JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod WHERE T2.gradd = 'G'
SELECT T1.enw FROM sinemau AS T1 INNER JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod WHERE T2.gradd = 'G'
SELECT teitl FROM ffilmiau
SELECT teitl FROM ffilmiau
SELECT DISTINCT gradd FROM ffilmiau
SELECT DISTINCT gradd FROM ffilmiau
SELECT * FROM ffilmiau WHERE gradd IS NULL
SELECT * FROM ffilmiau WHERE gradd IS NULL
SELECT "teitl" FROM "ffilmiau" WHERE "cod" NOT IN (SELECT "ffilm" FROM "sinemau")
SELECT teitl FROM ffilmiau WHERE cod NOT IN (SELECT ffilm FROM sinemau)
SELECT T1.enw FROM cleient AS T1 INNER JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.derbynnydd ORDER BY T2.pwysau DESC LIMIT 1
SELECT T1.enw FROM cleient AS T1 INNER JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.derbynnydd ORDER BY T2.pwysau DESC LIMIT 1
SELECT SUM(pwysau) FROM pecyn WHERE anfonwr = (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong')
SELECT SUM(pwysau) FROM pecyn WHERE anfonwr = (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong')
SELECT swydd FROM gweithiwr WHERE enw = 'Amy Wong'
SELECT swydd FROM gweithiwr WHERE enw = 'Amy Wong'
SELECT cyflog, swydd FROM gweithiwr WHERE enw = 'Turanga Leela'
SELECT cyflog, swydd FROM gweithiwr WHERE enw = 'Turanga Leela'
SELECT AVG(cyflog) FROM gweithiwr WHERE swydd = 'intern'
SELECT AVG(cyflog) FROM gweithiwr WHERE swydd = 'intern'
SELECT Level FROM a_chliriad WHERE gweithiwr IN (SELECT id_gweithiwr FROM gweithiwr WHERE swydd = 'Meddyg')
SELECT Level FROM a_chliriad WHERE gweithiwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Meddyg')
SELECT "rhif_pecyn" FROM "pecyn" WHERE "anfonwr" = (SELECT "rhif_cyfrif" FROM "cleient" WHERE "enw" = 'Leo Wong')
SELECT rhif_pecyn FROM pecyn WHERE anfonwr = ( SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong' )
SELECT llwyth FROM pecyn WHERE derbynnydd = (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong')
SELECT "rhif_pecyn" FROM "pecyn" WHERE "derbynnydd" = (SELECT "rhif_cyfrif" FROM "cleient" WHERE "enw" = 'Leo Wong')
SELECT * FROM pecyn WHERE anfonwr = (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong') OR derbynnydd = (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong')
SELECT DISTINCT rhif_pecyn FROM pecyn WHERE anfonwr = (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong') OR derbynnydd = (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong')
SELECT COUNT(*) FROM pecyn WHERE anfonwr = (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Ogden Wernstrom') AND derbynnydd = (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong')
SELECT COUNT(*) FROM pecyn WHERE anfonwr = (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Ogden Wernstrom') AND derbynnydd = (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong')
SELECT Cynnwys FROM Pecyn WHERE anfonwr = (SELECT rhif_cyfrif FROM Cleient WHERE enw = 'John Zoidfarb')
SELECT Cynnwys FROM Pecyn WHERE anfonwr = (SELECT rhif_cyfrif FROM Cleient WHERE enw = 'John Zoidfarb')
SELECT pecyn.rhif_pecyn, pecyn.pwysau FROM pecyn JOIN cleient ON pecyn.anfonwr = cleient.rhif_cyfrif WHERE cleient.enw LIKE '%John%' ORDER BY pecyn.pwysau DESC LIMIT 1
SELECT llwyth, pwysau FROM pecyn WHERE anfonwr = (SELECT rhif_cyfrif FROM cleient WHERE enw LIKE '%John%') ORDER BY pwysau DESC LIMIT 1
SELECT llwyth, pwysau FROM pecyn ORDER BY pwysau DESC LIMIT 3
SELECT llwyth, rhif_pecyn, pwysau FROM pecyn ORDER BY pwysau DESC LIMIT 3
SELECT T1.enw, COUNT(T2.llwyth) FROM cleient AS T1 INNER JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.anfonwr GROUP BY T1.rhif_cyfrif ORDER BY COUNT(T2.llwyth) DESC LIMIT 1
SELECT T1.enw, COUNT(T2.llwyth) FROM cleient AS T1 INNER JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.anfonwr GROUP BY T1.rhif_cyfrif ORDER BY COUNT(T2.llwyth) DESC LIMIT 1
SELECT T1.enw, COUNT(T2.llwyth) FROM cleient AS T1 INNER JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.derbynnydd GROUP BY T1.rhif_cyfrif ORDER BY COUNT(T2.llwyth) LIMIT 1
SELECT COUNT(T1.llwyth), T1.derbynnydd FROM pecyn AS T1 GROUP BY T1.derbynnydd ORDER BY COUNT(T1.llwyth) ASC LIMIT 1
SELECT T1.enw FROM cleient AS T1 INNER JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.anfonwr GROUP BY T1.rhif_cyfrif HAVING count(T2.llwyth) > 1
SELECT enw FROM cleient WHERE rhif_cyfrif IN (SELECT anfonwr FROM pecyn GROUP BY anfonwr HAVING COUNT(*) > 1)
SELECT cyfesurynnau FROM planed WHERE enw = 'Mars'
SELECT cyfesurynnau FROM planed WHERE enw = 'Mars'
SELECT enw, cyfesurynnau FROM planed ORDER BY enw
SELECT enw, cyfesurynnau FROM planed ORDER BY enw
SELECT id_llwyth FROM llwyth WHERE rheolwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Phillip J. Fry')
SELECT DISTINCT Llwyth FROM llwyth WHERE rheolwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Phillip J Fry')
SELECT dyddiad FROM llwyth
SELECT dyddiad FROM llwyth
SELECT id_llwyth FROM llwyth WHERE planed = (SELECT id_planed FROM planed WHERE enw = 'Mars')
SELECT id_llwyth FROM llwyth WHERE planed IN (SELECT id_planed FROM planed WHERE enw = 'Mars')
SELECT id_llwyth FROM llwyth WHERE planed = (SELECT id_planed FROM planed WHERE enw = 'Mars') AND rheolwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Turanga Leela')
SELECT L.id_llwyth FROM llwyth AS L JOIN gweithiwr AS G ON L.rheolwr = G.id_gweithiwr JOIN planed AS P ON L.planed = P.id_planed WHERE G.enw = 'Turanga Leela' AND P.enw = 'Mars'
SELECT DISTINCT L.id_llwyth FROM llwyth AS L JOIN planed AS P ON L.planed = P.id_planed JOIN gweithiwr AS G ON L.rheolwr = G.id_gweithiwr WHERE P.enw = 'Mars' OR G.enw = 'Turanga Leela'
SELECT T1.id_llwyth FROM llwyth AS T1 INNER JOIN gweithiwr AS T2 ON T1.rheolwr = T2.id_gweithiwr INNER JOIN planed AS T3 ON T1.planed = T3.id_planed WHERE T2.enw = 'Turanga Leela' AND T3.enw = 'Mars'
SELECT T1.enw, COUNT(T2.id_llwyth) FROM planed AS T1 INNER JOIN llwyth AS T2 ON T1.id_planed = T2.planed GROUP BY T1.enw
SELECT COUNT(T1.id_llwyth) FROM llwyth AS T1 GROUP BY T1.planed
SELECT T1.enw FROM planed AS T1 INNER JOIN llwyth AS T2 ON T1.id_planed = T2.planed GROUP BY T1.id_planed ORDER BY COUNT(T2.id_llwyth) DESC LIMIT 1
SELECT T1.enw FROM planed AS T1 JOIN llwyth AS T2 ON T1.id_planed = T2.planed GROUP BY T1.id_planed ORDER BY COUNT(T2.id_llwyth) DESC LIMIT 1
SELECT T1.enw, COUNT(T2.id_llwyth) FROM gweithiwr AS T1 INNER JOIN llwyth AS T2 ON T1.id_gweithiwr = T2.rheolwr GROUP BY T1.enw
SELECT COUNT(L.id_llwyth), G.enw FROM llwyth AS L JOIN gweithiwr AS G ON L.rheolwr = G.id_gweithiwr GROUP BY G.enw
SELECT SUM(pwysau) FROM pecyn WHERE llwyth IN (SELECT id_llwyth FROM llwyth WHERE planed IN (SELECT id_planed FROM planed WHERE enw = 'Mars'))
SELECT SUM(pwysau) FROM pecyn WHERE anfonwr IN (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Mars')
SELECT T1.enw, SUM(T3.pwysau) FROM planed AS T1 INNER JOIN llwyth AS T2 ON T1.id_planed = T2.planed INNER JOIN pecyn AS T3 ON T2.id_llwyth = T3.llwyth GROUP BY T1.enw
SELECT T1.enw, SUM(T3.pwysau) FROM planed AS T1 INNER JOIN llwyth AS T2 ON T1.id_planed = T2.planed INNER JOIN pecyn AS T3 ON T2.id_llwyth = T3.llwyth GROUP BY T1.enw
SELECT T1.enw FROM planed AS T1, llwyth AS T2, pecyn AS T3 WHERE T2.planed = T1.id_planed AND T3.llwyth = T2.id_llwyth AND SUM(T3.pwysau) > 30 GROUP BY T1.enw
SELECT T1.enw FROM planed AS T1, llwyth AS T2, pecyn AS T3 WHERE T2.planed = T1.id_planed AND T2.id_llwyth = T3.llwyth AND T3.pwysau > 30
SELECT llwyth.llwyth FROM llwyth JOIN planed ON llwyth.planed = planed.id_planed JOIN pecyn ON llwyth.llwyth = pecyn.llwyth WHERE planed.enw = 'Omicron Persei 8' AND pecyn.anfonwr = ( SELECT rhif_cyfrif FROM cleient WHERE enw = 'Zapp Brannigan' )
SELECT pecyn.rhif_pecyn FROM pecyn JOIN llwyth ON pecyn.llwyth = llwyth.id_llwyth JOIN planed ON llwyth.planed = planed.id_planed JOIN cleient AS anfonwr ON pecyn.anfonwr = anfonwr.rhif_cyfrif WHERE planed.enw = 'Omicron Persei 8' AND anfonwr.enw = 'Zapp Brannigan'
SELECT llwyth FROM pecyn WHERE anfonwr = (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Zapp Brannigan') OR llwyth IN (SELECT id_llwyth FROM llwyth WHERE planed = (SELECT id_planed FROM planed WHERE enw = 'Omicron Persei 8'))
SELECT DISTINCT llwyth FROM pecyn WHERE planed = (SELECT id_planed FROM planed WHERE enw = 'Omicron Persei 8') OR anfonwr = (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Zapp Brannigan')
SELECT "rhif_pecyn", "pwysau" FROM "pecyn" WHERE "pwysau" BETWEEN 10 AND 30
SELECT "rhif_pecyn", "pwysau" FROM pecyn WHERE "pwysau" BETWEEN 10 AND 30
SELECT T1.enw FROM gweithiwr AS T1 WHERE T1.id_gweithiwr NOT IN (SELECT gweithiwr FROM a_chliriad WHERE planed IN (SELECT id_planed FROM planed WHERE enw = 'Mars'))
SELECT enw FROM gweithiwr WHERE id_gweithiwr NOT IN (SELECT gweithiwr FROM a_chliriad WHERE planed = (SELECT id_planed FROM planed WHERE enw = 'Mars'))
SELECT T1.enw FROM gweithiwr AS T1 INNER JOIN a_chliriad AS T2 ON T1.id_gweithiwr = T2.gweithiwr INNER JOIN planed AS T3 ON T2.planed = T3.id_planed WHERE T3.enw = 'Omega III'
SELECT T1.enw FROM gweithiwr AS T1 INNER JOIN a_chliriad AS T2 ON T1.id_gweithiwr = T2.gweithiwr INNER JOIN planed AS T3 ON T2.planed = T3.id_planed WHERE T3.enw = 'Omega III'
SELECT T1.enw FROM planed AS T1 INNER JOIN a_chliriad AS T2 ON T1.id_planed = T2.planed GROUP BY T1.id_planed HAVING COUNT(T2.gweithiwr) = 1
SELECT DISTINCT T1.enw FROM planed AS T1 INNER JOIN a_chliriad AS T2 ON T1.id_planed = T2.planed
SELECT enw FROM gweithiwr WHERE cyflog BETWEEN 5000 AND 10000
SELECT enw FROM gweithiwr WHERE cyflog BETWEEN 5000 AND 10000
SELECT enw FROM gweithiwr WHERE cyflog > (SELECT AVG(cyflog) FROM gweithiwr) OR cyflog > 5000
SELECT enw FROM gweithiwr WHERE cyflog > (SELECT AVG(cyflog) FROM gweithiwr) OR cyflog > 5000
SELECT COUNT(T1.id_gweithiwr) FROM gweithiwr AS T1 INNER JOIN a_chliriad AS T2 ON T1.id_gweithiwr = T2.gweithiwr INNER JOIN planed AS T3 ON T2.planed = T3.id_planed WHERE T3.enw != 'Mars'
SELECT COUNT(*) FROM gweithiwr WHERE id_gweithiwr NOT IN (SELECT gweithiwr FROM a_chliriad WHERE planed = (SELECT id_planed FROM planed WHERE enw = 'Mars'))
SELECT count(*) FROM gem
SELECT COUNT(*) FROM gem
SELECT titel, datblygwyr FROM gem ORDER BY unedau_a_werthwyd_mewn_miliynau DESC
SELECT titel, datblygwyr FROM gem ORDER BY unedau_a_werthwyd_mewn_miliynau DESC
SELECT AVG("unedau_a_werthwyd_mewn_miliynau") FROM gem WHERE "datblygwyr" != 'Nintendo'
SELECT AVG("unedau_a_werthwyd_mewn_miliynau") FROM gem WHERE "datblygwyr" != 'Nintendo'
SELECT enw_platfform, ardal_farchnad FROM platfform
SELECT enw_platfform, ardal_farchnad FROM platfform
SELECT enw_platfform, id_platfform FROM platfform WHERE safle_lawrlwytho = 1
SELECT enw_platfform, id_platfform FROM platfform WHERE safle_lawrlwytho = 1
SELECT MAX(safle_flwyddyn), MIN(safle_flwyddyn) FROM chwaraewr
SELECT MAX(safle_flwyddyn), MIN(safle_flwyddyn) FROM chwaraewr
SELECT COUNT(*) FROM chwaraewr WHERE safle_flwyddyn < 3
SELECT COUNT(*) FROM chwaraewr WHERE safle_flwyddyn <= 3
SELECT enw_chwaraewr FROM chwaraewr ORDER BY safler_flwyddyn ASC
SELECT enw_chwaraewr FROM chwaraewr ORDER BY safler_flwyddyn ASC
SELECT enw_chwaraewr, coleg FROM chwaraewr ORDER BY safle_flwyddyn DESC
SELECT enw_chwaraewr, coleg FROM chwaraewr ORDER BY safle_flwyddyn DESC
SELECT T1.enw_chwaraewr, T1.safle FROM chwaraewr AS T1 INNER JOIN chwaraewr_gem AS T2 ON T1.id_chwaraewr = T2.id_chwaraewr INNER JOIN gem AS T3 ON T2.id_gem = T3.id_gem WHERE T3.teitl = 'Byd Super Mario'
SELECT T1.enw_chwaraewr, T1.safle FROM chwaraewr AS T1 INNER JOIN chwaraewr_gem AS T2 ON T1.id_chwaraewr = T2.id_chwaraewr INNER JOIN gem AS T3 ON T2.id_gem = T3.id_gem WHERE T3.teitl = 'Byd Super Mario'
SELECT DISTINCT Gem.datblygwyr FROM Gem JOIN Chwaraewr_gem ON Gem.id_gem = Chwaraewr_gem.id_gem JOIN Chwaraewr ON Chwaraewr_gem.id_chwaraewr = Chwaraewr.id_chwaraewr WHERE Chwaraewr.coleg = 'Auburn'
SELECT DISTINCT Gem.datblygwyr FROM Gem JOIN Chwaraewr_gem ON Gem.id_gem = Chwaraewr_gem.id_gem JOIN Chwaraewr ON Chwaraewr_gem.id_chwaraewr = Chwaraewr.id_chwaraewr WHERE Chwaraewr.coleg = 'Auburn'
SELECT AVG("gem"."unedau_a_werthwyd_mewn_miliynau") FROM "gem" INNER JOIN "chwaraewr_gem" ON "gem"."id_gem" = "chwaraewr_gem"."id_gem" INNER JOIN "chwaraewr" ON "chwaraewr_gem"."id_chwaraewr" = "chwaraewr"."id_chwaraewr" WHERE "chwaraewr"."safle" = 'Gard'
SELECT AVG("gem"."unedau_a_werthwyd_mewn_miliynau") FROM "gem" INNER JOIN "chwaraewr_gem" ON "gem"."id_gem" = "chwaraewr_gem"."id_gem" INNER JOIN "chwaraewr" ON "chwaraewr_gem"."id_chwaraewr" = "chwaraewr"."id_chwaraewr" WHERE "chwaraewr"."safle" = 'Gard'
SELECT T1.teitl, T2.enw_platfform FROM gem AS T1 INNER JOIN platfform AS T2 ON T1.id_platfform = T2.id_platfform
SELECT T1.teitl, T2.enw_platfform FROM gem AS T1 INNER JOIN platfform AS T2 ON T1.id_platfform = T2.id_platfform
SELECT T1.teitl FROM gem AS T1 INNER JOIN platfform AS T2 ON T1.id_platfform = T2.id_platfform WHERE T2.ardal_farchnad IN ('Asia', 'USA')
SELECT T1.teitl FROM gem AS T1 INNER JOIN platfform AS T2 ON T1.id_platfform = T2.id_platfform WHERE T2.ardal_farchnad = 'Asia' OR T2.ardal_farchnad = 'USA'
SELECT masnachfraint, COUNT(*) FROM gem GROUP BY masnachfraint
SELECT masnachfraint, COUNT(*) FROM gem GROUP BY masnachfraint
SELECT masnachfraint FROM gem GROUP BY masnachfraint ORDER BY COUNT(*) DESC LIMIT 1
SELECT masnachfraint FROM gem GROUP BY masnachfraint ORDER BY COUNT(*) DESC LIMIT 1
SELECT masnachfraint FROM gem GROUP BY masnachfraint HAVING COUNT(*) >= 2
SELECT masnachfraint FROM gem GROUP BY masnachfraint HAVING COUNT(*) >= 2
SELECT enw_chwaraewr FROM chwaraewr WHERE id_chwaraewr NOT IN (SELECT id_chwaraewr FROM chwaraewr_gem)
SELECT enw_chwaraewr FROM chwaraewr WHERE id_chwaraewr NOT IN (SELECT id_chwaraewr FROM chwaraewr_gem)
SELECT T1.teitl FROM gem AS T1 INNER JOIN chwaraewr_gem AS T2 ON T1.id_gem = T2.id_gem INNER JOIN chwaraewr AS T3 ON T2.id_chwaraewr = T3.id_chwaraewr WHERE T3.coleg = 'Oklahoma' OR T3.coleg = 'Auburn'
SELECT T1.teitl FROM gem AS T1 INNER JOIN chwaraewr_gem AS T2 ON T1.id_gem = T2.id_gem INNER JOIN chwaraewr AS T3 ON T2.id_chwaraewr = T3.id_chwaraewr WHERE T3.coleg = 'Oklahoma' OR T3.coleg = 'Auburn'
SELECT DISTINCT masnachfraint FROM gem
SELECT DISTINCT masnachfraint FROM gem
SELECT "teitl" FROM "gem" WHERE "id_gem" NOT IN (SELECT "id_gem" FROM "chwaraewr_gem" WHERE "id_chwaraewr" IN (SELECT "id_chwaraewr" FROM "chwaraewr" WHERE "safle" = 'Gard'))
SELECT Titl FROM gem WHERE id_gem NOT IN (SELECT id_gem FROM chwaraewr_gem WHERE id_chwaraewr IN (SELECT id_chwaraewr FROM chwaraewr WHERE safle = 'Gard'))
SELECT enw FROM gwasg ORDER BY elw_blynyddol_biliwn DESC
SELECT enw FROM gwasg ORDER BY elw_blynyddol_biliwn DESC
SELECT enw FROM gwasg WHERE elw_blynyddol_biliwn > 15 OR elw_misol_biliwn > 1
SELECT enw FROM gwasg WHERE elw_blynyddol_biliwn > 15 OR elw_misol_biliwn > 1
SELECT AVG(elw_blynyddol_biliwn), MAX(elw_blynyddol_biliwn) FROM gwasg
SELECT gwasg.enw, AVG(gwasg.elw_blynyddol_biliwn) AS "elw blynyddol cyfartalog", MAX(gwasg.elw_blynyddol_biliwn) AS "elw blynyddol uchaf" FROM gwasg GROUP BY gwasg.enw
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1 UNION SELECT enw FROM gwasg ORDER BY elw_misol_biliwn ASC LIMIT 1
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1 UNION SELECT enw FROM gwasg ORDER BY elw_misol_biliwn ASC LIMIT 1
SELECT COUNT(DISTINCT id_awdur) FROM awdur WHERE oedran < 30
SELECT COUNT(T1.id_awdur) FROM awdur AS T1 WHERE T1.oedran < 30
SELECT rhyw, AVG(oedran) FROM awdur GROUP BY rhyw
SELECT rhyw, AVG(oedran) FROM awdur GROUP BY rhyw
SELECT COUNT(T1.id_awdur) FROM awdur AS T1 WHERE T1.oedran > 30 GROUP BY T1.rhyw
SELECT rhyw, COUNT(id_awdur) FROM awdur WHERE oedran > 30 GROUP BY rhyw
SELECT titel FROM llyfr ORDER BY dyddiad_rhyddhau DESC
SELECT titel FROM llyfr ORDER BY dyddiad_rhyddhau DESC
SELECT cyfres_lyfrau, COUNT(*) FROM llyfr GROUP BY cyfres_lyfrau
SELECT COUNT(id_llyfr), cyfres_lyfrau FROM llyfr GROUP BY cyfres_lyfrau
SELECT titel, dyddiad_rhyddhau FROM llyfr ORDER BY swm_gwerthiant DESC LIMIT 5
SELECT titel, dyddiad_rhyddhau FROM llyfr ORDER BY swm_gwerthiant DESC LIMIT 5
SELECT DISTINCT cyfres_lyfrau FROM llyfr WHERE swm_gwerthiant > '1000' INTERSECT SELECT DISTINCT cyfres_lyfrau FROM llyfr WHERE swm_gwerthiant < '500'
SELECT DISTINCT cyfres_lyfrau FROM llyfr WHERE swm_gwerthiant > '1000' INTERSECT SELECT DISTINCT cyfres_lyfrau FROM llyfr WHERE swm_gwerthiant < '500'
SELECT T1.enw FROM awdur AS T1 INNER JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur WHERE T2.cyfres_lyfrau IN ('MM', 'LT')
SELECT DISTINCT T1.enw FROM awdur AS T1 INNER JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur WHERE T2.cyfres_lyfrau IN ('MM', 'LT')
SELECT enw, oedran FROM awdur WHERE id_awdur NOT IN (SELECT id_awdur FROM llyfr)
SELECT enw FROM awdur WHERE id_awdur NOT IN (SELECT id_awdur FROM llyfr)
SELECT T1.enw FROM awdur AS T1 INNER JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur GROUP BY T1.id_awdur HAVING count(T2.id_llyfr) > 1
SELECT T1.enw FROM awdur AS T1 INNER JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur GROUP BY T1.id_awdur HAVING count(*) > 1
SELECT Llyfr.teitl, Awdur.enw, Gwasg.enw FROM Llyfr JOIN Awdur ON Llyfr.id_awdur = Awdur.id_awdur JOIN Gwasg ON Llyfr.id_gwasg = Gwasg.id_gwasg ORDER BY Llyfr.swm_gwerthiant DESC LIMIT 3
SELECT T1.teitl, T2.enw AS enw_awdur, T3.enw AS enw_gwasg FROM llyfr AS T1 INNER JOIN awdur AS T2 ON T1.id_awdur = T2.id_awdur INNER JOIN gwasg AS T3 ON T1.id_gwasg = T3.id_gwasg ORDER BY T1.swm_gwerthiant DESC LIMIT 3
SELECT T1.enw, SUM(T2.swm_gwerthiant) FROM gwasg AS T1 INNER JOIN llyfr AS T2 ON T1.id_gwasg = T2.id_gwasg GROUP BY T1.enw
SELECT G.enw, SUM(L.swm_gwerthiant) FROM gwasg AS G JOIN llyfr AS L ON G.id_gwasg = L.id_gwasg GROUP BY G.enw
SELECT T1.enw, COUNT(T2.id_llyfr) FROM gwasg AS T1 INNER JOIN llyfr AS T2 ON T1.id_gwasg = T2.id_gwasg WHERE T2.swm_gwerthiant > '1000' GROUP BY T1.enw
SELECT T1.enw, COUNT(T2.id_llyfr) FROM gwasg AS T1 INNER JOIN llyfr AS T2 ON T1.id_gwasg = T2.id_gwasg WHERE T2.swm_gwerthiant > '1000' GROUP BY T1.enw
SELECT T1.enw FROM awdur AS T1 INNER JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur ORDER BY T2.swm_gwerthiant DESC LIMIT 1
SELECT T1.enw FROM awdur AS T1 INNER JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur ORDER BY T2.swm_gwerthiant DESC LIMIT 1
SELECT T1.enw, T1.rhyw FROM awdur AS T1 INNER JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur GROUP BY T1.id_awdur ORDER BY COUNT(T2.id_llyfr) DESC LIMIT 1
SELECT T1.enw, T1.rhyw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur GROUP BY T1.id_awdur ORDER BY COUNT(T2.id_llyfr) DESC LIMIT 1
SELECT T1.enw FROM awdur AS T1 WHERE T1.id_awdur NOT IN (SELECT id_awdur FROM llyfr WHERE id_gwasg = (SELECT id_gwasg FROM gwasg WHERE enw = 'Accor'))
SELECT T1.enw FROM awdur AS T1 WHERE T1.id_awdur NOT IN (SELECT id_awdur FROM llyfr WHERE id_gwasg = (SELECT id_gwasg FROM gwasg WHERE enw = 'Accor'))
SELECT gwasg.enw, gwasg.elw_blynyddol_biliwn FROM gwasg JOIN llyfr ON gwasg.id_gwasg = llyfr.id_gwasg GROUP BY gwasg.id_gwasg HAVING count(*) > 2
SELECT gwasg.enw, gwasg.elw_blynyddol_biliwn FROM gwasg JOIN llyfr ON gwasg.id_gwasg = llyfr.id_gwasg GROUP BY gwasg.id_gwasg HAVING count(*) > 2
SELECT count(*) FROM awduron
SELECT "enw_awdur" FROM awduron
SELECT enw_awdur, manylion_eraill FROM awduron
SELECT manylion_eraill FROM awduron WHERE enw_awdur = 'Addison Denesik'
SELECT COUNT(*) FROM dogfennau
SELECT T1.enw_awdur FROM dogfennau AS T1 WHERE T1.id_dogfen = 4
SELECT T1.enw_awdur FROM dogfennau AS T1 WHERE T1.enw_dogfen = "Teithio i Brasil"
SELECT COUNT(id_dogfen) FROM dogfennau WHERE enw_awdur = 'Era Kerluke'
SELECT enw_dogfen, disgrifiad_dogfen FROM dogfennau
SELECT id_dogfen, enw_dogfen FROM dogfennau WHERE enw_awdur = 'Bianka Cummings'
SELECT T1.enw_awdur, T1.manylion_eraill FROM awduron AS T1 INNER JOIN dogfennau AS T2 ON T1.enw_awdur = T2.enw_awdur WHERE T2.enw_dogfen = "Teithio i Tsieina"
SELECT T1.enw_awdur, COUNT(T2.id_dogfen) FROM awduron AS T1 INNER JOIN dogfennau AS T2 ON T1.enw_awdur = T2.enw_awdur GROUP BY T1.enw_awdur
SELECT T1.enw_awdur FROM awduron AS T1 JOIN dogfennau AS T2 ON T1.enw_awdur = T2.enw_awdur GROUP BY T1.enw_awdur ORDER BY COUNT(T2.id_dogfen) DESC LIMIT 1
SELECT T1.enw_awdur FROM awduron AS T1 INNER JOIN dogfennau AS T2 ON T1.enw_awdur = T2.enw_awdur GROUP BY T1.enw_awdur HAVING count(*) >= 2
SELECT count(*) FROM prosesau_busnes
SELECT T1.id_proses_nesaf, T1.enw_proses, T1.disgrifiad_proses FROM prosesau_busnes AS T1 WHERE T1.id_proses = 9
SELECT T1.enw_proses FROM prosesau_busnes AS T1 INNER JOIN prosesau_busnes AS T2 ON T1.id_proses = T2.id_proses_nesaf WHERE T2.id_proses = 9
SELECT COUNT(*) FROM canlyniadau_proses
SELECT cod_canlyniad_proses, disgrifiad_canlyniad_proses FROM canlyniadau_proses
SELECT "disgrifiad_canlyniad_proses" FROM "canlyniadau_proses" WHERE "cod_canlyniad_proses" = 'gweithio'
SELECT COUNT(*) FROM statws_proses
SELECT cod_statws_proses, disgrifiad_statws_proses FROM statws_proses
SELECT "disgrifiad_statws_proses" FROM "statws_proses" WHERE "cod_statws_proses" = 'ct'
SELECT COUNT(*) FROM staff
SELECT id_staff, manylion_staff FROM staff
SELECT manylion_staff FROM staff WHERE id_staff = 100
SELECT COUNT(*) FROM rolau_staff_cyfeirio
SELECT cod_rol_staff, disgrifiad_rol_staff FROM rolau_staff_cyfeirio
SELECT "disgrifiad_rol_staff" FROM "rolau_staff_cyfeirio" WHERE "cod_rol_staff" = 'HR'
SELECT COUNT(T1.id_dogfen) FROM dogfennau AS T1 INNER JOIN prosesau_dogfennau AS T2 ON T1.id_dogfen = T2.id_dogfen
SELECT DISTINCT T1.id_proses FROM prosesau_dogfennau AS T1
SELECT id_dogfen FROM dogfennau WHERE id_dogfen NOT IN (SELECT id_dogfen FROM prosesau_dogfennau)
SELECT id_proses FROM prosesau_busnes WHERE id_proses NOT IN (SELECT id_dogfen FROM prosesau_dogfennau)
SELECT T1.disgrifiad_canlyniad_proses, T2.disgrifiad_statws_proses FROM canlyniadau_proses AS T1 INNER JOIN statws_proses AS T2 ON T1.cod_canlyniad_proses = T2.cod_statws_proses INNER JOIN prosesau_dogfennau AS T3 ON T1.cod_canlyniad_proses = T3.cod_canlyniad_proses AND T2.cod_statws_proses = T3.cod_statws_proses WHERE T3.id_dogfen = 0
SELECT T1.enw_proses FROM prosesau_busnes AS T1 INNER JOIN prosesau_dogfennau AS T2 ON T1.id_proses = T2.id_proses INNER JOIN dogfennau AS T3 ON T2.id_dogfen = T3.id_dogfen WHERE T3.enw_dogfen = 'Teithio i Brasil'
SELECT T1.id_proses, COUNT(T2.id_dogfen) FROM prosesau_busnes AS T1 INNER JOIN prosesau_dogfennau AS T2 ON T1.id_proses = T2.id_proses GROUP BY T1.id_proses
SELECT COUNT(T1.id_staff) FROM staff_mewn_prosesau AS T1 INNER JOIN prosesau_dogfennau AS T2 ON T1.id_dogfen = T2.id_dogfen WHERE T1.id_dogfen = 0 AND T2.id_proses = 9
SELECT T1.id_staff, COUNT(T2.id_dogfen) FROM staff AS T1 INNER JOIN staff_mewn_prosesau AS T2 ON T1.id_staff = T2.id_staff GROUP BY T1.id_staff
SELECT T1.cod_rol_staff, COUNT(T2.id_dogfen) FROM rolau_staff_cyfeirio AS T1 INNER JOIN staff_mewn_prosesau AS T2 ON T1.cod_rol_staff = T2.cod_rol_staff GROUP BY T1.cod_rol_staff
SELECT COUNT(DISTINCT cod_rol_staff) FROM staff_mewn_prosesau WHERE id_staff = 3
SELECT count(*) FROM asiantaethau
SELECT COUNT(*) FROM asiantaethau
SELECT id_asiantaeth, manylion_asiantaeth FROM asiantaethau
SELECT id_asiantaeth, manylion_asiantaeth FROM asiantaethau
SELECT COUNT(*) FROM cleientiaid
SELECT count(*) FROM cleientiaid
SELECT id_cleient, manylion_cleient FROM cleientiaid
SELECT id_cleient, manylion_cleient FROM cleientiaid
SELECT T1.id_asiantaeth, COUNT(T2.id_cleient) FROM asiantaethau AS T1 INNER JOIN cleientiaid AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth GROUP BY T1.id_asiantaeth
SELECT T1.manylion_asiantaeth, COUNT(T2.id_cleient) FROM asiantaethau AS T1 INNER JOIN cleientiaid AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth GROUP BY T1.id_asiantaeth
SELECT T1.id_asiantaeth, T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN cleientiaid AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth GROUP BY T1.id_asiantaeth ORDER BY COUNT(T2.id_cleient) DESC LIMIT 1
SELECT T1.id_asiantaeth, T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN cleientiaid AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth GROUP BY T1.id_asiantaeth ORDER BY COUNT(T2.id_cleient) DESC LIMIT 1
SELECT id_asiantaeth, manylion_asiantaeth FROM asiantaethau WHERE id_asiantaeth IN (SELECT id_asiantaeth FROM cleientiaid GROUP BY id_asiantaeth HAVING COUNT(*) >= 2)
SELECT T1.id_asiantaeth, T1.manylion_asiantaeth FROM asiantaethau AS T1 INNER JOIN cleientiaid AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth GROUP BY T1.id_asiantaeth HAVING count(T2.id_cleient) >= 2
SELECT T1.manylion_asiantaeth FROM asiantaethau AS T1 INNER JOIN cleientiaid AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth WHERE T2.manylion_cleient = 'Mac'
SELECT T1.manylion_asiantaeth FROM asiantaethau AS T1 INNER JOIN cleientiaid AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth WHERE T2.manylion_cleient = 'Mac'
SELECT cleientiaid.manylion_cleient, asiantaethau.manylion_asiantaeth FROM cleientiaid INNER JOIN asiantaethau ON cleientiaid.id_asiantaeth = asiantaethau.id_asiantaeth
SELECT T1.manylion_cleient, T2.manylion_asiantaeth FROM cleientiaid AS T1 INNER JOIN asiantaethau AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth
SELECT cod_sic, COUNT(id_cleient) FROM cleientiaid GROUP BY cod_sic
SELECT cod_sic, COUNT(id_cleient) FROM cleientiaid GROUP BY cod_sic
SELECT id_cleient, manylion_cleient FROM cleientiaid WHERE cod_sic = 'Gwael'
SELECT id_cleient, manylion_cleient FROM cleientiaid WHERE cod_sic = 'Gwael'
SELECT T1.id_asiantaeth, T1.manylion_asiantaeth FROM asiantaethau AS T1 INNER JOIN cleientiaid AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth
SELECT T1.id_asiantaeth, T1.manylion_asiantaeth FROM asiantaethau AS T1 INNER JOIN cleientiaid AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth
SELECT id_asiantaeth FROM asiantaethau WHERE id_asiantaeth NOT IN (SELECT id_asiantaeth FROM cleientiaid)
SELECT id_asiantaeth FROM asiantaethau WHERE id_asiantaeth NOT IN (SELECT id_asiantaeth FROM cleientiaid)
SELECT COUNT(*) FROM anfonebau
SELECT COUNT(*) FROM anfonebau
SELECT id_anfoneb, statws_anfoneb, manylion_anfoneb FROM anfonebau
SELECT id_anfoneb, statws_anfoneb, manylion_anfoneb FROM anfonebau
SELECT cleientiaid.id_cleient, COUNT(anfonebau.id_anfoneb) FROM cleientiaid INNER JOIN anfonebau ON cleientiaid.id_cleient = anfonebau.id_cleient GROUP BY cleientiaid.id_cleient
SELECT id_cleient, COUNT(*) FROM anfonebau GROUP BY id_cleient
SELECT id_cleient, manylion_cleient FROM cleientiaid WHERE id_cleient IN (SELECT id_cleient FROM anfonebau GROUP BY id_cleient ORDER BY COUNT(*) DESC LIMIT 1)
SELECT cleientiaid.id_cleient, cleientiaid.manylion_cleient FROM cleientiaid JOIN anfonebau ON cleientiaid.id_cleient = anfonebau.id_cleient GROUP BY cleientiaid.id_cleient ORDER BY COUNT(anfonebau.id_anfoneb) DESC LIMIT 1
SELECT id_cleient FROM anfonebau GROUP BY id_cleient HAVING COUNT(*) >= 2
SELECT id_cleient FROM anfonebau GROUP BY id_cleient HAVING COUNT(*) >= 2
SELECT statws_anfoneb, COUNT(*) FROM anfonebau GROUP BY statws_anfoneb
SELECT statws_anfoneb, COUNT(id_anfoneb) FROM anfonebau GROUP BY statws_anfoneb
SELECT statws_anfoneb FROM anfonebau GROUP BY statws_anfoneb ORDER BY COUNT(*) DESC LIMIT 1
SELECT statws_anfoneb FROM anfonebau GROUP BY statws_anfoneb ORDER BY COUNT(*) DESC LIMIT 1
SELECT T1.cod_sic, T1.manylion_cleient, T2.manylion_asiantaeth FROM cleientiaid AS T1 INNER JOIN asiantaethau AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth INNER JOIN anfonebau AS T3 ON T1.id_cleient = T3.id_cleient
SELECT T1.statws_anfoneb, T1.manylion_anfoneb, T2.id_cleient, T2.manylion_cleient, T3.id_asiantaeth, T3.manylion_asiantaeth FROM anfonebau AS T1 INNER JOIN cleientiaid AS T2 ON T1.id_cleient = T2.id_cleient INNER JOIN asiantaethau AS T3 ON T2.id_asiantaeth = T3.id_asiantaeth
SELECT DISTINCT cod_sic, math_cyfarfod FROM cleientiaid JOIN cyfarfodydd ON cleientiaid.id_cleient = cyfarfodydd.id_cleient
SELECT math_cyfarfod, manylion_eraill FROM cyfarfodydd
SELECT canlyniad_cyfarfod, pwrpas_cyfarfod FROM cyfarfodydd
SELECT canlyniad_cyfarfod, pwrsap_cyfarfod FROM cyfarfodydd
SELECT id_taliad, manylion_taliad FROM taliadau WHERE id_anfoneb IN ( SELECT id_anfoneb FROM anfonebau WHERE statws_anfoneb = 'Gweithio' )
SELECT id_taliad, manylion_taliad FROM taliadau WHERE id_anfoneb IN (SELECT id_anfoneb FROM anfonebau WHERE statws_anfoneb = 'Gweithio')
SELECT id_anfoneb, statws_anfoneb FROM anfonebau WHERE id_anfoneb NOT IN (SELECT id_anfoneb FROM taliadau)
SELECT id_anfoneb, statws_anfoneb FROM anfonebau WHERE id_anfoneb NOT IN (SELECT id_anfoneb FROM taliadau)
SELECT COUNT(*) FROM taliadau
SELECT COUNT(*) FROM taliadau
SELECT id_taliad, id_anfoneb, manylion_taliad FROM taliadau
SELECT id_taliad, id_anfoneb, manylion_taliad FROM taliadau
SELECT DISTINCT id_anfoneb, statws_anfoneb FROM anfonebau WHERE id_anfoneb IN (SELECT id_anfoneb FROM taliadau)
SELECT DISTINCT T1.id_anfoneb, T1.statws_anfoneb FROM anfonebau AS T1 INNER JOIN taliadau AS T2 ON T1.id_anfoneb = T2.id_anfoneb
SELECT id_anfoneb, COUNT(id_taliad) FROM taliadau GROUP BY id_anfoneb
SELECT COUNT(T1.id_taliad) FROM taliadau AS T1 GROUP BY T1.id_anfoneb
SELECT id_anfoneb, statws_anfoneb, manylion_anfoneb FROM anfonebau WHERE id_anfoneb IN (SELECT id_anfoneb FROM taliadau GROUP BY id_anfoneb ORDER BY COUNT(*) DESC LIMIT 1)
SELECT id_anfoneb, statws_anfoneb, manylion_anfoneb FROM anfonebau WHERE id_anfoneb IN (SELECT id_anfoneb FROM taliadau GROUP BY id_anfoneb ORDER BY COUNT(*) DESC LIMIT 1)
SELECT COUNT(id_staff) FROM staff
SELECT COUNT(*) FROM staff
SELECT T1.id_asiantaeth, COUNT(T2.id_staff) FROM asiantaethau AS T1 INNER JOIN staff AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth GROUP BY T1.id_asiantaeth
SELECT T1.id_asiantaeth, COUNT(T2.id_staff) FROM asiantaethau AS T1 INNER JOIN staff AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth GROUP BY T1.id_asiantaeth
SELECT T1.id_asiantaeth, T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN staff AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth GROUP BY T1.id_asiantaeth ORDER BY COUNT(T2.id_staff) DESC LIMIT 1
SELECT T1.id_asiantaeth, T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN staff AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth GROUP BY T1.id_asiantaeth ORDER BY COUNT(T2.id_staff) DESC LIMIT 1
SELECT canlyniad_cyfarfod, COUNT(*) FROM cyfarfodydd GROUP BY canlyniad_cyfarfod
SELECT canlyniad_cyfarfod, COUNT(*) FROM cyfarfodydd GROUP BY canlyniad_cyfarfod
SELECT id_cleient, COUNT(*) FROM cyfarfodydd GROUP BY id_cleient
SELECT id_cleient, COUNT(*) FROM cyfarfodydd GROUP BY id_cleient
SELECT T1.math_cyfarfod, COUNT(T1.id_cleient) FROM cyfarfodydd AS T1 GROUP BY T1.math_cyfarfod
SELECT math_cyfarfod, COUNT(*) FROM cyfarfodydd GROUP BY math_cyfarfod
SELECT C.id_cyfarfod, C.canlyniad_cyfarfod, C.math_cyfarfod, CL.manylion_cleient FROM cyfarfodydd AS C JOIN cleientiaid AS CL ON C.id_cleient = CL.id_cleient
SELECT C.id_cyfarfod, C.canlyniad_cyfarfod, C.math_cyfarfod, CL.manylion_cleient FROM cyfarfodydd AS C JOIN cleientiaid AS CL ON C.id_cleient = CL.id_cleient
SELECT id_cyfarfod, COUNT(id_staff) FROM staff_mewn_cyfarfodydd GROUP BY id_cyfarfod
SELECT T1.id_cyfarfod, COUNT(T2.id_staff) FROM cyfarfodydd AS T1 INNER JOIN staff_mewn_cyfarfodydd AS T2 ON T1.id_cyfarfod = T2.id_cyfarfod GROUP BY T1.id_cyfarfod
SELECT T1.id_staff FROM staff_mewn_cyfarfodydd AS T1 JOIN cyfarfodydd AS T2 ON T1.id_cyfarfod = T2.id_cyfarfod GROUP BY T1.id_staff ORDER BY COUNT(T1.id_cyfarfod) ASC LIMIT 1
SELECT T1.id_staff FROM staff_mewn_cyfarfodydd AS T1 INNER JOIN staff AS T2 ON T1.id_staff = T2.id_staff GROUP BY T1.id_staff ORDER BY COUNT(T1.id_cyfarfod) ASC LIMIT 1
SELECT COUNT(DISTINCT T1.id_staff) FROM staff_mewn_cyfarfodydd AS T1
SELECT COUNT(DISTINCT id_staff) FROM staff_mewn_cyfarfodydd
SELECT COUNT(T1.id_staff) FROM staff AS T1 WHERE T1.id_staff NOT IN (SELECT T3.id_staff FROM staff_mewn_cyfarfodydd AS T3)
SELECT COUNT(T1.id_staff) FROM staff AS T1 LEFT JOIN staff_mewn_cyfarfodydd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.id_staff IS NULL
SELECT DISTINCT T1.id_cleient, T1.manylion_cleient FROM cleientiaid AS T1 INNER JOIN cyfarfodydd AS T2 ON T1.id_cleient = T2.id_cleient UNION SELECT DISTINCT T1.id_cleient, T1.manylion_cleient FROM cleientiaid AS T1 INNER JOIN anfonebau AS T2 ON T1.id_cleient = T2.id_cleient
SELECT DISTINCT T1.id_cleient, T1.manylion_cleient FROM cleientiaid AS T1 INNER JOIN anfonebau AS T2 ON T1.id_cleient = T2.id_cleient UNION SELECT DISTINCT T1.id_cleient, T1.manylion_cleient FROM cleientiaid AS T1 INNER JOIN cyfarfodydd AS T2 ON T1.id_cleient = T2.id_cleient
SELECT T1.id_staff, T1.manylion_staff FROM staff AS T1 INNER JOIN staff_mewn_cyfarfodydd AS T2 ON T1.id_staff = T2.id_staff GROUP BY T1.id_staff HAVING COUNT(T2.id_cyfarfod) >= 1 AND T1.manylion_staff LIKE '%s%'
SELECT T1.id_staff, T1.manylion_staff FROM staff AS T1 INNER JOIN staff_mewn_cyfarfodydd AS T2 ON T1.id_staff = T2.id_staff GROUP BY T1.id_staff HAVING COUNT(T2.id_cyfarfod) >= 1 AND T1.manylion_staff LIKE '%s%'
SELECT C.id_cleient, C.cod_sic, C.id_asiantaeth FROM cleientiaid AS C JOIN cyfarfodydd AS CF ON C.id_cleient = CF.id_cleient JOIN anfonebau AS A ON C.id_cleient = A.id_cleient GROUP BY C.id_cleient HAVING COUNT(CF.id_cyfarfod) = 1 AND COUNT(A.id_anfoneb) > 0
SELECT C.id_cleient, C.cod_sic, C.id_asiantaeth FROM cleientiaid AS C JOIN anfonebau AS A ON C.id_cleient = A.id_cleient JOIN cyfarfodydd AS CF ON C.id_cleient = CF.id_cleient GROUP BY C.id_cleient HAVING COUNT(CF.id_cyfarfod) = 1
SELECT T1.dyddiad_ac_amser_dechrau, T1.dyddiad_ac_amser_gorffen, T2.manylion_cleient, T3.manylion_staff FROM cyfarfodydd AS T1 INNER JOIN cleientiaid AS T2 ON T1.id_cleient = T2.id_cleient INNER JOIN staff AS T3 ON T1.id_cleient = T3.id_asiantaeth
SELECT T1.dyddiad_ac_amser_dechrau, T1.dyddiad_ac_amser_gorffen, T2.manylion_cleient, T3.manylion_staff FROM cyfarfodydd AS T1 INNER JOIN cleientiaid AS T2 ON T1.id_cleient = T2.id_cleient INNER JOIN staff_mewn_cyfarfodydd AS T4 ON T1.id_cyfarfod = T4.id_cyfarfod INNER JOIN staff AS T3 ON T4.id_staff = T3.id_staff
