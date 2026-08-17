SELECT COUNT(*) FROM clwb
SELECT COUNT(*) FROM clwb
SELECT c.enw FROM clwb c ORDER BY c.enillion DESC
SELECT enw FROM clwb ORDER BY enw
SELECT c.enw AS Rheolwyr, c.capten AS Capteiniaid FROM clwb c
SELECT c.rheolwr, c.capten FROM clwb c
SELECT enw FROM clwb WHERE gwneuthurwr != 'Nike'
SELECT enw FROM clwb WHERE gwneuthurwr != 'Nike'
SELECT enw FROM chwaraewr ORDER BY nifer_buddugoliaethau DESC
SELECT c.enw, ch.nifer_buddugoliaethau FROM chwaraewr ch JOIN clwb c ON ch.id_clwb = c.id_clwb ORDER BY ch.nifer_buddugoliaethu DESC
SELECT c.enw FROM chwaraewr c ORDER BY c.enillion DESC LIMIT 1
SELECT c.enw FROM chwaraewr c ORDER BY c.enillion DESC LIMIT 1
SELECT DISTINCT gwlad FROM chwaraewr WHERE enillion > 1200000
SELECT DISTINCT c.gwlad FROM chwaraewr c WHERE c.enillion > 1200000
SELECT gwlad FROM chwaraewr WHERE nifer_buddugoliaeth > 2 ORDER BY enillion DESC LIMIT 1
SELECT gwlad FROM chwaraewr WHERE nifer_buddugoliaeth > 2 ORDER BY enillion DESC LIMIT 1
SELECT c.enw AS enw_chwaraewr, cl.enw AS enw_clwb FROM chwaraewr c JOIN clwb cl ON c.id_clwb = cl.id_clwb
SELECT c.enw AS enw_chwaraewr, cl.enw AS enw_clwb FROM chwaraewr c JOIN clwb cl ON c.id_clwb = cl.id_clwb
SELECT DISTINCT c.enw FROM clwb c JOIN chwaraewr ch ON c.id_clwb = ch.id_clwb WHERE ch.nifer_buddugoliaethu > 2
SELECT c.enw FROM clwb c JOIN chwaraewr ch ON c.id_clwb = ch.id_clwb WHERE ch.enillion > ch.nifer_buddugoliaethau * 2
SELECT c.enw FROM chwaraewr c JOIN clwb cl ON c.id_clwb = cl.id_clwb WHERE cl.rheolwr = 'Sam Allardyce'
SELECT c.enw FROM chwaraewr c JOIN clwb cl ON c.id_clwb = cl.id_clwb WHERE cl.rheolwr = 'Sam Allardyce'
SELECT c.enw FROM clwb c JOIN chwaraewr ch ON c.id_clwb = ch.id_clwb GROUP BY c.id_clwb ORDER BY AVG(ch.enillion) DESC
SELECT c.enw FROM clwb c JOIN chwaraewr ch ON c.id_clwb = ch.id_clwb GROUP BY c.id_clwb ORDER BY AVG(ch.enillion) DESC
SELECT gwneuthurwr, COUNT(DISTINCT id_clwb) AS nifer_clybiau FROM clwb GROUP BY gwneuthurwr
SELECT gwneuthurwr, COUNT(*) AS nifer_clwb FROM chwaraewr GROUP BY gwneuthurwr
SELECT gwneuthurwr FROM clwb GROUP BY gwneuthurwr ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.gwneuthurwr FROM clwb c GROUP BY c.gwneuthurwr ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT gwneuthurwr FROM chwaraewr GROUP BY gwneuthurwr HAVING COUNT(DISTINCT id_clwb) > 1
SELECT DISTINCT c.gwneuthurwr FROM clwb c JOIN chwaraewr ch ON c.id_clwb = ch.id_clwb GROUP BY c.gwneuthurwr HAVING COUNT(*) > 1
SELECT DISTINCT gwlad FROM chwaraewr GROUP BY gwlad HAVING COUNT(*) > 1
SELECT DISTINCT c.gwlad FROM chwaraewr c GROUP BY c.gwlad HAVING COUNT(*) > 1
SELECT enw FROM clwb WHERE id_clwb NOT IN (SELECT DISTINCT id_clwb FROM chwaraewr)
SELECT enw FROM clwb WHERE id_clwb NOT IN (SELECT id_clwb FROM chwaraewr)
SELECT gwlad FROM chwaraewr WHERE enillion > 1400000 OR enillion < 1100000
SELECT DISTINCT gwlad FROM chwaraewr WHERE enillion > 1400000 AND enillion < 1100000
SELECT COUNT(DISTINCT gwlad) FROM chwaraewr
SELECT COUNT(DISTINCT gwlad) FROM chwaraewr
SELECT enillion FROM chwaraewr WHERE gwlad IN ('Awstralia', 'Zimbabwe')
SELECT SUM(chwaraewr.enillion) FROM chwaraewr WHERE chwaraewr.gwlad IN ('Awstralia', 'Zimbabwe')
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cyntaf_cwsmer, cwsmeriaid.cyfenw_cwsmer FROM cwsmeriaid JOIN archebion ON cwsmeriaid.id_cwsmer = archebion.id_cwsmer JOIN eitemau_archeb ON archebion.id_archeb = eitemau_archeb.id_archeb GROUP BY cwsmeriaid.id_cwsmer HAVING COUNT(archebion.id_archeb) > 2 AND COUNT(eitemau_archeb.id_eitem_archeb) >= 3
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cyntaf_cwsmer, cwsmeriaid.cyfenw_cwsmer FROM cwsmeriaid JOIN archebion ON cwsmeriaid.id_cwsmer = archebion.id_cwsmer JOIN eitemau_archeb ON archebion.id_archeb = eitemau_archeb.id_archeb GROUP BY cwsmeriaid.id_cwsmer HAVING COUNT(eitemau_archeb.id_eitem_archeb) >= 3 AND COUNT(DISTINCT archebion.id_archeb) > 1
SELECT a.id_archeb, a.cod_statws_archeb, COUNT(e.id_eitem_archeb) AS nifer_cynhyrchion FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb GROUP BY a.id_archeb, a.cod_statws_archeb
SELECT a.id_archeb, a.cod_statws_archeb, COUNT(e.id_eitem_archeb) AS nifer_cynhyrchion FROM archebion a LEFT JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb GROUP BY a.id_archeb, a.cod_statws_archeb
SELECT DISTINCT a.dyddiad_gosod_archeb FROM archebion a JOIN eitemau_archeb ea ON a.id_archeb = ea.id_archeb GROUP BY a.id_archeb HAVING COUNT(ea.id_eitem_archeb) > 1 ORDER BY a.dyddiad_gosod_archeb ASC
SELECT DISTINCT dyddiad_gosod_archeb FROM archebion WHERE id_archeb IN (SELECT id_archeb FROM eitemau_archeb GROUP BY id_archeb HAVING COUNT(*) > 1) ORDER BY dyddiad_gosod_archeb ASC
SELECT enw_cyntaf_cwsmer, llythyren_ganol_cwsmer, cyfenw_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT DISTINCT id_cwsmer FROM archebion)
SELECT enw_cyntaf_cwsmer, cyfenw_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT DISTINCT id_cwsmer FROM archebion)
SELECT id_cynnyrch, enw_cynnyrch, pris_cynnyrch, lliw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT DISTINCT id_cynnyrch FROM eitemau_archeb GROUP BY id_cynnyrch HAVING COUNT(*) >= 2)
SELECT DISTINCT c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch, c.lliw_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb GROUP BY c.id_cynnyrch HAVING COUNT(DISTINCT a.id_archeb) < 2
SELECT a.id_archeb, a.dyddiad_gosod_archeb FROM archebion a JOIN eitemau_archeb ea ON a.id_archeb = ea.id_archeb GROUP BY a.id_archeb HAVING COUNT(*) >= 2
SELECT a.id_archeb, a.dyddiad_gosod_archeb FROM archebion a WHERE a.id_archeb IN ( SELECT id_archeb FROM eitemau_archeb GROUP BY id_archeb HAVING COUNT(*) >= 2 )
SELECT c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb GROUP BY c.id_cynnyrch ORDER BY COUNT(*) DESC LIMIT 1
SELECT id_cynnyrch, enw_cynnyrch, pris_cynnyrch FROM ( SELECT c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch, COUNT(e.id_eitem_archeb) AS cyfanswm FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch GROUP BY c.id_cynnyrch ORDER BY cyfanswm DESC ) LIMIT 10
SELECT a.id_archeb, SUM(c.pris_cynnyrch * eia.cant) AS swm FROM archebion a JOIN eitemau_archeb eia ON a.id_archeb = eia.id_archeb JOIN cynhyrchion c ON eia.id_cynnyrch = c.id_cynnyrch GROUP BY a.id_archeb ORDER BY swm ASC LIMIT 1
SELECT a.id_archeb, SUM(ei.pris_cynnyrch * ei.maint_cynnyrch) AS cyfanswm_gost FROM archebion a JOIN eitemau_archeb ei ON a.id_archeb = ei.id_archeb GROUP BY a.id_archeb ORDER BY cyfanswm_gost ASC LIMIT 1
SELECT cod_dull_talu FROM dulliau_talu_cwsmer GROUP BY cod_dull_talu ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_dull_talu FROM dulliau_talu_cwsmer GROUP BY cod_dull_talu ORDER BY COUNT(*) DESC LIMIT 1
SELECT cwsmeriaid.cod_rhyw, COUNT(DISTINCT eitemau_llwyth.id_eitem_archeb) AS nifer_cynhyrchion FROM cwsmeriaid JOIN archebion ON cwsmeriaid.id_cwsmer = archebion.id_cwsmer JOIN llwythi ON archebion.id_archeb = llwythi.id_archeb JOIN eitemau_llwyth ON llwythi.id_llwyth = eitemau_llwyth.id_llwyth JOIN eitemau_archeb ON eitemau_llwyth.id_eitem_archeb = eitemau_archeb.id_eitem_archeb GROUP BY cwsmeriaid.cod_rhyw
SELECT COUNT(DISTINCT c.id_cynnyrch) FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN cwsmeriaid cw ON a.id_cwsmer = cw.id_cwsmer GROUP BY cw.cod_rhyw
SELECT cod_rhyw, COUNT(*) AS n_archebion FROM archebion JOIN cwsmeriaid ON archebion.id_cwsmer = cwsmeriaid.id_cwsmer GROUP BY cod_rhyw
SELECT cod_rhyw, COUNT(*) AS n_archebion_gosod FROM archebion WHERE cod_statws_archeb = 'gosod' GROUP BY cod_rhyw
SELECT enw_cyntaf_cwsmer, llythyren_ganol_cwsmer, cyfenw_cwsmer, cod_dull_talu FROM cwsmeriaid JOIN dulliau_talu_cwsmer ON cwsmeriaid.id_cwsmer = dulliau_talu_cwsmer.id_cwsmer
SELECT enw_cyntaf_cwsmer, llythyren_ganol_cwsmer, cyfenw_cwsmer, cod_dull_talu FROM cwsmeriaid JOIN dulliau_talu_cwsmer ON cwsmeriaid.id_cwsmer = dulliau_talu_cwsmer.id_cwsmer
SELECT DISTINCT a.cod_statws_anfoneb, a.dyddiad_anfoneb, l.dyddiad_llwyth FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb
SELECT a.cod_statws_anfoneb, a.dyddiad_anfoneb, l.dyddiad_llwyth FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb
SELECT DISTINCT c.enw_cynnyrch, l.dyddiad_llwyth FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN llwythi l ON a.id_archeb = l.id_archeb
SELECT DISTINCT c.enw_cynnyrch, l.dyddiad_llwyth FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN llwythi l ON a.id_archeb = l.id_archeb WHERE l.dyddiad_llwyth IS NOT NULL
SELECT DISTINCT e.cod_statws_eitem_archeb, l.rhif_olrhain_llwyth FROM eitemau_llwyth el JOIN eitemau_archeb ea ON el.id_eitem_archeb = ea.id_eitem_archeb JOIN llwythi l ON el.id_llwyth = l.id_llwyth
SELECT DISTINCT e.cod_statws_eitem_archeb, l.rhif_olrhain_llwyth FROM eitemau_llwyth el JOIN eitemau_archeb ea ON el.id_eitem_archeb = ea.id_eitem_archeb JOIN llwythi l ON el.id_llwyth = l.id_llwyth WHERE ea.cod_statws_eitem_archeb = 'archeb' AND l.rhif_olrhain_llwyth IS NOT NULL
SELECT DISTINCT c.enw_cynnyrch, c.lliw_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN eitemau_llwyth ell ON ea.id_eitem_archeb = ell.id_eitem_archeb WHERE ell.id_llwyth IN (SELECT id_llwyth FROM llwythi)
SELECT DISTINCT c.enw_cynnyrch, c.lliw_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN eitemau_llwyth ell ON ea.id_eitem_archeb = ell.id_eitem_archeb
SELECT DISTINCT c.enw_cynnyrch, c.pris_cynnyrch, c.disgrifiad_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN cwsmeriaid cw ON a.id_cwsmer = cw.id_cwsmer WHERE cw.cod_rhyw = 'Benyw'
SELECT DISTINCT c.enw_cynnyrch, c.pris_cynnyrch, c.disgrifiad_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN cwsmeriaid cw ON a.id_cwsmer = cw.id_cwsmer WHERE cw.cod_rhyw = 'Benyw'
SELECT DISTINCT a.cod_statws_anfoneb FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb JOIN archebion ar ON l.id_archeb = ar.id_archeb WHERE ar.cod_statws_archeb = 'clawr'
SELECT DISTINCT a.cod_statws_anfoneb FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb JOIN archebion ar ON l.id_archeb = ar.id_archeb WHERE ar.cod_statws_archeb = 'clawr'
SELECT a.id_archeb, a.dyddiad_gosod_archeb, SUM(e.pris_cynnyrch) AS cyfanswm_gost FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb GROUP BY a.id_archeb, a.dyddiad_gosod_archeb
SELECT a.id_archeb, a.dyddiad_gosod_archeb, SUM(e.pris_cynnyrch) AS cyfanswm FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch GROUP BY a.id_archeb, a.dyddiad_gosod_archeb
SELECT COUNT(*) FROM cwsmeriaid WHERE id_cwsmer IN (SELECT id_cwsmer FROM archebion)
SELECT COUNT(DISTINCT cwsmeriaid.id_cwsmer) FROM cwsmeriaid JOIN archebion ON cwsmeriaid.id_cwsmer = archebion.id_cwsmer
SELECT COUNT(*) FROM eitemau_archeb
SELECT COUNT(DISTINCT cod_statws_eitem_archeb) FROM eitemau_archeb
SELECT COUNT(DISTINCT cod_dull_talu) FROM dulliau_talu_cwsmer
SELECT COUNT(DISTINCT cod_dull_talu) FROM dulliau_talu_cwsmer
SELECT enw_mewngofnodi, cyfrinair_mewngofnodi FROM cwsmeriaid WHERE rhif_ffon LIKE '+12%'
SELECT enw_cyntaf_cwsmer, cyfrinair_mewngofnodi FROM cwsmeriaid WHERE rhif_ffon LIKE '+12%'
SELECT enw_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE '%Dell%'
SELECT enw_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE '%Dell%'
SELECT pris_cynnyrch, maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion)
SELECT pris_cynnyrch, maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion)
SELECT COUNT(DISTINCT c.id_cynnyrch) FROM cynhyrchion c WHERE NOT EXISTS (SELECT 1 FROM eitemau_archeb ea WHERE ea.id_cynnyrch = c.id_cynnyrch)
SELECT COUNT(*) FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT DISTINCT id_cynnyrch FROM eitemau_archeb)
SELECT COUNT(*) FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT DISTINCT id_cwsmer FROM dulliau_talu_cwsmer)
SELECT COUNT(*) FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT DISTINCT id_cwsmer FROM dulliau_talu_cwsmer)
SELECT DISTINCT cod_statws_archeb, dyddiad_gosod_archeb FROM archebion
SELECT cod_statws_archeb, dyddiad_gosod_archeb FROM archebion
SELECT cyfeiriad_e_bost, tref_dinas, sir FROM cwsmeriaid WHERE gwlad = 'UDA'
SELECT cyfeiriad_e_bost, tref_dinas, sir FROM cwsmeriaid WHERE gwlad = 'Unol Daleithiau'
SELECT cwsmeriaid.enw_cyntaf_cwsmer, cynhyrchion.enw_cynnyrch FROM cwsmeriaid, cynhyrchion
SELECT cwsmer.enw_cyntaf_cwsmer, cynhyrchion.enw_cynnyrch FROM cwsmeriaid cwsmer JOIN archebion archeb ON cwsmer.id_cwsmer = archeb.id_cwsmer JOIN eitemau_archeb eitem ON archeb.id_archeb = eitem.id_archeb JOIN cynhyrchion cynhyrchion ON eitem.id_cynnyrch = cynhyrchion.id_cynnyrch WHERE cwsmer.cod_rhyw = 'B' ORDER BY cwsmer.enw_cyntaf_cwsmer, cynhyrchion.enw_cynnyrch
SELECT COUNT(*) FROM eitemau_llwyth
SELECT COUNT(*) FROM eitemau_llwyth
SELECT AVG(pris_cynnyrch) FROM cynhyrchion
SELECT AVG(pris_cynnyrch) FROM cynhyrchion
SELECT AVG(e.c pris_cynnyrch) FROM eitemau_archeb e JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch WHERE e.cod_statws_eitem_archeb = 'archebwyd'
SELECT AVG(e.l.pris_cynnyrch) FROM eitemau_llwyth e JOIN eitemau_archeb ea ON e.id_llwyth = ea.id_llwyth JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch
SELECT cyfeiriad_e_bost, tref_dinas, sir FROM cwsmeriaid GROUP BY cod_rhyw HAVING COUNT(*) = (SELECT MIN(cnt) FROM (SELECT COUNT(*) AS cnt FROM cwsmeriaid GROUP BY cod_rhyw))
SELECT cyfeiriad_e_bost, tref_dinas, sir FROM cwsmeriaid WHERE cod_rhyw = (SELECT cod_rhyw FROM cwsmeriaid GROUP BY cod_rhyw HAVING COUNT(*) = MIN(COUNT(*)))
SELECT DISTINCT a.dyddiad_gosod_archeb FROM archebion a JOIN cwsmeriaid c ON a.id_cwsmer = c.id_cwsmer JOIN dulliau_talu_cwsmer dt ON c.id_cwsmer = dt.id_cwsmer GROUP BY a.id_archeb HAVING COUNT(dt.cod_dull_talu) >= 2
SELECT DISTINCT a.dyddiad_gosod_archeb FROM archebion a JOIN cwsmeriaid c ON a.id_cwsmer = c.id_cwsmer JOIN dulliau_talu_cwsmer dt ON c.id_cwsmer = dt.id_cwsmer GROUP BY a.id_archeb HAVING COUNT(dt.cod_dull_talu) >= 2
SELECT cod_statws_archeb FROM archebion GROUP BY cod_statws_archeb ORDER BY COUNT(*) ASC LIMIT 1
SELECT cod_statws_archeb, COUNT(*) AS cyfrif FROM archebion GROUP BY cod_statws_archeb ORDER BY cyfrif DESC LIMIT 1
SELECT id_cynnyrch, disgrifiad_cynnyrch FROM cynhyrchion WHERE id_cynnyrch IN (SELECT DISTINCT id_cynnyrch FROM eitemau_archeb WHERE id_eitem_archeb IN (SELECT id_eitem_archeb FROM eitemau_llwyth WHERE id_llwyth IN (SELECT id_llwyth FROM llwythi))) GROUP BY id_cynnyrch HAVING COUNT(*) > 3
SELECT id_cynnyrch, disgrifiad_cynnyrch FROM cynhyrchion WHERE id_cynnyrch IN (SELECT DISTINCT id_cynnyrch FROM eitemau_archeb JOIN llwythi ON eitemau_archeb.id_eitem_archeb = llwythi.id_llwyth WHERE llwythi.rhif_anfoneb IN (SELECT rhif_anfoneb FROM anfonebau) GROUP BY id_cynnyrch HAVING COUNT(*) > 3)
SELECT DISTINCT l.dyddiad_llwyth, a.rhif_anfoneb FROM llwythi l JOIN anfonebau a ON l.rhif_anfoneb = a.rhif_anfoneb GROUP BY l.rhif_anfoneb HAVING COUNT(*) >= 2
SELECT DISTINCT a.dyddiad_anfoneb, a.rhif_anfoneb FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb GROUP BY a.rhif_anfoneb HAVING COUNT(*) >= 2
SELECT rhif_olrhain_llwyth, dyddiad_llwyth FROM llwythi
SELECT rhif_olrhain_llwyth, dyddiad_llwyth FROM llwythi
SELECT llawr_cynnyrch.lliw_cynnyrch, llawr_cynnyrch.disgrifiad_cynnyrch, llawr_cynnyrch.maint_cynnyrch FROM cynhyrchion JOIN ( SELECT MAX(pris_cynnyrch) AS max_pris FROM cynhyrchion ) AS max_pris_table ON cynhyrchion.pris_cynnyrch < max_pris_table.max_pris WHERE cynhyrchion.pris_cynnyrch < (SELECT MAX(pris_cynnyrch) FROM cynhyrchion)
SELECT DISTINCT lliw_cynnyrch, disgrifiad_cynnyrch, maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch < (SELECT MAX(pris_cynnyrch) FROM cynhyrchion)
SELECT enw FROM cyfarwyddwr WHERE oedran > (SELECT AVG(oedran) FROM cyfarwyddwr)
SELECT c.enw FROM cyfarwyddwr c ORDER BY c.oedran DESC LIMIT 1
SELECT COUNT(*) FROM sianel WHERE LOWER(rhyngrwyd) LIKE '%bbc%'
SELECT COUNT(DISTINCT sianel_ddaearol_ddigidol) FROM sianel WHERE sianel_ddaearol_ddigidol IS NOT NULL
SELECT teitl, blwyddyn_dechrau FROM rhaglen ORDER BY blwyddyn_dechrau DESC
SELECT c.enw FROM cyfarwyddwr c JOIN rhaglen r ON c.id_cyfarwyddwr = r.id_cyfarwyddwr GROUP BY c.id_cyfarwyddwr ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.enw, c.oedran FROM cyfarwyddwr c JOIN ( SELECT id_cyfarwyddwr, COUNT(*) AS nifer_raglenni FROM rhaglen GROUP BY id_cyfarwyddwr ORDER BY nifer_raglenni DESC LIMIT 1 ) AS top_programs ON c.id_cyfarwyddwr = top_programs.id_cyfarwyddwr
SELECT teitl FROM rhaglen ORDER BY blwyddyn_dechrau DESC LIMIT 1
SELECT s.enw, s.rhyngrwyd FROM sianel s WHERE s.id_sianel IN ( SELECT id_sianel FROM rhaglen GROUP BY id_sianel HAVING COUNT(*) > 1 )
SELECT s.enw, COUNT(r.id_rhaglen) AS nifer_rhaglenni FROM sianel s LEFT JOIN rhaglen r ON s.id_sianel = r.id_sianel GROUP BY s.id_sianel, s.enw
SELECT COUNT(*) FROM sianel WHERE id_sianel NOT IN (SELECT DISTINCT id_sianel FROM rhaglen)
SELECT c.enw FROM cyfarwyddwr c JOIN rhaglen r ON c.id_cyfarwyddwr = r.id_cyfarwyddwr WHERE r.teitl = 'Dracula'
SELECT s.enw, s.rhyngrwyd FROM sianel s JOIN ( SELECT id_sianel, COUNT(*) AS cyfarwyddwyr FROM cyfarwyddwr c JOIN gweinyddiaeth_cyfarwyddwr gc ON c.id_cyfarwyddwr = gc.id_cyfarwyddwr GROUP BY id_sianel ORDER BY cyfarwyddwyr DESC LIMIT 1 ) AS top_cyfarwyddwr ON s.id_sianel = top_cyfarwyddwr.id_sianel
SELECT enw FROM cyfarwyddwr WHERE oedran BETWEEN 30 AND 60
SELECT DISTINCT s.enw FROM sianel s JOIN cyfarwyddwr c ON s.id_sianel = c.id_cyfarwyddwr WHERE (c.oedran < 40 OR c.oedran > 60)
SELECT id_sianel, enw FROM sianel WHERE id_sianel NOT IN (SELECT id_cyfarwyddwr FROM cyfarwyddwr WHERE enw = 'Hank Baskett')
SELECT COUNT(*) FROM radio
SELECT trosglwyddydd, erp_kw FROM radio ORDER BY CAST(erp_kw AS REAL) DESC
SELECT enw_sioe_deledu, dyddiad_darlledu_gwreiddiol FROM sioe_deledu
SELECT enw_gorsaf FROM sianel_dinas WHERE cysylltiad != 'ABC'
SELECT DISTINCT r.trosglwyddydd FROM radio r WHERE r.erp_kw > 150 OR r.erp_kw < 30
SELECT trosglwyddydd FROM radio ORDER BY CAST(erp_kw AS REAL) DESC LIMIT 1
SELECT AVG(CAST(erp_kw AS REAL)) FROM radio
SELECT cysylltiad, COUNT(*) FROM sianel_dinas GROUP BY cysylltiad
SELECT cysylltiad FROM sianel_dinas GROUP BY cysylltiad ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT cysylltiad FROM sianel_dinas WHERE id IN (SELECT DISTINCT id_sianel_dinas FROM radio_sianel_dinas GROUP BY id_sianel_dinas HAVING COUNT(*) > 3)
SELECT dinas, enw_gorsaf FROM sianel_dinas ORDER BY enw_gorsaf DESC
SELECT r.trosglwyddydd, sd.dinas FROM radio r JOIN radio_sianel_dinas rsd ON r.id_radio = rsd.id_radio JOIN sianel_dinas sd ON rsd.id_sianel_dinas = sd.id
SELECT r.trosglwyddydd, sd.enw_gorsaf FROM radio r JOIN radio_sianel_dinas rsd ON r.id_radio = rsd.id_radio JOIN sianel_dinas sd ON rsd.id_sianel_dinas = sd.id ORDER BY r.erp_kw DESC
SELECT r.trosglwyddydd, COUNT(rs.id_sianel_dinas) AS nifer_sianeli FROM radio r JOIN radio_sianel_dinas rs ON r.id_radio = rs.id_radio GROUP BY r.trosglwyddydd
SELECT DISTINCT r.trosglwyddydd FROM radio r LEFT JOIN radio_sianel_dinas rsd ON r.id_radio = rsd.id_radio WHERE rsd.id_radio IS NULL
SELECT c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE c.cyflymder_brig = ( SELECT MAX(c2.cyflymder_brig) FROM cerbyd c2 WHERE c2.pwer > 6000 ) AND c.pwer > 6000
SELECT model FROM cerbyd WHERE pwer > 6000 ORDER BY cyflymder_brig DESC LIMIT 1
SELECT gyrrwr.enw FROM gyrrwr WHERE gyrrwr.dinasyddiaeth = 'Yr Unol Daleithiau'
SELECT gyrrwr.enw FROM gyrrwr WHERE gyrrwr.dinasyddiaeth = 'Yr Unol Daleithiau'
SELECT gyrrwr.id_gyrrwr, COUNT(*) AS cyfanswm FROM gyrrwr_cerbyd JOIN gyrrwr ON gyrrwr_cerbyd.id_gyrrwr = gyrrwr.id_gyrrwr GROUP BY gyrrwr.id_gyrrwr ORDER BY cyfanswm DESC LIMIT 1
SELECT gyrrwr.id_gyrrwr, COUNT(*) AS nifer_cerbydau FROM gyrrwr_cerbyd JOIN gyrrwr ON gyrrwr_cerbyd.id_gyrrwr = gyrrwr.id_gyrrwr GROUP BY gyrrwr.id_gyrrwr ORDER BY nifer_cerbydau DESC LIMIT 1
SELECT MAX(pwer) AS pŵer_mwyaf, AVG(pwer) AS pŵer_cyfartalog FROM cerbyd WHERE adeiladwr = 'Zhuzhou'
SELECT MAX(pwer) AS pŵer_mwyaf, AVG(pwer) AS pŵer_cyfartalog FROM cerbyd WHERE adeiladwr = 'Zhuzhou'
SELECT c.id_cerbyd FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd GROUP BY c.id_cerbyd ORDER BY COUNT(*) ASC LIMIT 1
SELECT c.* FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr GROUP BY c.id_cerbyd ORDER BY COUNT(*) ASC LIMIT 1
SELECT cyflymder_brig, pwer FROM cerbyd WHERE blwyddyn_adeiladu = '1996'
SELECT cyflymder_brig, pwer FROM cerbyd WHERE blwyddyn_adeiladu = '1996'
SELECT blwyddyn_adeiladu, model, adeiladwr FROM cerbyd
SELECT blwyddyn_adeiladu, model, adeiladwr FROM cerbyd
SELECT COUNT(DISTINCT g.id_gyrrwr) FROM gyrrwr_cerbyd g JOIN cerbyd c ON g.id_cerbyd = c.id_cerbyd WHERE c.blwyddyn_adeiladu = '2012'
SELECT COUNT(DISTINCT g.id_gyrrwr) FROM gyrrwr_cerbyd g JOIN cerbyd c ON g.id_cerbyd = c.id_cerbyd WHERE c.blwyddyn_adeiladu = '2012'
SELECT COUNT(*) FROM gyrrwr WHERE cyfres_rasio = 'NASCAR'
SELECT COUNT(*) FROM gyrrwr WHERE cyfres_rasio = 'NASCAR'
SELECT AVG(cyflymder_brig) FROM cerbyd
SELECT AVG(cyflymder_brig) FROM cerbyd
SELECT DISTINCT g.enw FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd WHERE c.pwer > 5000
SELECT DISTINCT g.enw FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd WHERE c.pwer > 5000
SELECT DISTINCT c.model FROM cerbyd c WHERE c.cyfanswm_cynhyrchu > 100 OR c.cyflymder_brig > 150
SELECT DISTINCT c.model FROM cerbyd c WHERE c.cyfanswm_cynhyrchu > 100 OR c.cyflymder_brig > 150
SELECT model, blwyddyn_adeiladu FROM cerbyd WHERE model LIKE '%DJ%'
SELECT model, blwyddyn_adeiladu FROM cerbyd WHERE model LIKE '%DJ%'
SELECT model FROM cerbyd WHERE id_cerbyd NOT IN (SELECT id_cerbyd FROM gyrrwr_cerbyd)
SELECT model FROM cerbyd WHERE id_cerbyd NOT IN (SELECT id_cerbyd FROM gyrrwr_cerbyd)
SELECT DISTINCT g.id_cerbyd, c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE g.id_gyrrwr IN ( SELECT id_gyrrwr FROM gyrrwr WHERE cyfres_rasio = 'dau' ) OR c.adeiladwr = 'Ziyang'
SELECT DISTINCT g.id_cerbyd, c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE g.id_gyrrwr IN ( SELECT id_gyrrwr FROM gyrrwr_cerbyd GROUP BY id_gyrrwr HAVING COUNT(*) = 2 ) OR c.adeiladwr = 'Ziyang'
SELECT DISTINCT c.id_cerbyd, c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE g.enw = 'Jeff Gordon' OR c.id_cerbyd IN ( SELECT id_cerbyd FROM gyrrwr_cerbyd GROUP BY id_cerbyd HAVING COUNT(*) > 2 )
SELECT DISTINCT c.id_cerbyd, c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE g.enw = 'Jeff Gordon' OR ( SELECT COUNT(*) FROM gyrrwr_cerbyd gc2 JOIN gyrrwr g2 ON gc2.id_gyrrwr = g2.id_gyrrwr WHERE gc2.id_cerbyd = c.id_cerbyd ) > 2
SELECT COUNT(*) FROM cerbyd WHERE cyflymder_brig = (SELECT MAX(cyflymder_brig) FROM cerbyd)
SELECT COUNT(*) FROM cerbyd WHERE cyflymder_brig = (SELECT MAX(cyflymder_brig) FROM cerbyd)
SELECT enw FROM gyrrwr ORDER BY enw
SELECT DISTINCT enw FROM gyrrwr ORDER BY enw
SELECT cyfres_rasio, COUNT(*) AS n_gyrrwyr FROM gyrrwr GROUP BY cyfres_rasio
SELECT cyfres_rasio, COUNT(*) AS n_gyrwyr FROM gyrrwr GROUP BY cyfres_rasio
SELECT gyrrwr.enw, gyrrwr.dinasyddiaeth FROM gyrrwr INNER JOIN gyrrwr_cerbyd ON gyrrwr.id_gyrrwr = gyrrwr_cerbyd.id_gyrrwr INNER JOIN cerbyd ON gyrrwr_cerbyd.id_cerbyd = cerbyd.id_cerbyd WHERE cerbyd.model = 'DJ1'
SELECT gyrrwr.enw, gyrrwr.dinasyddiaeth FROM gyrrwr INNER JOIN gyrrwr_cerbyd ON gyrrwr.id_gyrrwr = gyrrwr_cerbyd.id_gyrrwr INNER JOIN cerbyd ON gyrrwr_cerbyd.id_cerbyd = cerbyd.id_cerbyd WHERE cerbyd.model = 'DJ1'
SELECT COUNT(*) FROM gyrrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM gyrrwr_cerbyd)
SELECT COUNT(*) FROM gyrrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM gyrrwr_cerbyd)
SELECT COUNT(*) FROM arholiadau
SELECT COUNT(*) FROM arholiadau
SELECT DISTINCT cod_pwnc FROM arholiadau ORDER BY cod_pwnc DESC
SELECT DISTINCT a.cod_pwnc FROM arholiadau a ORDER BY a.cod_pwnc
SELECT enw_arholiad, dyddiad_arholiad FROM arholiadau WHERE cod_pwnc != 'Cronfa Ddata'
SELECT dyddiad_arholiad, enw_arholiad FROM arholiadau WHERE cod_pwnc != 'Cronfa Ddata'
SELECT DISTINCT a.dyddiad_arholiad FROM arholiadau a JOIN cwestiynau_mewn_arholiadau cm ON a.id_arholiad = cm.id_arholiad JOIN cwestiynau c ON cm.id_cwestiwn = c.id_cwestiwn WHERE LOWER(c.testun_cwestiwn) LIKE '%data%' ORDER BY a.dyddiad_arholiad DESC
SELECT dyddiad_arholiad FROM arholiadau WHERE cod_pwnc LIKE '%data%' ORDER BY dyddiad_arholiad DESC
SELECT DISTINCT c.cod_math_cwestiwn, COUNT(*) AS cyfrif FROM cwestiynau_mewn_arholiadau cm JOIN cwestiynau c ON cm.id_cwestiwn = c.id_cwestiwn GROUP BY c.cod_math_cwestiwn
SELECT cod_math_cwestiwn, COUNT(*) AS nifer_acosion FROM cwestiynau GROUP BY cod_math_cwestiwn
SELECT DISTINCT a.testun_ateb_myfyriwr FROM atebion_myfyriwr a JOIN myfyrwyr m ON a.id_myfyriwr = m.id_myfyriwr WHERE a.sylwadau = 'Arferol'
SELECT DISTINCT a.testun_ateb_myfyriwr FROM atebion_myfyriwr a JOIN myfyrwyr m ON a.id_myfyriwr = m.id_myfyriwr WHERE a.sylwadau = 'Arferol'
SELECT COUNT(DISTINCT a.sylwadau) FROM atebion_myfyriwr a
SELECT COUNT(DISTINCT sylwadau) FROM atebion_myfyriwr
SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr ORDER BY boddhaol_yn DESC
SELECT testun_ateb_myfyriwr, COUNT(*) AS cyfrif FROM atebion_myfyriwr GROUP BY testun_ateb_myfyriwr ORDER BY cyfrif DESC
SELECT m.enw_cyntaf, a.dyddiad_ateb FROM myfyrwyr m JOIN atebion_myfyriwr a ON m.id_myfyriwr = a.id_myfyriwr
SELECT a.testun_ateb_myfyriwr, m.enw_cyntaf, a.dyddiad_ateb FROM atebion_myfyriwr a JOIN myfyrwyr m ON a.id_myfyriwr = m.id_myfyriwr
SELECT cyfeiriad_e_bost, dyddiad_ateb FROM myfyrwyr JOIN atebion_myfyriwr ON myfyrwyr.id_myfyriwr = atebion_myfyriwr.id_myfyriwr ORDER BY dyddiad_ateb DESC
SELECT a.cyfeiriad_e_bost, a.dyddiad_ateb FROM myfyrwyr a JOIN atebion_myfyriwr b ON a.id_myfyriwr = b.id_myfyriwr ORDER BY b.dyddiad_ateb DESC
SELECT asesiad FROM asesiadau_myfyriwr GROUP BY asesiad ORDER BY COUNT(*) DESC LIMIT 1
SELECT asesiad FROM asesiadau_myfyriwr GROUP BY asesiad ORDER BY COUNT(*) ASC LIMIT 1
SELECT DISTINCT m.enw_cyntaf FROM myfyrwyr m JOIN atebion_myfyriwr am ON m.id_myfyriwr = am.id_myfyriwr GROUP BY m.id_myfyriwr HAVING COUNT(*) >= 2
SELECT DISTINCT m.enw_cyntaf FROM myfyrwyr m JOIN atebion_myfyriwr am ON m.id_myfyriwr = am.id_myfyriwr GROUP BY m.id_myfyriwr HAVING COUNT(*) >= 2
SELECT testun_ateb_dilys FROM atebion_dilys GROUP BY testun_ateb_dilys ORDER BY COUNT(*) DESC LIMIT 1
SELECT testun_ateb_dilys FROM atebion_dilys GROUP BY testun_ateb_dilys ORDER BY COUNT(*) DESC LIMIT 1
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu != 'M'
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu != 'M'
SELECT rhywedd_mfu, COUNT(*) AS nifer FROM myfyrwyr GROUP BY rhywedd_mfu
SELECT rhywedd_mfu, COUNT(*) AS nifer_myfyrwyr FROM myfyrwyr GROUP BY rhywedd_mfu
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu IN ('F', 'M')
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu IN ('F', 'M')
SELECT enw_cyntaf FROM myfyrwyr WHERE id_myfyriwr NOT IN (SELECT DISTINCT id_myfyriwr FROM atebion_myfyriwr)
SELECT enw_cyntaf FROM myfyrwyr WHERE id_myfyriwr NOT IN (SELECT DISTINCT id_myfyriwr FROM atebion_myfyriwr)
SELECT DISTINCT am.testun_ateb_myfyriwr FROM atebion_myfyriwr am JOIN asesiadau_myfyriwr am2 ON am.id_ateb_myfyriwr = am2.id_ateb_myfyriwr WHERE am2.asesiad IN ('Arferol', 'Absennol')
SELECT DISTINCT am.testun_ateb_myfyriwr FROM atebion_myfyriwr am JOIN myfyrwyr m ON am.id_myfyriwr = m.id_myfyriwr WHERE m.rhywedd_mfu IN ('Arferol', 'Absennol')
SELECT DISTINCT cod_math_cwestiwn FROM cwestiynau GROUP BY cod_math_cwestiwn HAVING COUNT(*) >= 3
SELECT DISTINCT cod_math_cwestiwn FROM cwestiynau_mewn_arholiadau GROUP BY cod_math_cwestiwn HAVING COUNT(*) >= 3
SELECT * FROM myfyrwyr
SELECT * FROM myfyrwyr
SELECT COUNT(*) FROM cyfeiriadau
SELECT COUNT(*) FROM cyfeiriadau
SELECT id_cyfeiriad, manylion_cyfeiriad FROM cyfeiriadau
SELECT id_cyfeiriad, manylion_cyfeiriad FROM cyfeiriadau
SELECT COUNT(*) FROM cynhyrchion
SELECT COUNT(*) FROM cynhyrchion
SELECT id_cynnyrch, cod_math_cynnyrch, enw_cynnyrch FROM cynhyrchion
SELECT id_cynnyrch, cod_math_cynnyrch, enw_cynnyrch FROM cynhyrchion
SELECT pris_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch = 'Monitor'
SELECT pris_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch = 'Monitor'
SELECT enw_cynnyrch, MIN(pris_cynnyrch) AS pris_lleiaf, AVG(pris_cynnyrch) AS cyfartalog, MAX(pris_cynnyrch) AS pris_mwyaf FROM cynhyrchion GROUP BY enw_cynnyrch
SELECT enw_cynnyrch, MIN(pris_cynnyrch) AS pris_lleiaf, AVG(pris_cynnyrch) AS pris_cyfartalog, MAX(pris_cynnyrch) AS pris_mwyaf FROM cynhyrchion GROUP BY enw_cynnyrch
SELECT AVG(c.pris_cynnyrch) FROM cynhyrchion c WHERE c.cod_math_cynnyrch = 'Dillad'
SELECT AVG(c.pris_cynnyrch) FROM cynhyrchion c JOIN cyfeiriadau cy ON c.cod_math_cynnyrch = cy.manylion_cyfeiriad JOIN cwsmeriaid cw ON cy.id_cyfeiriad = cw.id_cyfeiriad WHERE cw.enw_cwsmer = 'Dillad'
SELECT COUNT(*) FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd'
SELECT COUNT(*) FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd'
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion)
SELECT DISTINCT c.enw_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN archebion_cwsmeriaid ac ON ea.id_archeb = ac.id_archeb GROUP BY c.id_cynnyrch, c.enw_cynnyrch HAVING AVG(ea.maint_archeb) > ( SELECT AVG(e2.maint_archeb) FROM eitemau_archeb e2 JOIN archebion_cwsmeriaid a2 ON e2.id_archeb = a2.id_archeb WHERE a2.id_cwsmer = ac.id_cwsmer )
SELECT DISTINCT c.enw_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN archebion_cwsmeriaid ac ON ea.id_archeb = ac.id_archeb WHERE c.cod_math_cynnyrch = 'Caledwedd' AND c.pris_cynnyrch > ( SELECT AVG(c2.pris_cynnyrch) FROM cynhyrchion c2 JOIN eitemau_archeb ea2 ON c2.id_cynnyrch = ea2.id_cynnyrch JOIN archebion_cwsmeriaid ac2 ON ea2.id_archeb = ac2.id_archeb WHERE c2.cod_math_cynnyrch = 'Caledwedd' )
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' AND pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd')
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Dillad' ORDER BY pris_cynnyrch DESC LIMIT 1
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Dillad' ORDER BY pris_cynnyrch DESC LIMIT 1
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch ASC LIMIT 1
SELECT id_cynnyrch, enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch ASC LIMIT 1
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch DESC
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch DESC
SELECT * FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' ORDER BY pris_cynnyrch DESC
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' ORDER BY pris_cynnyrch DESC
SELECT cod_math_cynnyrch, COUNT(*) AS nifer_cynhyrchion FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT cod_math_cynnyrch, COUNT(*) AS n_cynhyrchion FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT cod_math_cynnyrch, AVG(pris_cynnyrch) AS pris_cyfartalog FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT cod_math_cynnyrch, AVG(pris_cynnyrch) AS pris_cyfartalog FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch HAVING COUNT(*) >= 2
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch HAVING COUNT(*) >= 2
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(*) FROM cwsmeriaid
SELECT COUNT(*) FROM cwsmeriaid
SELECT id_cwsmer, enw_cwsmer FROM cwsmeriaid
SELECT id_cwsmer, enw_cwsmer FROM cwsmeriaid
SELECT cyfeiriad_cwsmer, ffon_cwsmer, e_bost_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = 'Jeromy'
SELECT cyfeiriad_cwsmer, ffon_cwsmer, e_bost_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = 'Jeromy'
SELECT cod_dull_talu, COUNT(*) AS nifer_cwsmeriaid FROM cwsmeriaid GROUP BY cod_dull_talu
SELECT cod_dull_talu, COUNT(*) AS n_cwsmeriaid FROM cwsmeriaid GROUP BY cod_dull_talu
SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_dull_talu, COUNT(*) as cyfrif FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY cyfrif DESC LIMIT 1
SELECT DISTINCT c.enw_cwsmer FROM cwsmeriaid c JOIN ( SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY COUNT(*) ASC LIMIT 1 ) sub ON c.cod_dull_talu = sub.cod_dull_talu
SELECT DISTINCT c.enw_cwsmer FROM cwsmeriaid c JOIN archebion_cwsmeriaid a ON c.id_cwsmer = a.id_cwsmer WHERE a.cod_dull_talu = ( SELECT MODE(cod_dull_talu) FROM archebion_cwsmeriaid )
SELECT cod_dull_talu, rhif_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = 'Jeromy'
SELECT cod_dull_talu, rhif_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = 'Jeromy'
SELECT DISTINCT cod_dull_talu FROM cwsmeriaid
SELECT DISTINCT "cod_dull_talu" FROM "cwsmeriaid"
SELECT id_cynnyrch, cod_math_cynnyrch FROM cynhyrchion ORDER BY enw_cynnyrch
SELECT id_cynnyrch, cod_math_cynnyrch FROM cynhyrchion ORDER BY enw_cynnyrch
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY COUNT(*) ASC LIMIT 1
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY COUNT(*) DESC LIMIT 1 OFFSET 1
SELECT COUNT(*) FROM archebion_cwsmeriaid
SELECT COUNT(*) FROM archebion_cwsmeriaid
SELECT a.id_archeb, a.dyddiad_archeb, a.cod_statws_archeb FROM archebion_cwsmeriaid a JOIN cwsmeriaid c ON a.id_cwsmer = c.id_cwsmer WHERE c.enw_cwsmer = 'Jeromy'
SELECT a.id_archeb, a.dyddiad_archeb, a.cod_statws_archeb FROM archebion_cwsmeriaid a JOIN cwsmeriaid c ON a.id_cwsmer = c.id_cwsmer WHERE c.enw_cwsmer = 'Jeromy'
SELECT cwsmer.enw_cwsmer, cwsmer.id_cwsmer, COUNT(eitemau_archeb.id_eitem_archeb) AS nifer_archebion FROM cwsmeriaid cwsmer LEFT JOIN archebion_cwsmeriaid archeb ON cwsmer.id_cwsmer = archeb.id_cwsmer LEFT JOIN eitemau_archeb eitemau_archeb ON archeb.id_archeb = eitemau_archeb.id_archeb GROUP BY cwsmer.id_cwsmer, cwsmer.enw_cwsmer
SELECT cwsmer.enw_cwsmer, cwsmer.id_cwsmer, COUNT(eitemau_archeb.id_eitem_archeb) AS nifer_archebion FROM cwsmeriaid cwsmer LEFT JOIN archebion_cwsmeriaid archeb ON cwsmer.id_cwsmer = archeb.id_cwsmer LEFT JOIN eitemau_archeb eitemau_archeb ON archeb.id_archeb = eitemau_archeb.id_archeb GROUP BY cwsmer.id_cwsmer, cwsmer.enw_cwsmer
SELECT cwsmer.enw_cwsmer, cwsmer.ffon_cwsmer, cwsmer.e_bost_cwsmer FROM cwsmeriaid cwsmer JOIN archebion_cwsmeriaid a ON cwsmer.id_cwsmer = a.id_cwsmer GROUP BY cwsmer.id_cwsmer ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.id_cwsmer, c.enw_cwsmer, c.ffon_cwsmer, c.e_bost_cwsmer FROM cwsmeriaid c JOIN ( SELECT id_cwsmer, COUNT(*) AS n_archebion FROM archebion_cwsmeriaid GROUP BY id_cwsmer ORDER BY COUNT(*) DESC LIMIT 1 ) AS top_customer ON c.id_cwsmer = top_customer.id_cwsmer
SELECT cod_statws_archeb, COUNT(*) AS nifer_archebion FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb
SELECT cod_statws_archeb, COUNT(*) AS n_archebion FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb
SELECT cod_statws_archeb, COUNT(*) AS cyfrif FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY cyfrif DESC LIMIT 1
SELECT cod_statws_archeb FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(*) FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT DISTINCT id_cwsmer FROM archebion_cwsmeriaid)
SELECT COUNT(*) FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT DISTINCT id_cwsmer FROM archebion_cwsmeriaid)
SELECT enw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT DISTINCT id_cynnyrch FROM eitemau_archeb)
SELECT enw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT DISTINCT id_cynnyrch FROM eitemau_archeb)
SELECT COUNT(*) FROM cynhyrchion JOIN eitemau_archeb ON cynhyrchion.id_cynnyrch = eitemau_archeb.id_cynnyrch WHERE cynhyrchion.enw_cynnyrch = 'Monitor'
SELECT SUM(e.maint_archeb) AS cyfanswm_nifer FROM eitemau_archeb e JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch WHERE c.enw_cynnyrch = 'Monitor'
SELECT COUNT(DISTINCT cwsmeriaid.id_cwsmer) FROM cwsmeriaid JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer JOIN eitemau_archeb ON archebion_cwsmeriaid.id_archeb = eitemau_archeb.id_archeb JOIN cynhyrchion ON eitemau_archeb.id_cynnyrch = cynhyrchion.id_cynnyrch WHERE cynhyrchion.enw_cynnyrch = 'Monitor'
SELECT COUNT(DISTINCT cwsmeriaid.id_cwsmer) FROM cwsmeriaid JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer JOIN eitemau_archeb ON archebion_cwsmeriaid.id_archeb = eitemau_archeb.id_archeb JOIN cynhyrchion ON eitemau_archeb.id_cynnyrch = cynhyrchion.id_cynnyrch WHERE cynhyrchion.enw_cynnyrch = 'Monitor'
SELECT COUNT(*) FROM cwsmeriaid WHERE id_cwsmer IN (SELECT DISTINCT id_cwsmer FROM archebion_cwsmeriaid)
SELECT COUNT(DISTINCT cwsmeriaid.id_cwsmer) FROM cwsmeriaid JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer
SELECT id_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT DISTINCT id_cwsmer FROM archebion_cwsmeriaid)
SELECT cwsmeriaid.* FROM cwsmeriaid WHERE cwsmeriaid.id_cwsmer NOT IN (SELECT DISTINCT id_cwsmer FROM archebion_cwsmeriaid)
SELECT DISTINCT a.dyddiad_archeb FROM archebion_cwsmeriaid a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb WHERE e.maint_archeb > 6 OR (e.maint_archeb <= 6 AND (SELECT COUNT(*) FROM eitemau_archeb WHERE id_archeb = e.id_archeb) > 3)
SELECT DISTINCT a.id_archeb, a.dyddiad_archeb FROM archebion_cwsmeriaid a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb WHERE e.maint_archeb > 6 OR COUNT(DISTINCT e.id_cynnyrch) > 3 GROUP BY a.id_archeb
SELECT COUNT(*) FROM adeilad
SELECT COUNT(*) FROM adeilad
SELECT enw FROM adeilad ORDER BY nifer_lloriau DESC
SELECT a.enw FROM adeilad a ORDER BY a.nifer_lloriau DESC
SELECT cyfeiriad FROM adeilad ORDER BY blwyddyn_cwblhau DESC
SELECT cyfeiriad FROM adeilad ORDER BY blwyddyn_cwblhau DESC
SELECT MAX(nifer_lloriau) FROM adeilad WHERE blwyddyn_cwblhau = 1980
SELECT MAX(nifer_lloriau) FROM adeilad WHERE blwyddyn_cwblhau = 1980
SELECT r.enw, AVG(r.poblogaeth) AS cyfartalog_poplogaeth FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth GROUP BY r.id_rhanbarth, r.enw
SELECT AVG(r.poblogaeth) AS cyfartalog_poblogaeth FROM rhanbarth r
SELECT r.enw FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth ORDER BY a.nifer_lloriau DESC
SELECT enw FROM rhanbarth ORDER BY enw
SELECT r.enw FROM rhanbarth r WHERE r.arwynebedd > 10000
SELECT r.enw FROM rhanbarth r WHERE r.arwynebedd > 10000
SELECT r.prifddinas FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth ORDER BY r.poblogaeth DESC LIMIT 1
SELECT r.enw, r.prifddinas FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth ORDER BY r.poblogaeth DESC LIMIT 1
SELECT r.enw FROM rhanbarth r JOIN ( SELECT id_rhanbarth, arwynebedd FROM rhanbarth ORDER BY arwynebedd DESC LIMIT 5 ) top5 ON r.id_rhanbarth = top5.id_rhanbarth ORDER BY top5.arwynebedd DESC
SELECT r.enw FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth ORDER BY r.arwynebedd DESC LIMIT 5
SELECT a.enw AS enw_adeilad, r.enw AS enw_rhanbarth FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth
SELECT a.enw AS enw_adeilad, r.enw AS enw_rhanbarth FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth
SELECT DISTINCT r.enw FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth GROUP BY r.id_rhanbarth HAVING COUNT(*) > 1
SELECT r.enw FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth GROUP BY r.id_rhanbarth HAVING COUNT(*) > 1
SELECT r.prifddinas FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth GROUP BY r.id_rhanbarth ORDER BY COUNT(*) DESC LIMIT 1
SELECT r.enw AS rhanbarth, r.prifddinas FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth ORDER BY a.nifer_lloriau DESC LIMIT 1
SELECT a.cyfeiriad, r.prifddinas FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth
SELECT a.cyfeiriad, r.enw FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth
SELECT SUM(a.nifer_lloriau) FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth WHERE r.enw = 'Abruzzo'
SELECT SUM(a.nifer_lloriau) FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth WHERE r.enw = 'Abruzzo'
SELECT blwyddyn_cwblhau, COUNT(*) AS nifer_adeiladau FROM adeilad GROUP BY blwyddyn_cwblhau
SELECT blwyddyn_cwblhau, COUNT(*) AS nifer_adeiladau FROM adeilad GROUP BY blwyddyn_cwblhau
SELECT blwyddyn_cwblhau FROM adeilad GROUP BY blwyddyn_cwblhau ORDER BY COUNT(*) DESC LIMIT 1
SELECT blwyddyn_cwblhau FROM adeilad GROUP BY blwyddyn_cwblhau ORDER BY COUNT(*) DESC LIMIT 1
SELECT r.enw FROM rhanbarth r LEFT JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth WHERE a.id_adeilad IS NULL
SELECT r.enw FROM rhanbarth r WHERE r.id_rhanbarth NOT IN (SELECT DISTINCT id_rhanbarth FROM adeilad)
SELECT DISTINCT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau > 20 OR nifer_lloriau < 15
SELECT DISTINCT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau > 20 OR nifer_lloriau < 15
SELECT DISTINCT cyfeiriad FROM adeilad
SELECT DISTINCT cyfeiriad FROM adeilad
SELECT blwyddyn_cwblhau FROM adeilad ORDER BY nifer_lloriau DESC
SELECT a.blwyddyn_cwblhau FROM adeilad a ORDER BY a.nifer_lloriau DESC
SELECT DISTINCT s.manylion_sianel FROM sianeli s ORDER BY s.manylion_sianel
SELECT DISTINCT s.manylion_sianel FROM sianeli s ORDER BY s.manylion_sianel
SELECT COUNT(*) FROM gwasanaethau
SELECT COUNT(*) FROM gwasanaethau
SELECT cod_math_haen_ddadansoddol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_math_haen_ddadansoddol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau c ON g.id_gwasanaeth = c.id_gwasanaeth JOIN cwsmeriaid cw ON c.id_cwsmer = cw.id_cwsmer WHERE cw.manylion_cwsmer = 'Hardy Kutch'
SELECT DISTINCT g.manylion_gwasanaeth FROM cwsmeriaid_a_gwasanaethau cag JOIN gwasanaethau g ON cag.id_gwasanaeth = g.id_gwasanaeth JOIN cwsmeriaid c ON cag.id_cwsmer = c.id_cwsmer WHERE c.manylion_cwsmer = 'Hardy Kutch'
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g INNER JOIN cwsmeriaid_a_gwasanaethau c ON g.id_gwasanaeth = c.id_gwasanaeth INNER JOIN rhyngweithiadau_cwsmer r ON c.id_cwsmer = r.id_cwsmer AND c.id_gwasanaeth = r.id_gwasanaeth GROUP BY g.id_gwasanaeth HAVING COUNT(*) > 3
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau c ON g.id_gwasanaeth = c.id_gwasanaeth JOIN rhyngweithiadau_cwsmer r ON c.id_cwsmer = r.id_cwsmer AND c.id_gwasanaeth = r.id_gwasanaeth GROUP BY g.id_gwasanaeth HAVING COUNT(*) > 3
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer GROUP BY c.id_cwsmer ORDER BY COUNT(ca.id_gwasanaeth) DESC LIMIT 1
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer GROUP BY c.id_cwsmer ORDER BY COUNT(ca.id_gwasanaeth) DESC LIMIT 1
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer GROUP BY c.id_cwsmer ORDER BY COUNT(DISTINCT ca.id_gwasanaeth) DESC LIMIT 1
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer GROUP BY c.id_cwsmer ORDER BY COUNT(DISTINCT ca.id_gwasanaeth) DESC LIMIT 1
SELECT cwsmeriaid.manylion_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT DISTINCT id_cwsmer FROM cwsmeriaid_a_gwasanaethau)
SELECT cwsmeriaid.manylion_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT DISTINCT id_cwsmer FROM cwsmeriaid_a_gwasanaethau)
SELECT DISTINCT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer JOIN gwasanaethau g ON ca.id_gwasanaeth = g.id_gwasanaeth WHERE g.id_gwasanaeth = ( SELECT MIN(g2.id_gwasanaeth) FROM gwasanaethau g2 JOIN cwsmeriaid_a_gwasanaethau ca2 ON g2.id_gwasanaeth = ca2.id_gwasanaeth GROUP BY ca2.id_gwasanaeth )
SELECT DISTINCT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer JOIN gwasanaethau g ON ca.id_gwasanaeth = g.id_gwasanaeth ORDER BY g.id_gwasanaeth ASC LIMIT 1
SELECT COUNT(DISTINCT cwsmeriaid_a_gwasanaethau.manylion_cwsmeriaid_a_gwasanaethau) FROM cwsmeriaid_a_gwasanaethau
SELECT COUNT(*) FROM cwsmeriaid_a_gwasanaethau
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.manylion_cwsmer FROM cwsmeriaid WHERE cwsmeriaid.manylion_cwsmer LIKE '%Kutch%'
SELECT manylion_cwsmer FROM cwsmeriaid WHERE manylion_cwsmer LIKE '%Kutch%'
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid c ON g.id_gwasanaeth = (SELECT id_gwasanaeth FROM cwsmeriaid_a_gwasanaethau WHERE id_cwsmer = (SELECT id_cwsmer FROM cwsmeriaid WHERE manylion_cwsmer LIKE '%Hardy Kutch%')) UNION SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN rhyngweithiadau_cwsmer rc ON g.id_gwasanaeth = rc.id_gwasanaeth JOIN cwsmeriaid c ON rc.id_cwsmer = c.id_cwsmer WHERE c.manylion_cwsmer LIKE '%Hardy Kutch%' OR rc.cod_statws = 'da'
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g WHERE g.id_gwasanaeth IN ( SELECT c.id_gwasanaeth FROM cwsmeriaid_a_gwasanaethau c WHERE c.id_cwsmer = ( SELECT id_cwsmer FROM cwsmeriaid WHERE manylion_cwsmer LIKE '%Hardy Kutch%' ) ) OR g.id_gwasanaeth IN ( SELECT r.id_gwasanaeth FROM rhyngweithiadau_cwsmer r WHERE r.cod_statws = 'da' AND r.id_cwsmer = ( SELECT id_cwsmer FROM cwsmeriaid WHERE manylion_cwsmer LIKE '%Hardy Kutch%' ) )
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid c ON g.id_gwasanaeth = (SELECT id_gwasanaeth FROM cwsmeriaid_a_gwasanaethau WHERE id_cwsmer = c.id_cwsmer) JOIN rhyngweithiadau_cwsmer r ON g.id_gwasanaeth = r.id_gwasanaeth WHERE c.manylion_cwsmer LIKE '%Hardy Kutch%' AND r.cod_statws = 'gwael'
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaetha c ON g.id_gwasanaeth = c.id_gwasanaeth JOIN rhyngweithiadau_cwsmer r ON c.id_cwsmeriaid_a_gwasanaethau = r.id_rhyngweithiad_cwsmer JOIN cwsmeriaid cw ON c.id_cwsmer = cw.id_cwsmer WHERE cw.manylion_cwsmer LIKE '%Hardy Kutch%' AND r.cod_statws = 'gwael'
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN rhyngweithiadau_cwsmer r ON g.id_gwasanaeth = r.id_gwasanaeth JOIN sianeli s ON r.id_sianel = s.id_sianel WHERE s.manylion_sianel = '15 ij'
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN rhyngweithiadau_cwsmer rc ON g.id_gwasanaeth = rc.id_gwasanaeth JOIN sianeli s ON rc.id_sianel = s.id_sianel WHERE s.manylion_sianel = '15 ij'
SELECT DISTINCT cwsmeriaid.manylion_cwsmer FROM cwsmeriaid JOIN rhyngweithiadau_cwsmer ON cwsmeriaid.id_cwsmer = rhyngweithiadau_cwsmer.id_cwsmer JOIN gwasanaethau ON rhyngweithiadau_cwsmer.id_gwasanaeth = gwasanaethau.id_gwasanaeth JOIN sianeli ON rhyngweithiadau_cwsmer.id_sianel = sianeli.id_sianel WHERE rhyngweithiadau_cwsmer.cod_statws = 'Sownd' AND rhyngweithiadau_cwsmer.manylion_gwasanaethau_a_sianeli LIKE '%gwael%'
SELECT cwsmeriaid.manylion_cwsmer FROM cwsmeriaid JOIN rhyngweithiadau_cwsmer ON cwsmeriaid.id_cwsmer = rhyngweithiadau_cwsmer.id_cwsmer WHERE rhyngweithiadau_cwsmer.cod_statws = 'Sownd' AND rhyngweithiadau_cwsmer.manylion_gwasanaethau_a_sianeli LIKE '%gwael%'
SELECT COUNT(*) FROM platfform_integreiddio WHERE id_rhyngweithiad_cwsmer IN (SELECT id_rhyngweithiad_cwsmer FROM rhyngweithiadau_cwsmer WHERE cod_statws = 'llwyddiannus')
SELECT COUNT(*) FROM platfform_integreiddio WHERE json_extract(manylion_platfform_integreiddio, '$.Llwyddiant') = 'true'
SELECT DISTINCT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer JOIN rhyngweithiadau_cwsmer rc ON ca.id_cwsmeriaid_a_gwasanaethau = rc.id_rhyngweithiad_cwsmer JOIN platfform_integreiddio pi ON rc.id_rhyngweithiad_cwsmer = pi.id_rhyngweithiad_cwsmer WHERE pi.manylion_platfform_integreiddio LIKE '%aflwyddiannus%'
SELECT DISTINCT cwsmeriaid.manylion_cwsmer FROM rhyngweithiadau_cwsmer r JOIN platfform_integreiddio p ON r.id_rhyngweithiad_cwsmer = p.id_rhyngweithiad_cwsmer JOIN cwsmeriaid cwsmeriaid ON r.id_cwsmer = cwsmeriaid.id_cwsmer WHERE p.manylion_platfform_integreiddio = 'Methu'
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g WHERE NOT EXISTS ( SELECT 1 FROM rhyngweithiadau_cwsmer rc WHERE rc.id_gwasanaeth = g.id_gwasanaeth )
SELECT g.manylion_gwasanaeth FROM gwasanaethau g WHERE NOT EXISTS (SELECT 1 FROM cwsmeriaid_a_gwasanaethau c WHERE c.id_gwasanaeth = g.id_gwasanaeth)
SELECT DISTINCT h.cod_math_haen_ddadansoddol FROM haen_ddadansoddol h JOIN cwsmeriaid_a_gwasanaethau c ON h.id_cwsmeriaid_a_gwasanaeth = c.id_cwsmeriaid_a_gwasanaeth JOIN rhyngweithiadau_cwsmer r ON c.id_cwsmer = r.id_cwsmer JOIN platfform_integreiddio p ON r.id_rhyngweithiad_cwsmer = p.id_rhyngweithiad_cwsmer WHERE p.manylion_platfform_integreiddio IS NOT NULL
SELECT "cod_math_haen_ddadansoddol", COUNT(*) AS "sawl_gwaith" FROM "haen_ddadansoddol" GROUP BY "cod_math_haen_ddadansoddol"
SELECT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau c ON g.id_gwasanaeth = c.id_gwasanaeth WHERE c.manylion_cwsmeriaid_a_gwasanaethau LIKE '%anfodlon%'
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau c ON g.id_gwasanaeth = c.id_gwasanaeth WHERE c.manylion_cwsmeriaid_a_gwasanaethau LIKE '%anfodlon%'
SELECT COUNT(*) FROM cerbydau
SELECT COUNT(*) FROM cerbydau
SELECT enw FROM cerbydau ORDER BY blwyddyn_model DESC
SELECT enw FROM cerbydau ORDER BY blwyddyn_model DESC
SELECT DISTINCT math_o_system_yriant FROM cerbydau
SELECT DISTINCT "math_o_system_yriant" FROM "cerbydau"
SELECT enw, math_o_system_yriant, cost_flynyddol_tanwydd FROM cerbydau WHERE blwyddyn_model IN (2013, 2014)
SELECT c.enw, c.math_o_system_yriant, c.cost_flynyddol_tanwydd FROM cerbydau c WHERE c.blwyddyn_model IN (2013, 2014)
SELECT DISTINCT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model IN (2014, 2013)
SELECT DISTINCT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model IN (2013, 2014)
SELECT math_o_system_yriant, COUNT(*) AS nifer_cerbydau FROM cerbydau GROUP BY math_o_system_yriant
SELECT math_o_system_yriant, COUNT(*) as n FROM cerbydau GROUP BY math_o_system_yriant
SELECT math_o_system_yriant FROM cerbydau GROUP BY math_o_system_yriant ORDER BY COUNT(*) DESC LIMIT 1
SELECT math_o_system_yriant FROM cerbydau GROUP BY math_o_system_yriant ORDER BY COUNT(*) DESC LIMIT 1
SELECT cerbydau.id, MIN(hanes_rhentu.cost_flynyddol_tanwydd) AS isafswm, MAX(hanes_rhentu.cost_flynyddol_tanwydd) AS uchafswm, AVG(hanes_rhentu.cost_flynyddol_tanwydd) AS cyfartaledd FROM cerbydau JOIN hanes_rhentu ON cerbydau.id = hanes_rhentu.id_cerbydau GROUP BY cerbydau.id
SELECT MIN(cost_flynyddol_tanwydd) AS isafswm, MAX(cost_flynyddol_tanwydd) AS uchafswm, AVG(cost_flynyddol_tanwydd) AS cyfartaledd FROM cerbydau
SELECT c.enw, c.blwyddyn_model FROM cerbydau c WHERE c.cyfradd_economi_tanwydd_dinas < c.cyfradd_economi_tanwydd_priffordd OR c.cyfradd_economi_tanwydd_dinas = c.cyfradd_economi_tanwydd_priffordd
SELECT c.enw, c.blwyddyn_model FROM cerbydau c WHERE c.cyfradd_economi_tanwydd_dinas < c.cyfradd_economi_tanwydd_priffordd OR c.cyfradd_economi_tanwydd_dinas = c.cyfradd_economi_tanwydd_priffordd
SELECT math_o_system_yriant, AVG(cost_flynyddol_tanwydd) AS cyfartaledd_gost_flynyddol FROM cerbydau GROUP BY math_o_system_yriant HAVING COUNT(*) >= 2
SELECT DISTINCT c.math_o_system_yriant, AVG(c.cost_flynyddol_tanwydd) AS cost_blynyddol_tanwydd_cyfartalog FROM cerbydau c JOIN hanes_rhentu hr ON c.id = hr.id_cerbydau GROUP BY c.math_o_system_yriant HAVING COUNT(*) >= 2
SELECT enw, oedran, credyd_aelodaeth FROM cwsmeriaid
SELECT enw, oedran, credyd_aelodaeth FROM cwsmeriaid
SELECT enw, oedran FROM cwsmeriaid ORDER BY credyd_aelodaeth DESC LIMIT 1
SELECT enw, oedran FROM cwsmeriaid ORDER BY credyd_aelodaeth DESC LIMIT 1
SELECT AVG(oedran) FROM cwsmeriaid WHERE credyd_aelodaeth > (SELECT AVG(credyd_aelodaeth) FROM cwsmeriaid)
SELECT AVG(oedran) FROM cwsmeriaid WHERE oedran > (SELECT AVG(oedran) FROM cwsmeriaid)
SELECT * FROM gostyngiad
SELECT * FROM gostyngiad
SELECT c.enw, h.cyfanswm_oriau FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau
SELECT c.enw, h.cyfanswm_oriau FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau
SELECT c.enw FROM cerbydau c WHERE c.id NOT IN (SELECT DISTINCT id_cerbydau FROM hanes_rhentu)
SELECT c.enw FROM cerbydau c WHERE NOT EXISTS (SELECT 1 FROM hanes_rhentu hr WHERE hr.id_cerbydau = c.id)
SELECT c.enw FROM cwsmeriaid c JOIN hanes_rhentu hr ON c.id = hr.id_cwsmer GROUP BY c.id HAVING COUNT(hr.id) >= 2
SELECT DISTINCT c.enw FROM cwsmeriaid c JOIN hanes_rhentu hr ON c.id = hr.id_cwsmer GROUP BY c.id HAVING COUNT(hr.id) >= 2
SELECT c.enw, c.blwyddyn_model FROM cerbydau c JOIN hanes_rhentu hr ON c.id = hr.id_cerbydau GROUP BY c.id ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.enw, c.blwyddyn_model FROM cerbydau c JOIN hanes_rhentu hr ON c.id = hr.id_cerbydau GROUP BY c.id ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.enw FROM cerbydau c JOIN hanes_rhentu hr ON c.id = hr.id_cerbydau ORDER BY hr.cyfanswm_oriau DESC
SELECT c.enw FROM cerbydau c JOIN hanes_rhentu hr ON c.id = hr.id_cerbydau ORDER BY hr.cyfanswm_oriau DESC
SELECT g.enw FROM gostyngiad g JOIN hanes_rhentu hr ON g.id = hr.id_gostyngiad GROUP BY g.id ORDER BY COUNT(*) DESC LIMIT 1
SELECT g.enw FROM gostyngiad g JOIN hanes_rhentu hr ON g.id = hr.id_gostyngiad GROUP BY g.id ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.enw, c.math_o_system_yriant FROM cerbydau c JOIN hanes_rhentu hr ON c.id = hr.id_cerbydau WHERE hr.cyfanswm_oriau > 30
SELECT c.enw, c.math_o_system_yriant FROM cerbydau c JOIN hanes_rhentu hr ON c.id = hr.id_cerbydau WHERE hr.cyfanswm_oriau > 30
SELECT math_o_system_yriant, AVG(cyfradd_economi_tanwydd_dinas) AS cyfradd_dinas, AVG(cyfradd_economi_tanwydd_priffordd) AS cyfradd_priffordd FROM cerbydau GROUP BY math_o_system_yriant
SELECT math_o_system_yriant, AVG(cyfradd_economi_tanwydd_dinas) AS cyfradd_economi_tanwydd_dinas_gyfartalog, AVG(cyfradd_economi_tanwydd_priffordd) AS cyfradd_economi_tanwydd_priffordd_gyfartalog FROM cerbydau GROUP BY math_o_system_yriant
SELECT AVG(b.swm_benthyciad) FROM benthyciadau_myfyriwr b
SELECT AVG(b.swm_benthyciad) FROM benthyciadau_myfyrwyr b
SELECT m.data_bywgraffyddol, m.id_myfyriwr FROM myfyrwyr m WHERE m.id_myfyriwr IN ( SELECT id_myfyriwr FROM dosbarthiadau GROUP BY id_myfyriwr HAVING COUNT(*) >= 2 ) OR m.id_myfyriwr IN ( SELECT id_myfyriwr FROM cadwn_ol GROUP BY id_myfyriwr HAVING COUNT(*) < 2 )
SELECT m.data_bywgraffyddol, m.id_myfyriwr FROM myfyrwyr m WHERE m.id_myfyriwr IN ( SELECT id_myfyriwr FROM dosbarthiadau GROUP BY id_myfyriwr HAVING COUNT(*) >= 2 ) AND m.id_myfyriwr NOT IN ( SELECT id_myfyriwr FROM cadwn_ol GROUP BY id_myfyriwr HAVING COUNT(*) >= 2 )
SELECT DISTINCT a.manylion_athro FROM athrawon a JOIN dosbarthiadau d ON a.id_athro = d.id_athro WHERE d.manylion_dosbarth LIKE '%data%' AND d.manylion_dosbarth NOT LIKE '%rhwyd%'
SELECT DISTINCT a.manylion_athro FROM athrawon a JOIN dosbarthiadau d ON a.id_athro = d.id_athro WHERE d.manylion_dosbarth LIKE '%data%' AND d.manylion_dosbarth NOT LIKE '%rhwyd%'
SELECT m.data_bywgraffyddol FROM myfyrwyr m WHERE m.id_myfyriwr NOT IN ( SELECT c.id_myfyriwr FROM cadwn_ol c INNER JOIN benthyciadau_myfyriwr b ON c.id_myfyriwr = b.id_myfyriwr WHERE c.dyddiad_ac_amser_dechrau_cadwn_ol <= b.dyddiad_benthyciad AND c.dyddiad_ac_amser_gorffen_cadwn_ol >= b.dyddiad_benthyciad )
SELECT m.data_bywgraffyddol FROM myfyrwyr m WHERE m.id_myfyriwr NOT IN ( SELECT id_myfyriwr FROM cadwn_ol UNION SELECT id_myfyriwr FROM benthyciadau_myfyriwr )
SELECT SUM(b.swm_benthyciad), b.dyddiad_benthyciad FROM benthyciadau_myfyriwr b JOIN myfyrwyr m ON b.id_myfyriwr = m.id_myfyriwr JOIN cyflawniadau c ON m.id_myfyriwr = c.id_myfyriwr GROUP BY b.id_myfyriwr HAVING COUNT(c.id_cyflawniad) >= 2
SELECT SUM(b.swm_benthyciad), MIN(b.dyddiad_benthyciad) AS dyddiad_benthyciad FROM benthyciadau_myfyriwr b JOIN myfyrwyr m ON b.id_myfyriwr = m.id_myfyriwr JOIN cyflawniadau c ON c.id_myfyriwr = m.id_myfyriwr GROUP BY b.id_myfyriwr HAVING COUNT(c.id_cyflawniad) >= 2
SELECT m.manylion_myfyriwr, a.manylion_athro FROM myfyrwyr m JOIN dosbarthiadau d ON m.id_myfyriwr = d.id_myfyriwr JOIN athrawon a ON d.id_athro = a.id_athro GROUP BY m.id_myfyriwr, a.id_athro ORDER BY COUNT(*) DESC LIMIT 1
SELECT m.manylion_myfyriwr, a.id_athro FROM myfyrwyr m JOIN dosbarthiadau d ON m.id_myfyriwr = d.id_myfyriwr JOIN athrawon a ON d.id_athro = a.id_athro GROUP BY a.id_athro ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT m.cod_math_cadwn_ol, m.disgrifiad_math_cadwn_ol FROM cadwn_ol c JOIN math_cadwn_ol_cyfeirio m ON c.cod_math_cadwn_ol = m.cod_math_cadwn_ol
SELECT DISTINCT m.crynodeb_cadwn_ol FROM cadwn_ol c JOIN math_cadwn_ol_cyfeirio m ON c.cod_math_cadwn_ol = m.cod_math_cadwn_ol
SELECT m.manylion_myfyriwr, c.disgrifiad_math_cyfeiriad FROM myfyrwyr m JOIN cyfeiriadau_myfyrwyr cm ON m.id_myfyriwr = cm.id_myfyriwr JOIN mathau_cyfeiriad_cyfeirio c ON cm.cod_math_cyfeiriad = c.cod_math_cyfeiriad
SELECT m.id_myfyriwr, m.manylion_myfyriwr, c.disgrifiad_math_cyfeiriad FROM myfyrwyr m JOIN cyfeiriadau_myfyrwyr cm ON m.id_myfyriwr = cm.id_myfyriwr JOIN mathau_cyfeiriad_cyfeirio c ON cm.cod_math_cyfeiriad = c.cod_math_cyfeiriad
SELECT c.manylion_cyfeiriad, m.data_bywgraffyddol FROM cyfeiriadau_myfyrwyr c JOIN myfyrwyr m ON c.id_myfyriwr = m.id_myfyriwr
SELECT c.manylion_cyfeiriad, m.manylion_myfyriwr FROM cyfeiriadau_myfyrwyr c JOIN myfyrwyr m ON c.id_myfyriwr = m.id_myfyriwr
SELECT m.data_bywgraffyddol, t.dyddiad_trawsgrifiad FROM myfyrwyr m JOIN trawsgrifiadau t ON m.id_myfyriwr = t.id_myfyriwr
SELECT m.data_bywgraffyddol, t.dyddiad_trawsgrifiad FROM myfyrwyr m JOIN trawsgrifiadau t ON m.id_myfyriwr = t.id_myfyriwr
SELECT m.manylion_monitro_ymddygiad, COUNT(*) AS cyfansoddiad FROM monitro_ymddygiad m GROUP BY m.manylion_monitro_ymddygiad ORDER BY cyfansoddiad DESC LIMIT 1
SELECT "manylion_monitro_ymddygiad", COUNT(*) AS cyfrif FROM "monitro_ymddygiad" GROUP BY "manylion_monitro_ymddygiad" ORDER BY cyfrif DESC LIMIT 1
SELECT m.data_bywgraffyddol, m.manylion_myfyriwr FROM myfyrwyr m JOIN monitro_ymddygiad mo ON m.id_myfyriwr = mo.id_myfyriwr WHERE mo.manylion_monitro_ymddygiad IN ( SELECT manylion_monitro_ymddygiad FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad HAVING COUNT(*) = 3 ) AND mo.manylion_monitro_ymddygiad = ( SELECT manylion_monitro_ymddygiad FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT DISTINCT m.data_bywgraffyddol, m.manylion_myfyriwr FROM myfyrwyr m JOIN monitro_ymddygiad mo ON m.id_myfyriwr = mo.id_myfyriwr WHERE mo.manylion_monitro_ymddygiad IN ( SELECT manylion_monitro_ymddygiad FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad HAVING COUNT(*) >= 3 ) AND mo.manylion_monitro_ymddygiad = ( SELECT manylion_monitro_ymddygiad FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT m.data_bywgraffyddol FROM myfyrwyr m JOIN monitro_ymddygiad mo ON m.id_myfyriwr = mo.id_myfyriwr GROUP BY m.id_myfyriwr ORDER BY COUNT(*) DESC LIMIT 1
SELECT m.data_bywgraffyddol FROM myfyrwyr m JOIN monitro_ymddygiad mo ON m.id_myfyriwr = mo.id_myfyriwr GROUP BY m.id_myfyriwr ORDER BY COUNT(*) DESC LIMIT 1
SELECT m.data_bywgraffyddol, d.dyddiad_digwyddiad FROM myfyrwyr m JOIN digwyddiadau_myfyriwr d ON m.id_myfyriwr = d.id_myfyriwr
SELECT m.data_bywgraffyddol, d.dyddiad_digwyddiad FROM myfyrwyr m JOIN digwyddiadau_myfyriwr d ON m.id_myfyriwr = d.id_myfyriwr
SELECT COUNT(*) AS nifer, mdd.disgrifiad_math_digwyddiad AS math_digwyddiad, mdd.cod_math_digwyddiad AS cod_math_digwyddiad FROM digwyddiadau_myfyriwr dm JOIN mathau_digwyddiad_cyfeirio mdd ON dm.cod_math_digwyddiad = mdd.cod_math_digwyddiad GROUP BY dm.cod_math_digwyddiad, mdd.disgrifiad_math_digwyddiad ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(cyfeiriadau_myfyrwyr.id_cyfeiriad_myfyriwr) AS nifer_myfyrwyr, m.cod_math_digwyddiad, m.disgrifiad_math_digwyddiad FROM cyfeiriadau_myfyrwyr JOIN mathau_digwyddiad_cyfeirio m ON cyfeiriadau_myfyrwyr.cod_math_cyfeiriad = m.cod_math_digwyddiad GROUP BY cyfeiriadau_myfyrwyr.cod_math_cyfeiriad, m.cod_math_digwyddiad, m.disgrifiad_math_digwyddiad ORDER BY nifer_myfyrwyr DESC LIMIT 1
SELECT cyflawniadau.manylion_cyflawniad, math_cyflawniad_cyfeirio.disgrifiad_math_cyflawniad FROM cyflawniadau JOIN math_cyflawniad_cyfeirio ON cyflawniadau.cod_math_cyflawniad = math_cyflawniad_cyfeirio.cod_math_cyflawniad
SELECT cyflawniadau.id_cyflawniad, cyflawniadau.manylion_cyflawniad, math_cyflawniad_cyfeirio.disgrifiad_math_cyflawniad FROM cyflawniadau JOIN math_cyflawniad_cyfeirio ON cyflawniadau.cod_math_cyflawniad = math_cyflawniad_cyfeirio.cod_math_cyflawniad
SELECT COUNT(DISTINCT t.id_athro) FROM dosbarthiadau t INNER JOIN myfyrwyr m ON t.id_myfyriwr = m.id_myfyriwr LEFT JOIN cyflawniadau c ON m.id_myfyriwr = c.id_myfyriwr WHERE c.id_cyflawniad IS NULL
SELECT COUNT(DISTINCT a.id_athro) FROM athrawon a WHERE a.id_athro NOT IN (SELECT DISTINCT d.id_athro FROM dosbarthiadau d JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr WHERE m.id_myfyriwr IN (SELECT id_myfyriwr FROM cyflawniadau))
SELECT t.dyddiad_trawsgrifiad, t.manylion_trawsgrifiad FROM trawsgrifiadau t
SELECT t.dyddiad_trawsgrifiad, t.manylion_trawsgrifiad FROM trawsgrifiadau t
SELECT cod_math_cyflawniad, manylion_cyflawniad, dyddiad_cyflawniad FROM cyflawniadau
SELECT cod_math_cyflawniad, manylion_cyflawniad, dyddiad_cyflawniad FROM cyflawniadau
SELECT dyddiad_ac_amser_dechrau_cadwn_ol, dyddiad_ac_amser_gorffen_cadwn_ol FROM cadwn_ol
SELECT c.id_cadwn_ol, c.dyddiad_ac_amser_dechrau_cadwn_ol, c.dyddiad_ac_amser_gorffen_cadwn_ol FROM cadwn_ol c
SELECT data_bywgraffyddol FROM myfyrwyr WHERE manylion_myfyriwr LIKE '%Suite%'
SELECT m.data_bywgraffyddol FROM myfyrwyr m WHERE m.manylion_myfyriwr LIKE '%Suite%'
SELECT t.manylion_athro, m.manylion_myfyriwr FROM dosbarthiadau t JOIN athrawon a ON t.id_athro = a.id_athro JOIN myfyrwyr m ON t.id_myfyriwr = m.id_myfyriwr
SELECT m.manylion_myfyriwr, a.manylion_athro FROM dosbarthiadau d JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr JOIN athrawon a ON d.id_athro = a.id_athro
SELECT COUNT(DISTINCT d.id_dosbarth) AS cyrsiau_fwyaf, a.manylion_athro AS enw_athro FROM dosbarthiadau d JOIN athrawon a ON d.id_athro = a.id_athro GROUP BY a.id_athro ORDER BY cyrsiau_fwyaf DESC LIMIT 1
SELECT a.id_athro, a.manylion_athro, COUNT(d.id_dosbarth) AS nifer_cyrsiau FROM athrawon a JOIN dosbarthiadau d ON a.id_athro = d.id_athro GROUP BY a.id_athro, a.manylion_athro ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT COUNT(DISTINCT c.id_cyfeiriad) AS cyrsiau, m.id_myfyriwr FROM cyfeiriadau_myfyrwyr c JOIN myfyrwyr m ON c.id_myfyriwr = m.id_myfyriwr GROUP BY m.id_myfyriwr ORDER BY cyrsiau DESC LIMIT 1
SELECT m.id_myfyriwr, COUNT(c.id_cyfeiriad_myfyriwr) AS nifer_cyrsiau FROM myfyrwyr m JOIN cyfeiriadau_myfyrwyr c ON m.id_myfyriwr = c.id_myfyriwr GROUP BY m.id_myfyriwr ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT m.id_myfyriwr, m.manylion_myfyriwr FROM myfyrwyr m INNER JOIN cyfeiriadau_myfyrwyr cm ON m.id_myfyriwr = cm.id_myfyriwr GROUP BY m.id_myfyriwr HAVING COUNT(DISTINCT cm.cod_math_cyfeiriad) = 2
SELECT m.id_myfyriwr, m.manylion_myfyriwr FROM myfyrwyr m JOIN cyfeiriadau_myfyrwyr cm ON m.id_myfyriwr = cm.id_myfyriwr JOIN mathau_cyfeiriad_cyfeirio mcm ON cm.cod_math_cyfeiriad = mcm.cod_math_cyfeiriad GROUP BY m.id_myfyriwr HAVING COUNT(DISTINCT cm.cod_math_cyfeiriad) = 2
SELECT cod_math_cadwn_ol, disgrifiad_math_cadwn_ol FROM cadwn_ol GROUP BY cod_math_cadwn_ol ORDER BY COUNT(*) ASC LIMIT 1
SELECT cod_math_cadwn_ol, disgrifiad_math_cadwn_ol FROM math_cadwn_ol_cyfeirio GROUP BY cod_math_cadwn_ol ORDER BY COUNT(*) DESC LIMIT 1
SELECT m.data_bywgraffyddol, m.manylion_myfyriwr FROM myfyrwyr m JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr WHERE b.swm_benthyciad > (SELECT AVG(swm_benthyciad) FROM benthyciadau_myfyriwr)
SELECT m.data_bywgraffyddol, m.manylion_myfyriwr FROM myfyrwyr m JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr WHERE b.swm_benthyciad > (SELECT AVG(swm_benthyciad) FROM benthyciadau_myfyriwr)
SELECT MIN(b.dyddiad_benthyciad) AS dyddiad_cynharaf FROM benthyciadau_myfyriwr b
SELECT MIN(b.dyddiad_benthyciad) AS dyddiad_cynharaf FROM benthyciadau_myfyriwr b
SELECT m.data_bywgraffyddol FROM myfyrwyr m JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr ORDER BY b.swm_benthyciad ASC LIMIT 1
SELECT m.data_bywgraffyddol FROM myfyrwyr m JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr ORDER BY b.swm_benthyciad ASC LIMIT 1
SELECT t.dyddiad_trawsgrifiad FROM trawsgrifiadau t JOIN benthyciadau_myfyriwr b ON t.id_myfyriwr = b.id_myfyriwr WHERE b.swm_benthyciad = (SELECT MAX(swm_benthyciad) FROM benthyciadau_myfyriwr)
SELECT t.dyddiad_trawsgrifiad FROM trawsgrifiadau t JOIN benthyciadau_myfyriwr b ON t.id_myfyriwr = b.id_myfyriwr ORDER BY b.swm_benthyciad DESC LIMIT 1
SELECT DISTINCT a.manylion_athro FROM athrawon a JOIN dosbarthiadau d ON a.id_athro = d.id_athro JOIN trawsgrifiadau t ON d.id_myfyriwr = t.id_myfyriwr ORDER BY t.dyddiad_trawsgrifiad ASC LIMIT 1
SELECT a.manylion_athro FROM athrawon a JOIN dosbarthiadau d ON a.id_athro = d.id_athro JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr JOIN trawsgrifiadau t ON m.id_myfyriwr = t.id_myfyriwr WHERE t.dyddiad_trawsgrifiad = ( SELECT MIN(t2.dyddiad_trawsgrifiad) FROM trawsgrifiadau t2 JOIN myfyrwyr m2 ON t2.id_myfyriwr = m2.id_myfyriwr JOIN dosbarthiadau d2 ON m2.id_myfyriwr = d2.id_myfyriwr WHERE d2.id_athro = a.id_athro )
SELECT m.id_myfyriwr, SUM(b.swm_benthyciad) AS cyfanswm_benthyciad FROM myfyrwyr m JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr GROUP BY m.id_myfyriwr
SELECT m.id_myfyriwr, m.data_bywgraffol, SUM(b.swm_benthyciad) AS cyfanswm_benthyciad FROM myfyrwyr m LEFT JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr GROUP BY m.id_myfyriwr, m.data_bywgraffol
SELECT m.id_myfyriwr, m.data_bywgraffyddol, COUNT(c.id_cyfeiriad_myfyriwr) AS cyfrif_cyrsiau FROM myfyrwyr m LEFT JOIN cyfeiriadau_myfyrwyr c ON m.id_myfyriwr = c.id_myfyriwr GROUP BY m.id_myfyriwr, m.data_bywgraffyddol
SELECT m.id_myfyriwr, m.data_bywgraffyddol, COUNT(c.id_cyfeiriad_myfyriwr) AS nifer_cyrsiau FROM myfyrwyr m LEFT JOIN cyfeiriadau_myfyrwyr c ON m.id_myfyriwr = c.id_myfyriwr GROUP BY m.id_myfyriwr
SELECT COUNT(*) FROM cadwn_ol
SELECT COUNT(*) FROM cadwn_ol
SELECT m.cod_math_cyfeiriad, m.disgrifiad_math_cyfeiriad FROM mathau_cyfeiriad_cyfeirio m JOIN cyfeiriadau_myfyrwyr c ON m.cod_math_cyfeiriad = c.cod_math_cyfeiriad GROUP BY m.cod_math_cyfeiriad ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_math_cyfeiriad, disgrifiad_math_cyfeiriad FROM mathau_cyfeiriad_cyfeirio GROUP BY cod_math_cyfeiriad ORDER BY COUNT(*) DESC LIMIT 1
SELECT m.data_bywgraffyddol FROM myfyrwyr m WHERE m.id_myfyriwr IN (SELECT DISTINCT id_myfyriwr FROM digwyddiadau_myfyriwr) AND m.id_myfyriwr NOT IN (SELECT DISTINCT id_myfyriwr FROM benthyciadau_myfyriwr)
SELECT m.data_bywgraffyddol FROM myfyrwyr m WHERE m.id_myfyriwr IN (SELECT DISTINCT id_myfyriwr FROM digwyddiadau_myfyriwr) AND m.id_myfyriwr NOT IN (SELECT DISTINCT id_myfyriwr FROM benthyciadau_myfyriwr)
SELECT c.dyddiad_o, c.dyddiad_tan FROM cyfeiriadau_myfyrwyr c INNER JOIN trawsgrifiadau t ON c.id_myfyriwr = t.id_myfyriwr GROUP BY c.id_myfyriwr HAVING COUNT(t.id_trawsgrifiad) = 2
SELECT c.dyddiad_o, c.dyddiad_tan FROM cyfeiriadau_myfyrwyr c JOIN trawsgrifiadau t ON c.id_myfyriwr = t.id_myfyriwr GROUP BY c.id_myfyriwr HAVING COUNT(t.id_trawsgrifiad) = 2
SELECT DISTINCT dyddiad_ac_amser_dechrau_cadwn_ol FROM cadwn_ol
SELECT DISTINCT dyddiad_ac_amser_dechrau_cadwn_ol FROM cadwn_ol
SELECT enw FROM awdur
SELECT enw FROM awdur
SELECT enw, cyfeiriad FROM cleient
SELECT enw, cyfeiriad FROM cleient
SELECT teitl, isbn, pris_gwerthu FROM llyfr
SELECT teitl, isbn, pris_gwerthu FROM llyfr
SELECT COUNT(*) FROM llyfr
SELECT COUNT(*) FROM llyfr
SELECT COUNT(*) FROM awdur
SELECT COUNT(*) FROM awdur
SELECT COUNT(*) FROM cleient
SELECT COUNT(*) FROM cleient
SELECT enw, cyfeiriad FROM cleient ORDER BY enw
SELECT enw, cyfeiriad FROM cleient ORDER BY enw
SELECT l.teitl, a.enw FROM llyfr l JOIN awdur a ON l.awdur = a.id_awdur
SELECT l.teitl, l.awdur FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn
SELECT a.id_archeb, c.enw FROM archebion a JOIN cleient c ON a.id_cleient = c.id_cleient
SELECT a.id_archeb, c.enw FROM archebion a JOIN cleient c ON a.id_cleient = c.id_cleient
SELECT a.enw, COUNT(l.isbn) AS nifer_llyfrau FROM awdur a JOIN llyfr_awdur la ON a.id_awdur = la.awdur JOIN llyfr l ON la.isbn = l.isbn GROUP BY a.id_awdur, a.enw
SELECT a.enw, COUNT(l.isbn) AS nifer_lyfrau FROM awdur a JOIN llyfr_awdur la ON a.id_awdur = la.awdur JOIN llyfr l ON la.isbn = l.isbn GROUP BY a.id_awdur, a.enw
SELECT l.isbn, COUNT(al.id_archeb) AS nifer_archebion FROM llyfr l LEFT JOIN archeb_lyfrau al ON l.isbn = al.isbn GROUP BY l.isbn
SELECT l.isbn, COUNT(al.isbn) AS nifer_archebion FROM llyfr l LEFT JOIN archeb_lyfrau al ON l.isbn = al.isbn GROUP BY l.isbn
SELECT l.isbn, SUM(al.swm) AS cyfanswm FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn GROUP BY l.isbn
SELECT l.isbn, SUM(al.swm) AS cyfanswm FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn GROUP BY l.isbn
SELECT l.teitl FROM llyfr l JOIN archeb_lyfru al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb GROUP BY l.isbn ORDER BY COUNT(*) DESC LIMIT 1
SELECT l.teitl FROM llyfr l JOIN archeb_lyfru al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb GROUP BY l.isbn ORDER BY COUNT(*) DESC LIMIT 1
SELECT l.teitl, l.pris_prynu FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN cleient c ON al.id_archeb = c.id_cleient ORDER BY al.swm DESC LIMIT 1
SELECT l.teitl, l.pris_prynu FROM llyfr l JOIN archeb_lyfru al ON l.isbn = al.isbn JOIN cleient c ON al.id_archeb = c.id_cleient GROUP BY l.isbn ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT l.teitl FROM llyfr l JOIN archeb_lyflu al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb
SELECT DISTINCT l.teitl FROM llyfr l JOIN archeb_lyflu al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb WHERE a.dyddiad_dod_i_ben IS NOT NULL
SELECT DISTINCT c.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient
SELECT DISTINCT c.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient
SELECT c.enw, COUNT(a.id_archeb) AS nifer_archebion FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient
SELECT c.enw, COUNT(a.id_archeb) AS nifer_archebu FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient, c.enw
SELECT c.enw FROM cleient c JOIN (SELECT id_cleient, COUNT(*) AS cyfanswm FROM archebion GROUP BY id_cleient) a ON c.id_cleient = a.id_cleient ORDER BY a.cyfanswm DESC LIMIT 1
SELECT c.enw FROM cleient c JOIN (SELECT id_cleient, COUNT(*) AS cyfanswm FROM archebion GROUP BY id_cleient ORDER BY cyfanswm DESC LIMIT 1) AS top_archebion ON c.id_cleient = top_archebion.id_cleient
SELECT c.enw, COUNT(al.isbn) AS cyfanswm_llyfrau FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb GROUP BY c.id_cleient, c.enw
SELECT c.enw, COUNT(al.isbn) AS cyfanswm_llyfrau FROM cleient c LEFT JOIN archebion a ON c.id_cleient = a.id_cleient LEFT JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb GROUP BY c.id_cleient, c.enw
SELECT c.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb GROUP BY c.id_cleient ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb GROUP BY c.id_cleient ORDER BY COUNT(*) DESC LIMIT 1
SELECT teitl FROM llyfr WHERE isbn NOT IN (SELECT isbn FROM archeb_lyfrau)
SELECT l.teitl FROM llyfr l WHERE l.isbn NOT IN (SELECT isbn FROM archeb_lyfrau)
SELECT enw FROM cleient WHERE id_cleient NOT IN (SELECT DISTINCT id_cleient FROM archebion)
SELECT enw FROM cleient WHERE id_cleient NOT IN (SELECT DISTINCT id_cleient FROM archebion)
SELECT MAX(pris_gwerthu) AS pris_gwerthu_uchaf, MIN(pris_gwerthu) AS pris_gwerthu_isaf FROM llyfr
SELECT MIN(pris_gwerthu) AS pris_gwerthu_isaf, MAX(pris_gwerthu) AS bris_gwerthu_uchaf FROM llyfr
SELECT AVG(pris_prynu) AS pris_prynu_cyfartalog, AVG(pris_gwerthu) AS pris_gwerthu_cyfartalog FROM llyfr
SELECT AVG(pris_prynu) AS cyfart_pris_prynu, AVG(pris_gwerthu) AS cyfart_pris_gwerthu FROM llyfr
SELECT MAX(pris_prynu - pris_gwerthu) FROM llyfr
SELECT MAX(pris_prynu - pris_gwerthu) FROM llyfr
SELECT teitl FROM llyfr WHERE pris_gwerthu > (SELECT AVG(pris_gwerthu) FROM llyfr)
SELECT teitl FROM llyfr WHERE pris_gwerthu > (SELECT AVG(pris_gwerthu) FROM llyfr)
SELECT teitl FROM llyfr ORDER BY pris_gwerthu LIMIT 1
SELECT DISTINCT l.teitl FROM llyfr l JOIN (SELECT MIN(pris_gwerthu) AS min_price FROM llyfr) sub ON l.pris_gwerthu = sub.min_price
SELECT teitl FROM llyfr WHERE pris_prynu = (SELECT MAX(pris_prynu) FROM llyfr)
SELECT teitl FROM llyfr ORDER BY pris_prynu DESC LIMIT 1
SELECT AVG(l.pris_gwerthu) FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN cleient c ON la.awdur = (SELECT id_awdur FROM awdur WHERE enw = 'George Orwell') WHERE la.awdur = c.id_awdur
SELECT AVG(l.pris_gwerthu) FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE a.enw = 'George Orwell'
SELECT l.pris_gwerthu FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE a.enw = 'Plato'
SELECT l.pris_gwerthu FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE a.enw = 'Plato'
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN cleient c ON la.awdur = (SELECT id_awdur FROM awdur WHERE enw = 'George Orwell') WHERE l.pris_gwerthu = ( SELECT MIN(l2.pris_gwerthu) FROM llyfr l2 JOIN llyfr_awdur la2 ON l2.isbn = la2.isbn JOIN cleient c2 ON la2.awdur = (SELECT id_awdur FROM awdur WHERE enw = 'George Orwell') WHERE l2.pris_gwerthu IS NOT NULL )
SELECT teitl FROM llyfr WHERE awdur = (SELECT id_awdur FROM awdur WHERE enw = 'George Orwell') ORDER BY pris_gwerthu ASC LIMIT 1
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN cleient c ON la.awdur = (SELECT id_awdur FROM awdur WHERE enw = 'Plato') WHERE l.pris_prynu < (SELECT AVG(pris_gwerthu) FROM llyfr)
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN cleient c ON la.awdur = (SELECT id_awdur FROM awdur WHERE enw = 'Plato') WHERE l.pris_gwerthu < (SELECT AVG(pris_gwerthu) FROM llyfr)
SELECT awdur FROM llyfr WHERE teitl = 'Balchder a Rhagfarn'
SELECT awdur FROM llyfr WHERE teitl = 'Balchder a Rhagfarn'
SELECT DISTINCT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE a.enw LIKE '%Plato%'
SELECT DISTINCT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE a.enw LIKE '%Plato%'
SELECT COUNT(*) FROM archebion JOIN archeb_lyfrau ON archebion.id_archeb = archeb_lyfrau.id_archeb JOIN llyfr ON archeb_lyfrau.isbn = llyfr.isbn WHERE llyfr.teitl = 'Balchder a Rhagfarn'
SELECT COUNT(*) FROM archebion JOIN archeb_lyfrau ON archebion.id_archeb = archeb_lyfrau.id_archeb JOIN llyfr ON archeb_lyfrau.isbn = llyfr.isbn WHERE llyfr.teitl = 'Balchder a Rhagfarn'
SELECT DISTINCT a.id_archeb FROM archebion a JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb JOIN llyfr l ON al.isbn = l.isbn WHERE l.teitl IN ('Balchder a Rhagfarn', 'Y Tywysog Bach')
SELECT DISTINCT a.id_archeb FROM archebion a JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb JOIN llyfr l ON al.isbn = l.isbn WHERE l.teitl IN ('Balchder', 'Rhagfarn', 'Y Tywysog Bach') GROUP BY a.id_archeb HAVING COUNT(DISTINCT l.teitl) = 3
SELECT DISTINCT l.isbn FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb JOIN llyfr l ON al.isbn = l.isbn WHERE c.enw IN ('Peter Doe', 'James Smith')
SELECT DISTINCT l.isbn FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb JOIN llyfr l ON al.isbn = l.isbn WHERE c.enw IN ('Peter Doe', 'James Smith')
SELECT DISTINCT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE c.enw = 'Peter Doe' AND l.isbn NOT IN ( SELECT al2.isbn FROM archeb_lyfrau al2 JOIN archebion a2 ON al2.id_archeb = a2.id_archeb JOIN cleient c2 ON a2.id_cleient = c2.id_cleient WHERE c2.enw = 'James Smith' )
SELECT DISTINCT l.teitl FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb JOIN llyfr l ON al.isbn = l.isbn WHERE c.enw = 'Peter Doe' AND l.isbn NOT IN ( SELECT isbn FROM cleient c2 JOIN archebion a2 ON c2.id_cleient = a2.id_cleient JOIN archeb_lyfrau al2 ON a2.id_archeb = al2.id_archeb WHERE c2.enw = 'James Smith' )
SELECT DISTINCT c.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb JOIN llyfr l ON al.isbn = l.isbn WHERE l.teitl = 'Balchder a Rhagfarn'
SELECT c.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb JOIN llyfr l ON al.isbn = l.isbn WHERE l.teitl IN ('Balchder', 'Rhagfarn')
SELECT COUNT(*) FROM llyfr
SELECT teitl FROM llyfr ORDER BY sain DESC
SELECT teitl FROM llyfr ORDER BY tudalennau DESC
SELECT math, rhyddhau FROM llyfr
SELECT id_llyfr, MAX(penodau) AS nifer_fwyaf, MIN(penodau) AS nifer_leiaf FROM llyfr GROUP BY id_llyfr
SELECT teitl FROM llyfr WHERE math <> 'Bardd'
SELECT AVG(sgor) FROM adolygiad
SELECT teitl, sgor FROM llyfr l JOIN adolygiad a ON l.id_llyfr = a.id_llyfr
SELECT sgor FROM adolygiad WHERE id_llyfr IN (SELECT id_llyfr FROM llyfr ORDER BY penodau DESC LIMIT 1)
SELECT adolygiad.safle FROM adolygiad JOIN llyfr ON adolygiad.id_llyfr = llyfr.id_llyfr ORDER BY llyfr.tudalennau ASC LIMIT 1
SELECT l.teitl FROM llyfr l JOIN adolygiad a ON l.id_llyfr = a.id_llyfr ORDER BY a.safle DESC LIMIT 1
SELECT AVG(a.darllenwyr_mewn_miliynau) FROM adolygiad a JOIN llyfr l ON a.id_llyfr = l.id_llyfr WHERE l.math = 'Nofel'
SELECT math, COUNT(*) AS n_llyfrau FROM llyfr GROUP BY math
SELECT math FROM llyfr GROUP BY math ORDER BY COUNT(*) DESC LIMIT 1
SELECT llyfr.teitl, llyfr.math FROM llyfr JOIN adolygiad ON llyfr.id_llyfr = adolygiad.id_llyfr GROUP BY llyfr.id_llyfr HAVING COUNT(*) >= 3
SELECT l.teitl FROM llyfr l JOIN adolygiad a ON l.id_llyfr = a.id_llyfr ORDER BY a.sgor DESC
SELECT l.teitl, l.sain FROM llyfr l JOIN adolygiad a ON l.id_llyfr = a.id_llyfr ORDER BY a.darllenwyr_mewn_miliynau DESC
SELECT COUNT(*) FROM llyfr WHERE id_llyfr NOT IN (SELECT DISTINCT id_llyfr FROM adolygiad)
SELECT DISTINCT math FROM llyfr WHERE penodau > 75 OR penodau < 50
SELECT COUNT(DISTINCT math) FROM llyfr
SELECT llyfr.math, llyfr.teitl FROM llyfr WHERE llyfr.id_llyfr NOT IN (SELECT id_llyfr FROM adolygiad)
SELECT COUNT(*) FROM cwsmer
SELECT COUNT(*) FROM cwsmer
SELECT enw FROM cwsmer ORDER BY lefel_aelodaeth DESC
SELECT enw FROM cwsmer ORDER BY lefel_aelodaeth DESC
SELECT cenedligrwydd, credyd_cerdyn FROM cwsmer
SELECT cenedligrwydd, credyd_cerdyn FROM cwsmer
SELECT enw FROM cwsmer WHERE cenedligrwydd IN ('Lloegr', 'Awstralia')
SELECT enw FROM cwsmer WHERE cenedligrwydd IN ('Lloegr', 'Awstralia')
SELECT AVG(c.credyd_cerdyn) FROM cwsmer c WHERE c.lefel_aelodaeth > 1
SELECT AVG(c.credyd_cerdyn) FROM cwsmer c WHERE c.lefel_aelodaeth > 1
SELECT c.credyd_cerdyn FROM cwsmer c JOIN ( SELECT id_cwsmer, MAX(lefel_aelodaeth) AS max_lefel FROM cwsmer GROUP BY id_cwsmer ) sub ON c.id_cwsmer = sub.id_cwsmer WHERE c.lefel_aelodaeth = sub.max_lefel
SELECT c.credyd_cerdyn FROM cwsmer c JOIN archeb_cwsmer ac ON c.id_cwsmer = ac.id_cwsmer ORDER BY c.lefel_aelodaeth DESC LIMIT 1
SELECT cenedligrwydd, COUNT(*) AS nifer_cwsmeriaid FROM cwsmer GROUP BY cenedligrwydd
SELECT cenedligrwydd, COUNT(*) AS nifer_cwsmeriaid FROM cwsmer GROUP BY cenedligrwydd
SELECT cenedligrwydd FROM cwsmer GROUP BY cenedligrwydd ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.cenedligrwydd FROM cwsmer c GROUP BY c.cenedligrwydd ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT cenedligrwydd FROM cwsmer WHERE credyd_cerdyn < 50 OR credyd_cerdyn > 75
SELECT DISTINCT c.id_cangen FROM cwsmer c JOIN archeb_cwsmer ac ON c.id_cwsmer = ac.id_cwsmer JOIN cangen ca ON ac.id_cangen = ca.id_cangen WHERE c.credyd_cerdyn > 50 AND c.credyd_cerdyn < 75
SELECT c.enw AS enw_cwsmer, ac.enw_saig AS enw_seig FROM cwsmer c JOIN archeb_cwsmer ac ON c.id_cwsmer = ac.id_cwsmer
SELECT c.enw, ac.enw_saig FROM cwsmer c JOIN archeb_cwsmer ac ON c.id_cwsmer = ac.id_cwsmer
SELECT c.enw AS enw_cwsmer, ac.enw_saig AS enw_saig FROM cwsmer c JOIN archeb_cwsmer ac ON c.id_cwsmer = ac.id_cwsmer ORDER BY ac.maint DESC
SELECT c.enw AS enw_cwsmer, ac.enw_saig, ac.maint FROM archeb_cwsmer ac JOIN cwsmer c ON ac.id_cwsmer = c.id_cwsmer ORDER BY ac.maint DESC
SELECT c.enw, SUM(ac.maint) AS cyfanswm_meintiau FROM cwsmer c JOIN archeb_cwsmer ac ON c.id_cwsmer = ac.id_cwsmer GROUP BY c.id_cwsmer, c.enw
SELECT c.enw, SUM(ac.maint) AS cyfanswm_meintiau FROM cwsmer c JOIN archeb_cwsmer ac ON c.id_cwsmer = ac.id_cwsmer GROUP BY c.id_cwsmer, c.enw
SELECT c.enw FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer GROUP BY c.id_cwsmer HAVING SUM(a.maint) > 1
SELECT c.enw FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer GROUP BY c.id_cwsmer HAVING SUM(a.maint) > 1
SELECT DISTINCT rheolwr FROM cangen
SELECT c.reolwr FROM cangen c GROUP BY c.reolwr HAVING COUNT(*) > 1
SELECT enw FROM cwsmer WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archeb_cwsmer)
SELECT enw FROM cwsmer WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archeb_cwsmer)
SELECT COUNT(*) FROM aelod
SELECT a.enw FROM aelod a ORDER BY a.oedran DESC
SELECT enw, cenedligrwydd FROM aelod
SELECT enw FROM aelod WHERE cenedligrwydd <> 'Lloegr'
SELECT enw FROM aelod WHERE oedran = 19 OR oedran = 20
SELECT enw FROM aelod ORDER BY oedran DESC LIMIT 1
SELECT cenedligrwydd, COUNT(*) AS nifer_aelodau FROM aelod GROUP BY cenedligrwydd
SELECT cenedligrwydd FROM aelod GROUP BY cenedligrwydd ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT a.cenedligrwydd FROM aelod a JOIN arweinydd_clwb ac ON a.id_aelod = ac.id_aelod GROUP BY a.cenedligrwydd HAVING COUNT(*) >= 2
SELECT a.enw, c.enw_clwb FROM arweinydd_clwb ac JOIN aelod a ON ac.id_aelod = a.id_aelod JOIN clwb c ON ac.id_clwb = c.id_clwb
SELECT DISTINCT a.enw FROM aelod a JOIN arweinydd_clwb ac ON a.id_aelod = ac.id_aelod JOIN clwb c ON ac.id_clwb = c.id_clwb WHERE c.safle_cyffredinol > 100
SELECT DISTINCT c.enw_clwb, a.enw FROM clwb c JOIN arweinydd_clwb ac ON c.id_clwb = ac.id_clwb JOIN aelod a ON ac.id_aelod = a.id_aelod WHERE ac.blwyddyn_ymuno < '2018'
SELECT a.enw FROM clwb c JOIN arweinydd_clwb ac ON c.id_clwb = ac.id_clwb JOIN aelod a ON ac.id_aelod = a.id_aelod WHERE c.enw_clwb = 'Houston'
SELECT enw FROM aelod WHERE id_aelod NOT IN (SELECT id_aelod FROM arweinydd_clwb)
SELECT DISTINCT a.cenedligrwydd FROM aelod a JOIN arweinydd_clwb ac ON a.id_aelod = ac.id_aelod JOIN clwb c ON ac.id_clwb = c.id_clwb WHERE a.oedran > 22 OR a.oedran < 19
SELECT AVG(a.oedran) FROM aelod a JOIN arweinydd_clwb ac ON a.id_aelod = ac.id_aelod
SELECT enw_clwb FROM clwb WHERE enw_clwb LIKE '%state%'
SELECT DISTINCT a.enw_is_set_dogfen FROM aelodau_is_set_dogfen a JOIN is_setiau_dogfen i ON a.id_is_set_dogfen = i.id_is_set_dogfen JOIN dogfennau_mewn_casgliadau d ON a.id_gwrthrych_dogfen = d.id_gwrthrych_dogfen JOIN casgliadau c ON d.id_casgliad = c.id_casgliad
SELECT enw_is_set_casgliad FROM is_setiau_casgliad
SELECT m.manylion_is_set_casgliad FROM is_setiau_casgliad m JOIN aelodau_is_set_casgliad a ON m.id_is_set_casgliad = a.id_is_set_casgliad WHERE m.enw_is_set_casgliad = 'Prif gasgliad'
SELECT c.enw_casgliad, c.disgrifiad_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad asc ON c.id_casgliad = asc.id_casgliad JOIN is_setiau_casgliad isc ON asc.id_is_set_casgliad = isc.id_is_set_casgliad WHERE isc.enw_is_set_casgliad = 'Prif gasgliad'
SELECT DISTINCT i.enw_is_set_dogfen FROM is_setiau_dogfen i JOIN aelodau_is_set_dogfen a ON i.id_is_set_dogfen = a.id_is_set_dogfen
SELECT enw_is_set_dogfen FROM is_setiau_dogfen
SELECT manylion_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT manylion_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen
SELECT DISTINCT id_gwrthrych_dogfen FROM gwrthrychau_dogfen
SELECT gwrthrych_dogfen_rhiant.enw_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen JOIN is_setiau_dogfen ON gwrthrychau_dogfen.id_gwrthrych_dogfen = aelodau_is_set_dogfen.id_gwrthrych_dogfen JOIN aelodau_is_set_dogfen ON gwrthrychau_dogfen.id_gwrthrych_dogfen = aelodau_is_set_dogfen.id_gwrthrych_dogfen WHERE gwrthrychau_dogfen.perchennog = 'Marlin'
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT g.perchennog FROM gwrthrychau_dogfen g JOIN dogfennau_mewn_casgliadau d ON g.id_gwrthrych_dogfen = d.id_gwrthrych_dogfen JOIN casgliadau c ON d.id_casgliad = c.id_casgliad WHERE c.disgrifiad_casgliad = 'Casgliad Braeden'
SELECT DISTINCT g.perchennog FROM gwrthrychau_dogfen g JOIN dogfennau_mewn_casgliadau d ON g.id_gwrthrych_dogfen = d.id_gwrthrych_dogfen JOIN casgliadau c ON d.id_casgliad = c.id_casgliad JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad JOIN is_setiau_casgliad i ON a.id_is_set_casgliad = i.id_is_set_casgliad WHERE i.enw_is_set_casgliad = 'Casgliad Braeden'
SELECT DISTINCT p.perchennog FROM gwrthrychau_dogfen g JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen_cysylltiedig JOIN is_setiau_dogfen i ON a.id_is_set_dogfen = i.id_is_set_dogfen WHERE g.id_gwrthrych_dogfen_rhiant = ( SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin' )
SELECT DISTINCT g.perchennog FROM gwrthrychau_dogfen g JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen_cysylltiedig JOIN is_setiau_dogfen i ON a.id_is_set_dogfen = i.id_is_set_dogfen WHERE g.perchennog = 'Marlin'
SELECT DISTINCT disgrifiad FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NOT NULL
SELECT DISTINCT g.disgrifiad FROM gwrthrychau_dogfen g JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen_cysylltiedig WHERE g.id_gwrthrych_dogfen_rhiant IS NOT NULL
SELECT COUNT(*) FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT COUNT(*) FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NULL
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NULL
SELECT g.perchennog, COUNT(d.id_gwrthrych_dogfen) AS nifer FROM gwrthrychau_dogfen g JOIN dogfennau_mewn_casgliadau dm ON g.id_gwrthrych_dogfen = dm.id_gwrthrych_dogfen JOIN aelodau_is_set_dogfen ad ON dm.id_gwrthrych_dogfen = ad.id_gwrthrych_dogfen_cysylltiedig JOIN is_setiau_dogfen isd ON ad.id_is_set_dogfen = isd.id_is_set_dogfen WHERE g.id_gwrthrych_dogfen_rhiant IS NOT NULL GROUP BY g.perchennog, g.id_gwrthrych_dogfen
SELECT g.id_gwrthrych_dogfen_rhiant, COUNT(d.id_gwrthrych_dogfen) AS nifer_dogfennau_plentyn FROM gwrthrychau_dogfen g JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen_rhiant = a.id_gwrthrych_dogfen_cysylltiedig JOIN aelodau_is_set_dogfen d ON g.id_gwrthrych_dogfen = d.id_gwrthrych_dogfen GROUP BY g.id_gwrthrych_dogfen_rhiant
SELECT enw_casgliad FROM casgliadau
SELECT enw_casgliad FROM casgliadau
SELECT disgrifiad_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau'
SELECT DISTINCT c.disgrifiad_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad asc ON c.id_casgliad = asc.id_casgliad JOIN is_setiau_casgliad isc ON asc.id_is_set_casgliad = isc.id_is_set_casgliad WHERE isc.enw_is_set_casgliad = 'Gorau'
SELECT c.enw_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad ac ON c.id_casgliad = ac.id_casgliad JOIN is_setiau_casgliad isc ON ac.id_is_set_casgliad = isc.id_is_set_casgliad WHERE isc.enw_is_set_casgliad = 'Braf'
SELECT DISTINCT c.enw_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad ac ON c.id_casgliad = ac.id_casgliad JOIN is_setiau_casgliad isc ON ac.id_is_set_casgliad = isc.id_is_set_casgliad WHERE isc.enw_is_set_casgliad = 'Braf'
SELECT enw_casgliad FROM casgliadau WHERE id_casgliad_rhiant IS NULL
SELECT c.enw_casgliad FROM casgliadau c WHERE c.id_casgliad_rhiant IS NULL
SELECT DISTINCT g.perchennog, g.disgrifiad, g.manylion_eraill FROM gwrthrychau_dogfen g JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen_cysylltiedig GROUP BY g.id_gwrthrych_dogfen HAVING COUNT(DISTINCT a.id_is_set_dogfen) > 1
SELECT DISTINCT g.id_gwrthrych_dogfen FROM gwrthrychau_dogfen g JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen_cysylltiedig GROUP BY g.id_gwrthrych_dogfen HAVING COUNT(*) > 1
SELECT COUNT(*) FROM casgliadau c INNER JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig INNER JOIN is_setiau_casgliad i ON a.id_is_set_casgliad = i.id_is_set_casgliad WHERE c.enw_casgliad = 'Gorau' AND i.enw_is_set_casgliad = 'plentyn'
SELECT COUNT(*) FROM aelodau_is_set_casgliad WHERE id_casgliad_cysylltiedig IN (SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau')
SELECT DISTINCT g.disgrifiad FROM gwrthrychau_dogfen g JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen_cysylltiedig JOIN gwrthrychau_dogfen r ON a.id_gwrthrych_dogfen = r.id_gwrthrych_dogfen WHERE r.perchennog = 'Ransom'
SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_gwrthrych_dogfen_cysylltiedig IN (SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE perchennog = 'Ransom')
SELECT id_is_set_casgliad, enw_is_set_casgliad, COUNT(id_casgliad) AS nifer_casgliadau FROM aelodau_is_set_casgliad GROUP BY id_is_set_casgliad, enw_is_set_casgliad
SELECT id_is_set_casgliad, enw_is_set_casgliad, COUNT(id_casgliad) AS nifer_casgliadau FROM aelodau_is_set_casgliad GROUP BY id_is_set_casgliad, enw_is_set_casgliad
SELECT d.enw_is_set_dogfen, COUNT(a.id_gwrthrych_dogfen_cysylltiedig) AS nifer_plant FROM is_setiau_dogfen d JOIN aelodau_is_set_dogfen a ON d.id_is_set_dogfen = a.id_is_set_dogfen GROUP BY d.id_is_set_dogfen ORDER BY nifer_plant DESC LIMIT 1
SELECT g.id_gwrthrych_dogfen, COUNT(a.id_gwrthrych_dogfen_cysylltiedig) AS nifer_plant FROM gwrthrychau_dogfen g LEFT JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen_cysylltiedig GROUP BY g.id_gwrthrych_dogfen
SELECT d.enw_is_set_dogfen, COUNT(a.id_gwrthrych_dogfen_cysylltiedig) AS nifer_dogfennau_cysylltiedig FROM is_setiau_dogfen d JOIN aelodau_is_set_dogfen a ON d.id_is_set_dogfen = a.id_is_set_dogfen GROUP BY d.id_is_set_dogfen, d.enw_is_set_dogfen ORDER BY nifer_dogfennau_cysylltiedig ASC LIMIT 1
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen GROUP BY id_gwrthrych_dogfen ORDER BY COUNT(*) ASC LIMIT 1
SELECT id_is_set_dogfen, enw_is_set_dogfen, COUNT(*) AS nifer_dogfennau FROM aelodau_is_set_dogfen GROUP BY id_is_set_dogfen, enw_is_set_dogfen HAVING COUNT(*) BETWEEN 2 AND 4
SELECT d.id_gwrthrych_dogfen, COUNT(ad.id_gwrthrych_dogfen_cysylltiedig) AS faint_o_eitemau_cysylltiedig FROM gwrthrychau_dogfen d JOIN aelodau_is_set_dogfen ad ON d.id_gwrthrych_dogfen = ad.id_gwrthrych_dogfen GROUP BY d.id_gwrthrych_dogfen HAVING COUNT(ad.id_gwrthrych_dogfen_cysylltiedig) BETWEEN 2 AND 4
SELECT DISTINCT g.perchennog FROM gwrthrychau_dogfen g JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen_cysylltiedig JOIN is_setiau_dogfen i ON a.id_is_set_dogfen = i.id_is_set_dogfen WHERE i.enw_is_set_dogfen = 'Braeden'
SELECT DISTINCT p.perchennog FROM gwrthrychau_dogfen d JOIN aelodau_is_set_dogfen a ON d.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen_cysylltiedig JOIN is_setiau_dogfen s ON a.id_is_set_dogfen = s.id_is_set_dogfen JOIN gwrthrychau_dogfen d2 ON s.id_is_set_dogfen = ( SELECT id_is_set_dogfen FROM aelodau_is_set_dogfen WHERE id_gwrthrych_dogfen = d2.id_gwrthrych_dogfen ) WHERE d.perchennog = 'Braeden'
SELECT DISTINCT i.enw_is_set_dogfen FROM is_setiau_dogfen i JOIN aelodau_is_set_dogfen a ON i.id_is_set_dogfen = a.id_is_set_dogfen JOIN gwrthrychau_dogfen g ON a.id_gwrthrych_dogfen = g.id_gwrthrych_dogfen WHERE g.perchennog = 'Braeden'
SELECT DISTINCT i.enw_is_set_dogfen FROM is_setiau_dogfen i JOIN aelodau_is_set_dogfen a ON i.id_is_set_dogfen = a.id_is_set_dogfen JOIN gwrthrychau_dogfen g ON a.id_gwrthrych_dogfen = g.id_gwrthrych_dogfen WHERE g.perchennog = 'Braeden'
SELECT id_is_set_dogfen, enw_is_set_dogfen, COUNT(id_gwrthrych_dogfen) AS nifer_dogfennau FROM aelodau_is_set_dogfen GROUP BY id_is_set_dogfen, enw_is_set_dogfen
SELECT id_is_set_dogfen, enw_is_set_dogfen, COUNT(DISTINCT id_gwrthrych_dogfen) AS nifer_dogfennau FROM is_setiau_dogfen JOIN aelodau_is_set_dogfen ON is_setiau_dogfen.id_is_set_dogfen = aelodau_is_set_dogfen.id_is_set_dogfen GROUP BY id_is_set_dogfen
SELECT id_is_set_dogfen, enw_is_set_dogfen, COUNT(DISTINCT id_gwrthrych_dogfen) AS nifer_dogfennau FROM aelodau_is_set_dogfen GROUP BY id_is_set_dogfen ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT id_is_set_dogfen, enw_is_set_dogfen, COUNT(DISTINCT id_gwrthrych_dogfen) AS nifer_dogfennau FROM aelodau_is_set_dogfen GROUP BY id_is_set_dogfen, enw_is_set_dogfen ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_is_set_dogfen = (SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000')
SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_is_set_dogfen = (SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000')
SELECT DISTINCT d.id_gwrthrych_dogfen, d.enw_is_set_dogfen FROM gwrthrychau_dogfen d JOIN aelodau_is_set_dogfen a ON d.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen_cysylltiedig JOIN is_setiau_dogfen s ON a.id_is_set_dogfen = s.id_is_set_dogfen ORDER BY d.id_gwrthrych_dogfen, s.enw_is_set_dogfen
SELECT DISTINCT g.id_gwrthrych_dogfen, s.enw_is_set_dogfen FROM gwrthrychau_dogfen g JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen_cysylltiedig JOIN is_setiau_dogfen s ON a.id_is_set_dogfen = s.id_is_set_dogfen ORDER BY g.id_gwrthrych_dogfen, s.enw_is_set_dogfen
SELECT c.enw_casgliad FROM casgliadau c JOIN dogfennau_mewn_casgliadau dmc ON c.id_casgliad = dmc.id_casgliad JOIN gwrthrychau_dogfen gd ON dmc.id_gwrthrych_dogfen = gd.id_gwrthrych_dogfen WHERE gd.perchennog = 'Ransom'
SELECT c.enw_casgliad FROM casgliadau c JOIN dogfennau_mewn_casgliadau dmc ON c.id_casgliad = dmc.id_casgliad JOIN gwrthrychau_dogfen gd ON dmc.id_gwrthrych_dogfen = gd.id_gwrthrych_dogfen WHERE gd.perchennog = 'Ransom'
SELECT DISTINCT c.enw_casgliad, d.disgrifiad FROM casgliadau c JOIN dogfennau_mewn_casgliadau dm ON c.id_casgliad = dm.id_casgliad JOIN gwrthrychau_dogfen d ON dm.id_gwrthrych_dogfen = d.id_gwrthrych_dogfen
SELECT g.id_gwrthrych_dogfen, COUNT(d.id_casgliad) AS nifer_casgliadau FROM gwrthrychau_dogfen g LEFT JOIN dogfennau_mewn_casgliadau d ON g.id_gwrthrych_dogfen = d.id_gwrthrych_dogfen GROUP BY g.id_gwrthrych_dogfen
SELECT COUNT(*) FROM dogfennau_mewn_casgliadau JOIN casgliadau ON dogfennau_mewn_casgliadau.id_casgliad = casgliadau.id_casgliad WHERE casgliadau.enw_casgliad = 'Gorau'
SELECT COUNT(*) FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen IN (SELECT id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau WHERE id_casgliad = (SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau'))
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen IN (SELECT id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau WHERE id_casgliad IN (SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau'))
SELECT COUNT(DISTINCT d.id_gwrthrych_dogfen) FROM gwrthrychau_dogfen d JOIN dogfennau_mewn_casgliadau dm ON d.id_gwrthrych_dogfen = dm.id_gwrthrych_dogfen JOIN casgliadau c ON dm.id_casgliad = c.id_casgliad WHERE c.enw_casgliad = 'Gorau'
SELECT c.enw_casgliad, c.id_casgliad, COUNT(d.id_gwrthrych_dogfen) AS nifer_dogfennau FROM casgliadau c LEFT JOIN dogfennau_mewn_casgliadau d ON c.id_casgliad = d.id_casgliad GROUP BY c.id_casgliad ORDER BY nifer_dogfennu DESC LIMIT 1
SELECT c.enw_casgliad, a.id_gwrthrych_dogfen_cysylltiedig, COUNT(d.id_gwrthrych_dogfen) AS nifer_dogfennau FROM casgliadau c JOIN aelodau_is_set_dogfen a ON c.id_casgliad = a.id_casgliad_cysylltiedig JOIN is_setiau_dogfen i ON a.id_is_set_dogfen = i.id_is_set_dogfen JOIN dogfennau_mewn_casgliadau d ON a.id_gwrthrych_dogfen = d.id_gwrthrych_dogfen WHERE c.enw_casgliad = 'Gorau' GROUP BY c.enw_casgliad, a.id_gwrthrych_dogfen_cysylltiedig ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT DISTINCT g.id_gwrthrych_dogfen FROM gwrthrychau_dogfen g JOIN dogfennau_mewn_casgliadau d ON g.id_gwrthrych_dogfen = d.id_gwrthrych_dogfen JOIN casgliadau c ON d.id_casgliad = c.id_casgliad JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen JOIN is_setiau_dogfen i ON a.id_is_set_dogfen = i.id_is_set_dogfen WHERE i.enw_is_set_dogfen = 'Gorau for 2000' AND c.enw_casgliad = 'Gorau'
SELECT DISTINCT g.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a JOIN is_setiau_dogfen i ON a.id_is_set_dogfen = i.id_is_set_dogfen JOIN dogfennau_mewn_casgliadau m ON a.id_gwrthrych_dogfen = m.id_gwrthrych_dogfen JOIN casgliadau c ON m.id_casgliad = c.id_casgliad WHERE i.enw_is_set_dogfen = 'Gorau for 2000' AND c.enw_casgliad = 'Gorau'
SELECT DISTINCT g.id_gwrthrych_dogfen FROM gwrthrychau_dogfen g JOIN dogfennau_mewn_casgliadau d ON g.id_gwrthrych_dogfen = d.id_gwrthrych_dogfen JOIN casgliadau c ON d.id_casgliad = c.id_casgliad JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen_cysylltiedig JOIN is_setiau_dogfen i ON a.id_is_set_dogfen = i.id_is_set_dogfen WHERE c.enw_casgliad = 'Gorau' AND i.enw_is_set_dogfen != 'Gorau for 2000'
SELECT DISTINCT g.id_gwrthrych_dogfen FROM gwrthrychau_dogfen g JOIN dogfennau_mewn_casgliadau d ON g.id_gwrthrych_dogfen = d.id_gwrthrych_dogfen JOIN casgliadau c ON d.id_casgliad = c.id_casgliad JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen JOIN is_setiau_dogfen i ON a.id_is_set_dogfen = i.id_is_set_dogfen WHERE c.enw_casgliad = 'Gorau' AND i.enw_is_set_dogfen <> 'Gorau for 2000'
SELECT DISTINCT d.id_gwrthrych_dogfen FROM gwrthrychau_dogfen d JOIN dogfennau_mewn_casgliadau dm ON d.id_gwrthrych_dogfen = dm.id_gwrthrych_dogfen WHERE dm.id_casgliad IN ( SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau' ) OR d.id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen_cysylltiedig FROM aelodau_is_set_dogfen JOIN is_setiau_dogfen isd ON aelodau_is_set_dogfen.id_is_set_dogfen = isd.id_is_set_dogfen WHERE enw_is_set_dogfen = 'Gorau' )
SELECT DISTINCT d.id_gwrthrych_dogfen FROM gwrthrychau_dogfen d JOIN dogfennau_mewn_casgliadau dm ON d.id_gwrthrych_dogfen = dm.id_gwrthrych_dogfen JOIN casgliadau c ON dm.id_casgliad = c.id_casgliad JOIN aelodau_is_set_dogfen ad ON d.id_gwrthrych_dogfen = ad.id_gwrthrych_dogfen JOIN is_setiau_dogfen isd ON ad.id_is_set_dogfen = isd.id_is_set_dogfen WHERE isd.enw_is_set_dogfen = 'Gorau for 2000' OR c.enw_casgliad = 'Gorau'
SELECT DISTINCT c.enw_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad ac ON c.id_casgliad = ac.id_casgliad_cysylltiedig JOIN is_setiau_casgliad isc ON ac.id_is_set_casgliad = isc.id_is_set_casgliad JOIN casgliadau c2 ON isc.id_is_set_casgliad = c2.id_casgliad_rhiant WHERE c2.enw_casgliad = 'Gorau'
SELECT c.enw_casgliad FROM casgliadau c INNER JOIN aelodau_is_set_casgliad ac ON c.id_casgliad = ac.id_casgliad_cysylltiedig INNER JOIN is_setiau_casgliad isc ON ac.id_is_set_casgliad = isc.id_is_set_casgliad WHERE isc.enw_is_set_casgliad = (SELECT enw_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau')
SELECT COUNT(*) FROM aelodau_is_set_casgliad WHERE id_casgliad_cysylltiedig IN (SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau')
SELECT COUNT(DISTINCT a.id_casgliad) FROM aelodau_is_set_casgliad a JOIN is_setiau_casgliad b ON a.id_is_set_casgliad = b.id_is_set_casgliad WHERE b.enw_is_set_casgliad = 'Gorau'
SELECT enw_is_set_casgliad FROM is_setiau_casgliad WHERE id_is_set_casgliad IN (SELECT id_is_set_casgliad FROM aelodau_is_set_casgliad WHERE id_casgliad_cysylltiedig = (SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau'))
SELECT DISTINCT i.enw_is_set_casgliad FROM is_setiau_casgliad i JOIN aelodau_is_set_casgliad a ON i.id_is_set_casgliad = a.id_is_set_casgliad JOIN casgliadau c ON a.id_casgliad = c.id_casgliad WHERE c.enw_casgliad = 'Gorau'
SELECT COUNT(*) FROM caneuon WHERE enw LIKE '%Cariad%'
SELECT c.enw FROM caneauon c ORDER BY c.enw DESC
SELECT c.enw, c.iaith FROM caneun c
SELECT MIN(ansawdd_sain_llais) AS sgôr_isaf, MAX(ansawdd_sain_llais) AS sgôr_uchaf FROM sgor_perfformiad
SELECT s.ansawdd_sain_llais, s.tempo_rhythm, s.presenoldeb_llwyfan FROM sgor_perfformiad s JOIN cyfranogwyr c ON s.id_cyfranogwr = c.id WHERE c.enw = 'Freeway'
SELECT id, iaith, artist_gwreiddiol FROM caneuron WHERE enw != 'Love'
SELECT c.enw, c.artist_gwreiddiol FROM caneauon c WHERE c.cyfieithiad_saesneg = 'All the streets of love'
SELECT DISTINCT s.presenoldeb_llwyfan FROM sgor_perfformiad s JOIN caneuon c ON s.id_caneuon = c.id WHERE c.iaith = 'Saesneg'
SELECT id, enw FROM cyfranogwyr WHERE id IN (SELECT DISTINCT id_cyfranogwr FROM sgor_perfformiad GROUP BY id_cyfranogwr HAVING COUNT(*) >= 2)
SELECT c.id, c.enw, c.poblogrwydd FROM cyfranogwyr c GROUP BY c.id ORDER BY COUNT(*) DESC
SELECT c.id, c.enw FROM cyfranogwyr c JOIN sgor_perfformiad sp ON c.id = sp.id_cyfranogwr WHERE sp.ansawdd_sain_llais = 5 OR sp.tempo_rhythm = 5
SELECT AVG(scor_perfformiad.ansawdd_sain_llais) FROM sgor_perfformiad JOIN cyfranogwyr ON sgor_perfformiad.id_cyfranogwr = cyfranogwyr.id JOIN caneuon ON sgor_perfformiad.id_caneuon = caneuon.id WHERE caneuon.enw = 'Merched y Balcanau' AND caneuon.iaith = 'Saesneg'
SELECT c.id, c.enw FROM caneauon c JOIN sgor_perfformiad sp ON c.id = sp.id_caneuon JOIN cyfranogwyr cy ON sp.id_cyfranogwr = cy.id GROUP BY c.id, c.enw ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(*) FROM sgor_perfformiad WHERE presenoldeb_llwyfan < 7 OR presenoldeb_llwyfan > 9
SELECT COUNT(*) FROM cyfranogwyr WHERE id NOT IN (SELECT DISTINCT id_cyfranogwr FROM sgor_perfformiad)
SELECT c.iaith, AVG(sp.tempo_rhythm) AS cyfartalog_rhythm FROM caneauon c JOIN sgor_perfformiad sp ON c.id = sp.id_caneuon GROUP BY c.iaith
SELECT DISTINCT c.enw FROM cyfranogwyr c JOIN sgor_perfformiad sp ON c.id = sp.id_cyfranogwr JOIN caneauon ca ON sp.id_caneuon = ca.id WHERE ca.iaith = 'Saesneg'
SELECT c.enw, c.poblogrwydd FROM cyfranogwyr c JOIN sgor_perfformiad sp ON c.id = sp.id_cyfranogwr JOIN caneuon ca ON sp.id_caneuon = ca.id WHERE ca.iaith IN ('Croateg', 'Saesneg') GROUP BY c.id HAVING COUNT(DISTINCT ca.iaith) = 2
SELECT enw FROM caneuon WHERE enw LIKE '%Yw%'
SELECT c.artist_gwreiddiol FROM caneauon c JOIN sgor_perfformiad sp ON c.id = sp.id_caneuon WHERE sp.tempo_rhythm > 5 ORDER BY sp.ansawdd_sain_llais DESC
SELECT COUNT(*) FROM dinas
SELECT COUNT(*) FROM myfyriwr
SELECT DISTINCT talaith FROM dinas
SELECT DISTINCT talaith FROM dinas
SELECT COUNT(DISTINCT gwlad) FROM dinas
SELECT COUNT(DISTINCT gwlad) FROM dinas
SELECT enw_dinas, cod_dinas, talaith, gwlad FROM dinas
SELECT enw_dinas, cod_dinas, talaith, gwlad FROM dinas
SELECT lledred, hydred FROM dinas WHERE enw_dinas = 'Baltimore'
SELECT lledred, hydred FROM dinas WHERE enw_dinas = 'Baltimore'
SELECT DISTINCT d.enw_dinas FROM dinas d WHERE d.talaith = 'PA'
SELECT DISTINCT d.enw_dinas FROM dinas d WHERE d.talaith = 'PA'
SELECT COUNT(*) FROM dinas WHERE gwlad = 'Canada'
SELECT COUNT(*) FROM myfyriwr JOIN dinas ON myfyriwr.cod_dinas = dinas.cod_dinas WHERE dinas.gwlad = 'Canada'
SELECT d.enw_dinas FROM dinas d WHERE d.gwlad = 'UDA' ORDER BY d.lledred
SELECT DISTINCT d.enw_dinas FROM dinas d WHERE d.gwlad = 'UDA' ORDER BY d.lledred
SELECT t.talaith, COUNT(m.id_myfyriwr) AS nifer_dinasoedd FROM dinas t LEFT JOIN myfyriwr m ON t.cod_dinas = m.cod_dinas GROUP BY t.talaith
SELECT talaith, COUNT(*) AS n_dinasoedd FROM dinas GROUP BY talaith
SELECT d.gwlad, COUNT(m.id_myfyriwr) AS nifer_dinasoedd FROM dinas d LEFT JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.gwlad
SELECT gwlad, COUNT(*) oedd FROM dinas GROUP BY gwlad
SELECT DISTINCT t.talaith FROM dinas t GROUP BY t.talaith HAVING COUNT(*) >= 2
SELECT DISTINCT t.talaith FROM dinas t INNER JOIN ( SELECT cod_dinas, COUNT(*) AS cyfrif FROM dinas GROUP BY cod_dinas HAVING COUNT(*) >= 2 ) d ON t.cod_dinas = d.cod_dinas
SELECT talaith FROM dinas GROUP BY talaith ORDER BY COUNT(*) DESC LIMIT 1
SELECT talaith FROM dinas GROUP BY talaith ORDER BY COUNT(*) DESC LIMIT 1
SELECT gwlad, COUNT(*) AS nifer_dinasoedd FROM dinas GROUP BY gwlad ORDER BY nifer_dinasoedd ASC LIMIT 1
SELECT gwlad, COUNT(*) AS nifer FROM dinas GROUP BY gwlad ORDER BY nifer ASC LIMIT 1
SELECT enw_cyntaf, cyfenw FROM myfyriwr JOIN dinas ON myfyriwr.cod_dinas = dinas.cod_dinas WHERE dinas.talaith = 'MD'
SELECT enw_cyntaf || ' ' || cyfenw AS enw_llawn FROM myfyriwr WHERE cod_dinas = (SELECT cod_dinas FROM dinas WHERE enw_dinas = 'MD')
SELECT COUNT(*) FROM myfyriwr JOIN dinas ON myfyriwr.cod_dinas = dinas.cod_dinas WHERE dinas.gwlad = 'Tsieina'
SELECT COUNT(*) FROM myfyriwr JOIN dinas ON myfyriwr.cod_dinas = dinas.cod_dinas WHERE dinas.gwlad = 'Tsieina'
SELECT enw_cyntaf, prif_bwnc FROM myfyriwr JOIN dinas ON myfyriwr.cod_dinas = dinas.cod_dinas WHERE dinas.enw_dinas = 'Baltimore'
SELECT enw_cyntaf, prif_bwnc FROM myfyriwr JOIN dinas ON myfyriwr.cod_dinas = dinas.cod_dinas WHERE dinas.enw_dinas = 'Baltimore'
SELECT d.gwlad, COUNT(m.id_myfyriwr) AS nifer FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas GROUP BY d.gwlad
SELECT gwlad, COUNT(*) oedryn FROM myfyriwr JOIN dinas ON myfyriwr.cod_dinas = dinas.cod_dinas GROUP BY gwlad
SELECT d.enw_dinas, COUNT(m.id_myfyriwr) AS nifer FROM dinas d LEFT JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.enw_dinas
SELECT d.enw_dinas, COUNT(m.id_myfyriwr) AS n_fyfyrwyr FROM dinas d LEFT JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.enw_dinas
SELECT t.talaith FROM dinas t JOIN ( SELECT cod_dinas, COUNT(*) AS cyfanswm FROM myfyriwr GROUP BY cod_dinas ) m ON t.cod_dinas = m.cod_dinas ORDER BY m.cyfanswm DESC LIMIT 1
SELECT t.talaith FROM dinas t JOIN myfyriwr m ON t.cod_dinas = m.cod_dinas GROUP BY t.talaith ORDER BY COUNT(*) DESC LIMIT 1
SELECT gwlad FROM dinas ORDER BY (SELECT COUNT(*) FROM myfyriwr WHERE myfyriwr.cod_dinas = dinas.cod_dinas) ASC LIMIT 1
SELECT d.gwlad FROM dinas d JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.gwlad ORDER BY COUNT(*) ASC LIMIT 1
SELECT DISTINCT d.enw_dinas FROM dinas d JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.cod_dinas HAVING COUNT(m.id_myfyriwr) >= 3
SELECT DISTINCT d.enw_dinas FROM dinas d JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.cod_dinas HAVING COUNT(m.id_myfyriwr) >= 3
SELECT DISTINCT t.talaith FROM myfyriwr m JOIN dinas t ON m.cod_dinas = t.cod_dinas GROUP BY t.talaith HAVING COUNT(*) > 5
SELECT DISTINCT d.talaith FROM dinas d JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.talaith HAVING COUNT(m.id_myfyriwr) > 5
SELECT id_myfyriwr FROM myfyriwr WHERE cod_dinas NOT IN (SELECT cod_dinas FROM dinas WHERE enw_dinas = 'UDA')
SELECT id_myfyriwr FROM myfyriwr WHERE cod_dinas NOT IN (SELECT cod_dinas FROM dinas WHERE gwlad = 'UDA')
SELECT id_myfyriwr FROM myfyriwr WHERE rhyw = 'F' AND EXISTS (SELECT 1 FROM dinas WHERE cod_dinas = myfyriwr.cod_dinas AND talaith = 'PA')
SELECT id_myfyriwr FROM myfyriwr JOIN dinas ON myfyriwr.cod_dinas = dinas.cod_dinas WHERE rhyw = 'benyw' AND talaith = 'PA'
SELECT id_myfyriwr FROM myfyriwr WHERE rhyw = 'gwrywaidd' AND cod_dinas NOT IN (SELECT cod_dinas FROM dinas WHERE gwlad = 'UDA')
SELECT id_myfyriwr FROM myfyriwr WHERE rhyw = 'gwrywaidd' AND cod_dinas NOT IN (SELECT cod_dinas FROM dinas WHERE gwlad = 'UDA')
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = (SELECT cod_dinas FROM dinas WHERE enw_dinas = 'BAL') AND cod_dinas2 = (SELECT cod_dinas FROM dinas WHERE enw_dinas = 'CHI')
SELECT p.pellter FROM pellter_uniongyrchol p JOIN dinas d1 ON p.cod_dinas1 = d1.cod_dinas JOIN dinas d2 ON p.cod_dinas2 = d2.cod_dinas WHERE d1.enw_dinas = 'BAL' AND d2.enw_dinas = 'CHI'
SELECT p.pellter FROM pellter_uniongyrchol p JOIN dinas d1 ON p.cod_dinas1 = d1.cod_dinas JOIN dinas d2 ON p.cod_dinas2 = d2.cod_dinas WHERE d1.enw_dinas = 'Boston' AND d2.enw_dinas = 'Newark'
SELECT p.pellter FROM pellter_uniongyrchol p JOIN dinas d1 ON p.cod_dinas1 = d1.cod_dinas JOIN dinas d2 ON p.cod_dinas2 = d2.cod_dinas WHERE d1.enw_dinas = 'Boston' AND d2.enw_dinas = 'Newark'
SELECT AVG(pellter) AS cyfartalog, MIN(pellter) AS lleiaf, MAX(pellter) AS mwyaf FROM pellter_uniongyrchol
SELECT AVG(pellter) AS cyfartalog, MIN(pellter) AS lleiaf, MAX(pellter) AS mwyaf FROM pellter_uniongyrchol
SELECT d1.cod_dinas FROM dinas d1 JOIN dinas d2 ON d1.cod_dinas <> d2.cod_dinas JOIN pellter_uniongyrchol p ON d1.cod_dinas = p.cod_dinas1 AND d2.cod_dinas = p.cod_dinas2 ORDER BY p.pellter DESC LIMIT 1
SELECT DISTINCT d1.cod_dinas FROM myfyriwr m JOIN pellter_uniongyrchol p ON m.cod_dinas = p.cod_dinas1 JOIN dinas d1 ON p.cod_dinas1 = d1.cod_dinas JOIN dinas d2 ON p.cod_dinas2 = d2.cod_dinas JOIN myfyriwr m2 ON m2.cod_dinas = p.cod_dinas2 WHERE m.oedran >= m2.oedran ORDER BY p.pellter DESC LIMIT 1
SELECT DISTINCT p1.cod_dinas FROM pellter_uniongyrchol p JOIN myfyriwr m1 ON p.cod_dinas1 = m1.cod_dinas JOIN myfyriwr m2 ON p.cod_dinas2 = m2.cod_dinas WHERE p.pellter > (SELECT AVG(pellter) FROM pellter_uniongyrchol) AND m1.id_myfyriwr = m2.id_myfyriwr
SELECT DISTINCT d1.cod_dinas FROM myfyriwr m JOIN dinas d1 ON m.cod_dinas = d1.cod_dinas JOIN dinas d2 ON m.cynghorydd = d2.cod_dinas JOIN pellter_uniongyrchol p ON d1.cod_dinas = p.cod_dinas1 AND d2.cod_dinas = p.cod_dinas2 WHERE p.pellter > ( SELECT AVG(pellter) FROM pellter_uniongyrchol )
SELECT DISTINCT d1.cod_dinas FROM dinas d1 JOIN dinas d2 ON d1.cod_dinas <> d2.cod_dinas JOIN pellter_uniongyrchol p ON d1.cod_dinas = p.cod_dinas1 AND d2.cod_dinas = p.cod_dinas2 WHERE p.pellter < 1000
SELECT DISTINCT d.cod_dinas FROM dinas d INNER JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 WHERE p.pellter < 1000
SELECT SUM(p.pellter) AS cyfanswm_pellter FROM pellter_uniongyrchol p JOIN dinas d ON p.cod_dinas1 = d.cod_dinas WHERE d.enw_dinas = 'BAL'
SELECT SUM(p.pellter) FROM pellter_uniongyrchol p JOIN dinas d ON p.cod_dinas1 = d.cod_dinas WHERE d.enw_dinas = 'BAL'
SELECT AVG(p.pellter) AS cyfenw FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 WHERE d.enw_dinas = 'Boston'
SELECT AVG(p.pellter) AS cyfenw FROM pellter_uniongyrchol p JOIN dinas d ON p.cod_dinas1 = d.cod_dinas WHERE d.enw_dinas = 'Boston'
SELECT d1.enw_dinas FROM dinas d1 JOIN dinas d2 ON d1.cod_dinas = d2.cod_dinas JOIN pellter_uniongyrchol p ON d1.cod_dinas = p.cod_dinas1 AND d2.cod_dinas = p.cod_dinas2 WHERE d2.enw_dinas = 'Chicago' ORDER BY p.pellter ASC LIMIT 1
SELECT d1.enw_dinas FROM dinas d1 JOIN pellter_uniongyrchol p ON d1.cod_dinas = p.cod_dinas1 JOIN dinas d2 ON p.cod_dinas2 = d2.cod_dinas WHERE d2.enw_dinas = 'Chicago' ORDER BY p.pellter ASC LIMIT 1
SELECT d.enw_dinas FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 JOIN dinas d2 ON p.cod_dinas2 = d2.cod_dinas WHERE d2.enw_dinas = 'Boston' ORDER BY p.pellter DESC LIMIT 1
SELECT d.enw_dinas FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 JOIN dinas b ON p.cod_dinas2 = b.cod_dinas WHERE b.enw_dinas = 'Boston' ORDER BY p.pellter DESC LIMIT 1
SELECT d1.cod_dinas, SUM(p.pellter) AS cyfanswm_pellter FROM dinas d1 JOIN pellter_uniongyrchol p ON d1.cod_dinas = p.cod_dinas1 GROUP BY d1.cod_dinas
SELECT d.cod_dinas, SUM(pu.pellter) AS swm_pellteroedd FROM dinas d LEFT JOIN pellter_uniongyrchol pu ON d.cod_dinas = pu.cod_dinas1 GROUP BY d.cod_dinas
SELECT d1.enw_dinas, AVG(p.pellter) AS cyfenw FROM dinas d1 JOIN pellter_uniongyrchol p ON d1.cod_dinas = p.cod_dinas1 GROUP BY d1.cod_dinas, d1.enw_dinas
SELECT d1.enw_dinas, AVG(p.pellter) AS cyfartalog_pellter FROM dinas d1 JOIN pellter_uniongyrchol p ON d1.cod_dinas = p.cod_dinas1 GROUP BY d1.cod_dinas, d1.enw_dinas
SELECT p.pellter FROM myfyriwr m JOIN myfyriwr t ON m.id_myfyriwr = p.cod_dinas1 AND t.id_myfyriwr = p.cod_dinas2 JOIN dinas d1 ON m.cod_dinas = d1.cod_dinas JOIN dinas d2 ON t.cod_dinas = d2.cod_dinas WHERE m.enw_cyntaf = 'Linda' AND m.cyfenw = 'Smith' AND t.enw_cyntaf = 'Tracy' AND t.cyfenw = 'Kim'
SELECT p.pellter FROM myfyriwr m JOIN myfyriwr t ON m.id_myfyriwr = t.id_myfyriwr JOIN pellter_uniongyrchol p ON m.cod_dinas = p.cod_dinas1 AND t.cod_dinas = p.cod_dinas2 WHERE m.enw_cyntaf = 'Linda Smith' AND t.enw_cyntaf = 'Tracy Kim'
SELECT m.enw_cyntaf, m.cyfenw FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 JOIN myfyriwr m2 ON p.cod_dinas2 = m2.cod_dinas JOIN dinas d2 ON m2.cod_dinas = d2.cod_dinas WHERE d2.enw_cyntaf = 'Linda' AND d2.cyfenw = 'Smith' ORDER BY p.pellter ASC LIMIT 1
SELECT enw_cyntaf || ' ' || cyfenw AS enw_llawn FROM myfyriwr WHERE cod_dinas IN (SELECT cod_dinas2 FROM pellter_uniongyrchol WHERE cod_dinas1 = (SELECT cod_dinas FROM dinas WHERE enw_dinas = 'Linda Smith')) ORDER BY pellter_uniongyrchol.pellter DESC LIMIT 1
SELECT talaith FROM dinas WHERE cod_dinas IN (SELECT cod_dinas FROM myfyriwr WHERE enw_cyntaf = 'Linda')
SELECT talaith FROM dinas WHERE cod_dinas IN (SELECT cod_dinas FROM myfyriwr WHERE enw_cyntaf = 'Linda')
SELECT * FROM morwyr WHERE oedran > 30
SELECT * FROM morwyr WHERE oedran > 30
SELECT enw, oedran FROM morwyr WHERE oedran < 30
SELECT enw, oedran FROM morwyr WHERE oedran < 30
SELECT DISTINCT c.enw FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch WHERE a.id_morwr = 1
SELECT DISTINCT c.id_cwch FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch WHERE a.id_morwr = 1
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.id_cwch = 102
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.id_cwch = 102
SELECT DISTINCT c.id_cwch FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch
SELECT DISTINCT c.id_cwch FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch
SELECT enw FROM morwyr WHERE enw LIKE '%e%'
SELECT enw FROM morwyr WHERE enw LIKE '%e%'
SELECT DISTINCT m.id_morwr FROM morwyr m WHERE m.oedran > (SELECT MAX(oedran) FROM morwyr)
SELECT DISTINCT m.id_morwr FROM morwyr m JOIN (SELECT MIN(oedran) AS ieuengaf FROM morwyr) min_oedran ON m.oedran > min_oedrieuengaf
SELECT DISTINCT m.enw FROM morwyr m WHERE m.oedran > (SELECT MAX(m2.oedran) FROM morwyr m2 WHERE m2.sgor > 7)
SELECT DISTINCT m1.enw FROM morwyr m1 WHERE m1.oedran > ( SELECT m2.oedran FROM morwyr m2 WHERE m2.sgor > 7 )
SELECT m.enw, m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch GROUP BY m.id_morwr HAVING COUNT(c.id_cwch) >= 1
SELECT m.enw, m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch GROUP BY m.id_morwr HAVING COUNT(DISTINCT c.id_cwch) >= 1
SELECT id_morwr, enw FROM morwyr WHERE id_morwr IN (SELECT id_morwr FROM archebion GROUP BY id_morwr HAVING COUNT(*) > 1)
SELECT DISTINCT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch GROUP BY m.id_morwr HAVING COUNT(c.id_cwch) >= 2
SELECT DISTINCT a.id_morwr FROM archebion a JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT DISTINCT m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT m.enw, m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT m.enw, m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT DISTINCT a.id_morwr FROM archebion a JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT DISTINCT m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT DISTINCT m.enw, m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT DISTINCT m.enw, m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT DISTINCT id_morwr FROM archebion)
SELECT id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT DISTINCT id_morwr FROM archebion)
SELECT enw, id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT DISTINCT id_morwr FROM archebion)
SELECT enw, id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT DISTINCT id_morwr FROM archebion)
SELECT id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT DISTINCT id_morwr FROM archebion)
SELECT id_morwr, enw FROM morwyr WHERE id_morwr NOT IN (SELECT DISTINCT id_morwr FROM archebion)
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.id_cwch = 103
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.id_cwch = 103
SELECT enw FROM morwyr WHERE sgor > (SELECT MAX(sgor) FROM morwyr WHERE enw = 'Luis')
SELECT DISTINCT m.enw FROM morwyr m WHERE m.sgor > (SELECT m2.sgor FROM morwyr m2 WHERE m2.enw = 'Luis')
SELECT enw FROM morwyr WHERE sgor > (SELECT MAX(sgor) FROM morwyr WHERE enw = 'Luis')
SELECT enw FROM morwyr WHERE sgor > (SELECT AVG(sgor) FROM morwyr WHERE enw = 'Luis')
SELECT m.enw, m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE m.sgor > 2
SELECT m.enw, m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE m.sgor >= 3
SELECT enw, oedran FROM morwyr ORDER BY sgor DESC LIMIT 1
SELECT enw, oedran FROM morwyr ORDER BY oedran DESC LIMIT 1
SELECT SUM(morwyr.sgor) FROM morwyr
SELECT COUNT(*) FROM morwyr
SELECT AVG(m.oedran) FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE m.sgor = 7
SELECT AVG(m.oedran) FROM morwyr m WHERE m.sgor = 7
SELECT COUNT(*) FROM morwyr WHERE enw LIKE 'D%'
SELECT COUNT(*) FROM morwyr WHERE enw LIKE 'D%'
SELECT AVG(m.sgor) AS sgôr_cyfartalog, MAX(m.oedran) AS oedran_mwyaf FROM morwyr m
SELECT AVG(m.sgor) AS sgôr_cyfartalog, MAX(m.oedran) AS oedran_mwyaf FROM morwyr m WHERE m.id_morwr IN (SELECT DISTINCT id_morwr FROM archebion)
SELECT c.enw, COUNT(a.id_cwch) AS nifer_archebion FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch GROUP BY c.id_cwch
SELECT c.enw AS enw_cwch, COUNT(a.id_morwr) AS n_archebion FROM cychod c LEFT JOIN archebion a ON c.id_cwch = a.id_cwch GROUP BY c.id_cwch, c.enw
SELECT c.id_cwch, COUNT(a.id_morwr) AS nifer_archebion FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch WHERE c.id_cwch IN (SELECT id_cwch FROM cychod WHERE id_cwch > 50) GROUP BY c.id_cwch
SELECT c.enw, COUNT(a.id_cwch) AS n_archebion FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch JOIN morwyr m ON a.id_morwr = m.id_morwr WHERE m.sgor > 50 GROUP BY c.id_cwch, c.enw
SELECT c.enw, COUNT(a.id_morwr) AS nifer_archebion FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch GROUP BY c.id_cwch, c.enw HAVING COUNT(a.id_morwr) > 1
SELECT c.enw FROM cychod c WHERE c.id_cwch IN ( SELECT ac.id_cwch FROM archebion ac GROUP BY ac.id_cwch HAVING COUNT(*) > 1 )
SELECT c.id_cwch, COUNT(a.id_morwr) AS nifer_archebion FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch JOIN morwyr m ON a.id_morwr = m.id_morwr WHERE m.sgor > 1 GROUP BY c.id_cwch
SELECT c.enw, COUNT(a.id_cwch) AS n_archebion FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch JOIN morwyr m ON a.id_morwr = m.id_morwr WHERE m.sgor > 1 GROUP BY c.id_cwch, c.enw
SELECT m.sgor, AVG(m.oedran) AS cyfartalog_oedran FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'coch' GROUP BY m.sgor
SELECT AVG(m.oedran) AS cyfartalog_oedran FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'coch' GROUP BY m.sgor
SELECT enw, sgor, oedran FROM morwyr ORDER BY sgor DESC, oedran DESC
SELECT m.enw, m.sgor, m.oedran FROM morwyr m ORDER BY m.sgor DESC, m.oedran DESC
SELECT COUNT(*) FROM cychod
SELECT COUNT(*) FROM cychod
SELECT COUNT(*) FROM cychod WHERE lliw = 'coch'
SELECT COUNT(*) FROM cychod WHERE lliw = 'coch'
SELECT DISTINCT c.enw FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch JOIN morwyr m ON a.id_morwr = m.id_morwr WHERE m.oedran >= 20 AND m.oedran <= 30
SELECT DISTINCT c.enw FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch JOIN morwyr m ON a.id_morwr = m.id_morwr WHERE m.oedran BETWEEN 20 AND 30
SELECT DISTINCT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE m.sgor > (SELECT AVG(m2.sgor) FROM morwyr m2)
SELECT m.enw FROM morwyr m WHERE m.sgor > ( SELECT AVG(m2.sgor) FROM morwyr m2 JOIN archebion a ON m2.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'coch' )
SELECT MAX(sgor) FROM morwyr
SELECT MAX(morwyr.sgor) FROM morwyr
SELECT DISTINCT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.enw = 'Melon'
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.enw = 'Melon'
SELECT enw, oedran FROM morwyr ORDER BY sgor DESC
SELECT enw, oedran FROM morwyr ORDER BY sgor DESC
SELECT model FROM clustffon ORDER BY pris DESC LIMIT 1
SELECT model FROM clustffon ORDER BY pris DESC LIMIT 1
SELECT DISTINCT model FROM clustffon ORDER BY model
SELECT DISTINCT model FROM clustffon ORDER BY model
SELECT dosbarth FROM clustffon GROUP BY dosbarth ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.dosbarth FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon GROUP BY c.dosbarth ORDER BY SUM(s.nifer) DESC LIMIT 1
SELECT dosbarth FROM clustffon WHERE db_gyrrwr_gyfatebol > 2
SELECT dosbarth FROM clustffon WHERE COUNT(id_clustffon) <= 2 GROUP BY dosbarth HAVING COUNT(id_clustffon) <= 2
SELECT dosbarth, COUNT(*) AS nifer_clustffonau FROM clustffon WHERE pris > 200 GROUP BY dosbarth
SELECT dosbarth, COUNT(*) AS nifer_clustffonau FROM clustffon WHERE pris > 200 GROUP BY dosbarth
SELECT COUNT(DISTINCT padiau_clust) FROM clustffon
SELECT COUNT(DISTINCT padiau_clust) FROM clustffon
SELECT c.padiau_clust FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon GROUP BY c.padiau_clust ORDER BY SUM(s.nifer) DESC LIMIT 2
SELECT s.enw, c.padiau_clust FROM stoc s JOIN clustffon c ON s.id_clustffon = c.id_clustffon ORDER BY s.nifer DESC, c.padiau_clust ASC LIMIT 2
SELECT model, dosbarth, gwneuthuriad FROM clustffon ORDER BY pris ASC LIMIT 1
SELECT model, dosbarth, gwneuthuriad FROM clustffon ORDER BY pris ASC LIMIT 1
SELECT gwneuthuriad, AVG(pris) AS pris_cyfartalog FROM clustffon GROUP BY gwneuthuriad
SELECT gwneuthuriad, AVG(pris) AS cyfartaledd FROM clustffon GROUP BY gwneuthuriad
SELECT DISTINCT c.dosbarth FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon JOIN siop si ON s.id_siop = si.id_siop WHERE c.padiau_clust IN ('Powlenni', 'Padiau Cysur')
SELECT DISTINCT dosbarth FROM clustffon WHERE padiau_clust IN ('Powlenni', 'Padiau Cysur')
SELECT DISTINCT padiau_clust FROM clustffon WHERE gwneuthuriad != 'Plastig'
SELECT DISTINCT padiau_clust FROM clustffon WHERE gwneuthuriad != 'Plastig'
SELECT DISTINCT c.model FROM clustffon c WHERE c.pris < (SELECT AVG(p) FROM clustffon)
SELECT DISTINCT c.model FROM clustffon c WHERE c.pris < (SELECT AVG(pris) FROM clustffon)
SELECT s.enw, s.dyddiad_agor FROM siop s ORDER BY s.dyddiad_agor
SELECT enw FROM siop ORDER BY dyddiad_agor
SELECT enw, parcio FROM siop WHERE cymdogaeth = 'Tarzana'
SELECT enw, parcio FROM siop WHERE cymdogaeth = 'Tarzana'
SELECT COUNT(DISTINCT cymdogaeth) FROM siop
SELECT cymdogaeth, COUNT(*) AS nifer_cymdogaethau FROM siop GROUP BY cymdogaeth
SELECT cymdogaeth, COUNT(*) AS nifer_siopau FROM siop GROUP BY cymdogaeth
SELECT cymdogaeth, COUNT(*) AS nifer_siopau FROM siop GROUP BY cymdogaeth
SELECT s.enw, st.nifer FROM siop s JOIN stoc st ON s.id_siop = st.id_siop ORDER BY st.nifer DESC LIMIT 1
SELECT s.enw, SUM(st.nifer) AS cyfanswm_nifer FROM siop s JOIN stoc st ON s.id_siop = st.id_siop GROUP BY s.id_siop, s.enw
SELECT s.enw FROM siop s WHERE s.id_siop NOT IN ( SELECT DISTINCT st.id_siop FROM stoc st GROUP BY st.id_siop HAVING COUNT(DISTINCT st.id_clustffon) = 1 )
SELECT s.enw FROM siop s WHERE s.id_siop NOT IN (SELECT DISTINCT id_siop FROM stoc)
SELECT c.model FROM clustffon c WHERE c.id_clustffon NOT IN (SELECT DISTINCT id_clustffon FROM stoc)
SELECT c.model FROM clustffon c WHERE c.id_clustffon NOT IN (SELECT DISTINCT id_clustffon FROM stoc)
SELECT c.model FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon GROUP BY c.id_clustffon, c.model ORDER BY SUM(s.nifer) DESC LIMIT 1
SELECT c.model FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon GROUP BY c.id_clustffon ORDER BY SUM(s.nifer) DESC LIMIT 1
SELECT COUNT(*) FROM stoc JOIN clustffon ON stoc.id_clustffon = clustffon.id_clustffon JOIN siop ON stoc.id_siop = siop.id_siop WHERE siop.enw = 'Woodman'
SELECT SUM(s.nifer) FROM stoc s JOIN clustffon c ON s.id_clustffon = c.id_clustffon JOIN siop sh ON s.id_siop = sh.id_siop WHERE sh.enw = 'Woodman'
SELECT cymdogaeth FROM siop WHERE id_siop NOT IN (SELECT DISTINCT id_siop FROM stoc)
SELECT DISTINCT s.cymdogaeth FROM siop s WHERE s.id_siop NOT IN (SELECT DISTINCT id_siop FROM stoc)
SELECT COUNT(*) FROM cynhadledd
SELECT COUNT(*) FROM cynhadledd
SELECT DISTINCT enw_cynhadledd FROM cynhadledd
SELECT DISTINCT enw_cynhadledd FROM cynhadledd
SELECT enw_cynhadledd, blwyddyn, lleoliad FROM cynhadledd
SELECT enw_cynhadledd, blwyddyn, lleoliad FROM cynhadledd
SELECT c.enw_cynhadledd, COUNT(cy.id_staff) AS nifer_gweithiau FROM cynhadledd c JOIN cyfranogiad_cynhadledd cy ON c.id_cynhadledd = cy.id_cynhadledd GROUP BY c.id_cynhadledd, c.enw_cynhadledd
SELECT enw_cynhadledd, COUNT(*) AS nifer_weithiau FROM cynhadledd GROUP BY enw_cynhadledd
SELECT blwyddyn, COUNT(*) AS nifer_cynadleddau FROM cynhadledd GROUP BY blwyddyn
SELECT COUNT(*) FROM cynhadledd
SELECT blwyddyn FROM cynhadledd GROUP BY blwyddyn ORDER BY COUNT(*) ASC LIMIT 1
SELECT blwyddyn FROM cynhadledd GROUP BY blwyddyn ORDER BY COUNT(*) ASC LIMIT 1
SELECT DISTINCT s.lleoliad FROM sefydliad s JOIN cynhadledd c ON s.id_sefydliad = c.id_cynhadledd GROUP BY s.lleoliad HAVING COUNT(*) >= 2
SELECT DISTINCT s.lleoliad FROM cynhadledd c JOIN sefydliad s ON c.lleoliad = s.lleoliad GROUP BY c.lleoliad HAVING COUNT(*) >= 2
SELECT s.enw_sefydliad, s.lleoliad, s.sefydlwyd FROM sefydliad s
SELECT s.enw_sefydliad, s.lleoliad, s.sefydlwyd FROM sefydliad s
SELECT COUNT(*) FROM sefydliad WHERE sefydlwyd BETWEEN 1850 AND 1900
SELECT COUNT(*) FROM sefydliad WHERE sefydlwyd BETWEEN 1850 AND 1900
SELECT s.enw_sefydliad, s.lleoliad FROM sefydliad s ORDER BY s.sefydlwyd DESC LIMIT 1
SELECT s.enw_sefydliad, s.lleoliad FROM sefydliad s ORDER BY s.sefydlwyd DESC LIMIT 1
SELECT s.enw_sefydliad, COUNT(st.id_staff) AS nifer_staff FROM sefydliad s LEFT JOIN staff st ON s.id_sefydliad = st.id_sefydliad WHERE s.sefydlwyd > 1800 GROUP BY s.id_sefydliad, s.enw_sefydliad
SELECT s.id_sefydliad, COUNT(st.id_staff) AS nifer_aelodau, GROUP_CONCAT(st.enw) AS enwau_staff FROM sefydliad s JOIN staff st ON s.id_sefydliad = st.id_sefydliad WHERE s.sefydlwyd > 1800 GROUP BY s.id_sefydliad
SELECT s.enw_sefydliad FROM sefydliad s WHERE NOT EXISTS (SELECT 1 FROM staff st WHERE st.id_sefydliad = s.id_sefydliad)
SELECT s.enw_sefydliad FROM sefydliad s WHERE NOT EXISTS ( SELECT 1 FROM staff st WHERE st.id_sefydliad = s.id_sefydliad )
SELECT s.enw FROM staff s JOIN ( SELECT AVG(oedran) AS cyfartalog_oedran FROM staff ) avg_age ON 1=1 WHERE s.oedran > avg_age.cyfartalog_oedran
SELECT DISTINCT s.enw FROM staff s JOIN cynhadledd c ON s.id_staff = c.id_staff WHERE s.oedran > (SELECT AVG(oedran) FROM staff)
SELECT MAX(oedran) AS oedran_mwyaf, MIN(oedran) AS oedran_lleiaf FROM staff WHERE cenedligrwydd = 'Unol Daleithiau'
SELECT MIN(oedran) AS oedran_leiaf, MAX(oedran) AS oedran_mwyaf FROM staff
SELECT DISTINCT c.enw_cynhadledd FROM cynhadledd c JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd JOIN staff s ON cc.id_staff = s.id_staff WHERE s.cenedligrwydd = 'Canada'
SELECT DISTINCT c.enw_cynhadledd FROM cynhadledd c JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd JOIN staff s ON cc.id_staff = s.id_staff WHERE s.cenedligrwydd = 'Canada'
SELECT DISTINCT s.enw FROM staff s JOIN cyfranogiad_cynhadledd cc ON s.id_staff = cc.id_staff WHERE cc.rol IN ('Siaradwr', 'Noddwr')
SELECT DISTINCT s.enw FROM staff s JOIN cyfranogiad_cynhadledd cc ON s.id_staff = cc.id_staff WHERE cc.rol IN ('Siaradwr', 'Noddwr')
SELECT DISTINCT s.enw FROM staff s JOIN cyfranogiad_cynhadledd cc ON s.id_staff = cc.id_staff JOIN cynhadledd c ON cc.id_cynhadledd = c.id_cynhadledd WHERE c.enw_cynhadledd IN ('ACL', 'Naccl')
SELECT DISTINCT s.enw FROM staff s JOIN cyfranogiad_cynhadledd cc1 ON s.id_staff = cc1.id_staff JOIN cynhadledd c1 ON cc1.id_cynhadledd = c1.id_cynhadledd JOIN cyfranogiad_cynhadledd cc2 ON s.id_staff = cc2.id_staff JOIN cynhadledd c2 ON cc2.id_cynhadledd = c2.id_cynhadledd WHERE c1.enw_cynhadledd IN ('ACL', 'NACCL') AND c2.enw_cynhadledd IN ('ACL', 'NACCL') AND c1.id_cynhadledd != c2.id_cynhadledd
SELECT DISTINCT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff JOIN cynhadledd ch ON c.id_cynhadledd = ch.id_cynhadledd WHERE ch.blwyddyn IN (2003, 2004)
SELECT DISTINCT s.enw FROM staff s JOIN cyfranogiad_cynhadledd cc ON s.id_staff = cc.id_staff JOIN cynhadledd c ON cc.id_cynhadledd = c.id_cynhadledd WHERE c.blwyddyn IN (2003, 2004)
SELECT c.enw_cynhadledd, c.blwyddyn, COUNT(cs.id_staff) AS nifer_cyfranogwyr FROM cynhadledd c LEFT JOIN cyfranogiad_cynhadledd cs ON c.id_cynhadledd = cs.id_cynhadledd GROUP BY c.id_cynhadledd, c.enw_cynhadledd, c.blwyddyn
SELECT c.id_cynhadledd, c.enw_cynhadledd, c.blwyddyn, COUNT(cs.id_staff) AS nifer_cyfranogwyr FROM cynhadledd c LEFT JOIN cyfranogiad_cynhadledd cs ON c.id_cynhadledd = cs.id_cynhadledd GROUP BY c.id_cynhadledd, c.enw_cynhadledd, c.blwyddyn
SELECT DISTINCT c.enw_cynhadledd FROM cynhadledd c JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd GROUP BY c.id_cynhadledd, c.enw_cynhadledd ORDER BY COUNT(*) DESC LIMIT 2
SELECT DISTINCT c.enw_cynhadledd FROM cynhadledd c JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd GROUP BY c.id_cynhadledd ORDER BY COUNT(*) DESC LIMIT 2
SELECT s.enw, s.cenedligrwydd FROM staff s WHERE s.id_staff NOT IN ( SELECT id_staff FROM cyfranogiad_cynhadledd cc JOIN cynhadledd c ON cc.id_cynhadledd = c.id_cynhadledd WHERE c.enw_cynhadledd = 'ACL' )
SELECT s.enw, s.cenedligrwydd FROM staff s WHERE s.id_staff NOT IN ( SELECT DISTINCT id_staff FROM cyfranogiad_cynhadledd cc JOIN cynhadledd c ON cc.id_cynhadledd = c.id_cynhadledd WHERE c.enw_cynhadledd LIKE '%ACL%' )
SELECT s.enw_sefydliad, s.lleoliad FROM sefydliad s WHERE s.lleoliad LIKE '%prifysgol%' AND NOT EXISTS ( SELECT 1 FROM cyfranogiad_cynhadledd cc JOIN cynhadledd c ON cc.id_cynhadledd = c.id_cynhadledd WHERE cc.id_staff = s.id_sefydliad AND c.blwyddyn = 2004 )
SELECT s.enw_sefydliad, s.lleoliad FROM sefydliad s WHERE s.enw_sefydliad LIKE '%prifysgol%' AND s.id_sefydliad NOT IN ( SELECT DISTINCT cs.id_staff FROM cyfranogiad_cynhadledd cs JOIN cynhadledd c ON cs.id_cynhadledd = c.id_cynhadledd WHERE c.blwyddyn = 2004 )
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC LIMIT 1
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC LIMIT 1
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran < (SELECT AVG(oedran) FROM sgiliau_peilot) ORDER BY oedran
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran < (SELECT AVG(oedran) FROM sgiliau_peilot) ORDER BY oedran ASC
SELECT * FROM sgiliau_peilot WHERE oedran < 30
SELECT * FROM sgiliau_peilot WHERE oedran < 30
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' AND oedran < 35
SELECT p.enw_peilot FROM sgiliau_peilot p JOIN awyrendy a ON p.enw_awyren = a.enw_awyren WHERE p.oedran < 35 AND p.enw_awyren = 'Piper Cub'
SELECT lleoliad FROM awyrendy WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_peilot = 'F-14 Fighter')
SELECT a.lleoliad FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE p.enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_peilot = 'F-14 Fighter')
SELECT COUNT(DISTINCT a.lleoliad) FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren
SELECT COUNT(DISTINCT a.lleoliad) FROM sgiliau_peilot sp JOIN awyrendy a ON sp.enw_awyren = a.enw_awyren
SELECT enw_awyren FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE enw_peilot = 'Jones' AND oedran = 32
SELECT a.enw_awyren FROM sgiliau_peilot sp JOIN awyrendy a ON sp.enw_awyren = a.enw_awyren WHERE sp.enw_peilot = 'Jones' AND sp.oedran = 32
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran > 40
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > 40
SELECT COUNT(*) FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE sgiliau_peilot.oedran < 35 AND awyrendy.lleoliad = 'B-52 Bomber'
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran < 35
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM awyrendy WHERE lleoliad = 'Piper Cub') ORDER BY oedran ASC LIMIT 1
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM awyrendy WHERE lleoliad = 'Piper Cub') ORDER BY oedran ASC LIMIT 1
SELECT enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.enw_awyren FROM sgiliau_peilot sp JOIN awyrendy a ON sp.enw_awyren = a.enw_awyren GROUP BY a.enw_awyren ORDER BY COUNT(*) DESC LIMIT 1
SELECT enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.enw_awyren FROM sgiliau_peilot sp JOIN awyrendy a ON sp.enw_awyren = a.enw_awyren GROUP BY a.enw_awyren ORDER BY COUNT(*) DESC LIMIT 1
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren IN (SELECT enw_awyren FROM awyrendy WHERE lleoliad = 'Chicago')
SELECT COUNT(*) FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad = 'Chicago'
SELECT enw_awyren FROM sgiliau_peilot WHERE enw_peilot = 'Smith' AND oedran = 41
SELECT enw_awyren FROM sgiliau_peilot WHERE enw_peilot = 'Smith' AND oedran = 41
SELECT COUNT(DISTINCT enw_awyren) FROM sgiliau_peilot
SELECT COUNT(DISTINCT a.enw_awyren) FROM sgiliau_peilot sp JOIN awyrendy a ON sp.enw_awyren = a.enw_awyren
SELECT COUNT(*) FROM sgiliau_peilot WHERE enw_peilot = 'Smith'
SELECT COUNT(*) FROM sgiliau_peilot WHERE enw_peilot = 'Smith'
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > 40
SELECT COUNT(*) FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE sgiliau_peilot.oedran > 40
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran BETWEEN 30 AND 40 ORDER BY oedran DESC
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran BETWEEN 30 AND 40 ORDER BY oedran ASC
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC
SELECT DISTINCT a.lleoliad FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren ORDER BY s.enw_awyren
SELECT DISTINCT a.enw_awyren, a.lleoliad FROM awyrendy a ORDER BY a.enw_awyren
SELECT DISTINCT enw_awyren FROM sgiliau_peilot ORDER BY enw_awyren
SELECT DISTINCT enw_awyren FROM sgiliau_peilot ORDER BY enw_awyren
SELECT SUM(CASE WHEN oedran > 40 THEN 1 ELSE 0 END) AS hŷn_na_40, SUM(CASE WHEN oedran <= 40 AND oedran > 30 THEN 1 ELSE 0 END) AS hŷn_na_30 FROM sgiliau_peilot
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > 40 OR oedran < 30
SELECT enw_peilot, oedran FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' AND oedran > 35 OR enw_awyren = 'F-14 Fighter' AND oedran < 30
SELECT enw_peilot, oedran FROM sgiliau_peilot WHERE enw_awyren IN (SELECT enw_awyren FROM awyrendy WHERE lleoliad = 'Piper Cub') AND oedran > 35 OR enw_awyren IN (SELECT enw_awyren FROM awyrendy WHERE lleoliad = 'F-14 Fighter') AND oedran < 30
SELECT p.enw_peilot FROM sgiliau_peilot p JOIN awyrendy a ON p.enw_awyren = a.enw_awyren WHERE p.enw_awyren = 'Piper Cub' AND p.enw_awyren != 'B-52 Bomber'
SELECT DISTINCT p.enw_peilot FROM sgiliau_peilot p JOIN awyrendy a ON p.enw_awyren = a.enw_awyren WHERE p.enw_awyren = 'Piper Cub' AND p.enw_awyren != 'B-52 Bomber'
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren IN ('Piper Cub', 'B-52 Bomber')
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren IN ('Piper Cub', 'B-52 Bomber')
SELECT AVG(oedran) AS cyfartalog, MIN(oedran) AS lleiaf FROM sgiliau_peilot
SELECT oedran FROM sgiliau_peilot GROUP BY oedran ORDER BY oedran LIMIT 1
SELECT DISTINCT p.enw_peilot FROM sgiliau_peilot p JOIN awyrendy a ON p.enw_awyren = a.enw_awyren WHERE a.lleoliad IN ('Austin', 'Boston')
SELECT DISTINCT p.enw_peilot FROM sgiliau_peilot p JOIN awyrendy a ON p.enw_awyren = a.enw_awyren WHERE a.lleoliad IN ('Austin', 'Boston')
SELECT DISTINCT p.enw_peilot FROM sgiliau_peilot p JOIN awyrendy a ON p.enw_awyren = a.enw_awyren WHERE a.lleoliad IN ('Piper Cub', 'F-14 Fighter')
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren IN ('Piper Cub', 'F-14 Fighter')
SELECT enw_awyren, AVG(oedran) AS cyfartalog_oedran FROM sgiliau_peilot GROUP BY enw_awyren
SELECT a.enw_awyren, AVG(p.oedran) AS cyfartalog_oedran FROM sgiliau_peilot p JOIN awyrendy a ON p.enw_awyren = a.enw_awyren GROUP BY a.enw_awyren
SELECT enw_awyren, COUNT(*) AS nifer FROM sgiliau_peilot GROUP BY enw_awyren
SELECT enw_awyren, COUNT(*) AS cyfrwch FROM sgiliau_peilot GROUP BY enw_awyren
SELECT p.enw_peilot, a.enw_awyren FROM sgiliau_peilot p JOIN awyrendy a ON p.enw_awyren = a.enw_awyren ORDER BY a.enw_awyren, p.oedran DESC
SELECT DISTINCT a.enw_awyren, p.enw_peilot FROM sgiliau_peilot p JOIN awyrendy a ON p.enw_awyren = a.enw_awyren ORDER BY a.enw_awyren
SELECT p.enw_peilot, a.enw_awyren FROM sgiliau_peilot p JOIN awyrendy a ON p.enw_awyren = a.enw_awyren ORDER BY p.oedran DESC, a.enw_awyren LIMIT 100
SELECT DISTINCT a.enw_awyren, p.enw_peilot FROM sgiliau_peilot p JOIN awyrendy a ON p.enw_awyren = a.enw_awyren WHERE p.oedran = ( SELECT MAX(oedran) FROM sgiliau_peilot WHERE enw_awyren = p.enw_awyren )
SELECT enw_peilot, MAX(oedran) AS oedran_mwyaf FROM sgiliau_peilot GROUP BY enw_peilot
SELECT DISTINCT p.enw_peilot, MAX(p.oedran) AS oedran_mwyaf FROM sgiliau_peilot p GROUP BY p.enw_peilot
SELECT a.lleoliad, COUNT(p.enw_peilot) AS nifer, AVG(p.oedran) AS oedran_cyfartalog FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren GROUP BY a.lleoliad
SELECT a.lleoliad, COUNT(p.enw_peilot) AS nifer_peilotiaid, AVG(p.oedran) AS oedran_cyfartalog FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren GROUP BY a.lleoliad
SELECT COUNT(*) FROM sgiliau_peilot WHERE AVG(oedran) < 35 GROUP BY enw_awyren
SELECT enw_awyren, COUNT(*) AS nifer_peilotiaid FROM sgiliau_peilot WHERE oedran < 35 GROUP BY enw_awyren
SELECT a.lleoliad FROM sgiliau_peilot sp JOIN awyrendy a ON sp.enw_awyren = a.enw_awyren ORDER BY sp.oedran ASC LIMIT 1
SELECT a.lleoliad FROM sgiliau_peilot sp JOIN awyrendy a ON sp.enw_awyren = a.enw_awyren ORDER BY sp.oedran ASC LIMIT 1
SELECT enw_peilot, oedran FROM sgiliau_peilot WHERE enw_awyren IN (SELECT enw_awyren FROM awyrendy WHERE lleoliad = 'Austin')
SELECT enw_peilot, oedran FROM sgiliau_peilot WHERE enw_awyren IN (SELECT enw_awyren FROM awyrendy WHERE lleoliad = 'Austin')
SELECT enw_peilot FROM sgiliau_peilot ORDER BY enw_peilot WHERE oedran > (SELECT MIN(oedran) FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub')
SELECT DISTINCT p.enw_peilot FROM sgiliau_peilot p JOIN awyrendy a ON p.enw_awyren = a.enw_awyren JOIN sgiliau_peilot p2 ON p2.enw_awyren = a.enw_awyren WHERE p.oedran > p2.oedran ORDER BY p.enw_peilot
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran < (SELECT AVG(oedran) FROM sgiliau_peilot WHERE enw_awyren = 'F-14 Fighter')
SELECT AVG(oedran) FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren IN (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_aw
SELECT DISTINCT a.enw_awyren FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren WHERE a.enw_awyren LIKE '%Bomber%'
SELECT DISTINCT s.enw_awyren FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren WHERE a.lleoliad LIKE '%Bomber%'
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > (SELECT AVG(oedran) FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren IN (SELECT enw_awyren FROM awyrendy WHERE lleoliad = 'Piper Cub'))))
SELECT SUM(oedran) FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot ORDER BY oedran ASC LIMIT 1) AND enw_awyren IN (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_awyren = (SELECT enw_awyren
SELECT d.enw FROM dosbarth d JOIN (SELECT id_dosbarth, MAX(arwynebedd_km) AS max_arwynebedd FROM dosbarth GROUP BY id_dosbarth) sub ON d.id_dosbarth = sub.id_dosbarth WHERE d.arwynebedd_km = sub.max_arwynebedd
SELECT arwynebedd_km, gwefan_llywodraeth FROM dosbarth ORDER BY poblogaeth ASC LIMIT 1
SELECT d.enw, d.poblogaeth FROM dosbarth d WHERE d.arwynebedd_km > (SELECT AVG(arwynebedd_km) FROM dosbarth)
SELECT MAX(arwynebedd_km) AS arwynebedd_mwyaf, AVG(arwynebedd_km) AS arwynebedd_cyfartalog FROM dosbarth
SELECT SUM(d.poblogaeth) FROM dosbarth d INNER JOIN ( SELECT id_dosbarth FROM dosbarth ORDER BY arwynebedd_km DESC LIMIT 3 ) top3 ON d.id_dosbarth = top3.id_dosbarth
SELECT d.id_dosbarth, d.enw, d.gwe_fan_llywodraeth FROM dosbarth d ORDER BY d.poblogaeth
SELECT d.enw FROM dosbarth d WHERE d.gwe_fan_llywodraeth LIKE '%gov%'
SELECT d.id_dosbarth, d.enw FROM dosbarth d WHERE d.poblogaeth > 4000 OR d.arwynebedd_km > 3000
SELECT l.enw, l.teitl_araith FROM llefarydd l
SELECT AVG(l.pwyntiau) AS cyfartalog_pwyntiau, AVG(l.oedran) AS cyfartalog_oedran FROM llefarydd l JOIN dosbarth_llefarydd dl ON l.id_llefarydd = dl.id_llefarydd JOIN dosbarth d ON dl.id_dosbarth = d.id_dosbarth WHERE l.safle = 1
SELECT enw, pwyntiau FROM llefarydd WHERE oedran < 40
SELECT l.enw FROM llefarydd l ORDER BY l.oedran DESC LIMIT 1
SELECT l.enw FROM llefarydd l WHERE l.pwyntiau < (SELECT AVG(pwyntiau) FROM llefarydd)
SELECT d.enw FROM dosbarth d JOIN dosbarth_llefarydd dl ON d.id_dosbarth = dl.id_dosbarth JOIN llefarydd l ON dl.id_llefarydd = l.id_llefarydd GROUP BY d.id_dosbarth ORDER BY SUM(l.pwyntiau) DESC LIMIT 1
SELECT DISTINCT l.enw FROM llefarydd l JOIN dosbarth_llefarydd dl ON l.id_llefarydd = dl.id_llefarydd JOIN dosbarth d ON dl.id_dosbarth = d.id_dosbarth WHERE d.blwyddyn_dechrau < '2004'
SELECT d.enw, COUNT(dl.id_llefarydd) AS n_llefarydd FROM dosbarth d LEFT JOIN dosbarth_llefarydd dl ON d.id_dosbarth = dl.id_dosbarth GROUP BY d.id_dosbarth, d.enw
SELECT DISTINCT d.enw FROM dosbarth d JOIN dosbarth_llefarydd dl ON d.id_dosbarth = dl.id_dosbarth JOIN llefarydd l ON dl.id_llefarydd = l.id_llefarydd WHERE l.safle IN (1, 2)
SELECT DISTINCT d.enw FROM dosbarth d INNER JOIN dosbarth_llefarydd dl ON d.id_dosbarth = dl.id_dosbarth INNER JOIN llefarydd l ON dl.id_llefarydd = l.id_llefarydd GROUP BY d.id_dosbarth HAVING COUNT(*) > 1
SELECT COUNT(*) FROM dosbarth WHERE id_dosbarth NOT IN (SELECT DISTINCT id_dosbarth FROM dosbarth_llefarydd)
SELECT l.enw FROM llefarydd l WHERE l.id_llefarydd NOT IN (SELECT DISTINCT id_llefarydd FROM dosbarth_llefarydd)
SELECT SUM(d.poblogaeth) AS cyfanswm_poblogaeth, AVG(d.poblogaeth) AS poblogaeth_gyfartalog FROM dosbarth d INNER JOIN dosbarth_llefarydd dl ON d.id_dosbarth = dl.id_dosbarth INNER JOIN llefarydd l ON dl.id_llefarydd = l.id_llefarydd GROUP BY d.id_dosbarth
SELECT c.teitl FROM cerfluniau c JOIN artistiaid a ON c.id_cerflunydd = a.id_artist WHERE a.blwyddyn_marwolaeth IS NOT NULL AND c.blwyddyn = ( SELECT MAX(c2.blwyddyn) FROM cerfluniau c2 JOIN artistiaid a2 ON c2.id_cerflunydd = a2.id_artist WHERE a2.blwyddyn_marwolaeth IS NOT NULL )
SELECT c.teitl FROM cerfluniau c JOIN artistiaid a ON c.id_cerflunydd = a.id_artist ORDER BY c.blwyddyn DESC LIMIT 1
SELECT teitl, lleoliad FROM paentiadau ORDER BY blwyddyn ASC LIMIT 1
SELECT p.teitl, p.lleoliad FROM paentiadau p ORDER BY p.blwyddyn ASC LIMIT 1
SELECT DISTINCT c.teitl FROM cerfluniau c JOIN artistiaid a ON c.id_cerflunydd = a.id_artist WHERE c.lleoliad = 'Oriel 226'
SELECT c.teitl FROM cerfluniau c WHERE c.lleoliad = 'Oriel 226'
SELECT teitl, lleoliad FROM paentiadau
SELECT p.teitl, p.lleoliad FROM paentiadau p
SELECT teitl, lleoliad FROM cerfluniau
SELECT c.teitl, c.lleoliad FROM cerfluniau c JOIN artistiaid a ON c.id_cerflunydd = a.id_artist
SELECT cyfrwng FROM paentiadau WHERE id_paentiad = 80
SELECT cyfrwng FROM paentiadau WHERE id_paentiad = 80
SELECT cyfenw, enw_cyntaf FROM artistiaid WHERE blwyddyn_geni > 1850
SELECT cyfenw FROM artistiaid WHERE blwyddyn_geni > 1850
SELECT a.cyfenw, c.blwyddyn FROM cerfluniau c JOIN artistiaid a ON c.id_cerflunydd = a.id_artist WHERE c.lleoliad != 'Oriel 226'
SELECT cyfenw, blwyddyn FROM artistiaid WHERE id_artist IN (SELECT id_cerflunydd FROM cerfluniau WHERE lleoliad != 'Oriel 226')
SELECT DISTINCT a.cyfenw, a.enw_cyntaf FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.blwyddyn < 1900
SELECT DISTINCT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.blwyddyn < 1900
SELECT DISTINCT blwyddyn_geni FROM artistiaid WHERE id_artist IN (SELECT id_cerflunydd FROM cerfluniau WHERE blwyddyn > 1920)
SELECT DISTINCT a.blwyddyn_geni FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.blwyddyn > 1920
SELECT cyfenw, enw_cyntaf FROM artistiaid ORDER BY blwyddyn_geni ASC, blwyddyn_marwolaeth DESC LIMIT 1
SELECT cyfenw FROM artistiaid ORDER BY blwyddyn_geni ASC, blwyddyn_marwolaeth DESC LIMIT 1
SELECT (blwyddyn_marwolaeth - blwyddyn_geni) AS oedran FROM artistiaid WHERE blwyddyn_marwolaeth IS NOT NULL AND blwyddyn_geni IS NOT NULL AND (blwyddyn_marwolaeth - blwyddyn_geni) = (SELECT MIN(blwyddyn_marwolaeth - blwyddyn_geni) FROM artistiaid WHERE blwyddyn_marwolaeth IS NOT NULL AND blwyddyn_geni IS NOT NULL)
SELECT MIN((j.bluwyddyn_marwolaeth - j.bluwyddyn_geni)) AS oedran FROM artistiaid j
SELECT a.enw_cyntaf, (jailblwydd_geni - 1900) AS oedran FROM artistiaid a ORDER BY (jailblwydd_marwolaeth - jailblwydd_geni) DESC LIMIT 1
SELECT a.enw_cyntaf, (jain - a.blwyddyn_geni) AS oedran FROM artistiaid a JOIN ( SELECT id_artist, MAX(blwyddyn_marwolaeth) - MIN(blwyddyn_geni) AS diff FROM artistiaid GROUP BY id_artist ) j ON a.id_artist = j.id_artist ORDER BY j.diff DESC LIMIT 1
SELECT COUNT(*) FROM paentiadau WHERE lleoliad = 'Oriel 240'
SELECT COUNT(*) FROM paentiadau WHERE lleoliad = 'Oriel 240'
SELECT COUNT(*) FROM paentiadau WHERE id_peintiwr = (SELECT id_artist FROM artistiaid ORDER BY blwyddyn_geni - COALESCE(blwyddyn_marwolaeth, 9999999999) ASC LIMIT 1)
SELECT COUNT(*) FROM paentiadau WHERE id_peintiwr = (SELECT id_artist FROM artistiaid ORDER BY blwyddyn_geni DESC, blwyddyn_marwolaeth DESC NULLS LAST LIMIT 1)
SELECT p.teitl, p.blwyddyn FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.enw_cyntaf = 'Mary'
SELECT p.teitl, p.blwyddyn FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.enw_cyntaf = 'Mary'
SELECT p.lled_mm FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.blwyddyn_geni < 1850
SELECT AVG(p.lled_mm) FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.blwyddyn_geni < 1850
SELECT p.lleoliad, p.cyfrwng FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.enw_cyntaf = 'Pablo'
SELECT DISTINCT lleoliad, cyfrwng FROM paentiadau WHERE id_peintiwr IN (SELECT id_artist FROM artistiaid WHERE enw_cyntaf = 'Pablo')
SELECT DISTINCT a.cyfenw, a.enw_cyntaf FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd
SELECT DISTINCT a.cyfenw FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd
SELECT DISTINCT a.cyfenw, a.enw_cyntaf FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' INTERSECT SELECT a.cyfenw, a.enw_cyntaf FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'lithograffig'
SELECT DISTINCT a.cyfenw, a.enw_cyntaf FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng IN ('olew', 'lithograffig') AND a.id_artist IN ( SELECT id_peintiwr FROM paentiadau WHERE cyfrwng = 'lithograffig' INTERSECT SELECT id_peintiwr FROM paentiadau WHERE cyfrwng = 'olew' )
SELECT a.blwyddyn_geni FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.blwyddyn = 1884 AND p.lleoliad = 'cynfas'
SELECT blwyddyn_geni FROM artistiaid WHERE id_artist IN (SELECT id_peintiwr FROM paentiadau WHERE blwyddyn = 1884)
SELECT DISTINCT a.enw_cyntaf FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' AND p.lleoliad = 'Oriel 241'
SELECT a.enw_cyntaf FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' AND p.lleoliad = 'Oriel 241'
SELECT cyfrwng, COUNT(*) AS niferoedd FROM paentiadau GROUP BY cyfrwng UNION ALL SELECT cyfrwng, COUNT(*) AS niferoedd FROM cerfluniau GROUP BY cyfrwng
SELECT cyfrwng, COUNT(*) AS n FROM paentiadau GROUP BY cyfrwng UNION ALL SELECT cyfrwng, COUNT(*) AS n FROM cerfluniau GROUP BY cyfrwng
SELECT cyfrwng, AVG(uchder_mm) AS cyfartale_uchder FROM paentiadau GROUP BY cyfrwng
SELECT cyfrwng, AVG(uchder_mm) AS cyfartalog_uchder FROM paentiadau GROUP BY cyfrwng
SELECT lleoliad, COUNT(*) AS nifer FROM paentiadau WHERE blwyddyn < 1900 GROUP BY lleoliad
SELECT COUNT(*) FROM paentiadau WHERE blwyddyn < 1900
SELECT teitl FROM paentiadau WHERE blwyddyn > 1910 AND cyfrwng = 'olew'
SELECT p.teitl FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.cyfrwng = 'olew' AND p.blwyddyn > 1910
SELECT DISTINCT a.cyfenw FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' AND p.lleoliad = 'Oriel 240'
SELECT DISTINCT a.cyfenw FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.cyfrwng = 'olew' AND p.lleoliad = 'Oriel 240'
SELECT DISTINCT p.teitl FROM paentiadau p JOIN paentiadau p2 ON p.id_peintiwr = p2.id_peintiwr WHERE p.uchder_mm > p2.uchder_mm AND p.lleoliad = 'cynfas' AND p2.lleoliad = 'cynfas'
SELECT DISTINCT p.teitl FROM paentiadau p JOIN paentiadau p2 ON p.id_peintiwr = p2.id_peintiwr WHERE p.uchder_mm > p2.uchder_mm AND p.lleoliad = 'cynfas' AND p2.lleoliad = 'cynfas'
SELECT DISTINCT p.id_paentiad FROM paentiadau p WHERE p.blwyddyn > (SELECT p2.blwyddyn FROM paentiadau p2 WHERE p2.lleoliad = 'Oriel 240')
SELECT DISTINCT p.id_paentiad FROM paentiadau p JOIN paentiadau p2 ON p.id_paentiad != p2.id_paentiad WHERE p2.teitl = 'Oriel 240' AND p.blwyddyn < p2.blwyddyn
SELECT * FROM paentiadau ORDER BY blwyddyn ASC LIMIT 1
SELECT id_paentiad FROM paentiadau ORDER BY blwyddyn ASC LIMIT 1
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.teitl LIKE '%benyw%'
SELECT a.cyfenw FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflun WHERE c.teitl LIKE '%benyw%'
SELECT DISTINCT cyfenw FROM artistiaid JOIN paentiadau ON artistiaid.id_artist = paentiadau.id_peintiwr ORDER BY cyfenw
SELECT DISTINCT p.teitl FROM paentiadau p ORDER BY p.teitl
SELECT DISTINCT a.cyfenw, p.teitl, p.uchder_mm, p.lled_mm FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist ORDER BY p.uchder_mm DESC, p.lled_mm DESC
SELECT cyfenw FROM artistiaid JOIN paentiadau ON artistiaid.id_artist = paentiadau.id_peintiwr ORDER BY paentiadau.uchder_mm DESC
SELECT DISTINCT p.teitl, c.teitl FROM paentiadau p JOIN cerfluniau c ON p.id_peintiwr = c.id_cerflunydd WHERE p.blwyddyn BETWEEN 1900 AND 1950 AND c.blwyddyn BETWEEN 1900 AND 1950
SELECT DISTINCT p.teitl AS paentiadau, c.teitl AS cerfluniau FROM paentiadau p JOIN cerfluniau c ON p.id_peintiwr = c.id_cerflunydd WHERE p.blwyddyn BETWEEN 1900 AND 1950 OR c.blwyddyn BETWEEN 1900 AND 1950
SELECT DISTINCT p.teitl, c.teitl FROM paentiadau p JOIN cerfluniau c ON p.id_peintiwr = c.id_cerflunydd JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.id_artist = 222
SELECT DISTINCT p.teitl, c.teitl FROM paentiadau p JOIN cerfluniau c ON p.id_peintiwr = c.id_cerflunydd JOIN artistiaid a ON p.id_peintiwr = a.id_artist AND c.id_cerflunydd = a.id_artist WHERE a.id_artist = 222
SELECT a.cyfenw FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.blwyddyn < 1900 GROUP BY a.id_artist ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.cyfenw, COUNT(p.id_paentiad) AS nifer_paentiadau FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.blwyddyn < 1900 GROUP BY a.id_artist ORDER BY nifer_paentiadau DESC LIMIT 1
SELECT a.enw_cyntaf FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd GROUP BY a.id_artist ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.enw_cyntaf FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd GROUP BY a.id_artist ORDER BY COUNT(*) DESC LIMIT 1
SELECT p.teitl FROM paentiadau p WHERE p.lled_mm < 600 OR p.uchder_mm > 800
SELECT teitl FROM paentiadau WHERE lled_mm < 600 OR uchder_mm > 800
SELECT DISTINCT p.lleoliad FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.blwyddyn_geni < 1885 OR a.blwyddyn_marwolaeth > 1930
SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn < 1885 OR blwyddyn > 1930 UNION SELECT DISTINCT lleoliad FROM cerfluniau WHERE blwyddyn < 1885 OR blwyddyn > 1930
SELECT id_paentiad FROM paentiadau WHERE uchder_mm > 500 AND uchder_mm < 2000
SELECT id_paentiad FROM paentiadau WHERE uchder_mm < 500 AND uchder_mm > 2000
SELECT DISTINCT lleoliad FROM paentiadau WHERE cyfrwng_ar IN ('panel', 'cynfas')
SELECT DISTINCT lleoliad FROM paentiadau WHERE cyfrwng_ar IN ('panel', 'cynfas')
SELECT DISTINCT p.lleoliad FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.blwyddyn_geni < 1885 AND a.blwyddyn_marwolaeth > 1930
SELECT DISTINCT p.lleoliad FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.blwyddyn_geni < 1885 AND a.blwyddyn_marwolaeth > 1930
SELECT AVG(uchder_mm) AS cyfartalog_uchder, AVG(lled_mm) AS cyfartalog_lled FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = 'Oriel 241'
SELECT AVG(uchder_mm) AS uchder_cyfartalog, AVG(lled_mm) AS lled_cyfartalog FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = 'Oriel 241'
SELECT MAX(uchder_mm) FROM paentiadau WHERE blwyddyn < 1900
SELECT p.uchder_mm, p.id_paentiad FROM paentiadau p WHERE p.blwyddyn < 1900 ORDER BY p.blwyddyn DESC LIMIT 1
SELECT blwyddyn, MAX(uchder_mm) AS uchder_mwyaf, MAX(lled_mm) AS lled_mwyaf FROM paentiadau GROUP BY blwyddyn
SELECT blwyddyn, MAX(uchder_mm) AS uchder_mwyaf, MAX(lled_mm) AS lled_mwyaf FROM paentiadau GROUP BY blwyddyn
SELECT cyfenw, AVG(uchder_mm) AS cyfartalog_uchder, AVG(lled_mm) AS cyfartalog_lled FROM paentiadau JOIN artistiaid ON paentiadau.id_peintiwr = artistiaid.id_artist GROUP BY id_peintiwr, cyfenw ORDER BY cyfenw
SELECT cyfenw, cyfrwng_ar, AVG(uchder_mm) AS uchder_cyfartalog, AVG(lled_mm) AS lled_cyfartalog FROM paentiadau JOIN artistiaid ON paentiadau.id_peintiwr = artistiaid.id_artist GROUP BY cyfenw, cyfrwng_ar ORDER BY cyfenw
SELECT a.enw_cyntaf, COUNT(p.id_paentiad) AS nifer_gweithiau FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.id_artist HAVING COUNT(p.id_paentiad) >= 2
SELECT a.enw_cyntaf, COUNT(p.id_paentiad) AS nifer_paentiadau FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.id_artist HAVING COUNT(p.id_paentiad) >= 2 ORDER BY nifer_paentiadau DESC
SELECT DISTINCT a.blwyddyn_marwolaeth FROM artistiaid a WHERE a.id_artist IN ( SELECT id_peintiwr FROM paentiadau GROUP BY id_peintiwr HAVING COUNT(*) <= 3 )
SELECT a.blwyddyn_marwolaeth FROM artistiaid a WHERE a.id_artist IN ( SELECT id_peintiwr FROM paentiadau GROUP BY id_peintiwr HAVING COUNT(*) < 4 )
SELECT a.blwyddyn_marwolaeth FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd GROUP BY a.id_artist ORDER BY COUNT(*) ASC LIMIT 1
SELECT a.blwyddyn_marwolaeth FROM artistiaid a INNER JOIN ( SELECT id_cerflunydd, COUNT(*) AS n FROM cerfluniau GROUP BY id_cerflunydd ORDER BY n ASC LIMIT 1 ) c ON a.id_artist = c.id_cerflunydd
SELECT id_paentiad, uchder_mm FROM paentiadau WHERE lleoliad = 'Oriel 240' ORDER BY lled_mm DESC LIMIT 1
SELECT uchder_mm, id_paentiad FROM paentiadau WHERE lleoliad = 'Oriel 240' ORDER BY lled_mm ASC LIMIT 1
SELECT DISTINCT p.id_paentiad FROM paentiadau p WHERE p.lleoliad = 'Oriel 240' AND p.id_paentiad NOT IN ( SELECT p2.id_paentiad FROM paentiadau p2 WHERE p2.lleoliad = 'Oriel 240' AND p2.blwyddyn > p.blwyddyn )
SELECT id_paentiad FROM paentiadau WHERE blwyddyn < (SELECT MIN(blwyddyn) FROM paentiadau WHERE lleoliad = 'Oriel 240')
SELECT id_paentiad FROM paentiadau WHERE blwyddyn > 1900 AND uchder_mm > (SELECT MAX(uchder_mm) FROM paentiadau WHERE blwyddyn > 1900)
SELECT id_paentiad FROM paentiadau WHERE blwyddyn > 1900 AND (blwyddyn, lled_mm, uchder_mm) > (SELECT blwyddyn, MAX(lled_mm), MAX(uchder_mm) FROM paentiadau WHERE blwyddyn > 1900 GROUP BY blwyddyn ORDER BY MAX(lled_mm) + MAX(uchder_mm) DESC LIMIT 1)
SELECT a.cyfenw, COUNT(p.id_paentiad) AS nifer_weithiau FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' GROUP BY a.id_artist, a.cyfenw ORDER BY nifer_weithiau DESC LIMIT 3
SELECT a.cyfenw, COUNT(p.id_paentiad) AS nifer_paentiadau FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' GROUP BY a.id_artist, a.cyfenw ORDER BY nifer_paentiadau DESC LIMIT 1
SELECT id_paentiad, lleoliad, teitl FROM paentiadau WHERE cyfrwng = 'olew' ORDER BY blwyddyn
SELECT id_paentiad, lleoliad, teitl FROM paentiadau WHERE cyfrwng = 'olew' ORDER BY blwyddyn
SELECT blwyddyn, lleoliad, teitl FROM paentiadau WHERE uchder_mm > 1000 ORDER BY teitl
SELECT p.blwyddyn, p.lleoliad, a.cyfenw FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.blwyddyn > 1000 ORDER BY a.cyfenw
SELECT a.cyfenw, a.enw_cyntaf FROM artistiaid a WHERE a.id_artist IN (SELECT DISTINCT id_peintiwr FROM paentiadau) AND a.id_artist NOT IN (SELECT DISTINCT id_cerflunydd FROM cerfluniau)
SELECT cyfenw, enw_cyntaf FROM artistiaid WHERE id_artist IN (SELECT DISTINCT id_peintiwr FROM paentiadau) AND id_artist NOT IN (SELECT DISTINCT id_cerflunydd FROM cerfluniau)
SELECT DISTINCT p.lleoliad FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.blwyddyn < 1885 AND p.cyfrwng_ar = 'cynfas'
SELECT p.teitl FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.blwyddyn < 1885 AND p.cyfrwng_ar != 'cynfas'
SELECT COUNT(*) FROM ras
SELECT COUNT(*) FROM ras
SELECT gyrrwr_buddugol, tim_buddugol FROM ras ORDER BY tim_buddugol DESC
SELECT r.enw_ras, r.gyrrwr_buddugol, r.tim_buddugol FROM ras r ORDER BY r.tim_buddugol
SELECT DISTINCT g.enw_gyrrwr FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.safle_blaen != 'Junior Strous'
SELECT r.enw_ras FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr WHERE g.cystadleuydd = 'Junior Strous' AND r.safle_blaen != 'Junior Strous'
SELECT gyrrwr_gwneuthurwr FROM gyrrwr ORDER BY oedran DESC
SELECT DISTINCT gwneuthurwr FROM gyrrwr ORDER BY oedran ASC
SELECT DISTINCT cystadleuydd FROM gyrrwr WHERE oedran >= 20
SELECT DISTINCT cystadleuydd FROM gyrrwr WHERE oedran >= 20
SELECT MAX(oedran) AS oedran_mwyaf, MIN(oedran) AS oedran_lleiaf FROM gyrrwr
SELECT MAX(oedran) AS oedran_mwyaf, MIN(oedran) AS oedran_lleiaf FROM gyrrwr
SELECT COUNT(DISTINCT peiriant) FROM gyrrwr WHERE oedran > 30 OR oedran < 20
SELECT COUNT(DISTINCT peiriant) FROM gyrrwr WHERE oedran > 30 OR oedran < 20
SELECT gyrrwr.enw_gyrrwr FROM gyrrwr JOIN ras ON gyrrwr.id_gyrrwr = ras.id_gyrrwr ORDER BY ras.safle_blaen DESC
SELECT DISTINCT g.enw_gyrrwr FROM gyrrwr g ORDER BY g.enw_gyrrwr DESC
SELECT g.enw_gyrrwr, r.enw_ras FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr
SELECT g.enw_gyrrwr, r.enw_ras FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr
SELECT g.enw_gyrrwr, COUNT(r.id_gyrrwr) AS nifer_rasys FROM gyrrwr g LEFT JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.id_gyrrwr, g.enw_gyrrwr
SELECT gyrrwr.id_gyrrwr, COUNT(ras.ffordd) AS nifer_rasys FROM gyrrwr LEFT JOIN ras ON gyrrwr.id_gyrrwr = ras.id_gyrrwr GROUP BY gyrrwr.id_gyrrwr
SELECT oedran FROM gyrrwr WHERE id_gyrrwr = (SELECT id_gyrrwr FROM ras GROUP BY id_gyrrwr ORDER BY COUNT(*) DESC LIMIT 1)
SELECT g.oedran FROM gyrrwr g JOIN ( SELECT id_gyrrwr, COUNT(*) AS nifer_rasys FROM ras GROUP BY id_gyrrwr ORDER BY nifer_rasys DESC LIMIT 1 ) r ON g.id_gyrrwr = r.id_gyrrwr
SELECT g.enw_gyrrwr, g.oedran FROM gyrrwr g INNER JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.id_gyrrwr HAVING COUNT(*) >= 2
SELECT DISTINCT g.enw_gyrrwr, g.oedran FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.id_gyrrwr HAVING COUNT(r.enw_ras) >= 2
SELECT DISTINCT r.enw_ras FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE g.oedran >= 26
SELECT DISTINCT r.enw_ras FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE g.oedran >= 26
SELECT enw_gyrrwr FROM gyrrwr WHERE gwneuthurwr != 'Bugatti'
SELECT enw_gyrrwr FROM gyrrwr WHERE gwneuthurwr != 'Bugatti'
SELECT gwneuthurwr, COUNT(*) AS n_gyrwyr FROM gyrrwr GROUP BY gwneuthurwr
SELECT gwneuthurwr, COUNT(*) oedran FROM gyrrwr GROUP BY gwneuthurwr
SELECT peiriant, COUNT(*) AS cyfrif FROM gyrrwr GROUP BY peiriant ORDER BY cyfrif DESC LIMIT 1
SELECT peiriant FROM gyrrwr GROUP BY peiriant ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT p.peiriant FROM gyrrwr p GROUP BY p.peiriant HAVING COUNT(*) >= 2
SELECT DISTINCT peiriant FROM gyrrwr GROUP BY peiriant HAVING COUNT(*) >= 2
SELECT enw_gyrrwr FROM gyrrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM ras)
SELECT enw_gyrrwr FROM gyrrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM ras)
SELECT DISTINCT gwneuthurwr FROM gyrrwr WHERE oedran < 20 UNION SELECT DISTINCT gwneuthurwr FROM gyrrwr WHERE oedran > 30
SELECT DISTINCT g.gwneuthurwr FROM gyrrwr g WHERE g.oedran < 20 UNION SELECT DISTINCT g.gwneuthurwr FROM gyrrwr g WHERE g.oedran > 30
SELECT DISTINCT r.tim_buddugol FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr WHERE r.tim_buddugol IS NOT NULL GROUP BY r.tim_buddugol HAVING COUNT(*) > 1
SELECT DISTINCT r.tim_buddugol FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr GROUP BY r.tim_buddugol HAVING COUNT(*) > 1
SELECT DISTINCT g.enw_gyrrwr FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.safle_blaen IN ('James Hinchcliffe', 'Carl Skerlong') AND g.id_gyrrwr IN ( SELECT r2.id_gyrrwr FROM ras r2 WHERE r2.safle_blaen = 'James Hinchcliffe' AND r2.ffordd = ( SELECT r3.ffordd FROM ras r3 WHERE r3.safle_blaen = 'Carl Skerlong' ORDER BY r3.ffordd DESC LIMIT 1 ) )
SELECT DISTINCT g.enw_gyrrwr FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.safle_blaen = 'James Hinchcliffe' OR r.safle_blaen = 'Carl Skerlong'
SELECT DISTINCT g.enw_gyrrwr FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.safle_blaen != 'James Hinchcliffe'
SELECT g.enw_gyrrwr FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.safle_blaen != 'James Hinchcliffe'
SELECT COUNT(*) FROM ieithoedd
SELECT COUNT(*) FROM ieithoedd
SELECT i.enw FROM ieithoedd_swyddogol es JOIN ieithoedd i ON es.id_iaith = i.id JOIN gwledydd g ON es.id_gwlad = g.id ORDER BY g.sgor_gyffredinol DESC, i.enw ASC
SELECT e.enw FROM ieithoedd e ORDER BY e.enw
SELECT i.enw FROM ieithoedd i WHERE i.enw LIKE '%eg%'
SELECT DISTINCT i.enw FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith WHERE is.id_gwlad IN (SELECT id FROM gwledydd WHERE enw LIKE '%eg%')
SELECT g.enw FROM gwledydd g ORDER BY g.sgor_gyffredinol DESC
SELECT g.enw FROM gwledydd g ORDER BY g.sgor_gyffredinol DESC
SELECT AVG(sgor_cyfiawnder) FROM gwledydd
SELECT AVG(g.sgor_cyfiawnder) FROM gwledydd g
SELECT MAX(sgor_iechyd) AS mwyaf, MIN(sgor_iechyd) AS lleiaf FROM gwledydd WHERE enw != 'Norwy'
SELECT MAX(sgor_iechyd) AS mwyaf, MIN(sgor_iechyd) AS lleiaf FROM gwledydd WHERE enw != 'Norwy'
SELECT COUNT(DISTINCT id_iaith) FROM ieithoedd_swyddogol
SELECT COUNT(*) FROM ieithoedd_swyddogol
SELECT g.enw FROM gwledydd g ORDER BY g.sgor_addysg DESC
SELECT g.enw FROM gwledydd g ORDER BY g.sgor_addysg DESC
SELECT g.enw FROM gwledydd g ORDER BY g.sgor_gwleidyddiaeth DESC LIMIT 1
SELECT g.enw FROM gwledydd g ORDER BY g.sgor_gwleidyddiaeth DESC LIMIT 1
SELECT g.enw AS gwlad, i.enw AS ieithoedd FROM gwledydd g JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad JOIN ieithoedd i ON is.id_iaith = i.id
SELECT g.enw AS enw_gwlad, i.enw AS enw_ieithoedd FROM gwledydd g JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad JOIN ieithoedd i ON is.id_iaith = i.id
SELECT i.enw, COUNT(*) AS nifer_gwledydd FROM ieithoedd_swyddogol es JOIN ieithoedd i ON es.id_iaith = i.id GROUP BY i.enw
SELECT i.enw, COUNT(is.id_gwlad) AS nifer_gwledydd FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith GROUP BY i.enw
SELECT i.enw FROM ieithoedd_swyddogol is JOIN ieithoedd i ON is.id_iaith = i.id GROUP BY is.id_iaith ORDER BY COUNT(*) DESC LIMIT 1
SELECT i.enw FROM ieithoedd_swyddogol is JOIN gwledydd g ON is.id_gwlad = g.id JOIN ieithoedd i ON is.id_iaith = i.id ORDER BY g.sgor_gyffredinol DESC LIMIT 1
SELECT DISTINCT i.enw FROM ieithoedd_swyddogol es JOIN ieithoedd i ON es.id_iaith = i.id GROUP BY es.id_iaith HAVING COUNT(*) >= 2
SELECT DISTINCT i.enw FROM ieithoedd_swyddogol es JOIN ieithoedd i ON es.id_iaith = i.id JOIN gwledydd g ON es.id_gwlad = g.id GROUP BY es.id_iaith HAVING COUNT(DISTINCT g.id) >= 2
SELECT AVG(g.sgor_gyffredinol) FROM gwledydd g JOIN ieithoedd_swyddogol i ON g.id = i.id_gwlad JOIN ieithoedd e ON i.id_iaith = e.id WHERE e.enw = 'Saesneg'
SELECT AVG(g.sgor_gyffredinol) FROM gwledydd g JOIN ieithoedd_swyddogol i ON g.id = i.id_gwlad JOIN ieithoedd e ON i.id_iaith = e.id WHERE e.enw = 'Saesneg'
SELECT i.enw FROM ieithoedd_swyddogol es JOIN ieithoedd i ON es.id_iaith = i.id GROUP BY i.enw ORDER BY COUNT(*) DESC LIMIT 3
SELECT i.enw FROM ieithoedd_swyddogol is JOIN ieithoedd i ON is.id_iaith = i.id GROUP BY i.id ORDER BY COUNT(*) DESC LIMIT 3
SELECT i.enw FROM ieithoedd_swyddogol is JOIN gwledydd g ON is.id_gwlad = g.id JOIN ieithoedd i ON is.id_iaith = i.id GROUP BY i.enw ORDER BY AVG(g.sgor_gyffredinol) DESC
SELECT DISTINCT i.enw FROM ieithoedd_swyddogol is JOIN ieithoedd i ON is.id_iaith = i.id JOIN gwledydd g ON is.id_gwlad = g.id ORDER BY AVG(g.sgor_gyffredinol) DESC
SELECT g.enw FROM gwledydd g JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad GROUP BY g.id ORDER BY COUNT(*) DESC LIMIT 1
SELECT g.enw FROM gwledydd g INNER JOIN ieithoedd_swyddogol i ON g.id = i.id_gwlad GROUP BY g.id ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT i.enw FROM ieithoedd i WHERE i.id NOT IN (SELECT DISTINCT id_iaith FROM ieithoedd_swyddogol)
SELECT e.enw FROM ieithoedd e WHERE e.id NOT IN (SELECT DISTINCT id_iaith FROM ieithoedd_swyddogol)
SELECT g.enw FROM gwledydd g WHERE NOT EXISTS (SELECT 1 FROM ieithoedd_swyddogol i WHERE i.id_gwlad = g.id)
SELECT g.enw FROM gwledydd g WHERE g.id NOT IN (SELECT DISTINCT id_gwlad FROM ieithoedd_swyddogol)
SELECT DISTINCT i.enw FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith JOIN gwledydd g ON is.id_gwlad = g.id WHERE (g.sgor_gyffredinol > 95 OR g.sgor_gyffredinol < 90)
SELECT DISTINCT i.enw FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith JOIN gwledydd g ON is.id_gwlad = g.id WHERE (g.sgor_gyffredinol > 95 OR g.sgor_gyffredinol < 90)
SELECT DISTINCT gwlad, tref_dinas FROM cyfeiriadau
SELECT DISTINCT gwlad, tref_dinas FROM cyfeiriadau
SELECT DISTINCT c.sir_talaith_rhanbarth FROM cyfeiriadau c JOIN eiddo e ON c.id_cyfeiriad = e.id_cyfeiriad_eiddo
SELECT DISTINCT eiddo.id_eiddo, cyfeiriadau.sir_talaith_rhanbarth FROM eiddo JOIN cyfeiriadau ON eiddo.id_cyfeiriad_eiddo = cyfeiriadau.id_cyfeiriad
SELECT "disgrifiad_nodwedd" FROM "nodweddion" WHERE "enw_nodwedd" = 'pen to'
SELECT DISTINCT disgrifiad_nodwedd FROM nodweddion WHERE enw_nodwedd = 'pen to'
SELECT n.enw_nodwedd, n.disgrifiad_nodwedd FROM nodweddion n JOIN nodweddion_eiddo ne ON n.id_nodwedd = ne.id_nodwedd GROUP BY n.id_nodwedd ORDER BY COUNT(*) DESC LIMIT 1
SELECT n.enw_nodwedd, n.disgrifiad_nodwedd FROM nodweddion n JOIN nodweddion_eiddo ne ON n.id_nodwedd = ne.id_nodwedd GROUP BY n.id_nodwedd ORDER BY COUNT(*) DESC LIMIT 1
SELECT MIN(nifer_ystafelloedd) FROM eiddo
SELECT MIN(nifer_ystafelloedd) FROM eiddo
SELECT COUNT(*) FROM eiddo WHERE mannau_parcio = '1' OR garej_ie_na = '1'
SELECT COUNT(*) FROM eiddo WHERE mannau_parcio = '1' OR garej_ie_na = '1'
SELECT DISTINCT c.disgrifiad_categori_oedran FROM defnyddwyr d JOIN categoriau_oedran_cyf c ON d.cod_categori_oedran = c.cod_categori_oedran WHERE LOWER(d.disgrifiad_categori_oedran) LIKE '%mam%'
SELECT DISTINCT c.disgrifiad_categori_oedran FROM categoriau_oedran_cyf c JOIN defnyddwyr d ON c.cod_categori_oedran = d.cod_categori_oedran WHERE LOWER(d.disgrifiad_categori_oedran) LIKE '%mam%'
SELECT d.enw_cyntaf FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog GROUP BY d.id_defnyddiwr ORDER BY COUNT(*) DESC LIMIT 1
SELECT d.enw_cyntaf FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog GROUP BY d.id_defnyddiwr ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(*) / COUNT(DISTINCT e.id_eiddo) AS cyfartalog_ystafelloedd FROM eiddo e JOIN nodweddion_eiddo ne ON e.id_eiddo = ne.id_eiddo JOIN nodweddion n ON ne.id_nodwedd = n.id_nodwedd JOIN ystafelloedd y ON e.id_eiddo = y.id_eiddo WHERE n.disgrifiad_nodwedd = 'gerddi'
SELECT AVG(CAST(e.nifer_ystafelloedd AS INTEGER)) FROM eiddo e JOIN nodweddion_eiddo ne ON e.id_eiddo = ne.id_eiddo JOIN nodweddion n ON ne.id_nodwedd = n.id_nodwedd WHERE n.enw_nodwedd = 'gardd'
SELECT DISTINCT c.tref_dinas FROM eiddo e JOIN nodweddion_eiddo ne ON e.id_eiddo = ne.id_eiddo JOIN nodweddion n ON ne.id_nodwedd = n.id_nodwedd JOIN cyfeiriadau c ON e.id_cyfeiriad_eiddo = c.id_cyfeiriad WHERE n.enw_nodwedd = 'pwll nofio'
SELECT DISTINCT c.tref_dinas_dinas FROM cyfeiriadau c JOIN eiddo e ON c.id_cyfeiriad = e.id_cyfeiriad_eiddo JOIN nodweddion_eiddo ne ON e.id_eiddo = ne.id_eiddo JOIN nodweddion n ON ne.id_nodwedd = n.id_nodwedd WHERE n.enw_nodwedd = 'Pylau Nofio'
SELECT id_eiddo, pris_gofynnol_gwerthwr FROM eiddo ORDER BY pris_gofynnol_gwerthwr ASC LIMIT 1
SELECT e.enw_eiddo, e.pris_gofynnol_gwerthwr FROM eiddo e ORDER BY e.pris_gofynnol_gwerthwr ASC LIMIT 1
SELECT AVG(CAST(e.nifer_ystafelloedd AS REAL)) FROM eiddo e JOIN ystafelloedd y ON e.id_eiddo = y.id_eiddo
SELECT AVG(CAST(n AS REAL)) FROM (SELECT n FROM eiddo WHERE n IS NOT NULL)
SELECT COUNT(DISTINCT maint_ystafell) FROM ystafelloedd
SELECT COUNT(DISTINCT ystafelloedd.maint_ystafell) FROM ystafelloedd
SELECT d.id_defnyddiwr, d.enw_mewngofnodi, c.llinyn_chwilio FROM defnyddwyr d JOIN chwiliadau_defnyddiwr c ON d.id_defnyddiwr = c.id_defnyddiwr GROUP BY d.id_defnyddiwr, d.enw_mewngofnodi, c.llinyn_chwilio HAVING COUNT(*) >= 2
SELECT d.id_defnyddiwr, d.dilyniant_chwilio FROM chwiliadau_defnyddiwr d GROUP BY d.id_defnyddiwr HAVING COUNT(*) >= 2
SELECT MAX(dyddiad_ac_amser_chwilio) FROM chwiliadau_defnyddiwr
SELECT MAX(dyddiad_ac_amser_chwilio) FROM chwiliadau_defnyddiwr
SELECT d.dyddiad_ac_amser_chwilio, d.llinyn_chwilio FROM chwiliadau_defnyddiwr d ORDER BY d.llinyn_chwilio DESC
SELECT llinyn_chwilio, stamp_dyddiad FROM chwiliadau_defnyddiwr JOIN hanes_eiddo_defnyddiwr ON chwiliadau_defnyddiwr.id_defnyddiwr = hanes_eiddo_defnyddiwr.id_defnyddiwr ORDER BY llinyn_chwilio DESC
SELECT DISTINCT c.cod_post_zip FROM cyfeiriadau c JOIN eiddo e ON c.id_cyfeiriad = e.id_cyfeiriad_eiddo WHERE e.id_defnyddiwr_perchennog IS NULL OR ( SELECT COUNT(*) FROM eiddo e2 WHERE e2.id_defnyddiwr_perchennog = e.id_defnyddiwr_perchennog GROUP BY e2.id_defnyddiwr_perchennog HAVING COUNT(*) <= 2 )
SELECT DISTINCT c.cod_post_zip FROM cyfeiriadau c JOIN eiddo e ON c.id_cyfeiriad = e.id_cyfeiriad_eiddo JOIN defnyddwyr d ON e.id_defnyddiwr_perchennog = d.id_defnyddiwr WHERE d.id_defnyddiwr NOT IN ( SELECT id_defnyddiwr FROM hanes_eiddo_defnyddiwr GROUP BY id_defnyddiwr HAVING COUNT(*) >= 2 )
SELECT d.cod_categori_oedran, d.id_defnyddiwr FROM defnyddwyr d JOIN ( SELECT id_defnyddiwr FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING COUNT(*) = 1 ) c ON d.id_defnyddiwr = c.id_defnyddiwr WHERE d.id_defnyddiwr NOT IN ( SELECT id_defnyddiwr FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING COUNT(*) > 1 )
SELECT DISTINCT d.id_defnyddiwr, c.cod_categori_oedran, c2.cod_categori_defnyddiwr FROM defnyddwyr d JOIN categoriau_oedran_cyf c ON d.cod_categori_oedran = c.cod_categori_oedran JOIN categoriau_defnyddiwr_cyf c2 ON d.cod_categori_defnyddiwr = c2.cod_categori_defnyddiwr JOIN ( SELECT id_defnyddiwr FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING COUNT(*) = 1 ) ch ON d.id_defnyddiwr = ch.id_defnyddiwr WHERE d.id_defnyddiwr NOT IN ( SELECT id_defnyddiwr FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING COUNT(*) > 1 )
SELECT c.disgrifiad_categori_oedran FROM defnyddwyr d JOIN chwiliadau_defnyddiwr cd ON d.id_defnyddiwr = cd.id_defnyddiwr JOIN categoriau_oedran_cyf c ON d.cod_categori_oedran = c.cod_categori_oedran ORDER BY cd.dyddiad_ac_amser_chwilio ASC LIMIT 1
SELECT DISTINCT c.disgrifiad_categori_oedran FROM defnyddwyr d JOIN chwiliadau_defnyddiwr cd ON d.id_defnyddiwr = cd.id_defnyddiwr JOIN categoriau_oedran_cyf c ON d.cod_categori_oedran = c.cod_categori_oedran ORDER BY cd.dyddiad_ac_amser_chwilio ASC LIMIT 1
SELECT DISTINCT d.enw_mewngofnodi FROM defnyddwyr d JOIN categoriau_oedran_cyf c ON d.cod_categori_oedran = c.cod_categori_oedran WHERE c.disgrifiad_categori_oedran = 'Dinesydd Hŷn' ORDER BY d.enw_cyntaf
SELECT DISTINCT d.enw_mewngofnodi FROM defnyddwyr d JOIN categoriau_oedran_cyf c ON d.cod_categori_oedran = c.cod_categori_oedran WHERE c.disgrifiad_categori_oedran = 'hŷn' ORDER BY d.enw_cyntaf
SELECT COUNT(*) FROM chwiliadau_defnyddiwr WHERE yn_brynwr = 'Y'
SELECT COUNT(*) FROM chwiliadau_defnyddiwr WHERE id_defnyddiwr IN (SELECT id_defnyddiwr FROM defnyddwyr WHERE yn_brynwr = 'Y')
SELECT dyddiad_cofrestru FROM defnyddwyr WHERE enw_mewngofnodi = 'ratione'
SELECT DISTINCT d.dyddiad_cofrestru FROM defnyddwyr d WHERE d.enw_mewngofnodi = 'ratione'
SELECT d.enw_cyntaf, d.enw_canol, d.cyfenw, d.enw_mewngofnodi FROM defnyddwyr d WHERE d.yn_werthwr = '1'
SELECT enw_cyntaf, enw_canol, cyfenw, enw_mewngofnodi FROM defnyddwyr WHERE yn_werthwr = 'Y'
SELECT c.llinell_1_rhif_adeilad, c.llinell_2_rhif_stryd, c.tref_dinas FROM cyfeiriadau c JOIN defnyddwyr d ON c.id_cyfeiriad_defnyddiwr = d.id_defnyddiwr JOIN categoriau_oedran_cyf co ON d.cod_categori_oedran = co.cod_categori_oedran WHERE co.disgrifiad_categori_oedran LIKE '%hŷn%'
SELECT DISTINCT c.llinell_1_rhif_adeilad, c.llinell_2_rhif_stryd, c.tref_dinas FROM cyfeiriadau c JOIN defnyddwyr d ON c.id_cyfeiriad_defnyddiwr = d.id_defnyddiwr JOIN categoriau_oedran_cyf co ON d.cod_categori_oedran = co.cod_categori_oedran WHERE co.disgrifiad_categori_oedran = 'hŷn'
SELECT COUNT(*) FROM eiddo JOIN nodweddion_eiddo ON eiddo.id_eiddo = nodweddion_eiddo.id_eiddo GROUP BY eiddo.id_eiddo HAVING COUNT(*) >= 2
SELECT COUNT(*) FROM eiddo WHERE id_eiddo IN (SELECT id_eiddo FROM nodweddion_eiddo GROUP BY id_eiddo HAVING COUNT(*) >= 2)
SELECT e.id_eiddo, COUNT(le.dilyniant_llun) AS nifer_luniau FROM eiddo e LEFT JOIN lluniau_eiddo le ON e.id_eiddo = le.id_eiddo GROUP BY e.id_eiddo
SELECT id_eiddo, COUNT(*) AS nifer_lluniau FROM lluniau_eiddo GROUP BY id_eiddo
SELECT d.enw_mewngofnodi, COUNT(le.dilyniant_llun) AS nifer_lluniau FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog JOIN lluniau_eiddo le ON e.id_eiddo = le.id_eiddo GROUP BY d.id_defnyddiwr, d.enw_mewngofnodi
SELECT d.id_defnyddiwr, COUNT(le.id_eiddo) AS nifer_lluniau FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog JOIN lluniau_eiddo le ON e.id_eiddo = le.id_eiddo GROUP BY d.id_defnyddiwr
SELECT SUM(e.pris_uchaf) FROM eiddo e JOIN defnyddwyr d ON e.id_defnyddiwr_perchennog = d.id_defnyddiwr JOIN categoriau_oedran_cyf c ON d.cod_categori_oedran = c.cod_categori_oedran WHERE c.disgrifiad_categori_oedran IN ('mam sengl', 'myfyriwr')
SELECT SUM(e.pris_uchaf) FROM eiddo e JOIN defnyddwyr d ON e.id_defnyddiwr_perchennog = d.id_defnyddiwr JOIN categoriau_oedran_cyf c ON d.cod_categori_oedran = c.cod_categori_oedran WHERE c.disgrifiad_categori_oedran IN ('mam sengl', 'myfyriwr')
SELECT he.id_eiddo, he.stamp_dyddiad, e.enw_eiddo FROM hanes_eiddo_defnyddiwr he JOIN eiddo e ON he.id_eiddo = e.id_eiddo ORDER BY he.stamp_dyddiad
SELECT he.id_eiddo, he.stamp_dyddiad, e.enw_eiddo FROM hanes_eiddo_defnyddiwr he JOIN eiddo e ON he.id_eiddo = e.id_eiddo ORDER BY he.stamp_dyddiad
SELECT m.disgrifiad_math_eiddo, m.cod_math_eiddo FROM mathau_eiddo_cyf m JOIN ( SELECT cod_math_eiddo, COUNT(*) as cyfrif FROM eiddo GROUP BY cod_math_eiddo ORDER BY cyfrif DESC LIMIT 1 ) AS top_math ON m.cod_math_eiddo = top_math.cod_math_eiddo
SELECT m.disgrifiad_math_eiddo, COUNT(e.id_eiddo) AS cyfrif FROM eiddo e JOIN mathau_eiddo_cyf m ON e.cod_math_eiddo = m.cod_math_eiddo GROUP BY e.cod_math_eiddo ORDER BY cyfrif DESC LIMIT 1
SELECT disgrifiad_categori_oedran FROM categoriau_oedran_cyf WHERE cod_categori_oedran = 'Dros 60'
SELECT disgrifiad_categori_oedran FROM categoriau_oedran_cyf WHERE cod_categori_oedran = 'Dros 60'
SELECT m.disgrifiad_math_ystafell, COUNT(y.rhif_ystafell) AS nifer FROM ystafelloedd y JOIN mathau_ystafell_cyf m ON y.cod_math_ystafell = m.cod_math_ystafell GROUP BY m.disgrifiad_math_ystafell
SELECT maint_ystafell, COUNT(*) FROM ystafelloedd GROUP BY maint_ystafell
SELECT gwlad FROM defnyddwyr WHERE enw_cyntaf = 'Robbie'
SELECT gwlad FROM cyfeiriadau WHERE id_cyfeiriad = (SELECT id_cyfeiriad_defnyddiwr FROM defnyddwyr WHERE enw_cyntaf = 'Robbie')
SELECT d.enw_cyntaf, d.enw_canol, d.cyfenw FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog JOIN ystafelloedd y ON e.id_eiddo = y.id_eiddo WHERE y.rhif_ystafell = ( SELECT y2.rhif_ystafell FROM ystafelloedd y2 WHERE y2.id_eiddo = e.id_eiddo GROUP BY y2.rhif_ystafell HAVING COUNT(*) = 1 )
SELECT d.enw_mewngofnodi || ' ' || d.enw_cyntaf || ' ' || d.cyfenw AS enw_llawn FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog WHERE d.id_defnyddiwr = e.id_defnyddiwr_perchennog
SELECT DISTINCT d1.enw_mewngofnodi, d1.cyfrinair, d1.enw_cyntaf, d1.enw_canol, d1.cyfenw FROM defnyddwyr d1 JOIN hanes_eiddo_defnyddiwr h1 ON d1.id_defnyddiwr = h1.id_defnyddiwr JOIN eiddo e1 ON h1.id_eiddo = e1.id_eiddo JOIN hanes_eiddo_defnyddiwr h2 ON d1.id_defnyddiwr = h2.id_defnyddiwr JOIN eiddo e2 ON h2.id_eiddo = e2.id_eiddo WHERE e1.id_eiddo != e2.id_eiddo
SELECT DISTINCT l.llinyn_chwilio FROM chwiliadau_defnyddiwr l JOIN defnyddwyr d ON l.id_defnyddiwr = d.id_defnyddiwr WHERE d.id_defnyddiwr NOT IN (SELECT DISTINCT id_defnyddiwr_perchennog FROM eiddo)
SELECT DISTINCT d.cyfenw, d.id_defnyddiwr FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog JOIN hanes_eiddo_defnyddiwr h ON d.id_defnyddiwr = h.id_defnyddiwr AND e.id_eiddo = h.id_eiddo JOIN chwiliadau_defnyddiwr c ON d.id_defnyddiwr = c.id_defnyddiwr GROUP BY d.id_defnyddiwr HAVING COUNT(DISTINCT e.id_eiddo) >= 2 AND COUNT(DISTINCT c.id_defnyddiwr) <= 2
SELECT DISTINCT d.cyfenw, d.id_defnyddiwr FROM defnyddwyr d JOIN chwiliadau_defnyddiwr c ON d.id_defnyddiwr = c.id_defnyddiwr JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog GROUP BY d.id_defnyddiwr HAVING COUNT(c.id_defnyddiwr) >= 2 AND COUNT(e.id_eiddo) >= 2
SELECT COUNT(*) FROM beic WHERE pwysau < 780
SELECT enw_cynnyrch, pwysau FROM beic ORDER BY pris DESC
SELECT rhagras, enw, cenedl FROM beiciwr
SELECT MAX(pwysau) AS pwysau_mwyaf, MIN(pwysau) AS pwysau_lleiaf FROM beic
SELECT AVG(b.pris) FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bbf ON b.id = bbf.id_beic WHERE b.deunydd = 'Carbon CC'
SELECT enw, canlyniad FROM beiciwr WHERE cenedl <> 'Rwsia'
SELECT DISTINCT b.id, b.enw_cynnyrch FROM beicwyr_yn_berchen_ar_feiciau bb JOIN beic b ON bb.id_beic = b.id WHERE bb.blwyddyn_brynu > 2015
SELECT b.id, b.enw_cynnyrch FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bpf ON b.id = bpf.id_beic WHERE b.deunydd = 'rasio' GROUP BY b.id, b.enw_cynnyrch HAVING COUNT(DISTINCT bpf.id_beiciwr) >= 4
SELECT id, enw FROM beiciwr WHERE id IN (SELECT id_beiciwr FROM beicwyr_yn_berchen_ar_feiciau GROUP BY id_beiciwr ORDER BY COUNT(*) DESC LIMIT 1)
SELECT DISTINCT b.enw_cynnyrch FROM beicwyr_yn_berchen_ar_feiciau bb JOIN beic b ON bb.id_beic = b.id JOIN beiciwr be ON bb.id_beiciwr = be.id WHERE be.cenedl IN ('Rwsia', 'Prydain Fawr')
SELECT COUNT(DISTINCT rhagras) FROM beiciwr
SELECT COUNT(*) FROM beiciwr WHERE id NOT IN (SELECT id_beiciwr FROM beicwyr_yn_berchen_ar_feiciau WHERE blwyddyn_brynu > 2015)
SELECT DISTINCT b.enw_cynnyrch FROM beicwyr_yn_berchen_ar_feiciau bb JOIN beiciwr bci ON bb.id_beiciwr = bci.id JOIN beic b ON bb.id_beic = b.id WHERE bci.canlyniad > 421.558 AND b.deunydd = 'Rasio Gwahanol'
SELECT b.enw_cynnyrch, b.pris FROM beicwyr_yn_berchen_ar_feiciau bb JOIN beic b ON bb.id_beic = b.id JOIN beiciwr be ON bb.id_beiciwr = be.id WHERE be.enw IN ('Bradley Wiggins', 'Antonio Tauler')
SELECT b.enw, b.cenedl, b.canlyniad FROM beiciwr b WHERE b.id NOT IN ( SELECT id_beiciwr FROM beicwyr_yn_berchen_ar_feiciau JOIN beic f ON beicwyr_yn_berchen_ar_feiciau.id_beic = f.id WHERE f.enw_cynnyrch LIKE '%rasio%' )
SELECT enw_cynnyrch FROM beic WHERE deunydd = 'ffibr'
SELECT b.id_beiciwr, COUNT(b.id_beic) AS nifer_feiciau FROM beicwyr_yn_berchen_ar_feiciau b GROUP BY b.id_beiciwr ORDER BY b.id_beiciwr
SELECT n.blas FROM nwyddau n JOIN eitemau e ON n.id = e.eitem JOIN derbynebau d ON e.derbynneb = d.rhif_derbynneb JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE c.cyfenw = 'Cacen' ORDER BY d.rhif_derbynneb DESC LIMIT 1
SELECT e.derbynneb, n.blas FROM eitemau e JOIN nwyddau n ON e.eitem = n.id WHERE n.bwyd = 'Cacen' ORDER BY e.trefnol DESC LIMIT 1
SELECT c.cyfenw, n.blas FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.bwyd = 'Cwci' ORDER BY n.pris ASC LIMIT 1
SELECT d.rhif_derbynneb, n.blas FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE c.cyfenw = 'Cwci' AND n.bwyd = 'Cwci' ORDER BY n.pris ASC LIMIT 1
SELECT id FROM nwyddau WHERE blas = 'Afal'
SELECT id FROM nwyddau WHERE blas = 'Afal'
SELECT id FROM nwyddau WHERE pris < 3
SELECT id FROM nwyddau WHERE pris < 3
SELECT DISTINCT d.id_cwsmer FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.blas = 'Lemwn' AND n.bwyd = 'Cacen'
SELECT DISTINCT d.id_cwsmer FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE n.blas = 'Lemwn' AND n.bwyd = 'Cacen'
SELECT bwyd, COUNT(DISTINCT d.id_cwsmer) AS nifer_cwsmeriaid FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id GROUP BY bwyd
SELECT COUNT(*) FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.bwyd = 'pob bwyd'
SELECT d.id_cwsmer FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id GROUP BY d.id_cwsmer HAVING COUNT(*) >= 15
SELECT id FROM cwsmeriaid WHERE id IN (SELECT id_cwsmer FROM derbynebau GROUP BY id_cwsmer HAVING COUNT(*) >= 15)
SELECT DISTINCT c.cyfenw FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.bwyd = 'becws' GROUP BY d.rhif_derbynneb HAVING COUNT(*) > 10
SELECT DISTINCT c.cyfenw FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb WHERE e.trefnol > 10
SELECT COUNT(DISTINCT n.blas) FROM nwyddau n JOIN eitemau e ON n.id = e.eitem JOIN derbynebau d ON e.derbynneb = d.rhif_derbynneb JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE c.cyfenw = 'Cacen'
SELECT COUNT(DISTINCT e.eitem) FROM eitemau e JOIN nwyddau n ON e.eitem = n.id WHERE n.blas = 'Cacen'
SELECT DISTINCT n.blas FROM nwyddau n JOIN eitemau e ON n.id = e.eitem JOIN derbynebau d ON e.derbynneb = d.rhif_derbynneb JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE n.bwyd = 'Croissant'
SELECT DISTINCT n.blas FROM nwyddau n WHERE n.bwyd = 'croissant'
SELECT DISTINCT e.eitem FROM eitemau e JOIN derbynebau d ON e.derbynneb = d.rhif_derbynneb JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE c.id = 15
SELECT DISTINCT e.eitem FROM eitemau e JOIN derbynebau d ON e.derbynneb = d.rhif_derbynneb JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE c.cyfenw = '15'
SELECT bwyd, AVG(pris) AS cyfartalog, MAX(pris) AS uchaf, MIN(pris) AS isaf FROM nwyddau GROUP BY bwyd
SELECT bwyd, AVG(pris) AS cyfartalog, MIN(pris) AS isaf, MAX(pris) AS uchaf FROM nwyddau GROUP BY bwyd
SELECT rhif_derbynneb FROM derbynebau WHERE id_cwsmer IN (SELECT id FROM cwsmeriaid WHERE cyfenw IN ('Cacen', 'Cwci'))
SELECT DISTINCT d.rhif_derbynneb FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.blas IN ('cacennau', 'chwcis')
SELECT rhif_derbynneb FROM derbynebau WHERE id_cwsmer IN (SELECT id FROM cwsmeriaid WHERE cyfenw = 'LOGAN Croissant')
SELECT d.rhif_derbynneb FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE c.cyfenw = 'Logan' AND n.blas = 'croissant'
SELECT d.rhif_derbynneb, d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id ORDER BY n.pris DESC LIMIT 1
SELECT d.rhif_derbynneb, d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id ORDER BY n.bwyd DESC LIMIT 1
SELECT e.eitem FROM eitemau e JOIN derbynebau d ON e.derbynneb = d.rhif_derbynneb GROUP BY e.eitem ORDER BY COUNT(*) ASC LIMIT 1
SELECT e.eitem FROM eitemau e JOIN nwyddau n ON e.eitem = n.id GROUP BY e.eitem ORDER BY COUNT(*) ASC LIMIT 1
SELECT bwyd, COUNT(*) AS nwyddau FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id GROUP BY bwyd
SELECT bwyd, COUNT(*) AS nifer FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id GROUP BY bwyd
SELECT bwyd, AVG(n.pris) AS pris_cyfartalog FROM nwyddau n JOIN eitemau e ON n.id = e.eitem GROUP BY bwyd
SELECT n.bwyd, AVG(n.pris) AS pris_cyfartalog FROM nwyddau n GROUP BY n.bwyd
SELECT nwyddau.id FROM nwyddau WHERE nwyddau.blas = 'Bricyllen' AND nwyddau.pris < 5
SELECT id FROM nwyddau WHERE blas = 'Bricyllen' AND pris < 5
SELECT n.blas FROM nwyddau n WHERE n.bwyd = 'cacennau' AND n.pris > 10
SELECT DISTINCT n.blas FROM nwyddau n JOIN eitemau e ON n.id = e.eitem WHERE n.bwyd = 'cacen' AND n.pris > 10
SELECT id, pris FROM nwyddau WHERE pris < (SELECT AVG(pris) FROM nwyddau)
SELECT id, pris FROM nwyddau WHERE pris < (SELECT AVG(pris) FROM nwyddau)
SELECT DISTINCT n.id FROM nwyddau n WHERE n.blas = 'Tarten' AND n.pris < (SELECT MAX(pris) FROM nwyddau WHERE blas = 'Tarten')
SELECT DISTINCT n.id FROM nwyddau n WHERE n.pris < (SELECT MIN(pris) FROM nwyddau WHERE bwyd = 'Tarten')
SELECT DISTINCT d.rhif_derbynneb FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 13
SELECT DISTINCT d.rhif_derbynneb FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 13
SELECT DISTINCT d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 15
SELECT d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 15
SELECT id FROM nwyddau WHERE id LIKE '%APP%'
SELECT DISTINCT e.eitem FROM eitemau e JOIN nwyddau n ON e.eitem = n.id WHERE n.blas LIKE '%APP%'
SELECT nwyddau.blas, nwyddau.pris FROM nwyddau WHERE nwyddau.id = '70'
SELECT id, pris FROM nwyddau WHERE id = '70'
SELECT cyfenw FROM cwsmeriaid ORDER BY cyfenw
SELECT DISTINCT c.cyfenw FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id ORDER BY d.dyddiad
SELECT DISTINCT n.id FROM nwyddau n
SELECT DISTINCT nwyddau.id FROM nwyddau
SELECT DISTINCT d.* FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE (n.blas = 'Afal' AND n.bwyd = 'Pastai') OR d.id_cwsmer = 12
SELECT DISTINCT d.rhif_derbynneb FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE (n.blas = 'Afal' AND n.blas = 'Pastai') OR d.id_cwsmer = 12
SELECT d.*, d.dyddiad FROM derbynebau d INNER JOIN ( SELECT MAX(dyddiad) AS dyddiad_max FROM derbynebau ) AS max_date ON d.dyddiad = max_date.dyddiad_max
SELECT rhif_derbynneb, dyddiad FROM derbynebau ORDER BY dyddiad DESC LIMIT 1
SELECT DISTINCT d.* FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE d.dyddiad = (SELECT MIN(dyddiad) FROM derbynebau) OR n.pris > 10
SELECT DISTINCT d.rhif_derbynneb FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 10 OR d.dyddiad = (SELECT MIN(dyddiad) FROM derbynebau)
SELECT e.derbynneb, n.blas FROM eitemau e JOIN nwyddau n ON e.eitem = n.id JOIN derbynebau d ON e.derbynneb = d.rhif_derbynneb JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE n.blas IN ('Cwci', 'Cacen') AND n.pris BETWEEN 3 AND 7
SELECT DISTINCT d.rhif_derbynneb FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.blas IN ('cwcis', 'cacennau') AND n.pris BETWEEN 3 AND 7
SELECT c.enw_cyntaf, c.cyfenw FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer ORDER BY d.dyddiad ASC LIMIT 1
SELECT c.enw_cyntaf FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id ORDER BY d.dyddiad ASC LIMIT 1
SELECT AVG(n.pris) FROM nwyddau n WHERE n.blas IN ('Mwyaren Ddu', 'Llusen')
SELECT AVG(n.pris) FROM nwyddau n WHERE n.blas IN ('Mwyaren Ddu', 'Llusen')
SELECT n.pris FROM nwyddau n WHERE n.blas = 'Caws' ORDER BY n.pris ASC LIMIT 1
SELECT nwyddau.blas, nwyddau.bwyd, nwyddau.pris FROM nwyddau WHERE nwyddau.blas = 'Caws' ORDER BY nwyddau.pris ASC LIMIT 1
SELECT blas, MAX(pris) AS prisiau_uchaf, MIN(pris) AS prisiau_isaf, AVG(pris) AS prisiau_cyfartalog FROM nwyddau GROUP BY blas ORDER BY blas
SELECT blas, MAX(pris) AS prisiau_mwyaf, MIN(pris) AS prisiau_lleiaf, AVG(pris) AS cyfartalog FROM nwyddau GROUP BY blas ORDER BY blas
SELECT bwyd, MIN(pris) AS pris_isaf, MAX(pris) AS pris_uchaf FROM nwyddau GROUP BY bwyd ORDER BY bwyd
SELECT MIN(pris) AS prisiau_leiaf, MAX(pris) AS prisiau_mwyaf FROM nwyddau WHERE bwyd IS NOT NULL
SELECT d.dyddiad FROM derbynebau d GROUP BY d.dyddiad ORDER BY COUNT(*) DESC LIMIT 3
SELECT d.dyddiad FROM derbynebau d JOIN ( SELECT id_cwsmer, COUNT(*) cyfanswm FROM derbynebau GROUP BY id_cwsmer ORDER BY cyfanswm DESC LIMIT 3 ) t ON d.rhif_derbynneb = t.id_cwsmer ORDER BY t.cyfanswm DESC
SELECT c.cyfenw, COUNT(d.rhif_derbynneb) AS nifer_siopa FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id GROUP BY d.id_cwsmer ORDER BY nifer_siopa DESC LIMIT 1
SELECT d.id_cwsmer, COUNT(*) AS nifer_pryniannau FROM derbynebau d GROUP BY d.id_cwsmer ORDER BY nifer_pryniannau DESC LIMIT 1
SELECT dyddiad, COUNT(DISTINCT id_cwsmer) AS nifer_cwsmeriaid FROM derbynebau GROUP BY dyddiad
SELECT d.dyddiad, COUNT(c.id) AS nifer_cwsmeriaid FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id GROUP BY d.dyddiad
SELECT c.enw_cyntaf, c.cyfenw FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.blas = 'Afal' AND n.bwyd = 'Tarten'
SELECT c.enw_cyntaf FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.blas = 'Afal'
SELECT DISTINCT d.id_cwsmer FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.blas = 'Croissant' AND n.pris > (SELECT MIN(pris) FROM nwyddau WHERE blas = 'Croissant')
SELECT DISTINCT d.id_cwsmer FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.blas = 'croissant' AND n.pris < (SELECT MIN(pris) FROM nwyddau WHERE blas = 'croissant')
SELECT e.derbynneb FROM eitemau e JOIN nwyddau n ON e.eitem = n.id JOIN derbynebau d ON e.derbynneb = d.rhif_derbynneb JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE n.blas = 'Tarten' AND n.pris >= (SELECT AVG(pris) FROM nwyddau WHERE blas = 'Tarten') AND n.blas = 'Cacen'
SELECT e.id FROM eitemau e JOIN nwyddau n ON e.eitem = n.id JOIN derbynebau d ON e.derbynneb = d.rhif_derbynneb JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE n.blas = 'cacennau' AND n.pris >= (SELECT AVG(nw.pris) FROM nwyddau nw JOIN eitemau ei ON nw.id = ei.eitem JOIN derbynebau d ON ei.derbynneb = d.rhif_derbynneb JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE c.cyfenw = 'Tarten') AND c.cyfenw = 'Tarten'
SELECT n.id FROM nwyddau n WHERE n.pris > (SELECT AVG(pris) * 2 FROM nwyddau)
SELECT n.id FROM nwyddau n WHERE n.pris > (SELECT AVG(pris) FROM nwyddau)
SELECT id, blas, bwyd FROM nwyddau ORDER BY pris
SELECT n.id, n.blas, n.bwyd FROM nwyddau n ORDER BY n.pris
SELECT id, blas FROM nwyddau WHERE bwyd = 'cacennau' ORDER BY blas
SELECT n.id, n.blas FROM nwyddau n WHERE n.bwyd = 'cacennau' ORDER BY n.blas
SELECT DISTINCT e.eitem FROM eitemau e JOIN nwyddau n ON e.eitem = n.id JOIN derbynebau d ON e.derbynneb = d.rhif_derbynneb WHERE n.blas = 'Siocled' GROUP BY e.eitem HAVING COUNT(*) <= 10
SELECT e.eitem FROM eitemau e JOIN nwyddau n ON e.eitem = n.id JOIN derbynebau d ON e.derbynneb = d.rhif_derbynneb WHERE n.blas = 'Siocled' GROUP BY e.eitem ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT n.blas FROM nwyddau n JOIN eitemau e ON n.id = e.eitem JOIN derbynebau d ON e.derbynneb = d.rhif_derbynneb JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE n.bwyd = 'Cacen' AND n.bwyd != 'Tarten'
SELECT DISTINCT n.blas FROM nwyddau n JOIN eitemau e ON n.id = e.eitem JOIN derbynebau d ON e.derbynneb = d.rhif_derbynneb JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE c.cyfenw = 'Tarten' AND n.bwyd = 'cacennau' AND e.trefnol = 0
SELECT n.blas, COUNT(e.eitem) AS cyfanswm FROM eitemau e JOIN nwyddau n ON e.eitem = n.id JOIN derbynebau d ON e.derbynneb = d.rhif_derbynneb JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE c.cyfenw = 'becws' GROUP BY n.blas ORDER BY cyfanswm DESC LIMIT 3
SELECT e.eitem FROM eitemau e JOIN derbynebau d ON e.derbynneb = d.rhif_derbynneb JOIN nwyddau n ON e.eitem = n.id GROUP BY e.eitem ORDER BY COUNT(*) DESC LIMIT 3
SELECT d.id_cwsmer FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE d.rhif_derbynneb IN (SELECT derbynneb FROM eitemau e JOIN nwyddau n ON e.eitem = n.id WHERE n.pris * e.trefnol > 150 GROUP BY e.derbynneb HAVING SUM(n.pris * e.trefnol) > 150)
SELECT d.id_cwsmer FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE c.cyfenw IN (SELECT cyfenw FROM cwsmeriaid WHERE id IN (SELECT DISTINCT d.id_cwsmer FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 150))
SELECT d.id_cwsmer FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id GROUP BY d.id_cwsmer HAVING AVG(n.pris) > 5
SELECT DISTINCT d.id_cwsmer FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id GROUP BY d.id_cwsmer HAVING AVG(n.pris) > 5
SELECT DISTINCT d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.blas = 'becws' AND n.pris > 100
SELECT DISTINCT d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 100
SELECT COUNT(*) FROM gyrrwr
SELECT COUNT(*) FROM gyrrwr
SELECT gwneuthuriad, COUNT(*) AS n_gyrwyr FROM gyrrwr WHERE pwyntiau > 150 GROUP BY gwneuthuriad
SELECT g.gwneuthuriad, COUNT(DISTINCT g.id_gyrrwr) AS cyfrif FROM gyrrwr g WHERE g.pwyntiau IS NOT NULL AND CAST(g.pwyntiau AS REAL) > 150 GROUP BY g.gwneuthuriad
SELECT gwneuthuriad, AVG(oedran) AS cyfartalog_oedran FROM gyrrwr GROUP BY gwneuthuriad
SELECT gwneuthuriad, AVG(oedran) AS oedran_cyfartalog FROM gyrrwr GROUP BY gwneuthuriad
SELECT AVG(g.yr_lapiau) FROM gyrrwr g WHERE g.oedran < 20
SELECT AVG(g.lapiau) FROM gyrrwr g WHERE g.oedran < 20
SELECT t.rheolwr, t.noddwr, t.perchennog_car FROM tim t ORDER BY t.perchennog_car
SELECT t.rheolwr, t.noddwr, t.perchennog_car FROM tim t ORDER BY t.perchennog_car
SELECT DISTINCT gwneuthuriad FROM tim GROUP BY gwneuthuriad HAVING COUNT(*) > 1
SELECT DISTINCT t.gwneuthuriad FROM tim t INNER JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim GROUP BY t.gwneuthuriad HAVING COUNT(*) > 1
SELECT DISTINCT t.gwneuthuriad FROM tim t JOIN gyrrwr g ON t.id_tim = g.gwneuthuriad WHERE t.perchennog_car = 'Buddy Arrington'
SELECT t.gwneuthuriad FROM tim t WHERE t.perchennog_car = 'Buddy Arrington'
SELECT MAX(pwyntiau) AS pwyntiau_uchaf, MIN(pwyntiau) AS pwyntiau_isaf FROM gyrrwr
SELECT MAX(pwyntiau) AS uchaf, MIN(pwyntiau) AS isaf FROM gyrrwr
SELECT COUNT(*) FROM gyrrwr WHERE pwyntiau < 150
SELECT COUNT(*) FROM gyrrwr WHERE pwyntiau < 150
SELECT gyrrwr FROM gyrrwr ORDER BY oedran DESC
SELECT gyrrwr FROM gyrrwr ORDER BY oedran ASC
SELECT gyrrwr FROM gyrrwr ORDER BY pwyntiau DESC
SELECT gyrrwr FROM gyrrwr ORDER BY pwyntiau DESC
SELECT g.gyrrwr, gw.gwlad FROM gyrrwr g JOIN gwlad gw ON g.gwlad = gw.id_gwlad
SELECT g.gyrrwr, g.gwlad FROM gyrrwr g
SELECT gyrrwr.pwyntiau FROM gyrrwr JOIN gwlad ON gyrrwr.gwlad = gwlad.id_gwlad WHERE gwlad.prifddinas = 'Dulyn' ORDER BY gyrrwr.pwyntiau DESC LIMIT 10
SELECT SUM(g.gwlad) AS pwyntiau_uchaf FROM gyrrwr g JOIN gwlad w ON g.gwlad = w.id_gwlad WHERE w.prifddinas = 'Dulyn'
SELECT AVG(g.yr_oedran) FROM gyrrwr g JOIN gwlad w ON g.gwlad = w.id_gwlad WHERE w.iaith_frodorol_swyddogol = 'Saesneg'
SELECT AVG(g.oedran) FROM gyrrwr g JOIN gyrrwr_tim gt ON g.id_gyrrwr = gt.id_gyrrwr JOIN tim t ON gt.id_tim = t.id_tim JOIN gwlad w ON t.gwlad = w.id_gwlad WHERE w.iaith_frodorol_swyddogol = 'Saesneg'
SELECT DISTINCT g.gwlad FROM gwlad g JOIN gyrrwr gy ON g.id_gwlad = gy.gwlad WHERE gy.pwyntiau > 150
SELECT DISTINCT g.gwlad FROM gwlad g JOIN gyrrwr gy ON g.id_gwlad = gy.gwlad WHERE gy.pwyntiau > 150
SELECT g.prifddinas FROM gwlad g JOIN gyrrwr gy ON g.id_gwlad = gy.gwlad ORDER BY gy.pwyntiau DESC LIMIT 1
SELECT prifddinas FROM gwlad WHERE id_gwlad = (SELECT gwlad FROM gyrrwr ORDER BY pwyntiau DESC LIMIT 1)
SELECT t.gwneuthuriad, COUNT(g.id_gyrrwr) AS n_gyrwyr FROM tim t JOIN gyrrwr g ON t.gwneuthuriad = g.gwneuthuriad GROUP BY t.gwneuthuriad
SELECT t.gwneuthuriad, COUNT(g.id_gyrrwr) AS n_gyrwyr FROM gyrrwr g JOIN gyrrwr_tim gt ON g.id_gyrrwr = gt.id_gyrrwr JOIN tim t ON gt.id_tim = t.id_tim GROUP BY t.gwneuthuriad
SELECT t.gwneuthuriad FROM tim t JOIN gyrrwr g ON t.gwneuthuriad = g.gwneuthuriad GROUP BY t.gwneuthuriad ORDER BY COUNT(*) DESC LIMIT 1
SELECT t.gwneuthuriad FROM tim t JOIN gyrrwr g ON t.gwneuthuriad = g.gwneuthuriad GROUP BY t.gwneuthuriad ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT t.gwneuthuriad FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim WHERE gt.id_gyrrwr IN ( SELECT gyrrwr.id_gyrrwr FROM gyrrwr GROUP BY gyrrwr.id_gyrrwr HAVING COUNT(*) >= 3 )
SELECT DISTINCT t.gwneuthuriad FROM tim t JOIN gyrrwr g ON t.gwneuthuriad = g.gwneuthuriad GROUP BY t.gwneuthuriad HAVING COUNT(g.id_gyrrwr) >= 3
SELECT t.tim FROM tim t WHERE NOT EXISTS ( SELECT 1 FROM gyrrwr g JOIN gyrrwr_tim gt ON g.id_gyrrwr = gt.id_gyrrwr WHERE gt.id_tim = t.id_tim )
SELECT t.tim FROM tim t LEFT JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim WHERE gt.id_gyrrwr IS NULL
SELECT DISTINCT g.gwlad FROM gwlad g JOIN gyrrwr gy ON g.id_gwlad = gy.gwlad WHERE gy.gwneuthuriad IN ('Dodge', 'Chevrolet')
SELECT DISTINCT g.gwlad FROM gwlad g JOIN gyrrwr gy ON g.id_gwlad = gy.gwlad WHERE gy.gwneuthuriad IN ('Dodge', 'Chevrolet')
SELECT SUM(pwyntiau) AS cyfanswm, AVG(CAST(pwyntiau AS REAL)) AS cyfartaledd FROM gyrrwr
SELECT SUM(pwyntiau) AS cyfanswm_pwyntiau, AVG(CAST(pwyntiau AS REAL)) AS cyfartaledd_pwyntiau FROM gyrrwr
SELECT g.gwlad FROM gwlad g WHERE NOT EXISTS (SELECT 1 FROM gyrrwr gy WHERE gy.gwlad = g.id_gwlad)
SELECT g.gwlad FROM gwlad g WHERE NOT EXISTS (SELECT 1 FROM gyrrwr gy WHERE gy.gwlad = g.id_gwlad)
SELECT t.rheolwr, t.noddwr FROM tim t JOIN gyrrwr g ON t.id_tim = g.id_tim GROUP BY t.id_tim ORDER BY COUNT(*) DESC LIMIT 1
SELECT t.reolwr, t.noddwr FROM tim t JOIN gyrrwr g ON t.id_tim = g.id_tim GROUP BY t.id_tim ORDER BY COUNT(*) DESC LIMIT 1
SELECT t.rheolwr, t.perchennog_car FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim GROUP BY t.id_tim HAVING COUNT(DISTINCT gt.id_gyrrwr) >= 2
SELECT t.reolwr, t.perchennog_car FROM tim t JOIN gyrrwr g ON t.id_tim = g.gwneuthuriad GROUP BY t.id_tim HAVING COUNT(g.id_gyrrwr) >= 2
SELECT COUNT(*) FROM sefydliad
SELECT COUNT(*) FROM sefydliad
SELECT enw FROM sefydliad ORDER BY dinas
SELECT enw FROM sefydliad ORDER BY enw
SELECT enw FROM sefydliad ORDER BY sefydlwyd DESC
SELECT enw FROM sefydliad ORDER BY sefydlwyd
SELECT dinas, talaith FROM sefydliad
SELECT dinas, talaith FROM sefydliad
SELECT MIN(cofrestriad) AS cofrestriad_isaf, MAX(cofrestriad) AS cofrestriad_uchaf FROM sefydliad
SELECT MIN(cofrestriad) AS cofrestriad_isaf, MAX(cofrestriad) AS cofrestriad_uchaf FROM sefydliad
SELECT cysylltiad FROM sefydliad WHERE dinas != 'Vancouver'
SELECT cysylltiad FROM sefydliad WHERE dinas != 'Vancouver'
SELECT s.stadiwm FROM sefydliad s ORDER BY s.capasiti DESC
SELECT stadiwm FROM sefydliad ORDER BY capasiti DESC
SELECT s.stadiwm FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad ORDER BY p.nifer_pencampwriaethau DESC LIMIT 1
SELECT s.stadiwm FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad ORDER BY p.nifer_pencampwriaethau DESC LIMIT 1
SELECT s.enw, p.llysenw FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad
SELECT s.enw, p.llysenw FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad
SELECT llysenw FROM pencampwriaeth JOIN sefydliad ON pencampwriaeth.id_sefydliad = sefydliad.id_sefydliad ORDER BY sefydliad.cofrestriad ASC LIMIT 1
SELECT llysenw FROM pencampwriaeth ORDER BY id_sefydliad ASC LIMIT 1
SELECT s.enw FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad ORDER BY p.nifer_pencampwriaethau DESC
SELECT s.enw, p.nifer_pencampwriaethau FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad ORDER BY p.nifer_pencampwriaethau DESC
SELECT s.enw FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad WHERE p.nifer_pencampwriaethau >= 1
SELECT s.enw FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad WHERE p.nifer_pencampwriaethau >= 1
SELECT SUM(p.nifer_pencampwriaethau) FROM pencampwriaeth p JOIN sefydliad s ON p.id_sefydliad = s.id_sefydliad WHERE s.cysylltiad = 'Cyhoeddus'
SELECT SUM(p.nifer_pencampwriaethau) FROM pencampwriaeth p JOIN sefydliad s ON p.id_sefydliad = s.id_sefydliad WHERE s.cysylltiad = 'Cyhoeddus'
SELECT "cysylltiad", COUNT(*) AS n FROM "sefydliad" GROUP BY "cysylltiad"
SELECT cysylltiad, COUNT(*) AS n FROM sefydliad GROUP BY cysylltiad
SELECT cysylltiad FROM sefydliad GROUP BY cysylltiad ORDER BY COUNT(*) DESC LIMIT 1
SELECT cysylltiad, COUNT(*) as cyfrif FROM sefydliad GROUP BY cysylltiad ORDER BY cyfrif DESC LIMIT 1
SELECT DISTINCT sefydlwyd FROM sefydliad WHERE sefydlwyd IN (SELECT sefydlwyd FROM sefydliad GROUP BY sefydlwyd HAVING COUNT(*) > 1)
SELECT tim, COUNT(*) AS nifer_sefydliadau FROM sefydliad GROUP BY tim HAVING COUNT(*) > 1
SELECT p.llysenw FROM pencampwriaeth p JOIN sefydliad s ON p.id_sefydliad = s.id_sefydliad ORDER BY s.capasiti DESC
SELECT p.llysenw, s.capasiti FROM pencampwriaeth p JOIN sefydliad s ON p.id_sefydliad = s.id_sefydliad ORDER BY s.capasiti DESC
SELECT SUM(c) AS cyfanswm_cofrestriad FROM (SELECT COFRESTRIAD FROM sefydliad WHERE dinas IN ('Vancouver', 'Calgary'))
SELECT DISTINCT c.cofrestriad FROM sefydliad c WHERE c.dinas = 'Vancouver' OR c.dinas = 'Calgary'
SELECT DISTINCT t.talaith FROM sefydliad t WHERE t.sefydlwyd < 1920 OR t.sefydlwyd > 1950
SELECT DISTINCT t.talaith FROM sefydliad t WHERE t.sefydlwyd < 1920 OR t.sefydlwyd > 1950
SELECT COUNT(DISTINCT talaith) FROM sefydliad
SELECT COUNT(DISTINCT t.talaith) FROM sefydliad t
SELECT * FROM warysau
SELECT * FROM warysau
SELECT DISTINCT b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad = 'Efrog Newydd'
SELECT DISTINCT b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad = 'Efrog Newydd'
SELECT cynnwys FROM bocsys WHERE gwerth > 150
SELECT cynnwys FROM bocsys WHERE gwerth > 150
SELECT w.cod, AVG(b.gwerth) AS cyfartalog_gwerth FROM bocsys b JOIN warysau w ON b.warws = w.cod GROUP BY w.cod
SELECT w.cod AS warws, AVG(b.gwerth) AS gwerth_cyfartalog FROM bocsys b JOIN warysau w ON b.warws = w.cod GROUP BY w.cod
SELECT AVG(gwerth) AS cyfartalog, SUM(gwerth) AS cyfanswm FROM bocsys
SELECT AVG(gwerth) AS gwerth_cyfartalog, SUM(gwerth) AS cyfanswm_gwerth FROM bocsys
SELECT AVG(capasiti) AS cyfartalog_capasiti, SUM(capasiti) AS cyfanswm_capasiti FROM warysau
SELECT AVG(capasiti) AS capasiti_cyfartalog, SUM(capasiti) AS cyfanswm_capasiti FROM warysau
SELECT cynwys, AVG(gwerth) AS cyfartalog, MAX(gwerth) AS uchaf FROM bocsys GROUP BY cynwys
SELECT cynnwys, AVG(gwerth) AS cyfartalog, MAX(gwerth) AS uchaf FROM bocsys GROUP BY cynnwys
SELECT cynnwys FROM bocsys ORDER BY gwerth DESC LIMIT 1
SELECT cynnwys FROM bocsys ORDER BY gwerth DESC LIMIT 1
SELECT AVG(gwerth) FROM bocsys
SELECT AVG(gwerth) FROM bocsys
SELECT DISTINCT cynnwys FROM bocsys
SELECT DISTINCT cynnwys FROM bocsys
SELECT COUNT(DISTINCT b.cynnwys) FROM bocsys b
SELECT COUNT(DISTINCT cynnwys) FROM bocsys
SELECT DISTINCT lleoliad FROM warysau
SELECT DISTINCT lleoliad FROM warysau
SELECT b.cod FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'Efrog Newydd')
SELECT DISTINCT b.cod FROM bocsys b INNER JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'Efrog Newydd')
SELECT SUM(b.gwerth) FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'Efrog Newydd')
SELECT SUM(b.gwerth) FROM bocsys b INNER JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'Efrog Newydd')
SELECT DISTINCT b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'Efrog Newydd')
SELECT DISTINCT c.cynnwys FROM bocsys c JOIN warysau w ON c.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'Efrog Newydd')
SELECT DISTINCT b.cynnwys FROM bocsys b WHERE b.warws NOT IN (SELECT cod FROM warysau WHERE lleoliad = 'Efrog Newydd')
SELECT DISTINCT b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad = 'Efrog Newydd'
SELECT DISTINCT w.lleoliad FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cynnwys = 'Cerrig' AND b.cynnwys != 'Siswrn'
SELECT DISTINCT w.lleoliad FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cynnwys LIKE '%Cerrig%' AND b.cynnwys NOT LIKE '%Siswrn%'
SELECT DISTINCT w.cod, w.lleoliad, w.capasiti FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cynnwys IN ('Cerrig', 'Siswrn')
SELECT DISTINCT w.lleoliad FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cynnwys IN ('Cerrig', 'Siswrn')
SELECT DISTINCT w.lleoliad FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cynnwys IN ('Cerrig', 'Siswrn')
SELECT DISTINCT w.lleoliad FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cynnwys LIKE '%Cerrig%' AND b.cynnwys LIKE '%Siswrn%'
SELECT b.cod, b.cynnwys FROM bocsys b ORDER BY b.gwerth
SELECT b.cod, b.cynnwys, b.gwerth FROM bocsys b ORDER BY b.gwerth
SELECT b.cod, b.cynnwys FROM bocsys b ORDER BY b.gwerth ASC LIMIT 1
SELECT cod, cynnwys FROM bocsys ORDER BY gwerth ASC LIMIT 1
SELECT DISTINCT b.cynnwys FROM bocsys b WHERE b.gwerth > (SELECT AVG(gwerth) FROM bocsys)
SELECT b.cynnwys FROM bocsys b WHERE b.gwerth > (SELECT AVG(gwerth) FROM bocsys)
SELECT DISTINCT cynnwys FROM bocsys ORDER BY cynnwys
SELECT DISTINCT cynnwys FROM bocsys ORDER BY cynnwys
SELECT b.cod FROM bocsys b WHERE b.gwerth > ( SELECT MIN(b2.gwerth) FROM bocsys b2 WHERE b2.cynnwys = 'Cerrig' )
SELECT DISTINCT b.cod FROM bocsys b WHERE b.gwerth > (SELECT MIN(b2.gwerth) FROM bocsys b2 WHERE b2.cynnwys LIKE '%Cerrig%')
SELECT b.cod, b.cynnwys FROM bocsys b WHERE b.gwerth > ( SELECT AVG(gwerth) FROM bocsys WHERE cynnwys = 'Siswrn' )
SELECT b.cod, b.cynnwys FROM bocsys b WHERE b.gwerth > ( SELECT MIN(b2.gwerth) FROM bocsys b2 WHERE b2.cynnwys LIKE '%Siswrn%' )
SELECT SUM(b.gwerth) FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.capasiti = (SELECT MAX(capasiti) FROM warysau)
SELECT SUM(b.gwerth) FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.capasiti = (SELECT MAX(capasiti) FROM warysau)
SELECT b.cod, AVG(b.gwerth) AS gwerth_cyfartalog FROM bocsys b JOIN warysau w ON b.warws = w.cod GROUP BY b.cod HAVING AVG(b.gwerth) > 150
SELECT w.cod, AVG(b.gwerth) AS gwerth_cyfartalog FROM bocsys b JOIN warysau w ON b.warws = w.cod GROUP BY w.cod HAVING AVG(b.gwerth) > 150
SELECT cynnwys, SUM(gwerth) AS cyfanswm_gwerth, COUNT(*) AS nifer_bocsys FROM bocsys GROUP BY cynnwys
SELECT cynnwys, SUM(gwerth) AS cyfanswm_gwerth, COUNT(*) AS nifer_bocsys FROM bocsys GROUP BY cynnwys
SELECT lleoliad, SUM(capasiti) AS cyfanswm_capasiti, AVG(capasiti) AS capasiti_cyfartalog, MAX(capasiti) AS capasiti_uchaf FROM warysau GROUP BY lleoliad
SELECT lleoliad, SUM(capasiti) AS cyfanswm_capasiti, AVG(capasiti) AS capasiti_cyfartalog, MAX(capasiti) AS capasiti_uchaf FROM warysau GROUP BY lleoliad
SELECT SUM(capasiti) FROM warysau
SELECT SUM(capasiti) FROM warysau
SELECT b.cynnwys, b.gwerth, w.lleoliad FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cynnwys LIKE '%drut%' ORDER BY w.lleoliad, b.cynnwys
SELECT w.lleoliad, b.gwerth FROM bocsys b JOIN warysau w ON b.warws = w.cod ORDER BY b.gwerth DESC GROUP BY w.lleoliad ORDER BY w.lleoliad
SELECT w.cod, w.lleoliad, w.capasiti, COUNT(b.cod) AS nifer_bocsys FROM warysau w LEFT JOIN bocsys b ON w.cod = b.warws GROUP BY w.cod, w.lleoliad, w.capasiti
SELECT warws, COUNT(*) FROM bocsys GROUP BY warws
SELECT COUNT(DISTINCT b.warws) FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad LIKE '%Cerrig%'
SELECT COUNT(DISTINCT b.warws) FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cynnwys = 'Cerrig'
SELECT b.cod, w.lleoliad FROM bocsys b JOIN warysau w ON b.warws = w.cod
SELECT b.cod, w.lleoliad FROM bocsys b JOIN warysau w ON b.warws = w.cod
SELECT b.cod, b.cynnwys, b.gwerth, b.warws, w.lleoliad, w.capasiti FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad = 'Chicago'
SELECT b.cod FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad = 'Chicago'
SELECT w.cod, COUNT(b.cod) AS nifer_bocsys FROM warysau w LEFT JOIN bocsys b ON w.cod = b.warws GROUP BY w.cod
SELECT w.cod, w.lleoliad, w.capasiti, COUNT(b.cod) AS n_focsys FROM warysau w LEFT JOIN bocsys b ON w.cod = b.warws GROUP BY w.cod, w.lleoliad, w.capasiti
SELECT w.cod AS warws, COUNT(DISTINCT b.cynnwys) AS nifer_mathau_gynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod GROUP BY w.cod
SELECT warws, COUNT(DISTINCT cynnwys) AS nifer_mathau_cynnwys FROM bocsys GROUP BY warws
SELECT b.cod, b.cynnwys, b.gwerth, b.warws, w.capasiti FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.gwerth > w.capasiti
SELECT b.cod FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.gwerth > w.capasiti
SELECT SUM(b.gwerth) FROM bocsys b WHERE b.warws NOT IN (SELECT cod FROM warysau WHERE lleoliad = 'Chicago')
SELECT SUM(b.gwerth) FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad <> 'Chicago'
SELECT enw_prifysgol, dinas, talaith FROM prifysgol ORDER BY enw_prifysgol
SELECT enw_prifysgol, dinas, talaith FROM prifysgol ORDER BY enw_prifysgol
SELECT COUNT(*) FROM prifysgol WHERE talaith IN ('Illinois', 'Ohio')
SELECT SUM(cyfanswm) FROM safle_cyffredinol WHERE id_prifysgol IN (SELECT id_prifysgol FROM prifysgol WHERE talaith IN ('Illinois', 'Ohio'))
SELECT MIN(cofrestriad) AS cofrestriad_isaf, MAX(cofrestriad) AS cofrestriad_uchaf, AVG(cofrestriad) AS cofrestriad_cyfartalog FROM prifysgol
SELECT MAX(cofrestriad) AS cofrestriad_uchaf, AVG(cofrestriad) AS cofrestriad_gyfartalog, MIN(cofrestriad) AS cofrestriad_isaf FROM prifysgol
SELECT enw_tim FROM prifysgol WHERE cofrestriad > (SELECT AVG(cofrestriad) FROM prifysgol)
SELECT p.enw_tim FROM prifysgol p JOIN safle_cyffredinol sc ON p.id_prifysgol = sc.id_prifysgol WHERE p.cofrestriad > (SELECT AVG(cofrestriad) FROM prifysgol)
SELECT cofrestriad FROM prifysgol
SELECT DISTINCT cofrestriad FROM prifysgol
SELECT c.enw_tim, COUNT(p.id_prifysgol) AS nifer_prifysgolion FROM prifysgol p JOIN cofrestriad c ON p.cofrestriad = c.id_prifysgol GROUP BY c.enw_tim
SELECT c.enw_cynhadledd, COUNT(p.id_prifysgol) AS n_prifysgolion FROM prifysgol p JOIN ( SELECT DISTINCT cofrestriad AS enw_cynhadledd FROM prifysgol ) c ON p.cofrestriad = c.enw_cynhadledd GROUP BY c.enw_cynhadledd
SELECT talaith FROM prifysgol GROUP BY talaith ORDER BY COUNT(*) DESC LIMIT 1
SELECT talaith, COUNT(*) AS nifer_prifysgolion FROM prifysgol GROUP BY talaith ORDER BY nifer_prifysgolion DESC LIMIT 1
SELECT cynhadledd_gartref FROM prifysgol WHERE (cofrestriad / COUNT(*) OVER ()) > 2000
SELECT p.cynhadledd_gartref FROM prifysgol p JOIN safle_cyffredinol sc ON p.id_prifysgol = sc.id_prifysgol WHERE (sc.cyfanswm * 1.0 / sc.pwynt_ymchwil) > 2000
SELECT cysylltiad FROM prifysgol ORDER BY cofrestriad ASC LIMIT 1
SELECT cofrestriad FROM prifysgol ORDER BY cofrestriad ASC LIMIT 1
SELECT enw_prif_bwnc, cod_prif_bwnc FROM prif_bwnc ORDER BY cod_prif_bwnc
SELECT enw_prif_bwnc, cod_prif_bwnc FROM prif_bwnc ORDER BY cod_prif_bwnc
SELECT p.enw_prif_bwnc, sp.safle FROM prif_bwnc p JOIN safle_prif_bwnc sp ON p.id_prif_bwnc = sp.id_prif_bwnc JOIN prifysgol p2 ON sp.id_prifysgol = p2.id_prifysgol WHERE p2.enw_prifysgol = 'Augustana College'
SELECT sb.safle, pbe.enw_prif_bwnc FROM safle_prif_bwnc sb JOIN prif_bwnc pbe ON sb.id_prif_bwnc = pbe.id_prif_bwnc JOIN prifysgol p ON sb.id_prifysgol = p.id_prifysgol WHERE p.enw_prifysgol = 'Augustana College'
SELECT p.enw_prifysgol, p.dinas, p.talaith FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.enw_prif_bwnc = 'Cyfrifeg' AND spb.safle = 1
SELECT p.enw_prifysgol, p.dinas, p.talaith FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.enw_prif_bwnc = 'Cyfrifeg' AND spb.safle = 1
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol WHERE spb.safle = 1 GROUP BY p.id_prifysgol ORDER BY COUNT(*) DESC LIMIT 1
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol WHERE spb.safle = 1 GROUP BY p.id_prifysgol ORDER BY COUNT(*) DESC LIMIT 1
SELECT p.enw_prifysgol FROM prifysgol p WHERE p.id_prifysgol NOT IN (SELECT id_prifysgol FROM safle_prif_bwnc WHERE safle = 1)
SELECT enw_prifysgol FROM prifysgol WHERE id_prifysgol NOT IN (SELECT id_prifysgol FROM safle_prif_bwnc WHERE safle = 1)
SELECT DISTINCT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.enw_prif_bwnc IN ('Cyfrifeg', 'Addysg Drefol')
SELECT DISTINCT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.enw_prif_bwnc IN ('Cyfrifeg', 'Addysg Drefol')
SELECT p.enw_prifysgol, sc.safle FROM prifysgol p JOIN safle_cyffredinol sc ON p.id_prifysgol = sc.id_prifysgol WHERE p.talaith = 'Wisconsin'
SELECT p.enw_prifysgol, sc.safle FROM prifysgol p JOIN safle_cyffredinol sc ON p.id_prifysgol = sc.id_prifysgol WHERE p.talaith = 'Wisconsin'
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_cyffredinol sc ON p.id_prifysgol = sc.id_prifysgol ORDER BY sc.pwynt_ymchwil DESC LIMIT 1
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_cyffredinol sc ON p.id_prifysgol = sc.id_prifysgol ORDER BY sc.pwynt_ymchwil DESC LIMIT 1
SELECT p.enw_prifysgol, sc.pwynt_enw_da FROM prifysgol p JOIN safle_cyffredinol sc ON p.id_prifysgol = sc.id_prifysgol ORDER BY sc.pwynt_enw_da DESC
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_cyffredinol sc ON p.id_prifysgol = sc.id_prifysgol ORDER BY sc.pwynt_enw_da DESC
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.enw_prif_bwnc = 'Cyfrifeg' AND spb.safle >= 3
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.enw_prif_bwnc = 'Cyfrifeg' AND spb.safle >= 3
SELECT SUM(cofrestriad) FROM prifysgol WHERE id_prifysgol IN (SELECT id_prifysgol FROM safle_cyffredinol WHERE cyfanswm <= 5)
SELECT SUM(cofrestriad) FROM prifysgol WHERE id_prifysgol IN (SELECT id_prifysgol FROM safle_cyffredinol WHERE safle <= 5)
SELECT p.enw_prifysgol, s.pwynt_dyfynnu FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE s.pwynt_enw_da > ( SELECT AVG(pwynt_enw_da) FROM safle_cyffredinol ) ORDER BY s.pwynt_enw_da DESC LIMIT 3
SELECT p.enw_prifysgol, sc.pwynt_dyfynnu FROM prifysgol p JOIN safle_cyffredinol sc ON p.id_prifysgol = sc.id_prifysgol ORDER BY sc.pwynt_enw_da DESC LIMIT 3
SELECT DISTINCT talaith FROM prifysgol WHERE cofrestriad < 3000 GROUP BY talaith HAVING COUNT(*) > 2
SELECT DISTINCT t.talaith FROM prifysgol p JOIN ( SELECT talaith, COUNT(*) AS cyfanswm_prifysgol, SUM(cofrestriad) AS cyfanswm_cofrestriad FROM prifysgol GROUP BY talaith ) t ON p.talaith = t.talaith WHERE t.cyfanswm_prifysgol > 2 AND p.cofrestriad < 3000
SELECT teitl FROM ffilmiau WHERE gradd IS NULL
SELECT f.teitl FROM ffilmiau f WHERE f.cod NOT IN (SELECT ffilm FROM sinemau)
SELECT f.teitl FROM ffilmiau f WHERE f.gradd = 'G'
SELECT s.enw FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod WHERE f.gradd = 'G'
SELECT f.teitl FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm WHERE s.enw = 'Odeon'
SELECT f.teitl FROM ffilmiau f INNER JOIN sinemau s ON f.cod = s.ffilm WHERE s.enw = 'Odeon'
SELECT s.enw, f.teitl FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod
SELECT s.enw, f.teitl FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod
SELECT COUNT(*) FROM ffilmiau WHERE gradd = 'G'
SELECT COUNT(*) FROM ffilmiau WHERE gradd = 'G'
SELECT COUNT(*) FROM sinemau
SELECT COUNT(*) FROM sinemau
SELECT COUNT(DISTINCT f.ffilm) FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod
SELECT COUNT(DISTINCT f) FROM sinemau
SELECT COUNT(DISTINCT enw) FROM sinemau
SELECT COUNT(DISTINCT enw) FROM sinemau
SELECT gradd FROM ffilmiau WHERE teitl LIKE '%Dinesydd%'
SELECT f.gradd FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm WHERE s.enw LIKE '%Dinesydd%'
SELECT DISTINCT s.enw FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod WHERE f.gradd IN ('G', 'PG')
SELECT DISTINCT s.enw FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod WHERE f.gradd IN ('G', 'PG')
SELECT DISTINCT f.teitl FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm WHERE s.enw IN ('Odeon', 'Imperial')
SELECT DISTINCT f.teitl FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm WHERE s.enw IN ('Odeon', 'Imperial')
SELECT f.teitl FROM ffilmiau f JOIN sinemau s1 ON f.cod = s1.ffilm JOIN sinemau s2 ON f.cod = s2.ffilm WHERE s1.enw = 'Odeon' AND s2.enw = 'Imperial'
SELECT f.teitl FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm WHERE s.enw IN ('Odeon', 'Imperial')
SELECT f.teitl FROM ffilmiau f WHERE f.cod NOT IN (SELECT ffilm FROM sinemau WHERE enw = 'Odeon')
SELECT f.teitl FROM ffilmiau f WHERE f.cod NOT IN (SELECT ffilm FROM sinemau WHERE enw = 'Odeon')
SELECT teitl FROM ffilmiau ORDER BY teitl
SELECT teitl FROM ffilmiau ORDER BY teitl
SELECT teitl FROM ffilmiau ORDER BY gradd
SELECT f.teitl FROM ffilmiau f ORDER BY f.gradd
SELECT s.enw FROM sinemau s JOIN ( SELECT fffilmiau.cod, COUNT(*) AS n FROM sinemau JOIN ffilmiau ON sinemau.ffilm = ffilmiau.cod GROUP BY ffilmiau.cod ) AS c ON s.ffilm = c.cod ORDER BY c.n DESC LIMIT 1
SELECT s.enw FROM sinemau s JOIN ( SELECT fffilm, COUNT(*) AS n FROM sinemau GROUP BY fffilm ORDER BY n DESC LIMIT 1 ) AS t ON s.cod = t.ffffilm
SELECT f.teitl FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm GROUP BY f.cod ORDER BY COUNT(*) DESC LIMIT 1
SELECT f.teitl FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm GROUP BY f.cod ORDER BY COUNT(*) DESC LIMIT 1
SELECT gradd, COUNT(*) AS n FROM ffilmiau GROUP BY gradd
SELECT gradd, COUNT(*) AS n FROM ffilmiau GROUP BY gradd
SELECT COUNT(*) FROM ffilmiau WHERE gradd IS NOT NULL
SELECT COUNT(*) FROM ffilmiau WHERE gradd IS NOT NULL
SELECT DISTINCT s.enw FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod GROUP BY s.cod HAVING COUNT(*) >= 1
SELECT DISTINCT s.enw FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod
SELECT DISTINCT s.enw FROM sinemau s WHERE s.ffilm IS NULL
SELECT s.enw FROM sinemau s WHERE s.ffilm IS NULL
SELECT s.enw FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod WHERE f.gradd = 'G'
SELECT s.enw FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod WHERE f.gradd = 'G'
SELECT teitl FROM ffilmiau
SELECT teitl FROM ffilmiau
SELECT DISTINCT gradd FROM ffilmiau
SELECT DISTINCT gradd FROM ffilmiau
SELECT * FROM ffilmiau WHERE gradd IS NULL
SELECT * FROM ffilmiau WHERE gradd IS NULL
SELECT teitl FROM ffilmiau WHERE cod NOT IN (SELECT ffilm FROM sinemau)
SELECT teitl FROM ffilmiau WHERE cod NOT IN (SELECT ffilm FROM sinemau)
SELECT p.enw FROM pecyn p JOIN cleient c ON p.derbynnydd = c.rhif_cyfrif WHERE p.cynnwys = 'trymaf'
SELECT c.enw FROM pecyn p JOIN cleient c ON p.derbynnydd = c.rhif_cyfrif WHERE p.rhif_pecyn = 'trymaf'
SELECT SUM(p.pwysau) FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE c.enw = 'Leo Wong'
SELECT SUM(p.pwysau) FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE c.enw = 'Leo Wong'
SELECT swydd FROM gweithiwr WHERE enw = 'Amy Wong'
SELECT swydd FROM gweithiwr WHERE enw = 'Amy Wong'
SELECT cyflog, swydd FROM gweithiwr WHERE enw = 'Turanga Leela'
SELECT cyflog, swydd FROM gweithiwr WHERE enw = 'Turanga Leela'
SELECT AVG(gweithiwr.cyflog) FROM gweithiwr WHERE gweithiwr.swydd = 'intern'
SELECT AVG(gweithiwr.cyflog) FROM gweithiwr WHERE gweithiwr.swydd = 'intern'
SELECT a_chliriad.lefel FROM gweithiwr JOIN a_chliriad ON gweithiwr.id_gweithiwr = a_chliriad.gweithiwr WHERE gweithiwr.swydd = 'Meddyg'
SELECT a.lfel FROM gweithiwr w JOIN a_chliriad a ON w.id_gweithiwr = a.gweithiwr WHERE w.enw = 'Meddyg'
SELECT p.rhif_pecyn FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif JOIN gweithiwr g ON c.rhif_cyfrif = g.id_gweithiwr WHERE g.enw = 'Leo Wong'
SELECT p.rhif_pecyn FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif JOIN gweithiwr g ON c.rhif_cyfrif = g.id_gweithiwr WHERE g.enw = 'Leo Wong'
SELECT DISTINCT p.rhif_pecyn FROM pecyn p JOIN cleient c ON p.derbynnydd = c.rhif_cyfrif WHERE c.enw = 'Leo Wong'
SELECT p.rhif_pecyn FROM pecyn p JOIN cleient c ON p.derbynnydd = c.rhif_cyfrif WHERE c.enw = 'Leo Wong'
SELECT DISTINCT p.* FROM pecyn p JOIN cleient c ON (p.anfonwr = c.rhif_cyfrif OR p.derbynnydd = c.rhif_cyfrif) WHERE c.enw = 'Leo Wong'
SELECT DISTINCT p.rhif_pecyn FROM pecyn p JOIN cleient c ON (p.anfonwr = c.rhif_cyfrif OR p.derbynnydd = c.rhif_cyfrif) WHERE c.enw = 'Leo Wong'
SELECT COUNT(*) FROM pecyn WHERE anfonwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Ogden Wernstrom') AND derbynnydd = (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong')
SELECT COUNT(*) FROM pecyn WHERE anfonwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Ogden Wernstrom') AND derbynnydd = (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong')
SELECT p.cynnwys FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE c.enw = 'John Zoidfarb'
SELECT p.cynnwys FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE c.enw = 'John Zoidfarb'
SELECT p.rhif_pecyn, p.pwysau FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif JOIN gweithiwr g ON p.llwyth = g.id_gweithiwr WHERE c.enw LIKE '%John%' ORDER BY p.rhif_pecyn
SELECT p.rhif_pecyn, p.pwysau FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE c.enw LIKE 'John%'
SELECT p.rhif_pecyn, p.pwysau FROM pecyn p ORDER BY p.pwysau ASC LIMIT 3
SELECT p.rhif_pecyn, p.pwysau FROM pecyn p JOIN (SELECT llwyth, pwysau FROM pecyn ORDER BY pwysau LIMIT 3) AS top3 ON p.llwyth = top3.llwyth AND p.pwysau = top3.pwysau ORDER BY p.pwysau
SELECT c.enw, COUNT(p.rhif_pecyn) AS nifer_becynnau FROM cleient c JOIN pecyn p ON c.rhif_cyfrif = p.anfonwr GROUP BY c.rhif_cyfrif, c.enw ORDER BY nifer_becynnau DESC LIMIT 1
SELECT c.enw, COUNT(p.rhif_pecyn) AS nifer_becynnau FROM cleient c JOIN pecyn p ON c.rhif_cyfrif = p.anfonwr GROUP BY c.rhif_cyfrif ORDER BY nifer_becynnau DESC LIMIT 1
SELECT c.enw, COUNT(p.rhif_pecyn) AS nifer_becynnau FROM cleient c JOIN pecyn p ON c.rhif_cyfrif = p.derbynnydd GROUP BY c.rhif_cyfrif ORDER BY nifer_becynnau ASC LIMIT 1
SELECT MIN(c.pwysau) FROM pecyn c JOIN cleient cl ON c.derbynnydd = cl.rhif_cyfrif WHERE cl.enw = 'pwy'
SELECT DISTINCT c.enw FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif GROUP BY p.anfonwr HAVING COUNT(*) > 1
SELECT DISTINCT c.enw FROM cleient c JOIN pecyn p ON c.rhif_cyfrif = p.anfonwr GROUP BY c.rhif_cyfrif HAVING COUNT(*) > 1
SELECT cyfesurynnau FROM planed WHERE enw = 'Mars'
SELECT cyfesurynnau FROM planed WHERE enw = 'Mars'
SELECT enw, cyfesurynnau FROM planed ORDER BY enw
SELECT enw, cyfesurynnau FROM planed ORDER BY enw
SELECT l.id_llwyth FROM llwyth l JOIN gweithiwr g ON l.rheolwr = g.id_gweithiwr WHERE g.enw = 'Phillip J. Fry'
SELECT l.id_llwyth FROM llwyth l JOIN gweithiwr g ON l.rheolwr = g.id_gweithiwr WHERE g.enw = 'Phillip J Fry'
SELECT DISTINCT l.dyddiad FROM llwyth l
SELECT DISTINCT l.dyddiad FROM llwyth l
SELECT id_llwyth FROM llwyth WHERE planed = (SELECT id_planed FROM planed WHERE enw = 'Mars')
SELECT id_llwyth FROM llwyth WHERE planed = (SELECT id_planed FROM planed WHERE enw = 'Mars')
SELECT l.id_llwyth FROM llwyth l JOIN planed p ON l.planed = p.id_planed JOIN gweithiwr g ON l.rheolwr = g.id_gweithiwr WHERE p.enw = 'Mars' AND g.enw = 'Turanga Leela'
SELECT l.id_llwyth FROM llwyth l JOIN planed p ON l.planed = p.id_planed JOIN gweithiwr g ON l.rheolwr = g.id_gweithiwr WHERE p.enw = 'Mars' AND g.enw = 'Turanga Leela'
SELECT DISTINCT l.id_llwyth FROM llwyth l JOIN planed p ON l.planed = p.id_planed JOIN gweithiwr g ON l.rheolwr = g.id_gweithiwr WHERE p.enw = 'Mars' OR g.enw = 'Turanga Leela'
SELECT l.id_llwyth FROM llwyth l JOIN gweithiwr w ON l.rheolwr = w.id_gweithiwr JOIN planed p ON l.planed = p.id_planed WHERE p.enw = 'Mars' AND w.enw = 'Turanga Leela'
SELECT p.enw, COUNT(l.id_llwyth) AS cyfanswm_llwythi FROM planed p LEFT JOIN llwyth l ON p.id_planed = l.planed GROUP BY p.id_planed, p.enw
SELECT p.enw, COUNT(l.id_llwyth) AS n_lwythi FROM llwyth l JOIN planed p ON l.planed = p.id_planed GROUP BY p.id_planed, p.enw
SELECT p.enw FROM planed p INNER JOIN llwyth l ON p.id_planed = l.planed GROUP BY p.id_planed ORDER BY COUNT(*) DESC LIMIT 1
SELECT p.enw FROM planed p JOIN llwyth l ON p.id_planed = l.planed GROUP BY p.id_planed ORDER BY COUNT(*) DESC LIMIT 1
SELECT g.enw, COUNT(l.id_llwyth) AS nifer_llwythi FROM gweithiwr g JOIN llwyth l ON g.id_gweithiwr = l.rheolwr GROUP BY g.id_gweithiwr, g.enw
SELECT COUNT(*) AS nifer_llwythi, gweithiwr.enw AS enw_rheolwr FROM llwyth JOIN gweithiwr ON llwyth.rheolwr = gweithiwr.id_gweithiwr GROUP BY llwyth.rheolwr
SELECT SUM(p.pwysau) FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN planed pl ON l.planed = pl.id_planed WHERE pl.enw = 'Mars'
SELECT SUM(p.pwysau) FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN planed pl ON l.planed = pl.id_planed WHERE pl.enw = 'Mars'
SELECT p.enw, SUM(pe.pwysau) AS cyfanswm_pwysau FROM pecyn pe JOIN llwyth l ON pe.llwyth = l.id_llwyth JOIN planed p ON l.planed = p.id_planed GROUP BY p.id_planed, p.enw
SELECT p.enw, SUM(pe.pwysau) AS cyfanswm_pwysau FROM pecyn pe JOIN llwyth l ON pe.llwyth = l.id_llwyth JOIN planed p ON l.planed = p.id_planed GROUP BY p.id_planed, p.enw
SELECT p.enw FROM planed p JOIN llwyth l ON p.id_planed = l.planed JOIN pecyn pc ON l.id_llwyth = pc.llwyth GROUP BY p.id_planed HAVING SUM(pc.pwysau) > 30
SELECT DISTINCT p.enw FROM planed p JOIN llwyth l ON p.id_planed = l.planed JOIN pecyn pc ON l.id_llwyth = pc.llwyth WHERE SUM(pc.pwysau) > 30
SELECT p.rhif_pecyn FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN planed pl ON l.planed = pl.id_planed JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE pl.enw = 'Omicron Persei 8' AND c.enw = 'Zapp Brannigan'
SELECT p.rhif_pecyn FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN gweithiwr g ON l.rheolwr = g.id_gweithiwr JOIN planed pl ON l.planed = pl.id_planed WHERE g.enw = 'Zapp Brannigan' AND pl.enw = 'Omicron Persei 8'
SELECT DISTINCT p.rhif_pecyn FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN planed pl ON l.planed = pl.id_planed JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE pl.enw = 'Omicron Persei 8' OR c.enw = 'Zapp Brannigan'
SELECT DISTINCT p.rhif_pecyn FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN planed pl ON l.planed = pl.id_planed JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE pl.enw = 'Omicron Persei 8' OR c.enw = 'Zapp Brannigan'
SELECT pecyn.rhif_pecyn, pecyn.pwysau FROM pecyn WHERE pecyn.pwysau BETWEEN 10 AND 30
SELECT pecyn.llwyth, pecyn.pwysau FROM pecyn WHERE pecyn.pwysau BETWEEN 10 AND 30
SELECT enw FROM gweithiwr WHERE id_gweithiwr NOT IN (SELECT gweithiwr FROM a_chliriad JOIN llwyth ON a_chliriad.planed = llwyth.planed WHERE strftime('%Y-%m-%d', date(llwyth.dyddiad, 'unixepoch')) LIKE '%03%')
SELECT enw FROM gweithiwr WHERE id_gweithiwr NOT IN (SELECT gweithiwr FROM a_chliriad JOIN planed ON a_chliriad.planed = planed.id_planed WHERE planed.cyfesurynnau = 'Mars')
SELECT gweithiwr.enw FROM a_chliriad JOIN gweithiwr ON a_chliriad.gweithiwr = gweithiwr.id_gweithiwr JOIN planed ON a_chliriad.planed = planed.id_planed WHERE planed.enw = 'Omega III'
SELECT DISTINCT gweithiwr.enw FROM gweithiwr JOIN a_chliriad ON gweithiwr.id_gweithiwr = a_chliriad.gweithiwr JOIN planed ON a_chliriad.planed = planed.id_planed WHERE planed.enw = 'Omega III'
SELECT p.enw FROM planed p JOIN a_chliriad ac ON p.id_planed = ac.planed GROUP BY p.id_planed HAVING COUNT(ac.gweithiwr) = 1
SELECT DISTINCT p.enw FROM planed p JOIN a_chliriad ac ON p.id_planed = ac.planed JOIN gweithiwr g ON ac.gweithiwr = g.id_gweithiwr WHERE g.sylwadau LIKE '%chliriad%'
SELECT enw FROM gweithiwr WHERE cyflog BETWEEN 5000 AND 10000
SELECT enw FROM gweithiwr WHERE cyflog BETWEEN 5000 AND 10000
SELECT enw FROM gweithiwr WHERE cyflog > (SELECT AVG(cyflog) FROM gweithiwr) OR cyflog > 5000
SELECT enw FROM gweithiwr WHERE cyflog > (SELECT AVG(cyflog) FROM gweithiwr) OR cyflog > 5000
SELECT COUNT(*) FROM gweithiwr WHERE id_gweithiwr NOT IN (SELECT gweithiwr FROM a_chliriad JOIN llwyth ON a_chliriad.planed = llwyth.planed WHERE strftime('%Y-%m-%d', llwyth.dyddiad, 'unixepoch') LIKE '%03-25%')
SELECT COUNT(*) FROM gweithiwr WHERE id_gweithiwr NOT IN (SELECT gweithiwr FROM a_chliriad JOIN llwyth ON a_chliriad.planed = llwyth.planed WHERE strftime('%Y-%m-%d', date(llwyth.dyddiad, 'localtime')) LIKE '2024-03-%')
SELECT COUNT(*) FROM gem
SELECT COUNT(*) FROM gem
SELECT g.teitl, g.datblygwyr FROM gem g ORDER BY g.unedau_a_werthwyd_mewn_miliynau DESC
SELECT g.teitl, g.datblygwyr FROM gem g ORDER BY g.unedau_a_werthwyd_mewn_miliynu DESC
SELECT AVG(g.unedau_a_werthwyd_mewn_miliynau) FROM gem g LEFT JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem WHERE g.datblygwyr != 'Nintendo'
SELECT AVG(g.unedau_a_werthwyd_mewn_miliynau) FROM gem g LEFT JOIN platfform p ON g.id_platfform = p.id_platfform WHERE p.enw_platfform != 'Nintendo'
SELECT enw_platfform, ardal_farchnad FROM platfform
SELECT enw_platfform, ardal_farchnad FROM platfform
SELECT enw_platfform, id_platfform FROM platfform WHERE safle_lawrlwytho = 1
SELECT enw_platfform FROM platfform WHERE safle_lawrlwytho = 1
SELECT MAX(safler_flwyddyn) AS gwerth_uchaf, MIN(safler_flwyddyn) AS gwerth_isaf FROM chwaraewr
SELECT MIN(safler_flwyddyn) AS gwerth_isaf, MAX(safler_flwyddyn) AS gwerth_uchaf FROM chwaraewr
SELECT COUNT(*) FROM chwaraewr WHERE safler_flwyddyn < 3
SELECT COUNT(*) FROM chwaraewr WHERE safler_flwyddyn = 3
SELECT c.enw_chwaraewr FROM chwaraewr c ORDER BY c.safler_flwyddyn DESC
SELECT enw_chwaraewr FROM chwaraewr ORDER BY enw_chwaraewr
SELECT c.enw_chwaraewr, c.coleg FROM chwaraewr c ORDER BY c.safler_flwyddyn DESC
SELECT enw_chwaraewr, coleg FROM chwaraewr ORDER BY safler_flwyddyn DESC
SELECT c.enw_chwaraewr, c.safle FROM chwaraewr c JOIN chwaraewr_gem cg ON c.id_chwaraewr = cg.id_chwaraewr JOIN gem g ON cg.id_gem = g.id_gem WHERE g.teitl = 'Byd Super Mario'
SELECT c.enw_chwaraewr, c.safle FROM chwarewr c JOIN chwarewr_gem cg ON c.id_chwaraewr = cg.id_chwaraewr JOIN gem g ON cg.id_gem = g.id_gem WHERE g.teitl = 'Byd Super Mario'
SELECT DISTINCT g.datblygwyr FROM gem g JOIN chwarewr_gem cg ON g.id_gem = cg.id_gem JOIN chwarewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.coleg = 'Auburn'
SELECT DISTINCT g.datblygwyr FROM gem g JOIN chwarewr_gem cg ON g.id_gem = cg.id_gem JOIN chwarewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.coleg = 'Auburn'
SELECT AVG(g.unedau_a_werthwyd_mewn_miliynau) FROM gem g JOIN chwarewr_gem cg ON g.id_gem = cg.id_gem JOIN chwarewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.safle = 'Gard'
SELECT AVG(g.unedau_a_werthwyd_mewn_miliynau) FROM gem g JOIN chwarewr_gem cg ON g.id_gem = cg.id_gem JOIN chwarewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.safle = 'Gard'
SELECT g.teitl, p.enw_platfform FROM gem g JOIN platfform p ON g.id_platfform = p.id_platfform
SELECT g.teitl, p.enw_platfform FROM gem g JOIN platfform p ON g.id_platfform = p.id_platfform
SELECT g.teitl FROM gem g JOIN platfform p ON g.id_platfform = p.id_platfform WHERE p.ardal_farchnad IN ('Asia', 'UDA')
SELECT g.teitl FROM gem g JOIN platfform p ON g.id_platfform = p.id_platfform WHERE p.ardal_farchnad IN ('Asia', 'UDA')
SELECT g.masnachfraint, COUNT(gc.id_gem) AS nifer_gemau FROM gem g JOIN chwaraewr_gem gc ON g.id_gem = gc.id_gem GROUP BY g.masnachfraint
SELECT masnachfraint, COUNT(*) o_gemau FROM gem GROUP BY masnachfraint
SELECT g.masnachfraint FROM gem g GROUP BY g.masnachfraint ORDER BY COUNT(*) DESC LIMIT 1
SELECT masnachfraint FROM gem GROUP BY masnachfraint ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT g.masnachfraint FROM gem g JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem GROUP BY g.masnachfraint HAVING COUNT(*) >= 2
SELECT DISTINCT g.masnachfraint FROM gem g JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem GROUP BY g.masnachfraint HAVING COUNT(*) >= 2
SELECT c.enw_chwaraewr FROM chwaraewr c WHERE c.id_chwaraewr NOT IN (SELECT DISTINCT id_chwaraewr FROM chwaraewr_gem)
SELECT c.enw_chwaraewr FROM chwaraewr c WHERE NOT EXISTS (SELECT 1 FROM chwaraewr_gem cg WHERE cg.id_chwaraewr = c.id_chwaraewr)
SELECT DISTINCT g.teitl FROM gem g JOIN chwarewr_gem cg ON g.id_gem = cg.id_gem JOIN chwarewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.coleg = 'Oklahoma' OR c.coleg = 'Auburn'
SELECT DISTINCT g.teitl FROM gem g JOIN chwarewr_gem cg ON g.id_gem = cg.id_gem JOIN chwarewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.coleg IN ('Oklahoma', 'Auburn')
SELECT DISTINCT masnachfraint FROM gem
SELECT DISTINCT masnachfraint FROM gem
SELECT g.teitl FROM gem g WHERE g.id_gem NOT IN ( SELECT cg.id_gem FROM chwarewr_gem cg JOIN chwarewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.safle = 'Gard' )
SELECT g.teitl FROM gem g WHERE g.id_gem NOT IN ( SELECT cg.id_gem FROM chwarewr_gem cg JOIN chwarewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.safle = 'Gard' )
SELECT g.enw FROM gwasg g ORDER BY g.elw_blynyddol_biliwn DESC
SELECT enw FROM gwasg ORDER BY elw_blynyddol_biliwn DESC
SELECT DISTINCT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur JOIN gwasg g ON l.id_gwasg = g.id_gwasg WHERE g.elw_blynyddol_biliwn > 15 OR g.elw_misol_biliwn > 1
SELECT enw FROM gwasg WHERE elw_blynyddol_biliwn > 15 OR elw_misol_biliwn > 1
SELECT AVG(elw_blynyddol_biliwn) AS cyfartalog, MAX(elw_blynyddol_biliwn) AS uchaf FROM gwasg
SELECT g.enw, AVG(l.swm_gwerthiant) AS elw_blynyddol_cyfartalog, MAX(l.swm_gwerthiant) AS elw_blynyddol_uchaf FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg GROUP BY g.id_gwasg, g.enw ORDER BY elw_blynyddol_uchaf DESC
SELECT g.enw FROM gwasg g ORDER BY g.elw_misol_biliwn DESC LIMIT 1
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1, 1
SELECT COUNT(*) FROM awdur WHERE strftime('%Y', 'now') - strftime('%Y', date('now', 'start of year')) >= 30
SELECT COUNT(*) FROM awdur WHERE (jaroed < 30)
SELECT rhyw, AVG(oedran) AS cyfartalog_oedran FROM awdur GROUP BY rhyw
SELECT rhyw, AVG(oedran) AS oedran_cyfartalog FROM awdur GROUP BY rhyw
SELECT rhyw, COUNT(*) AS nifer FROM awdur WHERE oedran > 30 GROUP BY rhyw
SELECT rhyw, COUNT(*) AS n_awduron FROM awdur WHERE oedran > 30 GROUP BY rhyw
SELECT l.teitl FROM llyfr l ORDER BY l.dyddiad_rhyddhau DESC
SELECT teitl FROM llyfr ORDER BY dyddiad_rhyddhau DESC
SELECT cyfres_lyfrau, COUNT(*) AS nifer_llyfrau FROM llyfr GROUP BY cyfres_lyfrau
SELECT cyfres_lyfrau, COUNT(*) AS cyfrifon FROM llyfr GROUP BY cyfres_lyfrau
SELECT l.teitl, l.dyddiad_rhyddhau FROM llyfr l JOIN gwasg g ON l.id_gwasg = g.id_gwasg ORDER BY g.elw_blynyddol_biliwn DESC, l.swm_gwerthiant DESC LIMIT 5
SELECT l.teitl, l.dyddiad_rhyddhau FROM llyfr l ORDER BY l.swm_gwerthiant DESC LIMIT 5
SELECT DISTINCT cyfres_lyfrau FROM llyfr WHERE swm_gwerthiant > 1000 AND EXISTS (SELECT 1 FROM llyfr l2 WHERE l2.cyfres_lyfrau = l1.cyfres_lyfrau AND l2.swm_gwerthiant < 500)
SELECT DISTINCT cyfres_lyfrau FROM llyfr WHERE swm_gwerthiant > 1000 OR swm_gwerthiant < 500
SELECT DISTINCT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur WHERE l.cyfres_lyfrau IN ('MM', 'LT')
SELECT DISTINCT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur WHERE l.cyfres_lyfrau IN ('MM', 'LT')
SELECT enw, oedran FROM awdur WHERE id_awdur NOT IN (SELECT DISTINCT id_awdur FROM llyfr)
SELECT enw FROM awdur WHERE id_awdur NOT IN (SELECT DISTINCT id_awdur FROM llyfr)
SELECT DISTINCT a.enw FROM awdur a INNER JOIN llyfr l ON a.id_awdur = l.id_awdur GROUP BY a.id_awdur HAVING COUNT(*) > 1
SELECT enw FROM awdur WHERE id_awdur IN (SELECT DISTINCT id_awdur FROM llyfr GROUP BY id_awdur HAVING COUNT(*) > 1)
SELECT l.teitl, a.enw AS enw_awdur, g.enw AS enw_gyhoeddwr FROM llyfr l JOIN awdur a ON l.id_awdur = a.id_awdur JOIN gwasg g ON l.id_gwasg = g.id_gwasg ORDER BY CAST(l.swm_gwerthiant AS REAL) DESC LIMIT 3
SELECT l.teitl, a.enw AS enw_awdur, g.enw AS enw_gwasg FROM llyfr l JOIN awdur a ON l.id_awdur = a.id_awdur JOIN gwasg g ON l.id_gwasg = g.id_gwasg ORDER BY CAST(l.swm_gwerthiant AS REAL) DESC LIMIT 3
SELECT g.enw, SUM(l.swm_gwerthiant) AS cyfanswm_gwerthiant FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg GROUP BY g.id_gwasg, g.enw
SELECT g.enw, SUM(l.swm_gwerthiant) AS cyfanswm_gwerthiant FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg GROUP BY g.id_gwasg, g.enw
SELECT a.enw, COUNT(l.id_llyfr) AS nifer_llyfrau FROM llyfr l JOIN awdur a ON l.id_awdur = a.id_awdur JOIN gwasg g ON l.id_gwasg = g.id_gwasg WHERE l.swm_gwerthiant > 1000 GROUP BY g.id_gwasg, g.enw ORDER BY nifer_llyfrau DESC
SELECT g.enw, COUNT(l.id_llyfr) AS nifer_llyfrau FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg WHERE l.swm_gwerthiant > 1000 GROUP BY g.id_gwasg HAVING COUNT(l.id_llyfr) > 0
SELECT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur ORDER BY l.swm_gwerthiant DESC LIMIT 1
SELECT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur ORDER BY l.swm_gwerthiant DESC LIMIT 1
SELECT a.enw, a.rhyw FROM awdur a JOIN (SELECT id_awdur, COUNT(*) AS cyfrif FROM llyfr GROUP BY id_awdur ORDER BY cyfrif DESC LIMIT 1) AS b ON a.id_awdur = b.id_awdur
SELECT enw, rhyw FROM awdur ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.enw FROM awdur a WHERE a.id_awdur NOT IN (SELECT DISTINCT l.id_awdur FROM llyfr l JOIN gwasg g ON l.id_gwasg = g.id_gwasg WHERE g.enw = 'Accor')
SELECT enw FROM awdur WHERE id_awdur NOT IN (SELECT id_awdur FROM llyfr WHERE id_gwasg = (SELECT id_gwasg FROM gwasg WHERE enw = 'Accor'))
SELECT a.enw, g.elw_blynyddol_biliwn FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg JOIN awdur a ON l.id_awdur = a.id_awdur GROUP BY g.id_gwasg HAVING COUNT(l.id_llyfr) > 2
SELECT g.enw, g.elw_blynyddol_biliwn FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg GROUP BY g.id_gwasg HAVING COUNT(*) > 2
SELECT COUNT(*) FROM awduron
SELECT enw_awdur FROM awduron
SELECT enw_awdur, manylion_eraill FROM awduron
SELECT manylion_eraill FROM awduron WHERE enw_awdur = 'Addison Denesik'
SELECT COUNT(*) FROM dogfennau
SELECT awdur FROM dogfennau WHERE id_dogfen = 4
SELECT enw_awdur FROM awduron WHERE enw_dogfen = 'Teithio i Frasil'
SELECT COUNT(*) FROM dogfennau WHERE enw_awdur = 'Era Kerluke'
SELECT d.enw_dogfen, d.disgrifiad_dogfen FROM dogfennau d
SELECT p.id_dogfen, p.enw_dogfen FROM dogfennau p JOIN awduron a ON p.enw_awdur = a.enw_awdur WHERE a.enw_awdur = 'Bianka Cummings'
SELECT enw_awdur, manylion_eraill FROM dogfennau WHERE enw_dogfen = 'Teithio i Tsieina'
SELECT a.enw_awdur, COUNT(d.id_dogfen) AS nifer_dogfennau FROM awduron a LEFT JOIN dogfennau d ON a.enw_awdur = d.enw_awdur GROUP BY a.enw_awdur
SELECT a.enw_awdur FROM awduron a JOIN dogfennau d ON a.enw_awdur = d.enw_awdur GROUP BY a.enw_awdur ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT d.enw_awdur FROM awduron a JOIN dogfennau d ON a.enw_awdur = d.enw_awdur GROUP BY d.enw_awdur HAVING COUNT(*) >= 2
SELECT COUNT(*) FROM prosesau_busnes
SELECT id_proses_nesaf, enw_proses, disgrifiad_proses FROM prosesau_busnes WHERE id_proses = 9
SELECT p.enw_proses FROM prosesau_busnes p JOIN prosesau_busnes p2 ON p.id_proses = p2.id_proses_nesaf WHERE p2.id_proses = 9
SELECT COUNT(*) FROM canlyniadau_proses
SELECT cod_canlyniad_proses, disgrifiad_canlyniad_proses FROM canlyniadau_proses
SELECT disgrifiad_canlyniad_proses FROM canlyniadau_proses WHERE cod_canlyniad_proses = 'gweithio'
SELECT COUNT(*) FROM statws_proses
SELECT cod_statws_proses, disgrifiad_statws_proses FROM statws_proses
SELECT disgrifiad_statws_proses FROM statws_proses WHERE cod_statws_proses = 'ct'
SELECT COUNT(*) FROM staff
SELECT id_staff, manylion_staff FROM staff
SELECT manylion_staff FROM staff WHERE id_staff = 100
SELECT COUNT(*) FROM staff_mewn_prosesau
SELECT cod_rol_staff, disgrifiad_rol_staff FROM rolau_staff_cyfeirio
SELECT disgrifiad_rol_staff FROM rolau_staff_cyfeirio WHERE cod_rol_staff = 'HR'
SELECT COUNT(*) FROM prosesau_dogfennau
SELECT DISTINCT p.id_proses FROM prosesau_busnes p JOIN prosesau_dogfennau pd ON p.id_proses = pd.id_proses
SELECT id_dogfen FROM prosesau_dogfennau WHERE id_proses IS NULL
SELECT DISTINCT p.id_proses FROM prosesau_busnes p WHERE NOT EXISTS (SELECT 1 FROM prosesau_dogfennau pd WHERE pd.id_proses = p.id_proses)
SELECT DISTINCT p.disgrifiad_proses, s.disgrifiad_statws_proses FROM prosesau_dogfennau pd JOIN prosesau_busnes p ON pd.id_proses = p.id_proses JOIN statws_proses s ON pd.cod_statws_proses = s.cod_statws_proses WHERE pd.id_dogfen = 0
SELECT p.enw_proses FROM prosesau_busnes p JOIN prosesau_dogfennau pd ON p.id_proses = pd.id_prosen WHERE pd.enw_dogfen = 'Teithio i Frasil'
SELECT p.id_proses, COUNT(pd.id_dogfen) AS nifer_dogfennau FROM prosesau_busnes p JOIN prosesau_dogfennau pd ON p.id_proses = pd.id_proses GROUP BY p.id_proses
SELECT COUNT(*) FROM staff_mewn_prosesau WHERE id_dogfen = 0 AND id_proses = 9
SELECT s.id_staff, COUNT(sp.id_proses) AS nifer_prosesau FROM staff s LEFT JOIN staff_mewn_prosesau sp ON s.id_staff = sp.id_staff GROUP BY s.id_staff
SELECT r.cod_rol_staff, COUNT(DISTINCT p.id_proses) AS nifer_prosesau FROM rolau_staff_cyfeirio r JOIN staff_mewn_prosesau s ON r.cod_rol_staff = s.cod_rol_staff JOIN prosesau_dogfennau p ON s.id_dogfen = p.id_dogfen GROUP BY r.cod_rol_staff
SELECT COUNT(DISTINCT r.cod_rol_staff) FROM staff_mewn_prosesau s JOIN rolau_staff_cyfeirio r ON s.cod_rol_staff = r.cod_rol_staff WHERE s.id_staff = 3
SELECT COUNT(*) FROM asiantaethau
SELECT COUNT(*) FROM asiantaethau
SELECT id_asiantaeth, manylion_asiantaeth FROM asiantaethau
SELECT id_asiantaeth, manylion_asiantaeth FROM asiantaethau
SELECT COUNT(*) FROM cleientiaid
SELECT COUNT(*) FROM cleientiaid
SELECT id_cleient, manylion_cleient FROM cleientiaid
SELECT id_cleient, manylion_cleient FROM cleientiaid
SELECT a.id_asiantaeth, COUNT(c.id_cleient) AS nifer_cleientiaid FROM asiantaethau a LEFT JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth GROUP BY a.id_asiantaeth
SELECT a.id_asiantaeth, COUNT(c.id_cleient) AS nifer_cleientiaid FROM asiantaethau a LEFT JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth GROUP BY a.id_asiantaeth
SELECT id_asiantaeth, manylion_asiantaeth FROM asiantaethau WHERE id_asiantaeth IN (SELECT id_asiantaeth FROM cleientiaid GROUP BY id_asiantaeth ORDER BY COUNT(*) DESC LIMIT 1)
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth GROUP BY a.id_asiantaeth ORDER BY COUNT(*) DESC LIMIT 1
SELECT id_asiantaeth, manylion_asiantaeth FROM asiantaethau WHERE id_asiantaeth IN (SELECT DISTINCT id_asiantaeth FROM cleientiaid GROUP BY id_asiantaeth HAVING COUNT(*) >= 2)
SELECT id_asiantaeth, manylion_asiantaeth FROM asiantaethau WHERE id_asiantaeth IN (SELECT DISTINCT id_asiantaeth FROM cleientiaid GROUP BY id_asiantaeth HAVING COUNT(*) >= 2)
SELECT a.manylion_asiantaeth FROM cleientiaid c JOIN asiantaethau a ON c.id_asiantaeth = a.id_asiantaeth WHERE c.manylion_cleient = 'Mac'
SELECT a.manylion_asiantaeth FROM cleientiaid c JOIN asiantaethau a ON c.id_asiantaeth = a.id_asiantaeth WHERE c.manylion_cleient LIKE '%Mac%'
SELECT c.manylion_cleient, a.manylion_asiantaeth FROM cleientiaid c JOIN asiantaethau a ON c.id_asiantaeth = a.id_asiantaeth
SELECT c.id_cleient, c.manylion_cleient, a.manylion_asiantaeth FROM cleientiaid c JOIN asiantaethau a ON c.id_asiantaeth = a.id_asiantaeth
SELECT cod_sic, COUNT(*) AS nifer_cleientiaid FROM cleientiaid GROUP BY cod_sic
SELECT cod_sic, COUNT(*) FROM cleientiaid GROUP BY cod_sic
SELECT id_cleient, manylion_cleient FROM cleientiaid WHERE cod_sic = 'Gwael'
SELECT id_cleient, manylion_cleient FROM cleientiaid WHERE cod_sic = 'Gwael'
SELECT DISTINCT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth
SELECT DISTINCT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth
SELECT id_asiantaeth FROM asiantaethau WHERE id_asiantaeth NOT IN (SELECT DISTINCT id_asiantaeth FROM cleientiaid)
SELECT id_asiantaeth FROM asiantaethau WHERE id_asiantaeth NOT IN (SELECT DISTINCT id_asiantaeth FROM cleientiaid)
SELECT COUNT(*) FROM anfonebau
SELECT COUNT(*) FROM anfonebau
SELECT a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb FROM anfonebau a JOIN cleientiaid c ON a.id_cleient = c.id_cleient
SELECT id_anfoneb, statws_anfoneb, manylion_anfoneb FROM anfonebau
SELECT c.id_cleient, COUNT(a.id_anfoneb) AS nifer_anfonebau FROM cleientiaid c LEFT JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient
SELECT c.id_cleient, COUNT(a.id_anfoneb) AS faint_o_anfonebau FROM cleientiaid c LEFT JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient
SELECT c.id_cleient, c.manylion_cleient FROM cleientiaid c JOIN ( SELECT id_cleient, COUNT(*) AS cyfanswm_anfonebau FROM anfonebau GROUP BY id_cleient ) a ON c.id_cleient = a.id_cleient ORDER BY cyfanswm_anfonebau DESC LIMIT 1
SELECT c.id_cleient, c.manylion_cleient FROM cleientiaid c JOIN ( SELECT id_cleient, COUNT(*) AS cyfanswm_anfonebau FROM anfonebau GROUP BY id_cleient ) a ON c.id_cleient = a.id_cleient ORDER BY cyfanswm_anfonebau DESC LIMIT 1
SELECT DISTINCT c.id_cleient FROM cleientiaid c JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient HAVING COUNT(*) >= 2
SELECT DISTINCT c.id_cleient FROM cleientiaid c JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient HAVING COUNT(*) >= 2
SELECT statws_anfoneb, COUNT(*) AS nifer FROM anfonebau GROUP BY statws_anfoneb
SELECT statws_anfoneb, COUNT(*) FROM anfonebau GROUP BY statws_anfoneb
SELECT a.cod_sic, COUNT(*) AS cyfanswm FROM cleientiaid c JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY a.cod_sic ORDER BY cyfanswm DESC LIMIT 1
SELECT statws_anfoneb FROM anfonebau GROUP BY statws_anfoneb ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT a.cod_sic, a.manylion_cleient, asiantaeth.manylion_asiantaeth FROM cleientiaid a JOIN anfonebau b ON a.id_cleient = b.id_cleient JOIN asiantaeth asiantaeth ON a.id_asiantaeth = asiantaeth.id_asiantaeth
SELECT a.statws_anfoneb, a.manylion_anfoneb, c.id_cleient, c.manylion_cleient, asiantaeth.id_asiantaeth, asiantaeth.manylion_asiantaeth FROM anfonebau a JOIN cleientiaid c ON a.id_cleient = c.id_cleient JOIN asiantaeth asiantaeth ON c.id_asiantaeth = asiantaeth.id_asiantaeth
SELECT DISTINCT math_cyfarfod, canlyniad_cyfarfod FROM cyfarfodydd
SELECT DISTINCT math_cyfarfod, manylion_eraill FROM cyfarfodydd
SELECT canlyniad_cyfarfod, pwrpas_cyfarfod FROM cyfarfodydd
SELECT canlyniad_cyfarfod, pwrpas_cyfarfod FROM cyfarfodydd
SELECT t.id_taliad, t.manylion_taliad FROM taliadau t JOIN anfonebau a ON t.id_anfoneb = a.id_anfoneb WHERE a.statws_anfoneb = 'Gweithio'
SELECT t.id_taliad, t.manylion_taliad FROM taliadau t JOIN anfonebau a ON t.id_anfoneb = a.id_anfoneb WHERE a.statws_anfoneb = 'Gweithio'
SELECT a.id_anfoneb, a.statws_anfoneb FROM anfonebau a LEFT JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb WHERE t.id_taliad IS NULL
SELECT a.id_anfoneb, a.statws_anfoneb FROM anfonebau a WHERE a.id_anfoneb NOT IN (SELECT DISTINCT id_anfoneb FROM taliadau)
SELECT COUNT(*) FROM taliadau
SELECT COUNT(*) FROM taliadau
SELECT t.id_taliad, a.id_anfoneb, t.manylion_taliad FROM taliadau t JOIN anfonebau a ON t.id_anfoneb = a.id_anfoneb
SELECT t.id_taliad, t.id_anfoneb, t.manylion_taliad FROM taliadau t
SELECT DISTINCT a.id_anfoneb, a.statws_anfoneb FROM anfonebau a JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb
SELECT DISTINCT t.id_anfoneb, t.statws_anfoneb FROM taliadau t JOIN anfonebau a ON t.id_anfoneb = a.id_anfoneb
SELECT a.id_anfoneb, COUNT(t.id_taliad) AS nifer_taliadau FROM anfonebau a LEFT JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb GROUP BY a.id_anfoneb
SELECT a.id_anfoneb, COUNT(t.id_taliad) AS faint_o_daliadau FROM anfonebau a LEFT JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb GROUP BY a.id_anfoneb
SELECT a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb FROM anfonebau a JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb GROUP BY a.id_anfoneb ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb FROM anfonebau a JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb GROUP BY a.id_anfoneb ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(*) FROM staff
SELECT COUNT(*) FROM staff
SELECT a.id_asiantaeth, COUNT(s.id_staff) AS nifer_staff FROM asiantaethau a LEFT JOIN staff s ON a.id_asiantaeth = s.id_asiantaeth GROUP BY a.id_asiantaeth
SELECT a.id_asiantaeth, COUNT(s.id_staff) AS nifer_staff FROM asiantaethau a LEFT JOIN staff s ON a.id_asiantaeth = s.id_asiantaeth GROUP BY a.id_asiantaeth
SELECT id_asiantaeth, manylion_asiantaeth FROM asiantaethau WHERE id_asiantaeth IN (SELECT id_asiantaeth FROM staff GROUP BY id_asiantaeth ORDER BY COUNT(*) DESC LIMIT 1)
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN staff s ON a.id_asiantaeth = s.id_asiantaeth GROUP BY a.id_asiantaeth ORDER BY COUNT(*) DESC LIMIT 1
SELECT canlyniad_cyfarfod, COUNT(*) AS nifer_cyfarfodydd FROM cyfarfodydd GROUP BY canlyniad_cyfarfod
SELECT canlyniad_cyfarfod, COUNT(*) FROM cyfarfodydd GROUP BY canlyniad_cyfarfod
SELECT c.id_cleient, COUNT(cm.id_cyfarfod) AS nifer_cyfarfodydd FROM cleientiaid c LEFT JOIN cyfarfodydd cm ON c.id_cleient = cm.id_cleient GROUP BY c.id_cleient
SELECT id_cleient, COUNT(*) AS cyfanswm_cyfarfodydd FROM cyfarfodydd GROUP BY id_cleient
SELECT c.id_cleient, cm.math_cyfarfod, COUNT(*) AS nifer_cyfarfodydd FROM cleientiaid c JOIN cyfarfodydd cm ON c.id_cleient = cm.id_cleient GROUP BY c.id_cleient, cm.math_cyfarfod
SELECT math_cyfarfod, COUNT(*) FROM cyfarfodydd GROUP BY math_cyfarfod
SELECT c.id_cyfarfod, c.canlyniad_cyfarfod, c.math_cyfarfod, cl.manylion_cleient FROM cyfarfodydd c JOIN cleientiaid cl ON c.id_cleient = cl.id_cleient
SELECT c.id_cyfarfod, c.canlyniad_cyfarfod, c.math_cyfarfod, cl.manylion_cleient FROM cyfarfodydd c JOIN cleientiaid cl ON c.id_cleient = cl.id_cleient
SELECT c.id_cyfarfod, COUNT(sm.id_staff) AS nifer_staff FROM cyfarfodydd c LEFT JOIN staff_mewn_cyfarfodydd sm ON c.id_cyfarfod = sm.id_cyfarfod GROUP BY c.id_cyfarfod
SELECT c.id_cyfarfod, COUNT(sm.id_staff) AS nifer_staff FROM cyfarfodydd c LEFT JOIN staff_mewn_cyfarfodydd sm ON c.id_cyfarfod = sm.id_cyfarfod GROUP BY c.id_cyfarfod
SELECT s.id_staff, COUNT(c.id_cyfarfod) AS nifer_cyfarfodydd FROM staff s JOIN staff_mewn_cyfarfodydd smc ON s.id_staff = smc.id_staff JOIN cyfarfodydd c ON smc.id_cyfarfod = c.id_cyfarfod GROUP BY s.id_staff HAVING COUNT(c.id_cyfarfod) = ( SELECT MIN(c2.id_cyfarfod) FROM staff s2 JOIN staff_mewn_cyfarfodydd smc2 ON s2.id_staff = smc2.id_staff JOIN cyfarfodydd c2 ON smc2.id_cyfarfod = c2.id_cyfarfod GROUP BY s2.id_staff ) ORDER BY nifer_cyfarfodydd ASC
SELECT s.id_staff FROM staff s JOIN staff_mewn_cyfarfodydd smc ON s.id_staff = smc.id_staff GROUP BY s.id_staff ORDER BY COUNT(*) ASC LIMIT 1
SELECT COUNT(*) FROM staff_mewn_cyfarfodydd
SELECT COUNT(DISTINCT s.id_staff) FROM staff_mewn_cyfarfodydd sm JOIN staff s ON sm.id_staff = s.id_staff
SELECT COUNT(*) FROM staff WHERE id_staff NOT IN (SELECT DISTINCT id_staff FROM staff_mewn_cyfarfodydd)
SELECT COUNT(*) FROM staff WHERE id_staff NOT IN (SELECT DISTINCT id_staff FROM staff_mewn_cyfarfodydd)
SELECT DISTINCT c.id_cleient, c.manylion_cleient FROM cleientiaid c WHERE c.id_cleient IN ( SELECT id_cleient FROM cyfarfodydd UNION SELECT id_cleient FROM anfonebau )
SELECT DISTINCT c.id_cleient, c.manylion_cleient FROM cleientiaid c WHERE c.id_cleient IN (SELECT id_cleient FROM cyfarfodydd) OR c.id_cleient IN (SELECT id_cleient FROM anfonebau)
SELECT DISTINCT s.id_staff, s.manylion_staff FROM staff s JOIN staff_mewn_cyfarfodydd smc ON s.id_staff = smc.id_staff JOIN cyfarfodydd c ON smc.id_cyfarfod = c.id_cyfarfod WHERE s.manylion_staff LIKE '%s%' GROUP BY s.id_staff, s.manylion_staff HAVING COUNT(*) >= 1
SELECT s.id_staff, s.manylion_staff FROM staff s JOIN staff_mewn_cyfarfodydd smc ON s.id_staff = smc.id_staff GROUP BY s.id_staff HAVING COUNT(*) >= 1 WHERE s.manylion_staff LIKE '%s%'
SELECT c.id_cleient, c.cod_sic, a.id_asiantaeth FROM cleientiaid c JOIN anfonebau an ON c.id_cleient = an.id_cleient JOIN cyfarfodydd cy ON c.id_cleient = cy.id_cleient JOIN asiantaethau a ON c.id_asiantaeth = a.id_asiantaeth GROUP BY c.id_cleient HAVING COUNT(DISTINCT cy.id_cyfarfod) = 1
SELECT c.id_cleient, c.cod_sic, a.id_asiantaeth FROM cleientiaid c JOIN anfonebau an ON c.id_cleient = an.id_cleient JOIN cyfarfodydd cy ON c.id_cleient = cy.id_cleient JOIN asiantaethau a ON c.id_asiantaeth = a.id_asiantaeth GROUP BY c.id_cleient HAVING COUNT(DISTINCT cy.id_cyfarfod) = 1
SELECT c.dyddiad_ac_amser_dechrau, c.dyddiad_ac_amser_gorffen, cl.manylion_cleient, s.manylion_staff FROM cyfarfodydd c JOIN cleientiaid cl ON c.id_cleient = cl.id_cleient JOIN staff_mewn_cyfarfodydd sm ON c.id_cyfarfod = sm.id_cyfarfod JOIN staff s ON sm.id_staff = s.id_staff
SELECT c.id_cyfarfod, c.dyddiad_ac_amser_dechrau, c.dyddiad_ac_amser_gorffen, cl.manylion_cleient, s.manylion_staff FROM cyfarfodydd c JOIN cleientiaid cl ON c.id_cleient = cl.id_cleient JOIN staff_mewn_cyfarfodydd sm ON c.id_cyfarfod = sm.id_cyfarfod JOIN staff s ON sm.id_staff = s.id_staff
