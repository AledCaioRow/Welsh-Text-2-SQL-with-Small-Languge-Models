SELECT count(*) FROM chwaraewr WHERE enillion > 100
SELECT count(*) FROM clwb
SELECT enw FROM clwb
SELECT enw FROM clwb
SELECT rheolwr, capten FROM clwb
SELECT rheolwr, capten FROM clwb
SELECT enw FROM clwb WHERE gwneuthurwr NOT LIKE '%Nike%'
SELECT T1.enw FROM clwb AS T1 JOIN chwaraewr AS T2 WHERE T1.id_clwb = T2.id_clwb AND T1.gwneuthurwr != 'Nike'
SELECT T1.enw FROM chwaraewr AS T1 JOIN clwb AS T2 ON T1.id_clwb = T2.id_clwb WHERE T1.nifer_buddugoliaethau = (SELECT MAX(nifer_buddugoliaethau) FROM chwaraewr)
SELECT T1.enw FROM chwaraewr AS T1 JOIN clwb AS T2 ON T1.id_clwb = T2.id_clwb ORDER BY T1.nifer_buddugoliaethau DESC
SELECT enw FROM chwaraewr ORDER BY enillion DESC LIMIT 1
SELECT enw FROM chwaraewr ORDER BY enillion DESC LIMIT 1
SELECT DISTINCT gwlad FROM chwaraewr WHERE enillion > 1200000
SELECT chwaraewr.gwlad FROM chwaraewr WHERE chwaraewr.enillion > 1200000
SELECT chwaraewr.gwlad FROM chwaraewr ORDER BY chwaraewr.enillion DESC LIMIT 1
SELECT T1.gwlad FROM chwaraewr AS T1 WHERE T1.nifer_buddugoliaethau > 2 ORDER BY T1.nifer_buddugoliaethau DESC LIMIT 1
SELECT chwaraewr.enw, clwb.enw FROM chwaraewr JOIN clwb ON chwaraewr.id_clwb = clwb.id_clwb
SELECT chwaraewr.enw, clwb.enw FROM chwaraewr JOIN clwb ON chwaraewr.id_clwb = clwb.id_clwb
SELECT T1.enw FROM clwb AS T1 JOIN chwaraewr AS T2 ON T1.id_clwb = T2.id_clwb WHERE T2.nifer_buddugoliaethau > 2
SELECT DISTINCT clwb.enw FROM clwb JOIN chwaraewr ON clwb.id_clwb = chwaraewr.id_clwb WHERE chwaraewr.nifer_buddugoliaethau > 2
SELECT chwaraewr.enw FROM chwaraewr JOIN clwb ON chwaraewr.id_clwb = clwb.id_clwb WHERE clwb.rheolwr = "Sam Allardyce"
SELECT chwaraewr.enw FROM chwaraewr JOIN clwb ON chwaraewr.id_clwb = clwb.id_clwb WHERE clwb.capten = 'Sam Allardyce'
SELECT T1.enw FROM clwb AS T1 JOIN chwaraewr AS T2 ON T1.id_clwb = T2.id_clwb GROUP BY T1.enw
SELECT DISTINCT enw FROM clwb
SELECT T1.gwneuthurwr, COUNT(T2.id_clwb) AS nifer_clybiau FROM clwb AS T1 INNER JOIN chwaraewr AS T2 ON T1.id_clwb = T2.id_clwb GROUP BY T1.gwneuthurwr
SELECT count(*) FROM chwaraewr WHERE gwneuthurwr = (SELECT gwneuthurwr FROM clwb)
SELECT DISTINCT gwneuthurwr FROM clwb
SELECT T1.gwneuthurwr FROM clwb AS T1 JOIN chwaraewr AS T2 ON T1.id_clwb = T2.id_clwb GROUP BY T1.gwneuthurwr ORDER BY COUNT(T2.id_chwaraewr) DESC LIMIT 1
SELECT gwneuthurwr FROM clwb GROUP BY gwneuthurwr HAVING count(id_clwb) > 1
SELECT gwneuthurwr FROM clwb GROUP BY gwneuthurwr HAVING count(id_clwb) > 1
SELECT DISTINCT gwlad FROM chwaraewr GROUP BY gwlad HAVING count(*) > 1
SELECT DISTINCT gwlad FROM chwaraewr GROUP BY gwlad HAVING count(*) > 1
SELECT T1.enw FROM clwb AS T1 WHERE T1.id_clwb NOT IN (SELECT id_clwb FROM chwaraewr)
SELECT T1.enw FROM clwb AS T1 WHERE T1.id_clwb NOT IN (SELECT id_clwb FROM chwaraewr)
SELECT chwaraewr.gwlad FROM chwaraewr WHERE chwaraewr.enillion > 1400000 AND chwaraewr.enillion < 1100000
SELECT DISTINCT gwlad FROM chwaraewr WHERE enillion > 1400000 UNION ALL SELECT DISTINCT gwlad FROM chwaraewr WHERE enillion < 1100000
SELECT count(DISTINCT gwlad) FROM chwaraewr
SELECT count(DISTINCT gwlad) FROM chwaraewr
SELECT enillion FROM chwaraewr WHERE gwlad = "Awstralia" OR gwlad = "Zimbabwe"
SELECT enillion FROM chwaraewr WHERE gwlad IN ('Awstralia', 'Zimbabwe')
SELECT C.id_cwsmer, C.enw_cyntaf_cwsmer, C.cyfenw_cwsmer FROM cwsmeriaid AS C JOIN archebion AS A ON C.id_cwsmer = A.id_cwsmer GROUP BY C.id_cwsmer HAVING A.id_cwsmer > 2 AND eitemau_archeb.id_cwsmer > 3
SELECT c.id_cwsmer, c.enw_cyntaf_cwsmer, c.cyfenw_cwsmer FROM cwsmeriaid AS c JOIN archebion AS a ON c.id_cwsmer = a.id_cwsmer GROUP BY c.id_cwsmer HAVING COUNT(a.id_archeb) > 2 AND COUNT(e.id_eitem_archeb) >= 3
SELECT T1.id_archeb, T1.cod_statws_archeb, COUNT(T2.id_cynnyrch) FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb GROUP BY T1.id_archeb, T1.cod_statws_archeb
SELECT cynhyrchion.enw_cynnyrch, archebion.id_archeb, archebion.cod_statws_archeb FROM cynhyrchion INNER JOIN eitemau_archeb ON cynhyrchion.id_cynnyrch = eitemau_archeb.id_cynnyrch INNER JOIN archebion ON eitemau_archeb.id_archeb = archebion.id_archeb
SELECT T1.dyddiad_gosod_archeb FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb GROUP BY T1.id_archeb HAVING count(T2.id_eitem_archeb) > 1
SELECT max(dyddiad_gosod_archeb) FROM archebion UNION SELECT max(dyddiad_llwyth) FROM llwythi WHERE id_llwyth IN (SELECT id_llwyth FROM eitemau_llwyth)
SELECT T1.enw_cyntaf_cwsmer, T1.llythyren_ganol_cwsmer, T1.cyfenw_cwsmer FROM cwsmeriaid AS T1 INNER JOIN archebion AS T2 ON T1.id_cwsmer = T2.id_cwsmer
SELECT T1.enw_cyntaf_cwsmer, T1.cyfenw_cwsmer FROM cwsmeriaid AS T1 WHERE NOT EXISTS ( SELECT 1 FROM archebion AS T2 )
SELECT T1.id_cynnyrch, T1.enw_cynnyrch, T1.pris_cynnyrch, T1.lliw_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch GROUP BY T1.id_cynnyrch, T1.enw_cynnyrch, T1.pris_cynnyrch, T1.lliw_cynnyrch HAVING COUNT(T2.id_eitem_archeb) >= 2
SELECT id_cynnyrch, enw_cynnyrch, pris_cynnyrch, lliw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch IN (SELECT id_cynnyrch FROM eitemau_archeb GROUP BY id_cynnyrch HAVING COUNT(id_eitem_archeb) < 2)
SELECT T1.id_archeb, T1.dyddiad_gosod_archeb FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb GROUP BY T1.id_archeb HAVING count(T2.id_eitem_archeb) >= 2
SELECT id_archeb, dyddiad_gosod_archeb FROM archebion WHERE archebion.id_cwsmer IN (SELECT id_cwsmer FROM cwsmeriaid) GROUP BY id_archeb HAVING COUNT(id_cynnyrch) >= 2
SELECT c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch FROM cynhyrchion AS c JOIN eitemau_archeb AS e ON c.id_cynnyrch = e.id_cynnyrch GROUP BY c.id_cynnyrch ORDER BY COUNT(e.id_eitem_archeb) DESC LIMIT 1
SELECT T1.id_cynnyrch, T1.enw_cynnyrch, T1.pris_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch WHERE T2.cod_statws_eitem_archeb = 'mae'
SELECT archebion.id_archeb, SUM(cynhyrchion.pris_cynnyrch) FROM archebion JOIN eitemau_archeb ON archebion.id_archeb = eitemau_archeb.id_archeb JOIN cynhyrchion ON eitemau_archeb.id_cynnyrch = cynhyrchion.id_cynnyrch GROUP BY archebion.id_archeb ORDER BY SUM(cynhyrchion.pris_cynnyrch) DESC LIMIT 1
SELECT SUM(eitemau_archeb.pris_eitem_archeb) FROM eitemau_archeb JOIN cynhyrchion ON eitemau_archeb.id_cynnyrch = cynhyrchion.id_cynnyrch ORDER BY eitemau_archeb.pris_eitem_archeb DESC LIMIT 1
SELECT cod_dull_talu FROM dulliau_talu_cwsmer GROUP BY cod_dull_talu ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_dull_talu FROM dulliau_talu_cwsmer GROUP BY cod_dull_talu ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.enw_cynnyrch, COUNT(d.id_cwsmer) AS nifer FROM cynhyrchion AS c JOIN eitemau_archeb AS e ON c.id_cynnyrch = e.id_cynnyrch JOIN archebion AS a ON e.id_archeb = a.id_archeb JOIN cwsmeriaid AS cws ON a.id_cwsmer = cws.id_cwsmer JOIN dulliau_talu_cwsmer AS d ON cws.id_cwsmer = d.id_cwsmer GROUP BY c.enw_cynnyrch
SELECT cynhyrchion.enw_cynnyrch FROM cynhyrchion JOIN dulliau_talu_cwsmer ON cynhyrchion.id_cynnyrch = dulliau_talu_cwsmer.id_cynnyrch JOIN cwsmeriaid ON dulliau_talu_cwsmer.id_cwsmer = cwsmeriaid.id_cwsmer
SELECT COUNT(id_archeb) FROM archebion GROUP BY id_cwsmer
SELECT COUNT(T1.id_archeb) FROM archebion AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer
SELECT c.enw_cyntaf_cwsmer, c.llythyren_ganol_cwsmer, c.cyfenw_cwsmer, d.cod_dull_talu FROM cwsmeriaid AS c JOIN dulliau_talu_cwsmer AS d ON c.id_cwsmer = d.id_cwsmer
SELECT cwsmeriaid.enw_cyntaf_cwsmer, cwsmeriaid.llythyren_ganol_cwsmer, cwsmeriaid.cyfenw_cwsmer, dulliau_talu_cwsmer.cod_dull_talu FROM cwsmeriaid JOIN dulliau_talu_cwsmer ON cwsmeriaid.id_cwsmer = dulliau_talu_cwsmer.id_cwsmer
SELECT cod_statws_anfoneb, dyddiad_anfoneb, dyddiad_llwyth FROM anfonebau JOIN llwythi ON anfonebau.rhif_anfoneb = llwythi.rhif_anfoneb
SELECT cod_statws_anfoneb, dyddiad_anfoneb, dyddiad_llwyth FROM anfonebau JOIN llwythi ON anfonebau.rhif_anfoneb = llwythi.rhif_anfoneb
SELECT T1.enw_cynnyrch FROM cynhyrchion AS T1 INNER JOIN eitemau_llwyth AS T2 ON T1.id_cynnyrch = T2.id_eitem_archeb INNER JOIN llwythi AS T3 ON T2.id_llwyth = T3.id_llwyth
SELECT cynhyrchion.enw_cynnyrch, archebion.dyddiad_gosod_archeb FROM cynhyrchion JOIN eitemau_archeb ON cynhyrchion.id_cynnyrch = eitemau_archeb.id_cynnyrch JOIN archebion ON eitemau_archeb.id_archeb = archebion.id_archeb
SELECT eitemau_archeb.cod_statws_eitem_archeb, llwythi.rhif_olrhain_llwyth FROM eitemau_archeb JOIN llwythi ON eitemau_archeb.id_archeb = llwythi.id_archeb
SELECT eitemau_archeb.cod_statws_eitem_archeb, llwythi.rhif_olrhain_llwyth FROM eitemau_archeb JOIN llwythi ON eitemau_archeb.id_archeb = llwythi.id_archeb
SELECT T1.enw_cynnyrch, T2.lliw_eitemau FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch WHERE T2.cod_statws_eitem_archeb = 'cloddio'
SELECT T1.enw_cynnyrch, T1.lliw_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch WHERE T2.cod_statws_eitem_archeb = 'cloddio'
SELECT T1.enw_cynnyrch, T1.pris_cynnyrch, T1.disgrifiad_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch JOIN archebion AS T3 ON T2.id_archeb = T3.id_archeb JOIN cwsmeriaid AS T4 ON T3.id_cwsmer = T4.id_cwsmer WHERE T4.enw_cyntaf_cwsmer = 'Benyw'
SELECT cynhyrchion.enw_cynnyrch, cynhyrchion.pris_cynnyrch, cynhyrchion.disgrifiad_cynnyrch FROM cynhyrchion JOIN dyliau_talu_cwsmer ON cynhyrchion.id_cynnyrch = dyliau_talu_cwsmer.id_cynnyrch JOIN cwsmeriaid ON dyliau_talu_cwsmer.id_cwsmer = cwsmeriaid.id_cwsmer WHERE cwsmeriaid.enw_cyntaf_cwsmer = 'Benyw'
SELECT T1.cod_statws_anfoneb FROM anfonebau AS T1 INNER JOIN archebion AS T2 ON T1.rhif_anfoneb = T2.rhif_anfoneb WHERE T2.cod_statws_archeb != 'cloddio'
SELECT T1.cod_statws_anfoneb FROM anfonebau AS T1 INNER JOIN archebion AS T2 ON T1.rhif_anfoneb = T2.rhif_anfoneb WHERE T2.cod_statws_archeb != 'Cludwyd'
SELECT T1.id_archeb, T1.dyddiad_gosod_archeb, SUM(cynhyrchion.pris_cynnyrch) AS "cyfanswm cost" FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb JOIN cynhyrchion AS cynhyrchion ON T2.id_cynnyrch = cynhyrchion.id_cynnyrch GROUP BY T1.id_archeb, T1.dyddiad_gosod_archeb
SELECT id_archeb, dyddiad_gosod_archeb, sum(pris_cynnyrch) FROM archebion AS a JOIN eitemau_archeb AS b ON a.id_archeb = b.id_archeb JOIN cynhyrchion AS c ON b.id_cynnyrch = c.id_cynnyrch GROUP BY id_archeb, dyddiad_gosod_archeb
SELECT C.enw_cyntaf_cwsmer FROM cwsmeriaid AS C JOIN archebion AS A ON C.id_cwsmer = A.id_cwsmer
SELECT DISTINCT cwsmeriaid.enw_cyntaf_cwsmer FROM cwsmeriaid JOIN archebion ON cwsmeriaid.id_cwsmer = archebion.id_cwsmer
SELECT T1.enw_cynnyrch FROM cynhyrchion AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch
SELECT DISTINCT cod_statws_eitem_archeb FROM eitemau_archeb
SELECT DISTINCT cod_dull_talu FROM dulliau_talu_cwsmer
SELECT DISTINCT cod_dull_talu FROM dulliau_talu_cwsmer
SELECT cyfeiriad_e_bost, enw_mewngofnodi, cyfrinair_mewngofnodi FROM cwsmeriaid WHERE rhif_ffon LIKE '%.+12%'
SELECT enw_cyntaf_cwsmer, cyfeiriad_e_bost FROM cwsmeriaid WHERE rhif_ffon LIKE '+12%'
SELECT T1.enw_cynnyrch, T1.pris_cynnyrch FROM cynhyrchion AS T1 WHERE T1.enw_cynnyrch LIKE '%Dell%'
SELECT pris_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE '%Dell%'
SELECT enw_cynnyrch, pris_cynnyrch, maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion)
SELECT maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion)
SELECT COUNT(T1.id_cynnyrch) FROM cynhyrchion AS T1 LEFT JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch WHERE T2.id_eitem_archeb IS NULL
SELECT count(*) FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT id_cynnyrch FROM archebion)
SELECT cwsmeriaid FROM cwsmeriaid WHERE id_cwsmer NOT IN ( SELECT id_cwsmer FROM dulliau_talu_cwsmer )
SELECT cwsmeriaid FROM cwsmeriaid WHERE id_cwsmer NOT IN ( SELECT id_cwsmer FROM dulliau_talu_cwsmer )
SELECT cod_statws_archeb, dyddiad_gosod_archeb FROM archebion
SELECT cod_statws_archeb, dyddiad_gosod_archeb FROM archebion
SELECT "cyfeiriad_e_bost", "tref_dinas", "sir", "gwlad" FROM cwsmeriaid WHERE gwlad = 'USA'
SELECT cwsmeriaid.cyfeiriad_e_bost, cwsmeriaid.tref_dinas, cwsmeriaid.sir, cwsmeriaid.gwlad FROM cwsmeriaid WHERE cwsmeriaid.gwlad = 'United States'
SELECT cwsmeriaid.enw_cyntaf_cwsmer, cynhyrchion.enw_cynnyrch FROM cwsmeriaid JOIN cynhyrchion ON cynhyrchion.id_cynnyrch = eitemau_archeb.id_cynnyrch
SELECT cwsmeriaid.enw_cyntaf_cwsmer, STRING_AGG(cynhyrchion.enw_cynnyrch, ', ') FROM cwsmeriaid JOIN dulliau_talu_cwsmer ON cwsmeriaid.id_cwsmer = dulliau_talu_cwsmer.id_cwsmer JOIN eitemau_archeb ON dulliau_talu_cwsmer.cod_dull_talu = eitemau_archeb.id_eitem_archeb JOIN cynhyrchion ON eitemau_archeb.id_cynnyrch = cynhyrchion.id_cynnyrch GROUP BY cwsmeriaid.enw_cyntaf_cwsmer
SELECT eitemau_llwyth.id_llwyth FROM eitemau_llwyth INNER JOIN llwythi ON eitemau_llwyth.id_llwyth = llwythi.id_llwyth
SELECT T1.enw_cynnyrch FROM cynhyrchion AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch
SELECT SUM(pris_cynnyrch) FROM cynhyrchion
SELECT T1.enw_cynnyrch, T1.pris_cynnyrch FROM cynhyrchion AS T1
SELECT sum(pris_cynnyrch) FROM cynhyrchion WHERE id_cynnyrch IN ( SELECT id_eitem_archeb FROM eitemau_archeb )
SELECT T1.enw_cynnyrch, T1.pris_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch
SELECT cwsmeriaid.cyfeiriad_e_bost, cwsmeriaid.tref_dinas, cwsmeriaid.sir FROM cwsmeriaid ORDER BY cwsmeriaid.cod_rhyw LIMIT 1
SELECT DISTINCT cwsmeriaid.cyfeiriad_e_bost, cwsmeriaid.tref_dinas, cwsmeriaid.sir, cwsmeriaid.gwlad FROM cwsmeriaid JOIN archebion ON cwsmeriaid.id_cwsmer = archebion.id_cwsmer
SELECT T1.dyddiad_gosod_archeb FROM archebion AS T1 JOIN dulliau_talu_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer HAVING COUNT(T2.id_cwsmer) >= 2
SELECT T1.dyddiad_gosod_archeb FROM archebion AS T1 JOIN dulliau_talu_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer HAVING COUNT(T2.id_cwsmer) >= 2
SELECT cod_statws_archeb FROM archebion ORDER BY id_archeb DESC LIMIT 1
SELECT cod_statws_archeb FROM archebion GROUP BY cod_statws_archeb ORDER BY count(*) DESC LIMIT 1
SELECT id_cynnyrch, disgrifiad_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > 3.00
SELECT id_cynnyrch, disgrifiad_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > 3.00
SELECT anfonebau.rhif_anfoneb, anfonebau.dyddiad_anfoneb FROM anfonebau JOIN llwythi ON anfonebau.rhif_anfoneb = llwythi.rhif_anfoneb GROUP BY anfonebau.rhif_anfoneb HAVING count(llwythi.id_llwyth) >= 2
SELECT anfonebau.*, llwythi.* FROM anfonebau JOIN llwythi ON anfonebau.rhif_anfoneb = llwythi.rhif_anfoneb GROUP BY anfonebau.rhif_anfoneb HAVING count(*) >= 2
SELECT rhif_olrhain_llwyth, dyddiad_llwyth FROM llwythi
SELECT rhif_olrhain_llwyth, dyddiad_llwyth FROM llwythi
SELECT enw_cynnyrch, lliw_cynnyrch, disgrifiad_cynnyrch, maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch < (SELECT MAX(pris_cynnyrch) FROM cynhyrchion)
SELECT enw_cynnyrch, lliw_cynnyrch, disgrifiad_cynnyrch, maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch = (SELECT MAX(pris_cynnyrch) FROM cynhyrchion)
SELECT enw FROM cyfarwyddwr WHERE oedran > (SELECT AVG(oedran) FROM cyfarwyddwr)
SELECT enw FROM cyfarwyddwr ORDER BY oedran ASC LIMIT 1
SELECT count(*) FROM sianel WHERE enw = 'bbc'
SELECT count(*) FROM sianel WHERE sianel_ddaearol_ddigidol IS NOT NULL
SELECT teitl FROM rhaglen ORDER BY blwyddyn_dechrau DESC LIMIT 1
SELECT c.enw FROM cyfarwyddwr AS c JOIN rhaglen AS r ON c.id_cyfarwyddwr = r.id_cyfarwyddwr GROUP BY c.id_cyfarwyddwr ORDER BY COUNT(r.id_rhaglen) DESC LIMIT 1
SELECT T1.enw, T1.oedran FROM cyfarwyddwr AS T1 JOIN rhaglen AS T2 ON T1.id_cyfarwyddwr = T2.id_cyfarwyddwr GROUP BY T1.id_cyfarwyddwr ORDER BY COUNT(T2.id_rhaglen) DESC LIMIT 1
SELECT teitl FROM rhaglen ORDER BY blwyddyn_dechrau DESC LIMIT 1
SELECT DISTINCT s.enw FROM sianel AS s JOIN rhaglen AS r ON s.id_sianel = r.id_sianel GROUP BY s.enw HAVING COUNT(r.id_rhaglen) > 1
SELECT s.enw, COUNT(r.id_sianel) AS nifer_rhaglenni FROM sianel AS s JOIN rhaglen AS r ON s.id_sianel = r.id_sianel GROUP BY s.enw
SELECT count(*) FROM sianel WHERE id_sianel NOT IN (SELECT id_sianel FROM rhaglen)
SELECT T1.enw FROM cyfarwyddwr AS T1 JOIN rhaglen AS T2 ON T1.id_cyfarwyddwr = T2.id_cyfarwyddwr WHERE T2.teitl = 'Dracula'
SELECT sianel.enw FROM sianel JOIN gweinyddiaeth_cyfarwyddwr ON sianel.id_sianel = gweinyddiaeth_cyfarwyddwr.id_sianel GROUP BY sianel.enw ORDER BY COUNT(gweinyddiaeth_cyfarwyddwr.id_cyfarwyddwr) DESC LIMIT 1
SELECT enw FROM cyfarwyddwr WHERE oedran BETWEEN 30 AND 60
SELECT s.enw FROM sianel AS s JOIN rhaglen AS r ON s.id_sianel = r.id_sianel JOIN cyfarwyddwr AS c ON r.id_cyfarwyddwr = c.id_cyfarwyddwr WHERE c.oedran > 60 OR c.oedran < 40
SELECT s.enw FROM sianel AS s JOIN gweinyddiaeth_cyfarwyddwr AS gw ON s.id_sianel = gw.id_sianel WHERE gw.air_cyfarwyddwr_cyntaf = 'Hank Baskett'
SELECT count(*) FROM radio
SELECT "trosglwyddydd" FROM "radio" WHERE "erp_kw" LIKE "%1000%"
SELECT sioe_deledu.enw_sioe_deledu, sioe_deledu_sianel_dinas.dyddiad_darlledu_gwreiddiol FROM sioe_deledu JOIN sioe_deledu_sianel_dinas ON sioe_deledu.id_sioe_deledu = sioe_deledu_sianel_dinas.id_sioe_deledu
SELECT DISTINCT s.enw_gorsaf FROM sianel_dinas AS s JOIN radio AS r ON s.id_radio = r.id_radio WHERE s.cysylltiad != "ABC"
SELECT trosglwyddydd FROM radio WHERE erp_kw > 150 OR erp_kw < 30
SELECT trosglwyddydd FROM radio ORDER BY erp_kw DESC LIMIT 1
SELECT MAX(erp_kw) FROM radio
SELECT id_sianel_dinas, COUNT(*) AS "nifer y sianeli dinas" FROM sianel_dinas GROUP BY id_sianel_dinas
SELECT cysylltiad FROM sianel_dinas GROUP BY cysylltiad ORDER BY COUNT(*) DESC LIMIT 1
SELECT cysylltiad FROM sianel_dinas WHERE id_sianel_dinas IN (SELECT id_sianel_dinas FROM sioe_deledu_sianel_dinas GROUP BY id_sianel_dinas HAVING COUNT(*) > 3)
SELECT DISTINCT s.dinas, r.enw_gorsaf FROM sianel_dinas AS s JOIN radio AS r ON s.id_radio = r.id WHERE s.ar_lein = 'yn_eiddo_ers' ORDER BY r.enw_gorsaf
SELECT T1.trosglwyddydd, T2.dinas FROM radio AS T1 JOIN radio_sianel_dinas AS T3 ON T1.id_radio = T3.id_radio JOIN sianel_dinas AS T2 ON T3.id_sianel_dinas = T2.id
SELECT r.trosglwyddydd, sd.dinas AS enw_gorsaf FROM radio AS r JOIN radio_sianel_dinas AS rsd ON r.id_radio = rsd.id_radio JOIN sianel_dinas AS sd ON rsd.id_sianel_dinas = sd.id ORDER BY r.erp_kw DESC
SELECT T1.trosglwyddydd, COUNT(T2.id_sianel_dinas) FROM radio AS T1 JOIN radio_sianel_dinas AS T2 GROUP BY T1.trosglwyddydd
SELECT trosglwyddydd FROM radio WHERE id_sianel_dinas IS NULL
SELECT model FROM cerbyd WHERE cyflymder_brig = (SELECT max(cyflymder_brig) FROM cerbyd WHERE pwer > 6000)
SELECT model FROM cerbyd WHERE pwer > 6000 ORDER BY cyflymder_brig DESC LIMIT 1
SELECT T1.enw FROM gyrrwr AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T1.dinasyddiaeth = 'Yr Unol Daleithiau'
SELECT enw FROM gyrwr WHERE dinasyddiaeth = 'Yr Unol Daleithiau'
SELECT R(id_gyrrwr) AS n, R(id_cerbyd) AS id_cerbyd FROM gyrrwr_cerbyd GROUP BY id_gyrrwr ORDER BY n DESC LIMIT 1
SELECT count(id_gyrrwr), enw FROM gyrrwr GROUP BY enw ORDER BY count(id_gyrrwr) DESC LIMIT 1
SELECT max(pwer) AS "Pŵer mwyaf", sum(pwer) AS "Pŵer cyfartalog" FROM cerbyd WHERE adeiladwr = 'Zhuzhou'
SELECT max(pwer) AS pwer_mwyaf, sum(pwer) AS pwer_cyfartalog FROM cerbyd WHERE adeiladwr = 'Zhuzhou'
SELECT cerbyd.id_cerbyd FROM cerbyd JOIN gyrrwr_cerbyd ON cerbyd.id_cerbyd = gyrrwr_cerbyd.id_cerbyd GROUP BY cerbyd.id_cerbyd ORDER BY COUNT(gyrrwr_cerbyd.id_gyrrwr) ASC LIMIT 1
SELECT c.model FROM cerbyd AS c JOIN gyrrwr_cerbyd AS gc ON c.id_cerbyd = gc.id_cerbyd GROUP BY c.model ORDER BY COUNT(gc.id_gyrrwr) LIMIT 1
SELECT T1.cyflymder_brig, T1.pwer FROM cerbyd AS T1 JOIN gyrrwyr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd WHERE T1.blwyddyn_adeiladu = '1996'
SELECT cyflymder_brig, pwer FROM cerbyd WHERE blwyddyn_adeiladu = '1996'
SELECT T1.blwyddyn_adeiladu, T1.model, T1.adeiladwr FROM cerbyd AS T1
SELECT "blwyddyn_adeiladu", "model", "adeiladwr" FROM "cerbyd"
SELECT COUNT(T1.id_gyrrwr) FROM gyrrwr_cerbyd AS T1 JOIN cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd WHERE T2.blwyddyn_adeiladu = '2012'
SELECT count(DISTINCT id_gyrrwr) FROM gyrrwr_cerbyd WHERE id_cerbyd IN (SELECT id_cerbyd FROM cerbyd WHERE blwyddyn_adeiladu = '2012')
SELECT count(id_gyrrwr) FROM gyrrwr WHERE cyfres_rasio = 'NASCAR'
SELECT count(id_gyrrwr) FROM gyrrwr WHERE cyfres_rasio = 'NASCAR'
SELECT AVG(cyflymder_brig) FROM cerbyd
SELECT SUM(cyflymder_brig) FROM cerbyd
SELECT DISTINCT T1.enw FROM gyrrwr AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr JOIN cerbyd AS T3 ON T2.id_cerbyd = T3.id_cerbyd WHERE T3.pwer > 5000
SELECT T1.enw FROM gyrrwr AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr JOIN cerbyd AS T3 ON T2.id_cerbyd = T3.id_cerbyd WHERE T3.pwer > 5000
SELECT model FROM cerbyd WHERE cyfanswm_cynhyrchu > '100' OR cyflymder_brig > 150
SELECT model FROM cerbyd WHERE cyfanswm_cynhyrchu > '100' OR cyflymder_brig > 150
SELECT DISTINCT model, blwyddyn_adeiladu FROM cerbyd WHERE model LIKE 'DJ%'
SELECT model, blwyddyn_adeiladu FROM cerbyd WHERE model LIKE '%DJ%'
SELECT model FROM cerbyd WHERE id_gyrrwr IS NULL
SELECT model FROM cerbyd WHERE model IS NOT NULL
SELECT T1.id_cerbyd, T1.model FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd WHERE T2.id_gyrrwr IN (SELECT id_gyrrwr FROM gyrrwr WHERE enw = 'Ziyang') GROUP BY T1.id_cerbyd, T1.model HAVING COUNT(T2.id_gyrrwr) >= 2
SELECT DISTINCT cerbyd.model FROM cerbyd JOIN gyrrwr_cerbyd ON cerbyd.id_cerbyd = gyrrwr_cerbyd.id_cerbyd WHERE gyrrwr_cerbyd.id_gyrrwr IN (SELECT id_gyrrwr FROM gyrrwr GROUP BY id_gyrrwr HAVING COUNT(*) >= 2) OR cerbyd.adeiladwr = 'Ziyang'
SELECT T1.id_cerbyd, T1.model FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd WHERE T2.id_gyrrwr IN (SELECT id_gyrrwr FROM gyrrwr WHERE enw = 'Jeff Gordon') GROUP BY T1.id_cerbyd, T1.model HAVING count(T2.id_gyrrwr) > 2
SELECT T1.model FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd WHERE T2.id_gyrrwr IN (SELECT id_gyrrwr FROM gyrrwr WHERE enw = 'Jeff Gordon')
SELECT COUNT(T1.id_cerbyd) FROM cerbyd AS T1 INNER JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd WHERE T1.cyflymder_brig = ( SELECT MAX(cyflymder_brig) FROM cerbyd )
SELECT COUNT(T1.id_cerbyd) FROM cerbyd AS T1 WHERE T1.cyflymder_brig = ( SELECT MAX(cyflymder_brig) FROM cerbyd )
SELECT enw FROM gyrwr
SELECT T1.enw FROM gyrrwr AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr
SELECT count(T1.id_gyrrwr) FROM gyrrwr_cerbyd AS T1 JOIN gyrrwr AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T2.cyfres_rasio IS NOT NULL
SELECT COUNT(DISTINCT id_gyrrwr) FROM gyrrwr_cerbyd
SELECT T1.enw, T1.dinasyddiaeth FROM gyrrwyr AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T2.id_cerbyd = (SELECT id_cerbyd FROM cerbyd WHERE model = 'DJ1')
SELECT T1.enw, T1.dinasyddiaeth FROM gyrrwr AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T2.id_cerbyd = (SELECT id_cerbyd FROM cerbyd WHERE model = 'DJ1')
SELECT count(id_gyrrwr) FROM gyrrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM gyrrwr_cerbyd)
SELECT count(id_gyrrwr) FROM gyrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM gyrrwr_cerbyd)
SELECT COUNT(*) FROM arholiadau
SELECT count(*) FROM arholiadau
SELECT DISTINCT cod_pwnc FROM arholiadau
SELECT cod_pwnc FROM arholiadau GROUP BY cod_pwnc
SELECT arholiadau.enw_arholiad FROM arholiadau WHERE cod_pwnc != "Cronfa Ddata"
SELECT dyddiad_arholiad, enw_arholiad FROM arholiadau WHERE cod_pwnc != "Cronfa Ddata"
SELECT DISTINCT dyddiad_arholiad FROM arholiadau WHERE cod_pwnc LIKE '%data%' LIMIT 10
SELECT strftime('%Y-%m-%d', dyddiad_arholiad) FROM arholiadau WHERE cod_pwnc LIKE '%data%'
SELECT cod_math_cwestiwn FROM cwestiynau
SELECT cod_math_cwestiwn, count(*) FROM cwestiynau GROUP BY cod_math_cwestiwn
SELECT T1.testun_ateb_myfyriwr FROM atebion_myfyriwr AS T1 JOIN asesiadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T1.sylwadau = 'Arferol'
SELECT T1.testun_ateb_myfyriwr FROM atebion_myfyriwr AS T1 JOIN asesiadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T1.sylwadau = "Arferol"
SELECT SUM(LENGTH(sylwadau)) FROM atebion_myfyriwr
SELECT count(sylwadau) FROM atebion_myfyriwr
SELECT T1.testun_ateb_myfyriwr FROM atebion_myfyriwr AS T1 JOIN myfyrwyr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr ORDER BY boddhaol_yn DESC
SELECT T1."enw_cyntaf" FROM myfyrwyr INNER JOIN atebion_myfyriwr ON myfyrwyr."id_myfyriwr" = atebion_myfyriwr."id_myfyriwr"
SELECT T1.enw_cyntaf, T2.dyddiad_ateb FROM myfyrwyr AS T1 JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT T1.cyfeiriad_e_bost FROM myfyrwyr AS T1 JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr ORDER BY T2.dyddiad_ateb
SELECT T1.cyfeiriad_e_bost, T2.dyddiad_ateb FROM myfyrwyr AS T1 JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT MAX(asesiad) FROM asesiadau_myfyriwr
SELECT asesiad FROM asesiadau_myfyriwr ORDER BY CAST(REPLACE(asesiad, ',', '.') AS REAL) DESC LIMIT 1
SELECT T1.enw_cyntaf FROM myfyrwyr AS T1 JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.enw_cyntaf HAVING count(T2.id_cwestiwn) >= 2
SELECT enw_cyntaf FROM myfyrwyr WHERE id_myfyriwr IN (SELECT id_myfyriwr FROM atebion_myfyriwr GROUP BY id_myfyriwr HAVING COUNT(id_cwestiwn) >= 2)
SELECT testun_ateb_dilys FROM atebion_dilys GROUP BY testun_ateb_dilys ORDER BY COUNT(testun_ateb_dilys) DESC LIMIT 1
SELECT testun_ateb_dilys FROM atebion_dilys ORDER BY testun_ateb_dilys DESC LIMIT 1
SELECT enw_cyntaf FROM myfyrwyr WHERE rhywedd_mfu != "M"
SELECT DISTINCT enw_cyntaf FROM myfyrwyr WHERE rhywedd_mfu = "M"
SELECT rhywedd_mfu, COUNT(*) FROM myfyrwyr GROUP BY rhywedd_mfu
SELECT rhywedd_myfyriwr, COUNT(id_myfyriwr) FROM myfyrwyr GROUP BY rhywedd_myfyriwr
SELECT enw_cyntaf FROM myfyrwyr WHERE rhywedd_mfu IN ("F", "M")
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu LIKE '%F%' OR rhywedd_mfu LIKE '%M%'
SELECT T1.enw_cyntaf FROM myfyrwyr AS T1 JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T2.id_ateb_myfyriwr IS NULL
SELECT enw_cyntaf FROM myfyrwyr WHERE id_ateb_myfyriwr IS NULL
SELECT T1.testun_ateb_myfyriwr FROM atebion_myfyriwr AS T1 JOIN asesiadau_myfyriwr AS T2 ON T1.id_ateb_myfyriwr = T2.id_ateb_myfyriwr WHERE T1.sylwadau LIKE '%Arferol%' OR T1.sylwadau LIKE '%Absennol%'
SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau LIKE "%Arferol%" OR sylwadau LIKE "%Absennol%"
SELECT cod_math_cwestiwn FROM cwestiynau GROUP BY cod_math_cwestiwn HAVING count(*) >= 3
SELECT cod_math_cwestiwn FROM cwestiynau GROUP BY cod_math_cwestiwn HAVING count(*) >= 3
SELECT * FROM myfyrwyr
SELECT * FROM myfyrwyr
SELECT cyfeiriadau.manylion_cyfeiriad FROM cyfeiriadau WHERE cyfeiriadau.manylion_cyfeiriad IS NOT NULL
SELECT count(*) FROM cyfeiriadau
SELECT id_cyfeiriad, manylion_cyfeiriad FROM cyfeiriadau
SELECT id_cyfeiriad, manylion_cyfeiriad FROM cyfeiriadau
SELECT enw_cynnyrch FROM cynhyrchion
SELECT count(*) FROM cynhyrchion
SELECT "cod_math_cynnyrch", "enw_cynnyrch" FROM cynhyrchion
SELECT id_cynnyrch, cod_math_cynnyrch, enw_cynnyrch FROM cynhyrchion
SELECT enw_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch = 'Monitor'
SELECT "pris_cynnyrch" FROM cynhyrchion WHERE "enw_cynnyrch" = "Monitor"
SELECT enw_cynnyrch, MAX(pris_cynnyrch) AS pris_lêf FROM cynhyrchion GROUP BY enw_cynnyrch
SELECT pris_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch DESC LIMIT 1
SELECT sum(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch = "Dillad"
SELECT sum(pris_cynnyrch) FROM cynhyrchion
SELECT T1.enw_cynnyrch FROM cynhyrchion AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch WHERE T1.enw_cynnyrch LIKE 'Caledwedd%'
SELECT COUNT(T1.id_cynnyrch) FROM cynhyrchion AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch WHERE T1.enw_cynnyrch = 'Caledwedd'
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > cyfartaledd
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion)
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch LIKE 'Caledwedd%')
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion)
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch LIKE 'Dillad%' ORDER BY pris_cynnyrch DESC LIMIT 1
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Dillad'
SELECT id_cynnyrch, enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch DESC LIMIT 1
SELECT id_cynnyrch, enw_cynnyrch FROM cynhyrchion
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch DESC
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch
SELECT "enw_cynnyrch" FROM "cynhyrchion" WHERE "pris_cynnyrch" <= 100
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch LIKE "...Caledwedd" ORDER BY pris_cynnyrch ASC
SELECT cod_math_cynnyrch, count(*) FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT DISTINCT cod_math_cynnyrch FROM cynhyrchion
SELECT cod_math_cynnyrch, sum(pris_cynnyrch) FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT cod_math_cynnyrch, AVG(pris_cynnyrch) FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch HAVING count(*) >= 2
SELECT T1.enw_cynnyrch FROM cynhyrchion AS T1 INNER JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch GROUP BY T1.enw_cynnyrch HAVING COUNT(T2.id_cynnyrch) >= 2
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY pris_cynnyrch DESC LIMIT 1
SELECT COUNT(DISTINCT cwsmeriaid.id_cwsmer) FROM cwsmeriaid
SELECT count(*) FROM cwsmeriaid
SELECT id_cwsmer, enw_cwsmer FROM cwsmeriaid
SELECT id_cwsmer, enw_cwsmer FROM cwsmeriaid
SELECT cwsmeriaid.cyfeiriad_cwsmer, cwsmeriaid.ffon_cwsmer, cwsmeriaid.e_bost_cwsmer FROM cwsmeriaid WHERE cwsmeriaid.enw_cwsmer = 'Jeromy'
SELECT cwsmeriaid.cyfeiriad_cwsmer, cwsmeriaid.ffon_cwsmer, cwsmeriaid.e_bost_cwsmer FROM cwsmeriaid JOIN cynhyrchion ON cwsmeriaid.id_cwsmer = cynhyrchion.id_cynnyrch WHERE cwsmeriaid.enw_cwsmer = 'Jeromy'
SELECT cod_dull_talu, COUNT(id_cwsmer) FROM cwsmeriaid GROUP BY cod_dull_talu
SELECT COUNT(DISTINCT cwsmeriaid.id_cwsmer) FROM cwsmeriaid INNER JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer
SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY COUNT(*) DESC LIMIT 1
SELECT enw_cwsmer FROM cwsmeriaid GROUP BY cod_dull_talu HAVING count(id_cwsmer) = (SELECT min(count(id_cwsmer)) FROM cwsmeriaid GROUP BY cod_dull_talu)
SELECT enw_cwsmer FROM cwsmeriaid GROUP BY enw_cwsmer HAVING MIN(cod_dull_talu) = (SELECT MIN(cod_dull_talu) FROM cwsmeriaid)
SELECT cwsmeriaid.cod_dull_talu, cwsmeriaid.rhif_cwsmer FROM cwsmeriaid WHERE cwsmeriaid.enw_cwsmer = 'Jeromy'
SELECT T1.cod_dull_talu, T1.rhif_cwsmer FROM cwsmeriaid AS T1 JOIN archebion_cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer WHERE T1.enw_cwsmer = 'Jeromy'
SELECT DISTINCT cod_dull_talu FROM cwsmeriaid
SELECT DISTINCT cod_dull_talu FROM cwsmeriaid
SELECT "id_cynnyrch", "enw_cynnyrch" FROM cynhyrchion
SELECT cynhyrchion.id_cynnyrch, cynhyrchion.enw_cynnyrch FROM cynhyrchion
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch HAVING count(*) = (SELECT min(count(*)) FROM cynhyrchion GROUP BY cod_math_cynnyrch)
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch HAVING count(*) = (SELECT count(*) FROM cynhyrchion) / 2
SELECT count(*) FROM archebion_cwsmeriaid
SELECT count(*) FROM archebion_cwsmeriaid
SELECT * FROM archebion_cwsmeriaid WHERE id_cwsmer = (SELECT id_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = 'Jeromy')
SELECT T1.id_archeb, T1.dyddiad_archeb, T1.cod_statws_archeb FROM archebion_cwsmeriaid AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer WHERE T2.enw_cwsmer = 'Jeromy'
SELECT cwsmeriaid, enw_cwsmer, COUNT(id_cwsmer) AS nifer_archebion FROM cwsmeriaid GROUP BY cwsmeriaid, enw_cwsmer
SELECT cwsmeriaid, id_cwsmer, COUNT(id_archeb) AS nifer_archebion_wnaed FROM cwsmeriaid INNER JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer GROUP BY cwsmeriaid, id_cwsmer
SELECT cwsmeriaid, enw_cwsmer, ffon_cwsmer, e_bost_cwsmer FROM cwsmeriaid GROUP BY cwsmeriaid ORDER BY COUNT(id_archeb) DESC LIMIT 1
SELECT c.id_cwsmer, c.enw_cwsmer, c.ffon_cwsmer, c.e_bost_cwsmer FROM cwsmeriaid AS c JOIN archebion_cwsmeriaid AS a ON c.id_cwsmer = a.id_cwsmer GROUP BY c.id_cwsmer ORDER BY COUNT(a.id_archeb) DESC LIMIT 1
SELECT cod_statws_archeb, count(*) FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb
SELECT id_archeb FROM archebion_cwsmeriaid
SELECT cod_statws_archeb FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY count(*) DESC LIMIT 1
SELECT cod_statws_archeb FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY count(*) DESC LIMIT 1
SELECT COUNT(id_cwsmer) FROM cwsmeriaid WHERE id_cwsmer NOT IN ( SELECT id_cwsmer FROM archebion_cwsmeriaid )
SELECT count(id_cwsmer) FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion_cwsmeriaid)
SELECT enw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT id_cynnyrch FROM eitemau_archeb)
SELECT enw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT id_cynnyrch FROM eitemau_archeb)
SELECT T1.enw_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch WHERE T1.enw_cynnyrch = 'Monitor'
SELECT count(*) FROM eitemau_archeb AS a WHERE a.id_cynnyrch = (SELECT id_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch = 'Monitor')
SELECT COUNT(DISTINCT cwsmeriaid.id_cwsmer) FROM cwsmeriaid JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer JOIN eitemau_archeb ON archebion_cwsmeriaid.id_archeb = eitemau_archeb.id_archeb JOIN cynhyrchion ON eitemau_archeb.id_cynnyrch = cynhyrchion.id_cynnyrch WHERE cynhyrchion.enw_cynnyrch = 'Monitor'
SELECT count(DISTINCT cwsmeriaid.id_cwsmer) FROM cwsmeriaid JOIN eitemau_archeb ON cwsmeriaid.id_cwsmer = eitemau_archeb.id_cwsmer WHERE eitemau_archeb.id_cynnyrch = (SELECT id_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch = 'Monitor')
SELECT count(id_cwsmer) FROM cwsmeriaid WHERE id_cwsmer IN (SELECT id_cwsmer FROM archebion_cwsmeriaid)
SELECT count(DISTINCT cwsmeriaid.id_cwsmer) FROM cwsmeriaid
SELECT cwsmeriaid FROM cwsmeriaid WHERE id_cwsmer IS NOT NULL
SELECT cwsmeriaid FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion_cwsmeriaid)
SELECT dyddiad_archeb, id_archeb FROM archebion_cwsmeriaid WHERE maint_archeb LIKE '%6' OR (maint_archeb LIKE '%3' AND id_cynnyrch IN (SELECT id_cynnyrch FROM cynhyrchion))
SELECT * FROM archebion_cwsmeriaid WHERE maint_archeb LIKE '%6' OR strlength(maint_archeb) > 3
SELECT COUNT(*) FROM adeilad
SELECT COUNT(*) FROM adeilad
SELECT enw FROM adeilad ORDER BY nifer_lloriau
SELECT enw FROM adeilad ORDER BY nifer_lloriau
SELECT enw FROM adeilad ORDER BY blwyddyn_cwblhau
SELECT enw FROM adeilad
SELECT nifer_lloriau FROM adeilad WHERE blwyddyn_cwblhau = 1980 ORDER BY nifer_lloriau DESC LIMIT 1
SELECT nifer_lloriau FROM adeilad WHERE blwyddyn_cwblhau = 1980 ORDER BY nifer_lloriau DESC LIMIT 1
SELECT r.poblogaeth FROM rhanbarth AS r
SELECT sum(poblogaeth) FROM ranbarth
SELECT t1.enw FROM rhanbarth AS t1 JOIN adeilad AS t2 ON t1.id_rhanbarth = t2.id_rhanbarth
SELECT enw FROM rhanbarth
SELECT T1.prifddinas FROM rhanbarth AS T1 WHERE T1.arwynebedd > 10000
SELECT enw FROM rhanbarth WHERE arwynebedd > 10000
SELECT enw FROM rhanbarth ORDER BY poblogaeth DESC LIMIT 1
SELECT enw, prifddinas FROM rhanbarth ORDER BY poblogaeth DESC LIMIT 1
SELECT enw FROM hranbarth ORDER BY arwynebedd DESC LIMIT 5
SELECT enw FROM rhanbarth ORDER BY arwynebedd DESC LIMIT 5
SELECT a.enw, r.enw FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth
SELECT a.enw, r.enw FROM adeilad AS a JOIN rhanbarth AS r ON a.id_rhanbarth = r.id_rhanbarth
SELECT T1.enw FROM rhanbarth AS T1 JOIN adeilad ON T1.id_rhanbarth = T1.id_rhanbarth GROUP BY T1.enw HAVING count(T1.id_rhanbarth) > 1
SELECT T1.enw FROM rhanbarth AS T1 JOIN adeilad AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth GROUP BY T1.id_rhanbarth HAVING count(T2.id_adeilad) > 1
SELECT T1.prifddinas FROM rhanbarth AS T1 JOIN adeilad AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth GROUP BY T1.id_rhanbarth ORDER BY COUNT(T2.id_adeilad) DESC LIMIT 1
SELECT T1.enw, T1.prifddinas FROM rhanbarth AS T1 INNER JOIN adeilad AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth GROUP BY T1.id_rhanbarth ORDER BY COUNT(T2.id_adeilad) DESC LIMIT 1
SELECT T1.enw, T2.prifddinas FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth
SELECT a.cyfeiriad, r.enw FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth
SELECT nifer_lloriau FROM adeilad WHERE id_rhanbarth = ( SELECT id_rhanbarth FROM rhanbarth WHERE enw = "Abruzzo" )
SELECT nifer_lloriau FROM adeilad WHERE id_rhanbarth = (SELECT id_rhanbarth FROM rhanbarth WHERE enw = "Abruzzo")
SELECT strftime('%Y', blwyddyn_cwblhau) AS blwyddyn, COUNT(id_adeilad) AS nifer_adeiladau FROM adeilad GROUP BY blwyddyn ORDER BY blwyddyn
SELECT blwyddyn_cwblhau, COUNT(id_adeilad) FROM adeilad GROUP BY blwyddyn_cwblhau
SELECT max(blwyddyn_cwblhau) FROM adeilad
SELECT blwyddyn_cwblhau FROM adeilad GROUP BY blwyddyn_cwblhau ORDER BY COUNT(*) DESC LIMIT 1
SELECT enw FROM rhanbarth WHERE poblogaeth = 0
SELECT T1.enw FROM rhanbarth AS T1 WHERE T1.id_rhanbarth NOT IN (SELECT id_rhanbarth FROM adeilad)
SELECT DISTINCT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau > 20 UNION ALL SELECT DISTINCT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau < 15
SELECT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau > 20 EXCEPT SELECT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau <= 15
SELECT enw FROM adeilad
SELECT "cyfeiriad" FROM "adeilad"
SELECT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau >= 10
SELECT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau=?
SELECT T1.manylion_sianel FROM sianeli AS T1 INNER JOIN rhyngweithiadau_cwsmer AS T2 ON T1.id_sianel = T2.id_sianel
SELECT manylion_sianel FROM sianeli
SELECT count(*) FROM gwasanaethau
SELECT count(*) FROM gwasanaethau
SELECT MAX(cod_math_haen_ddadansoddol) FROM haen_ddadansoddol
SELECT cod_math_haen_ddadansoddol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol ORDER BY COUNT(*) DESC LIMIT 1
SELECT g.manylion_gwasanaeth FROM gwasanaethau AS g JOIN cwsmeriaid_a_gwasanaethau AS cag ON g.id_gwasanaeth = cag.id_gwasanaeth WHERE cag.manylion_cwsmeriaid_a_gwasanaethau = "Hardy Kutch"
SELECT gwasanaethau.manylion_gwasanaeth FROM gwasanaethau JOIN cwsmeriaid_a_gwasanaethau ON gwasanaethau.id_gwasanaeth = cwsmeriaid_a_gwasanaethau.id_gwasanaeth WHERE cwsmeriaid_a_gwasanaethau.manylion_cwsmeriaid_a_gwasanaethau = "Hardy Kutch"
SELECT gwasanaethau.manylion_gwasanaeth FROM gwasanaethau JOIN cwsmeriaid_a_gwasanaethau ON gwasanaethau.id_gwasanaeth = cwsmeriaid_a_gwasanaethau.id_gwasanaeth GROUP BY gwasanaethau.id_gwasanaeth HAVING cwsmeriaid_a_gwasanaethau.id_gwasanaeth IN (SELECT cwsmeriaid_a_gwasanaethau.id_gwasanaeth FROM cwsmeriaid_a_gwasanaethau GROUP BY cwsmeriaid_a_gwasanaethau.id_gwasanaeth HAVING count(*) > 3)
SELECT gwasanaethau.manylion_gwasanaeth FROM gwasanaethau JOIN cwsmeriaid_a_gwasanaethau ON gwasanaethau.id_gwasanaeth = cwsmeriaid_a_gwasanaethau.id_gwasanaeth GROUP BY gwasanaethau.id_gwasanaeth HAVING cwsmeriaid_a_gwasanaethau.id_cwsmer IN (SELECT id_cwsmer FROM cwsmeriaid GROUP BY id_cwsmer HAVING COUNT(*) > 3)
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer JOIN gwasanaethau g ON ca.id_gwasanaeth = g.id_gwasanaeth WHERE ca.id_cwsmeriaid_a_gwasanaethau IN (SELECT id_cwsmeriaid_a_gwasanaethau FROM cwsmeriaid_a_gwasanaethau GROUP BY id_cwsmeriaid_a_gwasanaethau ORDER BY COUNT(*) DESC LIMIT 1)
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer GROUP BY c.id_cwsmer ORDER BY COUNT(ca.id_gwasanaeth) DESC LIMIT 1
SELECT cwsmeriaid.manylion_cwsmer FROM cwsmeriaid JOIN cwsmeriaid_a_gwasanaethau ON cwsmeriaid.id_cwsmer = cwsmeriaid_a_gwasanaethau.id_cwsmer GROUP BY cwsmeriaid.manylion_cwsmer ORDER BY COUNT(cwsmeriaid_a_gwasanaethau.manylion_cwsmeriaid_a_gwasanaethau) DESC LIMIT 1
SELECT c.manylion_cwsmer FROM cwsmeriaid AS c JOIN cwsmeriaid_a_gwasanaethau AS ca ON c.id_cwsmer = ca.id_cwsmer GROUP BY c.manylion_cwsmer ORDER BY COUNT(ca.id_gwasanaeth) DESC LIMIT 1
SELECT cwsmeriaid.manylion_cwsmer FROM cwsmeriaid JOIN cwsmeriaid_a_gwasanaethau ON cwsmeriaid.id_cwsmer = cwsmeriaid_a_gwasanaethau.id_cwsmer
SELECT * FROM cwsmeriaid
SELECT c.manylion_cwsmer FROM cwsmeriaid AS c JOIN cwsmeriaid_a_gwasanaethau AS ca ON c.id_cwsmer = ca.id_cwsmer GROUP BY c.manylion_cwsmer ORDER BY COUNT(ca.id_cwsmeriaid_a_gwasanaethau) DESC LIMIT 1
SELECT c.manylion_cwsmer, COUNT(*) AS gost o gynnwys FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer JOIN gwasanaethau g ON ca.id_gwasanaeth = g.id_gwasanaeth GROUP BY c.manylion_cwsmer ORDER BY gost o gynnwys DESC LIMIT 1
SELECT count(cwsmeriaid_a_gwasanaethau.id_cwsmeriaid_a_gwasanaethau) FROM cwsmeriaid_a_gwasanaethau
SELECT count(manylion_cwsmeriaid_a_gwasanaethau) FROM cwsmeriaid_a_gwasanaethau
SELECT * FROM cwsmeriaid WHERE manylion_cwsmer LIKE '%Kutch%'
SELECT manylion_cwsmer FROM cwsmeriaid WHERE manylion_cwsmer LIKE '%Kutch%'
SELECT T1.manylion_gwasanaeth FROM gwasanaethau AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth WHERE T2.manylion_cwsmeriaid_a_gwasanaethau = 'Hardy Kutch' OR T2.cod_statws = 'da'
SELECT gwasanaethau.manylion_gwasanaeth FROM gwasanaethau JOIN cwsmeriaid_a_gwasanaethau ON gwasanaethau.id_gwasanaeth = cwsmeriaid_a_gwasanaethau.id_gwasanaeth JOIN cwsmeriaid ON cwsmeriaid_a_gwasanaethau.id_cwsmer = cwsmeriaid.id_cwsmer WHERE cwsmeriaid.manylion_cwsmer = "Hardy Kutch" AND rhyngweithiadau_cwsmer.cod_statws = "da"
SELECT gwasanaethau.manylion_gwasanaeth FROM gwasanaethau JOIN cwsmeriaid_a_gwasanaethau ON gwasanaethau.id_gwasanaeth = cwsmeriaid_a_gwasanaethau.id_gwasanaeth WHERE cwsmeriaid_a_gwasanaethau.id_cwsmer = (SELECT id_cwsmer FROM cwsmeriaid WHERE manylion_cwsmer = "Hardy Kutch") AND cwsmeriaid_a_gwasanaethau.manylion_cwsmeriaid_a_gwasanaethau LIKE "%gwael%"
SELECT gwasanaethau.manylion_gwasanaeth FROM gwasanaethau JOIN cwsmeriaid_a_gwasanaethau ON gwasanaethau.id_gwasanaeth = cwsmeriaid_a_gwasanaethau.id_gwasanaeth WHERE cwsmeriaid_a_gwasanaethau.manylion_cwsmeriaid_a_gwasanaethau = 'Hardy Kutch' AND rhyngweithiadau_cwsmer.cod_statws = 'gwael'
SELECT T1.manylion_gwasanaeth FROM gwasanaethau AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth WHERE T2.manylion_cwsmeriaid_a_gwasanaethau = '15 ij'
SELECT g.manylion_gwasanaeth FROM gwasanaethau AS g JOIN cwsmeriaid_a_gwasanaethau AS cag ON g.id_gwasanaeth = cag.id_gwasanaeth WHERE cag.manylion_cwsmeriaid_a_gwasanaethau = '15 ij'
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 JOIN rhyngweithiadau_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer WHERE T2.cod_statws = 'Sownd' AND T2.manylion_gwasanaethau_a_sianeli = 'gwael'
SELECT c.manylion_cwsmer, r.manylion_gwasanaethau_a_sianeli FROM cwsmeriaid AS c JOIN cwsmeriaid_a_gwasanaethau AS ca ON c.id_cwsmer = ca.id_cwsmer JOIN rhyngweithiadau_cwsmer AS r ON ca.id_gwasanaeth = r.id_gwasanaeth AND ca.id_cwsmer = r.id_cwsmer WHERE r.cod_statws = 'Sownd' AND r.manylion_gwasanaethau_a_sianeli = 'gwael'
SELECT manylion_platfform_integreiddio FROM platfform_integreiddio WHERE cod_statws = 'llwyddiannus'
SELECT COUNT(id_platfform_integreiddio) FROM platfform_integreiddio WHERE manylion_platfform_integreiddio = "Llwyddiant"
SELECT cwsmeriaid.manylion_cwsmer FROM cwsmeriaid JOIN rhyngweithiadau_cwsmer ON cwsmeriaid.id_cwsmer = rhyngweithiadau_cwsmer.id_cwsmer JOIN platfform_integreiddio ON rhyngweithiadau_cwsmer.id_rhyngweithiad_cwsmer = platfform_integreiddio.id_rhyngweithiad_cwsmer WHERE rhyngweithiadau_cwsmer.cod_statws = 'aflwyddiannus'
SELECT c.manylion_cwsmer FROM cwsmeriaid AS c JOIN rhyngweithiadau_cwsmer AS r ON c.id_cwsmer = r.id_cwsmer JOIN platfform_integreiddio AS p ON r.id_rhyngweithiad_cwsmer = p.id_rhyngweithiad_cwsmer WHERE p.manylion_platfform_integreiddio = "Methu"
SELECT manylion_gwasanaethau FROM gwasanaethau WHERE id_gwasanaeth NOT IN (SELECT id_gwasanaeth FROM cwsmeriaid_a_gwasanaethau)
SELECT * FROM gwasanaethau
SELECT id_dadansoddol FROM haen_ddadansoddol
SELECT cod_math_haen_ddadansoddol, COUNT(*) FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol
SELECT T1.manylion_gwasanaeth FROM gwasanaethau AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth WHERE T2.manylion_cwsmeriaid_a_gwasanaethau LIKE '%anfodlon%'
SELECT g.manylion_gwasanaeth FROM gwasanaethau AS g JOIN cwsmeriaid_a_gwasanaethau AS cag ON g.id_gwasanaeth = cag.id_gwasanaeth WHERE cag.manylion_cwsmeriaid_a_gwasanaethau = 'anfodlon'
SELECT count(*) FROM cerbydau
SELECT count(*) FROM cerbydau
SELECT enw FROM cerbydau
SELECT enw FROM cerbydau ORDER BY blwyddyn_model
SELECT DISTINCT math_o_system_yriant FROM cerbydau
SELECT DISTINCT math_o_system_yriant FROM cerbydau
SELECT cerbydau.enw, cerbydau.math_o_system_yriant, cerbydau.cost_flynyddol_tanwydd FROM cerbydau WHERE cerbydau.blwyddyn_model = 2013 OR cerbydau.blwyddyn_model = 2014
SELECT T1.enw, T1.math_o_system_yriant, T1.cost_flynyddol_tanwydd FROM cerbydau AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau WHERE T1.blwyddyn_model = 2013 OR T1.blwyddyn_model = 2014
SELECT DISTINCT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model = 2014 OR blwyddyn_model = 2013
SELECT DISTINCT T1.math_o_system_yriant FROM cerbydau AS T1 INNER JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau WHERE T1.blwyddyn_model IN (2013, 2014)
SELECT math_o_system_yriant, COUNT(*) FROM cerbydau GROUP BY math_o_system_yriant
SELECT COUNT(DISTINCT math_o_system_yriant) FROM cerbydau
SELECT cerbydau.math_o_system_yriant FROM cerbydau GROUP BY cerbydau.math_o_system_yriant ORDER BY COUNT(*) DESC LIMIT 1
SELECT math_o_system_yriant FROM cerbydau GROUP BY math_o_system_yriant ORDER BY COUNT(*) DESC LIMIT 1
SELECT min(cost_flynyddol_tanwydd) AS isafswm, max(cost_flynyddol_tanwydd) AS uchafswm, sum(cost_flynyddol_tanwydd) AS chyfartaledd FROM cerbydau
SELECT MIN(cost_flynyddol_tanwydd), MAX(cost_flynyddol_tanwydd), AVG(cost_flynyddol_tanwydd) FROM cerbydau
SELECT T1.enw, T1.blwyddyn_model FROM cerbydau AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau WHERE T1.cyfradd_economi_tanwydd_dinas < T1.cyfradd_economi_tanwydd_priffordd OR T1.cyfradd_economi_tanwydd_dinas = T1.cyfradd_economi_tanwydd_priffordd
SELECT T1.enw, T1.blwyddyn_model FROM cerbydau AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau WHERE T1.cyfradd_economi_tanwydd_dinas < T1.cyfradd_economi_tanwydd_priffordd OR T1.cyfradd_economi_tanwydd_dinas = T1.cyfradd_economi_tanwydd_priffordd
SELECT cerbydau.math_o_system_yriant, SUM(cerbydau.cost_flynyddol_tanwydd) FROM cerbydau, hanes_rhentu WHERE cerbydau.id = hanes_rhentu.id_cerbydau GROUP BY cerbydau.math_o_system_yriant HAVING COUNT(cerbydau.id) >= 2
SELECT DISTINCT T1.math_o_system_yriant FROM cerbydau AS T1 INNER JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau GROUP BY T1.math_o_system_yriant HAVING COUNT(T2.id_cerbydau) >= 2
SELECT enw, oedran, credyd_aelodaeth FROM cwsmeriaid
SELECT enw, oedran, credyd_aelodaeth FROM cwsmeriaid
SELECT enw, oedran FROM cwsmeriaid WHERE credyd_aelodaeth = (SELECT MAX(credyd_aelodaeth) FROM cwsmeriaid)
SELECT enw, oedran FROM cwsmeriaid WHERE credyd_aelodaeth = (SELECT MAX(credyd_aelodaeth) FROM cwsmeriaid)
SELECT DISTINCT mean(oedran) FROM cwsmeriaid WHERE credyd_aelodaeth > 100000
SELECT AVG(cwsmeriaid.oedran) FROM cwsmeriaid JOIN hanes_rhentu ON cwsmeriaid.id = hanes_rhentu.id_cwsmer JOIN gostyngiad ON hanes_rhentu.id_gostyngiad = gostyngiad.id JOIN cerbydau ON hanes_rhentu.id_cerbydau = cerbydau.id WHERE gostyngiad.credyd_aelodaeth > cwsmeriaid.oedran
SELECT * FROM gostyngiad
SELECT * FROM gostyngiad
SELECT T1.enw, sum(T2.cyfanswm_oriau) FROM cerbydau AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau GROUP BY T1.enw
SELECT cerbydau.enw, hanes_rhentu.cyfanswm_oriau FROM cerbydau JOIN hanes_rhentu ON cerbydau.id = hanes_rhentu.id_cerbydau
SELECT enw FROM cerbydau WHERE id NOT IN (SELECT id_cerbydau FROM hanes_rhentu)
SELECT enw FROM cerbydau WHERE id NOT IN (SELECT id FROM hanes_rhentu)
SELECT c.enw FROM cwsmeriaid c JOIN hanes_rhentu h ON c.id = h.id_cwsmer GROUP BY c.enw HAVING COUNT(h.id) >= 2
SELECT enw FROM cwsmeriaid WHERE id IN (SELECT id_cwsmer FROM hanes_rhentu GROUP BY id_cwsmer HAVING COUNT(*) >= 2)
SELECT T1.enw, T1.blwyddyn_model FROM cerbydau AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau GROUP BY T1.id ORDER BY COUNT(T2.id) DESC LIMIT 1
SELECT T1.enw, T1.blwyddyn_model FROM cerbydau AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau GROUP BY T1.enw, T1.blwyddyn_model ORDER BY COUNT(T2.id) DESC LIMIT 1
SELECT T1.enw FROM cerbydau AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau GROUP BY T1.enw ORDER BY SUM(T2.cyfanswm_oriau) DESC
SELECT T1.enw FROM cerbydau AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau ORDER BY T2.cyfanswm_oriau DESC
SELECT T2.enw FROM gostyngiad AS T2 JOIN hanes_rhentu AS T1 ON T2.id = T1.id_gostyngiad GROUP BY T2.enw ORDER BY COUNT(T1.id) DESC LIMIT 1
SELECT T2.enw FROM gostyngiad AS T2 JOIN hanes_rhentu AS T1 ON T2.id = T1.id_gostyngiad GROUP BY T2.enw ORDER BY COUNT(T1.id) DESC LIMIT 1
SELECT T1.enw, T1.math_o_system_yriant FROM cerbydau AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau WHERE T2.cyfanswm_oriau > 30
SELECT T1.enw, T1.math_o_system_yriant FROM cerbydau AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau WHERE T2.cyfanswm_oriau > 30
SELECT DISTINCT cerbydau.math_o_system_yriant, sum(hanes_rhentu.cyfanswm_oriau) AS cyfradd_tanwydd_cyfartalog_dinas, sum(hanes_rhentu.cyfanswm_oriau) AS cyfradd_tanwydd_cyfartalog_priffordd FROM cerbydau JOIN hanes_rhentu ON cerbydau.id = hanes_rhentu.id_cerbydau GROUP BY cerbydau.math_o_system_yriant
SELECT "math_o_system_yriant", "cyfradd_economi_tanwydd_dinas", "cyfradd_economi_tanwydd_priffordd" FROM "cerbydau"
SELECT SUM(swm_benthyciad) FROM benthyciadau_myfyriwr
SELECT SUM(swm_benthyciad) FROM benthyciadau_myfyriwr
SELECT T1.data_bywgraffyddol, T1.id_myfyriwr FROM myfyrwyr AS T1 JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING COUNT(T2.id_dosbarth) >= 2 UNION SELECT T1.data_bywgraffyddol, T1.id_myfyriwr FROM myfyrwyr AS T1 JOIN cadwn_ol AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING COUNT(T2.id_cadwn_ol) < 2
SELECT T1.data_bywgraffyddol, T1.id_myfyriwr FROM myfyrwyr AS T1 JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T2.id_dosbarth > 1
SELECT * FROM athrawon WHERE manylion_athro LIKE '%data%' AND manylion_athro NOT LIKE '%rhwyd%'
SELECT * FROM athrawon WHERE id_athro IN (SELECT id_athro FROM dosbarthiadau WHERE manylion_dosbarth LIKE '%data%' AND manylion_dosbarth NOT LIKE '%rhwyd%')
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T2.swm_benthyciad IS NULL
SELECT data_bywgraffyddol FROM myfyrwyr WHERE id_myfyriwr NOT IN (SELECT id_myfyriwr FROM benthyciadau_myfyriwr) AND id_myfyriwr NOT IN (SELECT id_myfyriwr FROM cadwn_ol)
SELECT T1.manylion_myfyriwr, T1.dyddiad_benthyciad FROM myfyrwyr AS T1 INNER JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T2.id_myfyriwr IN (SELECT id_myfyriwr FROM cyflawniadau_myfyriwr GROUP BY id_myfyriwr HAVING COUNT(*) >= 2)
SELECT benthyciadau_myfyriwr.swm_benthyciad, benthyciadau_myfyriwr.dyddiad_benthyciad FROM benthyciadau_myfyriwr JOIN cyflawniadau ON benthyciadau_myfyriwr.id_cyfeiriad_myfyriwr = cyflawniadau.id_myfyriwr WHERE cyflawniadau.nifer_cyflawniadau >= 2
SELECT athrawon.id_athro, COUNT(benthyciadau_myfyriwr.id_dosbarth) AS nifer_cyrsiau FROM athrawon JOIN dosbarthiadau ON athrawon.id_athro = dosbarthiadau.id_athro GROUP BY athrawon.id_athro ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT T1.manylion_athro, COUNT(T2.id_dosbarth) AS nifer_cyrsiau FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro GROUP BY T1.manylion_athro ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT DISTINCT T1.disgrifiad_cadwn_ol FROM cadwn_ol AS T1 JOIN math_cadwn_ol_cyfeirio AS T2 ON T1.cod_math_cadwn_ol = T2.cod_math_cadwn_ol
SELECT T1.disgrifiad_cadwn_ol FROM math_cadwn_ol_cyfeirio AS T1 INNER JOIN cadwn_ol AS T2 ON T1.cod_math_cadwn_ol = T2.cod_math_cadwn_ol
SELECT T1.manylion_cyfeiriad, T2.disgrifiad_math_cyfeiriad FROM cyfeiriadau AS T1 JOIN mathau_cyfeiriad_cyfeirio AS T2 ON T1.cod_math_cyfeiriad = T2.cod_math_cyfeiriad
SELECT "manylion_cyfeiriad", "disgrifiad_math_cyfeiriad" FROM "cyfeiriadau"
SELECT "cyfeiriadau".manylion_cyfeiriad, "myfyrwyr".data_bywgraffyddol FROM "cyfeiriadau" INNER JOIN "myfyrwyr" ON "cyfeiriadau".id_myfyriwr = "myfyrwyr".id_myfyriwr
SELECT myfyrwyr.manylion_myfyriwr, cyfeiriadau.manylion_cyfeiriad FROM myfyrwyr INNER JOIN cyfeiriadau ON myfyrwyr.id_myfyriwr = cyfeiriadau.id_myfyriwr
SELECT T1.data_bywgraffyddol, T2.dyddiad_trawsgrifiad FROM myfyrwyr AS T1 INNER JOIN trawsgrifiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT T1.data_bywgraffyddol, T2.dyddiad_trawsgrifiad FROM myfyrwyr AS T1 INNER JOIN trawsgrifiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT manylion_monitro_ymddygiad, COUNT(*) FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad ORDER BY COUNT(*) DESC LIMIT 1
SELECT T1.manylion_monitro_ymddygiad, T1.manylion_eraill FROM monitro_ymddygiad AS T1 GROUP BY T1.manylion_monitro_ymddygiad, T1.manylion_eraill ORDER BY COUNT(*) DESC LIMIT 1
SELECT T1.data_bywgraffyddol, T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr ORDER BY MAX(T2.manylion_monitro_ymddygiad) DESC LIMIT 1
SELECT T1.data_bywgraffyddol, T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.data_bywgraffyddol, T1.manylion_myfyriwr ORDER BY COUNT(T2.id_myfyriwr) DESC LIMIT 1
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 INNER JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T2.manylion_monitro_ymddygiad LIKE '%cyffredin%' LIMIT 1
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 INNER JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT T1.data_bywgraffyddol, T2.dyddiad_digwyddiad FROM myfyrwyr AS T1 JOIN digwyddiadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT myfyrwyr.data_bywgraffyddol, digwyddiadau_myfyriwr.dyddiad_digwyddiad FROM myfyrwyr JOIN digwyddiadau_myfyriwr ON myfyrwyr.id_myfyriwr = digwyddiadau_myfyriwr.id_myfyriwr
SELECT count(*), mathau_digwyddiad_cyfeirio.disgrifiad_math_digwyddiad, mathau_cyfeiriad_cyfeirio.disgrifiad_math_cyfeiriad FROM digwyddiadau_myfyriwr JOIN mathau_digwyddiad_cyfeirio ON digwyddiadau_myfyriwr.cod_math_digwyddiad = mathau_digwyddiad_cyfeirio.cod_math_digwyddiad JOIN mathau_cyfeiriad_cyfeirio ON mathau_digwyddiad_cyfeirio.cod_math_cyfeiriad = mathau_cyfeiriad_cyfeirio.cod_math_cyfeiriad GROUP BY mathau_digwyddiad_cyfeirio.cod_math_digwyddiad
SELECT T1.cod_math_digwyddiad, COUNT(T1.id_myfyriwr), T2.disgrifiad_math_digwyddiad FROM digwyddiadau_myfyriwr AS T1 JOIN mathau_digwyddiad_cyfeirio AS T2 ON T1.cod_math_digwyddiad = T2.cod_math_digwyddiad GROUP BY T1.cod_math_digwyddiad ORDER BY COUNT(T1.id_myfyriwr) DESC LIMIT 1
SELECT T1.manylion_cyflawniad, T2.disgrifiad_math_cyflawniad FROM cyflawniadau AS T1 JOIN math_cyflawniad_cyfeirio AS T2 ON T1.cod_math_cyflawniad = T2.cod_math_cyflawniad
SELECT T1.manylion_cyflawniad, T2.disgrifiad_math_cyflawniad FROM cyflawniadau AS T1 JOIN math_cyflawniad_cyfeirio AS T2 ON T1.cod_math_cyflawniad = T2.cod_math_cyflawniad
SELECT COUNT(DISTINCT T1.id_myfyriwr) FROM myfyrwyr AS T1 INNER JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T2.id_cyflawniad IS NULL
SELECT COUNT(T1.id_athro) FROM athrawon AS T1 WHERE T1.id_myfyriwr NOT IN ( SELECT id_myfyriwr FROM cyflawniadau WHERE cynghoriad = 'ennill' )
SELECT dyddiad_trawsgrifiad, manylion_trawsgrifiad FROM trawswrifiadau
SELECT dyddiad_trawsgrifiad, manylion_trawsgrifiad FROM trawswrifiadau
SELECT mathau_cyflawniad_cyfeirio.disgrifiad_math_cyflawniad, cyfeiriadau.manylion_cyfeiriad, cyflawniadau.dyddiad_cyflawniad FROM cyflawniadau JOIN cyfeiriadau ON cyflawniadau.id_cyfeiriad = cyfeiriadau.id_cyfeiriad JOIN mathau_cyflawniad_cyfeirio ON cyflawniadau.cod_math_cyflawniad = mathau_cyflawniad_cyfeirio.cod_math_cyflawniad
SELECT mathau_cyflawniad_cyfeirio.cod_math_cyflawniad, mathau_cyflawniad_cyfeirio.disgrifiad_math_cyflawniad, cyflawniadau.manylion_cyflawniad, cyflawniadau.dyddiad_cyflawniad FROM mathau_cyflawniad_cyfeirio JOIN cyflawniadau WHERE mathau_cyflawniad_cyfeirio.cod_math_cyflawniad = cyflawniadau.cod_math_cyflawniad
SELECT dyddiad_ac_amser_dechrau_cadwn_ol, dyddiad_ac_amser_gorffen_cadwn_ol FROM cadwn_ol
SELECT dyddiad_ac_amser_dechrau_cadwn_ol, dyddiad_ac_amser_gorffen_cadwn_ol FROM cadwn_ol
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN cyfeiriadau_myfyrwyr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T1.data_bywgraffyddol LIKE '%Suite%'
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 INNER JOIN cyfeiriadau_myfyrwyr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T2.dyddiad_o = '19:00:00'
SELECT T1.manylion_athro, T2.manylion_dosbarth FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro
SELECT athrawon.manylion_athro, myfyrwyr.manylion_myfyriwr FROM athrawon JOIN dosbarthiadau ON athrawon.id_athro = dosbarthiadau.id_athro JOIN myfyrwyr ON dosbarthiadau.id_myfyriwr = myfyrwyr.id_myfyriwr
SELECT T1.manylion_athro, COUNT(T2.id_athro) FROM athrawon AS T1 INNER JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro GROUP BY T1.manylion_athro ORDER BY COUNT(T2.id_athro) DESC LIMIT 1
SELECT athrawon.manylion_athro, COUNT(benthyciadau_myfyriwr.id_dosbarth) AS nifer_cyrsiau FROM athrawon JOIN dosbarthiadau ON athrawon.id_athro = dosbarthiadau.id_athro GROUP BY athrawon.manylion_athro ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT count(dosbarth.id_dosbarth), myfyrwyr.id_myfyriwr FROM dosbarth JOIN myfyrwyr ON dosbarth.id_myfyriwr = myfyrwyr.id_myfyriwr GROUP BY myfyrwyr.id_myfyriwr ORDER BY count(dosbarth.id_dosbarth) DESC LIMIT 1
SELECT T1.id_myfyriwr, COUNT(T1.id_dosbarth) FROM myfyrwyr AS T1 JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr ORDER BY COUNT(T1.id_dosbarth) DESC LIMIT 1
SELECT T1.id_myfyriwr, T1.manylion_myfyriwr FROM myfyrwyr AS T1 INNER JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T2.manylion_dosbarth LIKE '%2 gwrs%'
SELECT id_myfyriwr, manylion_myfyriwr FROM myfyrwyr WHERE id_myfyriwr IN (SELECT id_myfyriwr FROM dosbarthiadau WHERE id_dosbarth = 2)
SELECT T1.cod_math_cadwn_ol, T1.disgrifiad_math_cadwn_ol FROM math_cadwn_ol_cyfeirio AS T1 GROUP BY T1.cod_math_cadwn_ol, T1.disgrifiad_math_cadwn_ol ORDER BY COUNT(*) DESC LIMIT 1
SELECT T1.disgrifiad_math_cadwn_ol FROM math_cadwn_ol_cyfeirio AS T1 INNER JOIN cadwn_ol AS T2 ON T1.cod_math_cadwn_ol = T2.cod_math_cadwn_ol GROUP BY T1.disgrifiad_math_cadwn_ol ORDER BY COUNT(*) ASC LIMIT 1
SELECT T1.data_bywgraffyddol, T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T2.swm_benthyciad > T1.swm_benthyciad
SELECT * FROM myfyrwyr WHERE data_bywgraffyddol LIKE '%Dewch o hyd%'
SELECT MAX(dyddiad_benthyciad) FROM benthyciadau_myfyriwr
SELECT MAX(dyddiad_benthyciad) FROM benthyciadau_myfyriwr
SELECT data_bywgraffyddol FROM myfyrwyr ORDER BY benthyciadau_myfyriwr.swm_benthyciad ASC LIMIT 1
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr ORDER BY T2.swm_benthyciad ASC LIMIT 1
SELECT T1.dyddiad_trawsgrifiad FROM trawsgrifiadau AS T1 INNER JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr ORDER BY T2.swm_benthyciad DESC LIMIT 1
SELECT T1.dyddiad_trawsgrifiad FROM trawsgrifiadau AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T2.swm_benthyciad = (SELECT MAX(swm_benthyciad) FROM benthyciadau_myfyriwr)
SELECT * FROM athrawon WHERE id_myfyriwr = ( SELECT id_myfyriwr FROM trawswysgrifiadau ORDER BY dyddiad_trawsgrifiad DESC LIMIT 1 )
SELECT A.manylion_athro FROM athrawon AS A JOIN benthyciadau_myfyriwr AS B ON A.id_athro = B.id_athro ORDER BY B.dyddiad_benthyciad DESC LIMIT 1
SELECT T1.id_myfyriwr, SUM(T1.swm_benthyciad) FROM benthyciadau_myfyriwr AS T1 GROUP BY T1.id_myfyriwr
SELECT T1.id_myfyriwr, SUM(T2.swm_benthyciad) FROM myfyrwyr AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr
SELECT myfyrwyr.data_bywgraffyddol, myfyrwyr.manylion_myfyriwr, COUNT(benthyciadau_myfyriwr.id_dosbarth) AS cyfryd_cyrsiau FROM myfyrwyr JOIN dosbarthiadau ON myfyrwyr.id_myfyriwr = dosbarthiadau.id_myfyriwr GROUP BY myfyrwyr.id_myfyriwr, myfyrwyr.data_bywgraffyddol, myfyrwyr.manylion_myfyriwr
SELECT T1.id_myfyriwr, T1.data_bywgraffyddol, ( SELECT COUNT(T2.id_dosbarth) FROM dosbarthiadau AS T2 WHERE T2.id_myfyriwr = T1.id_myfyriwr ) AS nifer_cyrsiau FROM myfyrwyr AS T1
SELECT count(T1.id_myfyriwr) FROM myfyrwyr AS T1 JOIN cadwn_ol AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr
SELECT count(id_myfyriwr) FROM myfyrwyr WHERE id_myfyriwr IN (SELECT id_myfyriwr FROM cadwn_ol)
SELECT mathau_cyfeiriad_cyfeirio.cod_math_cyfeiriad, mathau_cyfeiriad_cyfeiriad.disgrifiad_math_cyfeiriad FROM mathau_cyfeiriad_cyfeiriad INNER JOIN cyfeiriadau_myfyrwyr ON mathau_cyfeiriad_cyfeiriad.cod_math_cyfeiriad = cyfeiriadau_myfyrwyr.cod_math_cyfeiriad GROUP BY mathau_cyfeiriad_cyfeiriad.cod_math_cyfeiriad ORDER BY COUNT(cyfeiriadau_myfyrwyr.id_cyfeiriad_myfyriwr) DESC LIMIT 1
SELECT DISTINCT m.disgrifiad_math_cyfeiriad FROM cyfeiriadau_myfyrwyr AS m JOIN mathau_cyfeiriad_cyfeirio AS mc ON m.cod_math_cyfeiriad = mc.cod_math_cyfeiriad
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 INNER JOIN digwyddiadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T2.id_myfyriwr IS NULL
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 INNER JOIN digwyddiadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T2.cod_math_digwyddiad IS NULL
SELECT T1.dyddiad_o, T1.dyddiad_tan FROM cyfeiriadau_myfyrwyr AS T1 JOIN myfyrwyr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T2.id_trawsgrifiad = 2
SELECT T1.dyddiad_ac_amser_dechrau_cadwn_ol, T1.dyddiad_ac_amser_gorffen_cadwn_ol FROM cadwn_ol AS T1 INNER JOIN myfyrwyr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T2.id_trawsgrifiad = 2
SELECT strftime('%Y-%m-%d %H:%M:%S', dyddiad_ac_amser_dechrau_cadwn_ol) FROM cadwn_ol GROUP BY dyddiad_ac_amser_dechrau_cadwn_ol
SELECT dyddiad_ac_amser_dechrau_cadwn_ol FROM cadwn_ol LIMIT 1
SELECT enw FROM awdur
SELECT enw FROM awdur
SELECT "enw", "cyfeiriad" FROM cleient
SELECT "enw", "cyfeiriad" FROM cleient
SELECT "teitl", "isbn", "pris_gwerthu" FROM "llyfr"
SELECT "teitl", "isbn", "pris_gwerthu" FROM "llyfr"
SELECT isbn FROM llyfr WHERE pris_prynu > 100
SELECT count(*) FROM llyfr
SELECT enw FROM awdur
SELECT count(*) FROM awdur
SELECT enw FROM cleient
SELECT count(id_cleient) FROM cleient
SELECT enw, cyfeiriad FROM cleient ORDER BY enw
SELECT cleient.enw, cleient.cyfeiriad FROM cleient ORDER BY llyfr.teitl
SELECT T1.teitl, T2.enw FROM llyfr AS T1 JOIN awdur AS T2 ON T1.awdur = T2.id_awdur
SELECT T1.teitl, T2.enw FROM llyfr AS T1 JOIN awdur AS T2 ON T1.awdur = T2.id_awdur
SELECT T1.id_archeb, T2.enw FROM archebion AS T1 JOIN cleient AS T2 ON T1.id_cleient = T2.id_cleient
SELECT T1.id_archeb, T2.enw FROM archebion AS T1 JOIN cleient AS T2 ON T1.id_cleient = T2.id_cleient
SELECT enw, COUNT(llyfr.teitl) AS nifer_llyfrau FROM awdur, llyfr WHERE awdur.id_awdur = llyfr.awdur GROUP BY enw
SELECT enw, COUNT(llyfr.teitl) FROM awdur AS a JOIN llyfr AS l ON a.id_awdur = l.awdur GROUP BY a.enw
SELECT isbn, COUNT(isbn) AS num_archebion FROM archeb_lyfrau GROUP BY isbn
SELECT isbn, sum(swm) FROM llyfr_awdur GROUP BY isbn
SELECT isbn, sum(swm) FROM archeb_lyfrau GROUP BY isbn
SELECT isbn, sum(swm) FROM llyfr_awdur GROUP BY isbn
SELECT T1.teitl FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn GROUP BY T1.teitl ORDER BY COUNT(T2.id_archeb) DESC LIMIT 1
SELECT llyfr.teitl FROM llyfr INNER JOIN archeb_lyfrau ON llyfr.isbn = archeb_lyfrau.isbn GROUP BY llyfr.teitl ORDER BY COUNT(archeb_lyfrau.isbn) DESC LIMIT 1
SELECT T1.teitl FROM llyfr AS T1 INNER JOIN llyfr_awdur AS T2 ON T1.isbn = T2.isbn INNER JOIN archeb_lyfrau AS T3 ON T1.isbn = T3.isbn INNER JOIN archebion AS T4 ON T3.id_archeb = T4.id_archeb ORDER BY T3.swm DESC LIMIT 1
SELECT T1.teitl, T1.pris_prynu FROM llyfr AS T1 JOIN llyfr_awdur AS T2 ON T1.isbn = T2.isbn JOIN archeb_lyfrau AS T3 ON T1.isbn = T3.isbn WHERE T3.swm = (SELECT max(swm) FROM archeb_lyfrau)
SELECT T1.teitl FROM llyfr AS T1 INNER JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn INNER JOIN archebion AS T3 ON T2.id_archeb = T3.id_archeb
SELECT DISTINCT llyfr.teitl FROM llyfr JOIN archeb_lyfrau ON llyfr.isbn = archeb_lyfrau.isbn WHERE archeb_lyfrau.id_archeb LIKE '%dod i ben%'
SELECT c.enw FROM cleient c JOIN archeb_lyfrau al ON c.id_cleient = al.id_cleient GROUP BY c.enw HAVING COUNT(al.id_archeb) >= 1
SELECT enw FROM cleient
SELECT c.enw, COUNT(a.id_cleient) AS nifer_archebion FROM cleient c JOIN archeb_lyfrau al ON c.id_cleient = al.id_cleient GROUP BY c.enw
SELECT T1.enw, COUNT(T2.isbn) FROM cleient AS T1 INNER JOIN archeb_lyfrau AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.enw
SELECT c.enw FROM cleient AS c JOIN archebion AS a ON c.id_cleient = a.id_cleient GROUP BY c.enw ORDER BY COUNT(a.id_archeb) DESC LIMIT 1
SELECT c.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient GROUP BY c.enw ORDER BY COUNT(a.id_archeb) DESC LIMIT 1
SELECT enw, SUM(swm) FROM cleient AS c JOIN archeb_lyfrau AS al ON c.id_cleient = al.id_cleient GROUP BY c.enw
SELECT T1.enw FROM cleient AS T1 JOIN archeb_lyfrau AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.enw
SELECT c.enw FROM cleient c JOIN archeb_lyfrau al ON c.id_cleient = al.id_cleient GROUP BY c.enw ORDER BY SUM(al.swm) DESC LIMIT 1
SELECT c.enw FROM cleient c JOIN archeb_lyfrau al ON c.id_cleient = al.id_cleient GROUP BY c.enw ORDER BY SUM(al.swm) DESC LIMIT 1
SELECT T1.teitl FROM llyfr AS T1 INNER JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn WHERE T2.id_archeb IS NULL
SELECT teitl FROM llyfr WHERE isbn NOT IN (SELECT isbn FROM archeb_lyfrau)
SELECT T1.enw FROM cleient AS T1 LEFT JOIN archeb_lyfrau AS T2 ON T1.id_cleient = T2.id_cleient WHERE T2.id_archeb IS NULL
SELECT enw FROM cleient WHERE id_cleient NOT IN (SELECT id_cleient FROM archeb_lyfrau)
SELECT MAX(pris_gwerthu) FROM llyfr, llyfr_awdur WHERE llyfr.isbn = llyfr_awdur.isbn
SELECT max(pris_gwerthu) FROM llyfr WHERE pris_gwerthu = (SELECT max(pris_gwerthu) FROM llyfr) LIMIT 1, 1 SELECT min(pris_gwerthu) FROM llyfr WHERE pris_gwerthu = (SELECT min(pris_gwerthu) FROM llyfr) LIMIT 1, 1
SELECT "pris_prynu", "pris_gwerthu" FROM llyfr
SELECT sum(pris_prynu) AS cyfartal_prynu, sum(pris_gwerthu) AS cyfartal_gwerthu FROM llyfr
SELECT MAX(pris_gwerthu - pris_prynu) FROM llyfr
SELECT MAX(pris_gwerthu - pris_prynu) FROM llyfr
SELECT T1.teitl FROM llyfr AS T1 JOIN llyfr_awdur AS T2 ON T1.isbn = T2.isbn WHERE T1.pris_gwerthu > T1.pris_prynu
SELECT teitl FROM llyfr WHERE pris_gwerthu > (SELECT AVG(pris_gwerthu) FROM llyfr)
SELECT Teitl FROM llyfr ORDER BY pris_gwerthu ASC LIMIT 1
SELECT teitl FROM llyfr WHERE pris_gwerthu = (SELECT MIN(pris_gwerthu) FROM llyfr)
SELECT Teitl FROM llyfr WHERE pris_prynu = (SELECT max(pris_prynu) FROM llyfr)
SELECT llyfr.teitl FROM llyfr JOIN llyfr_awdur ON llyfr.isbn = llyfr_awdur.isbn WHERE llyfr.pris_prynu = (SELECT MAX(pris_prynu) FROM llyfr)
SELECT sum(T1.pris_gwerthu) FROM llyfr AS T1 JOIN awdur AS T2 ON T1.awdur = T2.id_awdur WHERE T2.enw = 'George Orwell'
SELECT T1.pris_gwerthu FROM llyfr AS T1 JOIN awdur AS T2 ON T1.awdur = T2.id_awdur WHERE T2.enw = 'George Orwell'
SELECT T1.pris_gwerthu FROM llyfr AS T1 JOIN awdur AS T2 ON T1.awdur = T2.id_awdur WHERE T2.enw = 'Plato'
SELECT T1.pris_gwerthu FROM llyfr AS T1 JOIN awdur AS T2 ON T1.awdur = T2.id_awdur WHERE T2.enw = 'Plato'
SELECT T1.teitl FROM llyfr AS T1 JOIN awdur AS T2 ON T1.awdur = T2.id_awdur WHERE T2.enw = 'George Orwell' ORDER BY T1.pris_gwerthu ASC LIMIT 1
SELECT llyfr.teitl FROM llyfr JOIN awdur ON llyfr.awdur = awdur.id_awdur WHERE awdur.enw = 'George Orwell' ORDER BY llyfr.pris_gwerthu LIMIT 1
SELECT T1.teitl FROM llyfr AS T1 JOIN awdur AS T2 ON T1.awdur = T2.id_awdur WHERE T2.enw = "Plato" AND T1.pris_gwerthu < (SELECT MAX(pris_gwerthu) FROM llyfr)
SELECT T1.teitl FROM llyfr AS T1 JOIN awdur AS T2 ON T1.awdur = T2.id_awdur WHERE T2.enw = "Plato" AND T1.pris_gwerthu < (SELECT MAX(pris_gwerthu) FROM llyfr)
SELECT T1.enw FROM awdur AS T1 JOIN llyfr_awdur AS T2 ON T1.id_awdur = T2.awdur JOIN llyfr AS T3 ON T2.isbn = T3.isbn WHERE T3.teitl = "Balchder a Rhagfarn"
SELECT A.enw FROM awdur AS A JOIN llyfr AS L ON A.id = L.awdur WHERE L.teitl = "Balchder a Rhagfarn"
SELECT T1.teitl FROM llyfr AS T1 JOIN awdur AS T2 ON T1.awdur = T2.id_awdur WHERE T2.enw LIKE '%Plato%'
SELECT T1.teitl FROM llyfr AS T1 JOIN awdur AS T2 ON T1.awdur = T2.id_awdur WHERE T2.enw = 'Plato'
SELECT archebion.id_archeb FROM archebion INNER JOIN llyfr ON llyfr.isbn = archeb_lyfrau.isbn WHERE llyfr.teitl = "Balchder a Rhagfarn" AND archeb_lyfrau.isbn = llyfr.isbn
SELECT count(id_archeb) FROM archebion WHERE enw = "Balchder a Rhagfarn"
SELECT id_archeb FROM archebion WHERE isbn IN (SELECT isbn FROM llyfr WHERE teitl = 'Balchder a Rhagfarn') AND isbn IN (SELECT isbn FROM llyfr WHERE teitl = 'Y Tywysog Bach')
SELECT id_archeb FROM archebion WHERE id_cleient IN (SELECT id_cleient FROM cleient WHERE enw = 'Balchder a Rhagfarn') AND id_cleient IN (SELECT id_cleient FROM cleient WHERE enw = 'Y Tywysog Bach')
SELECT T1.isbn FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn JOIN archebion AS T3 ON T2.id_archeb = T3.id_archeb JOIN cleient AS T4 ON T3.id_cleient = T4.id_cleient WHERE T4.enw = 'Peter Doe' OR T4.enw = 'James Smith'
SELECT T1.isbn FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn JOIN archebion AS T3 ON T2.id_archeb = T3.id_archeb JOIN cleient AS T4 ON T3.id_cleient = T4.id_cleient WHERE T4.enw = 'Peter Doe' OR T4.enw = 'James Smith'
SELECT T1.teitl FROM llyfr AS T1 INNER JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn WHERE T2.id_cleient = (SELECT id_cleient FROM cleient WHERE enw = 'Peter Doe') AND T2.id_cleient != (SELECT id_cleient FROM cleient WHERE enw = 'James Smith')
SELECT T1.teitl FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn WHERE T1.teitl LIKE "%Peter Doe%" AND T2.id_cleient != "James Smith"
SELECT T1.enw FROM cleient AS T1 INNER JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient WHERE T2.dyddiad_archeb = '10:00:00'
SELECT T1.enw FROM cleient AS T1 INNER JOIN archeb_lyfrau AS T2 ON T1.id_cleient = T2.id_cleient WHERE T2.swm = (SELECT id_archeb FROM archebion WHERE dyddiad_archeb = '18:00:00' AND dyddiad_dod_i_ben = '18:00:00' AND id_archeb = 'archeb1')
SELECT count(*) FROM llyfr
SELECT teitl FROM llyfr
SELECT teitl FROM llyfr ORDER BY tudalennau DESC
SELECT math, rhyddhau FROM llyfr
SELECT max(penodau) FROM llyfr, adolygiad
SELECT teitl FROM llyfr WHERE teitl NOT LIKE '%Bardd%'
SELECT max(sgor) FROM adolygiad
SELECT teitl, rhyddhau FROM llyfr
SELECT T1.sgor FROM adolygiad AS T1 INNER JOIN llyfr AS T2 ON T1.id_llyfr = T2.id_llyfr GROUP BY T1.sgor ORDER BY COUNT(T1.id_adolygiad) DESC LIMIT 1
SELECT safle FROM llyfr ORDER BY tudalennau ASC LIMIT 1
SELECT llyfr.teitl FROM llyfr INNER JOIN adolygiad ON llyfr.id_llyfr = adolygiad.id_llyfr ORDER BY adolygiad.safle DESC LIMIT 1
SELECT sum(darllenwyr_mewn_miliynau) FROM adolygiad JOIN llyfr ON adolygiad.id_llyfr = llyfr.id_llyfr WHERE llyfr.teitl LIKE 'Nofel'
SELECT math, count(id_llyfr) FROM llyfr GROUP BY math
SELECT MAX(math) FROM llyfr
SELECT math FROM llyfr GROUP BY math HAVING count(*) >= 3
SELECT t1.teitl FROM llyfr AS t1 JOIN adolygiad AS t2 ON t1.id_llyfr = t2.id_llyfr ORDER BY t2.sgor DESC
SELECT llyfr.teitl, llyfr.sain FROM llyfr, adolygiad WHERE llyfr.id_llyfr = adolygiad.id_llyfr
SELECT count(*) FROM llyfr WHERE id_llyfr not in (select id_llyfr from adolygiad)
SELECT math FROM llyfr WHERE tudalennau > 75 OR tudalennau < 50
SELECT count(distinct id_llyfr) FROM llyfr
SELECT math, teitl FROM llyfr WHERE id_adolygiad IS NULL
SELECT count(*) FROM cwsmer
SELECT count(*) FROM cwsmer
SELECT enw FROM cwsmer WHERE lefel_aelodaeth = 1
SELECT enw FROM cwsmer ORDER BY lefel_aelodaeth
SELECT "cenedligrwydd", "credyd_cerdyn" FROM cwsmer
SELECT DISTINCT cwsmer.cenedligrwydd, cwsmer.credyd_cerdyn FROM cwsmer
SELECT enw FROM cwsmer WHERE cenedligrwydd LIKE "%Lloegr%" OR cenedligrwydd LIKE "%Awstralia%"
SELECT enw FROM cwsmer WHERE cenedligrwydd LIKE "%Lloegr%" OR cenedligrwydd LIKE "%Awstralia%"
SELECT sum(credyd_cerdyn) FROM cwsmer WHERE lefel_aelodaeth > 1
SELECT sum(credyd_cerdyn) FROM cwsmer WHERE lefel_aelodaeth > 1
SELECT T1.credyd_cerdyn FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer WHERE T1.lefel_aelodaeth = (SELECT MAX(lefel_aelodaeth) FROM cwsmer)
SELECT cwsmer.credyd_cerdyn FROM cwsmer ORDER BY cwsmer.lefel_aelodaeth DESC LIMIT 1
SELECT "cenedligrwydd", COUNT(*) FROM cwsmer GROUP BY "cenedligrwydd"
SELECT cenedligrwydd, COUNT(id_cwsmer) FROM cwsmer GROUP BY cenedligrwydd
SELECT MAX(cwsmer.cenedligrwydd) FROM cwsmer
SELECT MAX(cwsmer.cenedligrwydd) FROM cwsmer
SELECT cwsmer.enw FROM cwsmer JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer WHERE cwsmer.credyd_cerdyn < 50 OR cwsmer.credyd_cerdyn > 75
SELECT DISTINCT cwsmer.enw FROM cwsmer JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer WHERE cwsmer.credyd_cerdyn > 50 AND cwsmer.credyd_cerdyn < 75
SELECT cwsmer.enw, archeb_cwsmer.enw_saig FROM cwsmer JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer
SELECT cwsmer.enw, archeb_cwsmer.enw_saig FROM cwsmer JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer
SELECT cwsmer.enw, archeb_cwsmer.enw_saig FROM cwsmer JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer ORDER BY archeb_cwsmer.maint
SELECT T1.enw, T2.enw_saig, T1.maint FROM archeb_cwsmer AS T1 JOIN cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer ORDER BY T1.maint
SELECT T1.enw, SUM(T2.maint) FROM cwsmer AS T1 INNER JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.enw
SELECT cwsmer.enw, SUM(archeb_cwsmer.maint) FROM cwsmer JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer GROUP BY cwsmer.enw
SELECT enw FROM cwsmer WHERE (SELECT maint FROM archeb_cwsmer WHERE id_cwsmer = cwsmer.id_cwsmer) > 1
SELECT enw FROM cwsmer WHERE id_cwsmer IN (SELECT id_cwsmer FROM archeb_cwsmer WHERE maint > 1)
SELECT DISTINCT rheolwr FROM cangen
SELECT DISTINCT rheolwr FROM cangen
SELECT enw FROM cwsmer WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archeb_cwsmer)
SELECT enw FROM cwsmer WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archeb_cwsmer)
SELECT count(*) FROM aelod
SELECT enw FROM aelod ORDER BY oedran
SELECT enw, cenedligrwydd FROM aelod
SELECT enw FROM aelod WHERE cenedligrwydd NOT LIKE 'Lloegr'
SELECT enw FROM aelod WHERE oedran = 19 OR oedran = 20
SELECT enw FROM aelod ORDER BY oedran DESC LIMIT 1
SELECT cenedligrwydd, COUNT(id_aelod) FROM aelod GROUP BY cenedligrwydd
SELECT MAX(cenedligrwydd) FROM aelod
SELECT cenedligrwydd FROM aelod WHERE id_aelod IN (SELECT id_aelod FROM arweinydd_clwb GROUP BY id_aelod HAVING COUNT(*) >= 2)
SELECT T1.enw, T2.enw_clwb FROM arweinydd_clwb AS T1 JOIN clwb AS T2 ON T1.id_clwb = T2.id_clwb
SELECT arweinydd_tim FROM clwb WHERE safle_cyffredinol > 100
SELECT enw_clwb FROM clwb WHERE id_clwb IN (SELECT id_clwb FROM arweinydd_clwb WHERE blwyddyn_ymuno < '2018')
SELECT T1.enw_clwb FROM clwb WHERE enw_clwb = "Houston"
SELECT enw FROM aelod WHERE id_aelod NOT IN (SELECT id_aelod FROM arweinydd_clwb)
SELECT cenedligrwydd FROM aelod WHERE oedran > 22 AND oedran < 19
SELECT avg(o.oedran) FROM aelod o JOIN arweinydd_clwb ON aelod.id_aelod = arweinydd_clwb.id_aelod
SELECT enw_clwb FROM clwb WHERE safle_cyffredinol = 1
SELECT DISTINCT enw_is_set_casgliad FROM is_setiau_casgliad
SELECT enw_is_set_casgliad FROM is_setiau_casgliad
SELECT manylion_is_set_casgliad FROM casgliadau WHERE enw_casgliad = 'Prif gasgliad'
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T2.id_is_set_casgliad = (SELECT id_is_set_casgliad FROM is_setiau_casgliad WHERE enw_is_set_casgliad = 'Prif gasgliad')
SELECT T1.enw_is_set_dogfen FROM is_setiau_dogfen AS T1 INNER JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen
SELECT enw_is_set_dogfen FROM is_setiau_dogfen
SELECT manylion_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT manylion_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT T1.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T1 INNER JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen
SELECT disgrifiad FROM gwrthrychau_dogfen
SELECT T1.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen WHERE T2.id_is_set_dogfen = 'Marlin'
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE disgrifiad LIKE 'Marlin%'
SELECT T1.perchennog FROM gwrthrychau_dogfen AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen JOIN casgliadau AS T3 ON T2.id_casgliad = T3.id_casgliad WHERE T3.disgrifiad_casgliad = 'Casgliad Braeden'
SELECT perchennog FROM "gwrthrychau_dogfen" WHERE disgrifiad = 'Casgliad Braeden'
SELECT T1.perchennog FROM gwrthrychau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen WHERE T2.id_is_set_dogfen = (SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Marlin')
SELECT T1.perchennog FROM gwrthrychau_dogfen AS T1 WHERE T1.perchennog = 'Marlin'
SELECT DISTINCT disgrifiad FROM gwrthrychau_dogfen
SELECT DISTINCT disgrifiad FROM gwrthrychau_dogfen
SELECT T1.disgrifiad FROM gwrthrychau_dogfen AS T1 INNER JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen WHERE T1.perchennog = 'Marlin'
SELECT count(id_gwrthrych_dogfen) FROM gwrthrychau_dogfen AS gwrthrych WHERE gwrthrych.manylion_eraill LIKE '%Marlin%'
SELECT T1.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T1 WHERE T1.id_gwrthrych_dogfen NOT IN (SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T2 JOIN dogfennau_mewn_casgliadau AS T3 ON T2.id_gwrthrych_dogfen = T3.id_gwrthrych_dogfen WHERE T3.id_casgliad = (SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = 'Casgliad 1'))
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NULL
SELECT gwrthrychau_dogfen.disgrifiad, COUNT(dogfennau_mewn_casgliadau.id_gwrthrych_dogfen) FROM gwrthrychau_dogfen JOIN dogfennau_mewn_casgliadau ON gwrthrychau_dogfen.id_gwrthrych_dogfen = dogfennau_mewn_casgliadau.id_gwrthrych_dogfen GROUP BY gwrthrychau_dogfen.disgrifiad
SELECT COUNT(id_gwrthrych_dogfen), id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen GROUP BY id_gwrthrych_dogfen_rhiant
SELECT enw_casgliad FROM casgliadau
SELECT enw_casgliad FROM casgliadau
SELECT disgrifiad_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau'
SELECT disgrifiad_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau'
SELECT enw_casgliad FROM casgliadau WHERE id_casgliad_rhiant = ( SELECT id_casgliad_rhiant FROM casgliadau WHERE enw_casgliad = 'Braf' )
SELECT enw_casgliad FROM casgliadau WHERE id_casgliad_rhiant = (SELECT id_casgliad_rhiant FROM casgliadau WHERE enw_casgliad = 'Braf')
SELECT enw_casgliad FROM casgliadau WHERE id_casgliad_rhiant IS NOT NULL
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN casgliadau AS T2 ON T1.id_casgliad != T2.id_casgliad WHERE T2.id_casgliad_rhiant = T1.id_casgliad
SELECT gwrthrychau_dogfen.disgrifiad FROM gwrthrychau_dogfen JOIN dogfennau_mewn_casgliadau ON gwrthrychau_dogfen.id_gwrthrych_dogfen = dogfennau_mewn_casgliadau.id_gwrthrych_dogfen GROUP BY gwrthrychau_dogfen.id_gwrthrych_dogfen HAVING count(dogfennau_mewn_casgliadau.id_casgliad) > 1
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE disgrifiad LIKE '% plentyn%'
SELECT T1.enw_casgliad FROM casgliadau AS T1 INNER JOIN aelodau_is_set_casgliad AS T2 ON T1.id_casgliad = T2.id_casgliad INNER JOIN is_setiau_casgliad AS T3 ON T2.id_is_set_casgliad = T3.id_is_set_casgliad WHERE T1.enw_casgliad = 'Gorau'
SELECT COUNT(T1.id_casgliad) FROM casgliadau AS T1 JOIN is_setiau_casgliad AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = 'Gorau'
SELECT T1.disgrifiad FROM gwrthrychau_dogfen AS T1 INNER JOIN aelodau_is_set_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen WHERE T2.id_is_set_dogfen = (SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Ransom')
SELECT T1.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen WHERE T2.id_is_set_dogfen = (SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Ransom')
SELECT is_set_casgliad.enw_is_set_casgliad, is_set_casgliad.enw_is_set_casgliad, COUNT(casgliadau.id_casgliad) AS nifer_casgliadau FROM is_setiau_casgliad JOIN casgliadau ON is_setiau_casgliad.id_is_set_casgliad = casgliadau.id_casgliad GROUP BY is_setiau_casgliad.id_is_set_casgliad, is_set_casgliad.enw_is_set_casgliad
SELECT is_setiau_casgliad.id_is_set_casgliad, is_setiau_casgliad.enw_is_set_casgliad, COUNT(casgliadau.id_casgliad) AS nifer_casgliadau FROM is_setiau_casgliad JOIN casgliadau ON is_setiau_casgliad.id_is_set_casgliad = casgliadau.id_is_set_casgliad GROUP BY is_setiau_casgliad.id_is_set_casgliad, is_setiau_casgliad.enw_is_set_casgliad
SELECT gwrthrychau_dogfen.disgrifiad, COUNT(dogfennau_mewn_casgliadau.id_casgliad) AS nifer_plant FROM gwrthrychau_dogfen JOIN dogfennau_mewn_casgliadau ON gwrthrychau_dogfen.id_gwrthrych_dogfen = dogfennau_mewn_casgliadau.id_gwrthrych_dogfen GROUP BY gwrthrychau_dogfen.disgrifiad ORDER BY nifer_plant DESC LIMIT 1
SELECT count(id_gwrthrych_dogfen) FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen )
SELECT gwrthrychau_dogfen.disgrifiad, COUNT(dogfennau_mewn_casgliadau.id_gwrthrych_dogfen) FROM gwrthrychau_dogfen JOIN dogfennau_mewn_casgliadau ON gwrthrychau_dogfen.id_gwrthrych_dogfen = dogfennau_mewn_casgliadau.id_gwrthrych_dogfen GROUP BY gwrthrychau_dogfen.id_gwrthrych_dogfen ORDER BY COUNT(dogfennau_mewn_casgliadau.id_gwrthrych_dogfen) ASC LIMIT 1
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen GROUP BY id_gwrthrych_dogfen ORDER BY COUNT(id_gwrthrych_dogfen) LIMIT 1
SELECT gwrthrychau_dogfen.disgrifiad AS "Dogfen", COUNT(dogfennau_mewn_casgliadau.id_gwrthrych_dogfen) AS "Nifer y dogfennau" FROM gwrthrychau_dogfen JOIN dogfennau_mewn_casgliadau ON gwrthrychau_dogfen.id_gwrthrych_dogfen = dogfennau_mewn_casgliadau.id_gwrthrych_dogfen GROUP BY gwrthrychau_dogfen.disgrifiad HAVING COUNT(dogfennau_mewn_casgliadau.id_gwrthrych_dogfen) BETWEEN 2 AND 4
SELECT id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau GROUP BY id_gwrthrych_dogfen HAVING COUNT(id_casgliad) BETWEEN 2 AND 4
SELECT T1.perchennog FROM gwrthrychau_dogfen AS T1 INNER JOIN aelodau_is_set_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen WHERE T2.id_is_set_dogfen = (SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Braeden')
SELECT DISTINCT perchennog FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen IN (SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_is_set_dogfen IN (SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Braeden'))
SELECT T1.enw_is_set_dogfen FROM is_setiau_dogfen AS T1 INNER JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen WHERE T2.id_gwrthrych_dogfen_cysylltiedig = (SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE perchennog = 'Braeden') LIMIT 1
SELECT T1.enw_is_set_dogfen FROM is_setiau_dogfen AS T1 INNER JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen WHERE T2.id_gwrthrych_dogfen_cysylltiedig = (SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_gwrthrych_dogfen_cysylltiedig = (SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_gwrthrych_dogfen = 1))
SELECT is_setiau_dogfen.enw_is_set_dogfen, is_setiau_dogfen.manylion_is_set_dogfen, COUNT(dogfennau_mewn_casgliadau.id_gwrthrych_dogfen) AS nifer_dogfennau FROM is_setiau_dogfen JOIN dogfennau_mewn_casgliadau ON is_setiau_dogfen.id_is_set_dogfen = dogfennau_mewn_casgliadau.id_is_set_dogfen GROUP BY is_setiau_dogfen.id_is_set_dogfen
SELECT is_setiau_dogfen.enw_is_set_dogfen, is_setiau_dogfen.enw_is_set_dogfen, COUNT(dogfennau_mewn_casgliadau.id_gwrthrych_dogfen) AS nifer_dogfennau FROM is_setiau_dogfen JOIN dogfennau_mewn_casgliadau ON is_setiau_dogfen.id_is_set_dogfen = dogfennau_mewn_casgliadau.id_is_set_dogfen GROUP BY is_setiau_dogfen.enw_is_set_dogfen
SELECT is_setiau_dogfen.enw_is_set_dogfen, COUNT(dogfennau_mewn_casgliadau.id_gwrthrych_dogfen) AS nifer_dogfennau FROM is_setiau_dogfen JOIN dogfennau_mewn_casgliadau ON is_setiau_dogfen.id_is_set_dogfen = dogfennau_mewn_casgliadau.id_is_set_dogfen GROUP BY is_setiau_dogfen.enw_is_set_dogfen ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT is_setiau_dogfen.id_is_set_dogfen, is_setiau_dogfen.enw_is_set_dogfen, COUNT(dogfennau_mewn_casgliadau.id_gwrthrych_dogfen) AS nifer_dogfennau FROM is_setiau_dogfen INNER JOIN dogfennau_mewn_casgliadau ON is_setiau_dogfen.id_is_set_dogfen = dogfennau_mewn_casgliadau.id_is_set_dogfen GROUP BY is_setiau_dogfen.id_is_set_dogfen, is_setiau_dogfen.enw_is_set_dogfen ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT T1.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen_cysylltiedig WHERE T2.id_is_set_dogfen = (SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000')
SELECT id_gwrthrych_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT T1.enw_is_set_dogfen, T2.id_gwrthrych_dogfen FROM is_setiau_dogfen AS T1 INNER JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen
SELECT T1.enw_is_set_dogfen, T2.id_gwrthrych_dogfenFROM is_setiau_dogfen AS T1INNER JOIN aelodau_is_set_dogfen AS T2ON T1.id_is_set_dogfen = T2.id_is_set_dogfen
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad JOIN gwrthrychau_dogfen AS T3 ON T2.id_gwrthrych_dogfen = T3.id_gwrthrych_dogfen WHERE T3.perchennog = 'Ransom'
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T2.id_is_set_casgliad IN ( SELECT id_is_set_casgliad FROM is_setiau_casgliad WHERE enw_is_set_casgliad = 'Ransom' )
SELECT T1.id_casgliad, T1.id_gwrthrych_dogfen FROM casgliadau AS T1 INNER JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad
SELECT count(id_casgliad) FROM dogfennau_mewn_casgliadau
SELECT T1.disgrifiad FROM casgliadau AS T1 INNER JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = 'Gorau'
SELECT count(T1.id_gwrthrych_dogfen) FROM dogfennau_mewn_casgliadau AS T1 JOIN casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T2.enw_casgliad = 'Gorau'
SELECT T1.disgrifiad FROM gwrthrychau_dogfen AS T1 JOIN casgliadau AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen WHERE T2.enw_casgliad = 'Gorau'
SELECT count(id_gwrthrych_dogfen) FROM dogfennau_mewn_casgliadau WHERE id_casgliad = (SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau')
SELECT T1.enw_casgliad, T1.id_casgliad, T2.nifer FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad GROUP BY T1.id_casgliad ORDER BY T2.nifer DESC LIMIT 1
SELECT T1.enw_casgliad, T1.enw_is_set_casgliad, COUNT(T2.id_gwrthrych_dogfen) FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = 'Gorau' GROUP BY T1.enw_casgliad, T1.enw_is_set_casgliad ORDER BY COUNT(T2.id_gwrthrych_dogfen) DESC LIMIT 1
SELECT T1.disgrifiad FROM gwrthrychau_dogfen AS T1 INNER JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen WHERE T2.id_casgliad = (SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau') AND T1.perchennog = (SELECT perchennog FROM gwrthrychau_dogfen ORDER BY perchennog DESC LIMIT 1) AND strftime('%Y', T1.disgrifiad) = '2000'
SELECT T1.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen WHERE T2.id_casgliad = (SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau') AND T1.enw_is_set_dogfen = 'Gorau for 2000'
SELECT G.disgrifiad FROM gwrthrychau_dogfen AS G JOIN dogfennau_mewn_casgliadau AS DMC ON G.id_gwrthrych_dogfen = DMC.id_gwrthrych_dogfen JOIN casgliadau AS C ON DMC.id_casgliad = C.id_casgliad WHERE C.enw_casgliad = 'Gorau' AND G.disgrifiad = 'Gorau for 2000' AND DMC.id_gwrthrych_dogfen NOT IN ( SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen JOIN is_setiau_dogfen ON gwrthrychau_dogfen.id_gwrthrych_dogfen = is_setiau_dogfen.id_gwrthrych_dogfen WHERE is_setiau_dogfen.enw_is_set_dogfen = 'Gorau' )
SELECT T1.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T1 JOIN casgliadau AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen WHERE T2.enw_casgliad = 'Gorau' AND T1.disgrifiad != 'Gorau for 2000'
SELECT gwrthrychau_dogfen.disgrifiad FROM gwrthrychau_dogfen JOIN dogfennau_mewn_casgliadau ON gwrthrychau_dogfen.id_gwrthrych_dogfen = dogfennau_mewn_casgliadau.id_gwrthrych_dogfen JOIN casgliadau ON dogfennau_mewn_casgliadau.id_casgliad = casgliadau.id_casgliad WHERE casgliadau.enw_casgliad = 'Gorau' OR gwrthrychau_dogfen.perchennog = 'Gorau' AND gwrthrychau_dogfen.id_gwrthrych_dogfen > 2000
SELECT T1.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen JOIN casgliadau AS T3 ON T2.id_casgliad = T3.id_casgliad WHERE T3.enw_casgliad = 'Gorau' OR T1.enw_is_set_dogfen = 'Gorau for 2000'
SELECT enw_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau'
SELECT enw_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau'
SELECT casgliadau.enw_casgliad FROM casgliadau WHERE casgliadau.id_casgliad = ( SELECT id_casgliad FROM casgliadau ORDER BY enw_casgliad LIMIT 1 )
SELECT T1.enw_casgliad FROM casgliadau AS T1 WHERE T1.enw_casgliad = 'Gorau'
SELECT T1.enw_is_set_casgliad FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad GROUP BY T1.enw_is_set_casgliad ORDER BY COUNT(T2.id_casgliad) DESC LIMIT 1
SELECT enw_is_set_casgliad FROM is_setiau_casgliad WHERE id_is_set_casgliad = ( SELECT id_is_set_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau' )
SELECT count(*) FROM caneuon WHERE enw LIKE '%Cariad%'
SELECT enw FROM caneuon WHERE iaith = 'esgynnol'
SELECT enw, iaith FROM caneuon
SELECT MAX(ansawdd_sain_llais) FROM sgor_perfformiad, caneuon WHERE id_caneuon = id GROUP BY id_caneuon
SELECT sgor_perfformiad.ansawdd_sain_llais, sgor_perfformiad.tempo_rhythm, sgor_perfformiad.presenoldeb_llwyfan FROM sgor_perfformiad JOIN cyfranogwyr ON sgor_perfformiad.id_cyfranogwr = cyfranogwyr.id WHERE cyfranogwyr.enw = 'Freeway'
SELECT id, iaith, artist_gwreiddiol FROM caneuon WHERE enw != 'Love'
SELECT T1.enw FROM caneuon AS T1 INNER JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_caneuon WHERE T1.cyfieithiad_saesneg = 'All the streets of love'
SELECT presenoldeb_llwyfan FROM sgor_perfformiad JOIN caneuon ON sgor_perfformiad.id_caneuon = caneuon.id WHERE iaith = 'Saesneg'
SELECT T1.id, T1.enw FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr GROUP BY T1.id, T1.enw HAVING count(T2.id_caneuon) >= 2
SELECT T1.id, T1.enw, T1.poblogrwydd FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr GROUP BY T1.id, T1.enw, T1.poblogrwydd ORDER BY COUNT(T2.id_caneuon)
SELECT T1.id, T1.enw FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr WHERE T2.ansawdd_sain_llais = 5
SELECT T1.ansawdd_sain_llais FROM sgor_perfformiad AS T1 JOIN caneuon AS T2 ON T1.id_caneuon = T2.id WHERE T2.enw = 'Merched y Balcanau' AND T2.iaith = 'Saesneg'
SELECT T1.id, T1.enw FROM cyfranogwyr AS T1 INNER JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr GROUP BY T1.id, T1.enw ORDER BY COUNT(T2.id_cyfranogwr) DESC LIMIT 1
SELECT COUNT(id_cyfranogwr) FROM sgor_perfformiad WHERE presenoldeb_llwyfan < 7 OR presenoldeb_llwyfan > 9
SELECT count(*) FROM caneuon WHERE id_caneuon IS NULL
SELECT iaith FROM caneuon GROUP BY iaith
SELECT DISTINCT cyfranogwyr.enw FROM cyfranogwyr JOIN sgor_perfformiad ON cyfranogwyr.id = sgor_perfformiad.id_cyfranogwr WHERE caneuon.cyfieithiad_saesneg = 'Saesneg'
SELECT T1.enw, T1.poblogrwydd FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr WHERE T2.id_caneuon IN (SELECT id FROM caneuon WHERE iaith = 'Croateg') UNION ALL SELECT T1.enw, T1.poblogrwydd FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr WHERE T2.id_caneuon IN (SELECT id FROM caneuon WHERE iaith = 'Saesneg')
SELECT enw FROM caneuon WHERE iaith = "Yw"
SELECT T1.enw FROM cyfranogwyr JOIN sgor_perfformiad ON cyfranogwyr.id = sgor_perfformiad.id_cyfranogwr WHERE sgor_perfformiad.tempo_rhythm > 5 ORDER BY sgor_perfformiad.ansawdd_sain_llais DESC
SELECT COUNT(DISTINCT cod_dinas) FROM dinas
SELECT count(*) FROM dinas
SELECT DISTINCT enw_dinas FROM dinas
SELECT enw_dinas FROM dinas
SELECT COUNT(DISTINCT gwlad) FROM dinas
SELECT count(*) FROM dinas
SELECT "enw_dinas", "cod_dinas", "talaith", "gwlad" FROM dinas
SELECT enw_dinas, cod_dinas, talaith, gwlad FROM dinas
SELECT lledred, hydred FROM dinas WHERE enw_dinas = "Baltimore"
SELECT lledred, hydred FROM dinas WHERE enw_dinas = "Baltimore"
SELECT enw_dinas FROM dinas WHERE talaith = 'PA'
SELECT enw_dinas FROM dinas
SELECT COUNT(cod_dinas) FROM dinas WHERE gwlad = 'Canada'
SELECT count(*) FROM dinas WHERE gwlad = 'Canada'
SELECT T1.enw_dinas FROM dinas AS T1 JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas = T2.cod_dinas2 WHERE T2.pellter = 1 AND T1.gwlad = "USA" ORDER BY T1.lledred
SELECT enw_dinas FROM dinas WHERE gwlad = 'USA' ORDER BY lledred
SELECT talaith, count(cod_dinas) FROM dinas GROUP BY talaith
SELECT DISTINCT talaith FROM dinas
SELECT gwlad, COUNT(cod_dinas) FROM dinas GROUP BY gwlad
SELECT COUNT(DISTINCT cod_dinas) FROM dinas
SELECT DISTINCT gwlad FROM dinas
SELECT DISTINCT cod_dinas FROM dinas GROUP BY cod_dinas HAVING count(*) >= 2
SELECT "talaith" FROM dinas GROUP BY "talaith" ORDER BY COUNT(*) DESC LIMIT 1
SELECT enw_dinas FROM dinas ORDER BY lledred DESC LIMIT 1
SELECT gwlad FROM dinas GROUP BY gwlad ORDER BY COUNT(cod_dinas) ASC LIMIT 1
SELECT gwlad FROM dinas GROUP BY gwlad ORDER BY COUNT(*) ASC LIMIT 1
SELECT T1.enw_cyntaf, T1.cyfenw FROM myfyriwr JOIN dinas ON myfyriwr.cod_dinas = dinas.cod_dinas WHERE dinas.gwlad = 'MD'
SELECT T1.enw_cyntaf /*from myfyriwr INNER JOIN dinas ON myfyriwr.cod_dinas = dinas.cod_dinas WHERE dinas.talaith = 'MD'*/ WHERE myfyriwr.cod_dinas LIKE 'MD'
SELECT COUNT(id_myfyriwr) FROM myfyriwr WHERE cod_dinas = 'CH'
SELECT COUNT(T1.id_myfyriwr) FROM myfyriwr AS T1 JOIN dinas AS T2 ON T1.cod_dinas = T2.cod_dinas WHERE T2.enw_dinas = 'Tsieina'
SELECT "enw_cyntaf", "prif_bwnc" FROM myfyriwr WHERE "cod_dinas" = "Baltimore"
SELECT "enw_cyntaf", "prif_bwnc" FROM myfyriwr WHERE "cod_dinas" = "Baltimore"
SELECT gwlad, COUNT(id_myfyriwr) FROM myfyriwr GROUP BY gwlad
SELECT COUNT(T1.id_myfyriwr) FROM myfyriwr AS T1 JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas = T2.cod_dinas1 GROUP BY T1.cod_dinas
SELECT COUNT(T1.enw_dinas) FROM dinas AS T1 INNER JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas
SELECT COUNT(id_myfyriwr) FROM myfyriwr
SELECT "talaith" FROM myfyriwr GROUP BY "talaith" ORDER BY COUNT(*) DESC LIMIT 1
SELECT dinas.enw_dinas FROM dinas JOIN myfyriwr ON dinas.cod_dinas = myfyriwr.cod_dinas GROUP BY dinas.enw_dinas ORDER BY COUNT(myfyriwr.id_myfyriwr) DESC LIMIT 1
SELECT d.gwlad FROM dinas AS d JOIN myfyriwr AS m ON d.cod_dinas = m.cod_dinas GROUP BY d.gwlad ORDER BY COUNT(m.id_myfyriwr) ASC LIMIT 1
SELECT DISTINCT gwlad FROM myfyriwr JOIN dinas ON myfyriwr.cod_dinas = dinas.cod_dinas GROUP BY gwlad ORDER BY count(myfyriwr.id_myfyriwr) ASC LIMIT 1
SELECT T1.enw_dinas FROM dinas AS T1 INNER JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T1.enw_dinas HAVING count(T2.id_myfyriwr) >= 3
SELECT T1.enw_dinas FROM dinas AS T1 INNER JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T1.enw_dinas HAVING count(T2.id_myfyriwr) >= 3
SELECT "talaith" FROM dinas WHERE "lledred" > 5
SELECT DISTINCT t.talaith FROM dinas AS t JOIN myfyriwr AS m ON t.cod_dinas = m.cod_dinas GROUP BY t.talaith HAVING COUNT(m.id_myfyriwr) > 5
SELECT id_myfyriwr FROM myfyriwr WHERE cod_dinas NOT LIKE 'USA%'
SELECT id_myfyriwr FROM myfyriwr WHERE cod_dinas IN (SELECT cod_dinas FROM dinas WHERE gwlad = 'USA')
SELECT id_myfyriwr FROM myfyriwr WHERE rhyw = 'F' AND cod_dinas = 'PA'
SELECT id_myfyriwr FROM myfyriwr WHERE prif_bwnc = 14 AND cynghorydd LIKE 'PA'
SELECT id_myfyriwr FROM myfyriwr WHERE cod_dinas NOT LIKE 'USA%'
SELECT id_myfyriwr FROM myfyriwr WHERE cod_dinas NOT LIKE 'USA%'
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = "BAL" AND cod_dinas2 = "CHI"
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = 'BAL' AND cod_dinas2 = 'CHI'
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = 'Boston' AND cod_dinas2 = 'Newark'
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = 'Boston' AND cod_dinas2 = 'Newark'
SELECT max(pellter) FROM pellter_uniongyrchol
SELECT pellter FROM "pellter_uniongyrchol" ORDER BY pellter DESC LIMIT 1
SELECT cod_dinas1, cod_dinas2, pellter FROM pellter_uniongyrchol ORDER BY pellter DESC LIMIT 1
SELECT cod_dinas FROM pellter_uniongyrchol ORDER BY pellter DESC LIMIT 1
SELECT cod_dinas1, cod_dinas2 FROM pellter_uniongyrchol WHERE pellter > 1
SELECT cod_dinas FROM dinas WHERE lledred > (SELECT avg(pellter) FROM pellter_uniongyrchol)
SELECT cod_dinas1, cod_dinas2 FROM pellter_uniongyrchol WHERE pellter < 1000
SELECT cod_dinas FROM dinas WHERE pellter < 1000
SELECT SUM(pellter) FROM pellter_uniongyrchol AS p1 JOIN dinas AS d1 ON p1.cod_dinas1 = d1.cod_dinas WHERE d1.enw_dinas = 'BAL'
SELECT sum(pellter) FROM pellter_uniongyrchol WHERE cod_dinas1 = 'BAL'
SELECT SUM(pellter) FROM pellter_uniongyrchol WHERE cod_dinas1 = 'Boston'
SELECT p.pellter FROM dinas AS d1 JOIN pellter_uniongyrchol AS p ON d1.cod_dinas = p.cod_dinas1 WHERE d1.enw_dinas = 'Boston'
SELECT enw_dinas FROM dinas WHERE enw_dinas = 'Chicago'
SELECT enw_dinas FROM dinas WHERE cod_dinas = '31000'
SELECT enw_dinas FROM dinas ORDER BY lledred DESC LIMIT 1
SELECT enw_dinas FROM dinas WHERE pellter = (SELECT max(pellter) FROM pellter_uniongyrchol WHERE cod_dinas2 = 'Boston')
SELECT d.cod_dinas, p.pellter FROM dinas AS d JOIN pellter_uniongyrchol AS p ON d.cod_dinas = p.cod_dinas2
SELECT T1.cod_dinas, SUM(T2.pellter) FROM myfyriwr AS T1 INNER JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas = T2.cod_dinas1 GROUP BY T1.cod_dinas
SELECT d.enw_dinas, SUM(p.pellter) FROM dinas AS d JOIN pellter_uniongyrchol AS p ON d.cod_dinas = p.cod_dinas2 GROUP BY d.enw_dinas
SELECT d.enw_dinas, sum(p.pellter) FROM dinas AS d JOIN pellter_uniongyrchol AS p ON d.cod_dinas = p.cod_dinas2 GROUP BY d.enw_dinas
SELECT pellter FROM pellter_uniongyrchol WHERE (cod_dinas1 = (SELECT cod_dinas FROM dinas WHERE enw_dinas = 'Linda Smith') OR cod_dinas1 = (SELECT cod_dinas FROM dinas WHERE enw_dinas = 'Tracy Kim')) AND cod_dinas2 = (SELECT cod_dinas FROM dinas WHERE enw_dinas = 'Linda Smith') AND cod_dinas2 = (SELECT cod_dinas FROM dinas WHERE enw_dinas = 'Tracy Kim')
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = (SELECT cod_dinas FROM myfyriwr WHERE enw_cyntaf = 'Linda' AND cyfenw = 'Smith') AND cod_dinas2 = (SELECT cod_dinas FROM myfyriwr WHERE enw_cyntaf = 'Tracy' AND cyfenw = 'Kim')
SELECT enw_cyntaf, cyfenw FROM myfyriwr WHERE cyfenw = "Linda Smith" LIMIT 1
SELECT T1.enw_cyntaf FROM myfyriwr AS T1 JOIN pellter_uniongyrchol AS T2 ON T1.id_myfyriwr = T2.cod_dinas1 WHERE T1.enw_cyntaf = 'Linda Smith' LIMIT 1
SELECT dinas.enw_dinas FROM myfyriwr JOIN dinas ON myfyriwr.cod_dinas = dinas.cod_dinas WHERE myfyriwr.enw_cyntaf = 'Linda'
SELECT T1.talaith FROM dinas AS T1 INNER JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas WHERE T2.enw_cyntaf = "Linda"
SELECT * FROM morwyr WHERE oedran > 30
SELECT enw FROM morwyr WHERE sgor > 30
SELECT enw, oedran FROM morwyr WHERE oedran < 30
SELECT enw, oedran FROM morwyr WHERE oedran > 30
SELECT T1.enw FROM morwyr INNER JOIN archebion ON morwyr.id_morwr = archebion.id_morwr INNER JOIN cychod ON archebion.id_cwch = cychod.id_cwch
SELECT DISTINCT id_cwch FROM cychod INNER JOIN archebion ON cychod.id_cwch = archebion.id_cwch WHERE archebion.id_morwr = 1
SELECT T1.enw FROM archebion AS T1 JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.id_cwch = 102
SELECT m.enw FROM morwyr AS m JOIN archebion AS a ON m.id_morwr = a.id_morwr JOIN cychod AS c ON a.id_cwch = c.id_cwch WHERE c.id_cwch = 102
SELECT DISTINCT id_cwch FROM cychod JOIN archebion ON cychod.id_cwch = archebion.id_cwch
SELECT id_cwch FROM cychod
SELECT enw FROM morwyr WHERE enw LIKE '%e%'
SELECT enw FROM morwyr WHERE enw LIKE '%e%'
SELECT id_morwr FROM morwyr WHERE sgor > (SELECT max(sgor) FROM morwyr)
SELECT enw FROM morwyr WHERE sgor = (SELECT MIN(sgor) FROM morwyr)
SELECT DISTINCT enw FROM morwyr WHERE sgor > 7
SELECT enw FROM morwyr WHERE sgor > 7
SELECT morwyr.enw FROM morwyr JOIN archebion ON morwyr.id_morwr = archebion.id_morwr GROUP BY morwyr.id_morwr HAVING COUNT(archebion.id_cwch) >= 1
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch GROUP BY T1.enw HAVING count(T2.id_cwch) > 1
SELECT morwyr.enw, morwyr.id_morwr FROM morwyr JOIN archebion ON morwyr.id_morwr = archebion.id_morwr WHERE morwyr.id_morwr IN (SELECT id_morwr FROM archebion GROUP BY id_morwr HAVING COUNT(id_cwch) > 1)
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch GROUP BY T1.enw HAVING count(T2.id_cwch) >= 2
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.lliw = 'cynnyrch' OR T3.lliw = 'glas'
SELECT DISTINCT T1.sgor FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.lliw = 'cynnal' OR T3.lliw = 'glas'
SELECT T1.enw, T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T2.id_cwch IN (SELECT id_cwch FROM cychod WHERE lliw = 'cynffrag' OR lliw = 'glas')
SELECT T1.enw, T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T2.id_cwch IN (SELECT id_cwch FROM cychod WHERE lliw = 'cynydd') OR T2.id_cwch IN (SELECT id_cwch FROM cychod WHERE lliw = 'glas')
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.lliw = 'cynnyrch' OR T3.lliw = 'glas'
SELECT m."id_morwr" FROM morwyr AS m JOIN archebion AS a ON m."id_morwr" = a."id_morwr" JOIN cychod AS c ON a."id_cwch" = c."id_cwch" WHERE c."lliw" = "coth" OR c."lliw" = "glas"
SELECT T1.enw, T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T2.id_cwch IN (SELECT id_cwch FROM cychod WHERE lliw = 'cynffrag') OR T2.id_cwch IN (SELECT id_cwch FROM cychod WHERE lliw = 'glas')
SELECT T1.enw, T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T2.id_cwch IN (SELECT id_cwch FROM cychod WHERE lliw = 'cynffrag') OR T2.id_cwch IN (SELECT id_cwch FROM cychod WHERE lliw = 'gron')
SELECT id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT enw, id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT enw, id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT T1.enw FROM morwyr WHERE T1.id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT enw FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT morwyr.enw FROM morwyr JOIN archebion ON morwyr.id_morwr = archebion.id_morwr WHERE archebion.id_cwch = 103
SELECT T1.enw FROM morwyr JOIN archebion ON morwyr.id_morwr = archebion.id_morwr WHERE archebion.id_cwch = 103
SELECT enw FROM morwyr WHERE sgor > (SELECT max(sgor) FROM morwyr WHERE enw = 'Luis')
SELECT enw FROM morwyr WHERE sgor > (SELECT max(sgor) FROM morwyr WHERE enw = 'Luis')
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T1.sgor > (SELECT sgor FROM morwyr WHERE enw = 'Luis')
SELECT enw FROM morwyr WHERE sgor > (SELECT sgor FROM morwyr WHERE enw = 'Luis')
SELECT T1.enw FROM morwyr JOIN archebion ON morwyr.id_morwr = archebion.id_morwr WHERE T1.sgor > 2
SELECT T1.enw, T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T1.sgor >= 3
SELECT enw, oedran FROM morwyr ORDER BY sgor DESC LIMIT 1
SELECT enw, oedran FROM morwyr ORDER BY oedran DESC LIMIT 1
SELECT enw FROM morwyr
SELECT enw FROM morwyr
SELECT avg(oedran) FROM morwyr WHERE sgor = 7
SELECT avg(oedran) FROM morwyr WHERE sgor = 7
SELECT enw FROM morwyr WHERE enw LIKE 'D%'
SELECT COUNT(*) FROM morwyr WHERE enw LIKE 'D%'
SELECT max(sgor) AS cyfartalog_sgor, max(oedran) AS oedran_mwyaf FROM morwyr
SELECT SUM(sgor), MAX(oedran) FROM morwyr GROUP BY enw
SELECT count(archebion.id_cwch) FROM archebion
SELECT A.id_morwr FROM archebion AS A JOIN cychod AS C ON A.id_cwch = C.id_cwch
SELECT count(T1.id_cwch) FROM cychod AS T1 JOIN archebion AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.diwrnod = 'diddymus' AND T1.id_cwch > 50
SELECT A.diwrnod FROM archebion AS A JOIN cychod AS C ON A.id_cwch = C.id_cwch WHERE C.lliw LIKE '%50%'
SELECT count(t1.id_cwch) FROM cychod AS t1 JOIN archebion AS t2 ON t1.id_cwch = t2.id_cwch GROUP BY t1.id_cwch HAVING count(t2.id_morwr) > 1
SELECT T1.enw FROM cychod AS T1 JOIN archebion AS T2 ON T1.id_cwch = T2.id_cwch GROUP BY T1.enw HAVING count(T2.id_morwr) > 1
SELECT count("*") FROM archebion WHERE id_cwch IN (SELECT id_cwch FROM cychod) AND diwrnod = 'diddymus'
SELECT T1.id_morwr, T2.enw FROM archebion AS T1 JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch WHERE T1.id_morwr > 1
SELECT avg(sgor), avg(oedran) FROM morwyr WHERE id_morwr IN (SELECT id_morwr FROM archebion WHERE id_cwch = (SELECT id_cwch FROM cychod WHERE lliw = 'cynnar')) GROUP BY sgor
SELECT T1.sgor, T1.oedran FROM morwyr INNER JOIN archebion ON morwyr.id_morwr = archebion.id_morwr WHERE archebion.diwrnod = 'coch'
SELECT enw, sgor, oedran FROM morwyr ORDER BY sgor, oedran
SELECT enw, sgor, oedran FROM morwyr ORDER BY sgor DESC, oedran DESC
SELECT count(*) FROM cychod
SELECT T1.enw FROM cychod AS T1
SELECT enw FROM cychod WHERE lliw = 'coch'
SELECT enw FROM cychod WHERE lliw = 'cynydd'
SELECT T1.enw FROM cychod AS T1 JOIN archebion AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.id_morwr IN (SELECT id_morwr FROM morwyr WHERE oedran BETWEEN 20 AND 30)
SELECT T1.enw FROM cychod AS T1 JOIN archebion AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.id_morwr BETWEEN 20 AND 30
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T1.sgor > (SELECT max(sgor) FROM morwyr WHERE id_morwr IN (SELECT id_morwr FROM archebion WHERE id_cwch IN (SELECT id_cwch FROM cychod WHERE lliw = 'coth')) AND T1.enw = T3.enw AND T1.enw = T2.enw) AND T3.lliw = 'coth'
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.lliw = 'coch' AND T1.sgor > (SELECT MAX(sgor) FROM morwyr)
SELECT max(sgor) FROM morwyr
SELECT max(sgor) FROM morwyr
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.enw = 'Melon'
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T2.id_cwch = (SELECT id_cwch FROM cychod WHERE enw = 'Melon')
SELECT enw, oedran FROM morwyr ORDER BY sgor DESC
SELECT enw, oedran FROM morwyr ORDER BY sgor DESC
SELECT model FROM clustffon
SELECT model FROM clustffon ORDER BY pris DESC LIMIT 1
SELECT DISTINCT model FROM clustffon
SELECT DISTINCT model FROM clustffon
SELECT dosbarth FROM clustffon GROUP BY dosbarth ORDER BY COUNT(*) DESC LIMIT 1
SELECT dosbarth FROM clustffon GROUP BY dosbarth ORDER BY COUNT(*) DESC LIMIT 1
SELECT dosbarth FROM clustffon GROUP BY dosbarth HAVING count(*) > 2
SELECT dosbarth FROM clustffon GROUP BY dosbarth HAVING count(id_clustffon) <= 2
SELECT dosbarth, COUNT(*) FROM clustffon WHERE pris > 200 GROUP BY dosbarth
SELECT COUNT(DISTINCT id_clustffon) FROM clustffon WHERE pris > 200
SELECT padiau_clust FROM clustffon
SELECT DISTINCT(padiau_clust) FROM clustffon
SELECT model FROM clustffon ORDER BY nifer DESC LIMIT 2
SELECT pris FROM clustffon ORDER BY pris DESC LIMIT 2
SELECT model, dosbarth, gwneuthuriad FROM clustffon
SELECT model, dosbarth, gwneuthuriad FROM clustffon ORDER BY pris ASC LIMIT 1
SELECT sum(pris) FROM clustffon
SELECT sum(pris) FROM clustffon
SELECT DISTINCT dosbarth FROM clustffon WHERE padiau_clust IN ('Powlenni', 'Padiau Cysur')
SELECT DISTINCT dosbarth FROM clustffon WHERE padiau_clust LIKE '%Powlenni%' OR padiau_clust LIKE '%Padiau Cysur%'
SELECT COUNT(padiau_clust) FROM clustffon WHERE gwneuthuriad != 'Plastig'
SELECT padiau_clust FROM clustffon WHERE gwneuthuriad != 'Plastig'
SELECT T1.model FROM clustffon AS T1 JOIN stoc AS T2 ON T1.id_clustffon = T2.id_clustffon WHERE T1.pris < (SELECT AVG(pris) FROM clustffon)
SELECT model FROM clustffon WHERE pris < db_gyrrwr_gyfatebol
SELECT enw FROM siop ORDER BY dyddiad_agor
SELECT enw FROM siop ORDER BY dyddiad_agor
SELECT enw, cymdogaeth FROM siop WHERE cymdogaeth = 'Tarzana'
SELECT enw, parcio FROM siop WHERE cymdogaeth = "Tarzana"
SELECT DISTINCT cymdogaeth FROM siop
SELECT DISTINCT cymdogaeth FROM siop
SELECT cymdogaeth, COUNT(id_siop) AS nifer_siopau FROM siop GROUP BY cymdogaeth
SELECT cymdogaeth, COUNT(id_siop) FROM siop GROUP BY cymdogaeth
SELECT siop.enw, COUNT(stoc.id_clustffon) AS nifer_clustffonau FROM siop JOIN stoc ON siop.id_siop = stoc.id_siop GROUP BY siop.id_siop ORDER BY nifer_clustffonau DESC LIMIT 1
SELECT T1.enw, SUM(T2.nifer) FROM siop AS T1 INNER JOIN stoc AS T2 ON T1.id_siop = T2.id_siop GROUP BY T1.enw
SELECT T1.enw FROM siop AS T1 JOIN stoc AS T2 ON T1.id_siop = T2.id_siop WHERE T2.id_clustffon = (SELECT id_clustffon FROM clustffon WHERE id_clustffon = 1)
SELECT enw FROM siop WHERE id_clustffon IS NULL
SELECT model FROM clustffon WHERE id_clustffon NOT IN (SELECT id_clustffon FROM stoc)
SELECT T1.* FROM clustffon JOIN stoc ON clustffon.id_clustffon = stoc.id_clustffon WHERE stoc.nifer = 0
SELECT "model" FROM clustffon GROUP BY "model" ORDER BY SUM(nifer) DESC LIMIT 1
SELECT model FROM clustffon ORDER BY nifer DESC LIMIT 1
SELECT COUNT(DISTINCT clustffon.id_clustffon) FROM clustffon JOIN stoc ON clustffon.id_clustffon = stoc.id_clustffon WHERE stoc.id_siop = (SELECT id_siop FROM siop WHERE enw = 'Woodman')
SELECT nifer FROM stoc WHERE id_siop = (SELECT id_siop FROM siop WHERE enw = 'Woodman')
SELECT DISTINCT cymdogaeth FROM siop WHERE cymdogaeth NOT IN (SELECT cymdogaeth FROM siop INNER JOIN stoc ON siop.id_siop = stoc.id_siop)
SELECT T1.enw FROM siop AS T1 JOIN stoc AS T2 ON T1.id_siop = T2.id_siop WHERE T2.id_clustffon IS NULL
SELECT count(*) FROM cynhadledd
SELECT count(*) FROM cynhadledd
SELECT enw_cynhadledd FROM cynhadledd
SELECT DISTINCT enw_sefydliad FROM sefydliad
SELECT enw_cynhadledd, blwyddyn, lleoliad FROM cynhadledd
SELECT enw_cynhadledd, blwyddyn, lleoliad FROM cynhadledd
SELECT T1.enw_sefydliad, COUNT(T2.id_cynhadledd) FROM sefydliad AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_sefydliad = T2.id_sefydliad GROUP BY T1.enw_sefydliad
SELECT c.enw_cynhadledd, COUNT(cc.id_cynhadledd) AS weithiau_digwyddedwyd FROM cynhadledd AS c JOIN cyfranogiad_cynhadledd AS cc ON c.id_cynhadledd = cc.id_cynhadledd GROUP BY c.enw_cynhadledd
SELECT blwyddyn, COUNT(DISTINCT id_cynhadledd) FROM cynhadledd GROUP BY blwyddyn
SELECT count(cynhadledd.id_cynhadledd) FROM cynhadledd JOIN cyfranogiad_cynhadledd ON cynhadledd.id_cynhadledd = cyfranogiad_cynhadledd.id_cynhadledd WHERE cynhadledd.blwyddyn = 2022
SELECT blwyddyn FROM cynhadledd ORDER BY (SELECT COUNT(*) FROM cynhadledd) ASC LIMIT 1
SELECT blwyddyn FROM cynhadledd ORDER BY (SELECT COUNT(*) FROM cyfranogiad_cynhadledd WHERE id_cynhadledd = cynhadledd.id_cynhadledd) DESC LIMIT 1
SELECT lleoliad FROM cynhadledd GROUP BY lleoliad HAVING count(*) >= 2
SELECT DISTINCT lleoliad FROM cynhadledd GROUP BY lleoliad HAVING count(*) >= 2
SELECT enw_sefydliad, lleoliad, sefydlwyd FROM sefydliad
SELECT enw_sefydliad, lleoliad, sefydlwyd FROM sefydliad
SELECT COUNT("id_sefydliad") FROM "sefydliad" WHERE "sefydlwyd" BETWEEN 1850 AND 1900
SELECT COUNT(DISTINCT "id_sefydliad") FROM sefydliad WHERE sefydlwyd BETWEEN 1850 AND 1900
SELECT enw_sefydliad, lleoliad FROM sefydliad ORDER BY sefydlwyd DESC LIMIT 1
SELECT enw_sefydliad, lleoliad FROM sefydliad ORDER BY sefydlwyd DESC LIMIT 1
SELECT t1.enw_sefydliad, COUNT(t2.id_staff) FROM sefydliad AS t1 JOIN staff AS t2 ON t1.id_sefydliad = t2.id_sefydliad WHERE t1.sefydlwyd > 1800 GROUP BY t1.enw_sefydliad
SELECT T1.enw_sefydliad FROM sefydliad AS T1 INNER JOIN staff AS T2 ON T1.id_sefydliad = T2.id_sefydliad WHERE T1.sefydlwyd > 1800 GROUP BY T1.id_sefydliad, T1.enw_sefydliad
SELECT T1.enw_sefydliad FROM sefydliad AS T1 WHERE NOT EXISTS (SELECT 1 FROM staff AS T2 WHERE T1.id_sefydliad = T2.id_sefydliad)
SELECT s.enw_sefydliad FROM sefydliad AS s LEFT JOIN staff AS st ON s.id_sefydliad = st.id_sefydliad WHERE st.id_staff IS NULL
SELECT enw FROM staff WHERE oedran > 18
SELECT enw FROM staff WHERE oedran > (SELECT AVG(oedran) FROM staff)
SELECT max(oedran) AS oedran_mwyaf, min(oedran) AS oedran_lleiaf FROM staff WHERE cenedligrwydd = 'Unol Daleithiau'
SELECT max(oedran) AS oedrannau_mwyaf, min(oedran) AS oedrannau_lleiaf FROM staff
SELECT T1.enw_sefydliad FROM sefydliad AS T1 INNER JOIN staff AS T2 ON T1.id_sefydliad = T2.id_sefydliad WHERE T2.cenedligrwydd = 'Canada'
SELECT T1.enw_sefydliad FROM sefydliad AS T1 INNER JOIN staff AS T2 ON T1.id_sefydliad = T2.id_sefydliad WHERE T2.cenedligrwydd = 'Canada'
SELECT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.rol = 'Siaradwr' AND T2.rol = 'Noddwr'
SELECT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.rol = 'Siaradwr' AND T2.rol = 'Noddwr'
SELECT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.rol = 'ACL'
SELECT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.id_cynhadledd IN (SELECT id_cynhadledd FROM cynhadledd WHERE rhyn = 'ACL' UNION SELECT id_cynhadledd FROM cynhadledd WHERE rhyn = 'NACCL')
SELECT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.id_cynhadledd IN (SELECT id_cynhadledd FROM cynhadledd WHERE blwyddyn = 2003 OR blwyddyn = 2004)
SELECT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.id_cynhadledd IN (SELECT id_cynhadledd FROM cynhadledd WHERE blwyddyn = 2003 OR blwyddyn = 2004)
SELECT c.enw_cynhadledd, c.blwyddyn, COUNT(cc.id_staff) AS nifer_cyfranogwyr FROM cynhadledd AS c JOIN cyfranogiad_cynhadledd AS cc ON c.id_cynhadledd = cc.id_cynhadledd GROUP BY c.id_cynhadledd, c.enw_cynhadledd, c.blwyddyn
SELECT c.enw_cynhadledd, c.blwyddyn, COUNT(cc.id_staff) AS nifer_cyfranogwyr FROM cynhadledd AS c JOIN cyfranogiad_cynhadledd AS cc ON c.id_cynhadledd = cc.id_cynhadledd GROUP BY c.id_cynhadledd, c.enw_cynhadledd, c.blwyddyn
SELECT enw_sefydliad FROM sefydliad ORDER BY sefydlwyd DESC LIMIT 2
SELECT enw_sefydliad FROM sefydliad ORDER BY sefydlwyd DESC LIMIT 2
SELECT T1.enw, T1.cenedligrwydd FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff
SELECT T1.enw, T1.cenedligrwydd FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff
SELECT T1.enw_sefydliad, T1.lleoliad FROM sefydliad AS T1 WHERE T1.sefydlwyd = (SELECT max(sefydlwyd) FROM sefydliad) AND NOT EXISTS (SELECT 1 FROM staff AS T2 JOIN cyfranogiad_cynhadledd AS T3 WHERE T2.id_sefydliad = T1.id_sefydliad AND T3.id_cynhadledd IN (SELECT id_cynhadledd FROM cynhadledd WHERE strftime('%Y', cyhoeddwyd) = '2004'))
SELECT T1.enw_sefydliad, T1.lleoliad FROM sefydliad AS T1 WHERE T1.sefydlwyd >= (SELECT max(sefydlwyd) FROM staff AS T2 INNER JOIN cyfranogiad_cynhadledd AS T3 ON T2.id_staff = T3.id_staff WHERE T3.id_cynhadledd IN (SELECT id_cynhadledd FROM cynhadledd WHERE blwyddyn = 2004))
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC LIMIT 1
SELECT enw_peilot, oedran FROM sgiliau_peilot ORDER BY oedran
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran > (SELECT AVG(oedran) FROM sgiliau_peilot)
SELECT * FROM sgiliau_peilot WHERE oedran < 30
SELECT * FROM sgiliau_peilot WHERE oedran < 30
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' AND oedran < 35
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran > 35 AND enw_awyren = "Piper Cub"
SELECT lleoliad FROM awyrendy WHERE enw_awyren = 'F-14 Fighter'
SELECT T1.lleoliad FROM awyrendy AS T1 JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.enw_peilot = 'F-14 Fighter'
SELECT DISTINCT enw_awyren FROM awyrendy
SELECT COUNT(DISTINCT lleoliad) FROM awyrendy
SELECT T1.enw_awyren FROM awyrendy AS T1 INNER JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.enw_peilot = 'Jones' AND T2.oedran = 32
SELECT enw_awyren FROM awyrendy WHERE enw_awyren IN (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_peilot = 'Jones' AND oedran = 32)
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran < 40
SELECT COUNT("*") FROM sgiliau_peilot WHERE oedran > 40
SELECT T1.enw_awyren FROM awyrendy JOIN sgiliau_peilot ON awyrendy.enw_awyren = sgiliau_peilot.enw_awyren WHERE sgiliau_peilot.oedran < 35
SELECT COUNT(enw_peilot) FROM sgiliau_peilot WHERE oedran < 35
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' ORDER BY oedran ASC LIMIT 1
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' ORDER BY oedran ASC LIMIT 1
SELECT enw_awyren FROM awyrendy ORDER BY count(enw_peilot) DESC LIMIT 1
SELECT enw_awyren FROM awyrendy ORDER BY lleoliad DESC LIMIT 1
SELECT enw_awyren FROM awyrendy ORDER BY count(*) DESC LIMIT 1
SELECT enw_awyren FROM awyrendy ORDER BY lleoliad ASC LIMIT 1
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Chicago'
SELECT COUNT(enw_peilot) FROM sgiliau_peilot WHERE enw_awyren IN (SELECT enw_awyren FROM awyrendy WHERE lleoliad = 'Chicago')
SELECT A.enw_awyren FROM awyrendy AS A JOIN sgiliau_peilot AS S ON A.enw_awyren = S.enw_awyren WHERE S.enw_peilot = 'Smith' AND S.oedran = 41
SELECT enw_awyren FROM awyrendy WHERE enw_awyren IN (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_peilot = 'Smith' AND oedran = 41)
SELECT DISTINCT tleoliad FROM awyrendy
SELECT count(DISTINCT enw_awyren) FROM awyrendy INNER JOIN sgiliau_peilot ON awyrendy.enw_awyren = sgiliau_peilot.enw_awyren
SELECT T1.enw_awyren FROM awyrendy AS T1 INNER JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.enw_peilot = 'Smith'
SELECT COUNT(T1.enw_awyren) FROM awyrendy AS T1 INNER JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.enw_peilot = 'Smith'
SELECT A.enw_awyren FROM awyrendy AS A JOIN sgiliau_peilot AS S ON A.enw_awyren = S.enw_awyren WHERE S.oedran > 40
SELECT count(enw_awyren) FROM awyrendy WHERE enw_awyren IN (SELECT enw_awyren FROM sgiliau_peilot WHERE oedran > 40)
SELECT enw_peilot, oedran FROM sgiliau_peilot WHERE oedran BETWEEN 30 AND 40 ORDER BY oedran
SELECT * FROM sgiliau_peilot WHERE oedran BETWEEN 30 AND 40 LIMIT 10 OFFSET 0
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran
SELECT lleoliad FROM awyrendy
SELECT lleoliad FROM awyrendy
SELECT DISTINCT enw_awyren FROM awyrendy WHERE enw_awyren IN (SELECT enw_awyren FROM sgiliau_peilot)
SELECT enw_awyren FROM awyrendy
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran < 40 OR oedran > 30
SELECT COUNT("*") FROM sgiliau_peilot WHERE oedran > 40 OR oedran < 30
SELECT enw_peilot, oedran FROM sgiliau_peilot WHERE enw_peilot LIKE 'Piper Cub' OR enw_peilot LIKE 'F-14 Fighter' AND oedran > 35 OR oedran < 30
SELECT enw_peilot, oedran FROM sgiliau_peilot WHERE enw_peilot IN (SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub') AND oedran > 35 OR enw_peilot IN (SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'F-14 Fighter') AND oedran < 30
SELECT enw_peilot, enw_awyren FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad = 'Piper Cub' AND sgiliau_peilot.enw_peilot <> 'B-52 Bomber'
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' AND enw_peilot NOT IN (SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'B-52 Bomber')
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren LIKE "%Piper Cub%" OR enw_awyren LIKE "%B-52 Bomber%"
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren IN (SELECT enw_awyren FROM awyrendy WHERE lleoliad LIKE '%Piper Cub%' OR lleoliad LIKE '%B-52 Bomber%')
SELECT max(oedran) AS oedrannau_cyfartalog, max(lleoliad) AS lleiaf_yr_holl_beilotiaid FROM sgiliau_peilot
SELECT DISTINCT oedran FROM sgiliau_peilot ORDER BY oedran DESC LIMIT 1
SELECT enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad IN ('Austin', 'Boston')
SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = 'Austin' OR T2.lleoliad = 'Boston'
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren LIKE 'Piper Cub' OR enw_awyren LIKE 'F-14 Fighter'
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren IN (SELECT enw_awyren FROM awyrendy WHERE lleoliad LIKE '%Piper Cub%' OR lleoliad LIKE '%F-14 Fighter%')
SELECT sum(oedran) FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren
SELECT sum(oedran) FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren
SELECT enw_peilot, COUNT(enw_awyren) FROM sgiliau_peilot GROUP BY enw_peilot
SELECT enw_awyren, COUNT(*) FROM awyrendy GROUP BY enw_awyren
SELECT enw_peilot, MAX(oedran) FROM sgiliau_peilot GROUP BY enw_peilot
SELECT T1.enw_awyren, T2.enw_peilot FROM awyrendy AS T1 JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren
SELECT enw_peilot FROM sgiliau_peilot
SELECT DISTINCT enw_awyren FROM awyrendy JOIN sgiliau_peilot ON awyrendy.enw_awyren = sgiliau_peilot.enw_awyren
SELECT MAX(oedran) FROM sgiliau_peilot
SELECT enw_peilot, oedran FROM sgiliau_peilot
SELECT sum(oedran) AS cyfathog, count(enw_peilot) AS hyd FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren
SELECT a.lleoliad, b.enw_peilot, b.oedran FROM awyrendy a JOIN sgiliau_peilot b ON a.enw_awyren = b.enw_awyren
SELECT COUNT(enw_peilot) FROM sgiliau_peilot WHERE oedran <= 35
SELECT DISTINCT enw_awyren, "oedran" FROM awyrendy WHERE "oedran" < 35
SELECT T1.lleoliad FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren
SELECT T1.lleoliad FROM awyrendy AS T1 JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.oedran = (SELECT MIN(oedran) FROM sgiliau_peilot)
SELECT T1.enw_peilot, T1.oedran FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = 'Austin'
SELECT enw_peilot, oedran FROM sgiliau_peilot WHERE enw_awyren IN (SELECT enw_awyren FROM awyrendy WHERE lleoliad = 'Austin')
SELECT DISTINCT enw_peilot FROM sgiliau_peilot WHERE oedran > (SELECT oedran FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub')
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran > (SELECT max(oedran) FROM sgiliau_peilot WHERE enw_awyren IN (SELECT enw_awyren FROM awyrendy WHERE lleoliad LIKE 'Piper Cub%'))
SELECT COUNT(enw_peilot) FROM sgiliau_peilot WHERE enw_awyren = 'F-14 Fighter'
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'F-14 Fighter'
SELECT enw_awyren FROM awyrendy WHERE enw_awyren LIKE '%Bomber%'
SELECT enw_awyren FROM awyrendy WHERE enw_awyren LIKE '%Bomber%'
SELECT count(*) FROM sgiliau_peilot WHERE oedran > (SELECT oedran FROM awyrendy WHERE enw_awyren = 'Piper Cub')
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran < (SELECT max(oedran) FROM sgiliau_peilot WHERE enw_peilot = (SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC LIMIT 1)) AND enw_peilot = (SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC LIMIT 1)
SELECT enw FROM dosbarth WHERE arwynebedd_km = (SELECT max(arwynebedd_km) FROM dosbarth)
SELECT arwynebedd_km, gwefan_llywodraeth FROM dosbarth WHERE poblogaeth = (SELECT MIN(poblogaeth) FROM dosbarth)
SELECT T1.enw, T1.poblogaeth FROM dosbarth AS T1 JOIN dosbarth_llefarydd AS T2 ON T1.id_dosbarth = T2.id_dosbarth WHERE T1.arwynebedd_km > (SELECT min(arwynebedd_km) FROM dosbarth)
SELECT enw, arwynebedd_km, arwynebedd_km * arwynebedd_km FROM dosbarth ORDER BY arwynebedd_km DESC LIMIT 1
SELECT poblogaeth FROM dosbarth WHERE arwynebedd_km IN ( SELECT arwynebedd_km FROM dosbarth ORDER BY arwynebedd_km DESC LIMIT 3 ) ORDER BY poblogaeth DESC
SELECT dosbarth.id_dosbarth, dosbarth.enw, dosbarth.gwefan_llywodraeth FROM dosbarth JOIN dosbarth_llefarydd ON dosbarth.id_dosbarth = dosbarth_llefarydd.id_dosbarth ORDER BY dosbarth.poblogaeth
SELECT enw FROM dosbarth WHERE gwefan_llywodraeth LIKE '%gov%'
SELECT "id_dosbarth", "enw" FROM dosbarth WHERE ("poblogaeth" > 4000 OR "arwynebedd_km" > 3000)
SELECT enw, teitl_araith FROM llefarydd
SELECT T1.enw, T1.oedran FROM lefarydd AS T1 JOIN dosbarth_llefarydd AS T2 ON T1.id_llefarydd = T2.id_llefarydd WHERE T1.safle = 1
SELECT llefarydd.enw, llefarydd.pwyntiau FROM llefarydd JOIN dosbarth_llefarydd ON llefarydd.id_llefarydd = dosbarth_llefarydd.id_llefarydd WHERE llefarydd.oedran > 40
SELECT enw FROM llefarydd ORDER BY oedran DESC LIMIT 1
SELECT * FROM "llefarydd" WHERE "pwyntiau" < (SELECT "pwyntiau" FROM "llefarydd" ORDER BY "pwyntiau" DESC LIMIT 1)
SELECT enw FROM dosbarth WHERE id_dosbarth IN (SELECT id_dosbarth FROM dosbarth_llefarydd GROUP BY id_dosbarth ORDER BY COUNT(*) DESC LIMIT 1)
SELECT T1.enw FROM llefarydd AS T1 JOIN dosbarth_llefarydd AS T2 ON T1.id_llefarydd = T2.id_llefarydd WHERE T2.blwyddyn_dechrau < '2004'
SELECT T1.enw, COUNT(T2.id_llefarydd) FROM dosbarth AS T1 JOIN dosbarth_llefarydd AS T2 ON T1.id_dosbarth = T2.id_dosbarth GROUP BY T1.enw
SELECT DISTINCT dosbarth.enw FROM dosbarth JOIN dosbarth_llefarydd ON dosbarth.id_dosbarth = dosbarth_llefarydd.id_dosbarth JOIN lefarydd ON dosbarth_llefarydd.id_llefarydd = lefarydd.id_llefarydd WHERE lefarydd.safle = 1 OR lefarydd.safle = 2
SELECT T1.enw FROM dosbarth AS T1 JOIN dosbarth_llefarydd AS T2 ON T1.id_dosbarth = T2.id_dosbarth GROUP BY T1.id_dosbarth HAVING COUNT(T2.id_llefarydd) > 1
SELECT COUNT(*) FROM dosbarth WHERE id_dosbarth NOT IN (SELECT id_dosbarth FROM dosbarth_llefarydd)
SELECT T1.enw FROM llefarydd AS T1 INNER JOIN dosbarth_llefarydd AS T2 ON T1.id_llefarydd = T2.id_llefarydd LEFT JOIN dosbarth AS T3 ON T2.id_dosbarth = T3.id_dosbarth WHERE T3.enw = ?
SELECT SUM(T1.poblogaeth), SUM(T2.poblogaeth) FROM dosbarth AS T1 JOIN dosbarth_llefarydd AS T3 ON T1.id_dosbarth = T3.id_dosbarth JOIN lefarydd AS T2 ON T3.id_llefarydd = T2.id_llefarydd
SELECT teitl FROM cerfluniau ORDER BY blwyddyn DESC LIMIT 1
SELECT teitl FROM cerfluniau ORDER BY blwyddyn DESC LIMIT 1
SELECT teitl, lleoliad FROM paentiadau ORDER BY blwyddyn DESC LIMIT 1
SELECT teitl, lleoliad FROM paentiadau ORDER BY blwyddyn ASC LIMIT 1
SELECT T1.teitl FROM cerfluniau AS T1 JOIN lleolion AS T2 ON T1.lleoliad = T2.enw WHERE T2.enw = 'Oriel 226'
SELECT DISTINCT teitl FROM cerfluniau WHERE lleoliad = 'Oriel 226'
SELECT "teitl", "lleoliad" FROM "paentiadau"
SELECT paentiadau.teitl, paentiadau.lleoliad FROM paentiadau
SELECT "teitl", "lleoliad" FROM "cerfluniau"
SELECT "teitl", "lleoliad" FROM "cerfluniau"
SELECT cyfrwng FROM paentiadau WHERE id_paentiad = 80
SELECT cyfrwng FROM paentiadau WHERE id_paentiad = 80
SELECT enw_cyntaf, cyfenw FROM artistiaid WHERE blwyddyn_geni > 1850
SELECT enw_cyntaf FROM artistiaid WHERE blwyddyn_geni > 1850
SELECT teitl, blwyddyn FROM cerfluniau WHERE lleoliad != 'Oriel 226'
SELECT enw_cyntaf, blwyddyn_geni FROM artistiaid WHERE id_artist IN (SELECT id_cerflunydd FROM cerfluniau WHERE lleoliad != 'Oriel 226')
SELECT T1.enw_cyntaf, T1.cyfenw FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.blwyddyn < 1900
SELECT T1.enw_cyntaf, T1.cyfenw FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.blwyddyn < 1900
SELECT T1.blwyddyn_geni FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.blwyddyn > 1920
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T1.blwyddyn_geni < 1920
SELECT enw_cyntaf, cyfenw FROM artistiaid ORDER BY blwyddyn_marwolaeth DESC LIMIT 1
SELECT enw_cyntaf FROM artistiaid ORDER BY blwyddyn_marwolaeth DESC LIMIT 1
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN artistiaid AS T2 ON T1.id_artist = T2.id_artist WHERE T2.blwyddyn_marwolaeth != 0
SELECT MAX(blwyddyn_marwolaeth) FROM artistiaid
SELECT enw_cyntaf, blwyddyn_geni, blwyddyn_marwolaeth FROM artistiaid ORDER BY blwyddyn_marwolaeth DESC LIMIT 1
SELECT MAX(blwyddyn_marwolaeth) FROM artistiaid
SELECT COUNT(paentiadau.id_paentiad) FROM paentiadau INNER JOIN cerfluniau ON paentiadau.id_paentiad = cerfluniau.id_cerflun WHERE cerfluniau.lleoliad = 'Oriel 240'
SELECT count(paentiadau.id_paentiad) FROM paentiadau JOIN cerfluniau ON paentiadau.id_paentiad = cerfluniau.id_cerflun WHERE cerfluniau.lleoliad = 'Oriel 240'
SELECT COUNT(paentiadau.id_paentiad) FROM paentiadau JOIN artistiaid ON paentiadau.id_peintiwr = artistiaid.id_artist WHERE artistiaid.blwyddyn_marwolaeth IS NULL
SELECT count(paentiadau.id_peintiwr) FROM artistiaid JOIN paentiadau ON artistiaid.id_artist = paentiadau.id_peintiwr ORDER BY artistiaid.blwyddyn_marwolaeth LIMIT 1
SELECT T1.teitl, T1.blwyddyn FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist WHERE T2.enw_cyntaf = 'Mary'
SELECT T1.teitl, T1.blwyddyn FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist WHERE T2.enw_cyntaf = 'Mary'
SELECT T1.lled_mm FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist WHERE T2.blwyddyn_geni < 1850
SELECT COUNT(teitl) FROM paentiadau WHERE id_peintiwr IN (SELECT id_artist FROM artistiaid WHERE blwyddyn_geni < 1850)
SELECT lleoliad, cyfrwng FROM paentiadau WHERE cyfrwng LIKE '%Pablo%'
SELECT lleoliad, cyfrwng FROM paentiadau WHERE id_peintiwr IN (SELECT id_artist FROM artistiaid WHERE enw_cyntaf = 'Pablo')
SELECT DISTINCT T1.enw_cyntaf, T1.cyfenw FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr JOIN cerfluniau AS T3 ON T1.id_artist = T3.id_cerflunydd
SELECT A.enw_cyntaf FROM artistiaid AS A JOIN paentiadau AS P ON A.id_artist = P.id_peintiwr JOIN cerfluniau AS C ON A.id_artist = C.id_cerflunydd
SELECT DISTINCT T1.enw_cyntaf, T1.cyfenw FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'olew' AND T2.cyfrwng = 'lithograffig'
SELECT DISTINCT T1.enw_cyntaf, T1.cyfenw FROM artistiaid AS T1 INNER JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'olew' INTERSECT SELECT DISTINCT T1.enw_cyntaf, T1.cyfenw FROM artistiaid AS T1 INNER JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.cyfrwng = 'lithograffig'
SELECT T1.blwyddyn_geni FROM artistiaid AS T1 INNER JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.blwyddyn = 1884 AND T2.teitl = 'cynfas'
SELECT T1.blwyddyn_geni FROM artistiaid AS T1 INNER JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.blwyddyn = 1884
SELECT DISTINCT T1.enw_cyntaf FROM artistiaid AS T1 INNER JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'olew' AND T2.lleoliad = 'Oriel 241'
SELECT A.enw_cyntaf FROM artistiaid AS A JOIN paentiadau AS P ON A.id_artist = P.id_peintiwr WHERE P.cyfrwng = 'olew' AND P.lleoliad = 'Oriel 241'
SELECT cyfrwng, COUNT(*) FROM paentiadau GROUP BY cyfrwng
SELECT COUNT(DISTINCT cyfrwng) FROM paentiadau GROUP BY cyfrwng
SELECT cyfrwng, MAX(uchder_mm) FROM paentiadau GROUP BY cyfrwng
SELECT cyfrwng, MAX(uchder_mm) AS uchder_cyfartalog FROM paentiadau GROUP BY cyfrwng
SELECT count(paentiadau.id_paentiad) FROM paentiadau INNER JOIN artistiaid ON paentiadau.id_peintiwr = artistiaid.id_artist WHERE paentiadau.blwyddyn < 1900 GROUP BY paentiadau.lleoliad
SELECT count(teitl) FROM paentiadau WHERE blwyddyn < 1900
SELECT teitl FROM paentiadau WHERE blwyddyn > 1910 AND cyfrwng = 'olew'
SELECT teitl FROM paentiadau WHERE cyfrwng = 'olew' AND blwyddyn > 1910
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'olew' AND T2.lleoliad = 'Oriel 240'
SELECT T1.id_paentiad FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist WHERE T1.cyfrwng = 'olew' AND T1.lleoliad = 'Oriel 240'
SELECT teitl FROM paentiadau WHERE uchder_mm > ( SELECT MIN(uchder_mm) FROM paentiadau ORDER BY uchder_mm LIMIT 1 )
SELECT teitl FROM paentiadau WHERE uchder_mm > (SELECT uchder_mm FROM paentiadau ORDER BY uchder_mm ASC LIMIT 1)
SELECT id_paentiad FROM paentiadau WHERE lleoliad = 'Oriel 240' AND blwyddyn > (SELECT blwyddyn FROM paentiadau ORDER BY blwyddyn DESC LIMIT 1)
SELECT id_paentiad FROM paentiadau WHERE lleoliad = 'Oriel 240' AND blwyddyn > (SELECT max(blwyddyn) FROM paentiadau WHERE lleoliad = 'Oriel 240')
SELECT max(blwyddyn) FROM paentiadau
SELECT max(blwyddyn) FROM paentiadau
SELECT T1.enw_cyntaf, T1.cyfenw FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.teitl LIKE '%benyw%'
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.teitl LIKE '%benyw%'
SELECT DISTINCT teitl FROM paentiadau
SELECT DISTINCT T1.teitl FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist WHERE T1.lleoliad = 'yr wyddor'
SELECT teitl FROM paentiadau ORDER BY uchder_mm DESC
SELECT teitl FROM paentiadau ORDER BY uchder_mm DESC LIMIT 1
SELECT DISTINCT T1.teitl FROM paentiadau AS T1 JOIN cerfluniau AS T2 ON T1.teitl = T2.teitl WHERE T1.blwyddyn BETWEEN 1900 AND 1950 OR T2.blwyddyn BETWEEN 1900 AND 1950
SELECT DISTINCT T1.teitl FROM paentiadau AS T1 JOIN cerfluniau AS T2 ON T1.id_cerflun = T2.id_cerflun WHERE T1.blwyddyn BETWEEN 1900 AND 1950
SELECT * FROM paentiadau WHERE id_peintiwr = 222 UNION ALL SELECT * FROM cerfluniau WHERE id_cerflunydd = 222
SELECT teitl FROM paentiadau WHERE id_peintiwr = 222 XOR id_cerflunydd = 222
SELECT "id_artist" FROM artistiaid WHERE "blwyddyn_geni" < 1900 GROUP BY "id_artist" ORDER BY COUNT("id_paentiad") DESC LIMIT 1
SELECT a.enw_cyntaf FROM artistiaid AS a JOIN paentiadau AS p ON a.id_artist = p.id_peintiwr WHERE a.enw_cyntaf = p.cyfrwng GROUP BY a.enw_cyntaf ORDER BY COUNT(p.id_paentiad) DESC LIMIT 1
SELECT T1.enw_cyntaf FROM artistiaid AS T1 INNER JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd GROUP BY T1.enw_cyntaf ORDER BY COUNT(T2.id_cerflun) DESC LIMIT 1
SELECT enw_cyntaf FROM artistiaid GROUP BY id_artist ORDER BY COUNT(id_cerflun) DESC LIMIT 1
SELECT teitl FROM paentiadau WHERE lled_mm < 600 OR uchder_mm > 800
SELECT teitl FROM paentiadau WHERE lled_mm < 600 OR uchder_mm > 800
SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn < 1885 OR blwyddyn > 1930
SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn < 1885 OR blwyddyn > 1930 UNION SELECT DISTINCT lleoliad FROM cerfluniau WHERE blwyddyn < 1885 OR blwyddyn > 1930
SELECT id_paentiad FROM paentiadau WHERE uchder_mm > 500 AND uchder_mm < 2000
SELECT id_paentiad FROM paentiadau WHERE uchder_mm > 500 AND lled_mm > 2000
SELECT DISTINCT lleoliad FROM paentiadau WHERE cyfrwng IN ('panel', 'cynfas')
SELECT DISTINCT lleoliad FROM paentiadau WHERE cyfrwng LIKE '%panel%' OR cyfrwng LIKE '%cynfas%'
SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn BETWEEN 1885 AND 1930 UNION SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn BETWEEN 1930 AND 1900
SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn < 1885 OR blwyddyn > 1930 XOR SELECT DISTINCT lleoliad FROM cerfluniau WHERE blwyddyn < 1885 OR blwyddyn > 1930
SELECT uchder_mm, lled_mm FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = 'Oriel 241'
SELECT uchder_mm, lled_mm FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = 'Oriel 241'
SELECT max(uchder_mm) FROM paentiadau WHERE blwyddyn < 1900
SELECT max(uchder_mm) FROM paentiadau WHERE blwyddyn < 1900
SELECT blwyddyn, MAX(uchder_mm) AS uchder_mwyaf, MAX(lled_mm) AS lled_mwyaf FROM paentiadau GROUP BY blwyddyn
SELECT blwyddyn, MAX(uchder_mm) AS uchder_mwyaf, MAX(lled_mm) AS lled_mwyaf FROM paentiadau GROUP BY blwyddyn
SELECT blwyddyn_marwolaeth, blwyddyn_geni, AVG(uchder_mm) AS uchder_cyfartalog, AVG(lled_mm) AS lled_cyfartalog FROM artistiaid INNER JOIN paentiadau ON artistiaid.id_artist = paentiadau.id_peintiwr GROUP BY blwyddyn_marwolaeth, blwyddyn_geni ORDER BY enw_cyntaf
SELECT teitl, blwyddyn, uchder_mm, lled_mm FROM paentiadau ORDER BY id_peintiwr, teitl
SELECT A.enw_cyntaf FROM artistiaid AS A JOIN paentiadau AS P ON A.id_artist = P.id_peintiwr GROUP BY A.enw_cyntaf HAVING COUNT(P.id_paentiad) >= 2
SELECT A.enw_cyntaf FROM artistiaid AS A JOIN paentiadau AS P ON A.id_artist = P.id_peintiwr GROUP BY A.id_artist HAVING COUNT(P.id_paentiad) >= 2 ORDER BY A.enw_cyntaf
SELECT T1.blwyddyn_marwolaeth FROM artistiaid AS T1 INNER JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.id_peintiad IN (SELECT id_peintiad FROM paentiadau GROUP BY id_peintiad ORDER BY COUNT(*) DESC LIMIT 3)
SELECT id_artist FROM artistiaid WHERE id_artist IN ( SELECT id_artist FROM paentiadau GROUP BY id_artist HAVING COUNT(id_paentiad) > 4 )
SELECT artistiaid.enw_cyntaf FROM artistiaid INNER JOIN cerfluniau ON artistiaid.id_artist = cerfluniau.id_cerflunydd ORDER BY COUNT(cerfluniau.id_cerflun) DESC LIMIT 1
SELECT T1.blwyddyn_marwolaeth FROM artistiaid AS T1 INNER JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.id_cerflun IN (SELECT id_cerflun FROM cerfluniau GROUP BY id_cerflun ORDER BY COUNT(*) DESC LIMIT 1)
SELECT id_paentiad, uchder_mm FROM paentiadau WHERE lleoliad = 'Oriel 240' ORDER BY lled_mm DESC LIMIT 1
SELECT ucdwyd_mm, id_paentiad FROM paentiadau WHERE lleoliad = 'Oriel 240' ORDER BY uchder_mm DESC LIMIT 1
SELECT id_paentiad FROM paentiadau WHERE lleoliad = 'Oriel 240'
SELECT T1.teitl FROM paentiadau AS T1 INNER JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist INNER JOIN cerfluniau AS T3 ON T1.id_peintiad = T3.id_cerflun WHERE T1.lleoliad = 'Oriel 240' AND T1.blwyddyn < ( SELECT MIN(blwyddyn) FROM paentiadau INNER JOIN artistiaid AS T4 ON paentiadau.id_peintiwr = T4.id_artist INNER JOIN cerfluniau AS T5 ON paentiadau.id_peintiad = T5.id_cerflun WHERE T5.lleoliad = 'Oriel 240' )
SELECT id_paentiad FROM paentiadau WHERE uchder_mm > (SELECT max(uchder_mm) FROM paentiadau WHERE blwyddyn > 1900)
SELECT id_paentiad FROM paentiadau WHERE blwyddyn > (SELECT MAX(blwyddyn) FROM paentiadau WHERE blwyddyn > 1900)
SELECT cyfenw, enw_cyntaf, COUNT(id_paentiad) FROM artistiaid JOIN paentiadau ON artistiaid.id_artist = paentiadau.id_peintiwr WHERE cyfrwng = 'olew' GROUP BY id_artist ORDER BY COUNT(id_paentiad) DESC LIMIT 3
SELECT artistiaid.enw_cyntaf FROM artistiaid JOIN paentiadau ON artistiaid.id_artist = paentiadau.id_peintiwr WHERE paentiadau.cyfrwng = 'olew' GROUP BY artistiaid.id_artist ORDER BY COUNT(paentiadau.id_paentiad) DESC LIMIT 1
SELECT teitl, lleoliad FROM paentiadau WHERE cyfrwng = 'olew' ORDER BY blwyddyn
SELECT id_paentiad, lleoliad, teitl FROM paentiadau WHERE cyfrwng = 'olew'
SELECT blwyddyn, lleoliad, teitl FROM paentiadau WHERE uchder_mm > 1000 ORDER BY teitl
SELECT blwyddyn, lleoliad, enw_cyntaf FROM paentiadau WHERE uchder_mm > 1000
SELECT A.enw_cyntaf, A.cyfenw FROM artistiaid AS A JOIN paentiadau AS P ON A.id_artist = P.id_peintiwr WHERE P.teitl = NULL
SELECT DISTINCT T1.enw_cyntaf, T1.cyfenw FROM artistiaid AS T1 INNER JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr INTERSECT SELECT DISTINCT enw_cyntaf, cyfenw FROM cerfluniau AS T3 INNER JOIN artistiaid AS T4 ON T3.id_cerflunydd = T4.id_artist
SELECT DISTINCT t1.lleoliad FROM paentiadau AS t1 JOIN artistiaid AS t2 ON t1.id_peintiwr = t2.id_artist WHERE t1.blwyddyn < 1885 AND t1.cyfrwng = 'cynfas'
SELECT DISTINCT teitl FROM paentiadau WHERE blwyddyn < 1885 AND lleoliad != 'cynfas'
SELECT count(*) FROM ras
SELECT count(*) FROM ras
SELECT tim_buddugol, GROUP_CONCAT(enw_ras) FROM ras GROUP BY tim_buddugol
SELECT t1.enw_gyrrwr, t2.enw_tim_buddugol FROM gyrrwyr AS t1 JOIN ras AS t2 ON t1.id_gyrrwr = t2.id_gyrrwr
SELECT T1.enw_ras FROM ras AS T1 WHERE T1.gyrrwr_buddugol != "Junior Strous"
SELECT T1.gyrrwr_buddugol FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T2.gyrrwr_buddugol != 'Junior Strous'
SELECT gwneuthurwr FROM gyrrwr ORDER BY oedran
SELECT DISTINCT gwneuthurwr FROM gyrrwyr ORDER BY oedran
SELECT DISTINCT cystadleuydd FROM gyrrwyr WHERE oedran >= 20
SELECT DISTINCT cystadleuydd FROM gyrrwyr WHERE oedran >= 20
SELECT max(oedran) FROM gyrrwr LIMIT 1, 1
SELECT max(oedran) FROM gyrrwr LIMIT 1
SELECT COUNT(peiriant) FROM gyrrwyr WHERE oedran >= 30 AND oedran <= 20
SELECT count(peiriant) FROM gyrrwr WHERE oedran > 30 OR oedran < 20
SELECT enw_gyrrwr FROM gyrrwr
SELECT DISTINCT enw_gyrrwr FROM gyrrwr
SELECT enw_gyrrwr, enw_ras FROM gyrrwr, ras
SELECT DISTINCT gyrrwr.enw_gyrrwr, ras.enw_ras FROM gyrrwr JOIN ras ON gyrrwr.id_gyrrwr = ras.id_gyrrwr
SELECT g.enw_gyrrwr, COUNT(r.ffordd) AS nifer_rasys FROM gyrrwyr AS g JOIN ras AS r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.enw_gyrrwr
SELECT T1.enw_ras FROM ras AS T1 INNER JOIN gyrrwyr AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr
SELECT T1.oedran FROM gyrrwyr AS T1 INNER JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.id_gyrrwr ORDER BY COUNT(T2.ffordd) DESC LIMIT 1
SELECT MAX(oedran) FROM gyrrwr, ras
SELECT T1.enw_gyrrwr, T1.oedran FROM gyrrwyr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.id_gyrrwr HAVING count(T2.ffordd) >= 2
SELECT T1.enw_gyrrwr, T1.oedran FROM gyrrwyr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T2.ffordd >= 2
SELECT enw_ras FROM ras WHERE oedran >= 26
SELECT enw_ras FROM ras WHERE oedran >= 26
SELECT enw_gyrrwr FROM gyrrwr WHERE gwneuthurwr != "Bugatti"
SELECT enw_gyrrwr FROM gyrrwyr WHERE gwneuthurwr != 'Bugatti'
SELECT gwneuthurwr, COUNT(id_gyrrwr) FROM gyrrwyr GROUP BY gwneuthurwr
SELECT COUNT(DISTINCT ras.id_gyrrwr) FROM ras INNER JOIN gyrrwr ON ras.id_gyrrwr = gyrrwr.id_gyrrwr
SELECT peiriant FROM gyrrwr GROUP BY peiriant ORDER BY count SELECT peiriant FROM gyrrwr GROUP BY peiriant ORDER BY count LIMIT 1
SELECT peiriant FROM gyrrwyr GROUP BY peiriant ORDER BY COUNT(id_gyrrwr) DESC LIMIT 1
SELECT DISTINCT peiriant FROM gyrrwyr WHERE id_gyrrwr IN (SELECT id_gyrrwr FROM gyrrwyr GROUP BY id_gyrrwr HAVING COUNT(*) >= 2)
SELECT DISTINCT peiriant FROM gyrrwr WHERE id_gyrrwr IN (SELECT id_gyrrwr FROM gyrrwr UNION SELECT id_gyrrwr FROM ras)
SELECT enw_gyrrwr FROM gyrrwr
SELECT enw_gyrrwr FROM gyrrwr WHERE enw_gyrrwr NOT IN (SELECT enw_ras FROM ras)
SELECT DISTINCT gwneuthurwr FROM gyrrwr WHERE oedran <= 20 UNION SELECT DISTINCT gwneuthurwr FROM gyrrwr WHERE oedran > 30
SELECT DISTINCT gwneuthurwr FROM gyrrwyr WHERE oedran >= 20 AND oedran <= 30
SELECT T1.enw_ras FROM ras AS T1 JOIN gyrrwyr AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.enw_ras HAVING COUNT(T1.ffordd) > 1
SELECT cystadleuydd FROM gyrrwrr GROUP BY cystadleuydd HAVING count(id_gyrrwr) > 1
SELECT DISTINCT enw_gyrrwr FROM gyrrwyr INNER JOIN ras ON gyrrwyr.id_gyrrwr = ras.id_gyrrwr WHERE ras.safle_blaen = "James Hinchcliffe" INTERSECT SELECT DISTINCT enw_gyrrwr FROM gyrrwyr INNER JOIN ras ON gyrrwyr.id_gyrrwr = ras.id_gyrrwr WHERE ras.safle_blaen = "Carl Skerlong"
SELECT DISTINCT enw_gyrrwr FROM gyrrwyr WHERE enw_gyrrwr IN (SELECT enw_ras FROM ras WHERE safle_blaen = 'James Hinchcliffe' OR safle_blaen = 'Carl Skerlong')
SELECT T1.enw_gyrrwr FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T2.enw_ras = "James Hinchcliffe"
SELECT enw_gyrrwr FROM gyrrwr WHERE enw_gyrrwr NOT IN (SELECT enw_gyrrwr FROM ras WHERE safle_blaen = 'James Hinchcliffe')
SELECT COUNT(*) FROM ieithoedd
SELECT count(*) FROM ieithoedd
SELECT enw FROM ieithoedd ORDER BY enw
SELECT enw FROM ieithoedd
SELECT enw FROM ieithoedd WHERE enw LIKE '%eg%'
SELECT enw FROM ieithoedd WHERE enw LIKE '%eg'
SELECT T1.enw FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_gwlad ORDER BY T1.enw
SELECT DISTINCT enw FROM gwledydd ORDER BY sgor_gyffredinol DESC
SELECT MAX(sgor_cyfiawnder) FROM gwledydd
SELECT sgor_cyfiawnder FROM gwledydd
SELECT sgor_iechyd FROM gwledydd WHERE enw NOT LIKE 'Norwy' ORDER BY sgor_iechyd ASC, sgor_iechyd DESC LIMIT 1, 1
SELECT sgor_iechyd FROM gwledydd WHERE enw != 'Norwy'
SELECT COUNT(DISTINCT id_iaith) FROM ieithoedd_swyddogol
SELECT count(DISTINCT id_iaith) FROM ieithoedd_swyddogol
SELECT T1.enw FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_gwlad WHERE T1.sgor_addysg IS NULL
SELECT DISTINCT enw FROM gwledydd ORDER BY sgor_addysg DESC
SELECT "enw" FROM "gwledydd" ORDER BY "sgor_gwleidyddiaeth" DESC LIMIT 1
SELECT enw FROM gwledydd ORDER BY sgor_gwleidyddiaeth DESC LIMIT 1
SELECT gwledydd.enw, ieithoedd.enw FROM gwledydd JOIN ieithoedd_swyddogol ON gwledydd.id = ieithoedd_swyddogol.id_gwlad JOIN ieithoedd ON ieithoedd_swyddogol.id_iaith = ieithoedd.id
SELECT gwledydd.enw, ieithoedd.enw FROM gwledydd JOIN ieithoedd_swyddogol ON gwledydd.id = ieithoedd_swyddogol.id_gwlad JOIN ieithoedd ON ieithoedd_swyddogol.id_iaith = ieithoedd.id
SELECT count(id_iaith) FROM ieithoedd_swyddogol GROUP BY id_iaith HAVING count(id_gwlad) = (SELECT count(*) FROM gwledydd)
SELECT T1.enw, COUNT(T2.id_gwlad) AS nifer_gwledydd FROM ieithoedd T1 JOIN ieithoedd_swyddogol T2 ON T1.id = T2.id_iaith GROUP BY T1.enw
SELECT T1.enw FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith GROUP BY T1.id ORDER BY COUNT(T2.id_iaith) DESC LIMIT 1
SELECT enw FROM ieithoedd INNER JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith ORDER BY COUNT(*) DESC LIMIT 1
SELECT t1.* FROM ieithoedd_swyddogol t1 JOIN gwledydd t2 ON t1.id_gwlad = t2.id GROUP BY t1.id_iaith HAVING COUNT(DISTINCT t2.id) >= 2
SELECT DISTINCT T1.enw FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith WHERE T2.id_gwlad IN (SELECT id_gwlad FROM gwledydd GROUP BY id_gwlad HAVING count(*) >= 2)
SELECT gwledydd.sgor_gyffredinol FROM gwledydd JOIN ieithoedd_swyddogol ON gwledydd.id = ieithoedd_swyddogol.id_gwlad JOIN ieithoedd ON ieithoedd_swyddogol.id_iaith = ieithoedd.id WHERE ieithoedd.enw = "Saesneg"
SELECT gwledydd.sgor_gyffredinol FROM gwledydd JOIN ieithoedd_swyddogol ON gwledydd.id = ieithoedd_swyddogol.id_gwlad JOIN ieithoedd ON ieithoedd_swyddogol.id_iaith = ieithoedd.id WHERE ieithoedd.enw = 'Saesneg'
SELECT T1.enw FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith ORDER BY ieithoedd.enw
SELECT T1.enw FROM ieithoedd AS T1 INNER JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith GROUP BY T1.enw ORDER BY COUNT(T2.id_gwlad) DESC LIMIT 3
SELECT i.enw AS "Iaith", g.enw AS "Gwlad" FROM ieithoedd AS i JOIN ieithoedd_swyddogol AS is ON i.id = is.id_iaith JOIN gwledydd AS g ON is.id_gwlad = g.id ORDER BY g.sgor_gyffredinol DESC
SELECT DISTINCT T1.enw FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith JOIN gwledydd ON ieithoedd_swyddogol.id_gwlad = gwledydd.id ORDER BY gwledydd.sgor_cyffredinol DESC
SELECT T1.enw FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_gwlad GROUP BY T1.enw ORDER BY COUNT(T2.id_iaith) DESC LIMIT 1
SELECT "gwledydd"."enw" FROM "gwledydd" INNER JOIN "ieithoedd_swyddogol" ON "gwledydd"."id" = "ieithoedd_swyddogol"."id_gwlad" GROUP BY "gwledydd"."enw" ORDER BY COUNT("ieithoedd_swyddogol"."id_iaith") DESC LIMIT 1
SELECT enw FROM ieithoedd WHERE id NOT IN (SELECT id_iaith FROM ieithoedd_swyddogol)
SELECT enw FROM ieithoedd WHERE id NOT IN (SELECT id_iaith FROM ieithoedd_swyddogol)
SELECT T1.enw FROM gwledydd AS T1 WHERE T1.id NOT IN (SELECT id_gwlad FROM ieithoedd_swyddogol)
SELECT T2.enw FROM gwledydd AS T2 WHERE T2.id NOT IN (SELECT id_gwlad FROM ieithoedd_swyddogol)
SELECT T1.enw FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith JOIN gwledydd AS T3 ON T2.id_gwlad = T3.id WHERE T3.sgor_gyffredinol > 95 OR T3.sgor_gyffredinol < 90
SELECT T1.enw FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith WHERE T2.id_gwlad IN (SELECT id FROM gwledydd WHERE sgor_gyffredinol > 95) OR T2.id_gwlad IN (SELECT id FROM gwledydd WHERE sgor_gyffredinol < 90)
SELECT DISTINCT T1.gwlad, T1.tref_dinas FROM cyfeiriadau AS T1
SELECT DISTINCT gwlad, tref_dinas FROM cyfeiriadau
SELECT DISTINCT T1.sir_talaith_rhanbarth FROM cyfeiriadau AS T1 INNER JOIN eiddo AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_eiddo
SELECT DISTINCT sir_talaith_rhanbarth FROM cyfeiriadau
SELECT enw_nodwedd FROM nodweddion WHERE disgrifiad_nodwedd = 'pen to'
SELECT T1.disgrifiad_nodwedd FROM nodweddion AS T1 WHERE T1.enw_nodwedd = 'pen to'
SELECT T1.enw_nodwedd, T1.disgrifiad_nodwedd FROM nodweddion AS T1 JOIN nodweddion_eiddo AS T2 ON T1.id_nodwedd = T2.id_nodwedd ORDER BY T2.gwerth_nodwedd DESC LIMIT 1
SELECT T1.enw_nodwedd, T1.disgrifiad_nodwedd FROM nodweddion AS T1 JOIN nodweddion_eiddo AS T2 ON T1.id_nodwedd = T2.id_nodwedd GROUP BY T1.enw_nodwedd, T1.disgrifiad_nodwedd ORDER BY COUNT(*) DESC LIMIT 1
SELECT MAX(maint_ystafell) FROM ystafelloedd
SELECT COUNT(id_eiddo) FROM ystafelloedd
SELECT count(id_eiddo) FROM eiddo WHERE mannau_parcio = '1' OR mannau_parcio = '1 garej'
SELECT count(id_eiddo) FROM eiddo WHERE mannau_parcio = '1' OR garej_ie_na = '1'
SELECT cod_categori_oedran FROM categoriau_oedran_cyf WHERE disgrifiad_categori_oedran LIKE '%Mam%'
SELECT DISTINCT cod_categori_oedran FROM categoriau_defnyddiwr_cyf JOIN cyfeiriadau ON categoriau_defnyddiwr_cyf.cod_categori_defnyddiwr = cyfeiriadau.cod_categori_defnyddiwr WHERE cyfeiriadau.manylion_cyfeiriad_eraill LIKE '%Mam%'
SELECT T1.enw_cyntaf FROM defnyddwyr AS T1 INNER JOIN eiddo AS T2 ON T1.id_defnyddiwr = T2.id_defnyddwr_perchennog GROUP BY T1.enw_cyntaf ORDER BY COUNT(T2.id_eiddo) DESC LIMIT 1
SELECT T1.enw_cyntaf FROM defnyddwyr AS T1 JOIN eiddo AS T2 ON T1.id_defnyddiwr = T2.id_defnyddwr_perchennog GROUP BY T1.enw_cyntaf ORDER BY COUNT(T2.id_eiddo) DESC LIMIT 1
SELECT count(T1.id_eiddo) FROM eiddo AS T1 JOIN ystafelloedd AS T2 USING (id_eiddo) WHERE T2.maint_ystafell = 'gerddi'
SELECT COUNT(T1.id_eiddo) FROM eiddo AS T1 JOIN nodweddion_eiddo AS T2 ON T1.id_eiddo = T2.id_eiddo WHERE T2.disgrifiad_nodwedd_eiddo = 'gardd'
SELECT DISTINCT cyfeiriadau.tref_dinas FROM cyfeiriadau JOIN eiddo ON cyfeiriadau.id_cyfeiriad = eiddo.id_cyfeiriad WHERE eiddo.disgrifiad_eiddo LIKE '%pwll nofio%'
SELECT T1.tref_dinas FROM cyfeiriadau AS T1 JOIN eiddo AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_eiddo WHERE T2.dilyniant_llun = 1
SELECT id_eiddo, pris_isaf FROM eiddo WHERE pris_isaf = (SELECT MIN(pris_isaf) FROM eiddo)
SELECT eiddo.enw_eiddo, eiddo.pris_isaf FROM eiddo JOIN nodweddion_eiddo ON eiddo.id_eiddo = nodweddion_eiddo.id_eiddo ORDER BY eiddo.pris_isaf DESC LIMIT 1
SELECT COUNT(T1.id_eiddo) FROM eiddo AS T1 JOIN ystafelloedd AS T2 ON T1.id_eiddo = T2.id_eiddo
SELECT COUNT(T1.id_eiddo) FROM ystafelloedd AS T1 JOIN eiddo AS T2 ON T1.id_eiddo = T2.id_eiddo GROUP BY T1.id_eiddo
SELECT count(DISTINCT rhif_ystafell) FROM ystafelloedd
SELECT COUNT(DISTINCT ystafelloedd.rhif_ystafell) FROM ystafelloedd JOIN eiddo ON ystafelloedd.id_eiddo = eiddo.id_eiddo
SELECT id_defnyddiwr, llinyn_chwilio FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr, llinyn_chwilio HAVING count(*) >= 2
SELECT T1.id_defnyddiwr, T1.dilyniant_chwilio FROM chwiliadau_defnyddiwr AS T1 GROUP BY T1.id_defnyddiwr HAVING count(T1.id_defnyddiwr) > 2
SELECT MAX(dyddiad_ac_amser_chwilio) FROM chwiliadau_defnyddiwr
SELECT MAX(dyddiad_ac_amser_chwilio) FROM chwiliadau_defnyddiwr
SELECT * FROM chwiliadau ORDER BY dyddiad_ac_amser_chwilio DESC
SELECT chwiliadau_defnyddiwr.* FROM chwiliadau_defnyddiwr ORDER BY llinyn_chwilio
SELECT T1.cod_post_zip FROM cyfeiriadau AS T1 JOIN eiddo AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_eiddo WHERE T1.cod_post_zip IS NOT NULL GROUP BY T1.cod_post_zip ORDER BY COUNT(T2.id_eiddo) DESC LIMIT 1
SELECT DISTINCT T1.cod_post_zip FROM cyfeiriadau AS T1 JOIN eiddo AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_eiddo WHERE T2.id_defnyddiwr_perchennog IN (SELECT id_defnyddiwr FROM defnyddwyr WHERE yn_brynwr = 'true' AND COUNT(id_eiddo) >= 2)
SELECT "cod_categori_oedran", "id_defnyddiwr" FROM defnyddwyr GROUP BY "cod_categori_oedran" HAVING COUNT(id_defnyddiwr) = 1
SELECT id_defnyddiwr, cod_categori_defnyddiwr FROM defnyddwyr WHERE nifer_chwiliadau = 1
SELECT T1.disgrifiad_categori_oedran FROM defnyddwyr AS T1 JOIN hanes_eiddo_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr ORDER BY T2.stamp_dyddiad ASC LIMIT 1
SELECT cod_categori_oedran FROM defnyddwyr WHERE yn_brynwr = 'true' ORDER BY relyniant_chwilio DESC LIMIT 1
SELECT enw_cyntaf FROM defnyddwyr WHERE cod_categori_oedran = 'Dinesydd Hŷn' ORDER BY enw_cyntaf
SELECT enw_mewngofnodi FROM defnyddwyr WHERE cod_categori_oedran = 'hŷn' ORDER BY enw_cyntaf
SELECT COUNT(cyfeiriadau.id_cyfeiriad) FROM cyfeiriadau JOIN defnyddwyr ON cyfeiriadau.id_cyfeiriad = defnyddwyr.id_cyfeiriad_defnyddwr WHERE defnyddwyr.yn_brynwr = 'true'
SELECT count(id_cyfeiriad) FROM cyfeiriadau WHERE yn_brynwr = 'iwdd'
SELECT dyddiad_cofrestru FROM defnyddwyr WHERE enw_mewngofnodi = 'ratione'
SELECT T1.enw_cyntaf FROM defnyddwyr AS T1 WHERE T1.enw_mewngofnodi = ' ratione'
SELECT enw_cyntaf, enw_canol, cyfenw, enw_mewngofnodi FROM defnyddwyr WHERE yn_werthwr = 'True'
SELECT enw_cyntaf, enw_canol, cyfenw, enw_mewngofnodi FROM defnyddwyr WHERE yn_werthwr
SELECT llinell_1_rhif_adeilad, llinell_2_rhif_stryd, tref_dinas FROM cyfeiriadau WHERE cod_categori_oedran IN ( SELECT cod_categori_oedran FROM definnyddiwr_cyf WHERE disgrifiad_categori_oedran = 'Hŷn' )
SELECT DISTINCT T1.llinell_1_rhif_adeilad, T1.llinell_2_rhif_stryd, T1.llinell_3_ardal_lleoliad, T1.tref_dinas, T1.cod_post_zip, T1.sir_talaith_rhanbarth, T1.gwlad FROM cyfeiriadau AS T1 INNER JOIN defnyddwyr AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_defnyddiwr WHERE T2.yn_brynwr = 'true' AND T2.cod_categori_oedran IN ( SELECT cod_categori_oedran FROM defnyddwyr WHERE yn_brynwr = 'true' )
SELECT count(eiddo) FROM nodweddion_eiddo GROUP BY eiddo HAVING count(nodwedd) >= 2
SELECT count(T1.id_eiddo) FROM eiddo AS T1 JOIN nodweddion_eiddo AS T2 ON T1.id_eiddo = T2.id_eiddo GROUP BY T1.id_eiddo HAVING count(T2.id_nodwedd) >= 2
SELECT COUNT(T1.dilyniant_llun) FROM lluniau_eiddo AS T1 JOIN eiddo AS T2 ON T1.id_eiddo = T2.id_eiddo
SELECT count(T1.dilyniant_llun) FROM lluniau_eiddo AS T1 JOIN eiddo AS T2 ON T1.id_eiddo = T2.id_eiddo GROUP BY T2.id_eiddo
SELECT defnyddwyr.enw_mewngofnodi, COUNT(lluniau_eiddo.id_eiddo) AS nifer_lluniau FROM defnyddwyr JOIN hanes_eiddo_defnyddiwr ON defnyddwyr.id_defnyddiwr = hanes_eiddo_defnyddiwr.id_defnyddiwr JOIN lluniau_eiddo ON hanes_eiddo_defnyddiwr.id_eiddo = lluniau_eiddo.id_eiddo GROUP BY defnyddwyr.enw_mewngofnodi
SELECT T1.id_defnyddiwr, T1.dilyniant_llun FROM hanes_eiddo_defnyddiwr AS T1 JOIN eiddo AS T2 ON T1.id_eiddo = T2.id_eiddo WHERE T2.enw_eiddo LIKE '%lluniau%'
SELECT SUM(pris_uchaf) FROM "eiddo" WHERE "cod_math_eiddo" = 'sgl' OR "cod_math_eiddo" = 'fyf'
SELECT SUM(pris_uchaf) FROM "eiddo" WHERE "cod_math_eiddo" IN ( SELECT "cod_math_eiddo" FROM "mathau_eiddo_cyf" WHERE "disgrifiad_math_eiddo" LIKE '%sengl%' OR "disgrifiad_math_eiddo" LIKE '%fyfyrwyr%' )
SELECT stamp_dyddiad, enw_eiddo FROM hanes_eiddo_defnyddiwr ORDER BY stamp_dyddiad
SELECT h.stamp_dyddiad, e.enw_eiddo FROM hanes_eiddo_defnyddwr AS h JOIN eiddo AS e ON h.id_eiddo = e.id_eiddo ORDER BY h.stamp_dyddiad
SELECT T1.disgrifiad_eiddo, T1.cod_math_eiddo FROM eiddo AS T1 JOIN mathau_eiddo_cyf AS T2 ON T1.cod_math_eiddo = T2.cod_math_eiddo GROUP BY T1.disgrifiad_eiddo, T1.cod_math_eiddo ORDER BY COUNT(T1.id_eiddo) DESC LIMIT 1
SELECT mathau_eiddo_cyf.disgrifiad_math_eiddo, COUNT(*) FROM mathau_eiddo_cyf INNER JOIN eiddo ON mathau_eiddo_cyf.cod_math_eiddo = eiddo.cod_math_eiddo GROUP BY mathau_eiddo_cyf.disgrifiad_math_eiddo ORDER BY COUNT(*) DESC LIMIT 1
SELECT T1.disgrifiad_categori_oedran FROM categoriau_oedran_cyf AS T1 WHERE T1.cod_categori_oedran = 'Dros 60'
SELECT "disgrifiad_categori_oedran" FROM categoriau_oedran_cyf WHERE "cod_categori_oedran" = 'Dros 60'
SELECT count(ystafelloedd.rhif_ystafell), ystafelloedd.maint_ystafell FROM ystafelloedd JOIN mathau_ystafell_cyf ON ystafelloedd.cod_math_ystafell = mathau_ystafell_cyf.cod_math_ystafell GROUP BY ystafelloedd.maint_ystafell
SELECT COUNT(rhif_ystafell) FROM ystafelloedd
SELECT T1.gwlad FROM defnyddwyr AS T1 JOIN cyfeiriadau AS T2 ON T1.id_cyfeiriad_defnyddiwr = T2.id_cyfeiriad WHERE T1.enw_cyntaf = 'Robbie'
SELECT cod_post_zip FROM cyfeiriadau WHERE enw_cyntaf = 'Robbie' AND gwlad = 'ynddi'
SELECT T1.enw_cyntaf, T1.enw_canol, T1.cyfenw FROM defnyddwyr AS T1 JOIN cyfeiriadau AS T2 ON T1.id_cyfeiriad_defnyddiwr = T2.id_cyfeiriad WHERE T1.yn_brynwr = 'true'
SELECT T1.enw_cyntaf, T1.enw_canol, T1.cyfenw FROM defnyddwyr AS T1 JOIN eiddo AS T2 ON T1.id_defnyddiwr = T2.id_defnyddwr_perchennog WHERE T1.yn_brynwr = 'true'
SELECT * FROM chwiliadau_defnyddiwr WHERE id_defnyddiwr NOT IN (SELECT id_defnyddiwr FROM defnyddwyr WHERE yn_werthwr = 'true')
SELECT T1.llinyn_chwilio FROM chwiliadau_defnyddiwr AS T1 JOIN defnyddwyr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr WHERE T2.yn_brynwr = 'false'
SELECT defnyddwyr.cyfenw, defnyddwyr.id_defnyddiwr FROM defnyddwyr INNER JOIN eiddo ON defnyddwyr.id_defnyddiwr = eiddo.id_defnyddwr GROUP BY defnyddwyr.cyfenw, defnyddwyr.id_defnyddiwr HAVING COUNT(eiddo.id_eiddo) >= 2 AND defnyddwyr.id_defnyddiwr IN (SELECT id_defnyddiwr FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr ORDER BY sum(dilyniant_chwilio) DESC LIMIT 1)
SELECT T1.cyfenw, T1.id_defnyddiwr FROM defnyddwyr AS T1 JOIN chwiliadau_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr WHERE T2.dilyniant_chwilio >= 2 GROUP BY T1.cyfenw, T1.id_defnyddiwr HAVING COUNT(T2.id_defnyddiwr) >= 2
SELECT count(*) FROM beic WHERE pwysau > 780
SELECT DISTINCT deunydd, pwysau FROM beic ORDER BY pris
SELECT beiciwr.rhagras, beiciwr.enw, beiciwr.cenedl FROM beiciwr
SELECT MIN(pwysau) AS lleiaf, MAX(pwysau) AS mwyaf FROM beic
SELECT SUM(pris) FROM beic WHERE deunydd = 'Carbon CC'
SELECT T1.enw, T1.canlyniad FROM beiciwr AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T1.id = T2.id_beiciwr WHERE T1.cenedl = 'Rwsia'
SELECT T1.id, T1.enw_cynnyrch FROM beic JOIN beicwyr_yn_berchen_ar_feiciau ON beic.id = beicwyr_yn_berchen_ar_feiciau.id_beic WHERE beicwyr_yn_berchen_ar_feiciau.blwyddyn_brynu > 2015
SELECT T1.id, T1.enw FROM beiciwr AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T1.id = T2.id_beiciwr GROUP BY T1.id, T1.enw HAVING COUNT(T2.id_beic) >= 4
SELECT id, enw FROM beiciwr ORDER BY canlyniad DESC LIMIT 1
SELECT DISTINCT beic.enw_cynnyrch FROM beic JOIN beicwyr_yn_berchen_ar_feiciau ON beic.id = beicwyr_yn_berchen_ar_feiciau.id_beic WHERE beiciwr.cenedl = 'Rwsia' OR beiciwr.cenedl = 'Prydain Fawr'
SELECT DISTINCT rhagras FROM beiciwr
SELECT COUNT(DISTINCT T1.id_beiciwr) FROM beiciwr_yn_berchen_ar_feiciau AS T1 JOIN beiciwr AS T2 ON T1.id_beiciwr = T2.id WHERE T1.blwyddyn_brynu > 2015
SELECT T1.enw FROM beiciwr AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T1.id = T2.id_beiciwr WHERE T2.id_beic IN (SELECT id FROM beic WHERE canlyniad > 4.21558)
SELECT beic.enw, beic.pris FROM beic JOIN beicwyr_yn_berchen_ar_feiciau ON beic.id = beicwyr_yn_berchen_ar_feiciau.id_beic WHERE beicwyr_yn_berchen_ar_feiciau.id_beiciwr = (SELECT id FROM beiciwr WHERE enw = 'Bradley Wiggins') OR beicwyr_yn_berchen_ar_feiciau.id_beiciwr = (SELECT id FROM beiciwr WHERE enw = 'Antonio Tauler')
SELECT beiciwr.enw, beiciwr.cenedl, beiciwr.canlyniad FROM beiciwr JOIN beicwyr_yn_berchen_ar_feiciau ON beiciwr.id = beicwyr_yn_berchen_ar_feiciau.id_beiciwr WHERE beicwyr_yn_berchen_ar_feiciau.id_beic IN (SELECT id FROM beic)
SELECT enw FROM beiciwr INNER JOIN beic ON beic.id = beiciwr.id WHERE beic.deunydd = 'ffibr'
SELECT beiciwr.enw, COUNT(beicwyr_yn_berchen_ar_feiciau.id_beic) AS nifer_feiciau FROM beiciwr JOIN beicwyr_yn_berchen_ar_feiciau ON beiciwr.id = beicwyr_yn_berchen_ar_feiciau.id_beiciwr GROUP BY beiciwr.enw
SELECT eitem, blas FROM nwyddau WHERE bwyd = 'Cacen'
SELECT cyfenw FROM cwsmeriaid WHERE cyfenw = 'Cacen'
SELECT "enw_cyntaf", "blas" FROM cwsmeriaid JOIN nwyddau ON cwsmeriaid.id = nwyddau.id WHERE nwyddau.bwyd = 'Cwci'
SELECT blas FROM nwyddau WHERE enw_cyntaf = 'Cwci'
SELECT id FROM nwyddau WHERE blas = 'Afal'
SELECT id FROM nwyddau WHERE blas = 'Afal'
SELECT id FROM nwyddau WHERE pris < 3
SELECT id FROM nwyddau WHERE pris < 3
SELECT c.id FROM cwsmeriaid AS c JOIN derbynebau AS d ON c.id = d.id_cwsmer WHERE c.enw_cyntaf = 'Cacen' AND nwyddau.blas = 'Lemwn'
SELECT DISTINCT id FROM cwsmeriaid WHERE enw_cyntaf = 'Cacen'
SELECT c.enw_cyntaf, COUNT(DISTINCT d.id_cwsmer) FROM cwsmeriaid AS c JOIN derbynebau AS d ON c.id = d.id_cwsmer GROUP BY c.enw_cyntaf
SELECT count(DISTINCT id_cwsmer) FROM derbynebau WHERE derbynneb IN (SELECT id FROM eitemau GROUP BY eitem HAVING COUNT(DISTINCT bwyd) = 1)
SELECT cwsmeriaid FROM derbynebau GROUP BY cwsmeriaid HAVING COUNT(*) >= 15
SELECT cwsmeriaid.id FROM cwsmeriaid WHERE cwsmeriaid.id IN (SELECT id_cwsmer FROM derbynebau GROUP BY id_cwsmer HAVING COUNT(*) >= 15)
SELECT DISTINCT c.cyfenw FROM cwsmeriaid AS c JOIN derbynebau AS d ON c.id = d.id_cwsmer GROUP BY c.cyfenw HAVING COUNT(d.rhif_derbynneb) > 10
SELECT cyfenw FROM cwsmeriaid GROUP BY cyfenw HAVING count(*) > 10
SELECT COUNT(DISTINCT c.enw_cyntaf) FROM cwsmeriaid AS c JOIN derbynebau AS d ON c.id = d.id_cwsmer
SELECT COUNT(eitem) FROM nwyddau WHERE bwyd = 'Cacen'
SELECT T1.eitem FROM nwyddau AS T1 JOIN eitemau AS T2 ON T1.id = T2.eitem WHERE T1.bwyd = 'Croissant'
SELECT cyfenw FROM cwsmeriaid WHERE cyfenw = 'Croissant'
SELECT T1.eitem FROM eitemau AS T1 JOIN derbynebau AS T2 ON T1.derbynneb = T2.rhif_derbynneb WHERE T2.id_cwsmer = 15
SELECT T1.eitem FROM eitemau AS T1 JOIN derbynebau AS T2 ON T1.derbynneb = T2.rhif_derbynneb WHERE T2.id_cwsmer = 15
SELECT MAX(pris) AS uchaf, MIN(pris) AS isaf, bwyd FROM nwyddau GROUP BY bwyd
SELECT MAX(pris) AS uchaf, MIN(pris) AS isaf, AVG(pris) AS cyfartalog FROM nwyddau
SELECT T1.rhif_derbynneb, T2.enw_cyntaf, T3.blas, T3.bwyd FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 JOIN nwyddau AS T3 ON T1.id_cwsmer = T2.id WHERE T2.enw_cyntaf LIKE 'Cacen' OR T2.enw_cyntaf LIKE 'Cwci'
SELECT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id WHERE T2.enw_cyntaf = 'Cacennau'
SELECT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id WHERE T2.enw_cyntaf = 'LOGAN' AND T2.cyfenw = 'Croissant'
SELECT T1.rhif_derbynneb FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer WHERE T1.enw_cyntaf = "Logan" AND T2.eitem = "croissant"
SELECT T1.rhif_derbynneb, T1.dyddiad FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id WHERE T1.rhif_derbynneb IN (SELECT derbynneb FROM eitemau GROUP BY derbynneb ORDER BY trefnol DESC LIMIT 1)
SELECT T1.rhif_derbynneb, T1.dyddiad FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.derbynneb WHERE T2.eitem = (SELECT id FROM nwyddau ORDER BY pris DESC LIMIT 1)
SELECT eitem FROM eitemau GROUP BY eitem ORDER BY count(*) LIMIT 1
SELECT eitem FROM eitemau GROUP BY eitem ORDER BY COUNT(*) ASC LIMIT 1
SELECT count(DISTINCT nwyddau.id) FROM nwyddau INNER JOIN eitemau ON nwyddau.id = eitemau.eitem
SELECT bwyd, count(*) FROM nwyddau GROUP BY bwyd
SELECT bwyd, SUM(pris) FROM nwyddau GROUP BY bwyd
SELECT bwyd, AVG(pris) FROM nwyddau GROUP BY bwyd
SELECT id FROM nwyddau WHERE blas = 'Bricyllen' AND pris < 5
SELECT id FROM nwyddau WHERE blas = 'Bricyllen' AND pris < 5
SELECT T1.id FROM cwsmeriaid AS T1 JOIN eitemau AS T2 ON T1.id = T2.derbynneb WHERE T2.eitem = (SELECT id FROM nwyddau WHERE bwyd = 'flas cacennau') AND T2.trefnol > 10
SELECT nwyddau.blas FROM nwyddau WHERE nwyddau.pris > 10
SELECT nwyddau.id, nwyddau.pris FROM nwyddau WHERE nwyddau.pris < (SELECT AVG(pris) FROM nwyddau)
SELECT nwyddau.id, nwyddau.pris FROM nwyddau WHERE nwyddau.pris < (SELECT MAX(pris) FROM nwyddau)
SELECT DISTINCT nwyddau.id FROM nwyddau WHERE nwyddau.pris > (SELECT AVG(pris) FROM nwyddau WHERE bwyd = 'Tarten')
SELECT id FROM nwyddau WHERE pris < (SELECT max(pris) FROM nwyddau)
SELECT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id WHERE T2.cyfenw = 'John' AND T1.derbynneb IN (SELECT eitem FROM nwyddau WHERE pris > 13)
SELECT DISTINCT derbynebau.rhif_derbynneb FROM derbynebau JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb WHERE nwyddau.pris > 13
SELECT T1.dyddiad FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id WHERE T2.enw_cyntaf = 'John' AND T1.rhif_derbynneb IN (SELECT derbynneb FROM eitemau AS T3 JOIN nwyddau AS T4 ON T3.eitem = T4.id WHERE T4.pris > 15)
SELECT T1.dyddiad FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id WHERE T2.enw_cyntaf = 'John' AND T1.rhif_derbynneb IN (SELECT eitem FROM nwyddau WHERE pris > 15)
SELECT id FROM nwyddau WHERE id LIKE '%APP%'
SELECT id FROM nwyddau WHERE id LIKE '%APP%'
SELECT nwyddau.id, nwyddau.pris FROM nwyddau WHERE nwyddau.id = 70
SELECT id, pris FROM nwyddau WHERE id = "70"
SELECT cyfenw FROM cwsmeriaid
SELECT cyfenw FROM cwsmeriaid
SELECT id FROM nwyddau
SELECT id FROM nwyddau
SELECT * FROM derbynebau WHERE eitem IN ( SELECT id FROM nwyddau WHERE blas LIKE '%Pastai%' OR bwyd LIKE '%Pastai%' )
SELECT rhif_derbynneb FROM derbynebau WHERE id_cwsmer IN ( SELECT id FROM cwsmeriaid WHERE enw_cyntaf = 'John' ) OR eitem IN ( SELECT id FROM nwyddau WHERE blas = 'Pastai' AND bwyd = 'Afal' ) OR id_cwsmer = 12
SELECT T1.dyddiad FROM derbynebau AS T1 ORDER BY T1.dyddiad DESC LIMIT 1
SELECT derbynebau.rhif_derbynneb, derbynebau.dyddiad FROM derbynebau ORDER BY derbynebau.dyddiad DESC LIMIT 1
SELECT * FROM derbynebau WHERE dyddiad < (SELECT max(dyddiad) FROM derbynebau) OR eitem IN (SELECT id FROM nwyddau WHERE pris > 10)
SELECT DISTINCT derbynebau.rhif_derbynneb FROM derbynebau JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb WHERE eitemau.eitem IN (SELECT id FROM nwyddau WHERE pris > 10) OR derbynebau.dyddiad = (SELECT MAX(dyddiad) FROM derbynebau)
SELECT T1.id FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer JOIN eitemau AS T3 ON T2.rhif_derbynneb = T3.derbynneb WHERE T3.eitem = (SELECT id FROM nwyddau WHERE pris BETWEEN 3 AND 7)
SELECT id FROM cwsmeriaid WHERE cyfenw LIKE 'Owen%'
SELECT c.enw_cyntaf, c.cyfenw FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer WHERE d.dyddiad = (SELECT MAX(dyddiad) FROM derbynebau)
SELECT T1.enw_cyntaf FROM cwsmeriaid AS T1 INNER JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer ORDER BY T2.dyddiad DESC LIMIT 1
SELECT SUM(pris) FROM nwyddau WHERE blas = 'Mwyaren Ddu' OR blas = 'Llusen'
SELECT SUM(pris) FROM nwyddau WHERE blas = 'Mwyaren Ddu' OR bwyd = 'Llusen'
SELECT pris FROM nwyddau WHERE blas = 'Caws' ORDER BY pris ASC LIMIT 1
SELECT nwyddau.id, nwyddau.blas FROM nwyddau WHERE nwyddau.blas = 'Caws'
SELECT blas, AVG(pris) AS cyfartalog FROM nwyddau GROUP BY blas
SELECT blas, MAX(pris) AS mwyaf, MIN(pris) AS lleiaf, AVG(pris) AS chyfartalog FROM nwyddau GROUP BY blas
SELECT bwyd, MAX(pris) AS uchaf, MIN(pris) AS isaf FROM nwyddau GROUP BY bwyd
SELECT bwyd, MAX(pris) AS uchelder_lêaf, MIN(pris) AS uchelder_mwyaf FROM nwyddau GROUP BY bwyd
SELECT dyddiad FROM derbynebau GROUP BY dyddiad ORDER BY COUNT(*) DESC LIMIT 3
SELECT dyddiad FROM derbynebau GROUP BY dyddiad ORDER BY COUNT(*) DESC LIMIT 3
SELECT c.enw_cyntaf, COUNT(d.rhif_derbynneb) AS sawl_gwaith FROM cwsmeriaid AS c JOIN derbynebau AS d ON c.id = d.id_cwsmer GROUP BY c.enw_cyntaf ORDER BY sawl_gwaith DESC LIMIT 1
SELECT c."enw_cyntaf", COUNT(d."rhif_derbynneb") AS "nifer_pryniannau" FROM "cwsmeriaid" AS c JOIN "derbynebau" AS d ON c."id" = d."id_cwsmer" GROUP BY c."enw_cyntaf" ORDER BY "nifer_pryniannau" DESC LIMIT 1
SELECT COUNT(DISTINCT id_cwsmer) FROM derbynebau GROUP BY dyddiad
SELECT COUNT(DISTINCT id_cwsmer) FROM derbyneu WHERE dyddiad IN (SELECT dyddiad FROM derbyneu GROUP BY dyddiad HAVING COUNT(*) = 7)
SELECT T1.enw_cyntaf, T1.cyfenw FROM cwsmeriaid AS T1 JOIN eitemau AS T2 ON T1.id = T2.id_cwsmer WHERE T2.eitem = 'Afal'
SELECT c.enw_cyntaf, c.cyfenw FROM cwsmeriaid AS c JOIN eitemau AS e ON c.id = e.id_cwsmer WHERE e.eitem IN (SELECT id FROM nwyddau WHERE blas = 'Afal')
SELECT c.id FROM cwsmeriaid AS c JOIN derbynebau AS d ON c.id = d.id_cwsmer WHERE c.cyfenw = 'Croissant' ORDER BY c.id DESC LIMIT 1
SELECT id FROM cwsmeriaid WHERE cyfenw = 'Croissant'
SELECT id FROM nwyddau WHERE pris >= (SELECT pris FROM nwyddau WHERE cyfenw = 'Tarten')
SELECT nwyddau.id FROM nwyddau WHERE nwyddau.pris <= ( SELECT AVG(pris) FROM nwyddau )
SELECT eitem FROM nwyddau WHERE pris > ( SELECT AVG(pris) FROM nwyddau ) * 2
SELECT nwyddau.id FROM nwyddau WHERE nwyddau.pris > (SELECT AVG(pris) FROM nwyddau)
SELECT id, blas, bwyd FROM nwyddau ORDER BY pris
SELECT nwyddau.id, nwyddau.blas, nwyddau.bwyd FROM nwyddau ORDER BY nwyddau.pris
SELECT nwyddau.id, nwyddau.blas FROM nwyddau ORDER BY nwyddau.blas
SELECT nwyddau.blas, cwsmeriaid.id FROM nwyddau JOIN cwsmeriaid ON nwyddau.id = cwsmeriaid.id ORDER BY nwyddau.blas
SELECT eitem FROM nwyddau WHERE blas = 'Siocled' AND eitem IN (SELECT eitem FROM eitemau GROUP BY eitem HAVING COUNT(*) <= 10)
SELECT eitem FROM nwyddau WHERE blas = 'Siocled' ORDER BY pris DESC LIMIT 10
SELECT blas FROM cwsmeriaid WHERE cyfenw = 'Cacen' EXCEPT SELECT blas FROM nwyddau WHERE bwyd = 'Tarten'
SELECT T1.eitem FROM nwyddau AS T1 JOIN eitemau AS T2 ON T1.id = T2.eitem WHERE T1.bwyd = 'Tarten' AND T2.trefnol = 0
SELECT nwyddau.id, nwyddau.blas, nwyddau.bwyd FROM nwyddau ORDER BY nwyddau.pris DESC LIMIT 3
SELECT eitem FROM eitemau ORDER BY trefnol DESC LIMIT 3
SELECT id FROM cwsmeriaid WHERE id IN (SELECT id_cwsmer FROM derbynebau WHERE trefnol > 150)
SELECT c.id FROM cwsmeriaid AS c JOIN derbynebau AS d ON c.id = d.id_cwsmer WHERE d.trefnol > 150
SELECT cwsmeriaid.id FROM cwsmeriaid WHERE cwsmeriaid.cyfenw IN (SELECT cwsmeriaid.cyfenw FROM cwsmeriaid INNER JOIN nwyddau ON cwsmeriaid.id = nwyddau.id WHERE nwyddau.blas LIKE '%cyfartalog%' AND nwyddau.pris > 5)
SELECT c.id FROM cwsmeriaid AS c JOIN derbynebau AS d ON c.id = d.id_cwsmer GROUP BY c.id HAVING SUM(e.trefnol * n.pris) > 5
SELECT derbynebau.dyddiad FROM derbynebau JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id WHERE cwsmeriaid.cyfenw = 'becws' GROUP BY derbynebau.dyddiad HAVING SUM(eitemau.pris * eitemau.trefnol) > 100
SELECT DISTINCT dyddiad FROM derbynebau JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id WHERE cwsmeriaid.cyfenw = 'becws' AND eitemau.trefnol > 100
SELECT count(*) FROM gryrrwr
SELECT COUNT(T1.id_gyrrwr) FROM gyrwr AS T1
SELECT gwneuthuriad FROM gyrrwr WHERE pwyntiau > 150 GROUP BY gwneuthuriad
SELECT "gwneuthuriad", "pwyntiau" FROM gyrrwr WHERE "pwyntiau" > 150
SELECT tim.gwneuthuriad, ROUND(AVG(gyrrwr.oedran)) FROM tim JOIN gyrrwr_tim ON tim.id_tim = gyrrwr_tim.id_tim JOIN gyrrwr ON gyrrwr.id_gyrrwr = gyrrwr_tim.id_gyrrwr GROUP BY tim.gwneuthuriad
SELECT DISTINCT tim.gwneuthuriad, AVG(gyrrwr.oedran) AS oedran_cyfartalog FROM tim JOIN gyrrwr_tim ON tim.id_tim = gyrrwr_tim.id_tim JOIN gyrrwr ON gyrrwr.id_gyrrwr = gyrrwr_tim.id_gyrrwr GROUP BY tim.gwneuthuriad
SELECT sum(lapiau) FROM gryrrwr WHERE oedran > 20
SELECT SUM(lapiau) FROM gyrwr WHERE oedran < 20
SELECT t.gwneuthuriad, p.perchennog_car FROM tim AS t JOIN gyrrwr_tim AS gt ON t.id_tim = gt.id_tim JOIN gyrrwr AS g ON gt.id_gyrrwr = g.id_gyrrwr JOIN gyrrwr AS p ON g.perchennog_car = p.perchennog_car ORDER BY p.perchennog_car
SELECT T1.tim, T1.gwneuthuriad, T1.rheolwr, T1.noddwr, T2.perchennog_car FROM tim AS T1 JOIN gyrrwr_tim AS T3 ON T1.id_tim = T3.id_tim JOIN gyrrwr AS T2 ON T3.id_gyrrwr = T2.id_gyrrwr WHERE T2.perchennog_car IS NOT NULL
SELECT T1.gyrrwr FROM gyrrwr AS T1 JOIN gyrwr_tim AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.gyrrwr HAVING COUNT(T2.id_tim) > 1
SELECT t.gwneuthuriad FROM tim AS t JOIN gyrrwr_tim AS gt ON t.id_tim = gt.id_tim GROUP BY t.gwneuthuriad HAVING count(gt.id_tim) > 1
SELECT T1.gwneuthuriad FROM tim AS T1 JOIN gyrrwr_tim AS T2 ON T1.id_tim = T2.id_tim JOIN gyrrwr AS T3 ON T2.id_gyrrwr = T3.id_gyrrwr WHERE T3.perchennog_car = 'Buddy Arrington'
SELECT T1.gwneuthuriad FROM tim AS T1 JOIN gyrrwr_tim AS T2 ON T1.id_tim = T2.id_tim JOIN gyrrwr AS T3 ON T2.id_gyrrwr = T3.id_gyrrwr WHERE T3.car = "Buddy Arrington"
SELECT max(pwyntiau) FROM gyrrwr
SELECT max(pwyntiau) FROM gyrrwr WHERE pwyntiau LIKE '999999'
SELECT count(T1.id_gyrrwr) FROM gyrrwr AS T1 WHERE CAST(T1.pwyntiau AS REAL) < 150
SELECT count(*) FROM gyrwr WHERE pwyntiau < '150'
SELECT gyrwr FROM gyrwr ORDER BY oedran
SELECT T1.gyrrwr, T1.oedran FROM gyrwr AS T1 JOIN gyrrwr_tim AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr ORDER BY T1.oedran
SELECT gyrrwr FROM gyrwr ORDER BY pwyntiau DESC
SELECT * FROM gyrrwr ORDER BY CAST(pwyntiau AS REAL) DESC
SELECT T1.gyrrwr, T2.gwlad FROM gyrwr AS T1 JOIN gwlad AS T2 ON T1.gwlad = T2.id_gwlad
SELECT gyrrwr.gyrrwr, gwlad.gwlad FROM gyrrwr JOIN gwlad ON gyrrwr.gwlad = gwlad.id_gwlad
SELECT T1.pwyntiau FROM gyrwr AS T1 JOIN gwlad AS T2 ON T1.gwlad = T2.id_gwlad WHERE T2.prifddinas = "Dulyn" ORDER BY T1.pwyntiau DESC LIMIT 1
SELECT T1.pwyntiau FROM gyrwr AS T1 JOIN gwlad AS T2 ON T1.gwlad = T2.id_gwlad WHERE T2.prifddinas = "Dulyn"
SELECT AVG(oedran) FROM gyrrwr WHERE gwlad IN ( SELECT id_gwlad FROM gwlad WHERE iaith_frodorol_swyddogol = "Saesneg" )
SELECT AVG(o.oedran) FROM gyrwr AS o JOIN gwlad AS g ON o.gwlad = g.id_gwlad WHERE g.iaith_frodorol_swyddogol = 'Saesneg'
SELECT T1.gwlad FROM gwlad AS T1 JOIN gyrwr AS T2 ON T1.id_gwlad = T2.gwlad WHERE CAST(REPLACE(T2.pwyntiau, ',', '.') AS REAL) > 150.0
SELECT DISTINCT gwlad FROM gwrwyr WHERE pwyntiau > '150'
SELECT T1.prifddinas FROM gwlad AS T1 INNER JOIN gyrrwr AS T2 ON T1.id_gwlad = T2.gwlad GROUP BY T1.prifddinas ORDER BY SUM(CAST(T2.pwyntiau AS REAL)) DESC LIMIT 1
SELECT T1.gwlad, T1.prifddinas FROM gwlad AS T1 INNER JOIN gyrrwr AS T2 ON T1.id_gwlad = T2.gwlad WHERE T2.pwyntiau = (SELECT MAX(pwyntiau) FROM gyrrwr)
SELECT "gwneuthuriad", COUNT(gyrrwr."id_gyrrwr") FROM "gyrrwr" GROUP BY "gwneuthuriad"
SELECT "gwneuthuriad", count(id_gyrrwr) FROM gyrrwr GROUP BY "gwneuthuriad"
SELECT "gwneuthuriad" FROM "gyrrwr" GROUP BY "gwneuthuriad" ORDER BY COUNT(*) DESC LIMIT 1
SELECT "gwneuthuriad" FROM "tim" GROUP BY "gwneuthuriad" ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT gyrrwr.gwneuthuriad FROM gyrrwr JOIN gyrrwr_tim ON gyrrwr.id_gyrrwr = gyrrwr_tim.id_gyrrwr GROUP BY gyrrwr.gwneuthuriad HAVING COUNT(gyrrwr_tim.id_gyrrwr) >= 3
SELECT "gwneuthuriad" FROM "tim" WHERE "id_tim" IN (SELECT "id_tim" FROM "gyrrwr_tim" GROUP BY "id_tim" HAVING COUNT(*) >= 3)
SELECT T2.tim FROM tim AS T2 WHERE NOT EXISTS (SELECT 1 FROM gyrrwr_tim AS T1 INNER JOIN gyrrwr AS T3 ON T1.id_gyrrwr = T3.id_gyrrwr WHERE T1.id_tim = T2.id_tim)
SELECT * FROM tim WHERE id_tim NOT IN (SELECT id_tim FROM gyrrwr_tim)
SELECT gwlad FROM gwrrhwr JOIN gwrrhwr_tim ON gwrrhwr.id_gyrrwr = gwrrhwr_tim.id_gyrrwr WHERE gwrrhwr.gwneuthuriad = 'Dodge' UNION ALL SELECT gwlad FROM gwrrhwr JOIN gwrrhwr_tim ON gwrrhwr.id_gyrrwr = gwrrhwr_tim.id_gyrrwr WHERE gwrrhwr.gwneuthuriad = 'Chevrolet'
SELECT T1.gwlad FROM gyrrwr AS T1 JOIN gwlad AS T2 ON T1.gwlad = T2.id_gwlad WHERE T1.gwneuthuriad = 'Dodge' OR T1.gwneuthuriad = 'Chevrolet'
SELECT SUM(pwyntiau), AVG(pwyntiau) FROM gyrrwr
SELECT SUM(pwyntiau), AVG(pwyntiau) FROM gyrrwr
SELECT T1.gwlad FROM gwlad AS T1 LEFT JOIN gyrrwr AS T2 ON T1.id_gwlad = T2.gwlad WHERE T2.id_gyrrwr IS NULL
SELECT gwlad FROM gwlad WHERE NOT EXISTS (SELECT * FROM gyrrwr_tim WHERE gyrrwr_tim.id_tim = gwlad.id_gwlad)
SELECT t.tim, t.rheolwr, g.noddwr FROM tim AS t JOIN gyrrwr_tim AS gt ON t.id_tim = gt.id_tim JOIN gyrrwr AS g ON gt.id_gyrrwr = g.id_gyrrwr GROUP BY t.tim, t.rheolwr, g.noddwr ORDER BY COUNT(g.id_gyrrwr) DESC LIMIT 1
SELECT t.tim, r.rheolwr, n.noddwr FROM tim AS t JOIN gyrrwr_tim AS gt ON t.id_tim = gt.id_tim JOIN gyrrwr AS r ON gt.id_gyrrwr = r.id_gyrrwr JOIN gyrrwr AS n ON gt.id_gyrrwr = n.id_gyrrwr ORDER BY LENGTH(r.pwyntiau) DESC LIMIT 1
SELECT T1.rheolwr, T1.perchennog_car FROM tim AS T1 JOIN gyrrwr_tim AS T2 ON T1.id_tim = T2.id_tim JOIN gyrrwr AS T3 ON T2.id_gyrrwr = T3.id_gyrrwr WHERE T3.lapiau >= 2
SELECT T.gwneuthuriad, T.perchennog_car FROM tim AS T JOIN gyrrwr_tim AS JT ON T.id_tim = JT.id_tim WHERE JT.id_gyrrwr IN (SELECT id_gyrrwr FROM gyrrwr WHERE id_gyrrwr IN (SELECT id_gyrrwr FROM gyrrwr GROUP BY id_gyrrwr HAVING count(*) >= 2))
SELECT count(*) FROM sefydliad
SELECT count(*) FROM sefydliad
SELECT enw FROM sefydliad WHERE dinas = 'Eglisey'
SELECT enw FROM sefydliad
SELECT enw FROM sefydliad ORDER BY cofrestriad
SELECT enw FROM sefydliad ORDER BY ssefydlwyd
SELECT DISTINCT dinas, talaith FROM sefydliad
SELECT dinas, talaith FROM sefydliad
SELECT MAX(cofrestriad) FROM sefydliad
SELECT max(cofrestriad) FROM sefydliad
SELECT cysylltiad FROM sefydliad WHERE dinas != "Vancouver"
SELECT cysylltiad FROM sefydliad WHERE dinas != 'Vancouver'
SELECT stadiwm FROM sefydliad ORDER BY capaciti DESC
SELECT stadiwm FROM sefydliad ORDER BY capaciti DESC
SELECT stadiwm FROM sefydliad WHERE cofrestriad = (SELECT max(cofrestriad) FROM sefydliad)
SELECT stadiwm FROM sefydliad ORDER BY capaciti DESC LIMIT 1
SELECT enw, llysenw FROM sefydliad
SELECT enw, llysenw FROM sefydliad INNER JOIN pencampwriaeth ON sefydliad.id_sefydliad = pencampwriaeth.id_sefydliad
SELECT llysenw FROM pencampwriaeth ORDER BY nifer_pencampwriaethau ASC LIMIT 1
SELECT llysenw FROM pencampwriaeth ORDER BY nifer_pencampwriaethau ASC LIMIT 1
SELECT enw FROM sefydliad ORDER BY nifer_pencampwriaethau DESC
SELECT enw FROM sefydliad ORDER BY nifer_pencampwriaethu DESC
SELECT enw FROM sefydliad WHERE nifer_pencampwriaethau > 0
SELECT enw FROM sefydliad WHERE nifer_pencampwriaethau >= 1
SELECT nifer_pencampwriaethau FROM pencampwriaeth WHERE id_sefydliad IN (SELECT id_sefydliad FROM sefydliad WHERE cysylltiad = 'Cyhoeddus')
SELECT nifer_pencampwriaethau FROM pencampwriaeth WHERE id_sefydliad IN (SELECT id_sefydliad FROM sefydliad WHERE cysylltiad = 'Cyhoeddus')
SELECT cysylltiad, COUNT(id_sefydliad) AS nifer_sefydliadau FROM sefydliad GROUP BY cysylltiad
SELECT count(*) FROM sefydliad WHERE cysylltiad IN ('cyfarwyddoriaeth', 'gwasanaeth', 'gynnaru', 'gweithio')
SELECT max(cysylltiad) FROM sefydliad
SELECT max(cysylltiad) FROM sefydliad
SELECT strftime('%dy',strftime('%Y',datetime('now')) - datetime(strftime('%Y',date('now')),'YYYY.MM.DD'))
SELECT DISTINCT T1.tim FROM sefydliad AS T1 INNER JOIN pencampwriaeth AS T2 ON T1.id_sefydliad = T2.id_sefydliad GROUP BY T1.tim ORDER BY COUNT(T1.id_sefydliad) DESC LIMIT 1
SELECT llysenw FROM sefydliad WHERE capasiti > 100
SELECT "llysenw" FROM "pencampwriaeth" ORDER BY "nifer_pencampwriaethau" DESC
SELECT SUM(cofrestriad) FROM sefydliad WHERE dinas = 'Vancouver' OR dinas = 'Calgary'
SELECT * FROM sefydliad WHERE dinas = 'Vancouver' OR dinas = 'Calgary'
SELECT DISTINCT talaith FROM sefydliad WHERE sefydlwyd < 1920 UNION SELECT DISTINCT talaith FROM sefydliad WHERE sefydlwyd > 1950
SELECT DISTINCT talaith FROM sefydliad WHERE sefydlwyd < 1920 OR sefydlwyd > 1950
SELECT DISTINCT talaith FROM sefydliad
SELECT COUNT(DISTINCT talaith) FROM sefydliad
SELECT * FROM warysau
SELECT * FROM warysau
SELECT cynnwys FROM bocsys WHERE warws = (SELECT cod FROM warysau WHERE lleoliad LIKE "%New York%")
SELECT DISTINCT cynnwys FROM bocsys WHERE warws = (SELECT cod FROM warysau WHERE lleoliad = 'Efrog Newydd')
SELECT cynnwys FROM bocsys WHERE gwerth > 150
SELECT cynnwys FROM bocsys WHERE gwerth > 150
SELECT cod, sum(gwerth) FROM bocsys GROUP BY warws
SELECT SUM(gwerth) FROM bocsys GROUP BY warws
SELECT SUM(gwerth) FROM bocsys
SELECT SUM(gwerth) FROM bocsys
SELECT SUM(capasiti) FROM warysau
SELECT SUM(capasiti) FROM warysau
SELECT cynnwys, AVG(gwerth) AS gwerth_cyfartalog, MAX(gwerth) AS gwerth_uchaf FROM bocsys GROUP BY cynnwys
SELECT cynnwys, SUM(gwerth) AS cyfartalog, MAX(gwerth) AS uchaf FROM bocsys GROUP BY cynnwys
SELECT cynnwys FROM bocsys ORDER BY gwerth DESC LIMIT 1
SELECT cynnwys FROM bocsys ORDER BY gwerth DESC LIMIT 1
SELECT SUM(gwerth) FROM bocsys
SELECT SUM(gwerth) FROM bocsys
SELECT cynnwys FROM bocsys
SELECT DISTINCT cynnwys FROM bocsys
SELECT cynnwys, COUNT(*) FROM bocsys GROUP BY cynnwys
SELECT DISTINCT cynnwys FROM bocsys
SELECT lleoliad FROM warysau
SELECT DISTINCT lleoliad FROM warysau
SELECT bocsys.cynnwys FROM bocsys JOIN warysau ON bocsys.warws = warysau.cod WHERE warysau.lleoliad IN ("Chicago", "New York")
SELECT T1.cod FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = 'Chicago' OR T2.lleoliad = 'New York'
SELECT sum(bocsys.gwerth) FROM bocsys JOIN warysau ON bocsys.warws = warysau.cod WHERE warysau.lleoliad IN ("Chicago", "Efrog Newydd")
SELECT SUM(gwerth) FROM bocsys WHERE lleoliad IN ('Chicago', 'New York')
SELECT cynnwys FROM bocsys WHERE warws = (SELECT cod FROM warysau WHERE lleoliad = 'Chicago') OR warws = (SELECT cod FROM warysau WHERE lleoliad = 'Efrog Newydd')
SELECT cynnwys FROM bocsys WHERE cynnwys LIKE "%Chicago%" OR cynnwys LIKE "%New York%"
SELECT * FROM bocsys WHERE cod LIKE '%New York%'
SELECT DISTINCT cynnwys FROM bocsys WHERE warws = (SELECT cod FROM warysau WHERE lleoliad = 'New York')
SELECT cod FROM warysau WHERE lleoliad = 'Cerrig' AND lleoliad != 'Siswrn'
SELECT DISTINCT lleoliad FROM warysau WHERE lleoliad LIKE '%Cerrig%' AND lleoliad NOT LIKE '%Siswrn%'
SELECT lleoliad FROM warysau WHERE cynnwys LIKE '%Cerrig%' OR cynnwys LIKE '%Siswrn%'
SELECT DISTINCT warysau.cod, warysau.lleoliad FROM warysau JOIN bocsys ON warysau.cod = bocsys.warws WHERE bocsys.cynnwys LIKE '%Cerrig%' OR bocsys.cynnwys LIKE '%Siswrn%'
SELECT lleoliad FROM warysau WHERE cynnwys LIKE '%Cerrig%' AND cynnwys LIKE '%Siswrn%'
SELECT DISTINCT lleoliad FROM warysau WHERE lleoliad LIKE '%Cerrig%' OR lleoliad LIKE '%Siswrn%'
SELECT "cod" FROM bocsys ORDER BY "gwerth" DESC
SELECT bocsys.cynnwys, warysau.cod FROM bocsys INNER JOIN warysau ON bocsys.warws = warysau.cod ORDER BY bocsys.gwerth DESC
SELECT cod FROM bocsys ORDER BY gwerth ASC LIMIT 1
SELECT cod, cynnwys FROM bocsys ORDER BY gwerth ASC LIMIT 1
SELECT cynnwys FROM bocsys WHERE gwerth > (SELECT AVG(gwerth) FROM bocsys)
SELECT cynnwys FROM bocsys WHERE gwerth > (SELECT AVG(gwerth) FROM bocsys)
SELECT DISTINCT cynnwys FROM bocsys
SELECT DISTINCT cynnwys FROM bocsys
SELECT cynnwys FROM bocsys WHERE gwerth > (SELECT gwerth FROM bocsys WHERE cynnwys = 'Cerrig')
SELECT DISTINCT bocsys.cod FROM bocsys WHERE bocsys.gwerth > (SELECT max(c.capasiti) FROM warysau c WHERE c.lleoliad LIKE '%Cerrig%')
SELECT cynnwys FROM bocsys WHERE gwerth > (SELECT gwerth FROM bocsys WHERE cynnwys = 'Siswrn')
SELECT T1.cod, T1.cynnwys FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T1.gwerth > (SELECT gwerth FROM bocsys WHERE cynnwys = 'Siswrn')
SELECT cod FROM bocsys WHERE warws = (SELECT cod FROM warysau ORDER BY capaciti DESC LIMIT 1)
SELECT bocsys.gwerth FROM bocsys JOIN warysau ON bocsys.warws = warysau.cod ORDER BY bocsys.gwerth DESC LIMIT 1
SELECT bocsys.cod FROM bocsys JOIN warysau ON bocsys.warws = warysau.cod WHERE bocsys.gwerth > 150 GROUP BY bocsys.cod
SELECT cynnwys FROM bocsys WHERE gwerth > 150
SELECT cynnwys, SUM(gwerth) FROM bocsys GROUP BY cynnwys
SELECT sum(gwerth), count(*) FROM bocsys GROUP BY cynnwys
SELECT lleoliad, sum(capasiti) AS cyfanswm_capasiti, sum(capasiti) AS capasiti_cyfartalog, max(capasiti) AS capasiti_uchaf FROM warysau INNER JOIN bocsys ON warysau.cod = bocsys.warws GROUP BY lleoliad
SELECT MAX(capasiti) AS uchaf, SUM(capasiti) AS cyfanswm, (SELECT SUM(capasiti) FROM warysau) AS capasiti_cyfartalog FROM warysau GROUP BY lleoliad
SELECT SUM(capasiti) FROM warysau
SELECT SUM(capasiti) FROM warysau
SELECT cynnwys, gwerth FROM bocsys
SELECT T1.cynnwys FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod
SELECT warysau.cod, COUNT(bocsys.cod) AS num_bocsys FROM warysau JOIN bocsys ON warysau.cod = bocsys.warws GROUP BY warysau.cod
SELECT cynnwys FROM bocsys
SELECT count(lleoliad) FROM warysau WHERE lleoliad LIKE 'Cerrig'
SELECT DISTINCT lleoliad FROM warysau WHERE lleoliad LIKE '%Cerrig%'
SELECT bocsys.cynnwys, warysau.lleoliad FROM bocsys JOIN warysau ON warysau.cod = bocsys.warws
SELECT bocsys.cod, warysau.lleoliad FROM bocsys JOIN warysau ON bocsys.warws = warysau.cod
SELECT T1.cod FROM warysau INNER JOIN bocsys ON warysau.cod = bocsys.warws WHERE warysau.lleoliad = 'Chicago'
SELECT T1.cod FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = 'Chicago'
SELECT COUNT(cod) FROM bocsys
SELECT SUM(bocsys.gwerth) FROM bocsys JOIN warysau ON bocsys.warws = warysau.cod
SELECT cynnwys, COUNT(*) FROM bocsys GROUP BY cynnwys
SELECT DISTINCT cynnwys FROM bocsys
SELECT cod FROM warysau WHERE capaciti < capaciti
SELECT 'cod' FROM warysau WHERE warysau.capasiti < bocsys.gwerth
SELECT SUM(gwerth) FROM bocsys WHERE warws = (SELECT cod FROM warysau WHERE lleoliad = 'Chicago')
SELECT sum(gwerth) FROM bocsys WHERE warws = (SELECT cod FROM warysau WHERE lleoliad LIKE "%Chicago%")
SELECT T1.enw_prifysgol, T1.dinas, T1.talaith FROM prifysgol AS T1 INNER JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol = T2.id_prifysgol
SELECT enw_prifysgol, dinas, talaith FROM prifysgol
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T1.talaith IN ('Illinois', 'Ohio')
SELECT COUNT(DISTINCT id_prifysgol) FROM prifysgol WHERE talaith IN ('Illinois', 'Ohio')
SELECT max(cofrestriad) FROM prifysgol
SELECT MAX(cofrestriad) AS uchaf, MIN(cofrestriad) AS isaf, AVG(cofrestriad) AS cyfartalog FROM prifysgol GROUP BY enw_prifysgol
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.cyfanswm > 1000
SELECT enw_prifysgol FROM prifysgol WHERE cofrestriad > (SELECT AVG(cofrestriad) FROM prifysgol)
SELECT "cynhadledd_gartref" FROM "prifysgol"
SELECT DISTINCT cynhadledd_gartref FROM prifysgol
SELECT T1.cynhadledd_gartref, COUNT(T2.id_prifysgol) AS nifer_prifysgolion FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol = T2.id_prifysgol GROUP BY T1.cynhadledd_gartref
SELECT COUNT(DISTINCT id_prifysgol) FROM safle_cyffredinol WHERE cynhadledd_gartref IS NOT NULL
SELECT max(talaith) FROM prifysgol
SELECT talaith FROM prifysgol GROUP BY talaith ORDER BY COUNT(*) DESC LIMIT 1
SELECT "cynhadledd_gartref" FROM prifysgol WHERE "cofrestriad" > 2000
SELECT DISTINCT cynhadledd_gartref FROM prifysgol WHERE cofrestriad > 2000
SELECT cysylltiad FROM prifysgol WHERE cofrestriad = (SELECT MAX(cofrestriad) FROM prifysgol)
SELECT cynhadledd_gartref FROM prifysgol ORDER BY cofrestriad LIMIT 1
SELECT enw_prif_bwnc, cod_prif_bwnc FROM prif_bwnc
SELECT T1.enw_prif_bwnc, T1.cod_prif_bwnc FROM prif_bwnc
SELECT s.safle, sp.safle FROM safle_prif_bwnc AS sp JOIN prifysgol AS p ON sp.id_prifysgol = p.id_prifysgol JOIN safle_cyffredinol AS s ON sp.safle = s.safle WHERE p.enw_prifysgol = "Augustana College"
SELECT T1.safle, T1.enw_prif_bwnc FROM prif_bwnc JOIN safle_prif_bwnc ON prif_bwnc.id_prif_bwnc = safle_prif_bwnc.id_prif_bwnc JOIN prifysgol ON safle_prif_bwnc.id_prifysgol = prifysgol.id_prifysgol WHERE T1.enw_prif_bwnc = 'Augustana College'
SELECT T1.enw_prifysgol, T1.dinas, T1.talaith FROM prifysgol AS T1 INNER JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol INNER JOIN prif_bwnc AS T3 ON T2.id_prif_bwnc = T3.id_prif_bwnc WHERE T2.safle = 1
SELECT T1.enw_prifysgol, T1.dinas, T1.talaith FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol JOIN prif_bwnc AS T3 ON T2.id_prif_bwnc = T3.id_prif_bwnc WHERE T2.safle = 1
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.safle = 1
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.safle = 1 GROUP BY T1.enw_prifysgol ORDER BY COUNT(T2.id_prif_bwnc) DESC LIMIT 1
SELECT T1.enw_prifysgol FROM prifysgol AS T1 INNER JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.safle != 1
SELECT enw_prifysgol FROM prifysgol WHERE id_prifysgol NOT IN (SELECT id_prifysgol FROM safle_prif_bwnc WHERE safle = 1)
SELECT DISTINCT prifysgol.enw_prifysgol FROM prifysgol JOIN safle_prif_bwnc ON prifysgol.id_prifysgol = safle_prif_bwnc.id_prifysgol WHERE safle_prif_bwnc.id_prif_bwnc = (SELECT id_prif_bwnc FROM prif_bwnc WHERE enw_prif_bwnc = 'Cyfrifeg') OR safle_prif_bwnc.id_prif_bwnc = (SELECT id_prif_bwnc FROM prif_bwnc WHERE enw_prif_bwnc = 'Addysg Drefol')
SELECT T1.enw_prifysgol FROM prifysgol AS T1 INNER JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol INNER JOIN prif_bwnc AS T3 ON T2.id_prif_bwnc = T3.id_prif_bwnc WHERE T3.enw_prif_bwnc = 'Cyfrifeg' OR T3.enw_prif_bwnc = 'Addysg Drefol'
SELECT T1.enw_prifysgol, T2.cyfanswm FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T1.talaith = 'Wisconsin'
SELECT T1.enw_prifysgol, T2.safle FROM prifysgol AS T1 INNER JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T1.talaith = 'Wisconsin'
SELECT enw_prifysgol FROM prifysgol WHERE cyfanswm = (SELECT MAX(cyfanswm) FROM safle_cyffredinol)
SELECT enw_prifysgol FROM prifysgol INNER JOIN safle_cyffredinol ON prifysgol.id_prifysgol = safle_cyffredinol.id_prifysgol ORDER BY safle_cyffredinol.cyfanswm DESC LIMIT 1
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol = T2.id_prifysgol
SELECT enw_prifysgol FROM prifysgol WHERE cynhadledd_gartref = 'pwynt_enw_da'
SELECT prifysgol.enw_prifysgol FROM prifysgol JOIN safle_prif_bwnc ON prifysgol.id_prifysgol = safle_prif_bwnc.id_prifysgol WHERE safle_prif_bwnc.safle >= 3
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.safle >= 3
SELECT cofrestriad FROM prifysgol JOIN safle_cyffredinol ON prifysgol.id_prifysgol = safle_cyffredinol.id_prifysgol WHERE safle_cyffredinol.cyfanswm <= 5
SELECT SUM(T1.cofrestriad) FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.safle <= 5
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.pwynt_ymchwil = (SELECT MAX(pwynt_ymchwil) FROM safle_cyffredinol)
SELECT enw_prifysgol FROM prifysgol JOIN safle_cyffredinol ON prifysgol.id_prifysgol = safle_cyffredinol.id_prifysgol ORDER BY safle_cyffredinol.pwynt_dyfynnu DESC LIMIT 3
SELECT DISTINCT talaith FROM prifysgol WHERE cofrestriad < 3000
SELECT DISTINCT talaith FROM prifysgol WHERE cofrestriad < 3000
SELECT T1.teitl FROM ffilmiau AS T1 WHERE T1.gradd IS NULL
SELECT t1.teitl FROM ffilmiau AS t1 WHERE t1.gradd IS NULL
SELECT t1.teitl FROM ffilmiau AS t1 JOIN sinemau AS t2 ON t1.cod = t2.ffilm WHERE t1.gradd = 'G'
SELECT teitl FROM ffilmiau WHERE gradd = 'G'
SELECT ffilmiau.teitl FROM ffilmiau JOIN sinemau ON ffilmiau.cod = sinemau.ffilm WHERE sinemau.enw = "Odeon"
SELECT ffilmiau.teitl FROM ffilmiau JOIN sinemau ON ffilmiau.cod = sinemau.ffilm WHERE sinemau.enw = 'Odeon'
SELECT T1.enw, T2.enw FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod
SELECT T1.enw, T2.enw FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod
SELECT count(*) FROM ffilmiau WHERE gradd = 'G'
SELECT teitl FROM ffilmiau WHERE gradd = 'G'
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm
SELECT t1.teitl FROM ffilmiau AS t1 JOIN sinemau AS t2 ON t1.cod = t2.ffilm
SELECT DISTINCT ffilmiau.teitl FROM ffilmiau INNER JOIN sinemau ON ffilmiau.cod = sinemau.ffilm
SELECT DISTINCT teitl FROM ffilmiau
SELECT enw FROM sinemau
SELECT enw FROM sinemau WHERE enw != (SELECT enw FROM sinemau GROUP BY enw HAVING COUNT(*) > 1)
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T1.teitl LIKE '%Dinesydd%'
SELECT T1.gradd FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw LIKE '%Dinesydd%'
SELECT T1.enw FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod WHERE T2.gradd = 'G' OR T2.gradd = 'PG'
SELECT T1.enw FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod WHERE T2.gradd = 'G' OR T2.gradd = 'PG'
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = 'Odeon' OR T2.enw = 'Imperial'
SELECT ffilmiau.teitl FROM ffilmiau INNER JOIN sinemau ON ffilmiau.cod = sinemau.ffilm WHERE sinemau.enw = 'Odeon' OR sinemau.enw = 'Imperial'
SELECT ffilmiau.teitl FROM ffilmiau INNER JOIN sinemau ON ffilmiau.cod = sinemau.ffilm WHERE sinemau.enw = 'Odeon' OR sinemau.enw = 'Imperial' LIMIT 1
SELECT ffilmiau.teitl FROM ffilmiau INNER JOIN sinemau ON ffilmiau.cod = sinemau.ffilm WHERE sinemau.enw = 'Odeon' OR sinemau.enw = 'Imperial'
SELECT t1.teitl FROM ffilmiau AS t1 JOIN sinemau AS t2 ON t1.cod = t2.ffilm WHERE t2.enw = 'Odeon'
SELECT T1.enw FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod WHERE T2.teitl != 'Odeon'
SELECT "teitl" FROM ffilmiau
SELECT enw FROM sinemau
SELECT "teitl" FROM "ffilmiau" ORDER BY "gradd"
SELECT T1.enw FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod ORDER BY T2.gradd
SELECT enw FROM sinemau GROUP BY enw ORDER BY COUNT(ffilm) DESC LIMIT 1
SELECT enw FROM sinemau GROUP BY enw ORDER BY COUNT(ffilm) DESC LIMIT 1
SELECT ffilmiau.teitl FROM ffilmiau INNER JOIN sinemau ON ffilmiau.cod = sinemau.ffilm GROUP BY ffilmiau.cod ORDER BY COUNT(sinemau.cod) DESC LIMIT 1
SELECT ffilmiau.teitl FROM ffilmiau INNER JOIN sinemau ON ffilmiau.cod = sinemau.ffilm GROUP BY ffilmiau.cod ORDER BY COUNT(sinemau.cod) DESC LIMIT 1
SELECT gradd, COUNT(*) FROM ffilmiau GROUP BY gradd
SELECT DISTINCT teitl FROM ffilmiau
SELECT count(*) FROM ffilmiau WHERE gradd IS NOT NULL
SELECT teitl FROM ffilmiau WHERE gradd != null
SELECT DISTINCT enw FROM sinemau WHERE f ffilm = (SELECT cod FROM ffilmiau)
SELECT DISTINCT enw FROM sinemau WHERE f ffilm IS NOT NULL
SELECT enw FROM sinemau WHERE fffilm NOT IN (SELECT cod FROM ffilmiau)
SELECT enw FROM sinemau WHERE f ffilm IS NULL
SELECT T1.enw FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod WHERE T2.gradd = 'G'
SELECT T1.enw FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod WHERE T2.gradd = 'G'
SELECT teitl FROM ffilmiau
SELECT DISTINCT teitl FROM ffilmiau
SELECT DISTINCT gradd FROM ffilmiau
SELECT DISTINCT gradd FROM ffilmiau
SELECT * FROM ffilmiau
SELECT * FROM ffilmiau WHERE gradd IS NULL
SELECT teitl FROM ffilmiau WHERE cod NOT IN (SELECT fffilm FROM sinemau)
SELECT T1.enw FROM sinemau AS T1 LEFT JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod WHERE T2.enw IS NULL
SELECT T1.enw FROM cleient AS T1 INNER JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.derbynnydd GROUP BY T1.enw ORDER BY T2.pwysau DESC LIMIT 1
SELECT cleient.enw FROM cleient JOIN pecyn ON cleient.rhif_cyfrif = pecyn.derbynnydd WHERE pecyn.pwysau = (SELECT MAX(pwysau) FROM pecyn) LIMIT 1
SELECT SUM(pwysau) FROM pecyn WHERE anfonwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Leo Wong')
SELECT sum(pwysau) FROM pecyn WHERE anfonwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Leo Wong')
SELECT swydd FROM gweithiwr WHERE enw = 'Amy Wong'
SELECT swydd FROM gweithiwr WHERE enw = "Amy Wong"
SELECT swydd, cyflog FROM gweithiwr WHERE enw = 'Turanga Leela'
SELECT swydd, cyflog FROM gweithiwr WHERE enw = 'Turanga Leela'
SELECT sum(cyflog) FROM gweithiwr WHERE swydd = 'intern'
SELECT sum(cyflog) FROM gweithiwr WHERE swydd = 'intern'
SELECT a_chliriad.lefel FROM gweithiwr JOIN a_chliriad ON gweithiwr.id_gweithiwr = a_chliriad.gweithiwr WHERE gweithiwr.enw = 'Meddyg'
SELECT DISTINCT a_chliriad.lefel FROM a_chliriad JOIN gweithiwr ON a_chliriad.gweithiwr = gweithiwr.id_gweithiwr WHERE gweithiwr.enw = 'Meddyg'
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr = T2.rhif_cyfrif WHERE T2.enw = 'Leo Wong'
SELECT pecyn.rhif_pecyn FROM pecyn JOIN cleient ON pecyn.anfonwr = cleient.rhif_cyfrif WHERE cleient.enw = 'Leo Wong'
SELECT T1.rhif_pecyn FROM pecyrn AS T1 JOIN cleient AS T2 ON T1.derbynnydd = T2.rhif_cyfrif WHERE T2.enw = 'Leo Wong'
SELECT COUNT(pecyn.rhif_pecyn) FROM pecyn JOIN cleient ON pecyn.derbynnydd = cleient.rhif_cyfrif WHERE cleient.enw = 'Leo Wong'
SELECT T1.rhif_pecyn, T1.cynnwys, T1.pwysau FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr = T2.rhif_cyfrif WHERE T2.enw = 'Leo Wong'
SELECT DISTINCT pecyn.rhif_pecyn FROM pecyn JOIN cleient ON pecyn.anfonwr = cleient.rhif_cyfrif WHERE cleient.enw = 'Leo Wong' OR pecyn.derbynnydd = (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong')
SELECT count(*) FROM pecyn WHERE anfonwr = 13 AND derbynnydd = 22
SELECT COUNT(pecyn.rhif_pecyn) FROM pecyrn AS pecyn JOIN cleient AS cleient ON pecyn.anfonwr = cleient.rhif_cyfrif WHERE cleient.enw = 'Ogden Wernstrom' AND pecyn.derbynnydd = (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong')
SELECT T1.cynnwys FROM pecywn AS T1 JOIN cleient AS T2 ON T1.anfonwr = T2.rhif_cyfrif WHERE T2.enw = 'John Zoidfarb'
SELECT T1.cynnwys FROM pecywn AS T1 JOIN cleient AS T2 ON T1.anfonwr = T2.rhif_cyfrif WHERE T2.enw = 'John Zoidfarb'
SELECT pecyn.rhif_pecyn, pecyn.pwysau FROM pecyn JOIN cleient ON pecyn.derbynnydd = cleient.rhif_cyfrif WHERE cleient.enw LIKE '%John%' ORDER BY pecyn.pwysau DESC LIMIT 1
SELECT pecyn.rhif_pecyn, pecyn.pwysau FROM pecyn JOIN cleient ON pecyn.derbynnydd = cleient.rhif_cyfrif WHERE cleient.enw LIKE 'John%' LIMIT 1
SELECT rhif_pecyn, pwysau FROM pecyn ORDER BY pwysau DESC LIMIT 3
SELECT rhif_pecyn, pwysau FROM pecyn ORDER BY pwysau DESC LIMIT 3
SELECT c.enw, count(p.llwyth) FROM cleient AS c JOIN pecyn AS p ON c.rhif_cyfrif = p.anfonwr GROUP BY c.enw ORDER BY count(p.llwyth) DESC LIMIT 1
SELECT c.enw FROM cleient AS c JOIN pecyn AS p ON c.rhif_cyfrif = p.anfonwr GROUP BY c.enw ORDER BY COUNT(p.rhif_pecyn) DESC LIMIT 1
SELECT c.enw, count(p.rhif_pecyn) AS nifer_pecynnau FROM cleient AS c JOIN a_chliriad AS ac ON c.rhif_cyfrif = ac.gweithiwr JOIN pecyn AS p ON ac.planed = p.derbynnydd GROUP BY c.enw ORDER BY nifer_pecynnau ASC LIMIT 1
SELECT count(pecyn.rhif_pecyn), derbynnydd FROM pecywn JOIN cleient ON pecywn.derbynnydd = cleient.rhif_cyfrif GROUP BY derbynnydd ORDER BY count(pecyn.rhif_pecyn) LIMIT 1
SELECT cleient.enw FROM cleient JOIN pecyn ON cleient.rhif_cyfrif = pecyn.anfonwr GROUP BY cleient.enw HAVING count(pecyn.rhif_pecyn) > 1
SELECT T1.enw FROM cleient AS T1 JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.anfonwr GROUP BY T1.enw HAVING count(T2.rhif_pecyn) > 1
SELECT cyfesurynnau FROM planed WHERE enw = 'Mars'
SELECT cyfesurynnau FROM planed WHERE enw = 'Mars'
SELECT T1.enw, T1.cyfesurynnau FROM planed AS T1 ORDER BY T1.enw
SELECT T1.enw, T1.cyfesurynnau FROM planed AS T1
SELECT * FROM llwyth WHERE rheolwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Phillip J. Fry')
SELECT llwyth FROM llwyth WHERE rheolwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Phillip J Fry')
SELECT dyddiad FROM llwyth
SELECT dyddiad FROM llwyth
SELECT llwyth FROM llwyth WHERE planed = (SELECT id_planed FROM planed WHERE enw = 'Mars')
SELECT llwyth.id_llwyth FROM llwyth JOIN planed ON llwyth.planed = planed.id_planed WHERE planed.enw = 'Mars'
SELECT * FROM llwyth WHERE planed = (SELECT id_planed FROM planed WHERE enw = 'Mars') AND rheolwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Turanga Leela')
SELECT llwyth.id_llwyth FROM llwyth JOIN gweithiwr ON llwyth.rheolwr = gweithiwr.id_gweithiwr WHERE gweithiwr.enw = 'Turanga Leela'
SELECT * FROM llwyth WHERE planed = (SELECT id_planed FROM planed WHERE enw = 'Mars') OR rheolwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Turanga Leela')
SELECT llwyth FROM llwyth JOIN gweithiwr ON llwyth.rheolwr = gweithiwr.id_gweithiwr WHERE gweithiwr.enw = 'Turanga Leela' AND planed = (SELECT id_planed FROM planed WHERE enw = 'Mars')
SELECT T1.enw, COUNT(T2.id_llwyth) FROM planed AS T1 JOIN llwyth AS T2 ON T1.id_planed = T2.planed GROUP BY T1.enw
SELECT count(llwyth) FROM llwyth WHERE llwyth.planed IN (SELECT id_planed FROM planed)
SELECT T1.enw FROM planed AS T1 INNER JOIN llwyth AS T2 ON T1.id_planed = T2.planed GROUP BY T1.enw ORDER BY COUNT(T2.id_llwyth) DESC LIMIT 1
SELECT planed.enw FROM planed INNER JOIN llwyth ON planed.id_planed = llwyth.planed GROUP BY planed.enw ORDER BY COUNT(llwyth.id_llwyth) DESC LIMIT 1
SELECT T1.enw, COUNT(T2.id_llwyth) FROM gweithiwr AS T1 INNER JOIN llwyth AS T2 ON T1.id_gweithiwr = T2.rheolwr GROUP BY T1.enw
SELECT COUNT(llwyth), gweithiwr FROM llwyth GROUP BY gweithiwr
SELECT sum(pwysau) FROM pecyn WHERE derbynnydd = (SELECT id_planed FROM planed WHERE enw = 'Mars')
SELECT SUM(pwysau) FROM pecyn WHERE llwyth IN (SELECT id_llwyth FROM llwyth WHERE planed = (SELECT id_planed FROM planed WHERE enw = 'Mars'))
SELECT T1.enw, SUM(T2.pwysau) FROM planed AS T1 JOIN pecyn AS T2 ON T1.id_planed = T2.planed GROUP BY T1.enw
SELECT p.enw, SUM(p.pwysau) FROM planed AS p JOIN pecyn AS p_inner ON p.id_planed = p_inner.planed GROUP BY p.enw
SELECT T1.enw FROM planed AS T1 JOIN llwyth AS T2 ON T1.id_planed = T2.planed WHERE T2.pwysau > 30
SELECT T1.enw FROM planed AS T1 JOIN llwyth AS T2 ON T1.id_planed = T2.planed WHERE T2.pwysau > 30
SELECT rhif_pecyn FROM pecyn WHERE llwyth IN (SELECT id_llwyth FROM llwyth WHERE planed = (SELECT id_planed FROM planed WHERE enw = 'Omicron Persei 8') AND rheolwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Zapp Brannigan'))
SELECT pecyn.rhif_pecyn FROM pecyn JOIN cleient ON pecyn.anfonwr = cleient.rhif_cyfrif WHERE cleient.enw = "Zapp Brannigan" AND pecyn.derbynnydd = 8
SELECT rhif_pecyn FROM pecyn WHERE llwyth IN (SELECT id_llwyth FROM llwyth WHERE planed = (SELECT id_planed FROM planed WHERE enw = 'Omicron Persei 8') OR anfonwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Zapp Brannigan'))
SELECT rhif_pecyn FROM pecyn WHERE ( planed = ( SELECT id_planed FROM planed WHERE enw = 'Omicron Persei 8' ) OR anfonwr = ( SELECT rhif_cyfrif FROM cleient WHERE enw = 'Zapp Brannigan' ) )
SELECT rhif_pecyn, pwysau FROM pecyn WHERE pwysau BETWEEN 10 AND 30
SELECT rhif_pecyn, pwysau FROM pecyn WHERE pwysau BETWEEN 10 AND 30
SELECT T1.enw FROM gweithiwr AS T1 JOIN a_chliriad AS T2 ON T1.id_gweithiwr = T2.gweithiwr WHERE T2.planed IS NULL
SELECT enw FROM gweithiwr WHERE NOT EXISTS (SELECT 1 FROM a_chliriad WHERE gweithiwr = gweithiwr.id_gweithiwr)
SELECT T1.enw FROM gweithiwr AS T1 JOIN a_chliriad AS T2 ON T1.id_gweithiwr = T2.gweithiwr WHERE T2.planed = (SELECT id_planed FROM planed WHERE enw = 'Omega III')
SELECT T1.enw FROM gweithiwr AS T1 JOIN a_chliriad AS T2 ON T1.id_gweithiwr = T2.gweithiwr WHERE T2.planed = 1
SELECT T1.enw FROM planed AS T1 JOIN a_chliriad AS T2 ON T1.id_planed = T2.planed GROUP BY T1.enw HAVING count(T2.gweithiwr) = 1
SELECT T1.enw FROM planed AS T1 JOIN a_chliriad AS T2 ON T1.id_planed = T2.planed
SELECT enw FROM gweithiwr WHERE cyflog BETWEEN 5000 AND 10000
SELECT enw FROM gweithiwr WHERE cyflog BETWEEN 5000 AND 10000
SELECT enw FROM gweithiwr WHERE cyflog > (SELECT AVG(cyflog) FROM gweithiwr) AND cyflog > 5000
SELECT enw FROM gweithiwr WHERE cyflog > 5000
SELECT COUNT(gweithiwr) FROM a_chliriad WHERE planed IS NULL
SELECT COUNT(gweithiwr) FROM gweithiwr AS w WHERE w.id_gweithiwr NOT IN ( SELECT gweithiwr FROM a_chliriad )
SELECT count(*) FROM gem
SELECT count(*) FROM gem
SELECT teitl, datblygwyr FROM gem ORDER BY unedau_a_werthwyd_mewn_miliynau
SELECT DISTINCT teitl, datblygwyr FROM gem ORDER BY unedau_a_werthwyd_mewn_miliynau DESC
SELECT sum(unedau_a_werthwyd_mewn_miliynau) FROM gem WHERE datblygwyr != 'Nintendo' LIMIT 1
SELECT sum(unedau_a_werthwyd_mewn_miliynau) FROM gem WHERE datblygwyr = 'Nintendo'
SELECT enw_platfform, ardal_farchnad FROM platfform
SELECT "enw_platfform", "ardal_farchnad" FROM platfform
SELECT enw_platfform, id_platfform FROM platfform WHERE safle_lawrlwytho = 1
SELECT enw_platfform FROM platfform WHERE safle_lawrlwytho = 1
SELECT max(safler_flwyddyn) FROM chwaraewr, WHERE safler_flwyddyn = max(safler_flwyddyn)
SELECT max(safler_flwyddyn) FROM chwaraewr, SELECT min(safler_flwyddyn) FROM chwaraewr
SELECT COUNT(*) FROM chwaraewr WHERE safler_flwyddyn < 3
SELECT count(id_chwaraewr) FROM chwaraewr WHERE safler_flwyddyn = 3
SELECT enw_chwaraewr FROM chwaraewr ORDER BY safle
SELECT enw_chwaraewr FROM chwaraewr
SELECT enw_chwaraewr, coleg FROM chwaraewr ORDER BY safler_flwyddyn
SELECT enw_chwaraewr, coleG FROM chwaraewr ORDER BY safler_flwyddyn DESC
SELECT chwaraewr.enw_chwaraewr, chwaraewr.safle FROM chwaraewr JOIN chwaraewr_gem ON chwaraewr.id_chwaraewr = chwaraewr_gem.id_chwaraewr JOIN gem ON chwaraewr_gem.id_gem = gem.id_gem WHERE gem.teitl = 'Byd Super Mario'
SELECT T1.enw_chwaraewr, T1.safle FROM chwaraewr AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_chwaraewr = T2.id_chwaraewr JOIN gem AS T3 ON T2.id_gem = T3.id_gem WHERE T3.teitl = "Byd Super Mario"
SELECT DISTINCT datblygwyr FROM gem WHERE id_gem IN (SELECT id_gem FROM chwaraewr_gem WHERE id_chwaraewr IN (SELECT id_chwaraewr FROM chwaraewr WHERE colleg = 'Auburn'))
SELECT DISTINCT datblygwyr FROM gem WHERE id_gem IN (SELECT id_gem FROM chwaraewr_gem WHERE id_chwaraewr IN (SELECT id_chwaraewr FROM chwaraewr WHERE colleg = 'Auburn'))
SELECT sum(unedau_a_werthwyd_mewn_miliynau) FROM gem AS g JOIN chwaraewr_gem AS cg ON g.id_gem = cg.id_gem JOIN chwaraewr AS c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.safle = "Gard"
SELECT sum(T1.unedau_a_werthwyd_mewn_miliynau) FROM gem AS T1 INNER JOIN chwaraewr_gem AS T2 ON T1.id_gem = T2.id_gem INNER JOIN chwaraewr AS T3 ON T2.id_chwaraewr = T3.id_chwaraewr WHERE T3.safle = 'Gard'
SELECT T1.teitl, T2.enw_platfform FROM gem AS T1 JOIN platfform AS T2 ON T1.id_platfform = T2.id_platfform
SELECT T1.teitl, T2.enw_platfform FROM gem AS T1 JOIN platfform AS T2 ON T1.id_platfform = T2.id_platfform
SELECT T1.teitl FROM gem AS T1 JOIN platfform AS T2 ON T1.id_platfform = T2.id_platfform WHERE T2.ardal_farchnad IN ('Asia', 'UDA')
SELECT T1.teitl FROM gem AS T1 JOIN platfform AS T2 ON T1.id_platfform = T2.id_platfform WHERE T2.ardal_farchnad IN ('Asia', 'UDA')
SELECT T1.masnachfraint, COUNT(T2.id_gem) FROM gem AS T1 INNER JOIN chwaraewr_gem AS T2 ON T1.id_gem = T2.id_gem GROUP BY T1.masnachfraint
SELECT count(T1.id_gem) FROM gem AS T1 JOIN masnachfraint AS T2 WHERE T1.masnachfraint = T2.masnachfraint
SELECT masnachfraint FROM gem GROUP BY masnachfraint ORDER BY COUNT(*) DESC LIMIT 1
SELECT masnachfraint FROM gem GROUP BY masnachfraint ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT masnachfraint FROM gem GROUP BY masnachfraint HAVING COUNT(*) >= 2
SELECT Masnachfraint FROM gem GROUP BY Masnachfraint HAVING COUNT(*) >= 2
SELECT enw_chwaraewr FROM chwaraewr WHERE id_gem IS NULL
SELECT enw_chwaraewr FROM chwaraewr WHERE id_gem IS NULL
SELECT T1.teitl FROM gem AS T1 INNER JOIN chwaraewr_gem AS T2 ON T1.id_gem = T2.id_gem INNER JOIN chwaraewr AS T3 ON T2.id_chwaraewr = T3.id_chwaraewr WHERE T3.coleg = 'Oklahoma' OR T3.coleg = 'Auburn'
SELECT T1.teitl FROM gem AS T1 INNER JOIN chwaraewr_gem AS T2 ON T1.id_gem = T2.id_gem INNER JOIN chwaraewr AS T3 ON T2.id_chwaraewr = T3.id_chwaraewr WHERE T3.coleg = 'Oklahoma' OR T3.coleg = 'Auburn'
SELECT DISTINCT masnachfraint FROM gem
SELECT masnachfraint FROM gem
SELECT teitl FROM gem WHERE id_gem NOT IN (SELECT id_gem FROM chwaraewr_gem WHERE id_chwaraewr IN (SELECT id_chwaraewr FROM chwaraewr WHERE safle LIKE '%Gard%'))
SELECT T1.teitl FROM gem AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_gem = T2.id_gem JOIN chwaraewr AS T3 ON T2.id_chwaraewr = T3.id_chwaraewr WHERE T3.safle = 'Gard'
SELECT DISTINCT gwasg.enw FROM gwasg
SELECT enw FROM gwasg ORDER BY elw_blynyddol_biliwn DESC
SELECT DISTINCT enw FROM gwasg WHERE elw_blynyddol_biliwn > 15 OR elw_misol_biliwn > 15
SELECT enw FROM gwasg WHERE elw_blynyddol_biliwn > 15 OR elw_misol_biliwn > 1
SELECT elw_blynyddol_biliwn FROM gwasg ORDER BY elw_blynyddol_biliwn DESC LIMIT 1
SELECT elw_blynyddol_biliwn, MAX(elw_blynyddol_biliwn) FROM gwasg GROUP BY id_gwasg
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1
SELECT count(*) FROM awdur WHERE oedran < 30
SELECT count(distinct id_awdur) FROM awdur WHERE oedran < 30
SELECT enw, AVG(oedran) FROM awdur GROUP BY enw
SELECT DISTINCT awdur.rhyw, awdur.oedran FROM awdur
SELECT count(DISTINCT enw) FROM awdur WHERE oedran > 30
SELECT count(DISTINCT id_awdur) FROM awdur WHERE oedran > 30
SELECT teitl FROM llyfr ORDER BY dyddiad_rhyddhau DESC
SELECT swm_gwerthiant FROM llyfr ORDER BY dyddiad_rhyddhau
SELECT cyfres_lyfrau, SUM(swm_gwerthiant) FROM llyfr GROUP BY cyfres_lyfrau
SELECT cyfres_lyfrau, COUNT(*) FROM llyfr GROUP BY cyfres_lyfrau
SELECT teitl FROM llyfr ORDER BY swm_gwerthiant DESC LIMIT 5
SELECT teitl, dyddiad_rhyddhau FROM llyfr ORDER BY swm_gwerthiant DESC LIMIT 5
SELECT DISTINCT cyfres_lyfrau FROM llyfr WHERE swm_gwerthiant > '1000' OR swm_gwerthiant < '500'
SELECT DISTINCT cyfres_lyfrau FROM llyfr WHERE swm_gwerthiant > '1000' AND swm_gwerthiant < '500'
SELECT DISTINCT awdur.enw FROM awdur WHERE awdur.enw IN (SELECT awdur.enw FROM llyfr INNER JOIN awdur ON llyfr.id_awdur = awdur.id_awdur WHERE llyfr.cyfres_lyfrau = 'MM' OR llyfr.cyfres_lyfrau = 'LT')
SELECT DISTINCT enw FROM awdur WHERE id_awdur IN (SELECT id_awdur FROM llyfr WHERE cyfres_lyfrau IN ("MM", "LT"))
SELECT enw, oedran FROM awdur WHERE id_llyfr IS NULL
SELECT DISTINCT enw FROM awdur WHERE id_awdur NOT IN (SELECT id_awdur FROM llyfr)
SELECT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur GROUP BY T1.enw HAVING count(T2.id_llyfr) > 1
SELECT DISTINCT enw FROM awdur WHERE id_awdur IN (SELECT id_awdur FROM llyfr GROUP BY id_awdur HAVING COUNT(*) > 1)
SELECT llyfr.teitl, awdur.enw, gwasg.enw_gwasg FROM llyfr JOIN awdur ON llyfr.id_awdur = awdur.id_awdur JOIN gwasg ON llyfr.id_gwasg = gwasg.id_gwasg ORDER BY CAST(llyfr.swm_gwerthiant AS REAL) DESC LIMIT 3
SELECT llyfr.teitl, awdur.enw AS awdur_enw, gwasg.enw AS gwasg_enw FROM llyfr JOIN awdur ON llyfr.id_awdur = awdur.id_awdur JOIN gwasg ON llyfr.id_gwasg = gwasg.id_gwasg ORDER BY llyfr.swm_gwerthiant DESC LIMIT 3
SELECT gwasg.enw, SUM(llyfr.swm_gwerthiant) FROM gwasg JOIN llyfr ON gwasg.id_gwasg = llyfr.id_gwasg GROUP BY gwasg.enw
SELECT enw, SUM(swm_gwerthiant) FROM gwasg GROUP BY enw
SELECT T1.cyfres_lyfrau FROM llyfr AS T1 WHERE T1.swm_gwerthiant >= '1000'
SELECT gwasg.enw, COUNT(llyfr.id_llyfr) FROM gwasg JOIN llyfr ON gwasg.id_gwasg = llyfr.id_gwasg WHERE llyfr.swm_gwerthiant > 1000 GROUP BY gwasg.enw
SELECT enw FROM awdur WHERE id_awdur IN (SELECT id_awdur FROM llyfr ORDER BY swm_gwerthiant DESC LIMIT 1)
SELECT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur ORDER BY CAST(REPLACE(T2.swm_gwerthiant, ',', '') AS REAL) DESC LIMIT 1
SELECT enw, rhyw FROM awdur ORDER BY swm_gwerthiant DESC LIMIT 1
SELECT enw, rhyw FROM awdur ORDER BY COUNT(*) DESC LIMIT 1
SELECT A.enw FROM awdur AS A JOIN llyfr AS L ON A.id_awdur = L.id_awdur WHERE L.id_gwasg = (SELECT id_gwasg FROM gwasg WHERE enw = "Accor") AND L.id_awdur NOT IN (SELECT id_awdur FROM llyfr WHERE id_gwasg = (SELECT id_gwasg FROM gwasg WHERE enw = "Accor"))
SELECT DISTINCT enw FROM awdur WHERE id_awdur IN (SELECT id_awdur FROM llyfr WHERE id_gwasg = (SELECT id_gwasg FROM gwasg WHERE enw = 'Accor'))
SELECT T1.enw FROM gwasg AS T1 JOIN llyfr AS T2 ON T1.id_gwasg = T2.id_gwasg WHERE T2.swm_gwerthiant LIKE '%2' GROUP BY T1.enw HAVING COUNT(T2.id_llyfr) > 2
SELECT enw, elw_blynyddol_biliwn FROM gwasg WHERE swm_gwerthiant > 20000000
SELECT enw_awdur FROM awduron
SELECT "enw_awdur" FROM awduron
SELECT "enw_awdur", "manylion_eraill" FROM awduron
SELECT manylion_eraill FROM awduron WHERE enw_awdur = "Addison Denesik"
SELECT count(*) FROM dogfennau
SELECT awduron.enw_awdur FROM awduron JOIN dogfennau ON awduron.enw_awdur = dogfennau.enw_awdur WHERE dogfennau.id_dogfen = 4
SELECT awduron.enw_awdur FROM awduron JOIN dogfennau ON awduron.enw_awdur = dogfennau.enw_awdur WHERE dogfennau.enw_dogfen = "Teithio i Frasil"
SELECT enw_dogfen FROM dogfennau WHERE enw_awdur = 'Era Kerluke'
SELECT "enw_dogfen", "disgrifiad_dogfen" FROM "dogfennau"
SELECT T1.id_dogfen, T1.enw_dogfen FROM dogfennau AS T1 JOIN awduron AS T2 ON T1.enw_awdur = T2.enw_awdur WHERE T2.enw_awdur = "Bianka Cummings"
SELECT awduron.enw_awdur, dogfennau.manylion_eraill FROM dogfennau JOIN awduron ON dogfennau.enw_awdur = awduron.enw_awdur WHERE dogfennau.enw_dogfen = "Teithio i Tsieina"
SELECT enw_awdur, COUNT(id_dogfen) FROM awduron GROUP BY enw_awdur
SELECT awduron.enw_awdur FROM awduron INNER JOIN dogfennau ON awduron.enw_awdur = dogfennau.enw_awdur GROUP BY awduron.enw_awdur ORDER BY COUNT(dogfennau.id_dogfen) DESC LIMIT 1
SELECT "enw_awdur" FROM awduron GROUP BY "enw_awdur" HAVING COUNT(*) >= 2
SELECT enw_proses FROM prosesau_busnes
SELECT p.enw_proses, p.disgrifiad_proses FROM prosesau_busnes AS p WHERE p.id_proses = 9
SELECT enw_proses FROM prosesau_busnes WHERE id_proses_nesaf = 9
SELECT count(cod_canlyniad_proses) FROM canlyniadau_proses
SELECT "cod_canlyniad_proses", "disgrifiad_canlyniad_proses" FROM canlyniadau_proses
SELECT "disgrifiad_canlyniad_proses" FROM canlyniadau_proses WHERE "cod_canlyniad_proses" = "gweithio"
SELECT count(*) FROM statws_proses
SELECT cod_statws_proses, disgrifiad_statws_proses FROM statws_proses
SELECT "disgrifiad_statws_proses" FROM statws_proses WHERE "cod_statws_proses" = 'ct'
SELECT T1.manylion_staff FROM staff AS T1
SELECT id_staff, manylion_eraill FROM staff
SELECT manylion_eraill FROM staff WHERE id_staff = 100
SELECT count(cod_rol_staff) FROM rolau_staff_cyfeirio
SELECT cod_rol_staff, disgrifiad_rol_staff FROM rolau_staff_cyfeirio
SELECT disgrifiad_rol_staff FROM rolau_staff_cyfeirio WHERE cod_rol_staff = 'HR'
SELECT T1.enw_dogfen FROM dogfennau AS T1 JOIN prosesau_dogfennau AS T2 ON T1.id_dogfen = T2.id_dogfen
SELECT id_proses FROM prosesau_busnes WHERE id_proses_nesaf IS NOT NULL
SELECT id_dogfen FROM dogfennau WHERE id_dogfen NOT IN (SELECT id_dogfen FROM prosesau_dogfennau)
SELECT id_proses FROM prosesau_busnes WHERE id_proses_nesaf IS NULL
SELECT canlyniadau_proses.disgrifiad_canlyniad_proses, statws_proses.disgrifiad_statws_proses FROM canlyniadau_proses JOIN prosesau_dogfennau ON canlyniadau_proses.cod_canlyniad_proses = prosesau_dogfennau.cod_canlyniad_proses JOIN statws_proses ON prosesau_dogfennau.cod_statws_proses = statws_proses.cod_statws_proses WHERE prosesau_dogfennau.id_dogfen = 0
SELECT T1.enw_proses FROM prosesau_busnes AS T1 JOIN prosesau_dogfennau AS T2 ON T1.id_proses = T2.id_proses JOIN dogfennau AS T3 ON T2.id_dogfen = T3.id_dogfen WHERE T3.enw_dogfen = "Teithio i Frasil"
SELECT id_proses, COUNT(id_dogfen) FROM prosesau_busnes GROUP BY id_proses
SELECT DISTINCT T1.id_staff FROM staff AS T1 JOIN staff_mewn_prosesau AS T2 ON T1.id_staff = T2.id_staff WHERE T2.id_dogfen = 0 AND T2.id_proses = 9
SELECT COUNT(DISTINCT id_dogfen) FROM staff_mewn_prosesau
SELECT cod_rol_staff, COUNT(id_dogfen) FROM staff_mewn_prosesau GROUP BY cod_rol_staff
SELECT T1.disgrifiad_rol_staff FROM rolau_staff_cyfeirio AS T1 INNER JOIN staff_mewn_prosesau AS T2 ON T1.cod_rol_staff = T2.cod_rol_staff WHERE T2.id_staff = 3
SELECT count(*) FROM asiantaethau
SELECT count(*) FROM asiantaethau
SELECT id_asiantaeth, manylion_asiantaeth FROM asiantaethau
SELECT id_asiantaeth, manylion_asiantaeth FROM asiantaethau
SELECT count(*) FROM cleientiaid
SELECT count(id_cleient) FROM cleientiaid
SELECT id_cleient, manylion_cleient FROM cleientiaid
SELECT id_cleient, manylion_cleient FROM cleientiaid
SELECT id_asiantaeth, COUNT(id_cleient) FROM asiantaethau GROUP BY id_asiantaeth
SELECT COUNT(DISTINCT cleientiaid.id_cleient) FROM cleientiaid
SELECT manylion_asiantaeth FROM asiantaethau GROUP BY manylion_asiantaeth ORDER BY COUNT(id_cleient) DESC LIMIT 1
SELECT manylion_asiantaeth FROM asiantaethau GROUP BY manylion_asiantaeth ORDER BY COUNT(id_cleientiaid) DESC LIMIT 1
SELECT T1.manylion_asiantaeth FROM asiantaethau AS T1 INNER JOIN cleientiaid AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth GROUP BY T1.id_asiantaeth, T1.manylion_asiantaeth HAVING count(T2.id_cleient) >= 2
SELECT id_asiantaeth, manylion_asiantaeth FROM asiantaethau WHERE id_asiantaeth IN ( SELECT id_asiantaeth FROM cleientiaid GROUP BY id_asiantaeth HAVING COUNT(*) >= 2 )
SELECT a.manylion_asiantaeth FROM asiantaethau AS a JOIN cleientiaid AS c ON a.id_asiantaeth = c.id_asiantaeth WHERE c.manylion_cleient = 'Mac'
SELECT A.manylion_asiantaeth FROM asiantaethau AS A JOIN cleientiaid AS C ON A.id_asiantaeth = C.id_asiantaeth WHERE C.manylion_cleient = 'Mac'
SELECT cleientiaid.*, asiantaethau.manylion_asiantaeth FROM cleientiaid JOIN asiantaethau ON cleientiaid.id_asiantaeth = asiantaethau.id_asiantaeth
SELECT cleientiaid.manylion_cleient, asiantaethau.manylion_asiantaeth FROM cleientiaid INNER JOIN asiantaethau ON cleientiaid.id_asiantaeth = asiantaethau.id_asiantaeth
SELECT DISTINCT cod_sic FROM cleientiaid
SELECT count(distinct cleientiaid.id_cleient) FROM cleientiaid
SELECT id_cleient, manylion_cleient FROM cleientiaid WHERE cod_sic = "Gwael"
SELECT id_cleient, manylion_cleient FROM cleientiaid WHERE cod_sic = 'Gwael'
SELECT T1.id_asiantaeth, T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN cleientiaid AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth
SELECT id_asiantaeth, manylion_asiantaeth FROM asiantaethau WHERE id_asiantaeth IN (SELECT id_asiantaeth FROM cleientiaid)
SELECT id_asiantaeth FROM asiantaethau WHERE id_cleient IS NULL
SELECT id_asiantaeth FROM asiantaethau WHERE id_asiantaeth NOT IN (SELECT id_asiantaeth FROM cleientiaid)
SELECT count(*) FROM anfonebau
SELECT count(*) FROM anfonebau
SELECT anfonebau.id_anfoneb, anfonebau.statws_anfoneb, anfonebau.manylion_anfoneb FROM anfonebau JOIN cleientiaid ON anfonebau.id_cleient = cleientiaid.id_cleient
SELECT id_anfoneb, statws_anfoneb, manylion_anfoneb FROM anfonebau
SELECT cleientiaid.id_cleient, COUNT(anfonebau.id_anfoneb) FROM cleientiaid JOIN anfonebau ON cleientiaid.id_cleient = anfonebau.id_cleient GROUP BY cleientiaid.id_cleient
SELECT count(distinct anfonebau.id_anfoneb) FROM anfonebau WHERE anfonebau.id_cleient IN (SELECT id_cleient FROM cleientiaid)
SELECT c.id_cleient, c.manylion_cleient FROM cleientiaid c JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient ORDER BY COUNT(a.id_anfoneb) DESC LIMIT 1
SELECT T1.manylion_cleient FROM cleientiaid AS T1 INNER JOIN anfonebau AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.manylion_cleient ORDER BY COUNT(T2.id_anfoneb) DESC LIMIT 1
SELECT id_cleient FROM cleientiaid GROUP BY id_cleient HAVING count(id_anfoneb) >= 2
SELECT id_cleient FROM cleientiaid GROUP BY id_cleient HAVING count(id_anfoneb) > 2
SELECT statws_anfoneb, COUNT(*) FROM anfonebau GROUP BY statws_anfoneb
SELECT count(distinct id_anfoneb) FROM anfonebau
SELECT statws_anfoneb FROM anfonebau GROUP BY statws_anfoneb ORDER BY COUNT(*) DESC LIMIT 1
SELECT statws_anfoneb FROM anfonebau GROUP BY statws_anfoneb ORDER BY COUNT(*) DESC LIMIT 1
SELECT anfonebau.statws_anfoneb, anfonebau.manylion_anfoneb, cleientiaid.manylion_cleient, asiantaethau.manylion_asiantaeth FROM anfonebau JOIN cleientiaid ON anfonebau.id_cleient = cleientiaid.id_cleient JOIN asiantaethau ON cleientiaid.id_asiantaeth = asiantaethau.id_asiantaeth
SELECT anfonebau.statws_anfoneb, anfonebau.manylion_anfoneb, cleientiaid.id_cleient, cleientiaid.manylion_cleient, asiantaethau.id_asiantaeth, asiantaethau.manylion_asiantaeth FROM anfonebau JOIN cleientiaid ON anfonebau.id_cleient = cleientiaid.id_cleient JOIN asiantaethau ON cleientiaid.id_asiantaeth = asiantaethau.id_asiantaeth
SELECT "math_cyfarfod", "manylion_cyfarfod" FROM "cyfarfodydd"
SELECT math_cyfarfod, manylion_eraill FROM cyfarfodydd
SELECT "manylion_eraill" FROM "cyfarfodydd"
SELECT "canlyniad_cyfarfod", "pwrpas_cyfarfod" FROM "cyfarfodydd"
SELECT T.id_taliad, T.manylion_taliad FROM taliadau AS T JOIN anfonebau AS A ON T.id_anfoneb = A.id_anfoneb WHERE A.statws_anfoneb = 'Gweithio'
SELECT id_taliad, manylion_taliad FROM taliadau WHERE id_anfoneb IN (SELECT id_anfoneb FROM anfonebau WHERE statws_anfoneb = 'Gweithio')
SELECT id_anfoneb, statws_anfoneb FROM anfonebau WHERE id_taliad IS NULL
SELECT id_anfoneb, statws_anfoneb FROM anfonebau WHERE id_taliad IS NULL
SELECT count(*) FROM taliadau
SELECT count(*) FROM taliadau
SELECT taliadau."id_taliad", anfonebau."id_anfoneb", anfonebau.manylion_anfoneb FROM taliadau JOIN anfonebau ON taliadau."id_anfoneb" = anfonebau."id_anfoneb"
SELECT taliadau."id_taliad", anfonebau."id_anfoneb", taliadau."manylion_taliad" FROM taliadau JOIN anfonebau ON taliadau."id_anfoneb" = anfonebau."id_anfoneb"
SELECT T1.id_anfoneb FROM anfonebau AS T1 JOIN taliadau AS T2 ON T1.id_anfoneb = T2.id_anfoneb
SELECT Taliadau.id_anfoneb, Anfonebau.statws_anfoneb FROM Taliadau JOIN Anfonebau ON Taliadau.id_anfoneb = Anfonebau.id_anfoneb
SELECT id_anfoneb, COUNT(id_taliad) FROM anfonebau JOIN taliadau ON anfonebau.id_anfoneb = taliadau.id_anfoneb GROUP BY id_anfoneb
SELECT COUNT(taliadau.id_taliad) FROM taliadau JOIN anfonebau ON taliadau.id_anfoneb = anfonebau.id_anfoneb
SELECT T1.id_anfoneb, T1.statws_anfoneb, T1.manylion_anfoneb FROM anfonebau AS T1 JOIN taliadau AS T2 ON T1.id_anfoneb = T2.id_anfoneb GROUP BY T1.id_anfoneb ORDER BY COUNT(T2.id_anfoneb) DESC LIMIT 1
SELECT T1.id_anfoneb, T1.statws_anfoneb, T1.manylion_anfoneb FROM anfonebau AS T1 JOIN taliadau AS T2 ON T1.id_anfoneb = T2.id_anfoneb GROUP BY T1.id_anfoneb ORDER BY COUNT(T2.id_anfoneb) DESC LIMIT 1
SELECT COUNT(DISTINCT staff.id_staff) FROM staff LIMIT 1
SELECT count(*) FROM staff
SELECT id_asiantaeth, COUNT(id_staff) FROM asiantaethau JOIN staff ON asiantaethau.id_asiantaeth = staff.id_asiantaeth GROUP BY id_asiantaeth
SELECT id_asiantaeth, COUNT(id_staff) FROM staff GROUP BY id_asiantaeth
SELECT manylion_asiantaeth FROM asiantaethau GROUP BY manylion_asiantaeth ORDER BY COUNT(id_staff) DESC LIMIT 1
SELECT manylion_asiantaeth FROM asiantaethau GROUP BY manylion_asiantaeth ORDER BY COUNT(*) DESC LIMIT 1
SELECT canlyniad_cyfarfod, COUNT(*) FROM cyfarfodydd GROUP BY canlyniad_cyfarfod
SELECT count(cyfarfodydd.id_cyfarfod) FROM cyfarfodydd GROUP BY cyfarfodydd.canlyniad_cyfarfod
SELECT id_cleient, COUNT(id_cyfarfod) FROM cleientiaid GROUP BY id_cleient
SELECT count(*) FROM cyfarfodydd WHERE id_cleient IS NOT NULL
SELECT cod_sic, COUNT(id_cyfarfod) FROM cleientiaid GROUP BY cod_sic
SELECT count(*) FROM cyfarfodydd WHERE math_cyfarfod != 'NULL'
SELECT id_cyfarfod, canlyniad_cyfarfod, math_cyfarfod, manylion_cleientiaid FROM cyfarfodydd
SELECT cyfarfodydd.id_cyfarfod, cyfarfodydd.canlyniad_cyfarfod, cyfarfodydd.math_cyfarfod, cleientiaid.manylion_cleientiaid FROM cyfarfodydd JOIN cleientiaid ON cyfarfodydd.id_cleient = cleientiaid.id_cleient
SELECT id_cyfarfod, COUNT(id_staff) FROM staff_mewn_cyfarfodydd GROUP BY id_cyfarfod
SELECT id_cyfarfod, COUNT(id_staff) AS nifer_staff FROM staff_mewn_cyfarfodydd GROUP BY id_cyfarfod
SELECT s.manylion_staff, COUNT(c.id_cyfarfod) AS nifer_cyfarfodydd FROM staff AS s JOIN staff_mewn_cyfarfodydd AS smc ON s.id_staff = smc.id_staff JOIN cyfarfodydd AS c ON smc.id_cyfarfod = c.id_cyfarfod GROUP BY s.manylion_staff ORDER BY nifer_cyfarfodydd ASC LIMIT 1
SELECT s.manylion_staff FROM staff AS s JOIN staff_mewn_cyfarfodydd AS smc ON s.id_staff = smc.id_staff JOIN cyfarfodydd AS c ON smc.id_cyfarfod = c.id_cyfarfod GROUP BY s.id_staff ORDER BY COUNT(c.id_cyfarfod) DESC LIMIT 1
SELECT COUNT(DISTINCT staff_mewn_cyfarfodydd.id_staff) FROM staff_mewn_cyfarfodydd JOIN staff ON staff_mewn_cyfarfodydd.id_staff = staff.id_staff
SELECT count(DISTINCT staff.id_staff) FROM staff INNER JOIN staff_mewn_cyfarfodydd ON staff.id_staff = staff_mewn_cyfarfodydd.id_staff
SELECT count(DISTINCT T1.id_staff) FROM staff AS T1 WHERE T1.id_staff NOT IN (SELECT id_staff FROM staff_mewn_cyfarfodydd)
SELECT count(DISTINCT staff.id_staff) FROM staff INNER JOIN staff_mewn_cyfarfodydd ON staff.id_staff = staff_mewn_cyfarfodydd.id_staff
SELECT T1.id_cleient, T1.manylion_cleient FROM cleientiaid AS T1 JOIN cyfarfodydd AS T2 ON T1.id_cleient = T2.id_cleient JOIN anfonebau AS T3 ON T1.id_cleient = T3.id_cleient
SELECT id_cleient, manylion_cleient FROM cleientiaid WHERE id_cleient IN (SELECT id_cleient FROM cyfarfodydd UNION SELECT id_cleient FROM anfonebau)
SELECT T1.id_staff, T1.manylion_staff FROM staff AS T1 INNER JOIN staff_mewn_cyfarfodydd AS T2 ON T1.id_staff = T2.id_staff INNER JOIN cyfarfodydd AS T3 ON T2.id_cyfarfod = T3.id_cyfarfod WHERE T1.manylion_staff LIKE '%s%' GROUP BY T1.id_staff HAVING COUNT(T2.id_cyfarfod) >= 1
SELECT T1.id_staff, T1.manylion_staff FROM staff AS T1 INNER JOIN staff_mewn_cyfarfodydd AS T2 ON T1.id_staff = T2.id_staff INNER JOIN cyfarfodydd AS T3 ON T2.id_cyfarfod = T3.id_cyfarfod
SELECT T1.id_cleient, T1.cod_sic, T1.id_asiantaeth FROM cleientiaid AS T1 JOIN cyfarfodydd AS T2 ON T1.id_cleient = T2.id_cleient WHERE T2.canlyniad_cyfarfod = '1' AND T1.id_cleient IN (SELECT id_cleient FROM cleientiaid INNER JOIN anfonebau ON cleientiaid.id_cleient = anfonebau.id_cleient)
SELECT c.id_cleient, c.cod_sic, a.id_asiantaeth FROM cleientiaid AS c JOIN cyfarfodydd AS cy ON c.id_cleient = cy.id_cleient WHERE cy.canlyniad_cyfarfod = '1' AND c.id_cleient IN (SELECT id_cleient FROM anfonebau)
SELECT T1.dyddiad_ac_amser_dechrau, T1.dyddiad_ac_amser_gorffen, T2.manylion_cleient, T3.manylion_staff FROM cyfarfodydd AS T1 INNER JOIN cleientiaid AS T2 ON T1.id_cleient = T2.id_cleient INNER JOIN staff AS T3 ON T1.id_cyfarfod = T3.id_staff
SELECT cyfarfodydd.dyddiad_ac_amser_dechrau, cyfarfodydd.dyddiad_ac_amser_gorffen, cleientiaid.manylion_cleient, staff.manylion_staff FROM cyfarfodydd JOIN cleientiaid ON cyfarfodydd.id_cleient = cleientiaid.id_cleient JOIN staff ON cyfarfodydd.id_cyfarfod = staff.id_asiantaeth ORDER BY cyfarfodydd.dyddiad_ac_amser_dechrau
