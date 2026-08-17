SELECT COUNT(*) FROM "clwb"
SELECT COUNT(*) FROM "clwb"
SELECT "enw" FROM "clwb" ORDER BY "enw" ASC
SELECT "enw" FROM "clwb" ORDER BY "enw" ASC
SELECT "rheolwr", "capten" FROM "clwb"
SELECT "rheolwr", "capten" FROM "clwb"
SELECT "enw" FROM "clwb" WHERE "gwneuthurwr" != 'Nike'
SELECT "enw" FROM "clwb" WHERE "gwneuthurwr" != 'Nike' OR "gwneuthurwr" IS NULL
SELECT "enw" FROM "chwaraewr" ORDER BY "nifer_buddugoliaethau" ASC
SELECT "enw" FROM "chwaraewr" ORDER BY "nifer_buddugoliaethau" ASC
SELECT "enw" FROM "chwaraewr" ORDER BY "enillion" DESC LIMIT 1
SELECT "enw" FROM "chwaraewr" ORDER BY "enillion" DESC LIMIT 1
SELECT DISTINCT "gwlad" FROM "chwaraewr" WHERE "enillion" > 1200000
SELECT DISTINCT "gwlad" FROM "chwaraewr" WHERE "enillion" > 1200000
SELECT "gwlad" FROM "chwaraewr" WHERE "nifer_buddugoliaethau" > 2 ORDER BY "enillion" DESC LIMIT 1
SELECT "gwlad" FROM "chwaraewr" WHERE "nifer_buddugoliaethau" > 2 ORDER BY "enillion" DESC LIMIT 1
SELECT chwaraewr.enw, clwb.enw FROM chwaraewr JOIN clwb ON chwaraewr.id_clwb = clwb.id_clwb
SELECT chwaraewr.enw, clwb.enw FROM chwaraewr JOIN clwb ON chwaraewr.id_clwb = clwb.id_clwb
SELECT DISTINCT c.enw FROM clwb c JOIN chwaraewr ch ON c.id_clwb = ch.id_clwb WHERE ch.nifer_buddugoliaethau > 2
SELECT DISTINCT c.enw FROM clwb c JOIN chwaraewr ch ON c.id_clwb = ch.id_clwb WHERE ch.nifer_buddugoliaethau > 2
SELECT c.enw FROM chwaraewr c JOIN clwb cl ON c.id_clwb = cl.id_clwb WHERE cl.rheolwr = 'Sam Allardyce'
SELECT c.enw AS chwaraewr_enw FROM chwaraewr c JOIN clwb cl ON c.id_clwb = cl.id_clwb WHERE cl.rheolwr = 'Sam Allardyce'
SELECT c.enw FROM clwb c JOIN chwaraewr ch ON c.id_clwb = ch.id_clwb GROUP BY c.id_clwb, c.enw ORDER BY AVG(ch.enillion) DESC
SELECT c.enw FROM clwb c JOIN chwaraewr ch ON c.id_clwb = ch.id_clwb GROUP BY c.id_clwb, c.enw ORDER BY AVG(ch.enillion) DESC
SELECT gwneuthurwr, COUNT(*) AS nifer_clybiau FROM clwb GROUP BY gwneuthurwr
SELECT gwneuthurwr, COUNT(*) AS nifer FROM clwb GROUP BY gwneuthurwr
SELECT "gwneuthurwr", COUNT(*) AS cnt FROM "clwb" GROUP BY "gwneuthurwr" ORDER BY cnt DESC LIMIT 1
SELECT "gwneuthurwr", COUNT(*) AS cnt FROM "clwb" GROUP BY "gwneuthurwr" ORDER BY cnt DESC LIMIT 1
SELECT gwneuthurwr FROM clwb GROUP BY gwneuthurwr HAVING COUNT(*) > 1
SELECT gwneuthurwr FROM clwb GROUP BY gwneuthurwr HAVING COUNT(*) > 1
SELECT "gwlad" FROM "chwaraewr" GROUP BY "gwlad" HAVING COUNT(*) > 1
SELECT "gwlad" FROM "chwaraewr" GROUP BY "gwlad" HAVING COUNT(*) > 1
SELECT enw FROM clwb WHERE id_clwb NOT IN (SELECT id_clwb FROM chwaraewr)
SELECT enw FROM clwb WHERE id_clwb NOT IN (SELECT id_clwb FROM chwaraewr WHERE id_clwb IS NOT NULL)
SELECT "gwlad" FROM "chwaraewr" WHERE "enillion" > 1400000 OR "enillion" < 1100000
SELECT gwlad FROM chwaraewr WHERE enillion > 1400000 INTERSECT SELECT gwlad FROM chwaraewr WHERE enillion < 1100000
SELECT COUNT(DISTINCT "gwlad") FROM "chwaraewr"
SELECT COUNT(DISTINCT "gwlad") FROM "chwaraewr"
SELECT enillion FROM chwaraewr WHERE gwlad = 'Awstralia' OR gwlad = 'Zimbabwe'
SELECT enw, enillion FROM chwaraewr WHERE gwlad = 'Australia' OR gwlad = 'Zimbabwe'
SELECT c.id_cwsmer, c.enw_cyntaf_cwsmer, c.cyfenw_cwsmer FROM cwsmeriaid c WHERE c.id_cwsmer IN ( SELECT id_cwsmer FROM archebion GROUP BY id_cwsmer HAVING COUNT(*) > 2 ) AND c.id_cwsmer IN ( SELECT a.id_cwsmer FROM archebion a JOIN eitemau_archeb ea ON a.id_archeb = ea.id_archeb GROUP BY a.id_cwsmer HAVING COUNT(*) >= 3 )
SELECT c.id_cwsmer, c.enw_cyntaf_cwsmer, c.cyfenw_cwsmer FROM cwsmeriaid c JOIN archebion a ON c.id_cwsmer = a.id_cwsmer JOIN eitemau_archeb ea ON a.id_archeb = ea.id_archeb GROUP BY c.id_cwsmer, c.enw_cyntaf_cwsmer, c.cyfenw_cwsmer HAVING COUNT(DISTINCT a.id_archeb) > 2 AND COUNT(ea.id_eitem_archeb) >= 3
SELECT a.id_archeb, a.cod_statws_archeb, COUNT(ea.id_cynnyrch) AS nifer_cynhyrchion FROM archebion a JOIN eitemau_archeb ea ON a.id_archeb = ea.id_archeb GROUP BY a.id_archeb, a.cod_statws_archeb
SELECT a.id_archeb, a.cod_statws_archeb, COUNT(ea.id_eitem_archeb) AS nifer_cynhyrchion FROM archebion a LEFT JOIN eitemau_archeb ea ON a.id_archeb = ea.id_archeb GROUP BY a.id_archeb, a.cod_statws_archeb
SELECT a.dyddiad_gosod_archeb FROM archebion a WHERE a.dyddiad_gosod_archeb = (SELECT MIN(dyddiad_gosod_archeb) FROM archebion) UNION SELECT a.dyddiad_gosod_archeb FROM archebion a JOIN eitemau_archeb ea ON a.id_archeb = ea.id_archeb GROUP BY a.id_archeb, a.dyddiad_gosod_archeb HAVING COUNT(*) > 1
SELECT a.id_archeb, a.dyddiad_gosod_archeb FROM archebion a JOIN eitemau_archeb ea ON a.id_archeb = ea.id_archeb GROUP BY a.id_archeb, a.dyddiad_gosod_archeb HAVING COUNT(ea.id_eitem_archeb) > 1 ORDER BY a.dyddiad_gosod_archeb ASC
SELECT enw_cyntaf_cwsmer, llythyren_ganol_cwsmer, cyfenw_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion)
SELECT enw_cyntaf_cwsmer, cyfenw_cwsmer, llythyren_ganol_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion)
SELECT c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch, c.lliw_cynnyrch FROM cynhyrchion c WHERE c.id_cynnyrch NOT IN ( SELECT ea.id_cynnyrch FROM eitemau_archeb ea GROUP BY ea.id_cynnyrch HAVING COUNT(*) >= 2 )
SELECT c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch, c.lliw_cynnyrch FROM cynhyrchion c LEFT JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch GROUP BY c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch, c.lliw_cynnyrch HAVING COUNT(ea.id_eitem_archeb) < 2
SELECT a.id_archeb, a.dyddiad_gosod_archeb FROM archebion a JOIN eitemau_archeb ea ON a.id_archeb = ea.id_archeb GROUP BY a.id_archeb, a.dyddiad_gosod_archeb HAVING COUNT(ea.id_eitem_archeb) >= 2
SELECT a.id_archeb, a.dyddiad_gosod_archeb FROM archebion a JOIN eitemau_archeb ea ON a.id_archeb = ea.id_archeb GROUP BY a.id_archeb, a.dyddiad_gosod_archeb HAVING COUNT(ea.id_cynnyrch) >= 2
SELECT c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch GROUP BY c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch GROUP BY c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.id_archeb, SUM(c.pris_cynnyrch) AS swm_prisiau FROM archebion a JOIN eitemau_archeb ea ON a.id_archeb = ea.id_archeb JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch GROUP BY a.id_archeb ORDER BY swm_prisiau ASC LIMIT 1
SELECT a.id_archeb, SUM(c.pris_cynnyrch) AS cyfanswm_cost FROM archebion a JOIN eitemau_archeb ea ON a.id_archeb = ea.id_archeb JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch GROUP BY a.id_archeb ORDER BY cyfanswm_cost ASC LIMIT 1
SELECT cod_dull_talu FROM dulliau_talu_cwsmer GROUP BY cod_dull_talu ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_dull_talu FROM dulliau_talu_cwsmer GROUP BY cod_dull_talu ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.cod_rhyw, COUNT(DISTINCT ea.id_cynnyrch) AS nifer_cynhyrchion FROM cwsmeriaid c JOIN archebion a ON c.id_cwsmer = a.id_cwsmer JOIN eitemau_archeb ea ON a.id_archeb = ea.id_archeb GROUP BY c.cod_rhyw
SELECT c.cod_rhyw, COUNT(DISTINCT ea.id_cynnyrch) AS nifer_cynhyrchion FROM cwsmeriaid c JOIN archebion a ON c.id_cwsmer = a.id_cwsmer JOIN eitemau_archeb ea ON a.id_archeb = ea.id_archeb GROUP BY c.cod_rhyw
SELECT c.cod_rhyw, COUNT(a.id_archeb) AS nifer_archebion FROM cwsmeriaid c JOIN archebion a ON c.id_cwsmer = a.id_cwsmer GROUP BY c.cod_rhyw
SELECT c.cod_rhyw, COUNT(a.id_archeb) AS nifer_archebion FROM cwsmeriaid c JOIN archebion a ON c.id_cwsmer = a.id_cwsmer GROUP BY c.cod_rhyw
SELECT c.enw_cyntaf_cwsmer, c.llythyren_ganol_cwsmer, c.cyfenw_cwsmer, d.cod_dull_talu FROM cwsmeriaid c JOIN dulliau_talu_cwsmer d ON c.id_cwsmer = d.id_cwsmer
SELECT c.enw_cyntaf_cwsmer, c.llythyren_ganol_cwsmer, c.cyfenw_cwsmer, d.cod_dull_talu FROM cwsmeriaid c JOIN dulliau_talu_cwsmer d ON c.id_cwsmer = d.id_cwsmer
SELECT a.cod_statws_anfoneb, a.dyddiad_anfoneb, l.dyddiad_llwyth FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb
SELECT a.cod_statws_anfoneb, a.dyddiad_anfoneb, l.dyddiad_llwyth FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb
SELECT c.enw_cynnyrch, l.dyddiad_llwyth FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN eitemau_llwyth el ON ea.id_eitem_archeb = el.id_eitem_archeb JOIN llwythi l ON el.id_llwyth = l.id_llwyth
SELECT DISTINCT c.enw_cynnyrch, l.dyddiad_llwyth FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN eitemau_llwyth el ON ea.id_eitem_archeb = el.id_eitem_archeb JOIN llwythi l ON el.id_llwyth = l.id_llwyth
SELECT ea.cod_statws_eitem_archeb, l.rhif_olrhain_llwyth FROM eitemau_archeb ea JOIN eitemau_llwyth el ON ea.id_eitem_archeb = el.id_eitem_archeb JOIN llwythi l ON el.id_llwyth = l.id_llwyth
SELECT ea.cod_statws_eitem_archeb, l.rhif_olrhain_llwyth FROM eitemau_archeb ea JOIN eitemau_llwyth el ON ea.id_eitem_archeb = el.id_eitem_archeb JOIN llwythi l ON el.id_llwyth = l.id_llwyth
SELECT DISTINCT c.enw_cynnyrch, c.lliw_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN eitemau_llwyth el ON ea.id_eitem_archeb = el.id_eitem_archeb
SELECT DISTINCT c.enw_cynnyrch, c.lliw_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN eitemau_llwyth el ON ea.id_eitem_archeb = el.id_eitem_archeb
SELECT DISTINCT c.enw_cynnyrch, c.pris_cynnyrch, c.disgrifiad_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN cwsmeriaid cw ON a.id_cwsmer = cw.id_cwsmer WHERE cw.cod_rhyw = 'Benyw'
SELECT DISTINCT c.enw_cynnyrch, c.pris_cynnyrch, c.disgrifiad_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN cwsmeriaid cw ON a.id_cwsmer = cw.id_cwsmer WHERE cw.cod_rhyw = 'Benyw'
SELECT DISTINCT a.cod_statws_anfoneb FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb JOIN archebion ar ON l.id_archeb = ar.id_archeb WHERE ar.id_archeb NOT IN ( SELECT id_archeb FROM llwythi WHERE dyddiad_llwyth IS NOT NULL )
SELECT DISTINCT a.cod_statws_anfoneb FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb JOIN archebion ar ON l.id_archeb = ar.id_archeb WHERE ar.id_archeb NOT IN ( SELECT id_archeb FROM llwythi WHERE dyddiad_llwyth IS NOT NULL )
SELECT a.id_archeb, a.dyddiad_gosod_archeb, SUM(c.pris_cynnyrch) AS cyfanswm_cost FROM archebion a JOIN eitemau_archeb ea ON a.id_archeb = ea.id_archeb JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch GROUP BY a.id_archeb, a.dyddiad_gosod_archeb
SELECT a.id_archeb, a.dyddiad_gosod_archeb, SUM(c.pris_cynnyrch) AS cyfanswm_swm FROM archebion a JOIN eitemau_archeb ea ON a.id_archeb = ea.id_archeb JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch GROUP BY a.id_archeb, a.dyddiad_gosod_archeb
SELECT COUNT(DISTINCT id_cwsmer) FROM archebion
SELECT COUNT(DISTINCT id_cwsmer) FROM archebion
SELECT COUNT(DISTINCT cod_statws_eitem_archeb) FROM eitemau_archeb
SELECT COUNT(DISTINCT cod_statws_eitem_archeb) FROM eitemau_archeb
SELECT COUNT(DISTINCT cod_dull_talu) FROM dulliau_talu_cwsmer
SELECT COUNT(DISTINCT cod_dull_talu) FROM dulliau_talu_cwsmer
SELECT enw_mewngofnodi, cyfrinair_mewngofnodi FROM cwsmeriaid WHERE rhif_ffon LIKE '+12%'
SELECT enw_mewngofnodi, cyfrinair_mewngofnodi FROM cwsmeriaid WHERE rhif_ffon LIKE '+12%'
SELECT maint_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE '%Dell%'
SELECT maint_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE '%Dell%'
SELECT pris_cynnyrch, maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion)
SELECT pris_cynnyrch, maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion)
SELECT COUNT(*) FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT id_cynnyrch FROM eitemau_archeb)
SELECT COUNT(*) FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT id_cynnyrch FROM eitemau_archeb)
SELECT COUNT(*) FROM cwsmeriaid c WHERE c.id_cwsmer NOT IN (SELECT id_cwsmer FROM dulliau_talu_cwsmer)
SELECT COUNT(*) FROM cwsmeriaid c WHERE c.id_cwsmer NOT IN (SELECT id_cwsmer FROM dulliau_talu_cwsmer)
SELECT cod_statws_archeb, dyddiad_gosod_archeb FROM archebion
SELECT cod_statws_archeb, dyddiad_gosod_archeb FROM archebion
SELECT llinell_gyfeiriad_1, tref_dinas, sir FROM cwsmeriaid WHERE gwlad = 'UDA'
SELECT llinell_gyfeiriad_1, tref_dinas, sir FROM cwsmeriaid WHERE gwlad = 'USA'
SELECT c.enw_cyntaf_cwsmer, p.enw_cynnyrch FROM cwsmeriaid c JOIN archebion a ON c.id_cwsmer = a.id_cwsmer JOIN eitemau_archeb ea ON a.id_archeb = ea.id_archeb JOIN cynhyrchion p ON ea.id_cynnyrch = p.id_cynnyrch
SELECT c.enw_cyntaf_cwsmer, p.enw_cynnyrch FROM cwsmeriaid c JOIN archebion a ON c.id_cwsmer = a.id_cwsmer JOIN eitemau_archeb ea ON a.id_archeb = ea.id_archeb JOIN cynhyrchion p ON ea.id_cynnyrch = p.id_cynnyrch
SELECT COUNT(*) FROM eitemau_llwyth
SELECT COUNT(DISTINCT ea.id_cynnyrch) FROM eitemau_llwyth el JOIN eitemau_archeb ea ON el.id_eitem_archeb = ea.id_eitem_archeb
SELECT AVG(pris_cynnyrch) FROM cynhyrchion
SELECT AVG(pris_cynnyrch) FROM cynhyrchion
SELECT AVG(c.pris_cynnyrch) FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch
SELECT AVG(c.pris_cynnyrch) FROM cynhyrchion c WHERE c.id_cynnyrch IN (SELECT ea.id_cynnyrch FROM eitemau_archeb ea)
SELECT cyfeiriad_e_bost, tref_dinas, sir FROM cwsmeriaid WHERE cod_rhyw = (SELECT cod_rhyw FROM cwsmeriaid GROUP BY cod_rhyw ORDER BY COUNT(*) ASC LIMIT 1)
SELECT c.cyfeiriad_e_bost, c.tref_dinas, c.sir FROM cwsmeriaid c WHERE c.cod_rhyw = ( SELECT cod_rhyw FROM cwsmeriaid JOIN archebion ON cwsmeriaid.id_cwsmer = archebion.id_cwsmer GROUP BY cod_rhyw ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT a.dyddiad_gosod_archeb FROM archebion a WHERE a.id_cwsmer IN ( SELECT d.id_cwsmer FROM dulliau_talu_cwsmer d GROUP BY d.id_cwsmer HAVING COUNT(*) >= 2 )
SELECT a.dyddiad_gosod_archeb FROM archebion a WHERE a.id_cwsmer IN ( SELECT d.id_cwsmer FROM dulliau_talu_cwsmer d GROUP BY d.id_cwsmer HAVING COUNT(*) >= 2 )
SELECT cod_statws_archeb FROM archebion GROUP BY cod_statws_archeb ORDER BY COUNT(*) ASC LIMIT 1
SELECT cod_statws_archeb FROM archebion GROUP BY cod_statws_archeb ORDER BY COUNT(*) ASC LIMIT 1
SELECT c.id_cynnyrch, c.disgrifiad_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch GROUP BY c.id_cynnyrch, c.disgrifiad_cynnyrch HAVING COUNT(*) > 3
SELECT c.id_cynnyrch, c.disgrifiad_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch GROUP BY c.id_cynnyrch, c.disgrifiad_cynnyrch HAVING COUNT(*) > 3
SELECT a.dyddiad_anfoneb, a.rhif_anfoneb FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb GROUP BY a.rhif_anfoneb, a.dyddiad_anfoneb HAVING COUNT(*) >= 2
SELECT a.rhif_anfoneb, a.dyddiad_anfoneb FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb GROUP BY a.rhif_anfoneb, a.dyddiad_anfoneb HAVING COUNT(*) >= 2
SELECT rhif_olrhain_llwyth, dyddiad_llwyth FROM llwythi
SELECT rhif_olrhain_llwyth, dyddiad_llwyth FROM llwythi
SELECT lliw_cynnyrch, disgrifiad_cynnyrch, maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch < (SELECT MAX(pris_cynnyrch) FROM cynhyrchion)
SELECT lliw_cynnyrch, disgrifiad_cynnyrch, maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch != (SELECT MAX(pris_cynnyrch) FROM cynhyrchion)
SELECT enw FROM cyfarwyddwr WHERE oedran > (SELECT AVG(oedran) FROM cyfarwyddwr)
SELECT enw FROM cyfarwyddwr ORDER BY oedran DESC LIMIT 1
SELECT COUNT(*) FROM "sianel" WHERE LOWER("rhyngrwyd") LIKE '%bbc%'
SELECT COUNT(DISTINCT "sianel_ddaearol_ddigidol") FROM "sianel"
SELECT teitl FROM rhaglen ORDER BY blwyddyn_dechrau DESC
SELECT c.enw FROM cyfarwyddwr c JOIN rhaglen r ON c.id_cyfarwyddwr = r.id_cyfarwyddwr GROUP BY c.id_cyfarwyddwr, c.enw ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.enw, c.oedran FROM cyfarwyddwr c JOIN rhaglen r ON c.id_cyfarwyddwr = r.id_cyfarwyddwr GROUP BY c.id_cyfarwyddwr, c.enw, c.oedran ORDER BY COUNT(*) DESC LIMIT 1
SELECT teitl FROM rhaglen ORDER BY blwyddyn_dechrau DESC LIMIT 1
SELECT s.enw, s.rhyngrwyd FROM sianel s JOIN rhaglen r ON s.id_sianel = r.id_sianel GROUP BY s.id_sianel, s.enw, s.rhyngrwyd HAVING COUNT(*) > 1
SELECT s.enw, COUNT(r.id_rhaglen) AS nifer_rhaglenni FROM sianel s LEFT JOIN rhaglen r ON s.id_sianel = r.id_sianel GROUP BY s.id_sianel, s.enw
SELECT COUNT(*) FROM "sianel" WHERE "id_sianel" NOT IN (SELECT "id_sianel" FROM "rhaglen")
SELECT c.enw FROM cyfarwyddwr c JOIN rhaglen r ON c.id_cyfarwyddwr = r.id_cyfarwyddwr WHERE r.teitl = 'Dracula'
SELECT s.enw, s.rhyngrwyd FROM sianel s JOIN gweinyddiaeth_cyfarwyddwr g ON s.id_sianel = g.id_sianel GROUP BY s.id_sianel, s.enw, s.rhyngrwyd ORDER BY COUNT(*) DESC LIMIT 1
SELECT "enw" FROM "cyfarwyddwr" WHERE "oedran" BETWEEN 30 AND 60
SELECT s.enw FROM sianel s WHERE s.id_sianel IN ( SELECT r.id_sianel FROM rhaglen r JOIN cyfarwyddwr c ON r.id_cyfarwyddwr = c.id_cyfarwyddwr WHERE c.oedran < 40 ) AND s.id_sianel IN ( SELECT r.id_sianel FROM rhaglen r JOIN cyfarwyddwr c ON r.id_cyfarwyddwr = c.id_cyfarwyddwr WHERE c.oedran > 60 )
SELECT s.id_sianel, s.enw FROM sianel s WHERE s.id_sianel NOT IN (SELECT gc.id_sianel FROM gweinyddiaeth_cyfarwyddwr gc JOIN cyfarwyddwr c ON gc.id_cyfarwyddwr = c.id_cyfarwyddwr WHERE c.enw = 'Hank Baskett')
SELECT COUNT(*) FROM "radio"
SELECT trosglwyddydd FROM radio ORDER BY erp_kw ASC
SELECT enw_sioe_deledu, dyddiad_darlledu_gwreiddiol FROM sioe_deledu
SELECT enw_gorsaf FROM sianel_dinas WHERE cysylltiad != 'ABC'
SELECT trosglwyddydd FROM radio WHERE CAST(erp_kw AS REAL) > 150 OR CAST(erp_kw AS REAL) < 30
SELECT trosglwyddydd FROM radio ORDER BY CAST(erp_kw AS REAL) DESC LIMIT 1
SELECT AVG(CAST(erp_kw AS REAL)) FROM radio
SELECT cysylltiad, COUNT(*) AS nifer FROM sianel_dinas GROUP BY cysylltiad
SELECT "cysylltiad" FROM "sianel_dinas" GROUP BY "cysylltiad" ORDER BY COUNT(*) DESC LIMIT 1
SELECT cysylltiad FROM sianel_dinas GROUP BY cysylltiad HAVING COUNT(*) > 3
SELECT "dinas", "enw_gorsaf" FROM "sianel_dinas" ORDER BY "enw_gorsaf" ASC
SELECT radio.trosglwyddydd, sianel_dinas.dinas FROM radio JOIN radio_sianel_dinas ON radio.id_radio = radio_sianel_dinas.id_radio JOIN sianel_dinas ON radio_sianel_dinas.id_sianel_dinas = sianel_dinas.id
SELECT r.trosglwyddydd, sd.enw_gorsaf FROM radio r JOIN radio_sianel_dinas rsd ON r.id_radio = rsd.id_radio JOIN sianel_dinas sd ON rsd.id_sianel_dinas = sd.id ORDER BY r.erp_kw DESC
SELECT r.trosglwyddydd, COUNT(rsd.id_sianel_dinas) AS nifer_sianeli_dinas FROM radio r JOIN radio_sianel_dinas rsd ON r.id_radio = rsd.id_radio GROUP BY r.trosglwyddydd
SELECT DISTINCT r.trosglwyddydd FROM radio r WHERE r.id_radio NOT IN ( SELECT rsd.id_radio FROM radio_sianel_dinas rsd )
SELECT model FROM cerbyd WHERE pwer > 6000 ORDER BY cyflymder_brig DESC LIMIT 1
SELECT model FROM cerbyd WHERE pwer > 6000 ORDER BY cyflymder_brig DESC LIMIT 1
SELECT enw FROM gyrrwr WHERE dinasyddiaeth = 'Yr Unol Daleithiau'
SELECT enw FROM gyrrwr WHERE dinasyddiaeth = 'United States'
SELECT id_gyrrwr, COUNT(id_cerbyd) AS nifer_cerbydau FROM gyrrwr_cerbyd GROUP BY id_gyrrwr ORDER BY nifer_cerbydau DESC LIMIT 1
SELECT id_gyrrwr, COUNT(id_cerbyd) AS nifer_cerbydau FROM gyrrwr_cerbyd GROUP BY id_gyrrwr ORDER BY nifer_cerbydau DESC LIMIT 1
SELECT MAX(pwer), AVG(pwer) FROM cerbyd WHERE adeiladwr = 'Zhuzhou'
SELECT MAX(pwer), AVG(pwer) FROM cerbyd WHERE adeiladwr = 'Zhuzhou'
SELECT id_cerbyd FROM gyrrwr_cerbyd GROUP BY id_cerbyd ORDER BY COUNT(*) ASC LIMIT 1
SELECT id_cerbyd FROM gyrrwr_cerbyd GROUP BY id_cerbyd ORDER BY COUNT(*) ASC LIMIT 1
SELECT cyflymder_brig, pwer FROM cerbyd WHERE blwyddyn_adeiladu = '1996'
SELECT cyflymder_brig, pwer FROM cerbyd WHERE blwyddyn_adeiladu = '1996'
SELECT blwyddyn_adeiladu, model, adeiladwr FROM cerbyd
SELECT blwyddyn_adeiladu, model, adeiladwr FROM cerbyd
SELECT COUNT(DISTINCT gc.id_gyrrwr) FROM gyrrwr_cerbyd gc JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd WHERE c.blwyddyn_adeiladu = '2012'
SELECT COUNT(DISTINCT gc.id_gyrrwr) FROM gyrrwr_cerbyd gc JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd WHERE c.blwyddyn_adeiladu = '2012'
SELECT COUNT(*) FROM "gyrrwr" WHERE "cyfres_rasio" = 'NASCAR'
SELECT COUNT(*) FROM "gyrrwr" WHERE "cyfres_rasio" = 'NASCAR'
SELECT AVG(cyflymder_brig) FROM cerbyd
SELECT AVG(cyflymder_brig) FROM cerbyd
SELECT DISTINCT g.enw FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd WHERE c.pwer > 5000
SELECT g.enw FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd WHERE c.pwer > 5000
SELECT model FROM cerbyd WHERE CAST(cyfanswm_cynhyrchu AS INTEGER) > 100 OR cyflymder_brig > 150
SELECT model FROM cerbyd WHERE CAST(cyfanswm_cynhyrchu AS NUMBER) > 100 OR cyflymder_brig > 150
SELECT model, blwyddyn_adeiladu FROM cerbyd WHERE model LIKE '%DJ%'
SELECT model, blwyddyn_adeiladu FROM cerbyd WHERE model LIKE '%DJ%'
SELECT model FROM cerbyd WHERE id_cerbyd NOT IN (SELECT id_cerbyd FROM gyrrwr_cerbyd)
SELECT model FROM cerbyd WHERE id_cerbyd NOT IN (SELECT id_cerbyd FROM gyrrwr_cerbyd)
SELECT c.id_cerbyd, c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd GROUP BY c.id_cerbyd, c.model HAVING COUNT(*) >= 2 UNION SELECT id_cerbyd, model FROM cerbyd WHERE adeiladwr = 'Ziyang'
SELECT c.id_cerbyd, c.model FROM cerbyd c LEFT JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd GROUP BY c.id_cerbyd, c.model HAVING COUNT(gc.id_gyrrwr) = 2 UNION SELECT id_cerbyd, model FROM cerbyd WHERE adeiladwr = 'Ziyang'
SELECT c.id_cerbyd, c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr GROUP BY c.id_cerbyd, c.model HAVING COUNT(*) > 2 OR MAX(CASE WHEN g.enw = 'Jeff Gordon' THEN 1 ELSE 0 END) = 1
SELECT T1.id_cerbyd, T1.model FROM cerbyd T1 JOIN gyrrwr_cerbyd T2 ON T1.id_cerbyd = T2.id_cerbyd GROUP BY T1.id_cerbyd, T1.model HAVING COUNT(*) > 2 UNION SELECT T1.id_cerbyd, T1.model FROM cerbyd T1 JOIN gyrrwr_cerbyd T2 ON T1.id_cerbyd = T2.id_cerbyd JOIN gyrrwr T3 ON T2.id_gyrrwr = T3.id_gyrrwr WHERE T3.enw = 'Jeff Gordon'
SELECT COUNT(*) FROM cerbyd WHERE cyflymder_brig = (SELECT MAX(cyflymder_brig) FROM cerbyd)
SELECT COUNT(*) FROM cerbyd WHERE cyflymder_brig = (SELECT MAX(cyflymder_brig) FROM cerbyd)
SELECT enw FROM gyrrwr ORDER BY enw ASC
SELECT enw FROM gyrrwr ORDER BY enw ASC
SELECT cyfres_rasio, COUNT(*) FROM gyrrwr GROUP BY cyfres_rasio
SELECT cyfres_rasio, COUNT(*) AS nifer_gyrwyr FROM gyrrwr GROUP BY cyfres_rasio
SELECT g.enw, g.dinasyddiaeth FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd WHERE c.model = 'DJ1'
SELECT g.enw, g.dinasyddiaeth FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd WHERE c.model = 'DJ1'
SELECT COUNT(*) FROM "gyrrwr" WHERE "id_gyrrwr" NOT IN (SELECT "id_gyrrwr" FROM "gyrrwr_cerbyd")
SELECT COUNT(*) FROM gyrrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM gyrrwr_cerbyd)
SELECT COUNT(*) FROM "arholiadau"
SELECT COUNT(*) FROM arholiadau
SELECT DISTINCT cod_pwnc FROM arholiadau ORDER BY cod_pwnc ASC
SELECT DISTINCT cod_pwnc FROM arholiadau ORDER BY cod_pwnc ASC
SELECT enw_arholiad, dyddiad_arholiad FROM arholiadau WHERE cod_pwnc != 'Cronfa Ddata'
SELECT dyddiad_arholiad, enw_arholiad FROM arholiadau WHERE cod_pwnc != 'Cronfa Ddata'
SELECT dyddiad_arholiad FROM arholiadau WHERE cod_pwnc LIKE '%data%' ORDER BY dyddiad_arholiad DESC
SELECT dyddiad_arholiad FROM arholiadau WHERE cod_pwnc LIKE '%data%' ORDER BY dyddiad_arholiad DESC
SELECT cod_math_cwestiwn, COUNT(*) AS cyfrif FROM cwestiynau GROUP BY cod_math_cwestiwn
SELECT cod_math_cwestiwn, COUNT(*) AS nifer FROM cwestiynau GROUP BY cod_math_cwestiwn
SELECT DISTINCT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau = 'Arferol'
SELECT DISTINCT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau = 'Arferol'
SELECT COUNT(DISTINCT sylwadau) FROM atebion_myfyriwr
SELECT COUNT(DISTINCT sylwadau) FROM atebion_myfyriwr
SELECT testun_ateb_myfyriwr, COUNT(*) AS cyfrif FROM atebion_myfyriwr GROUP BY testun_ateb_myfyriwr ORDER BY cyfrif DESC
SELECT testun_ateb_myfyriwr, COUNT(*) AS amlder FROM atebion_myfyriwr GROUP BY testun_ateb_myfyriwr ORDER BY amlder DESC
SELECT m.enw_cyntaf, a.dyddiad_ateb FROM myfyrwyr m JOIN atebion_myfyriwr a ON m.id_myfyriwr = a.id_myfyriwr
SELECT m.enw_cyntaf, a.dyddiad_ateb FROM atebion_myfyriwr a JOIN myfyrwyr m ON a.id_myfyriwr = m.id_myfyriwr
SELECT m.cyfeiriad_e_bost, a.dyddiad_ateb FROM myfyrwyr m JOIN atebion_myfyriwr a ON m.id_myfyriwr = a.id_myfyriwr ORDER BY a.dyddiad_ateb DESC
SELECT m.cyfeiriad_e_bost, a.dyddiad_ateb FROM atebion_myfyriwr a JOIN myfyrwyr m ON a.id_myfyriwr = m.id_myfyriwr ORDER BY a.dyddiad_ateb DESC
SELECT asesiad FROM asesiadau_myfyriwr GROUP BY asesiad ORDER BY COUNT(*) ASC LIMIT 1
SELECT asesiad FROM asesiadau_myfyriwr GROUP BY asesiad ORDER BY COUNT(*) ASC LIMIT 1
SELECT m.enw_cyntaf FROM myfyrwyr m JOIN atebion_myfyriwr am ON m.id_myfyriwr = am.id_myfyriwr GROUP BY m.id_myfyriwr, m.enw_cyntaf HAVING COUNT(*) >= 2
SELECT m.enw_cyntaf FROM myfyrwyr m JOIN atebion_myfyriwr am ON m.id_myfyriwr = am.id_myfyriwr GROUP BY m.id_myfyriwr, m.enw_cyntaf HAVING COUNT(*) >= 2
SELECT testun_ateb_dilys FROM atebion_dilys GROUP BY testun_ateb_dilys ORDER BY COUNT(*) DESC LIMIT 1
SELECT testun_ateb_dilys FROM atebion_dilys GROUP BY testun_ateb_dilys ORDER BY COUNT(*) DESC LIMIT 1
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu != 'M'
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu != 'M'
SELECT rhywedd_mfu, COUNT(*) AS nifer_myfyrwyr FROM myfyrwyr GROUP BY rhywedd_mfu
SELECT rhywedd_mfu, COUNT(*) FROM myfyrwyr GROUP BY rhywedd_mfu
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu = 'F' OR rhywedd_mfu = 'M'
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu = 'F' OR rhywedd_mfu = 'M'
SELECT enw_cyntaf FROM myfyrwyr WHERE id_myfyriwr NOT IN (SELECT id_myfyriwr FROM atebion_myfyriwr)
SELECT enw_cyntaf FROM myfyrwyr WHERE id_myfyriwr NOT IN (SELECT id_myfyriwr FROM atebion_myfyriwr)
SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau = 'Arferol' INTERSECT SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau = 'Absennol'
SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau = 'Arferol' INTERSECT SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau = 'Absennol'
SELECT cod_math_cwestiwn FROM cwestiynau GROUP BY cod_math_cwestiwn HAVING COUNT(*) >= 3
SELECT cod_math_cwestiwn FROM cwestiynau GROUP BY cod_math_cwestiwn HAVING COUNT(*) >= 3
SELECT * FROM myfyrwyr
SELECT * FROM myfyrwyr
SELECT COUNT(*) FROM "cyfeiriadau"
SELECT COUNT(*) FROM "cyfeiriadau"
SELECT id_cyfeiriad, manylion_cyfeiriad FROM cyfeiriadau
SELECT id_cyfeiriad, manylion_cyfeiriad FROM cyfeiriadau
SELECT COUNT(*) FROM "cynhyrchion"
SELECT COUNT(*) FROM "cynhyrchion"
SELECT id_cynnyrch, cod_math_cynnyrch, enw_cynnyrch FROM cynhyrchion
SELECT id_cynnyrch, cod_math_cynnyrch, enw_cynnyrch FROM cynhyrchion
SELECT pris_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch = 'Monitor'
SELECT pris_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch = 'Monitor'
SELECT enw_cynnyrch, MIN(pris_cynnyrch) AS pris_lleiaf, AVG(pris_cynnyrch) AS pris_cyfartalog, MAX(pris_cynnyrch) AS pris_mwyaf FROM cynhyrchion GROUP BY enw_cynnyrch
SELECT MIN(pris_cynnyrch), AVG(pris_cynnyrch), MAX(pris_cynnyrch) FROM cynhyrchion
SELECT AVG(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch = 'Dillad'
SELECT AVG(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch = 'Dillad'
SELECT COUNT(*) FROM "cynhyrchion" WHERE "cod_math_cynnyrch" = 'Caledwedd'
SELECT COUNT(*) FROM "cynhyrchion" WHERE "cod_math_cynnyrch" = 'Caledwedd'
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion)
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion)
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' AND pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd')
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' AND pris_cynnyrch > ( SELECT AVG(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' )
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Dillad' ORDER BY pris_cynnyrch DESC LIMIT 1
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Dillad' ORDER BY pris_cynnyrch DESC LIMIT 1
SELECT id_cynnyrch, enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' ORDER BY pris_cynnyrch ASC LIMIT 1
SELECT id_cynnyrch, enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' ORDER BY pris_cynnyrch ASC LIMIT 1
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch DESC
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch DESC
SELECT * FROM "cynhyrchion" WHERE "cod_math_cynnyrch" = 'Caledwedd' ORDER BY "pris_cynnyrch" ASC
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' ORDER BY pris_cynnyrch ASC
SELECT cod_math_cynnyrch, COUNT(*) AS nifer_cynhyrchion FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT cod_math_cynnyrch, COUNT(*) AS nifer FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT cod_math_cynnyrch, AVG(pris_cynnyrch) AS pris_cyfartalog FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT cod_math_cynnyrch, AVG(pris_cynnyrch) AS pris_cyfartalog FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch HAVING COUNT(*) >= 2
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch HAVING COUNT(*) >= 2
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(*) FROM "cwsmeriaid"
SELECT COUNT(*) FROM "cwsmeriaid"
SELECT id_cwsmer, enw_cwsmer FROM cwsmeriaid
SELECT id_cwsmer, enw_cwsmer FROM cwsmeriaid
SELECT cyfeiriad_cwsmer, ffon_cwsmer, e_bost_cwsmer FROM cwsmeriaid WHERE enw_cwsmer LIKE '%Jeromy%'
SELECT cyfeiriad_cwsmer, ffon_cwsmer, e_bost_cwsmer FROM cwsmeriaid WHERE enw_cwsmer LIKE '%Jeromy%'
SELECT cod_dull_talu, COUNT(*) AS nifer_cwsmeriaid FROM cwsmeriaid GROUP BY cod_dull_talu
SELECT cod_dull_talu, COUNT(*) AS nifer_cwsmeriaid FROM cwsmeriaid GROUP BY cod_dull_talu
SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY COUNT(*) DESC LIMIT 1
SELECT enw_cwsmer FROM cwsmeriaid WHERE cod_dull_talu = (SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY COUNT(*) ASC LIMIT 1)
SELECT enw_cwsmer FROM cwsmeriaid WHERE cod_dull_talu = (SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY COUNT(*) ASC LIMIT 1)
SELECT cod_dull_talu, rhif_cwsmer FROM cwsmeriaid WHERE enw_cwsmer LIKE '%Jeromy%'
SELECT cod_dull_talu, rhif_cwsmer FROM cwsmeriaid WHERE enw_cwsmer LIKE '%Jeromy%'
SELECT DISTINCT "cod_dull_talu" FROM "cwsmeriaid"
SELECT DISTINCT "cod_dull_talu" FROM "cwsmeriaid"
SELECT id_cynnyrch, cod_math_cynnyrch FROM cynhyrchion ORDER BY enw_cynnyrch
SELECT id_cynnyrch, cod_math_cynnyrch FROM cynhyrchion ORDER BY enw_cynnyrch ASC
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY COUNT(*) ASC LIMIT 1
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY COUNT(*) ASC LIMIT 1
SELECT COUNT(*) FROM "archebion_cwsmeriaid"
SELECT COUNT(*) FROM "archebion_cwsmeriaid"
SELECT ac.id_archeb, ac.dyddiad_archeb, ac.cod_statws_archeb FROM archebion_cwsmeriaid ac JOIN cwsmeriaid c ON ac.id_cwsmer = c.id_cwsmer WHERE c.enw_cwsmer = 'Jeromy'
SELECT ac.id_archeb, ac.dyddiad_archeb, ac.cod_statws_archeb FROM archebion_cwsmeriaid ac JOIN cwsmeriaid c ON ac.id_cwsmer = c.id_cwsmer WHERE c.enw_cwsmer LIKE '%Jeromy%'
SELECT c.enw_cwsmer, c.id_cwsmer, COUNT(a.id_archeb) AS nifer_archebion FROM cwsmeriaid c LEFT JOIN archebion_cwsmeriaid a ON c.id_cwsmer = a.id_cwsmer GROUP BY c.id_cwsmer, c.enw_cwsmer
SELECT c.enw_cwsmer, c.id_cwsmer, COUNT(a.id_archeb) AS nifer_archebion FROM cwsmeriaid c LEFT JOIN archebion_cwsmeriaid a ON c.id_cwsmer = a.id_cwsmer GROUP BY c.id_cwsmer, c.enw_cwsmer
SELECT c.id_cwsmer, c.enw_cwsmer, c.ffon_cwsmer, c.e_bost_cwsmer FROM cwsmeriaid c JOIN archebion_cwsmeriaid a ON c.id_cwsmer = a.id_cwsmer GROUP BY c.id_cwsmer, c.enw_cwsmer, c.ffon_cwsmer, c.e_bost_cwsmer ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.id_cwsmer, c.enw_cwsmer, c.ffon_cwsmer, c.e_bost_cwsmer FROM cwsmeriaid c JOIN archebion_cwsmeriaid a ON c.id_cwsmer = a.id_cwsmer GROUP BY c.id_cwsmer, c.enw_cwsmer, c.ffon_cwsmer, c.e_bost_cwsmer ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_statws_archeb, COUNT(*) AS nifer_archebion FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb
SELECT cod_statws_archeb, COUNT(*) AS nifer_archebion FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb
SELECT cod_statws_archeb FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_statws_archeb FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(*) FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT DISTINCT id_cwsmer FROM archebion_cwsmeriaid)
SELECT COUNT(*) FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT DISTINCT id_cwsmer FROM archebion_cwsmeriaid)
SELECT enw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT id_cynnyrch FROM eitemau_archeb)
SELECT enw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT id_cynnyrch FROM eitemau_archeb)
SELECT COUNT(*) FROM eitemau_archeb ea JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch WHERE c.enw_cynnyrch = 'Monitor'
SELECT COUNT(*) FROM eitemau_archeb ea JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch WHERE c.enw_cynnyrch = 'Monitor'
SELECT COUNT(DISTINCT ac.id_cwsmer) FROM archebion_cwsmeriaid ac JOIN eitemau_archeb ea ON ac.id_archeb = ea.id_archeb JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch WHERE c.enw_cynnyrch = 'Monitor'
SELECT COUNT(DISTINCT ac.id_cwsmer) FROM archebion_cwsmeriaid ac JOIN eitemau_archeb ea ON ac.id_archeb = ea.id_archeb JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch WHERE c.enw_cynnyrch = 'Monitor'
SELECT COUNT(DISTINCT id_cwsmer) FROM archebion_cwsmeriaid
SELECT COUNT(DISTINCT id_cwsmer) FROM archebion_cwsmeriaid
SELECT id_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion_cwsmeriaid)
SELECT id_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion_cwsmeriaid)
SELECT ac.dyddiad_archeb, ac.id_archeb FROM archebion_cwsmeriaid ac WHERE ac.id_archeb IN ( SELECT id_archeb FROM eitemau_archeb WHERE CAST(maint_archeb AS NUMBER) > 6 ) OR ac.id_archeb IN ( SELECT id_archeb FROM eitemau_archeb GROUP BY id_archeb HAVING COUNT(id_cynnyrch) > 3 )
SELECT T1.id_archeb, T1.dyddiad_archeb FROM archebion_cwsmeriaid T1 JOIN eitemau_archeb T2 ON T1.id_archeb = T2.id_archeb GROUP BY T1.id_archeb, T1.dyddiad_archeb HAVING SUM(CAST(T2.maint_archeb AS NUMBER)) > 6 OR COUNT(DISTINCT T2.id_cynnyrch) > 3
SELECT COUNT(*) FROM adeilad
SELECT COUNT(*) FROM adeilad
SELECT enw FROM adeilad ORDER BY nifer_lloriau ASC
SELECT enw FROM adeilad ORDER BY nifer_lloriau ASC
SELECT cyfeiriad FROM adeilad ORDER BY blwyddyn_cwblhau DESC
SELECT cyfeiriad FROM adeilad ORDER BY blwyddyn_cwblhau DESC
SELECT MAX(nifer_lloriau) FROM adeilad WHERE blwyddyn_cwblhau != 1980
SELECT MAX(nifer_lloriau) FROM adeilad WHERE blwyddyn_cwblhau != 1980
SELECT AVG(poblogaeth) FROM rhanbarth
SELECT AVG(poblogaeth) FROM rhanbarth
SELECT enw FROM rhanbarth ORDER BY enw ASC
SELECT enw FROM rhanbarth ORDER BY enw ASC
SELECT prifddinas FROM rhanbarth WHERE arwynebedd > 10000
SELECT prifddinas FROM rhanbarth WHERE arwynebedd > 10000
SELECT prifddinas FROM rhanbarth ORDER BY poblogaeth DESC LIMIT 1
SELECT prifddinas FROM rhanbarth ORDER BY poblogaeth DESC LIMIT 1
SELECT enw FROM rhanbarth ORDER BY arwynebedd DESC LIMIT 5
SELECT enw FROM rhanbarth ORDER BY arwynebedd DESC LIMIT 5
SELECT a.enw, r.enw FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth
SELECT a.enw, r.enw FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth
SELECT r.enw FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth GROUP BY r.id_rhanbarth, r.enw HAVING COUNT(a.id_adeilad) > 1
SELECT r.enw FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth GROUP BY r.id_rhanbarth, r.enw HAVING COUNT(a.id_adeilad) > 1
SELECT r.prifddinas FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth GROUP BY r.id_rhanbarth, r.prifddinas ORDER BY COUNT(*) DESC LIMIT 1
SELECT r.prifddinas FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth GROUP BY r.id_rhanbarth, r.prifddinas ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.cyfeiriad, r.prifddinas FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth
SELECT a.cyfeiriad, r.enw FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth
SELECT a.enw, a.nifer_lloriau FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth WHERE r.enw = 'Abruzzo'
SELECT T1.enw, T1.nifer_lloriau FROM adeilad T1 JOIN rhanbarth T2 ON T1.id_rhanbarth = T2.id_rhanbarth WHERE T2.enw = "Abruzzo"
SELECT blwyddyn_cwblhau, COUNT(*) AS nifer_adeiladau FROM adeilad GROUP BY blwyddyn_cwblhau
SELECT blwyddyn_cwblhau, COUNT(*) AS nifer_adeiladau FROM adeilad GROUP BY blwyddyn_cwblhau
SELECT blwyddyn_cwblhau FROM adeilad GROUP BY blwyddyn_cwblhau ORDER BY COUNT(*) DESC LIMIT 1
SELECT blwyddyn_cwblhau FROM adeilad GROUP BY blwyddyn_cwblhau ORDER BY COUNT(*) DESC LIMIT 1
SELECT r.enw FROM rhanbarth r WHERE r.id_rhanbarth NOT IN (SELECT DISTINCT a.id_rhanbarth FROM adeilad a WHERE a.id_rhanbarth IS NOT NULL)
SELECT enw FROM rhanbarth WHERE id_rhanbarth NOT IN (SELECT id_rhanbarth FROM adeilad)
SELECT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau > 20 INTERSECT SELECT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau < 15
SELECT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau > 20 INTERSECT SELECT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau < 15
SELECT DISTINCT cyfeiriad FROM adeilad
SELECT DISTINCT cyfeiriad FROM adeilad
SELECT blwyddyn_cwblhau FROM adeilad ORDER BY nifer_lloriau DESC
SELECT blwyddyn_cwblhau FROM adeilad ORDER BY nifer_lloriau DESC
SELECT manylion_sianel FROM sianeli ORDER BY manylion_sianel ASC
SELECT manylion_sianel FROM sianeli ORDER BY manylion_sianel ASC
SELECT COUNT(*) FROM "gwasanaethau"
SELECT COUNT(*) FROM "gwasanaethau"
SELECT cod_math_haen_ddadansoddol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_math_haen_ddadansoddol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT g.id_gwasanaeth, g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau cag ON g.id_gwasanaeth = cag.id_gwasanaeth JOIN cwsmeriaid c ON cag.id_cwsmer = c.id_cwsmer WHERE c.manylion_cwsmer = 'Hardy Kutch'
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau cag ON g.id_gwasanaeth = cag.id_gwasanaeth JOIN cwsmeriaid c ON c.id_cwsmer = cag.id_cwsmer WHERE c.manylion_cwsmer = 'Hardy Kutch'
SELECT g.manylion_gwasanaeth FROM gwasanaethau g JOIN rhyngweithiadau_cwsmer r ON g.id_gwasanaeth = r.id_gwasanaeth GROUP BY g.id_gwasanaeth, g.manylion_gwasanaeth HAVING COUNT(*) > 3
SELECT g.manylion_gwasanaeth FROM gwasanaethau g JOIN rhyngweithiadau_cwsmer r ON g.id_gwasanaeth = r.id_gwasanaeth GROUP BY g.id_gwasanaeth, g.manylion_gwasanaeth HAVING COUNT(*) > 3
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau cag ON c.id_cwsmer = cag.id_cwsmer GROUP BY c.id_cwsmer, c.manylion_cwsmer ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau cag ON c.id_cwsmer = cag.id_cwsmer GROUP BY c.id_cwsmer, c.manylion_cwsmer ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau cag ON c.id_cwsmer = cag.id_cwsmer GROUP BY c.id_cwsmer, c.manylion_cwsmer ORDER BY COUNT(DISTINCT cag.id_gwasanaeth) DESC LIMIT 1
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau cag ON c.id_cwsmer = cag.id_cwsmer GROUP BY c.id_cwsmer, c.manylion_cwsmer ORDER BY COUNT(DISTINCT cag.id_gwasanaeth) DESC LIMIT 1
SELECT manylion_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM cwsmeriaid_a_gwasanaethau)
SELECT manylion_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM cwsmeriaid_a_gwasanaethau)
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau cag ON c.id_cwsmer = cag.id_cwsmer WHERE cag.id_gwasanaeth = ( SELECT id_gwasanaeth FROM cwsmeriaid_a_gwasanaethau GROUP BY id_gwasanaeth ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT DISTINCT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau cag ON c.id_cwsmer = cag.id_cwsmer WHERE cag.id_gwasanaeth = ( SELECT id_gwasanaeth FROM cwsmeriaid_a_gwasanaethau GROUP BY id_gwasanaeth ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT COUNT(DISTINCT manylion_cwsmeriaid_a_gwasanaethau) FROM cwsmeriaid_a_gwasanaethau
SELECT COUNT(manylion_cwsmeriaid_a_gwasanaethau) FROM cwsmeriaid_a_gwasanaethau
SELECT * FROM cwsmeriaid WHERE manylion_cwsmer LIKE '%Kutch%'
SELECT manylion_cwsmer FROM cwsmeriaid WHERE manylion_cwsmer LIKE '%Kutch%'
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g WHERE g.id_gwasanaeth IN ( SELECT cag.id_gwasanaeth FROM cwsmeriaid_a_gwasanaethau cag JOIN cwsmeriaid c ON cag.id_cwsmer = c.id_cwsmer WHERE c.manylion_cwsmer = 'Hardy Kutch' ) OR g.id_gwasanaeth IN ( SELECT rc.id_gwasanaeth FROM rhyngweithiadau_cwsmer rc WHERE rc.cod_statws = 'da' )
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g LEFT JOIN cwsmeriaid_a_gwasanaethau cag ON g.id_gwasanaeth = cag.id_gwasanaeth LEFT JOIN cwsmeriaid c ON cag.id_cwsmer = c.id_cwsmer LEFT JOIN rhyngweithiadau_cwsmer rc ON g.id_gwasanaeth = rc.id_gwasanaeth WHERE c.manylion_cwsmer = 'Hardy Kutch' OR rc.cod_statws = 'da'
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau cag ON g.id_gwasanaeth = cag.id_gwasanaeth JOIN cwsmeriaid c ON cag.id_cwsmer = c.id_cwsmer JOIN rhyngweithiadau_cwsmer rc ON rc.id_cwsmer = c.id_cwsmer AND rc.id_gwasanaeth = g.id_gwasanaeth WHERE c.manylion_cwsmer = 'Hardy Kutch' AND rc.cod_statws = 'gwael'
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau cag ON g.id_gwasanaeth = cag.id_gwasanaeth JOIN cwsmeriaid c ON cag.id_cwsmer = c.id_cwsmer JOIN rhyngweithiadau_cwsmer rc ON rc.id_cwsmer = c.id_cwsmer AND rc.id_gwasanaeth = g.id_gwasanaeth WHERE c.manylion_cwsmer = 'Hardy Kutch' AND rc.cod_statws = 'gwael'
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN rhyngweithiadau_cwsmer r ON g.id_gwasanaeth = r.id_gwasanaeth JOIN sianeli s ON r.id_sianel = s.id_sianel WHERE s.manylion_sianel = '15 ij'
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN rhyngweithiadau_cwsmer r ON g.id_gwasanaeth = r.id_gwasanaeth JOIN sianeli s ON r.id_sianel = s.id_sianel WHERE s.manylion_sianel = '15 ij'
SELECT DISTINCT c.id_cwsmer, c.manylion_cwsmer FROM cwsmeriaid c JOIN rhyngweithiadau_cwsmer r ON c.id_cwsmer = r.id_cwsmer WHERE r.cod_statws = 'Sownd' AND r.manylion_gwasanaethau_a_sianeli = 'gwael'
SELECT DISTINCT c.manylion_cwsmer FROM cwsmeriaid c JOIN rhyngweithiadau_cwsmer r ON c.id_cwsmer = r.id_cwsmer WHERE r.cod_statws = 'Sownd' AND r.manylion_gwasanaethau_a_sianeli = 'gwael'
SELECT COUNT(*) FROM platfform_integreiddio pi JOIN rhyngweithiadau_cwsmer rc ON pi.id_rhyngweithiad_cwsmer = rc.id_rhyngweithiad_cwsmer WHERE rc.cod_statws = 'Llwyddiannus'
SELECT COUNT(*) FROM "platfform_integreiddio" WHERE "manylion_platfform_integreiddio" LIKE '%Llwyddiant%'
SELECT DISTINCT c.manylion_cwsmer FROM cwsmeriaid c JOIN rhyngweithiadau_cwsmer rc ON c.id_cwsmer = rc.id_cwsmer JOIN platfform_integreiddio pi ON rc.id_rhyngweithiad_cwsmer = pi.id_rhyngweithiad_cwsmer WHERE rc.cod_statws = 'Aflwyddiannus'
SELECT DISTINCT c.manylion_cwsmer FROM cwsmeriaid c JOIN rhyngweithiadau_cwsmer rc ON c.id_cwsmer = rc.id_cwsmer JOIN platfform_integreiddio pi ON rc.id_rhyngweithiad_cwsmer = pi.id_rhyngweithiad_cwsmer WHERE pi.manylion_platfform_integreiddio = 'Methu'
SELECT g.id_gwasanaeth, g.manylion_gwasanaeth FROM gwasanaethau g WHERE g.id_gwasanaeth NOT IN ( SELECT DISTINCT id_gwasanaeth FROM cwsmeriaid_a_gwasanaethau WHERE id_gwasanaeth IS NOT NULL )
SELECT manylion_gwasanaeth FROM gwasanaethau WHERE id_gwasanaeth NOT IN (SELECT id_gwasanaeth FROM cwsmeriaid_a_gwasanaethau)
SELECT cod_math_haen_ddadansoddol, COUNT(*) AS cyfrif_defnydd FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol
SELECT cod_math_haen_ddadansoddol, COUNT(*) AS sawl_gwaith FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol
SELECT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau cag ON g.id_gwasanaeth = cag.id_gwasanaeth WHERE cag.manylion_cwsmeriaid_a_gwasanaethau = 'anfodlon'
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau cag ON g.id_gwasanaeth = cag.id_gwasanaeth WHERE cag.manylion_cwsmeriaid_a_gwasanaethau = 'anfodlon'
SELECT COUNT(*) FROM "cerbydau"
SELECT COUNT(*) FROM "cerbydau"
SELECT enw FROM cerbydau ORDER BY blwyddyn_model DESC
SELECT enw FROM cerbydau ORDER BY blwyddyn_model DESC
SELECT DISTINCT math_o_system_yriant FROM cerbydau
SELECT DISTINCT math_o_system_yriant FROM cerbydau
SELECT enw, math_o_system_yriant, cost_flynyddol_tanwydd FROM cerbydau WHERE blwyddyn_model IN (2013, 2014)
SELECT enw, math_o_system_yriant, cost_flynyddol_tanwydd FROM cerbydau WHERE blwyddyn_model IN (2013, 2014)
SELECT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model = 2014 INTERSECT SELECT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model = 2013
SELECT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model = 2013 INTERSECT SELECT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model = 2014
SELECT math_o_system_yriant, COUNT(*) AS nifer FROM cerbydau GROUP BY math_o_system_yriant
SELECT math_o_system_yriant, COUNT(*) AS nifer FROM cerbydau GROUP BY math_o_system_yriant
SELECT math_o_system_yriant FROM cerbydau GROUP BY math_o_system_yriant ORDER BY COUNT(*) DESC LIMIT 1
SELECT math_o_system_yriant FROM cerbydau GROUP BY math_o_system_yriant ORDER BY COUNT(*) DESC LIMIT 1
SELECT MIN(cost_flynyddol_tanwydd), MAX(cost_flynyddol_tanwydd), AVG(cost_flynyddol_tanwydd) FROM cerbydau
SELECT MIN(cost_flynyddol_tanwydd), MAX(cost_flynyddol_tanwydd), AVG(cost_flynyddol_tanwydd) FROM cerbydau
SELECT enw, blwyddyn_model FROM cerbydau WHERE cyfradd_economi_tanwydd_dinas <= cyfradd_economi_tanwydd_priffordd
SELECT enw, blwyddyn_model FROM cerbydau WHERE cyfradd_economi_tanwydd_dinas <= cyfradd_economi_tanwydd_priffordd
SELECT math_o_system_yriant, AVG(cost_flynyddol_tanwydd) AS cyfartaledd_cost_flynyddol_tanwydd FROM cerbydau GROUP BY math_o_system_yriant HAVING COUNT(*) >= 2
SELECT math_o_system_yriant, AVG(cost_flynyddol_tanwydd) AS cost_flynyddol_tanwydd_cyfartalog FROM cerbydau GROUP BY math_o_system_yriant HAVING COUNT(*) >= 2
SELECT enw, oedran, credyd_aelodaeth FROM cwsmeriaid
SELECT enw, oedran, credyd_aelodaeth FROM cwsmeriaid
SELECT enw, oedran FROM cwsmeriaid ORDER BY credyd_aelodaeth DESC LIMIT 1
SELECT enw, oedran FROM cwsmeriaid ORDER BY credyd_aelodaeth DESC LIMIT 1
SELECT AVG(oedran) FROM cwsmeriaid WHERE credyd_aelodaeth > (SELECT AVG(credyd_aelodaeth) FROM cwsmeriaid)
SELECT AVG(oedran) FROM cwsmeriaid WHERE credyd_aelodaeth > (SELECT AVG(credyd_aelodaeth) FROM cwsmeriaid)
SELECT * FROM "gostyngiad"
SELECT * FROM "gostyngiad"
SELECT c.enw, SUM(h.cyfanswm_oriau) AS cyfanswm_oriau FROM cerbydau c LEFT JOIN hanes_rhentu h ON c.id = h.id_cerbydau GROUP BY c.id, c.enw
SELECT c.enw, SUM(h.cyfanswm_oriau) AS cyfanswm_oriau FROM cerbydau c LEFT JOIN hanes_rhentu h ON c.id = h.id_cerbydau GROUP BY c.id, c.enw
SELECT enw FROM cerbydau WHERE id NOT IN (SELECT id_cerbydau FROM hanes_rhentu)
SELECT enw FROM cerbydau WHERE id NOT IN (SELECT id_cerbydau FROM hanes_rhentu)
SELECT c.enw FROM cwsmeriaid c JOIN hanes_rhentu h ON c.id = h.id_cwsmer GROUP BY c.id, c.enw HAVING COUNT(*) >= 2
SELECT c.enw FROM cwsmeriaid c JOIN hanes_rhentu h ON c.id = h.id_cwsmer GROUP BY c.id, c.enw HAVING COUNT(*) >= 2
SELECT c.enw, c.blwyddyn_model FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau GROUP BY c.id, c.enw, c.blwyddyn_model ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.enw, c.blwyddyn_model FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau GROUP BY c.id, c.enw, c.blwyddyn_model ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.enw, SUM(h.cyfanswm_oriau) AS cyfanswm_oriau_rhentu FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau GROUP BY c.enw ORDER BY cyfanswm_oriau_rhentu DESC
SELECT c.enw, SUM(h.cyfanswm_oriau) AS cyfanswm_oriau_rhentu FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau GROUP BY c.id, c.enw ORDER BY cyfanswm_oriau_rhentu DESC
SELECT g.enw FROM gostyngiad g JOIN hanes_rhentu h ON g.id = h.id_gostyngiad GROUP BY g.id, g.enw ORDER BY COUNT(*) DESC LIMIT 1
SELECT g.enw FROM gostyngiad g JOIN hanes_rhentu h ON g.id = h.id_gostyngiad GROUP BY g.id, g.enw ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.enw, c.math_o_system_yriant FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau WHERE h.cyfanswm_oriau > 30
SELECT c.enw, c.math_o_system_yriant FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau GROUP BY c.id, c.enw, c.math_o_system_yriant HAVING SUM(h.cyfanswm_oriau) > 30
SELECT math_o_system_yriant, AVG(cyfradd_economi_tanwydd_dinas) AS cyfartaledd_dinas, AVG(cyfradd_economi_tanwydd_priffordd) AS cyfartaledd_priffordd FROM cerbydau GROUP BY math_o_system_yriant
SELECT math_o_system_yriant, AVG(cyfradd_economi_tanwydd_dinas) AS cyfartaledd_dinas, AVG(cyfradd_economi_tanwydd_priffordd) AS cyfartaledd_priffordd FROM cerbydau GROUP BY math_o_system_yriant
SELECT AVG(swm_benthyciad) FROM benthyciadau_myfyriwr
SELECT AVG(swm_benthyciad) FROM benthyciadau_myfyriwr
SELECT m.data_bywgraffyddol, m.id_myfyriwr FROM myfyrwyr m WHERE m.id_myfyriwr IN ( SELECT id_myfyriwr FROM dosbarthiadau GROUP BY id_myfyriwr HAVING COUNT(*) >= 2 ) OR m.id_myfyriwr IN ( SELECT id_myfyriwr FROM cadwn_ol GROUP BY id_myfyriwr HAVING COUNT(*) < 2 )
SELECT m.id_myfyriwr, m.data_bywgraffyddol FROM myfyrwyr m WHERE m.id_myfyriwr IN ( SELECT id_myfyriwr FROM dosbarthiadau GROUP BY id_myfyriwr HAVING COUNT(*) >= 2 ) OR m.id_myfyriwr IN ( SELECT id_myfyriwr FROM cadwn_ol GROUP BY id_myfyriwr HAVING COUNT(*) < 2 )
SELECT DISTINCT a.manylion_athro FROM athrawon a WHERE a.id_athro IN ( SELECT d.id_athro FROM dosbarthiadau d WHERE d.manylion_dosbarth LIKE '%data%' ) AND a.id_athro NOT IN ( SELECT d.id_athro FROM dosbarthiadau d WHERE d.manylion_dosbarth LIKE 'rhwyd%' )
SELECT DISTINCT a.manylion_athro FROM athrawon a JOIN dosbarthiadau d ON a.id_athro = d.id_athro WHERE d.manylion_dosbarth LIKE '%data%' AND a.id_athro NOT IN ( SELECT d2.id_athro FROM dosbarthiadau d2 WHERE d2.manylion_dosbarth LIKE 'rhwyd%' )
SELECT data_bywgraffyddol FROM myfyrwyr WHERE id_myfyriwr NOT IN (SELECT id_myfyriwr FROM cadwn_ol) AND id_myfyriwr NOT IN (SELECT id_myfyriwr FROM benthyciadau_myfyriwr)
SELECT data_bywgraffyddol FROM myfyrwyr WHERE id_myfyriwr NOT IN (SELECT id_myfyriwr FROM cadwn_ol) AND id_myfyriwr NOT IN (SELECT id_myfyriwr FROM benthyciadau_myfyriwr)
SELECT bl.swm_benthyciad, bl.dyddiad_benthyciad FROM benthyciadau_myfyriwr bl WHERE bl.id_myfyriwr IN ( SELECT id_myfyriwr FROM cyflawniadau GROUP BY id_myfyriwr HAVING COUNT(*) >= 2 )
SELECT b.swm_benthyciad, b.dyddiad_benthyciad FROM benthyciadau_myfyriwr b WHERE b.id_myfyriwr IN ( SELECT id_myfyriwr FROM cyflawniadau GROUP BY id_myfyriwr HAVING COUNT(*) >= 2 )
SELECT id_athro, manylion_athro FROM athrawon WHERE id_athro = (SELECT id_athro FROM dosbarthiadau GROUP BY id_athro ORDER BY COUNT(*) DESC LIMIT 1)
SELECT id_athro, manylion_athro FROM athrawon WHERE id_athro = (SELECT id_athro FROM dosbarthiadau GROUP BY id_athro ORDER BY COUNT(*) DESC LIMIT 1)
SELECT DISTINCT mcoc.disgrifiad_math_cadwn_ol FROM math_cadwn_ol_cyfeirio mcoc JOIN cadwn_ol co ON mcoc.cod_math_cadwn_ol = co.cod_math_cadwn_ol
SELECT DISTINCT disgrifiad_math_cadwn_ol FROM math_cadwn_ol_cyfeirio AS T1 JOIN cadwn_ol AS T2 ON T1.cod_math_cadwn_ol = T2.cod_math_cadwn_ol
SELECT m.manylion_myfyriwr, mc.disgrifiad_math_cyfeiriad FROM myfyrwyr m JOIN cyfeiriadau_myfyrwyr cm ON m.id_myfyriwr = cm.id_myfyriwr JOIN mathau_cyfeiriad_cyfeirio mc ON cm.cod_math_cyfeiriad = mc.cod_math_cyfeiriad
SELECT m.manylion_myfyriwr, mc.disgrifiad_math_cyfeiriad FROM myfyrwyr m JOIN cyfeiriadau_myfyrwyr cm ON m.id_myfyriwr = cm.id_myfyriwr JOIN mathau_cyfeiriad_cyfeirio mc ON cm.cod_math_cyfeiriad = mc.cod_math_cyfeiriad
SELECT c.manylion_cyfeiriad, m.data_bywgraffyddol FROM myfyrwyr m JOIN cyfeiriadau_myfyrwyr cm ON m.id_myfyriwr = cm.id_myfyriwr JOIN cyfeiriadau c ON cm.id_cyfeiriad = c.id_cyfeiriad
SELECT c.manylion_cyfeiriad, m.data_bywgraffyddol FROM myfyrwyr m JOIN cyfeiriadau_myfyrwyr cm ON m.id_myfyriwr = cm.id_myfyriwr JOIN cyfeiriadau c ON cm.id_cyfeiriad = c.id_cyfeiriad
SELECT m.data_bywgraffyddol, t.dyddiad_trawsgrifiad FROM myfyrwyr m JOIN trawsgrifiadau t ON m.id_myfyriwr = t.id_myfyriwr
SELECT m.data_bywgraffyddol, t.dyddiad_trawsgrifiad FROM myfyrwyr m JOIN trawsgrifiadau t ON m.id_myfyriwr = t.id_myfyriwr
SELECT manylion_monitro_ymddygiad, COUNT(*) AS nifer_myfyrwyr FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad ORDER BY nifer_myfyrwyr DESC LIMIT 1
SELECT manylion_monitro_ymddygiad, COUNT(*) AS cyfrif FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad ORDER BY cyfrif DESC LIMIT 1
SELECT m.data_bywgraffyddol, m.manylion_myfyriwr FROM myfyrwyr m JOIN monitro_ymddygiad my ON m.id_myfyriwr = my.id_myfyriwr WHERE my.manylion_monitro_ymddygiad IN ( SELECT manylion_monitro_ymddygiad FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad ORDER BY COUNT(*) DESC LIMIT 1 ) AND my.manylion_monitro_ymddygiad IN ( SELECT manylion_monitro_ymddygiad FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad HAVING COUNT(DISTINCT id_myfyriwr) = 3 )
SELECT m.data_bywgraffyddol, m.manylion_myfyriwr FROM myfyrwyr m JOIN monitro_ymddygiad my ON m.id_myfyriwr = my.id_myfyriwr WHERE my.manylion_monitro_ymddygiad = ( SELECT manylion_monitro_ymddygiad FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad ORDER BY COUNT(*) DESC LIMIT 1 ) INTERSECT SELECT m.data_bywgraffyddol, m.manylion_myfyriwr FROM myfyrwyr m JOIN monitro_ymddygiad my ON m.id_myfyriwr = my.id_myfyriwr WHERE my.manylion_monitro_ymddygiad IN ( SELECT manylion_monitro_ymddygiad FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad HAVING COUNT(*) = 3 )
SELECT m.data_bywgraffyddol FROM myfyrwyr m JOIN monitro_ymddygiad my ON m.id_myfyriwr = my.id_myfyriwr GROUP BY m.id_myfyriwr, m.data_bywgraffyddol HAVING COUNT(DISTINCT my.manylion_monitro_ymddygiad) = 1 AND my.manylion_monitro_ymddygiad = ( SELECT manylion_monitro_ymddygiad FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT m.data_bywgraffyddol FROM myfyrwyr m JOIN monitro_ymddygiad my ON m.id_myfyriwr = my.id_myfyriwr WHERE my.manylion_monitro_ymddygiad = ( SELECT manylion_monitro_ymddygiad FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT DISTINCT m.data_bywgraffyddol, d.dyddiad_digwyddiad FROM myfyrwyr m JOIN digwyddiadau_myfyriwr d ON m.id_myfyriwr = d.id_myfyriwr
SELECT m.data_bywgraffyddol, d.dyddiad_digwyddiad FROM myfyrwyr m JOIN digwyddiadau_myfyriwr d ON m.id_myfyriwr = d.id_myfyriwr
SELECT COUNT(dm.id_myfyriwr) AS nifer_myfyrwyr, dm.cod_math_digwyddiad, mdc.disgrifiad_math_digwyddiad FROM digwyddiadau_myfyriwr dm JOIN mathau_digwyddiad_cyfeirio mdc ON dm.cod_math_digwyddiad = mdc.cod_math_digwyddiad GROUP BY dm.cod_math_digwyddiad, mdc.disgrifiad_math_digwyddiad ORDER BY nifer_myfyrwyr DESC LIMIT 1
SELECT dm.cod_math_digwyddiad, mdc.disgrifiad_math_digwyddiad, COUNT(dm.id_myfyriwr) AS nifer_myfyrwyr FROM digwyddiadau_myfyriwr dm JOIN mathau_digwyddiad_cyfeirio mdc ON dm.cod_math_digwyddiad = mdc.cod_math_digwyddiad GROUP BY dm.cod_math_digwyddiad, mdc.disgrifiad_math_digwyddiad ORDER BY nifer_myfyrwyr DESC LIMIT 1
SELECT c.manylion_cyflawniad, m.disgrifiad_math_cyflawniad FROM cyflawniadau c JOIN math_cyflawniad_cyfeirio m ON c.cod_math_cyflawniad = m.cod_math_cyflawniad
SELECT c.manylion_cyflawniad, m.disgrifiad_math_cyflawniad FROM cyflawniadau c JOIN math_cyflawniad_cyfeirio m ON c.cod_math_cyflawniad = m.cod_math_cyflawniad
SELECT COUNT(DISTINCT d.id_athro) FROM dosbarthiadau d WHERE d.id_myfyriwr IN ( SELECT m.id_myfyriwr FROM myfyrwyr m WHERE m.id_myfyriwr NOT IN ( SELECT c.id_myfyriwr FROM cyflawniadau c ) )
SELECT COUNT(DISTINCT d.id_athro) FROM dosbarthiadau d WHERE d.id_myfyriwr NOT IN ( SELECT id_myfyriwr FROM cyflawniadau )
SELECT dyddiad_trawsgrifiad, manylion_trawsgrifiad FROM trawsgrifiadau
SELECT dyddiad_trawsgrifiad, manylion_trawsgrifiad FROM trawsgrifiadau
SELECT cod_math_cyflawniad, manylion_cyflawniad, dyddiad_cyflawniad FROM cyflawniadau
SELECT cod_math_cyflawniad, manylion_cyflawniad, dyddiad_cyflawniad FROM cyflawniadau
SELECT dyddiad_ac_amser_dechrau_cadwn_ol, dyddiad_ac_amser_gorffen_cadwn_ol FROM cadwn_ol
SELECT dyddiad_ac_amser_dechrau_cadwn_ol, dyddiad_ac_amser_gorffen_cadwn_ol FROM cadwn_ol
SELECT data_bywgraffyddol FROM myfyrwyr WHERE manylion_myfyriwr LIKE '%Suite%'
SELECT data_bywgraffyddol FROM myfyrwyr WHERE manylion_myfyriwr LIKE '%Suite%'
SELECT a.manylion_athro, m.manylion_myfyriwr FROM dosbarthiadau d JOIN athrawon a ON d.id_athro = a.id_athro JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr
SELECT a.manylion_athro, m.manylion_myfyriwr FROM dosbarthiadau d JOIN athrawon a ON d.id_athro = a.id_athro JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr
SELECT id_athro, COUNT(*) AS nifer_dosbarthiadau FROM dosbarthiadau GROUP BY id_athro ORDER BY nifer_dosbarthiadau DESC LIMIT 1
SELECT id_athro, COUNT(*) AS nifer_cyrsiau FROM dosbarthiadau GROUP BY id_athro ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT id_myfyriwr, COUNT(*) AS nifer_dosbarthiadau FROM dosbarthiadau GROUP BY id_myfyriwr ORDER BY nifer_dosbarthiadau DESC LIMIT 1
SELECT id_myfyriwr, COUNT(*) AS nifer_cyrsiau FROM dosbarthiadau GROUP BY id_myfyriwr ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT m.id_myfyriwr, m.manylion_myfyriwr FROM myfyrwyr m JOIN dosbarthiadau d ON m.id_myfyriwr = d.id_myfyriwr GROUP BY m.id_myfyriwr, m.manylion_myfyriwr HAVING COUNT(*) = 2
SELECT m.id_myfyriwr, m.manylion_myfyriwr FROM myfyrwyr m JOIN dosbarthiadau d ON m.id_myfyriwr = d.id_myfyriwr GROUP BY m.id_myfyriwr, m.manylion_myfyriwr HAVING COUNT(*) = 2
SELECT t.cod_math_cadwn_ol, t.disgrifiad_math_cadwn_ol FROM math_cadwn_ol_cyfeirio t JOIN cadwn_ol c ON t.cod_math_cadwn_ol = c.cod_math_cadwn_ol GROUP BY t.cod_math_cadwn_ol, t.disgrifiad_math_cadwn_ol ORDER BY COUNT(*) ASC LIMIT 1
SELECT c.cod_math_cadwn_ol, m.disgrifiad_math_cadwn_ol FROM cadwn_ol c JOIN math_cadwn_ol_cyfeirio m ON c.cod_math_cadwn_ol = m.cod_math_cadwn_ol GROUP BY c.cod_math_cadwn_ol, m.disgrifiad_math_cadwn_ol ORDER BY COUNT(*) ASC LIMIT 1
SELECT DISTINCT m.data_bywgraffyddol, m.manylion_myfyriwr FROM myfyrwyr m JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr WHERE b.swm_benthyciad > (SELECT AVG(swm_benthyciad) FROM benthyciadau_myfyriwr)
SELECT m.data_bywgraffyddol, m.manylion_myfyriwr FROM myfyrwyr m JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr WHERE b.swm_benthyciad > (SELECT AVG(swm_benthyciad) FROM benthyciadau_myfyriwr)
SELECT MIN(dyddiad_benthyciad) FROM benthyciadau_myfyriwr
SELECT MIN(dyddiad_benthyciad) FROM benthyciadau_myfyriwr
SELECT m.data_bywgraffyddol FROM myfyrwyr m JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr ORDER BY b.swm_benthyciad ASC LIMIT 1
SELECT m.data_bywgraffyddol FROM myfyrwyr m JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr ORDER BY b.swm_benthyciad ASC LIMIT 1
SELECT t.dyddiad_trawsgrifiad FROM trawsgrifiadau t WHERE t.id_myfyriwr = ( SELECT b.id_myfyriwr FROM benthyciadau_myfyriwr b ORDER BY b.swm_benthyciad DESC LIMIT 1 )
SELECT t.dyddiad_trawsgrifiad FROM trawsgrifiadau t JOIN ( SELECT id_myfyriwr FROM benthyciadau_myfyriwr ORDER BY swm_benthyciad DESC LIMIT 1 ) b ON t.id_myfyriwr = b.id_myfyriwr
SELECT DISTINCT a.manylion_athro FROM athrawon a JOIN dosbarthiadau d ON a.id_athro = d.id_athro WHERE d.id_myfyriwr = ( SELECT id_myfyriwr FROM trawsgrifiadau ORDER BY dyddiad_trawsgrifiad ASC LIMIT 1 )
SELECT DISTINCT a.manylion_athro FROM athrawon a JOIN dosbarthiadau d ON a.id_athro = d.id_athro JOIN trawsgrifiadau t ON d.id_myfyriwr = t.id_myfyriwr WHERE t.id_myfyriwr = ( SELECT id_myfyriwr FROM trawsgrifiadau ORDER BY dyddiad_trawsgrifiad ASC LIMIT 1 )
SELECT id_myfyriwr, SUM(swm_benthyciad) AS cyfanswm_benthyciad FROM benthyciadau_myfyriwr GROUP BY id_myfyriwr
SELECT id_myfyriwr, SUM(swm_benthyciad) FROM benthyciadau_myfyriwr GROUP BY id_myfyriwr
SELECT m.id_myfyriwr, m.data_bywgraffyddol, COUNT(d.id_dosbarth) AS cyfrif_cyrsiau FROM myfyrwyr m LEFT JOIN dosbarthiadau d ON m.id_myfyriwr = d.id_myfyriwr GROUP BY m.id_myfyriwr, m.data_bywgraffyddol
SELECT m.id_myfyriwr, m.data_bywgraffyddol, COUNT(d.id_dosbarth) AS nifer_cyrsiau FROM myfyrwyr m LEFT JOIN dosbarthiadau d ON m.id_myfyriwr = d.id_myfyriwr GROUP BY m.id_myfyriwr, m.data_bywgraffyddol
SELECT COUNT(DISTINCT id_myfyriwr) FROM cadwn_ol
SELECT COUNT(DISTINCT id_myfyriwr) FROM cadwn_ol
SELECT cm.cod_math_cyfeiriad, cm.disgrifiad_math_cyfeiriad FROM cyfeiriadau_myfyrwyr cm2 JOIN mathau_cyfeiriad_cyfeirio cm ON cm2.cod_math_cyfeiriad = cm.cod_math_cyfeiriad GROUP BY cm.cod_math_cyfeiriad, cm.disgrifiad_math_cyfeiriad ORDER BY COUNT(*) DESC LIMIT 1
SELECT cm.cod_math_cyfeiriad, cm.disgrifiad_math_cyfeiriad FROM cyfeiriadau_myfyrwyr cm2 JOIN mathau_cyfeiriad_cyfeirio cm ON cm2.cod_math_cyfeiriad = cm.cod_math_cyfeiriad GROUP BY cm.cod_math_cyfeiriad, cm.disgrifiad_math_cyfeiriad ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT m.data_bywgraffyddol FROM myfyrwyr m JOIN digwyddiadau_myfyriwr dm ON m.id_myfyriwr = dm.id_myfyriwr WHERE m.id_myfyriwr NOT IN (SELECT id_myfyriwr FROM benthyciadau_myfyriwr)
SELECT DISTINCT m.data_bywgraffyddol FROM myfyrwyr m JOIN digwyddiadau_myfyriwr d ON m.id_myfyriwr = d.id_myfyriwr WHERE m.id_myfyriwr NOT IN ( SELECT id_myfyriwr FROM benthyciadau_myfyriwr )
SELECT cm.dyddiad_o, cm.dyddiad_tan FROM cyfeiriadau_myfyrwyr cm WHERE cm.id_myfyriwr IN ( SELECT t.id_myfyriwr FROM trawsgrifiadau t GROUP BY t.id_myfyriwr HAVING COUNT(*) = 2 )
SELECT cm.dyddiad_o, cm.dyddiad_tan FROM cyfeiriadau_myfyrwyr cm WHERE cm.id_myfyriwr IN ( SELECT t.id_myfyriwr FROM trawsgrifiadau t GROUP BY t.id_myfyriwr HAVING COUNT(*) = 2 )
SELECT dyddiad_ac_amser_dechrau_cadwn_ol FROM cadwn_ol
SELECT dyddiad_ac_amser_dechrau_cadwn_ol FROM cadwn_ol
SELECT enw FROM awdur
SELECT enw FROM awdur
SELECT enw, cyfeiriad FROM cleient
SELECT enw, cyfeiriad FROM cleient
SELECT isbn, teitl, pris_gwerthu FROM llyfr
SELECT isbn, teitl, pris_gwerthu FROM llyfr
SELECT COUNT(*) FROM llyfr
SELECT COUNT(*) FROM "llyfr"
SELECT COUNT(*) FROM awdur
SELECT COUNT(*) FROM awdur
SELECT COUNT(*) FROM cleient
SELECT COUNT(*) FROM cleient
SELECT enw, cyfeiriad FROM cleient ORDER BY enw ASC
SELECT enw, cyfeiriad FROM cleient ORDER BY enw ASC
SELECT l.teitl, a.enw FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur
SELECT l.teitl, l.awdur FROM llyfr l
SELECT archebion.id_archeb, cleient.enw FROM archebion JOIN cleient ON archebion.id_cleient = cleient.id_cleient
SELECT archebion.id_archeb, cleient.enw FROM archebion JOIN cleient ON archebion.id_cleient = cleient.id_cleient
SELECT a.enw, COUNT(la.isbn) AS nifer_llyfrau FROM awdur a LEFT JOIN llyfr_awdur la ON a.id_awdur = la.awdur GROUP BY a.id_awdur, a.enw
SELECT a.enw, COUNT(la.isbn) AS nifer_llyfrau FROM awdur a LEFT JOIN llyfr_awdur la ON a.id_awdur = la.awdur GROUP BY a.id_awdur, a.enw
SELECT al.isbn, COUNT(al.id_archeb) AS nifer_archebion FROM archeb_lyfrau al GROUP BY al.isbn
SELECT l.isbn, COUNT(al.isbn) AS nifer_archebion FROM llyfr l LEFT JOIN archeb_lyfrau al ON l.isbn = al.isbn GROUP BY l.isbn
SELECT isbn, SUM(swm) AS cyfanswm_swm FROM archeb_lyfrau GROUP BY isbn
SELECT l.isbn, COALESCE(al.swm, 0) AS cyfanswm_swm FROM llyfr l LEFT JOIN archeb_lyfrau al ON l.isbn = al.isbn
SELECT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn ORDER BY al.swm DESC LIMIT 1
SELECT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn GROUP BY l.isbn, l.teitl ORDER BY SUM(al.swm) DESC LIMIT 1
SELECT l.teitl, l.pris_prynu FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn ORDER BY al.swm DESC LIMIT 1
SELECT l.teitl, l.pris_prynu FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn GROUP BY l.isbn, l.teitl, l.pris_prynu ORDER BY SUM(al.swm) DESC LIMIT 1
SELECT DISTINCT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn
SELECT DISTINCT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn
SELECT DISTINCT c.enw FROM cleient c INNER JOIN archebion a ON c.id_cleient = a.id_cleient
SELECT DISTINCT c.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient
SELECT c.enw, COUNT(a.id_archeb) AS nifer_archebion FROM cleient c LEFT JOIN archebion a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient, c.enw
SELECT c.enw, COUNT(a.id_archeb) AS nifer_archebion FROM cleient c LEFT JOIN archebion a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient, c.enw
SELECT c.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient, c.enw ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient, c.enw ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.enw, SUM(al.swm) AS cyfanswm_llyfrau FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb GROUP BY c.id_cleient, c.enw
SELECT c.enw, COALESCE(SUM(al.swm), 0) AS cyfanswm_llyfrau FROM cleient c LEFT JOIN archebion a ON c.id_cleient = a.id_cleient LEFT JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb GROUP BY c.id_cleient, c.enw
SELECT c.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb GROUP BY c.id_cleient, c.enw ORDER BY SUM(al.swm) DESC LIMIT 1
SELECT c.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb GROUP BY c.id_cleient, c.enw ORDER BY SUM(al.swm) DESC LIMIT 1
SELECT l.teitl FROM llyfr l WHERE l.isbn NOT IN (SELECT al.isbn FROM archeb_lyfrau al)
SELECT l.teitl FROM llyfr l WHERE l.isbn NOT IN (SELECT al.isbn FROM archeb_lyfrau al)
SELECT enw FROM cleient WHERE id_cleient NOT IN (SELECT id_cleient FROM archebion)
SELECT enw FROM cleient WHERE id_cleient NOT IN (SELECT id_cleient FROM archebion)
SELECT MAX(pris_gwerthu), MIN(pris_gwerthu) FROM llyfr
SELECT MAX(pris_gwerthu), MIN(pris_gwerthu) FROM llyfr
SELECT AVG(pris_prynu), AVG(pris_gwerthu) FROM llyfr
SELECT AVG(pris_prynu), AVG(pris_gwerthu) FROM llyfr
SELECT MAX(pris_gwerthu - pris_prynu) FROM llyfr
SELECT MAX(pris_gwerthu - pris_prynu) FROM llyfr
SELECT teitl FROM llyfr WHERE pris_gwerthu > (SELECT AVG(pris_gwerthu) FROM llyfr)
SELECT teitl FROM llyfr WHERE pris_gwerthu > (SELECT AVG(pris_gwerthu) FROM llyfr)
SELECT teitl FROM llyfr WHERE pris_gwerthu = (SELECT MIN(pris_gwerthu) FROM llyfr)
SELECT teitl FROM llyfr WHERE pris_gwerthu = (SELECT MIN(pris_gwerthu) FROM llyfr)
SELECT teitl FROM llyfr WHERE pris_prynu = (SELECT MAX(pris_prynu) FROM llyfr)
SELECT teitl FROM llyfr WHERE pris_prynu = (SELECT MAX(pris_prynu) FROM llyfr)
SELECT AVG(l.pris_gwerthu) FROM llyfr l WHERE l.awdur = 'George Orwell'
SELECT AVG(l.pris_gwerthu) FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE a.enw = 'George Orwell'
SELECT l.teitl, l.pris_gwerthu FROM llyfr l WHERE l.awdur = 'Plato'
SELECT l.pris_gwerthu FROM llyfr l WHERE l.awdur = 'Plato'
SELECT l.teitl FROM llyfr l WHERE l.awdur = 'George Orwell' ORDER BY l.pris_gwerthu ASC LIMIT 1
SELECT l.teitl FROM llyfr l WHERE l.awdur = 'George Orwell' ORDER BY l.pris_gwerthu ASC LIMIT 1
SELECT l.teitl FROM llyfr l WHERE l.awdur = 'Plato' AND l.pris_gwerthu < (SELECT AVG(pris_gwerthu) FROM llyfr)
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE a.enw = 'Plato' AND l.pris_gwerthu < (SELECT AVG(pris_gwerthu) FROM llyfr)
SELECT awdur FROM llyfr WHERE teitl = 'Balchder a Rhagfarn'
SELECT a.enw FROM awdur a JOIN llyfr_awdur la ON a.id_awdur = la.awdur JOIN llyfr l ON la.isbn = l.isbn WHERE l.teitl = 'Balchder a Rhagfarn'
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE a.enw LIKE '%Plato%'
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE a.enw LIKE '%Plato%'
SELECT COUNT(*) FROM archeb_lyfrau al JOIN llyfr l ON al.isbn = l.isbn WHERE l.teitl = 'Balchder a Rhagfarn'
SELECT COUNT(*) FROM archeb_lyfrau al JOIN llyfr l ON al.isbn = l.isbn WHERE l.teitl = 'Balchder a Rhagfarn'
SELECT al1.id_archeb FROM archeb_lyfrau al1 JOIN llyfr l1 ON al1.isbn = l1.isbn JOIN archeb_lyfrau al2 ON al1.id_archeb = al2.id_archeb JOIN llyfr l2 ON al2.isbn = l2.isbn WHERE l1.teitl = 'Balchder a Rhagfarn' AND l2.teitl = 'Y Tywysog Bach'
SELECT al1.id_archeb FROM archeb_lyfrau al1 JOIN llyfr l1 ON al1.isbn = l1.isbn JOIN archeb_lyfrau al2 ON al1.id_archeb = al2.id_archeb JOIN llyfr l2 ON al2.isbn = l2.isbn WHERE l1.teitl = 'Balchder a Rhagfarn' AND l2.teitl = 'Y Tywysog Bach'
SELECT al.isbn FROM archeb_lyfrau al JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE c.enw = 'Peter Doe' INTERSECT SELECT al.isbn FROM archeb_lyfrau al JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE c.enw = 'James Smith'
SELECT al.isbn FROM archeb_lyfrau al JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE c.enw = 'Peter Doe' INTERSECT SELECT al.isbn FROM archeb_lyfrau al JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE c.enw = 'James Smith'
SELECT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE c.enw = 'Peter Doe' EXCEPT SELECT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE c.enw = 'James Smith'
SELECT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE c.enw = 'Peter Doe' EXCEPT SELECT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE c.enw = 'James Smith'
SELECT DISTINCT c.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb JOIN llyfr l ON al.isbn = l.isbn WHERE l.teitl = 'Balchder a Rhagfarn'
SELECT c.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb JOIN llyfr l ON al.isbn = l.isbn WHERE l.teitl = 'Balchder a Rhagfarn'
SELECT COUNT(*) FROM "llyfr"
SELECT teitl FROM llyfr ORDER BY teitl ASC
SELECT teitl FROM llyfr ORDER BY tudalennau DESC
SELECT math, rhyddhau FROM llyfr
SELECT teitl, MAX(penodau) AS nifer_fwyaf, MIN(penodau) AS nifer_leiaf FROM llyfr GROUP BY teitl
SELECT teitl FROM llyfr WHERE math != 'Bardd'
SELECT AVG(sgor) FROM adolygiad
SELECT l.teitl, a.sgor FROM llyfr l JOIN adolygiad a ON l.id_llyfr = a.id_llyfr
SELECT a.sgor FROM adolygiad a JOIN llyfr l ON a.id_llyfr = l.id_llyfr ORDER BY l.penodau DESC LIMIT 1
SELECT a.safle FROM adolygiad a JOIN llyfr l ON a.id_llyfr = l.id_llyfr ORDER BY l.tudalennau ASC LIMIT 1
SELECT l.teitl FROM llyfr l JOIN adolygiad a ON l.id_llyfr = a.id_llyfr ORDER BY a.safle ASC LIMIT 1
SELECT AVG(a.darllenwyr_mewn_miliynau) FROM adolygiad a JOIN llyfr l ON a.id_llyfr = l.id_llyfr WHERE l.math = 'Nofel'
SELECT "math", COUNT(*) AS nifer FROM "llyfr" GROUP BY "math"
SELECT math FROM llyfr GROUP BY math ORDER BY COUNT(*) DESC LIMIT 1
SELECT "math" FROM "llyfr" GROUP BY "math" HAVING COUNT(*) >= 3
SELECT l.teitl FROM llyfr l JOIN adolygiad a ON l.id_llyfr = a.id_llyfr ORDER BY a.sgor ASC
SELECT l.teitl, l.sain FROM llyfr l JOIN adolygiad a ON l.id_llyfr = a.id_llyfr ORDER BY a.darllenwyr_mewn_miliynau DESC
SELECT COUNT(*) FROM "llyfr" WHERE "id_llyfr" NOT IN (SELECT "id_llyfr" FROM "adolygiad")
SELECT math FROM llyfr WHERE penodau > 75 INTERSECT SELECT math FROM llyfr WHERE penodau < 50
SELECT COUNT(DISTINCT math) FROM llyfr
SELECT math, teitl FROM llyfr WHERE id_llyfr NOT IN (SELECT id_llyfr FROM adolygiad)
SELECT COUNT(*) FROM "cwsmer"
SELECT COUNT(*) FROM "cwsmer"
SELECT "enw" FROM "cwsmer" ORDER BY "lefel_aelodaeth" ASC
SELECT "enw" FROM "cwsmer" ORDER BY "lefel_aelodaeth" ASC
SELECT "cenedligrwydd", "credyd_cerdyn" FROM "cwsmer"
SELECT "cenedligrwydd", "credyd_cerdyn" FROM "cwsmer"
SELECT "enw" FROM "cwsmer" WHERE "cenedligrwydd" = 'Lloegr' OR "cenedligrwydd" = 'Awstralia'
SELECT "enw" FROM "cwsmer" WHERE "cenedligrwydd" = 'Lloegr' OR "cenedligrwydd" = 'Awstralia'
SELECT AVG(credyd_cerdyn) FROM cwsmer WHERE lefel_aelodaeth > 1
SELECT AVG(credyd_cerdyn) FROM cwsmer WHERE lefel_aelodaeth > 1
SELECT credyd_cerdyn FROM cwsmer ORDER BY lefel_aelodaeth DESC LIMIT 1
SELECT credyd_cerdyn FROM cwsmer ORDER BY lefel_aelodaeth DESC LIMIT 1
SELECT "cenedligrwydd", COUNT(*) AS nifer FROM "cwsmer" GROUP BY "cenedligrwydd"
SELECT "cenedligrwydd", COUNT(*) AS nifer_cwsmeriaid FROM "cwsmer" GROUP BY "cenedligrwydd"
SELECT "cenedligrwydd" FROM "cwsmer" GROUP BY "cenedligrwydd" ORDER BY COUNT(*) DESC LIMIT 1
SELECT cenedligrwydd FROM cwsmer GROUP BY cenedligrwydd ORDER BY COUNT(*) DESC LIMIT 1
SELECT "cenedligrwydd" FROM "cwsmer" WHERE "credyd_cerdyn" < 50 INTERSECT SELECT "cenedligrwydd" FROM "cwsmer" WHERE "credyd_cerdyn" > 75
SELECT cenedligrwydd FROM cwsmer WHERE credyd_cerdyn > 50 INTERSECT SELECT cenedligrwydd FROM cwsmer WHERE credyd_cerdyn < 75
SELECT cwsmer.enw, archeb_cwsmer.enw_saig FROM cwsmer JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer
SELECT c.enw, a.enw_saig FROM archeb_cwsmer a JOIN cwsmer c ON a.id_cwsmer = c.id_cwsmer
SELECT c.enw, a.enw_saig FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer ORDER BY a.maint DESC
SELECT c.enw, a.enw_saig FROM archeb_cwsmer a JOIN cwsmer c ON a.id_cwsmer = c.id_cwsmer ORDER BY a.maint DESC
SELECT c.enw, SUM(a.maint) AS cyfanswm_maint FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer GROUP BY c.id_cwsmer, c.enw
SELECT c.enw, SUM(a.maint) AS cyfanswm_maint FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer GROUP BY c.id_cwsmer, c.enw
SELECT c."id_cwsmer", c."enw", SUM(a."maint") AS cyfanswm_maint FROM "cwsmer" c JOIN "archeb_cwsmer" a ON c."id_cwsmer" = a."id_cwsmer" GROUP BY c."id_cwsmer", c."enw" HAVING SUM(a."maint") > 1
SELECT c.enw FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer GROUP BY c.id_cwsmer, c.enw HAVING SUM(a.maint) > 1
SELECT DISTINCT "rheolwr" FROM "cangen"
SELECT DISTINCT "rheolwr" FROM "cangen"
SELECT enw FROM cwsmer WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archeb_cwsmer)
SELECT enw FROM cwsmer WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archeb_cwsmer)
SELECT COUNT(*) FROM "aelod"
SELECT "enw" FROM "aelod" ORDER BY "oedran" ASC
SELECT enw, cenedligrwydd FROM aelod
SELECT "enw" FROM "aelod" WHERE "cenedligrwydd" != 'Lloegr'
SELECT "enw" FROM "aelod" WHERE "oedran" IN (19, 20)
SELECT enw FROM aelod WHERE oedran = (SELECT MAX(oedran) FROM aelod)
SELECT cenedligrwydd, COUNT(*) AS nifer FROM aelod GROUP BY cenedligrwydd
SELECT "cenedligrwydd" FROM "aelod" GROUP BY "cenedligrwydd" ORDER BY COUNT(*) DESC LIMIT 1
SELECT cenedligrwydd FROM aelod GROUP BY cenedligrwydd HAVING COUNT(*) >= 2
SELECT T1.enw, T3.enw_clwb FROM aelod T1 JOIN arweinydd_clwb T2 ON T1.id_aelod = T2.id_aelod JOIN clwb T3 ON T2.id_clwb = T3.id_clwb
SELECT c.arweinydd_tim FROM clwb c WHERE c.safle_cyffredinol > 100
SELECT a.enw FROM aelod a JOIN arweinydd_clwb ac ON a.id_aelod = ac.id_aelod WHERE CAST(ac.blwyddyn_ymuno AS INTEGER) < 2018
SELECT c.arweinydd_tim FROM clwb c WHERE c.enw_clwb = 'Houston'
SELECT enw FROM aelod WHERE id_aelod NOT IN (SELECT id_aelod FROM arweinydd_clwb)
SELECT cenedligrwydd FROM aelod WHERE oedran > 22 INTERSECT SELECT cenedligrwydd FROM aelod WHERE oedran < 19
SELECT AVG(a.oedran) FROM aelod a INNER JOIN arweinydd_clwb ac ON a.id_aelod = ac.id_aelod
SELECT enw_clwb FROM clwb WHERE enw_clwb LIKE '%state%'
SELECT enw_is_set_casgliad FROM is_setiau_casgliad
SELECT enw_is_set_casgliad FROM is_setiau_casgliad
SELECT manylion_is_set_casgliad FROM is_setiau_casgliad WHERE enw_is_set_casgliad = 'Prif gasgliad'
SELECT c.disgrifiad_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad JOIN is_setiau_casgliad i ON a.id_is_set_casgliad = i.id_is_set_casgliad WHERE i.enw_is_set_casgliad = 'Prif gasgliad'
SELECT DISTINCT T2.enw_is_set_dogfen FROM aelodau_is_set_dogfen AS T1 JOIN is_setiau_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen
SELECT enw_is_set_dogfen FROM is_setiau_dogfen
SELECT manylion_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT manylion_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen
SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT perchennog FROM gwrthrychau_dogfen WHERE disgrifiad = 'Casgliad Braeden'
SELECT perchennog FROM gwrthrychau_dogfen WHERE disgrifiad = 'Casgliad Braeden'
SELECT g2.perchennog FROM gwrthrychau_dogfen g1 JOIN gwrthrychau_dogfen g2 ON g1.id_gwrthrych_dogfen_rhiant = g2.id_gwrthrych_dogfen WHERE g1.perchennog = 'Marlin'
SELECT gd2.perchennog FROM gwrthrychau_dogfen gd1 JOIN gwrthrychau_dogfen gd2 ON gd1.id_gwrthrych_dogfen_rhiant = gd2.id_gwrthrych_dogfen WHERE gd1.perchennog = 'Marlin'
SELECT DISTINCT gd.disgrifiad FROM gwrthrychau_dogfen gd WHERE gd.id_gwrthrych_dogfen IN ( SELECT DISTINCT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NOT NULL )
SELECT DISTINCT g.disgrifiad FROM gwrthrychau_dogfen g WHERE g.id_gwrthrych_dogfen IN (SELECT DISTINCT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NOT NULL)
SELECT COUNT(*) FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT COUNT(*) FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen NOT IN (SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NOT NULL)
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen NOT IN (SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NOT NULL)
SELECT id_gwrthrych_dogfen_rhiant, COUNT(*) AS nifer FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NOT NULL GROUP BY id_gwrthrych_dogfen_rhiant
SELECT id_gwrthrych_dogfen_rhiant, COUNT(*) AS nifer_plant FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NOT NULL GROUP BY id_gwrthrych_dogfen_rhiant
SELECT enw_casgliad FROM casgliadau
SELECT enw_casgliad FROM casgliadau
SELECT disgrifiad_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau'
SELECT disgrifiad_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau'
SELECT c2.enw_casgliad FROM casgliadau c1 JOIN casgliadau c2 ON c1.id_casgliad_rhiant = c2.id_casgliad WHERE c1.enw_casgliad = 'Braf'
SELECT c2.enw_casgliad FROM casgliadau c1 JOIN casgliadau c2 ON c1.id_casgliad_rhiant = c2.id_casgliad WHERE c1.enw_casgliad = 'Braf'
SELECT enw_casgliad FROM casgliadau WHERE id_casgliad NOT IN (SELECT id_casgliad_rhiant FROM casgliadau WHERE id_casgliad_rhiant IS NOT NULL)
SELECT enw_casgliad FROM casgliadau WHERE id_casgliad NOT IN (SELECT id_casgliad_rhiant FROM casgliadau WHERE id_casgliad_rhiant IS NOT NULL)
SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NOT NULL GROUP BY id_gwrthrych_dogfen_rhiant HAVING COUNT(*) > 1
SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NOT NULL GROUP BY id_gwrthrych_dogfen_rhiant HAVING COUNT(*) > 1
SELECT COUNT(*) FROM casgliadau WHERE id_casgliad_rhiant = (SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau')
SELECT COUNT(*) FROM casgliadau WHERE id_casgliad_rhiant = (SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau')
SELECT a.id_gwrthrych_dogfen_cysylltiedig FROM aelodau_is_set_dogfen a JOIN gwrthrychau_dogfen g ON a.id_gwrthrych_dogfen = g.id_gwrthrych_dogfen WHERE g.perchennog = 'Ransom'
SELECT T1.id_gwrthrych_dogfen_cysylltiedig FROM aelodau_is_set_dogfen AS T1 JOIN gwrthrychau_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen WHERE T2.perchennog = 'Ransom'
SELECT isc.id_is_set_casgliad, isc.enw_is_set_casgliad, COUNT(aic.id_casgliad) AS nifer_casgliadau FROM is_setiau_casgliad isc JOIN aelodau_is_set_casgliad aic ON isc.id_is_set_casgliad = aic.id_is_set_casgliad GROUP BY isc.id_is_set_casgliad, isc.enw_is_set_casgliad
SELECT isc.id_is_set_casgliad, isc.enw_is_set_casgliad, COUNT(aic.id_casgliad) AS nifer_casgliadau FROM is_setiau_casgliad isc LEFT JOIN aelodau_is_set_casgliad aic ON isc.id_is_set_casgliad = aic.id_is_set_casgliad GROUP BY isc.id_is_set_casgliad, isc.enw_is_set_casgliad
SELECT id_gwrthrych_dogfen_rhiant, COUNT(*) AS nifer_plant FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NOT NULL GROUP BY id_gwrthrych_dogfen_rhiant ORDER BY nifer_plant DESC LIMIT 1
SELECT id_gwrthrych_dogfen_rhiant, COUNT(*) AS nifer_plant FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NOT NULL GROUP BY id_gwrthrych_dogfen_rhiant
SELECT id_gwrthrych_dogfen, COUNT(id_gwrthrych_dogfen_cysylltiedig) AS nifer_dogfennau_cysylltiedig FROM aelodau_is_set_dogfen GROUP BY id_gwrthrych_dogfen ORDER BY nifer_dogfennau_cysylltiedig ASC LIMIT 1
SELECT id_gwrthrych_dogfen_cysylltiedig FROM aelodau_is_set_dogfen GROUP BY id_gwrthrych_dogfen_cysylltiedig ORDER BY COUNT(*) ASC LIMIT 1
SELECT id_gwrthrych_dogfen_cysylltiedig, COUNT(*) AS nifer_dogfennau FROM aelodau_is_set_dogfen GROUP BY id_gwrthrych_dogfen_cysylltiedig HAVING COUNT(*) BETWEEN 2 AND 4
SELECT id_gwrthrych_dogfen_cysylltiedig, COUNT(*) AS nifer_cysylltiedig FROM aelodau_is_set_dogfen GROUP BY id_gwrthrych_dogfen_cysylltiedig HAVING COUNT(*) BETWEEN 2 AND 4
SELECT DISTINCT gd2.perchennog FROM aelodau_is_set_dogfen a JOIN gwrthrychau_dogfen gd1 ON a.id_gwrthrych_dogfen = gd1.id_gwrthrych_dogfen JOIN gwrthrychau_dogfen gd2 ON a.id_gwrthrych_dogfen_cysylltiedig = gd2.id_gwrthrych_dogfen WHERE gd1.perchennog = 'Braeden' UNION SELECT DISTINCT gd1.perchennog FROM aelodau_is_set_dogfen a JOIN gwrthrychau_dogfen gd1 ON a.id_gwrthrych_dogfen = gd1.id_gwrthrych_dogfen JOIN gwrthrychau_dogfen gd2 ON a.id_gwrthrych_dogfen_cysylltiedig = gd2.id_gwrthrych_dogfen WHERE gd2.perchennog = 'Braeden'
SELECT DISTINCT gd.perchennog FROM aelodau_is_set_dogfen a JOIN gwrthrychau_dogfen gd ON a.id_gwrthrych_dogfen = gd.id_gwrthrych_dogfen JOIN gwrthrychau_dogfen gd2 ON a.id_gwrthrych_dogfen_cysylltiedig = gd2.id_gwrthrych_dogfen WHERE gd2.perchennog = 'Braeden'
SELECT DISTINCT isd.enw_is_set_dogfen FROM gwrthrychau_dogfen gd JOIN aelodau_is_set_dogfen aisd ON gd.id_gwrthrych_dogfen = aisd.id_gwrthrych_dogfen JOIN is_setiau_dogfen isd ON aisd.id_is_set_dogfen = isd.id_is_set_dogfen WHERE gd.perchennog = 'Braeden'
SELECT DISTINCT T3.enw_is_set_dogfen FROM gwrthrychau_dogfen T1 JOIN aelodau_is_set_dogfen T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen JOIN is_setiau_dogfen T3 ON T2.id_is_set_dogfen = T3.id_is_set_dogfen WHERE T1.perchennog = 'Braeden'
SELECT isd.id_is_set_dogfen, isd.enw_is_set_dogfen, COUNT(DISTINCT a.id_gwrthrych_dogfen) AS nifer_dogfennau FROM is_setiau_dogfen isd LEFT JOIN aelodau_is_set_dogfen a ON isd.id_is_set_dogfen = a.id_is_set_dogfen GROUP BY isd.id_is_set_dogfen, isd.enw_is_set_dogfen
SELECT isd.id_is_set_dogfen, isd.enw_is_set_dogfen, COUNT(DISTINCT aisd.id_gwrthrych_dogfen) AS nifer_dogfennau FROM is_setiau_dogfen isd LEFT JOIN aelodau_is_set_dogfen aisd ON isd.id_is_set_dogfen = aisd.id_is_set_dogfen GROUP BY isd.id_is_set_dogfen, isd.enw_is_set_dogfen
SELECT isd.id_is_set_dogfen, isd.enw_is_set_dogfen, COUNT(DISTINCT a.id_gwrthrych_dogfen) AS nifer_dogfennau FROM is_setiau_dogfen isd JOIN aelodau_is_set_dogfen a ON isd.id_is_set_dogfen = a.id_is_set_dogfen GROUP BY isd.id_is_set_dogfen, isd.enw_is_set_dogfen ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT T1.id_is_set_dogfen, T1.enw_is_set_dogfen, COUNT(DISTINCT T2.id_gwrthrych_dogfen) AS nifer_dogfennau FROM is_setiau_dogfen T1 JOIN aelodau_is_set_dogfen T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen GROUP BY T1.id_is_set_dogfen, T1.enw_is_set_dogfen ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT a.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a JOIN is_setiau_dogfen i ON a.id_is_set_dogfen = i.id_is_set_dogfen WHERE i.enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT a.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a JOIN is_setiau_dogfen i ON a.id_is_set_dogfen = i.id_is_set_dogfen WHERE i.enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT a.id_gwrthrych_dogfen, i.enw_is_set_dogfen FROM aelodau_is_set_dogfen a JOIN is_setiau_dogfen i ON a.id_is_set_dogfen = i.id_is_set_dogfen
SELECT a.id_gwrthrych_dogfen, i.enw_is_set_dogfen FROM aelodau_is_set_dogfen a JOIN is_setiau_dogfen i ON a.id_is_set_dogfen = i.id_is_set_dogfen GROUP BY a.id_gwrthrych_dogfen, i.enw_is_set_dogfen
SELECT c.enw_casgliad FROM casgliadau c JOIN dogfennau_mewn_casgliadau dmc ON c.id_casgliad = dmc.id_casgliad JOIN gwrthrychau_dogfen gd ON dmc.id_gwrthrych_dogfen = gd.id_gwrthrych_dogfen WHERE gd.perchennog = 'Ransom'
SELECT c.enw_casgliad FROM casgliadau c JOIN dogfennau_mewn_casgliadau dmc ON c.id_casgliad = dmc.id_casgliad JOIN gwrthrychau_dogfen gd ON dmc.id_gwrthrych_dogfen = gd.id_gwrthrych_dogfen WHERE gd.perchennog = 'Ransom'
SELECT id_gwrthrych_dogfen, COUNT(id_casgliad) AS cyfrif FROM dogfennau_mewn_casgliadau GROUP BY id_gwrthrych_dogfen
SELECT id_gwrthrych_dogfen, COUNT(id_casgliad) AS nifer_casgliadau FROM dogfennau_mewn_casgliadau GROUP BY id_gwrthrych_dogfen
SELECT COUNT(*) FROM dogfennau_mewn_casgliadau dmc JOIN casgliadau c ON dmc.id_casgliad = c.id_casgliad WHERE c.enw_casgliad = 'Gorau'
SELECT COUNT(*) FROM dogfennau_mewn_casgliadau dmc JOIN casgliadau c ON dmc.id_casgliad = c.id_casgliad WHERE c.enw_casgliad = 'Gorau'
SELECT T1.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau AS T1 JOIN casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T2.enw_casgliad = 'Gorau'
SELECT COUNT(d.id_gwrthrych_dogfen) FROM dogfennau_mewn_casgliadau d JOIN casgliadau c ON d.id_casgliad = c.id_casgliad WHERE c.enw_casgliad = 'Gorau'
SELECT c.enw_casgliad, c.id_casgliad, COUNT(d.id_gwrthrych_dogfen) AS nifer_dogfennau FROM casgliadau c JOIN dogfennau_mewn_casgliadau d ON c.id_casgliad = d.id_casgliad GROUP BY c.id_casgliad, c.enw_casgliad ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT c.enw_casgliad, c.id_casgliad, COUNT(d.id_gwrthrych_dogfen) AS nifer_dogfennau FROM casgliadau c JOIN dogfennau_mewn_casgliadau d ON c.id_casgliad = d.id_casgliad WHERE c.enw_casgliad = 'Gorau' GROUP BY c.id_casgliad, c.enw_casgliad ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT a.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a JOIN is_setiau_dogfen isd ON a.id_is_set_dogfen = isd.id_is_set_dogfen JOIN dogfennau_mewn_casgliadau dmc ON a.id_gwrthrych_dogfen = dmc.id_gwrthrych_dogfen JOIN casgliadau c ON dmc.id_casgliad = c.id_casgliad WHERE isd.enw_is_set_dogfen = 'Gorau for 2000' AND c.enw_casgliad = 'Gorau'
SELECT a.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a JOIN is_setiau_dogfen i ON a.id_is_set_dogfen = i.id_is_set_dogfen WHERE i.enw_is_set_dogfen = 'Gorau for 2000' INTERSECT SELECT d.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau d JOIN casgliadau c ON d.id_casgliad = c.id_casgliad WHERE c.enw_casgliad = 'Gorau'
SELECT dc.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau dc JOIN casgliadau c ON dc.id_casgliad = c.id_casgliad WHERE c.enw_casgliad = 'Gorau' AND dc.id_gwrthrych_dogfen NOT IN ( SELECT a.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a JOIN is_setiau_dogfen isd ON a.id_is_set_dogfen = isd.id_is_set_dogfen WHERE isd.enw_is_set_dogfen = 'Gorau for 2000' )
SELECT dc.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau dc JOIN casgliadau c ON dc.id_casgliad = c.id_casgliad WHERE c.enw_casgliad = 'Gorau' AND dc.id_gwrthrych_dogfen NOT IN ( SELECT a.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a JOIN is_setiau_dogfen s ON a.id_is_set_dogfen = s.id_is_set_dogfen WHERE s.enw_is_set_dogfen = 'Gorau for 2000' )
SELECT a.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a JOIN is_setiau_dogfen i ON a.id_is_set_dogfen = i.id_is_set_dogfen WHERE i.enw_is_set_dogfen = 'Gorau for 2000' UNION SELECT d.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau d JOIN casgliadau c ON d.id_casgliad = c.id_casgliad WHERE c.enw_casgliad = 'Gorau'
SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_is_set_dogfen IN (SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau for 2000') UNION SELECT id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau WHERE id_casgliad IN (SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau')
SELECT c2.enw_casgliad FROM casgliadau c1 JOIN aelodau_is_set_casgliad a ON c1.id_casgliad = a.id_casgliad JOIN casgliadau c2 ON a.id_casgliad_cysylltiedig = c2.id_casgliad WHERE c1.enw_casgliad = 'Gorau'
SELECT c2.enw_casgliad FROM casgliadau c1 JOIN aelodau_is_set_casgliad a ON c1.id_casgliad = a.id_casgliad JOIN casgliadau c2 ON a.id_casgliad_cysylltiedig = c2.id_casgliad WHERE c1.enw_casgliad = 'Gorau'
SELECT COUNT(*) FROM aelodau_is_set_casgliad a JOIN casgliadau c ON a.id_casgliad_cysylltiedig = c.id_casgliad WHERE c.enw_casgliad = 'Gorau'
SELECT COUNT(DISTINCT aic.id_casgliad) FROM aelodau_is_set_casgliad aic JOIN is_setiau_casgliad isc ON aic.id_is_set_casgliad = isc.id_is_set_casgliad WHERE isc.enw_is_set_casgliad = 'Gorau'
SELECT T3.enw_is_set_casgliad FROM casgliadau T1 JOIN aelodau_is_set_casgliad T2 ON T1.id_casgliad = T2.id_casgliad JOIN is_setiau_casgliad T3 ON T2.id_is_set_casgliad = T3.id_is_set_casgliad WHERE T1.enw_casgliad = 'Gorau'
SELECT isc.enw_is_set_casgliad FROM aelodau_is_set_casgliad aic JOIN casgliadau c ON aic.id_casgliad = c.id_casgliad JOIN is_setiau_casgliad isc ON aic.id_is_set_casgliad = isc.id_is_set_casgliad WHERE c.enw_casgliad = 'Gorau'
SELECT COUNT(*) FROM caneuon WHERE enw LIKE '%Cariad%'
SELECT "enw" FROM "caneuon" ORDER BY "enw" ASC
SELECT enw, iaith FROM caneuon
SELECT MAX(ansawdd_sain_llais), MIN(ansawdd_sain_llais) FROM sgor_perfformiad
SELECT sp.ansawdd_sain_llais, sp.tempo_rhythm, sp.presenoldeb_llwyfan FROM sgor_perfformiad sp JOIN cyfranogwyr c ON sp.id_cyfranogwr = c.id WHERE c.enw = 'Freeway'
SELECT id, iaith, artist_gwreiddiol FROM caneuon WHERE enw != 'Love'
SELECT enw, artist_gwreiddiol FROM caneuon WHERE cyfieithiad_saesneg = 'All the streets of love'
SELECT DISTINCT sp.presenoldeb_llwyfan FROM sgor_perfformiad sp JOIN caneuon c ON sp.id_caneuon = c.id WHERE c.iaith = 'Saesneg'
SELECT c.id, c.enw FROM cyfranogwyr c JOIN sgor_perfformiad sp ON c.id = sp.id_cyfranogwr GROUP BY c.id, c.enw HAVING COUNT(sp.id_caneuon) >= 2
SELECT c.id, c.enw, c.poblogrwydd FROM cyfranogwyr c LEFT JOIN sgor_perfformiad sp ON c.id = sp.id_cyfranogwr GROUP BY c.id, c.enw, c.poblogrwydd ORDER BY COUNT(sp.id_caneuon)
SELECT c.id, c.enw FROM cyfranogwyr c JOIN sgor_perfformiad sp ON c.id = sp.id_cyfranogwr WHERE sp.ansawdd_sain_llais = 5 OR sp.tempo_rhythm = 5
SELECT sp.ansawdd_sain_llais FROM sgor_perfformiad sp JOIN caneuon c ON sp.id_caneuon = c.id WHERE c.enw = 'Merched y Balcanau' AND c.iaith = 'Saesneg'
SELECT c.id, c.enw FROM caneuon c JOIN sgor_perfformiad sp ON c.id = sp.id_caneuon GROUP BY c.id, c.enw ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(*) FROM sgor_perfformiad WHERE presenoldeb_llwyfan < 7 OR presenoldeb_llwyfan > 9
SELECT COUNT(*) FROM caneuon WHERE id NOT IN (SELECT id_caneuon FROM sgor_perfformiad)
SELECT c.iaith, AVG(sp.tempo_rhythm) AS cyfartaledd_rhythm FROM sgor_perfformiad sp JOIN caneuon c ON sp.id_caneuon = c.id GROUP BY c.iaith
SELECT DISTINCT c.enw FROM cyfranogwyr c JOIN sgor_perfformiad sp ON c.id = sp.id_cyfranogwr JOIN caneuon ca ON sp.id_caneuon = ca.id WHERE ca.iaith = 'Saesneg'
SELECT c.enw, c.poblogrwydd FROM cyfranogwyr c JOIN sgor_perfformiad sp ON c.id = sp.id_cyfranogwr JOIN caneuon ca ON sp.id_caneuon = ca.id WHERE ca.iaith = 'Croateg' INTERSECT SELECT c.enw, c.poblogrwydd FROM cyfranogwyr c JOIN sgor_perfformiad sp ON c.id = sp.id_cyfranogwr JOIN caneuon ca ON sp.id_caneuon = ca.id WHERE ca.iaith = 'Saesneg'
SELECT "enw" FROM "caneuon" WHERE "enw" LIKE '%Yw%'
SELECT c.artist_gwreiddiol, sp.tempo_rhythm, sp.ansawdd_sain_llais FROM caneuon c JOIN sgor_perfformiad sp ON c.id = sp.id_caneuon WHERE sp.tempo_rhythm > 5 ORDER BY sp.ansawdd_sain_llais DESC
SELECT COUNT(*) FROM "dinas"
SELECT COUNT(*) FROM "dinas"
SELECT DISTINCT talaith FROM dinas
SELECT DISTINCT talaith FROM dinas
SELECT COUNT(DISTINCT gwlad) FROM dinas
SELECT COUNT(DISTINCT gwlad) FROM dinas
SELECT enw_dinas, cod_dinas, talaith, gwlad FROM dinas
SELECT enw_dinas, cod_dinas, talaith, gwlad FROM dinas
SELECT lledred, hydred FROM dinas WHERE enw_dinas = 'Baltimore'
SELECT lledred, hydred FROM dinas WHERE enw_dinas = 'Baltimore'
SELECT enw_dinas FROM dinas WHERE talaith = 'PA'
SELECT enw_dinas FROM dinas WHERE talaith = 'PA'
SELECT COUNT(*) FROM dinas WHERE gwlad = 'CAN'
SELECT COUNT(*) FROM dinas WHERE gwlad = 'Canada'
SELECT enw_dinas FROM dinas WHERE gwlad = 'USA' ORDER BY lledred
SELECT enw_dinas FROM dinas WHERE gwlad = 'USA' ORDER BY lledred
SELECT talaith, COUNT(*) AS nifer_dinasoedd FROM dinas GROUP BY talaith
SELECT talaith, COUNT(*) AS nifer_dinasoedd FROM dinas GROUP BY talaith
SELECT gwlad, COUNT(*) AS nifer_dinasoedd FROM dinas GROUP BY gwlad
SELECT gwlad, COUNT(*) FROM dinas GROUP BY gwlad
SELECT talaith FROM dinas GROUP BY talaith HAVING COUNT(*) >= 2
SELECT talaith FROM dinas GROUP BY talaith HAVING COUNT(*) >= 2
SELECT talaith FROM dinas GROUP BY talaith ORDER BY COUNT(*) DESC LIMIT 1
SELECT talaith FROM dinas GROUP BY talaith ORDER BY COUNT(*) DESC LIMIT 1
SELECT gwlad FROM dinas GROUP BY gwlad ORDER BY COUNT(*) ASC LIMIT 1
SELECT gwlad FROM dinas GROUP BY gwlad ORDER BY COUNT(*) ASC LIMIT 1
SELECT m.enw_cyntaf, m.cyfenw FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas WHERE d.talaith = 'MD'
SELECT enw_cyntaf, cyfenw FROM myfyriwr JOIN dinas ON myfyriwr.cod_dinas = dinas.cod_dinas WHERE dinas.talaith = 'MD'
SELECT COUNT(*) FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas WHERE d.gwlad = 'China'
SELECT COUNT(*) FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas WHERE d.gwlad = 'China'
SELECT m.enw_cyntaf, m.prif_bwnc FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas WHERE d.enw_dinas = 'Baltimore'
SELECT m.enw_cyntaf, m.prif_bwnc FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas WHERE d.enw_dinas = 'Baltimore'
SELECT d.gwlad, COUNT(*) AS nifer_myfyrwyr FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas GROUP BY d.gwlad
SELECT d.gwlad, COUNT(*) AS nifer_myfyrwyr FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas GROUP BY d.gwlad
SELECT d.enw_dinas, COUNT(m.id_myfyriwr) AS nifer_myfyrwyr FROM dinas d LEFT JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.cod_dinas, d.enw_dinas
SELECT d.enw_dinas, COUNT(m.id_myfyriwr) AS nifer_myfyrwyr FROM dinas d LEFT JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.cod_dinas, d.enw_dinas
SELECT d.talaith FROM dinas d JOIN myfyriwr m ON m.cod_dinas = d.cod_dinas GROUP BY d.talaith ORDER BY COUNT(*) DESC LIMIT 1
SELECT d.talaith FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas GROUP BY d.talaith ORDER BY COUNT(*) DESC LIMIT 1
SELECT d.gwlad FROM dinas d JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.gwlad ORDER BY COUNT(*) ASC LIMIT 1
SELECT d.gwlad FROM dinas d JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.gwlad ORDER BY COUNT(*) ASC LIMIT 1
SELECT d.enw_dinas FROM dinas d JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.enw_dinas HAVING COUNT(*) >= 3
SELECT d.enw_dinas FROM dinas d JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.cod_dinas, d.enw_dinas HAVING COUNT(*) >= 3
SELECT d.talaith FROM dinas d JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.talaith HAVING COUNT(*) > 5
SELECT d.talaith FROM dinas d JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.talaith HAVING COUNT(*) > 5
SELECT id_myfyriwr FROM myfyriwr JOIN dinas ON myfyriwr.cod_dinas = dinas.cod_dinas WHERE dinas.gwlad != 'USA'
SELECT m.id_myfyriwr FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas WHERE d.gwlad != 'USA'
SELECT T1.id_myfyriwr FROM myfyriwr T1 JOIN dinas T2 ON T1.cod_dinas = T2.cod_dinas WHERE T1.rhyw = 'F' AND T2.talaith = 'PA'
SELECT m.id_myfyriwr FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas WHERE m.rhyw = 'F' AND d.talaith = 'PA'
SELECT m.id_myfyriwr FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas WHERE m.rhyw = 'M' AND d.gwlad != 'USA'
SELECT m.id_myfyriwr FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas WHERE m.rhyw = 'M' AND d.gwlad != 'UDA'
SELECT pellter FROM pellter_uniongyrchol WHERE (cod_dinas1 = 'BAL' AND cod_dinas2 = 'CHI') OR (cod_dinas1 = 'CHI' AND cod_dinas2 = 'BAL')
SELECT pellter FROM pellter_uniongyrchol WHERE (cod_dinas1 = 'BAL' AND cod_dinas2 = 'CHI') OR (cod_dinas1 = 'CHI' AND cod_dinas2 = 'BAL')
SELECT T3.pellter FROM dinas T1 JOIN pellter_uniongyrchol T3 ON T1.cod_dinas = T3.cod_dinas1 JOIN dinas T2 ON T3.cod_dinas2 = T2.cod_dinas WHERE T1.enw_dinas = 'Boston' AND T2.enw_dinas = 'Newark'
SELECT T1.pellter FROM pellter_uniongyrchol T1 JOIN dinas T2 ON T1.cod_dinas1 = T2.cod_dinas JOIN dinas T3 ON T1.cod_dinas2 = T3.cod_dinas WHERE (T2.enw_dinas = 'Boston' AND T3.enw_dinas = 'Newark') OR (T2.enw_dinas = 'Newark' AND T3.enw_dinas = 'Boston')
SELECT AVG(pellter), MIN(pellter), MAX(pellter) FROM pellter_uniongyrchol
SELECT AVG(pellter), MIN(pellter), MAX(pellter) FROM pellter_uniongyrchol
SELECT cod_dinas1, cod_dinas2 FROM pellter_uniongyrchol ORDER BY pellter DESC LIMIT 1
SELECT cod_dinas1, cod_dinas2 FROM pellter_uniongyrchol ORDER BY pellter DESC LIMIT 1
SELECT cod_dinas1, cod_dinas2 FROM pellter_uniongyrchol WHERE pellter > (SELECT AVG(pellter) FROM pellter_uniongyrchol)
SELECT cod_dinas1 FROM pellter_uniongyrchol WHERE pellter > (SELECT AVG(pellter) FROM pellter_uniongyrchol) UNION SELECT cod_dinas2 FROM pellter_uniongyrchol WHERE pellter > (SELECT AVG(pellter) FROM pellter_uniongyrchol)
SELECT cod_dinas1, cod_dinas2 FROM pellter_uniongyrchol WHERE pellter < 1000
SELECT DISTINCT cod_dinas1 FROM pellter_uniongyrchol WHERE pellter < 1000 UNION SELECT DISTINCT cod_dinas2 FROM pellter_uniongyrchol WHERE pellter < 1000
SELECT SUM(pellter) FROM pellter_uniongyrchol WHERE cod_dinas1 = 'BAL' OR cod_dinas2 = 'BAL'
SELECT SUM(pellter) FROM pellter_uniongyrchol WHERE cod_dinas1 = 'BAL' OR cod_dinas2 = 'BAL'
SELECT AVG(pellter) FROM pellter_uniongyrchol WHERE cod_dinas1 IN (SELECT cod_dinas FROM dinas WHERE enw_dinas = 'Boston') OR cod_dinas2 IN (SELECT cod_dinas FROM dinas WHERE enw_dinas = 'Boston')
SELECT AVG(pellter) FROM pellter_uniongyrchol WHERE cod_dinas1 IN (SELECT cod_dinas FROM dinas WHERE enw_dinas = 'Boston') OR cod_dinas2 IN (SELECT cod_dinas FROM dinas WHERE enw_dinas = 'Boston')
SELECT d2.enw_dinas FROM pellter_uniongyrchol p JOIN dinas d1 ON (p.cod_dinas1 = d1.cod_dinas) JOIN dinas d2 ON (p.cod_dinas2 = d2.cod_dinas) WHERE d1.enw_dinas = 'Chicago' UNION ALL SELECT d1.enw_dinas FROM pellter_uniongyrchol p JOIN dinas d1 ON (p.cod_dinas1 = d1.cod_dinas) JOIN dinas d2 ON (p.cod_dinas2 = d2.cod_dinas) WHERE d2.enw_dinas = 'Chicago' ORDER BY 1 LIMIT 1
SELECT d2.enw_dinas FROM pellter_uniongyrchol p JOIN dinas d1 ON (p.cod_dinas1 = d1.cod_dinas) JOIN dinas d2 ON (p.cod_dinas2 = d2.cod_dinas) WHERE d1.enw_dinas = 'Chicago' UNION SELECT d1.enw_dinas FROM pellter_uniongyrchol p JOIN dinas d1 ON (p.cod_dinas1 = d1.cod_dinas) JOIN dinas d2 ON (p.cod_dinas2 = d2.cod_dinas) WHERE d2.enw_dinas = 'Chicago' ORDER BY 1 LIMIT 1
SELECT d2.enw_dinas FROM pellter_uniongyrchol p JOIN dinas d1 ON p.cod_dinas1 = d1.cod_dinas JOIN dinas d2 ON p.cod_dinas2 = d2.cod_dinas WHERE d1.enw_dinas = 'Boston' ORDER BY p.pellter DESC LIMIT 1
SELECT d.enw_dinas FROM pellter_uniongyrchol p JOIN dinas d1 ON p.cod_dinas1 = d1.cod_dinas JOIN dinas d2 ON p.cod_dinas2 = d2.cod_dinas JOIN dinas d ON (CASE WHEN d1.enw_dinas = 'Boston' THEN p.cod_dinas2 ELSE p.cod_dinas1 END) = d.cod_dinas WHERE d1.enw_dinas = 'Boston' OR d2.enw_dinas = 'Boston' ORDER BY p.pellter DESC LIMIT 1
SELECT cod_dinas1, SUM(pellter) AS cyfanswm_pellter FROM pellter_uniongyrchol GROUP BY cod_dinas1
SELECT cod_dinas1, SUM(pellter) FROM pellter_uniongyrchol GROUP BY cod_dinas1
SELECT d.enw_dinas, AVG(p.pellter) AS pellter_cyfartalog FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 GROUP BY d.cod_dinas, d.enw_dinas
SELECT d.enw_dinas, AVG(p.pellter) AS pellter_cyfartalog FROM dinas d LEFT JOIN ( SELECT cod_dinas1 AS cod_dinas, pellter FROM pellter_uniongyrchol UNION ALL SELECT cod_dinas2 AS cod_dinas, pellter FROM pellter_uniongyrchol ) p ON d.cod_dinas = p.cod_dinas GROUP BY d.cod_dinas, d.enw_dinas
SELECT pd.pellter FROM myfyriwr m1 JOIN myfyriwr m2 ON 1=1 JOIN pellter_uniongyrchol pd ON (pd.cod_dinas1 = m1.cod_dinas AND pd.cod_dinas2 = m2.cod_dinas) OR (pd.cod_dinas1 = m2.cod_dinas AND pd.cod_dinas2 = m1.cod_dinas) WHERE m1.enw_cyntaf = 'Linda' AND m1.cyfenw = 'Smith' AND m2.enw_cyntaf = 'Tracy' AND m2.cyfenw = 'Kim'
SELECT p.pellter FROM myfyriwr m1 JOIN myfyriwr m2 ON m1.id_myfyriwr != m2.id_myfyriwr JOIN pellter_uniongyrchol p ON (p.cod_dinas1 = m1.cod_dinas AND p.cod_dinas2 = m2.cod_dinas) OR (p.cod_dinas1 = m2.cod_dinas AND p.cod_dinas2 = m1.cod_dinas) WHERE m1.enw_cyntaf = 'Linda' AND m1.cyfenw = 'Smith' AND m2.enw_cyntaf = 'Tracy' AND m2.cyfenw = 'Kim'
SELECT m2.enw_cyntaf, m2.cyfenw FROM myfyriwr m1 JOIN myfyriwr m2 ON m1.id_myfyriwr != m2.id_myfyriwr JOIN pellter_uniongyrchol p ON (m1.cod_dinas = p.cod_dinas1 AND m2.cod_dinas = p.cod_dinas2) OR (m1.cod_dinas = p.cod_dinas2 AND m2.cod_dinas = p.cod_dinas1) WHERE m1.enw_cyntaf = 'Linda' AND m1.cyfenw = 'Smith' ORDER BY p.pellter DESC LIMIT 1
SELECT m2.enw_cyntaf, m2.cyfenw FROM myfyriwr m1 JOIN myfyriwr m2 ON m1.id_myfyriwr != m2.id_myfyriwr JOIN pellter_uniongyrchol p ON ( (p.cod_dinas1 = m1.cod_dinas AND p.cod_dinas2 = m2.cod_dinas) OR (p.cod_dinas1 = m2.cod_dinas AND p.cod_dinas2 = m1.cod_dinas) ) WHERE m1.enw_cyntaf = 'Linda' AND m1.cyfenw = 'Smith' ORDER BY p.pellter DESC LIMIT 1
SELECT d.talaith FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas WHERE m.enw_cyntaf = 'Linda'
SELECT d.talaith FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas WHERE m.enw_cyntaf = 'Linda'
SELECT * FROM morwyr WHERE oedran > 30
SELECT * FROM "morwyr" WHERE "oedran" > 30
SELECT enw, oedran FROM morwyr WHERE oedran < 30
SELECT enw, oedran FROM morwyr WHERE oedran < 30
SELECT c.* FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch WHERE a.id_morwr = 1
SELECT DISTINCT id_cwch FROM archebion WHERE id_morwr = 1
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_cwch = 102
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_cwch = 102
SELECT DISTINCT id_cwch FROM archebion
SELECT DISTINCT id_cwch FROM archebion
SELECT enw FROM morwyr WHERE enw LIKE '%e%'
SELECT enw FROM morwyr WHERE enw LIKE '%e%'
SELECT DISTINCT id_morwr FROM morwyr WHERE oedran > (SELECT MIN(oedran) FROM morwyr)
SELECT DISTINCT id_morwr FROM morwyr WHERE oedran > (SELECT MIN(oedran) FROM morwyr)
SELECT DISTINCT enw FROM morwyr WHERE oedran > (SELECT MIN(oedran) FROM morwyr WHERE sgor > 7)
SELECT DISTINCT m1.enw FROM morwyr m1 WHERE m1.oedran > (SELECT m2.oedran FROM morwyr m2 WHERE m2.sgor > 7 ORDER BY m2.oedran LIMIT 1)
SELECT m.enw, m.id_morwr FROM morwyr m WHERE m.id_morwr IN (SELECT DISTINCT id_morwr FROM archebion)
SELECT DISTINCT m.enw, m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr
SELECT m.id_morwr, m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr GROUP BY m.id_morwr, m.enw HAVING COUNT(DISTINCT a.id_cwch) > 1
SELECT DISTINCT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr GROUP BY m.id_morwr, m.enw HAVING COUNT(DISTINCT a.id_cwch) >= 2
SELECT DISTINCT a.id_morwr FROM archebion a JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'coch' OR c.lliw = 'glas'
SELECT DISTINCT m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'coch' OR c.lliw = 'glas'
SELECT DISTINCT m.enw, m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'coch' OR c.lliw = 'glas'
SELECT DISTINCT m.enw, m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'coch' OR c.lliw = 'glas'
SELECT a.id_morwr FROM archebion a JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'coch' INTERSECT SELECT a.id_morwr FROM archebion a JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'glas'
SELECT id_morwr FROM archebion JOIN cychod ON archebion.id_cwch = cychod.id_cwch WHERE cychod.lliw = 'coch' INTERSECT SELECT id_morwr FROM archebion JOIN cychod ON archebion.id_cwch = cychod.id_cwch WHERE cychod.lliw = 'glas'
SELECT m.enw, m.id_morwr FROM morwyr m WHERE m.id_morwr IN ( SELECT a.id_morwr FROM archebion a JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'coch' ) AND m.id_morwr IN ( SELECT a.id_morwr FROM archebion a JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'glas' )
SELECT m.enw, m.id_morwr FROM morwyr m WHERE m.id_morwr IN ( SELECT a.id_morwr FROM archebion a JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'coch' ) AND m.id_morwr IN ( SELECT a.id_morwr FROM archebion a JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'glas' )
SELECT id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT enw, id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT enw, id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_cwch = 103
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_cwch = 103
SELECT enw FROM morwyr WHERE sgor > (SELECT MAX(sgor) FROM morwyr WHERE enw = 'Luis')
SELECT enw FROM morwyr WHERE sgor > (SELECT MAX(sgor) FROM morwyr WHERE enw = 'Luis')
SELECT enw FROM morwyr WHERE sgor > (SELECT MAX(sgor) FROM morwyr WHERE enw = 'Luis')
SELECT enw FROM morwyr WHERE sgor > (SELECT MAX(sgor) FROM morwyr WHERE enw = 'Luis')
SELECT DISTINCT m.enw, m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE m.sgor > 2
SELECT DISTINCT m.enw, m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE m.sgor >= 3
SELECT enw, oedran FROM morwyr ORDER BY oedran DESC LIMIT 1
SELECT enw, oedran FROM morwyr ORDER BY oedran DESC LIMIT 1
SELECT COUNT(*) FROM "morwyr"
SELECT COUNT(*) FROM "morwyr"
SELECT AVG(oedran) FROM morwyr WHERE sgor = 7
SELECT AVG(oedran) FROM morwyr WHERE sgor = 7
SELECT COUNT(*) FROM morwyr WHERE enw LIKE 'D%'
SELECT COUNT(*) FROM morwyr WHERE enw LIKE 'D%'
SELECT AVG(sgor), MAX(oedran) FROM morwyr
SELECT AVG(sgor), MAX(oedran) FROM morwyr
SELECT c.enw, COUNT(*) AS nifer_archebion FROM archebion a JOIN cychod c ON a.id_cwch = c.id_cwch GROUP BY a.id_cwch, c.enw
SELECT c.id_cwch, c.enw, COUNT(*) AS nifer_archebion FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch GROUP BY c.id_cwch, c.enw
SELECT id_cwch, COUNT(*) FROM archebion WHERE id_cwch > 50 GROUP BY id_cwch
SELECT id_cwch, COUNT(*) FROM archebion WHERE id_cwch > 50 GROUP BY id_cwch
SELECT id_cwch, COUNT(*) AS nifer_archebion FROM archebion GROUP BY id_cwch HAVING COUNT(*) > 1
SELECT id_cwch, COUNT(*) AS nifer_archebion FROM archebion GROUP BY id_cwch HAVING COUNT(*) > 1
SELECT a.id_cwch, COUNT(*) AS nifer_archebion FROM archebion a WHERE a.id_morwr > 1 GROUP BY a.id_cwch
SELECT id_cwch, COUNT(*) FROM archebion WHERE id_morwr > 1 GROUP BY id_cwch
SELECT m.sgor, AVG(m.oedran) AS oedran_cyfartalog FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'coch' GROUP BY m.sgor
SELECT m.sgor, AVG(m.oedran) AS oedran_cyfartalog FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'coch' GROUP BY m.sgor
SELECT enw, sgor, oedran FROM morwyr ORDER BY sgor, oedran
SELECT enw, sgor, oedran FROM morwyr ORDER BY sgor, oedran
SELECT COUNT(*) FROM cychod
SELECT COUNT(*) FROM "cychod"
SELECT COUNT(*) FROM cychod WHERE lliw = 'coch'
SELECT COUNT(*) FROM cychod WHERE lliw = 'coch'
SELECT DISTINCT c.enw FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch JOIN morwyr m ON a.id_morwr = m.id_morwr WHERE m.oedran BETWEEN 20 AND 30
SELECT DISTINCT c.enw FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch JOIN morwyr m ON a.id_morwr = m.id_morwr WHERE m.oedran BETWEEN 20 AND 30
SELECT enw FROM morwyr WHERE sgor > ALL ( SELECT m.sgor FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'coch' )
SELECT enw FROM morwyr WHERE sgor > ALL (SELECT m.sgor FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'coch')
SELECT MAX(sgor) FROM morwyr
SELECT MAX(sgor) FROM morwyr
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.enw = 'Melon'
SELECT DISTINCT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.enw = 'Melon'
SELECT enw, oedran FROM morwyr ORDER BY sgor DESC
SELECT enw, oedran FROM morwyr ORDER BY sgor DESC
SELECT model FROM clustffon ORDER BY pris DESC LIMIT 1
SELECT "model" FROM "clustffon" ORDER BY "pris" DESC LIMIT 1
SELECT DISTINCT "model" FROM "clustffon" ORDER BY "model" ASC
SELECT DISTINCT "model" FROM "clustffon" ORDER BY "model" ASC
SELECT dosbarth, COUNT(*) AS count FROM clustffon GROUP BY dosbarth ORDER BY count DESC LIMIT 1
SELECT c.dosbarth FROM clustffon c GROUP BY c.dosbarth ORDER BY COUNT(*) DESC LIMIT 1
SELECT dosbarth FROM clustffon GROUP BY dosbarth HAVING COUNT(*) > 2
SELECT dosbarth FROM clustffon GROUP BY dosbarth HAVING COUNT(*) <= 2
SELECT dosbarth, COUNT(*) FROM clustffon WHERE pris > 200 GROUP BY dosbarth
SELECT dosbarth, COUNT(*) FROM clustffon WHERE pris > 200 GROUP BY dosbarth
SELECT COUNT(DISTINCT "padiau_clust") FROM "clustffon"
SELECT COUNT(DISTINCT padiau_clust) FROM clustffon
SELECT "padiau_clust", COUNT(*) AS "count" FROM "clustffon" GROUP BY "padiau_clust" ORDER BY "count" DESC LIMIT 2
SELECT padiau_clust, COUNT(*) AS nifer FROM clustffon GROUP BY padiau_clust ORDER BY nifer DESC LIMIT 2
SELECT model, dosbarth, gwneuthuriad FROM clustffon ORDER BY pris ASC LIMIT 1
SELECT model, dosbarth, gwneuthuriad FROM clustffon ORDER BY pris ASC LIMIT 1
SELECT gwneuthuriad, AVG(pris) AS pris_cyfartalog FROM clustffon GROUP BY gwneuthuriad
SELECT gwneuthuriad, AVG(pris) AS pris_cyfartalog FROM clustffon GROUP BY gwneuthuriad
SELECT dosbarth FROM clustffon WHERE padiau_clust = 'Powlenni' INTERSECT SELECT dosbarth FROM clustffon WHERE padiau_clust = 'Padiau Cysur'
SELECT dosbarth FROM clustffon WHERE padiau_clust = 'Powlenni' INTERSECT SELECT dosbarth FROM clustffon WHERE padiau_clust = 'Padiau Cysur'
SELECT DISTINCT padiau_clust FROM clustffon WHERE padiau_clust NOT IN (SELECT padiau_clust FROM clustffon WHERE gwneuthuriad = 'Plastig')
SELECT DISTINCT padiau_clust FROM clustffon WHERE gwneuthuriad != 'Plastig'
SELECT "model" FROM "clustffon" WHERE "pris" < (SELECT AVG("pris") FROM "clustffon")
SELECT model FROM clustffon WHERE pris < (SELECT AVG(pris) FROM clustffon)
SELECT "enw" FROM "siop" ORDER BY "dyddiad_agor"
SELECT "enw" FROM "siop" ORDER BY "dyddiad_agor"
SELECT enw, parcio FROM siop WHERE cymdogaeth = 'Tarzana'
SELECT enw, parcio FROM siop WHERE cymdogaeth = 'Tarzana'
SELECT COUNT(DISTINCT cymdogaeth) FROM siop
SELECT COUNT(DISTINCT cymdogaeth) FROM siop
SELECT cymdogaeth, COUNT(*) AS nifer FROM siop GROUP BY cymdogaeth
SELECT cymdogaeth, COUNT(*) AS nifer_siopau FROM siop GROUP BY cymdogaeth
SELECT s.enw, st.nifer FROM siop s JOIN stoc st ON s.id_siop = st.id_siop ORDER BY st.nifer DESC LIMIT 1
SELECT s.enw, SUM(st.nifer) AS cyfanswm_nifer FROM siop s JOIN stoc st ON s.id_siop = st.id_siop GROUP BY s.id_siop, s.enw
SELECT s.enw FROM siop s LEFT JOIN stoc st ON s.id_siop = st.id_siop WHERE st.id_siop IS NULL OR st.nifer = 0
SELECT s.enw FROM siop s WHERE s.id_siop NOT IN (SELECT st.id_siop FROM stoc st WHERE st.nifer > 0)
SELECT model FROM clustffon WHERE id_clustffon NOT IN (SELECT id_clustffon FROM stoc)
SELECT model FROM clustffon WHERE id_clustffon NOT IN (SELECT id_clustffon FROM stoc)
SELECT c.model FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon GROUP BY c.id_clustffon, c.model ORDER BY SUM(s.nifer) DESC LIMIT 1
SELECT c.model FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon GROUP BY c.id_clustffon, c.model ORDER BY SUM(s.nifer) DESC LIMIT 1
SELECT SUM(s.nifer) FROM stoc s JOIN siop sh ON s.id_siop = sh.id_siop WHERE sh.enw = 'Woodman'
SELECT SUM(s.nifer) FROM stoc s JOIN siop sh ON s.id_siop = sh.id_siop WHERE sh.enw = 'Woodman'
SELECT cymdogaeth FROM siop WHERE id_siop NOT IN (SELECT id_siop FROM stoc)
SELECT s.cymdogaeth FROM siop s LEFT JOIN stoc st ON s.id_siop = st.id_siop WHERE st.id_siop IS NULL OR st.nifer = 0
SELECT COUNT(*) FROM "cynhadledd"
SELECT COUNT(*) FROM "cynhadledd"
SELECT DISTINCT "enw_cynhadledd" FROM "cynhadledd"
SELECT DISTINCT enw_cynhadledd FROM cynhadledd
SELECT enw_cynhadledd, blwyddyn, lleoliad FROM cynhadledd
SELECT enw_cynhadledd, blwyddyn, lleoliad FROM cynhadledd
SELECT enw_cynhadledd, COUNT(*) AS nifer FROM cynhadledd GROUP BY enw_cynhadledd
SELECT enw_cynhadledd, COUNT(*) FROM cynhadledd GROUP BY enw_cynhadledd
SELECT blwyddyn, COUNT(*) AS nifer_cynadleddau FROM cynhadledd GROUP BY blwyddyn
SELECT "blwyddyn", COUNT(*) AS "nifer_cynadleddau" FROM "cynhadledd" GROUP BY "blwyddyn"
SELECT blwyddyn FROM cynhadledd GROUP BY blwyddyn ORDER BY COUNT(*) ASC LIMIT 1
SELECT blwyddyn FROM cynhadledd GROUP BY blwyddyn ORDER BY COUNT(*) ASC LIMIT 1
SELECT lleoliad FROM cynhadledd GROUP BY lleoliad HAVING COUNT(*) >= 2
SELECT lleoliad FROM cynhadledd GROUP BY lleoliad HAVING COUNT(*) >= 2
SELECT enw_sefydliad, lleoliad, sefydlwyd FROM sefydliad
SELECT enw_sefydliad, lleoliad, sefydlwyd FROM sefydliad
SELECT COUNT(*) FROM "sefydliad" WHERE "sefydlwyd" BETWEEN 1850 AND 1900
SELECT COUNT(*) FROM "sefydliad" WHERE "sefydlwyd" BETWEEN 1850 AND 1900
SELECT enw_sefydliad, lleoliad FROM sefydliad ORDER BY sefydlwyd DESC LIMIT 1
SELECT enw_sefydliad, lleoliad FROM sefydliad ORDER BY sefydlwyd DESC LIMIT 1
SELECT s.enw_sefydliad, COUNT(st.id_staff) AS nifer_staff FROM sefydliad s LEFT JOIN staff st ON s.id_sefydliad = st.id_sefydliad WHERE s.sefydlwyd > 1800 GROUP BY s.id_sefydliad, s.enw_sefydliad
SELECT s.id_sefydliad, se.enw_sefydliad, COUNT(s.id_staff) AS nifer_staff FROM staff s JOIN sefydliad se ON s.id_sefydliad = se.id_sefydliad WHERE se.sefydlwyd > 1800 GROUP BY s.id_sefydliad, se.enw_sefydliad
SELECT enw_sefydliad FROM sefydliad WHERE id_sefydliad NOT IN (SELECT id_sefydliad FROM staff)
SELECT enw_sefydliad FROM sefydliad WHERE id_sefydliad NOT IN (SELECT id_sefydliad FROM staff)
SELECT enw FROM staff WHERE oedran > (SELECT AVG(oedran) FROM staff)
SELECT enw FROM staff WHERE oedran > (SELECT AVG(oedran) FROM staff)
SELECT MAX(oedran), MIN(oedran) FROM staff WHERE cenedligrwydd = 'Unol Daleithiau'
SELECT MAX(oedran), MIN(oedran) FROM staff
SELECT DISTINCT c.enw_cynhadledd FROM cynhadledd c JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd JOIN staff s ON cc.id_staff = s.id_staff WHERE s.cenedligrwydd = 'Canada'
SELECT DISTINCT c.enw_cynhadledd FROM cynhadledd c JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd JOIN staff s ON cc.id_staff = s.id_staff WHERE s.cenedligrwydd = 'Canada'
SELECT s.enw FROM staff s WHERE s.id_staff IN ( SELECT id_staff FROM cyfranogiad_cynhadledd WHERE rol = 'Siaradwr' ) AND s.id_staff IN ( SELECT id_staff FROM cyfranogiad_cynhadledd WHERE rol = 'Noddwr' )
SELECT s.enw FROM staff s WHERE s.id_staff IN ( SELECT id_staff FROM cyfranogiad_cynhadledd WHERE rol = 'Siaradwr' ) AND s.id_staff IN ( SELECT id_staff FROM cyfranogiad_cynhadledd WHERE rol = 'Noddwr' )
SELECT t1.enw FROM staff AS t1 JOIN cyfranogiad_cynhadledd AS t2 ON t1.id_staff = t2.id_staff JOIN cynhadledd AS t3 ON t2.id_cynhadledd = t3.id_cynhadledd WHERE t3.enw_cynhadledd = 'ACL' INTERSECT SELECT t1.enw FROM staff AS t1 JOIN cyfranogiad_cynhadledd AS t2 ON t1.id_staff = t2.id_staff JOIN cynhadledd AS t3 ON t2.id_cynhadledd = t3.id_cynhadledd WHERE t3.enw_cynhadledd = 'Naccl'
SELECT s.enw FROM staff s JOIN cyfranogiad_cynhadledd cc ON s.id_staff = cc.id_staff JOIN cynhadledd c ON cc.id_cynhadledd = c.id_cynhadledd WHERE c.enw_cynhadledd = 'ACL' INTERSECT SELECT s.enw FROM staff s JOIN cyfranogiad_cynhadledd cc ON s.id_staff = cc.id_staff JOIN cynhadledd c ON cc.id_cynhadledd = c.id_cynhadledd WHERE c.enw_cynhadledd = 'NACCL'
SELECT s.enw FROM staff s JOIN cyfranogiad_cynhadledd cc ON s.id_staff = cc.id_staff JOIN cynhadledd c ON cc.id_cynhadledd = c.id_cynhadledd WHERE c.blwyddyn IN (2003, 2004)
SELECT s.enw FROM staff s JOIN cyfranogiad_cynhadledd cc ON s.id_staff = cc.id_staff JOIN cynhadledd c ON cc.id_cynhadledd = c.id_cynhadledd WHERE c.blwyddyn IN (2003, 2004)
SELECT c.enw_cynhadledd, c.blwyddyn, COUNT(cc.id_staff) AS nifer_cyfranogwyr FROM cynhadledd c LEFT JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd GROUP BY c.id_cynhadledd, c.enw_cynhadledd, c.blwyddyn
SELECT c.id_cynhadledd, c.enw_cynhadledd, c.blwyddyn, COUNT(cc.id_staff) AS nifer_cyfranogwyr FROM cynhadledd c LEFT JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd GROUP BY c.id_cynhadledd, c.enw_cynhadledd, c.blwyddyn
SELECT c.enw_cynhadledd FROM cynhadledd c JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd GROUP BY c.id_cynhadledd, c.enw_cynhadledd ORDER BY COUNT(*) DESC LIMIT 2
SELECT c.enw_cynhadledd FROM cynhadledd c JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd GROUP BY c.id_cynhadledd, c.enw_cynhadledd ORDER BY COUNT(*) DESC LIMIT 2
SELECT enw, cenedligrwydd FROM staff WHERE id_staff NOT IN ( SELECT cc.id_staff FROM cyfranogiad_cynhadledd cc JOIN cynhadledd c ON cc.id_cynhadledd = c.id_cynhadledd WHERE c.enw_cynhadledd = 'ACL' )
SELECT enw, cenedligrwydd FROM staff WHERE id_staff NOT IN (SELECT cc.id_staff FROM cyfranogiad_cynhadledd cc JOIN cynhadledd c ON cc.id_cynhadledd = c.id_cynhadledd WHERE c.enw_cynhadledd LIKE '%ACL%')
SELECT s.enw_sefydliad, s.lleoliad FROM sefydliad s WHERE s.id_sefydliad NOT IN ( SELECT st.id_sefydliad FROM staff st JOIN cyfranogiad_cynhadledd cc ON st.id_staff = cc.id_staff JOIN cynhadledd c ON cc.id_cynhadledd = c.id_cynhadledd WHERE c.blwyddyn = 2004 )
SELECT s.enw_sefydliad, s.lleoliad FROM sefydliad s WHERE s.id_sefydliad NOT IN ( SELECT st.id_sefydliad FROM staff st JOIN cyfranogiad_cynhadledd cc ON st.id_staff = cc.id_staff JOIN cynhadledd c ON cc.id_cynhadledd = c.id_cynhadledd WHERE c.blwyddyn = 2004 )
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC LIMIT 1
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC LIMIT 1
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran < (SELECT AVG(oedran) FROM sgiliau_peilot) ORDER BY oedran
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran < (SELECT AVG(oedran) FROM sgiliau_peilot) ORDER BY oedran ASC
SELECT * FROM sgiliau_peilot WHERE oedran < 30
SELECT * FROM sgiliau_peilot WHERE oedran < 30
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' AND oedran < 35
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran < 35 AND enw_awyren = 'Piper Cub'
SELECT lleoliad FROM awyrendy WHERE enw_awyren = 'F-14 Fighter'
SELECT lleoliad FROM awyrendy WHERE enw_awyren = 'F-14 Fighter'
SELECT COUNT(DISTINCT lleoliad) FROM awyrendy
SELECT COUNT(DISTINCT lleoliad) FROM awyrendy
SELECT enw_awyren FROM sgiliau_peilot WHERE enw_peilot = 'Jones' AND oedran = 32
SELECT enw_awyren FROM sgiliau_peilot WHERE enw_peilot = 'Jones' AND oedran = 32
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > 40
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > 40
SELECT COUNT(*) FROM sgiliau_peilot WHERE enw_awyren = 'B-52 Bomber' AND oedran < 35
SELECT COUNT(*) FROM sgiliau_peilot WHERE enw_awyren = 'B-52 Bomber' AND oedran < 35
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' ORDER BY oedran ASC LIMIT 1
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' ORDER BY oedran ASC LIMIT 1
SELECT enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren ORDER BY COUNT(*) DESC LIMIT 1
SELECT enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren ORDER BY COUNT(*) DESC LIMIT 1
SELECT enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren ORDER BY COUNT(*) ASC LIMIT 1
SELECT enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren ORDER BY COUNT(*) ASC LIMIT 1
SELECT COUNT(*) FROM sgiliau_peilot SP JOIN awyrendy A ON SP.enw_awyren = A.enw_awyren WHERE A.lleoliad = 'Chicago'
SELECT COUNT(*) FROM sgiliau_peilot SP JOIN awyrendy A ON SP.enw_awyren = A.enw_awyren WHERE A.lleoliad = 'Chicago'
SELECT enw_awyren FROM sgiliau_peilot WHERE enw_peilot = 'Smith' AND oedran = 41
SELECT enw_awyren FROM sgiliau_peilot WHERE enw_peilot = 'Smith' AND oedran = 41
SELECT COUNT(DISTINCT enw_awyren) FROM sgiliau_peilot WHERE enw_awyren IS NOT NULL
SELECT COUNT(DISTINCT enw_awyren) FROM sgiliau_peilot
SELECT COUNT(*) FROM sgiliau_peilot WHERE enw_peilot = 'Smith'
SELECT COUNT(*) FROM sgiliau_peilot WHERE enw_peilot = 'Smith'
SELECT COUNT(DISTINCT enw_awyren) FROM sgiliau_peilot WHERE oedran > 40
SELECT COUNT(DISTINCT enw_awyren) FROM sgiliau_peilot WHERE oedran > 40
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran BETWEEN 30 AND 40 ORDER BY oedran ASC
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran BETWEEN 30 AND 40 ORDER BY oedran ASC
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC
SELECT enw_awyren, lleoliad FROM awyrendy ORDER BY enw_awyren
SELECT enw_awyren, lleoliad FROM awyrendy ORDER BY enw_awyren
SELECT DISTINCT enw_awyren FROM sgiliau_peilot ORDER BY enw_awyren ASC
SELECT DISTINCT enw_awyren FROM awyrendy ORDER BY enw_awyren ASC
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > 40 OR oedran < 30
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > 40 OR oedran < 30
SELECT enw_peilot, oedran FROM sgiliau_peilot WHERE (enw_awyren = 'Piper Cub' AND oedran > 35) OR (enw_awyren = 'F-14 Fighter' AND oedran < 30)
SELECT enw_peilot, oedran FROM sgiliau_peilot WHERE (enw_awyren = 'Piper Cub' AND oedran > 35) OR (enw_awyren = 'F-14 Fighter' AND oedran < 30)
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' EXCEPT SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'B-52 Bomber'
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' EXCEPT SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'B-52 Bomber'
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' INTERSECT SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'B-52 Bomber'
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' INTERSECT SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'B-52 Bomber'
SELECT AVG(oedran), MIN(oedran) FROM sgiliau_peilot
SELECT AVG(oedran), MIN(oedran) FROM sgiliau_peilot
SELECT s.enw_peilot FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren WHERE a.lleoliad = 'Austin' INTERSECT SELECT s.enw_peilot FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren WHERE a.lleoliad = 'Boston'
SELECT s.enw_peilot FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren WHERE a.lleoliad = 'Austin' INTERSECT SELECT s.enw_peilot FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren WHERE a.lleoliad = 'Boston'
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' OR enw_awyren = 'F-14 Fighter'
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' OR enw_awyren = 'F-14 Fighter'
SELECT enw_awyren, AVG(oedran) AS oedran_cyfartalog FROM sgiliau_peilot GROUP BY enw_awyren
SELECT enw_awyren, AVG(oedran) FROM sgiliau_peilot GROUP BY enw_awyren
SELECT enw_awyren, COUNT(*) FROM sgiliau_peilot GROUP BY enw_awyren
SELECT enw_awyren, COUNT(*) FROM sgiliau_peilot GROUP BY enw_awyren
SELECT enw_awyren, enw_peilot FROM sgiliau_peilot AS s1 WHERE oedran = (SELECT MAX(oedran) FROM sgiliau_peilot AS s2 WHERE s2.enw_awyren = s1.enw_awyren) ORDER BY enw_awyren
SELECT s.enw_awyren, s.enw_peilot FROM sgiliau_peilot s INNER JOIN ( SELECT enw_awyren, MAX(oedran) AS max_oedran FROM sgiliau_peilot GROUP BY enw_awyren ) m ON s.enw_awyren = m.enw_awyren AND s.oedran = m.max_oedran ORDER BY s.enw_awyren
SELECT enw_peilot, enw_awyren FROM sgiliau_peilot WHERE (enw_awyren, oedran) IN (SELECT enw_awyren, MAX(oedran) FROM sgiliau_peilot GROUP BY enw_awyren)
SELECT enw_awyren, enw_peilot FROM sgiliau_peilot WHERE (enw_awyren, oedran) IN (SELECT enw_awyren, MAX(oedran) FROM sgiliau_peilot GROUP BY enw_awyren)
SELECT enw_peilot, MAX(oedran) FROM sgiliau_peilot GROUP BY enw_peilot
SELECT enw_peilot, MAX(oedran) FROM sgiliau_peilot GROUP BY enw_peilot
SELECT a.lleoliad, COUNT(s.enw_peilot), AVG(s.oedran) FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren GROUP BY a.lleoliad
SELECT a.lleoliad, COUNT(s.enw_peilot) AS nifer_peilotiaid, AVG(s.oedran) AS oedran_cyfartalog FROM awyrendy a LEFT JOIN sgiliau_peilot s ON a.enw_awyren = s.enw_awyren GROUP BY a.lleoliad
SELECT enw_awyren, COUNT(*) FROM sgiliau_peilot GROUP BY enw_awyren HAVING AVG(oedran) < 35
SELECT enw_awyren, COUNT(*) AS nifer_peilotiaid FROM sgiliau_peilot GROUP BY enw_awyren HAVING AVG(oedran) < 35
SELECT a.lleoliad FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren ORDER BY s.oedran ASC LIMIT 1
SELECT a.lleoliad FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren ORDER BY s.oedran ASC LIMIT 1
SELECT s.enw_peilot, s.oedran FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren WHERE a.lleoliad = 'Austin'
SELECT s.enw_peilot, s.oedran FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren WHERE a.lleoliad = 'Austin'
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran > (SELECT MIN(oedran) FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub') ORDER BY enw_peilot ASC
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran > (SELECT MAX(oedran) FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub') ORDER BY enw_peilot ASC
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran < (SELECT MIN(oedran) FROM sgiliau_peilot WHERE enw_awyren = 'F-14 Fighter')
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran < (SELECT MIN(oedran) FROM sgiliau_peilot WHERE enw_awyren = 'F-14 Fighter')
SELECT DISTINCT enw_awyren FROM awyrendy WHERE enw_awyren LIKE '%Bomber%'
SELECT DISTINCT enw_awyren FROM awyrendy WHERE enw_awyren LIKE '%Bomber%'
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > (SELECT MIN(oedran) FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub')
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > (SELECT MIN(oedran) FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub')
SELECT enw FROM dosbarth ORDER BY arwynebedd_km DESC LIMIT 1
SELECT arwynebedd_km, gwefan_llywodraeth FROM dosbarth ORDER BY poblogaeth ASC LIMIT 1
SELECT enw, poblogaeth FROM dosbarth WHERE arwynebedd_km > (SELECT AVG(arwynebedd_km) FROM dosbarth)
SELECT MAX(arwynebedd_km), AVG(arwynebedd_km) FROM dosbarth
SELECT SUM(poblogaeth) FROM dosbarth WHERE arwynebedd_km IN (SELECT arwynebedd_km FROM dosbarth ORDER BY arwynebedd_km DESC LIMIT 3)
SELECT id_dosbarth, enw, gwefan_llywodraeth FROM dosbarth ORDER BY poblogaeth
SELECT "enw" FROM "dosbarth" WHERE "gwefan_llywodraeth" LIKE '%gov%'
SELECT id_dosbarth, enw FROM dosbarth WHERE poblogaeth > 4000 OR arwynebedd_km > 3000
SELECT enw, teitl_araith FROM llefarydd
SELECT AVG(pwyntiau), AVG(oedran) FROM llefarydd WHERE safle = 1
SELECT enw, pwyntiau FROM llefarydd WHERE oedran < 40
SELECT enw FROM llefarydd ORDER BY oedran DESC LIMIT 1
SELECT * FROM llefarydd WHERE pwyntiau < (SELECT AVG(pwyntiau) FROM llefarydd)
SELECT d.enw FROM dosbarth d JOIN dosbarth_llefarydd dl ON d.id_dosbarth = dl.id_dosbarth GROUP BY d.id_dosbarth, d.enw ORDER BY COUNT(*) DESC LIMIT 1
SELECT l.enw FROM llefarydd l JOIN dosbarth_llefarydd dl ON l.id_llefarydd = dl.id_llefarydd WHERE CAST(dl.blwyddyn_dechrau AS INTEGER) < 2004
SELECT d.enw, COUNT(dl.id_llefarydd) AS nifer_llefarwyr FROM dosbarth d LEFT JOIN dosbarth_llefarydd dl ON d.id_dosbarth = dl.id_dosbarth GROUP BY d.id_dosbarth, d.enw
SELECT d.enw FROM dosbarth d WHERE d.id_dosbarth IN ( SELECT dl.id_dosbarth FROM dosbarth_llefarydd dl JOIN llefarydd l ON dl.id_llefarydd = l.id_llefarydd WHERE l.safle = 1 ) AND d.id_dosbarth IN ( SELECT dl.id_dosbarth FROM dosbarth_llefarydd dl JOIN llefarydd l ON dl.id_llefarydd = l.id_llefarydd WHERE l.safle = 2 )
SELECT d.enw FROM dosbarth d JOIN dosbarth_llefarydd dl ON d.id_dosbarth = dl.id_dosbarth GROUP BY d.id_dosbarth, d.enw HAVING COUNT(*) > 1
SELECT COUNT(*) FROM dosbarth WHERE id_dosbarth NOT IN (SELECT id_dosbarth FROM dosbarth_llefarydd)
SELECT enw FROM llefarydd WHERE id_llefarydd NOT IN (SELECT id_llefarydd FROM dosbarth_llefarydd)
SELECT SUM(d.poblogaeth), AVG(d.poblogaeth) FROM dosbarth d WHERE d.id_dosbarth IN (SELECT dl.id_dosbarth FROM dosbarth_llefarydd dl)
SELECT teitl FROM cerfluniau ORDER BY blwyddyn DESC LIMIT 1
SELECT teitl FROM cerfluniau ORDER BY blwyddyn DESC LIMIT 1
SELECT teitl, lleoliad FROM paentiadau ORDER BY blwyddyn ASC LIMIT 1
SELECT teitl, lleoliad FROM paentiadau ORDER BY blwyddyn ASC LIMIT 1
SELECT teitl FROM cerfluniau WHERE lleoliad = 'Oriel 226'
SELECT teitl FROM cerfluniau WHERE lleoliad = 'Oriel 226'
SELECT teitl, lleoliad FROM paentiadau
SELECT teitl, lleoliad FROM paentiadau
SELECT teitl, lleoliad FROM cerfluniau
SELECT teitl, lleoliad FROM cerfluniau
SELECT cyfrwng, cyfrwng_ar FROM paentiadau WHERE id_paentiad = 80
SELECT cyfrwng, cyfrwng_ar FROM paentiadau WHERE id_paentiad = 80
SELECT enw_cyntaf, cyfenw FROM artistiaid WHERE blwyddyn_geni > 1850
SELECT enw_cyntaf, cyfenw FROM artistiaid WHERE blwyddyn_geni > 1850
SELECT teitl, blwyddyn FROM cerfluniau WHERE lleoliad != 'Oriel 226'
SELECT teitl, blwyddyn FROM cerfluniau WHERE lleoliad != 'Oriel 226' OR lleoliad IS NULL
SELECT DISTINCT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.blwyddyn < 1900
SELECT DISTINCT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.blwyddyn < 1900
SELECT DISTINCT a.blwyddyn_geni FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.blwyddyn > 1920
SELECT DISTINCT a.blwyddyn_geni FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.blwyddyn > 1920
SELECT enw_cyntaf, cyfenw FROM artistiaid ORDER BY (blwyddyn_marwolaeth - blwyddyn_geni) DESC LIMIT 1
SELECT enw_cyntaf, cyfenw FROM artistiaid ORDER BY (blwyddyn_marwolaeth - blwyddyn_geni) DESC LIMIT 1
SELECT MIN(blwyddyn_marwolaeth - blwyddyn_geni) AS oedran FROM artistiaid WHERE blwyddyn_marwolaeth IS NOT NULL AND blwyddyn_geni IS NOT NULL
SELECT MIN(blwyddyn_marwolaeth - blwyddyn_geni) FROM artistiaid WHERE blwyddyn_marwolaeth IS NOT NULL AND blwyddyn_geni IS NOT NULL
SELECT enw_cyntaf, blwyddyn_marwolaeth - blwyddyn_geni AS oedran FROM artistiaid WHERE blwyddyn_marwolaeth IS NOT NULL ORDER BY oedran DESC LIMIT 1
SELECT enw_cyntaf, blwyddyn_marwolaeth - blwyddyn_geni AS oedran FROM artistiaid WHERE blwyddyn_marwolaeth IS NOT NULL ORDER BY oedran DESC LIMIT 1
SELECT COUNT(*) FROM paentiadau WHERE lleoliad = 'Oriel 240'
SELECT COUNT(*) FROM paentiadau WHERE lleoliad = 'Oriel 240'
SELECT COUNT(*) FROM paentiadau WHERE id_peintiwr = ( SELECT id_artist FROM artistiaid WHERE blwyddyn_marwolaeth IS NOT NULL AND blwyddyn_geni IS NOT NULL ORDER BY (blwyddyn_marwolaeth - blwyddyn_geni) DESC LIMIT 1 )
SELECT COUNT(*) FROM paentiadau WHERE id_peintiwr = (SELECT id_artist FROM artistiaid ORDER BY (blwyddyn_marwolaeth - blwyddyn_geni) DESC LIMIT 1)
SELECT p.teitl, p.blwyddyn FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.enw_cyntaf = 'Mary'
SELECT p.teitl, p.blwyddyn FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.enw_cyntaf = 'Mary'
SELECT p.lled_mm FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.blwyddyn_geni < 1850
SELECT p.teitl, p.lled_mm FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.blwyddyn_geni < 1850
SELECT p.lleoliad, p.cyfrwng FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.enw_cyntaf = 'Pablo'
SELECT p.lleoliad, p.cyfrwng, p.cyfrwng_ar FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.enw_cyntaf = 'Pablo'
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a WHERE a.id_artist IN (SELECT id_peintiwr FROM paentiadau) AND a.id_artist IN (SELECT id_cerflunydd FROM cerfluniau)
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a WHERE a.id_artist IN (SELECT id_peintiwr FROM paentiadau) AND a.id_artist IN (SELECT id_cerflunydd FROM cerfluniau)
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a WHERE a.id_artist IN ( SELECT id_peintiwr FROM paentiadau WHERE cyfrwng LIKE '%olew%' ) AND a.id_artist IN ( SELECT id_peintiwr FROM paentiadau WHERE cyfrwng LIKE '%lithograff%' )
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a WHERE a.id_artist IN ( SELECT id_peintiwr FROM paentiadau WHERE cyfrwng LIKE '%olew%' ) AND a.id_artist IN ( SELECT id_peintiwr FROM paentiadau WHERE cyfrwng LIKE '%lithograff%' )
SELECT a.blwyddyn_geni FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.blwyddyn = 1884 AND p.cyfrwng_ar = 'cynfas'
SELECT a.blwyddyn_geni FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.blwyddyn = 1884
SELECT DISTINCT a.enw_cyntaf FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' AND p.lleoliad = 'Oriel 241'
SELECT DISTINCT a.enw_cyntaf FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' AND p.lleoliad = 'Oriel 241'
SELECT cyfrwng, COUNT(*) AS nifer FROM ( SELECT cyfrwng FROM paentiadau UNION ALL SELECT cyfrwng FROM cerfluniau ) GROUP BY cyfrwng
SELECT cyfrwng, COUNT(*) AS nifer FROM ( SELECT cyfrwng FROM paentiadau UNION ALL SELECT cyfrwng FROM cerfluniau ) GROUP BY cyfrwng
SELECT cyfrwng, AVG(uchder_mm) AS uchder_cyfartalog FROM paentiadau GROUP BY cyfrwng
SELECT cyfrwng, AVG(uchder_mm) FROM paentiadau GROUP BY cyfrwng
SELECT lleoliad, COUNT(*) AS nifer FROM paentiadau WHERE blwyddyn < 1900 GROUP BY lleoliad
SELECT lleoliad, COUNT(*) AS nifer FROM paentiadau WHERE blwyddyn < 1900 GROUP BY lleoliad
SELECT teitl FROM paentiadau WHERE blwyddyn > 1910 AND cyfrwng = 'olew'
SELECT teitl FROM paentiadau WHERE cyfrwng = 'olew' AND blwyddyn > 1910
SELECT DISTINCT p.id_peintiwr FROM paentiadau p WHERE p.cyfrwng = 'olew' AND p.lleoliad = 'Oriel 240'
SELECT DISTINCT id_peintiwr FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = 'Oriel 240'
SELECT DISTINCT teitl FROM paentiadau WHERE uchder_mm > (SELECT MIN(uchder_mm) FROM paentiadau WHERE cyfrwng_ar = 'cynfas')
SELECT DISTINCT teitl FROM paentiadau WHERE uchder_mm > (SELECT MIN(uchder_mm) FROM paentiadau WHERE cyfrwng_ar = 'cynfas')
SELECT DISTINCT id_paentiad FROM paentiadau WHERE blwyddyn < (SELECT MAX(blwyddyn) FROM paentiadau WHERE lleoliad = 'Oriel 240')
SELECT DISTINCT p1.id_paentiad FROM paentiadau p1 WHERE p1.blwyddyn < (SELECT MAX(p2.blwyddyn) FROM paentiadau p2 WHERE p2.lleoliad = 'Oriel 240')
SELECT id_paentiad FROM paentiadau ORDER BY blwyddyn ASC LIMIT 1
SELECT id_paentiad FROM paentiadau ORDER BY blwyddyn ASC LIMIT 1
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.teitl LIKE '%benyw%'
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.teitl LIKE '%benyw%'
SELECT DISTINCT teitl FROM paentiadau ORDER BY teitl ASC
SELECT DISTINCT teitl FROM paentiadau ORDER BY teitl ASC
SELECT DISTINCT teitl FROM paentiadau ORDER BY uchder_mm
SELECT DISTINCT teitl FROM paentiadau ORDER BY uchder_mm ASC
SELECT teitl FROM paentiadau WHERE blwyddyn BETWEEN 1900 AND 1950 INTERSECT SELECT teitl FROM cerfluniau WHERE blwyddyn BETWEEN 1900 AND 1950
SELECT teitl, blwyddyn FROM paentiadau WHERE blwyddyn BETWEEN 1900 AND 1950 UNION SELECT teitl, blwyddyn FROM cerfluniau WHERE blwyddyn BETWEEN 1900 AND 1950
SELECT teitl FROM paentiadau WHERE id_peintiwr = 222 UNION SELECT teitl FROM cerfluniau WHERE id_cerflunydd = 222
SELECT teitl FROM paentiadau WHERE id_peintiwr = 222 UNION SELECT teitl FROM cerfluniau WHERE id_cerflunydd = 222
SELECT id_peintiwr FROM paentiadau WHERE blwyddyn < 1900 GROUP BY id_peintiwr ORDER BY COUNT(*) DESC LIMIT 1
SELECT id_peintiwr FROM paentiadau WHERE blwyddyn < 1900 GROUP BY id_peintiwr ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.enw_cyntaf FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd GROUP BY a.id_artist, a.enw_cyntaf ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.enw_cyntaf FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd GROUP BY a.id_artist, a.enw_cyntaf ORDER BY COUNT(*) DESC LIMIT 1
SELECT teitl FROM paentiadau WHERE lled_mm < 600 OR uchder_mm > 800
SELECT teitl FROM paentiadau WHERE lled_mm < 600 OR uchder_mm > 800
SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn < 1885 OR blwyddyn > 1930
SELECT lleoliad FROM paentiadau WHERE blwyddyn < 1885 OR blwyddyn > 1930
SELECT id_paentiad FROM paentiadau WHERE uchder_mm > 500 AND uchder_mm < 2000
SELECT id_paentiad FROM paentiadau WHERE uchder_mm > 500 AND uchder_mm < 2000
SELECT lleoliad FROM paentiadau WHERE cyfrwng_ar = 'panel' INTERSECT SELECT lleoliad FROM paentiadau WHERE cyfrwng_ar = 'cynfas'
SELECT lleoliad FROM paentiadau WHERE cyfrwng_ar = 'panel' INTERSECT SELECT lleoliad FROM paentiadau WHERE cyfrwng_ar = 'cynfas'
SELECT lleoliad FROM paentiadau WHERE blwyddyn < 1885 INTERSECT SELECT lleoliad FROM paentiadau WHERE blwyddyn > 1930
SELECT lleoliad FROM paentiadau WHERE blwyddyn < 1885 INTERSECT SELECT lleoliad FROM paentiadau WHERE blwyddyn > 1930
SELECT AVG(uchder_mm), AVG(lled_mm) FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = 'Oriel 241'
SELECT AVG(uchder_mm), AVG(lled_mm) FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = 'Oriel 241'
SELECT MAX(uchder_mm), id_paentiad FROM paentiadau WHERE blwyddyn < 1900
SELECT id_paentiad, uchder_mm FROM paentiadau WHERE blwyddyn < 1900 ORDER BY uchder_mm DESC LIMIT 1
SELECT blwyddyn, MAX(uchder_mm), MAX(lled_mm) FROM paentiadau GROUP BY blwyddyn
SELECT blwyddyn, MAX(uchder_mm) AS uchder_mwyaf, MAX(lled_mm) AS lled_mwyaf FROM paentiadau GROUP BY blwyddyn
SELECT a.enw_cyntaf, a.cyfenw, AVG(p.uchder_mm) AS uchder_cyfartalog, AVG(p.lled_mm) AS lled_cyfartalog FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist GROUP BY p.id_peintiwr, a.enw_cyntaf, a.cyfenw ORDER BY a.enw_cyntaf, a.cyfenw
SELECT a.enw_cyntaf, a.cyfenw, AVG(p.uchder_mm) AS uchder_cyfartalog, AVG(p.lled_mm) AS lled_cyfartalog FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist GROUP BY p.id_peintiwr, a.enw_cyntaf, a.cyfenw ORDER BY a.enw_cyntaf, a.cyfenw
SELECT a.enw_cyntaf, COUNT(*) AS nifer_paentiadau FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.id_artist, a.enw_cyntaf HAVING COUNT(*) >= 2
SELECT a.enw_cyntaf, COUNT(*) AS nifer_paentiadau FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.id_artist, a.enw_cyntaf HAVING COUNT(*) >= 2
SELECT a.id_artist, a.enw_cyntaf, a.cyfenw, a.blwyddyn_marwolaeth FROM artistiaid a LEFT JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.id_artist, a.enw_cyntaf, a.cyfenw, a.blwyddyn_marwolaeth HAVING COUNT(p.id_paentiad) <= 3
SELECT a.id_artist, a.enw_cyntaf, a.cyfenw, a.blwyddyn_marwolaeth FROM artistiaid a LEFT JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.id_artist, a.enw_cyntaf, a.cyfenw, a.blwyddyn_marwolaeth HAVING COUNT(p.id_paentiad) < 4
SELECT a.blwyddyn_marwolaeth FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd GROUP BY a.id_artist, a.blwyddyn_marwolaeth ORDER BY COUNT(*) ASC LIMIT 1
SELECT a.blwyddyn_marwolaeth FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd GROUP BY a.id_artist, a.blwyddyn_marwolaeth ORDER BY COUNT(*) ASC LIMIT 1
SELECT id_paentiad, uchder_mm FROM paentiadau WHERE lleoliad = 'Oriel 240' ORDER BY lled_mm DESC LIMIT 1
SELECT uchder_mm, id_paentiad FROM paentiadau WHERE lleoliad = 'Oriel 240' ORDER BY lled_mm DESC LIMIT 1
SELECT id_paentiad FROM paentiadau WHERE blwyddyn < (SELECT MIN(blwyddyn) FROM paentiadau WHERE lleoliad = 'Oriel 240')
SELECT id_paentiad FROM paentiadau WHERE blwyddyn < (SELECT MIN(blwyddyn) FROM paentiadau WHERE lleoliad = 'Oriel 240')
SELECT id_paentiad FROM paentiadau WHERE uchder_mm > (SELECT MAX(uchder_mm) FROM paentiadau WHERE blwyddyn > 1900)
SELECT id_paentiad FROM paentiadau WHERE uchder_mm > (SELECT MAX(uchder_mm) FROM paentiadau WHERE blwyddyn > 1900)
SELECT a.id_artist, a.enw_cyntaf, a.cyfenw, COUNT(*) AS nifer_paentiadau FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' GROUP BY a.id_artist, a.enw_cyntaf, a.cyfenw ORDER BY nifer_paentiadau DESC LIMIT 3
SELECT a.enw_cyntaf, a.cyfenw, COUNT(*) AS nifer_paentiadau FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.cyfrwng LIKE '%olew%' GROUP BY a.id_artist, a.enw_cyntaf, a.cyfenw ORDER BY nifer_paentiadau DESC LIMIT 1
SELECT id_paentiad, lleoliad, teitl FROM paentiadau WHERE cyfrwng = 'olew' ORDER BY blwyddyn
SELECT id_paentiad, lleoliad, teitl FROM paentiadau WHERE cyfrwng = 'olew' ORDER BY blwyddyn
SELECT blwyddyn, lleoliad, teitl FROM paentiadau WHERE uchder_mm > 1000 ORDER BY teitl
SELECT p.blwyddyn, p.lleoliad, p.teitl FROM paentiadau p WHERE p.uchder_mm > 1000 ORDER BY p.teitl ASC
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a WHERE a.id_artist IN (SELECT p.id_peintiwr FROM paentiadau p) AND a.id_artist NOT IN (SELECT c.id_cerflunydd FROM cerfluniau c)
SELECT DISTINCT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE a.id_artist NOT IN (SELECT id_cerflunydd FROM cerfluniau)
SELECT lleoliad FROM paentiadau WHERE blwyddyn < 1885 EXCEPT SELECT lleoliad FROM paentiadau WHERE cyfrwng_ar = 'cynfas'
SELECT lleoliad FROM paentiadau WHERE blwyddyn < 1885 AND cyfrwng_ar != 'cynfas'
SELECT COUNT(*) FROM "ras"
SELECT COUNT(*) FROM "ras"
SELECT gyrrwr_buddugol, tim_buddugol FROM ras ORDER BY tim_buddugol ASC
SELECT "gyrrwr_buddugol", "tim_buddugol" FROM "ras" ORDER BY "tim_buddugol" ASC
SELECT gyrrwr_buddugol FROM ras WHERE safle_blaen != 'Junior Strous'
SELECT gyrrwr_buddugol FROM ras WHERE safle_blaen != 'Junior Strous'
SELECT gwneuthurwr FROM gyrrwr ORDER BY oedran ASC
SELECT DISTINCT gwneuthurwr FROM gyrrwr ORDER BY oedran ASC
SELECT DISTINCT cystadleuydd FROM gyrrwr WHERE oedran >= 20
SELECT DISTINCT cystadleuydd FROM gyrrwr WHERE oedran >= 20
SELECT MAX("oedran"), MIN("oedran") FROM "gyrrwr"
SELECT MAX("oedran"), MIN("oedran") FROM "gyrrwr"
SELECT COUNT(DISTINCT peiriant) FROM gyrrwr WHERE oedran > 30 OR oedran < 20
SELECT COUNT(DISTINCT peiriant) FROM gyrrwr WHERE oedran > 30 OR oedran < 20
SELECT "enw_gyrrwr" FROM "gyrrwr" ORDER BY "enw_gyrrwr" DESC
SELECT enw_gyrrwr FROM gyrrwr ORDER BY enw_gyrrwr DESC
SELECT g.enw_gyrrwr, r.enw_ras FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr
SELECT g.enw_gyrrwr, r.enw_ras FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr
SELECT g.enw_gyrrwr, COUNT(r.ffordd) AS nifer_rasys FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.enw_gyrrwr
SELECT g.enw_gyrrwr, COUNT(r.ffordd) AS nifer_rasys FROM gyrrwr g LEFT JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.id_gyrrwr, g.enw_gyrrwr
SELECT g.oedran FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.id_gyrrwr, g.oedran ORDER BY COUNT(*) DESC LIMIT 1
SELECT g.oedran FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.id_gyrrwr, g.oedran ORDER BY COUNT(*) DESC LIMIT 1
SELECT g.enw_gyrrwr, g.oedran FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.id_gyrrwr, g.enw_gyrrwr, g.oedran HAVING COUNT(*) >= 2
SELECT g.enw_gyrrwr, g.oedran FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.id_gyrrwr, g.enw_gyrrwr, g.oedran HAVING COUNT(*) >= 2
SELECT r.enw_ras FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr WHERE g.oedran >= 26
SELECT r.enw_ras FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr WHERE g.oedran >= 26
SELECT enw_gyrrwr FROM gyrrwr WHERE gwneuthurwr != 'Bugatti'
SELECT enw_gyrrwr FROM gyrrwr WHERE gwneuthurwr != 'Bugatti'
SELECT gwneuthurwr, COUNT(*) AS nifer_gyrwyr FROM gyrrwr GROUP BY gwneuthurwr
SELECT gwneuthurwr, COUNT(*) FROM gyrrwr GROUP BY gwneuthurwr
SELECT "peiriant" FROM "gyrrwr" GROUP BY "peiriant" ORDER BY COUNT(*) DESC LIMIT 1
SELECT "peiriant" FROM "gyrrwr" GROUP BY "peiriant" ORDER BY COUNT(*) DESC LIMIT 1
SELECT peiriant FROM gyrrwr GROUP BY peiriant HAVING COUNT(*) >= 2
SELECT peiriant FROM gyrrwr GROUP BY peiriant HAVING COUNT(*) >= 2
SELECT enw_gyrrwr FROM gyrrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM ras)
SELECT enw_gyrrwr FROM gyrrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM ras)
SELECT gwneuthurwr FROM gyrrwr WHERE oedran < 20 INTERSECT SELECT gwneuthurwr FROM gyrrwr WHERE oedran > 30
SELECT gwneuthurwr FROM gyrrwr WHERE oedran < 20 INTERSECT SELECT gwneuthurwr FROM gyrrwr WHERE oedran > 30
SELECT tim_buddugol FROM ras GROUP BY tim_buddugol HAVING COUNT(*) > 1
SELECT tim_buddugol FROM ras GROUP BY tim_buddugol HAVING COUNT(*) > 1
SELECT g.enw_gyrrwr FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.safle_blaen = 'James Hinchcliffe' INTERSECT SELECT g.enw_gyrrwr FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.safle_blaen = 'Carl Skerlong'
SELECT g.enw_gyrrwr FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.safle_blaen = 'James Hinchcliffe' INTERSECT SELECT g.enw_gyrrwr FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.safle_blaen = 'Carl Skerlong'
SELECT enw_gyrrwr FROM gyrrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM ras WHERE safle_blaen = 'James Hinchcliffe')
SELECT T1.enw_gyrrwr FROM gyrrwr T1 JOIN ras T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T2.safle_blaen != 'James Hinchcliffe'
SELECT COUNT(*) FROM "ieithoedd"
SELECT COUNT(*) FROM "ieithoedd"
SELECT enw FROM ieithoedd ORDER BY enw ASC
SELECT enw FROM ieithoedd ORDER BY enw ASC
SELECT enw FROM ieithoedd WHERE enw LIKE '%eg%'
SELECT enw FROM ieithoedd WHERE enw LIKE '%eg%'
SELECT enw FROM gwledydd ORDER BY sgor_gyffredinol DESC
SELECT enw FROM gwledydd ORDER BY sgor_gyffredinol DESC
SELECT AVG(sgor_cyfiawnder) FROM gwledydd
SELECT AVG(sgor_cyfiawnder) FROM gwledydd
SELECT MAX(sgor_iechyd), MIN(sgor_iechyd) FROM gwledydd WHERE enw != 'Norwy'
SELECT MAX(sgor_iechyd), MIN(sgor_iechyd) FROM gwledydd WHERE enw != 'Norwy'
SELECT COUNT(DISTINCT id_iaith) FROM ieithoedd_swyddogol
SELECT COUNT(DISTINCT id_iaith) FROM ieithoedd_swyddogol
SELECT enw FROM gwledydd ORDER BY sgor_addysg DESC
SELECT enw FROM gwledydd ORDER BY sgor_addysg DESC
SELECT enw FROM gwledydd ORDER BY sgor_gwleidyddiaeth DESC LIMIT 1
SELECT enw FROM gwledydd ORDER BY sgor_gwleidyddiaeth DESC LIMIT 1
SELECT g.enw AS gwlad, i.enw AS iaith FROM gwledydd g JOIN ieithoedd_swyddogol iso ON g.id = iso.id_gwlad JOIN ieithoedd i ON iso.id_iaith = i.id
SELECT g.enw AS gwlad, i.enw AS iaith FROM gwledydd g JOIN ieithoedd_swyddogol iso ON g.id = iso.id_gwlad JOIN ieithoedd i ON iso.id_iaith = i.id
SELECT i.enw, COUNT(s.id_gwlad) AS nifer_gwledydd FROM ieithoedd i JOIN ieithoedd_swyddogol s ON i.id = s.id_iaith GROUP BY i.enw
SELECT i.enw, COUNT(s.id_gwlad) AS nifer_gwledydd FROM ieithoedd i JOIN ieithoedd_swyddogol s ON i.id = s.id_iaith GROUP BY i.enw
SELECT i.enw FROM ieithoedd i JOIN ieithoedd_swyddogol iso ON i.id = iso.id_iaith GROUP BY i.id, i.enw ORDER BY COUNT(iso.id_gwlad) DESC LIMIT 1
SELECT i.enw, COUNT(*) AS count FROM ieithoedd_swyddogol iso JOIN ieithoedd i ON iso.id_iaith = i.id GROUP BY iso.id_iaith, i.enw ORDER BY count DESC LIMIT 1
SELECT i.enw FROM ieithoedd i JOIN ieithoedd_swyddogol iso ON i.id = iso.id_iaith GROUP BY i.id, i.enw HAVING COUNT(iso.id_gwlad) >= 2
SELECT i.enw FROM ieithoedd i JOIN ieithoedd_swyddogol iso ON i.id = iso.id_iaith GROUP BY i.id, i.enw HAVING COUNT(DISTINCT iso.id_gwlad) >= 2
SELECT AVG(g.sgor_gyffredinol) FROM gwledydd g JOIN ieithoedd_swyddogol iso ON g.id = iso.id_gwlad JOIN ieithoedd i ON iso.id_iaith = i.id WHERE i.enw = 'Saesneg'
SELECT AVG(g.sgor_gyffredinol) FROM gwledydd g JOIN ieithoedd_swyddogol iso ON g.id = iso.id_gwlad JOIN ieithoedd i ON iso.id_iaith = i.id WHERE i.enw = 'Saesneg'
SELECT i.enw, COUNT(iso.id_gwlad) AS nifer FROM ieithoedd i JOIN ieithoedd_swyddogol iso ON i.id = iso.id_iaith GROUP BY i.id, i.enw ORDER BY nifer DESC LIMIT 3
SELECT i.enw FROM ieithoedd i JOIN ieithoedd_swyddogol iso ON i.id = iso.id_iaith GROUP BY i.id, i.enw ORDER BY COUNT(iso.id_gwlad) DESC LIMIT 3
SELECT i.enw, AVG(g.sgor_gyffredinol) AS sgor_gyffredinol_cyfartalog FROM ieithoedd i JOIN ieithoedd_swyddogol iso ON i.id = iso.id_iaith JOIN gwledydd g ON iso.id_gwlad = g.id GROUP BY i.id, i.enw ORDER BY sgor_gyffredinol_cyfartalog DESC
SELECT i.enw FROM ieithoedd i JOIN ieithoedd_swyddogol iso ON i.id = iso.id_iaith JOIN gwledydd g ON iso.id_gwlad = g.id GROUP BY i.id, i.enw ORDER BY AVG(g.sgor_gyffredinol) DESC
SELECT g.enw FROM gwledydd g JOIN ieithoedd_swyddogol i ON g.id = i.id_gwlad GROUP BY g.id, g.enw ORDER BY COUNT(*) DESC LIMIT 1
SELECT g.enw FROM gwledydd g JOIN ieithoedd_swyddogol i ON g.id = i.id_gwlad GROUP BY g.id, g.enw ORDER BY COUNT(*) DESC LIMIT 1
SELECT enw FROM ieithoedd WHERE id NOT IN (SELECT id_iaith FROM ieithoedd_swyddogol)
SELECT enw FROM ieithoedd WHERE id NOT IN (SELECT id_iaith FROM ieithoedd_swyddogol)
SELECT g.enw FROM gwledydd g WHERE g.id NOT IN (SELECT id_gwlad FROM ieithoedd_swyddogol)
SELECT g.enw FROM gwledydd g WHERE g.id NOT IN (SELECT id_gwlad FROM ieithoedd_swyddogol WHERE id_gwlad IS NOT NULL)
SELECT DISTINCT i.enw FROM ieithoedd i WHERE i.id IN ( SELECT iso.id_iaith FROM ieithoedd_swyddogol iso JOIN gwledydd g ON iso.id_gwlad = g.id WHERE g.sgor_gyffredinol > 95 ) AND i.id IN ( SELECT iso.id_iaith FROM ieithoedd_swyddogol iso JOIN gwledydd g ON iso.id_gwlad = g.id WHERE g.sgor_gyffredinol < 90 )
SELECT i.enw FROM ieithoedd i WHERE i.id IN ( SELECT iso.id_iaith FROM ieithoedd_swyddogol iso JOIN gwledydd g ON iso.id_gwlad = g.id WHERE g.sgor_gyffredinol > 95 ) AND i.id IN ( SELECT iso.id_iaith FROM ieithoedd_swyddogol iso JOIN gwledydd g ON iso.id_gwlad = g.id WHERE g.sgor_gyffredinol < 90 )
SELECT DISTINCT gwlad, tref_dinas FROM cyfeiriadau
SELECT gwlad, tref_dinas FROM cyfeiriadau
SELECT DISTINCT c.sir_talaith_rhanbarth FROM eiddo e JOIN cyfeiriadau c ON e.id_cyfeiriad_eiddo = c.id_cyfeiriad
SELECT e.id_eiddo, e.enw_eiddo, c.sir_talaith_rhanbarth FROM eiddo e JOIN cyfeiriadau c ON e.id_cyfeiriad_eiddo = c.id_cyfeiriad
SELECT disgrifiad_nodwedd FROM nodweddion WHERE enw_nodwedd = 'pen to'
SELECT disgrifiad_nodwedd FROM nodweddion WHERE enw_nodwedd = 'pen to'
SELECT n.enw_nodwedd, n.disgrifiad_nodwedd FROM nodweddion_eiddo ne JOIN nodweddion n ON ne.id_nodwedd = n.id_nodwedd GROUP BY ne.id_nodwedd, n.enw_nodwedd, n.disgrifiad_nodwedd ORDER BY COUNT(*) DESC LIMIT 1
SELECT n.enw_nodwedd, n.disgrifiad_nodwedd FROM nodweddion_eiddo ne JOIN nodweddion n ON ne.id_nodwedd = n.id_nodwedd GROUP BY ne.id_nodwedd, n.enw_nodwedd, n.disgrifiad_nodwedd ORDER BY COUNT(*) DESC LIMIT 1
SELECT MIN(CAST(nifer_ystafelloedd AS INT)) FROM eiddo
SELECT MIN(CAST(nifer_ystafelloedd AS INTEGER)) FROM eiddo
SELECT COUNT(*) FROM "eiddo" WHERE "mannau_parcio" = '1' OR "garej_ie_na" = 'Ie'
SELECT COUNT(*) FROM "eiddo" WHERE "mannau_parcio" = '1' OR "garej_ie_na" = 'Ie'
SELECT DISTINCT c.cod_categori_oedran, c.disgrifiad_categori_oedran FROM defnyddwyr d JOIN categoriau_oedran_cyf c ON d.cod_categori_oedran = c.cod_categori_oedran JOIN categoriau_defnyddiwr_cyf cd ON d.cod_categori_defnyddiwr = cd.cod_categori_defnyddiwr WHERE cd.disgrifiad_categori_defnyddiwr LIKE '%Mam%'
SELECT DISTINCT d.cod_categori_oedran, c.disgrifiad_categori_oedran FROM defnyddwyr d JOIN categoriau_oedran_cyf c ON d.cod_categori_oedran = c.cod_categori_oedran WHERE d.manylion_defnyddiwr_eraill LIKE '%Mam%' OR d.enw_cyntaf LIKE '%Mam%' OR d.cyfenw LIKE '%Mam%' OR c.disgrifiad_categori_oedran LIKE '%Mam%'
SELECT d.enw_cyntaf FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog GROUP BY d.id_defnyddiwr, d.enw_cyntaf ORDER BY COUNT(*) DESC LIMIT 1
SELECT d.enw_cyntaf FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog GROUP BY d.id_defnyddiwr, d.enw_cyntaf ORDER BY COUNT(*) DESC LIMIT 1
SELECT AVG(CAST(e.nifer_ystafelloedd AS REAL)) FROM eiddo e JOIN nodweddion_eiddo ne ON e.id_eiddo = ne.id_eiddo JOIN nodweddion n ON ne.id_nodwedd = n.id_nodwedd WHERE n.enw_nodwedd = 'Gardd' OR n.enw_nodwedd = 'Garden'
SELECT AVG(CAST(e.nifer_ystafelloedd AS REAL)) FROM eiddo e JOIN nodweddion_eiddo ne ON e.id_eiddo = ne.id_eiddo JOIN nodweddion n ON ne.id_nodwedd = n.id_nodwedd WHERE n.enw_nodwedd = 'gardd'
SELECT DISTINCT c.tref_dinas FROM eiddo e JOIN cyfeiriadau c ON e.id_cyfeiriad_eiddo = c.id_cyfeiriad JOIN nodweddion_eiddo ne ON e.id_eiddo = ne.id_eiddo JOIN nodweddion n ON ne.id_nodwedd = n.id_nodwedd WHERE n.enw_nodwedd = 'pwll nofio' OR n.disgrifiad_nodwedd LIKE '%pwll nofio%' OR ne.gwerth_nodwedd LIKE '%pwll nofio%' OR ne.disgrifiad_nodwedd_eiddo LIKE '%pwll nofio%'
SELECT DISTINCT c.tref_dinas FROM eiddo e JOIN cyfeiriadau c ON e.id_cyfeiriad_eiddo = c.id_cyfeiriad JOIN nodweddion_eiddo ne ON e.id_eiddo = ne.id_eiddo JOIN nodweddion n ON ne.id_nodwedd = n.id_nodwedd WHERE n.enw_nodwedd = 'Swimming Pool' OR n.enw_nodwedd = 'pwll nofio'
SELECT id_eiddo, pris_gofynnol_gwerthwr FROM eiddo ORDER BY pris_gofynnol_gwerthwr ASC LIMIT 1
SELECT id_eiddo, pris_gofynnol_gwerthwr FROM eiddo ORDER BY pris_gofynnol_gwerthwr ASC LIMIT 1
SELECT AVG(CAST(nifer_ystafelloedd AS REAL)) FROM eiddo
SELECT AVG(CAST(nifer_ystafelloedd AS REAL)) FROM eiddo
SELECT COUNT(DISTINCT maint_ystafell) FROM ystafelloedd
SELECT COUNT(DISTINCT maint_ystafell) FROM ystafelloedd
SELECT id_defnyddiwr, llinyn_chwilio FROM chwiliadau_defnyddiwr WHERE id_defnyddiwr IN (SELECT id_defnyddiwr FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING COUNT(*) >= 2)
SELECT id_defnyddiwr, dilyniant_chwilio FROM chwiliadau_defnyddiwr WHERE id_defnyddiwr IN (SELECT id_defnyddiwr FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING COUNT(*) >= 2)
SELECT MAX(dyddiad_ac_amser_chwilio) FROM chwiliadau_defnyddiwr
SELECT MAX(dyddiad_ac_amser_chwilio) FROM chwiliadau_defnyddiwr
SELECT dyddiad_ac_amser_chwilio, llinyn_chwilio FROM chwiliadau_defnyddiwr ORDER BY llinyn_chwilio DESC
SELECT llinyn_chwilio, dyddiad_ac_amser_chwilio FROM chwiliadau_defnyddiwr ORDER BY llinyn_chwilio DESC
SELECT c.cod_post_zip FROM eiddo e JOIN cyfeiriadau c ON e.id_cyfeiriad_eiddo = c.id_cyfeiriad WHERE e.id_defnyddiwr_perchennog NOT IN ( SELECT id_defnyddiwr_perchennog FROM eiddo GROUP BY id_defnyddiwr_perchennog HAVING COUNT(*) <= 2 )
SELECT c.cod_post_zip FROM eiddo e JOIN cyfeiriadau c ON e.id_cyfeiriad_eiddo = c.id_cyfeiriad WHERE e.id_defnyddiwr_perchennog NOT IN ( SELECT id_defnyddiwr_perchennog FROM eiddo GROUP BY id_defnyddiwr_perchennog HAVING COUNT(*) <= 2 )
SELECT d.cod_categori_defnyddiwr, d.id_defnyddiwr FROM defnyddwyr d JOIN chwiliadau_defnyddiwr c ON d.id_defnyddiwr = c.id_defnyddiwr GROUP BY d.id_defnyddiwr, d.cod_categori_defnyddiwr HAVING COUNT(*) = 1
SELECT d.id_defnyddiwr, d.cod_categori_defnyddiwr FROM defnyddwyr d JOIN chwiliadau_defnyddiwr c ON d.id_defnyddiwr = c.id_defnyddiwr GROUP BY d.id_defnyddiwr, d.cod_categori_defnyddiwr HAVING COUNT(*) = 1
SELECT d.cod_categori_oedran FROM defnyddwyr d JOIN chwiliadau_defnyddiwr c ON d.id_defnyddiwr = c.id_defnyddiwr ORDER BY c.dyddiad_ac_amser_chwilio ASC LIMIT 1
SELECT d.cod_categori_oedran FROM defnyddwyr d JOIN chwiliadau_defnyddiwr c ON d.id_defnyddiwr = c.id_defnyddiwr ORDER BY c.dyddiad_ac_amser_chwilio ASC LIMIT 1
SELECT d.enw_mewngofnodi FROM defnyddwyr d JOIN categoriau_oedran_cyf c ON d.cod_categori_oedran = c.cod_categori_oedran WHERE c.disgrifiad_categori_oedran = 'Dinesydd Hŷn' ORDER BY d.enw_cyntaf
SELECT d.enw_mewngofnodi FROM defnyddwyr d JOIN categoriau_oedran_cyf c ON d.cod_categori_oedran = c.cod_categori_oedran WHERE c.disgrifiad_categori_oedran = 'Dinasyddion Hŷn' ORDER BY d.enw_cyntaf
SELECT COUNT(*) FROM chwiliadau_defnyddiwr c JOIN defnyddwyr d ON c.id_defnyddiwr = d.id_defnyddiwr WHERE d.yn_brynwr = 'Y'
SELECT COUNT(*) FROM chwiliadau_defnyddiwr c JOIN defnyddwyr d ON c.id_defnyddiwr = d.id_defnyddiwr WHERE d.yn_brynwr = 'Y'
SELECT dyddiad_cofrestru FROM defnyddwyr WHERE enw_mewngofnodi = 'ratione'
SELECT dyddiad_cofrestru FROM defnyddwyr WHERE enw_mewngofnodi = 'ratione'
SELECT enw_cyntaf, enw_canol, cyfenw, enw_mewngofnodi FROM defnyddwyr WHERE yn_werthwr = '1'
SELECT enw_cyntaf, enw_canol, cyfenw, enw_mewngofnodi FROM defnyddwyr WHERE yn_werthwr = 'Y'
SELECT c.llinell_1_rhif_adeilad, c.llinell_2_rhif_stryd, c.tref_dinas FROM defnyddwyr d JOIN categoriau_oedran_cyf cao ON d.cod_categori_oedran = cao.cod_categori_oedran JOIN cyfeiriadau c ON d.id_cyfeiriad_defnyddiwr = c.id_cyfeiriad WHERE cao.disgrifiad_categori_oedran = 'Elderly'
SELECT c.llinell_1_rhif_adeilad, c.llinell_2_rhif_stryd, c.tref_dinas FROM defnyddwyr d JOIN cyfeiriadau c ON d.id_cyfeiriad_defnyddiwr = c.id_cyfeiriad JOIN categoriau_oedran_cyf cao ON d.cod_categori_oedran = cao.cod_categori_oedran WHERE cao.disgrifiad_categori_oedran = 'Hŷn'
SELECT COUNT(*) FROM (SELECT id_eiddo FROM nodweddion_eiddo GROUP BY id_eiddo HAVING COUNT(*) >= 2)
SELECT COUNT(*) FROM (SELECT id_eiddo FROM nodweddion_eiddo GROUP BY id_eiddo HAVING COUNT(*) >= 2)
SELECT id_eiddo, COUNT(*) AS nifer_lluniau FROM lluniau_eiddo GROUP BY id_eiddo
SELECT id_eiddo, COUNT(*) AS nifer_lluniau FROM lluniau_eiddo GROUP BY id_eiddo
SELECT e.id_defnyddiwr_perchennog AS id_defnyddiwr, COUNT(ll.dilyniant_llun) AS nifer_lluniau FROM eiddo e JOIN lluniau_eiddo ll ON e.id_eiddo = ll.id_eiddo GROUP BY e.id_defnyddiwr_perchennog
SELECT e.id_defnyddiwr_perchennog, COUNT(*) AS nifer_lluniau FROM eiddo e JOIN lluniau_eiddo l ON e.id_eiddo = l.id_eiddo GROUP BY e.id_defnyddiwr_perchennog
SELECT SUM(e.pris_uchaf) FROM eiddo e JOIN defnyddwyr d ON e.id_defnyddiwr_perchennog = d.id_defnyddiwr JOIN categoriau_defnyddiwr_cyf c ON d.cod_categori_defnyddiwr = c.cod_categori_defnyddiwr WHERE c.disgrifiad_categori_defnyddiwr IN ('Mamau Sengl', 'Myfyrwyr')
SELECT SUM(e.pris_uchaf) FROM eiddo e JOIN defnyddwyr d ON e.id_defnyddiwr_perchennog = d.id_defnyddiwr JOIN categoriau_defnyddiwr_cyf c ON d.cod_categori_defnyddiwr = c.cod_categori_defnyddiwr WHERE c.disgrifiad_categori_defnyddiwr IN ('Mamau Sengl', 'Myfyrwyr')
SELECT h.stamp_dyddiad, e.enw_eiddo FROM hanes_eiddo_defnyddiwr h JOIN eiddo e ON h.id_eiddo = e.id_eiddo ORDER BY h.stamp_dyddiad
SELECT h.stamp_dyddiad, e.enw_eiddo FROM hanes_eiddo_defnyddiwr h JOIN eiddo e ON h.id_eiddo = e.id_eiddo ORDER BY h.stamp_dyddiad
SELECT me.disgrifiad_math_eiddo, me.cod_math_eiddo FROM mathau_eiddo_cyf me JOIN eiddo e ON me.cod_math_eiddo = e.cod_math_eiddo GROUP BY me.cod_math_eiddo, me.disgrifiad_math_eiddo ORDER BY COUNT(*) DESC LIMIT 1
SELECT me.cod_math_eiddo, me.disgrifiad_math_eiddo FROM eiddo e JOIN mathau_eiddo_cyf me ON e.cod_math_eiddo = me.cod_math_eiddo GROUP BY me.cod_math_eiddo, me.disgrifiad_math_eiddo ORDER BY COUNT(*) DESC LIMIT 1
SELECT disgrifiad_categori_oedran FROM categoriau_oedran_cyf WHERE cod_categori_oedran = 'Dros 60'
SELECT disgrifiad_categori_oedran FROM categoriau_oedran_cyf WHERE cod_categori_oedran = 'Dros 60'
SELECT maint_ystafell, COUNT(*) AS nifer FROM ystafelloedd GROUP BY maint_ystafell
SELECT maint_ystafell, COUNT(*) FROM ystafelloedd GROUP BY maint_ystafell
SELECT c.gwlad FROM defnyddwyr d JOIN cyfeiriadau c ON d.id_cyfeiriad_defnyddiwr = c.id_cyfeiriad WHERE d.enw_cyntaf = 'Robbie'
SELECT c.gwlad FROM defnyddwyr d JOIN cyfeiriadau c ON d.id_cyfeiriad_defnyddiwr = c.id_cyfeiriad WHERE d.enw_cyntaf = 'Robbie'
SELECT d.enw_cyntaf, d.enw_canol, d.cyfenw FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog WHERE d.id_cyfeiriad_defnyddiwr = e.id_cyfeiriad_eiddo
SELECT DISTINCT d.enw_cyntaf, d.enw_canol, d.cyfenw FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog WHERE d.id_cyfeiriad_defnyddiwr = e.id_cyfeiriad_eiddo
SELECT cd.llinyn_chwilio FROM chwiliadau_defnyddiwr cd WHERE cd.id_defnyddiwr NOT IN ( SELECT e.id_defnyddiwr_perchennog FROM eiddo e )
SELECT DISTINCT cd.llinyn_chwilio FROM chwiliadau_defnyddiwr cd JOIN defnyddwyr d ON cd.id_defnyddiwr = d.id_defnyddiwr WHERE d.id_defnyddiwr NOT IN ( SELECT id_defnyddiwr_perchennog FROM eiddo )
SELECT d.cyfenw, d.id_defnyddiwr FROM defnyddwyr d WHERE d.id_defnyddiwr IN ( SELECT id_defnyddiwr_perchennog FROM eiddo GROUP BY id_defnyddiwr_perchennog HAVING COUNT(*) >= 2 ) AND d.id_defnyddiwr IN ( SELECT id_defnyddiwr FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING COUNT(*) <= 2 )
SELECT d.cyfenw, d.id_defnyddiwr FROM defnyddwyr d WHERE d.id_defnyddiwr IN ( SELECT id_defnyddiwr FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING COUNT(*) <= 2 ) AND d.id_defnyddiwr IN ( SELECT id_defnyddiwr_perchennog FROM eiddo GROUP BY id_defnyddiwr_perchennog HAVING COUNT(*) >= 2 )
SELECT COUNT(*) FROM "beic" WHERE "pwysau" > 780
SELECT enw_cynnyrch, pwysau FROM beic ORDER BY pris ASC
SELECT "rhagras", "enw", "cenedl" FROM "beiciwr"
SELECT MAX("pwysau"), MIN("pwysau") FROM "beic"
SELECT AVG(pris) FROM beic WHERE deunydd = 'Carbon CC'
SELECT enw, canlyniad FROM beiciwr WHERE cenedl != 'Rwsia'
SELECT DISTINCT T1.id, T1.enw_cynnyrch FROM beic T1 JOIN beicwyr_yn_berchen_ar_feiciau T2 ON T1.id = T2.id_beic WHERE T2.blwyddyn_brynu > 2015
SELECT b.id, b.enw_cynnyrch FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bb ON b.id = bb.id_beic GROUP BY b.id, b.enw_cynnyrch HAVING COUNT(*) >= 4
SELECT b.id, b.enw FROM beiciwr b JOIN beicwyr_yn_berchen_ar_feiciau bb ON b.id = bb.id_beiciwr GROUP BY b.id, b.enw ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT b.enw_cynnyrch FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bb ON b.id = bb.id_beic JOIN beiciwr br ON br.id = bb.id_beiciwr WHERE br.cenedl = 'Rwsia' OR br.cenedl = 'Prydain Fawr'
SELECT COUNT(DISTINCT "rhagras") FROM "beiciwr"
SELECT COUNT(*) FROM "beiciwr" WHERE "id" NOT IN (SELECT "id_beiciwr" FROM "beicwyr_yn_berchen_ar_feiciau" WHERE "blwyddyn_brynu" > 2015)
SELECT DISTINCT T1.enw_cynnyrch FROM beic T1 JOIN beicwyr_yn_berchen_ar_feiciau T2 ON T1.id = T2.id_beic JOIN beiciwr T3 ON T2.id_beiciwr = T3.id WHERE T3.canlyniad < '4:21.558'
SELECT b.enw_cynnyrch, b.pris FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bb ON b.id = bb.id_beic JOIN beiciwr bw ON bw.id = bb.id_beiciwr WHERE bw.enw = 'Bradley Wiggins'
SELECT enw, cenedl, canlyniad FROM beiciwr WHERE id NOT IN (SELECT id_beiciwr FROM beicwyr_yn_berchen_ar_feiciau)
SELECT enw_cynnyrch FROM beic WHERE deunydd LIKE '%ffibr%'
SELECT b.id, b.enw, COUNT(bb.id_beic) AS nifer_beiciau FROM beiciwr b LEFT JOIN beicwyr_yn_berchen_ar_feiciau bb ON b.id = bb.id_beiciwr GROUP BY b.id, b.enw ORDER BY b.id
SELECT blas, pris FROM nwyddau WHERE bwyd = 'Cacen' ORDER BY pris DESC LIMIT 1
SELECT id, blas FROM nwyddau WHERE bwyd = 'Cacen' ORDER BY pris DESC LIMIT 1
SELECT blas, pris FROM nwyddau WHERE bwyd = 'Cwci' ORDER BY pris ASC LIMIT 1
SELECT id, blas FROM nwyddau WHERE bwyd = 'Cwci' ORDER BY pris ASC LIMIT 1
SELECT id FROM nwyddau WHERE blas = 'Afal'
SELECT id FROM nwyddau WHERE blas = 'Afal'
SELECT id FROM nwyddau WHERE pris < 3
SELECT id FROM nwyddau WHERE pris < 3
SELECT DISTINCT d.id_cwsmer FROM derbynebau d JOIN eitemau e ON e.derbynneb = d.rhif_derbynneb JOIN nwyddau n ON n.id = e.eitem WHERE n.bwyd = 'Cacen' AND n.blas = 'Lemwn'
SELECT DISTINCT d.id_cwsmer FROM derbynebau d JOIN eitemau e ON e.derbynneb = d.rhif_derbynneb JOIN nwyddau n ON n.id = e.eitem WHERE n.bwyd = 'Cacen' AND n.blas = 'Lemwn'
SELECT n.bwyd, COUNT(DISTINCT d.id_cwsmer) AS nifer_cwsmeriaid FROM nwyddau n JOIN eitemau e ON e.eitem = n.id JOIN derbynebau d ON d.rhif_derbynneb = e.derbynneb GROUP BY n.bwyd
SELECT n.bwyd, COUNT(DISTINCT d.id_cwsmer) AS nifer_cwsmeriaid FROM derbynebau d JOIN eitemau e ON e.derbynneb = d.rhif_derbynneb JOIN nwyddau n ON n.id = e.eitem GROUP BY n.bwyd
SELECT id_cwsmer FROM derbynebau GROUP BY id_cwsmer HAVING COUNT(*) >= 15
SELECT id_cwsmer FROM derbynebau GROUP BY id_cwsmer HAVING COUNT(*) >= 15
SELECT c.cyfenw FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer GROUP BY c.id, c.cyfenw HAVING COUNT(d.rhif_derbynneb) > 10
SELECT c.cyfenw FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer GROUP BY c.id, c.cyfenw HAVING COUNT(*) > 10
SELECT COUNT(*) FROM nwyddau WHERE bwyd = 'Cacen'
SELECT COUNT(*) FROM nwyddau WHERE bwyd = 'Cacen'
SELECT DISTINCT blas FROM nwyddau WHERE bwyd = 'Croissant'
SELECT DISTINCT blas FROM nwyddau WHERE bwyd = 'Croissant'
SELECT DISTINCT e.eitem FROM derbynebau d JOIN eitemau e ON e.derbynneb = d.rhif_derbynneb WHERE d.id_cwsmer = 15
SELECT DISTINCT e.eitem FROM eitemau e JOIN derbynebau d ON e.derbynneb = d.rhif_derbynneb WHERE d.id_cwsmer = 15
SELECT bwyd, AVG(pris) AS pris_cyfartalog, MAX(pris) AS pris_uchaf, MIN(pris) AS pris_isaf FROM nwyddau GROUP BY bwyd
SELECT bwyd, AVG(pris) AS pris_cyfartalog, MIN(pris) AS pris_isaf, MAX(pris) AS pris_uchaf FROM nwyddau GROUP BY bwyd
SELECT d.rhif_derbynneb FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.bwyd = 'Cacen' INTERSECT SELECT d.rhif_derbynneb FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.bwyd = 'Cwci'
SELECT d.rhif_derbynneb FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.bwyd = 'Cacen' INTERSECT SELECT d.rhif_derbynneb FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.bwyd = 'Cwci'
SELECT d.rhif_derbynneb FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id JOIN eitemau e ON e.derbynneb = d.rhif_derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE c.cyfenw = 'LOGAN' AND n.bwyd = 'Croissant'
SELECT d.rhif_derbynneb FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id JOIN eitemau e ON e.derbynneb = d.rhif_derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE c.cyfenw = 'Logan' AND n.bwyd = 'croissant'
SELECT d.rhif_derbynneb, d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id ORDER BY n.pris DESC LIMIT 1
SELECT d.rhif_derbynneb, d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id ORDER BY n.pris DESC LIMIT 1
SELECT eitem, COUNT(*) as count FROM eitemau GROUP BY eitem ORDER BY count ASC LIMIT 1
SELECT eitem, COUNT(*) as count FROM eitemau GROUP BY eitem ORDER BY count ASC LIMIT 1
SELECT bwyd, COUNT(*) AS nifer FROM nwyddau GROUP BY bwyd
SELECT bwyd, COUNT(*) AS nifer FROM nwyddau GROUP BY bwyd
SELECT bwyd, AVG(pris) AS pris_cyfartalog FROM nwyddau GROUP BY bwyd
SELECT bwyd, AVG(pris) AS pris_cyfartalog FROM nwyddau GROUP BY bwyd
SELECT id FROM nwyddau WHERE blas = 'Bricyllen' AND pris < 5
SELECT id FROM nwyddau WHERE blas = 'Bricyllen' AND pris < 5
SELECT blas FROM nwyddau WHERE bwyd = 'cacen' AND pris > 10
SELECT blas FROM nwyddau WHERE bwyd = 'cacen' AND pris > 10
SELECT DISTINCT id, pris FROM nwyddau WHERE pris < (SELECT AVG(pris) FROM nwyddau)
SELECT id, pris FROM nwyddau WHERE pris < (SELECT AVG(pris) FROM nwyddau)
SELECT DISTINCT id FROM nwyddau WHERE pris < (SELECT MAX(pris) FROM nwyddau WHERE bwyd = 'Tarten')
SELECT DISTINCT id FROM nwyddau WHERE pris < (SELECT MAX(pris) FROM nwyddau WHERE bwyd = 'Tarten')
SELECT DISTINCT e.derbynneb FROM eitemau e JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 13
SELECT DISTINCT e.derbynneb FROM eitemau e JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 13
SELECT DISTINCT d.dyddiad FROM derbynebau d JOIN eitemau e ON e.derbynneb = d.rhif_derbynneb JOIN nwyddau n ON n.id = e.eitem WHERE n.pris > 15
SELECT DISTINCT d.dyddiad FROM derbynebau d JOIN eitemau e ON e.derbynneb = d.rhif_derbynneb JOIN nwyddau n ON n.id = e.eitem WHERE n.pris > 15
SELECT id FROM nwyddau WHERE id LIKE '%APP%'
SELECT id FROM nwyddau WHERE id LIKE '%APP%'
SELECT "id", "pris" FROM "nwyddau" WHERE "id" LIKE '%70%'
SELECT id, pris FROM nwyddau WHERE id LIKE '%70%'
SELECT cyfenw FROM cwsmeriaid ORDER BY cyfenw ASC
SELECT cyfenw FROM cwsmeriaid ORDER BY cyfenw ASC
SELECT id FROM nwyddau ORDER BY id
SELECT DISTINCT id FROM nwyddau ORDER BY id
SELECT DISTINCT d.rhif_derbynneb, d.dyddiad, d.id_cwsmer FROM derbynebau d LEFT JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb LEFT JOIN nwyddau n ON e.eitem = n.id WHERE (n.bwyd = 'Pastai' AND n.blas = 'Afal') OR d.id_cwsmer = 12
SELECT DISTINCT d.rhif_derbynneb FROM derbynebau d LEFT JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb LEFT JOIN nwyddau n ON e.eitem = n.id WHERE (n.bwyd = 'Pastai' AND n.blas = 'Afal') OR d.id_cwsmer = 12
SELECT rhif_derbynneb, dyddiad FROM derbynebau WHERE dyddiad = (SELECT MAX(dyddiad) FROM derbynebau)
SELECT rhif_derbynneb, dyddiad FROM derbynebau ORDER BY dyddiad DESC LIMIT 1
SELECT DISTINCT d.rhif_derbynneb, d.dyddiad, d.id_cwsmer FROM derbynebau d WHERE d.dyddiad = (SELECT MIN(dyddiad) FROM derbynebau) UNION SELECT DISTINCT d.rhif_derbynneb, d.dyddiad, d.id_cwsmer FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 10
SELECT DISTINCT e.derbynneb FROM eitemau e JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 10
SELECT id FROM nwyddau WHERE bwyd IN ('Cookie', 'Cake') AND pris BETWEEN 3 AND 7
SELECT "id" FROM "nwyddau" WHERE ("bwyd" = 'Cookie' OR "bwyd" = 'Cake') AND "pris" BETWEEN 3 AND 7
SELECT c.enw_cyntaf, c.cyfenw FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer ORDER BY d.dyddiad ASC LIMIT 1
SELECT c.enw_cyntaf, c.cyfenw FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer ORDER BY d.dyddiad ASC LIMIT 1
SELECT AVG(pris) FROM nwyddau WHERE blas = 'Mwyaren Ddu' OR blas = 'Llusen'
SELECT AVG(pris) FROM nwyddau WHERE blas = 'Mwyaren Ddu' OR blas = 'Llusen'
SELECT MIN(pris) FROM nwyddau WHERE blas = 'Caws'
SELECT * FROM nwyddau WHERE blas = 'Caws' ORDER BY pris ASC LIMIT 1
SELECT blas, MAX(pris) AS pris_uchaf, MIN(pris) AS pris_isaf, AVG(pris) AS pris_cyfartalog FROM nwyddau GROUP BY blas ORDER BY blas
SELECT blas, MAX(pris) AS pris_mwyaf, MIN(pris) AS pris_lleiaf, AVG(pris) AS pris_cyfartalog FROM nwyddau GROUP BY blas ORDER BY blas
SELECT bwyd, MIN(pris) AS pris_isaf, MAX(pris) AS pris_uchaf FROM nwyddau GROUP BY bwyd ORDER BY bwyd
SELECT bwyd, MIN(pris) AS pris_lleiaf, MAX(pris) AS pris_mwyaf FROM nwyddau GROUP BY bwyd ORDER BY bwyd
SELECT dyddiad, COUNT(*) AS nifer_derbynebau FROM derbynebau GROUP BY dyddiad ORDER BY nifer_derbynebau DESC LIMIT 3
SELECT dyddiad FROM derbynebau GROUP BY dyddiad ORDER BY COUNT(*) DESC LIMIT 3
SELECT c.enw_cyntaf, c.cyfenw, COUNT(d.rhif_derbynneb) AS nifer FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer GROUP BY c.id, c.enw_cyntaf, c.cyfenw ORDER BY nifer DESC LIMIT 1
SELECT d.id_cwsmer, COUNT(*) AS nifer_pryniannau FROM derbynebau d GROUP BY d.id_cwsmer ORDER BY nifer_pryniannau DESC LIMIT 1
SELECT dyddiad, COUNT(DISTINCT id_cwsmer) AS nifer_cwsmeriaid FROM derbynebau GROUP BY dyddiad
SELECT dyddiad, COUNT(DISTINCT id_cwsmer) AS nifer_cwsmeriaid FROM derbynebau GROUP BY dyddiad
SELECT DISTINCT c.enw_cyntaf, c.cyfenw FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.bwyd = 'Tarten' AND n.blas = 'Afal'
SELECT DISTINCT c.enw_cyntaf, c.cyfenw FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.bwyd = 'Tarten' AND n.blas = 'Afal'
SELECT id FROM nwyddau WHERE bwyd = 'Cookie' AND pris < (SELECT MAX(pris) FROM nwyddau WHERE bwyd = 'Croissant')
SELECT id FROM nwyddau WHERE bwyd = 'Cookie' AND pris < (SELECT MAX(pris) FROM nwyddau WHERE bwyd = 'Croissant')
SELECT id FROM nwyddau WHERE bwyd = 'Cacen' AND pris >= (SELECT AVG(pris) FROM nwyddau WHERE bwyd = 'Tarten')
SELECT id FROM nwyddau WHERE bwyd = 'Cacen' AND pris >= (SELECT AVG(pris) FROM nwyddau WHERE bwyd = 'Tarten')
SELECT id FROM nwyddau WHERE pris > 2 * (SELECT AVG(pris) FROM nwyddau)
SELECT id FROM nwyddau WHERE pris > 2 * (SELECT AVG(pris) FROM nwyddau)
SELECT id, blas, bwyd FROM nwyddau ORDER BY pris
SELECT id, blas, bwyd FROM nwyddau ORDER BY pris
SELECT id, blas FROM nwyddau WHERE bwyd = 'Cacen' ORDER BY blas
SELECT id, blas FROM nwyddau WHERE bwyd = 'Cacen' ORDER BY blas
SELECT n.id, n.blas, n.bwyd, n.pris FROM nwyddau n WHERE n.blas = 'Siocled' AND (SELECT COUNT(*) FROM eitemau e WHERE e.eitem = n.id) <= 10
SELECT n.id, n.blas, n.bwyd, n.pris, COUNT(*) as count FROM eitemau e JOIN nwyddau n ON e.eitem = n.id WHERE n.blas = 'Siocled' GROUP BY e.eitem HAVING COUNT(*) <= 10
SELECT blas FROM nwyddau WHERE bwyd = 'Cacen' EXCEPT SELECT blas FROM nwyddau WHERE bwyd = 'Tarten'
SELECT blas FROM nwyddau WHERE bwyd = 'Cacen' AND blas NOT IN (SELECT blas FROM nwyddau WHERE bwyd = 'Tarten')
SELECT n.bwyd, n.blas, COUNT(*) AS nifer FROM eitemau e JOIN nwyddau n ON e.eitem = n.id GROUP BY e.eitem ORDER BY nifer DESC LIMIT 3
SELECT n.bwyd, n.blas, COUNT(*) AS nifer FROM eitemau e JOIN nwyddau n ON e.eitem = n.id GROUP BY e.eitem ORDER BY nifer DESC LIMIT 3
SELECT d.id_cwsmer FROM derbynebau d JOIN eitemau e ON e.derbynneb = d.rhif_derbynneb JOIN nwyddau n ON n.id = e.eitem GROUP BY d.id_cwsmer HAVING SUM(n.pris) > 150
SELECT d.id_cwsmer FROM derbynebau d JOIN eitemau e ON e.derbynneb = d.rhif_derbynneb JOIN nwyddau n ON n.id = e.eitem GROUP BY d.id_cwsmer HAVING SUM(n.pris) > 150
SELECT d.id_cwsmer FROM derbynebau d JOIN eitemau e ON e.derbynneb = d.rhif_derbynneb JOIN nwyddau n ON n.id = e.eitem GROUP BY d.id_cwsmer HAVING AVG(n.pris) > 5
SELECT d.id_cwsmer FROM derbynebau d JOIN eitemau e ON e.derbynneb = d.rhif_derbynneb JOIN nwyddau n ON n.id = e.eitem GROUP BY d.id_cwsmer HAVING AVG(n.pris) > 5
SELECT dyddiad FROM derbynebau d JOIN eitemau e ON e.derbynneb = d.rhif_derbynneb JOIN nwyddau n ON n.id = e.eitem GROUP BY d.dyddiad HAVING SUM(n.pris) > 100
SELECT d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id GROUP BY d.dyddiad HAVING SUM(n.pris) > 100
SELECT COUNT(*) FROM "gyrrwr"
SELECT COUNT(*) FROM "gyrrwr"
SELECT gwneuthuriad, COUNT(*) FROM gyrrwr WHERE CAST(pwyntiau AS NUMBER) > 150 GROUP BY gwneuthuriad
SELECT gwneuthuriad, COUNT(*) FROM "gyrrwr" WHERE CAST("pwyntiau" AS NUMBER) > 150 GROUP BY gwneuthuriad
SELECT gwneuthuriad, AVG(oedran) AS oedran_cyfartalog FROM gyrrwr GROUP BY gwneuthuriad
SELECT AVG(oedran) AS oedran_cyfartalog, gwneuthuriad FROM gyrrwr GROUP BY gwneuthuriad
SELECT AVG(lapiau) FROM gyrrwr WHERE oedran < 20
SELECT AVG(lapiau) FROM gyrrwr WHERE oedran < 20
SELECT rheolwr, noddwr FROM tim ORDER BY perchennog_car
SELECT rheolwr, noddwr FROM tim ORDER BY perchennog_car
SELECT gwneuthuriad FROM tim GROUP BY gwneuthuriad HAVING COUNT(*) > 1
SELECT gwneuthuriad FROM tim GROUP BY gwneuthuriad HAVING COUNT(*) > 1
SELECT gwneuthuriad FROM tim WHERE perchennog_car = 'Buddy Arrington'
SELECT gwneuthuriad FROM tim WHERE perchennog_car = 'Buddy Arrington'
SELECT MAX(pwyntiau), MIN(pwyntiau) FROM gyrrwr
SELECT MAX(pwyntiau), MIN(pwyntiau) FROM gyrrwr
SELECT COUNT(*) FROM "gyrrwr" WHERE CAST("pwyntiau" AS NUMBER) < 150
SELECT COUNT(*) FROM "gyrrwr" WHERE CAST("pwyntiau" AS NUMBER) < 150
SELECT gyrrwr FROM gyrrwr ORDER BY oedran ASC
SELECT gyrrwr FROM gyrrwr ORDER BY oedran ASC
SELECT gyrrwr FROM gyrrwr ORDER BY pwyntiau DESC
SELECT gyrrwr FROM gyrrwr ORDER BY pwyntiau DESC
SELECT gyrrwr.gyrrwr, gwlad.gwlad FROM gyrrwr JOIN gwlad ON gyrrwr.gwlad = gwlad.id_gwlad
SELECT g.gyrrwr, gw.gwlad FROM gyrrwr g JOIN gwlad gw ON g.gwlad = gw.id_gwlad
SELECT MAX(CAST(g.pwyntiau AS REAL)) FROM gyrrwr g JOIN gwlad gw ON g.gwlad = gw.id_gwlad WHERE gw.prifddinas = 'Dulyn'
SELECT MAX(g.pwyntiau) FROM gyrrwr g JOIN gwlad gw ON g.gwlad = gw.id_gwlad WHERE gw.prifddinas = 'Dulyn'
SELECT AVG(g.oedran) FROM gyrrwr g JOIN gwlad gw ON g.gwlad = gw.id_gwlad WHERE gw.iaith_frodorol_swyddogol = 'Saesneg'
SELECT AVG(g.oedran) FROM gyrrwr g JOIN gwlad gw ON g.gwlad = gw.id_gwlad WHERE gw.iaith_frodorol_swyddogol = 'Saesneg'
SELECT DISTINCT g.gwlad FROM gwlad g JOIN gyrrwr gy ON g.id_gwlad = gy.gwlad WHERE CAST(gy.pwyntiau AS NUMBER) > 150
SELECT DISTINCT g.gwlad FROM gwlad g JOIN gyrrwr gy ON g.id_gwlad = gy.gwlad WHERE CAST(gy.pwyntiau AS NUMBER) > 150
SELECT g2.prifddinas FROM gyrrwr g1 JOIN gwlad g2 ON g1.gwlad = g2.id_gwlad ORDER BY CAST(g1.pwyntiau AS REAL) DESC LIMIT 1
SELECT g2.prifddinas FROM gyrrwr g1 JOIN gwlad g2 ON g1.gwlad = g2.id_gwlad ORDER BY CAST(g1.pwyntiau AS REAL) DESC LIMIT 1
SELECT gwneuthuriad, COUNT(*) AS nifer_gyrwyr FROM gyrrwr GROUP BY gwneuthuriad
SELECT gwneuthuriad, COUNT(*) AS nifer_gyrwyr FROM gyrrwr GROUP BY gwneuthuriad
SELECT gwneuthuriad FROM gyrrwr GROUP BY gwneuthuriad ORDER BY COUNT(*) DESC LIMIT 1
SELECT gwneuthuriad FROM gyrrwr GROUP BY gwneuthuriad ORDER BY COUNT(*) DESC LIMIT 1
SELECT gwneuthuriad FROM gyrrwr GROUP BY gwneuthuriad HAVING COUNT(*) >= 3
SELECT gwneuthuriad FROM gyrrwr GROUP BY gwneuthuriad HAVING COUNT(*) >= 3
SELECT tim FROM tim WHERE id_tim NOT IN (SELECT id_tim FROM gyrrwr_tim)
SELECT * FROM tim WHERE id_tim NOT IN (SELECT id_tim FROM gyrrwr_tim)
SELECT g.gwlad FROM gwlad g JOIN gyrrwr gy ON g.id_gwlad = gy.gwlad WHERE gy.gwneuthuriad = 'Dodge' INTERSECT SELECT g.gwlad FROM gwlad g JOIN gyrrwr gy ON g.id_gwlad = gy.gwlad WHERE gy.gwneuthuriad = 'Chevrolet'
SELECT g.gwlad FROM gwlad g WHERE g.id_gwlad IN (SELECT gy.gwlad FROM gyrrwr gy WHERE gy.gwneuthuriad = 'Dodge') AND g.id_gwlad IN (SELECT gy.gwlad FROM gyrrwr gy WHERE gy.gwneuthuriad = 'Chevrolet')
SELECT SUM(CAST("pwyntiau" AS REAL)) AS cyfanswm_pwyntiau, AVG(CAST("pwyntiau" AS REAL)) AS cyfartaledd_pwyntiau FROM "gyrrwr"
SELECT SUM(CAST(pwyntiau AS REAL)) AS cyfanswm_pwyntiau, AVG(CAST(pwyntiau AS REAL)) AS cyfartaledd_pwyntiau FROM gyrrwr
SELECT * FROM gwlad WHERE id_gwlad NOT IN (SELECT gwlad FROM gyrrwr)
SELECT g.gwlad FROM gwlad g WHERE g.id_gwlad NOT IN (SELECT DISTINCT gy.gwlad FROM gyrrwr gy WHERE gy.gwlad IS NOT NULL)
SELECT t.rheolwr, t.noddwr FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim GROUP BY t.id_tim, t.rheolwr, t.noddwr ORDER BY COUNT(gt.id_gyrrwr) DESC LIMIT 1
SELECT t.rheolwr, t.noddwr FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim GROUP BY t.id_tim, t.rheolwr, t.noddwr ORDER BY COUNT(gt.id_gyrrwr) DESC LIMIT 1
SELECT t.rheolwr, t.perchennog_car FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim GROUP BY t.id_tim, t.rheolwr, t.perchennog_car HAVING COUNT(gt.id_gyrrwr) >= 2
SELECT t.rheolwr, t.perchennog_car FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim GROUP BY t.id_tim, t.rheolwr, t.perchennog_car HAVING COUNT(gt.id_gyrrwr) >= 2
SELECT COUNT(*) FROM "sefydliad"
SELECT COUNT(*) FROM "sefydliad"
SELECT "enw" FROM "sefydliad" ORDER BY "enw" ASC
SELECT "enw" FROM "sefydliad" ORDER BY "enw" ASC
SELECT "enw" FROM "sefydliad" ORDER BY "sefydlwyd" ASC
SELECT enw FROM sefydliad ORDER BY sefydlwyd
SELECT "dinas", "talaith" FROM "sefydliad"
SELECT "dinas", "talaith" FROM "sefydliad"
SELECT MAX("cofrestriad"), MIN("cofrestriad") FROM "sefydliad"
SELECT MAX("cofrestriad"), MIN("cofrestriad") FROM "sefydliad"
SELECT "cysylltiad" FROM "sefydliad" WHERE "dinas" != 'Vancouver'
SELECT "cysylltiad" FROM "sefydliad" WHERE "dinas" != 'Vancouver'
SELECT stadiwm FROM sefydliad ORDER BY capasiti DESC
SELECT "stadiwm" FROM "sefydliad" ORDER BY "capasiti" DESC
SELECT stadiwm FROM sefydliad ORDER BY cofrestriad DESC LIMIT 1
SELECT stadiwm FROM sefydliad ORDER BY cofrestriad DESC LIMIT 1
SELECT s.enw, p.llysenw FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad
SELECT s.enw, p.llysenw FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad
SELECT p.llysenw FROM pencampwriaeth p JOIN sefydliad s ON p.id_sefydliad = s.id_sefydliad ORDER BY s.cofrestriad ASC LIMIT 1
SELECT p.llysenw FROM pencampwriaeth p JOIN sefydliad s ON p.id_sefydliad = s.id_sefydliad ORDER BY s.cofrestriad ASC LIMIT 1
SELECT s.enw FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad ORDER BY p.nifer_pencampwriaethau DESC
SELECT s.enw FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad ORDER BY p.nifer_pencampwriaethau DESC
SELECT s.enw FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad WHERE p.nifer_pencampwriaethau >= 1
SELECT s.enw FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad WHERE p.nifer_pencampwriaethau >= 1
SELECT SUM(p.nifer_pencampwriaethau) FROM pencampwriaeth p JOIN sefydliad s ON p.id_sefydliad = s.id_sefydliad WHERE s.cysylltiad = 'Cyhoeddus'
SELECT SUM(p.nifer_pencampwriaethau) FROM pencampwriaeth p JOIN sefydliad s ON p.id_sefydliad = s.id_sefydliad WHERE s.cysylltiad = 'Cyhoeddus'
SELECT "cysylltiad", COUNT(*) AS nifer FROM "sefydliad" GROUP BY "cysylltiad"
SELECT "cysylltiad", COUNT(*) FROM "sefydliad" GROUP BY "cysylltiad"
SELECT "cysylltiad" FROM "sefydliad" GROUP BY "cysylltiad" ORDER BY COUNT(*) DESC LIMIT 1
SELECT "cysylltiad" FROM "sefydliad" GROUP BY "cysylltiad" ORDER BY COUNT(*) DESC LIMIT 1
SELECT sefydlwyd FROM sefydliad GROUP BY sefydlwyd HAVING COUNT(*) > 1
SELECT sefydlwyd, COUNT(*) AS nifer FROM sefydliad GROUP BY sefydlwyd HAVING COUNT(*) > 1
SELECT p.llysenw FROM pencampwriaeth p JOIN sefydliad s ON p.id_sefydliad = s.id_sefydliad ORDER BY s.capasiti DESC
SELECT p.llysenw FROM pencampwriaeth p JOIN sefydliad s ON p.id_sefydliad = s.id_sefydliad ORDER BY s.capasiti DESC
SELECT SUM(cofrestriad) FROM sefydliad WHERE dinas = 'Vancouver' OR dinas = 'Calgary'
SELECT cofrestriad FROM sefydliad WHERE dinas = 'Vancouver' OR dinas = 'Calgary'
SELECT talaith FROM sefydliad WHERE sefydlwyd < 1920 INTERSECT SELECT talaith FROM sefydliad WHERE sefydlwyd > 1950
SELECT talaith FROM sefydliad WHERE sefydlwyd < 1920 INTERSECT SELECT talaith FROM sefydliad WHERE sefydlwyd > 1950
SELECT COUNT(DISTINCT "talaith") FROM "sefydliad"
SELECT COUNT(DISTINCT "talaith") FROM "sefydliad"
SELECT * FROM "warysau"
SELECT * FROM "warysau"
SELECT DISTINCT b."cynnwys" FROM "bocsys" b JOIN "warysau" w ON b."warws" = w."cod" WHERE w."lleoliad" = 'Efrog Newydd'
SELECT DISTINCT b."cynnwys" FROM "bocsys" b JOIN "warysau" w ON b."warws" = w."cod" WHERE w."lleoliad" = 'Efrog Newydd'
SELECT "cynnwys" FROM "bocsys" WHERE "gwerth" > 150
SELECT cynnwys FROM bocsys WHERE gwerth > 150
SELECT warws, AVG(gwerth) FROM bocsys GROUP BY warws
SELECT w.cod, w.lleoliad, AVG(b.gwerth) AS gwerth_cyfartalog FROM warysau w LEFT JOIN bocsys b ON w.cod = b.warws GROUP BY w.cod, w.lleoliad
SELECT AVG("gwerth") AS gwerth_cyfartalog, SUM("gwerth") AS cyfanswm_gwerth FROM "bocsys"
SELECT AVG("gwerth") AS gwerth_cyfartalog, SUM("gwerth") AS cyfanswm_gwerth FROM "bocsys"
SELECT AVG(capasiti) AS capasiti_cyfartalog, SUM(capasiti) AS cyfanswm_capasiti FROM warysau
SELECT AVG(capasiti) AS capasiti_cyfartalog, SUM(capasiti) AS cyfanswm_capasiti FROM warysau
SELECT "cynnwys", AVG("gwerth") AS gwerth_cyfartalog, MAX("gwerth") AS gwerth_uchaf FROM "bocsys" GROUP BY "cynnwys"
SELECT "cynnwys", AVG("gwerth") AS gwerth_cyfartalog, MAX("gwerth") AS gwerth_uchaf FROM "bocsys" GROUP BY "cynnwys"
SELECT "cynnwys" FROM "bocsys" GROUP BY "cynnwys" ORDER BY SUM("gwerth") DESC LIMIT 1
SELECT cynnwys FROM bocsys ORDER BY gwerth DESC LIMIT 1
SELECT AVG("gwerth") FROM "bocsys"
SELECT AVG("gwerth") FROM "bocsys"
SELECT DISTINCT "cynnwys" FROM "bocsys"
SELECT DISTINCT "cynnwys" FROM "bocsys"
SELECT COUNT(DISTINCT "cynnwys") FROM "bocsys"
SELECT COUNT(DISTINCT "cynnwys") FROM "bocsys"
SELECT DISTINCT "lleoliad" FROM "warysau"
SELECT DISTINCT "lleoliad" FROM "warysau"
SELECT b.cod FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad = 'Chicago' OR w.lleoliad = 'Efrog Newydd'
SELECT b."cod" FROM "bocsys" b JOIN "warysau" w ON b."warws" = w."cod" WHERE w."lleoliad" = 'Chicago' OR w."lleoliad" = 'Efrog Newydd'
SELECT SUM(b.gwerth) FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'Efrog Newydd')
SELECT SUM(b.gwerth) FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad = 'Chicago' OR w.lleoliad = 'Efrog Newydd'
SELECT b."cynnwys" FROM "bocsys" b JOIN "warysau" w ON b."warws" = w."cod" WHERE w."lleoliad" = 'Chicago' INTERSECT SELECT b."cynnwys" FROM "bocsys" b JOIN "warysau" w ON b."warws" = w."cod" WHERE w."lleoliad" = 'Efrog Newydd'
SELECT b."cynnwys" FROM "bocsys" b JOIN "warysau" w ON b."warws" = w."cod" WHERE w."lleoliad" = 'Chicago' INTERSECT SELECT b."cynnwys" FROM "bocsys" b JOIN "warysau" w ON b."warws" = w."cod" WHERE w."lleoliad" = 'Efrog Newydd'
SELECT DISTINCT "cynnwys" FROM "bocsys" WHERE "cynnwys" NOT IN (SELECT "bocsys"."cynnwys" FROM "bocsys" JOIN "warysau" ON "bocsys"."warws" = "warysau"."cod" WHERE "warysau"."lleoliad" = 'Efrog Newydd')
SELECT DISTINCT "cynnwys" FROM "bocsys" WHERE "cynnwys" NOT IN (SELECT DISTINCT b."cynnwys" FROM "bocsys" b JOIN "warysau" w ON b."warws" = w."cod" WHERE w."lleoliad" = 'Efrog Newydd')
SELECT DISTINCT w."lleoliad" FROM "warysau" w JOIN "bocsys" b ON w."cod" = b."warws" WHERE b."cynnwys" = 'Cerrig' AND w."cod" NOT IN ( SELECT b2."warws" FROM "bocsys" b2 WHERE b2."cynnwys" = 'Siswrn' )
SELECT DISTINCT w."lleoliad" FROM "warysau" w JOIN "bocsys" b ON w."cod" = b."warws" WHERE b."cynnwys" = 'Cerrig' AND w."cod" NOT IN ( SELECT b2."warws" FROM "bocsys" b2 WHERE b2."cynnwys" = 'Siswrn' )
SELECT DISTINCT w.* FROM warysau w JOIN bocsys b ON w.cod = b.warws WHERE b.cynnwys IN ('Cerrig', 'Siswrn')
SELECT DISTINCT w.cod, w.lleoliad, w.capasiti FROM warysau w JOIN bocsys b ON w.cod = b.warws WHERE b.cynnwys = 'Cerrig' OR b.cynnwys = 'Siswrn'
SELECT DISTINCT w."lleoliad" FROM "warysau" w JOIN "bocsys" b ON w."cod" = b."warws" WHERE b."cynnwys" IN ('Cerrig', 'Siswrn') GROUP BY w."cod", w."lleoliad" HAVING COUNT(DISTINCT b."cynnwys") = 2
SELECT DISTINCT w."lleoliad" FROM "warysau" w JOIN "bocsys" b ON w."cod" = b."warws" WHERE b."cynnwys" IN ('Cerrig', 'Siswrn') GROUP BY w."cod", w."lleoliad" HAVING COUNT(DISTINCT b."cynnwys") = 2
SELECT cod, cynnwys FROM bocsys ORDER BY gwerth
SELECT cod, cynnwys FROM bocsys ORDER BY gwerth
SELECT cod, cynnwys FROM bocsys ORDER BY gwerth ASC LIMIT 1
SELECT cod, cynnwys FROM bocsys ORDER BY gwerth ASC LIMIT 1
SELECT DISTINCT "cynnwys" FROM "bocsys" WHERE "gwerth" > (SELECT AVG("gwerth") FROM "bocsys")
SELECT DISTINCT "cynnwys" FROM "bocsys" WHERE "gwerth" > (SELECT AVG("gwerth") FROM "bocsys")
SELECT DISTINCT "cynnwys" FROM "bocsys" ORDER BY "cynnwys"
SELECT DISTINCT "cynnwys" FROM "bocsys" ORDER BY "cynnwys" ASC
SELECT cod FROM bocsys WHERE gwerth > (SELECT MAX(gwerth) FROM bocsys WHERE cynnwys = 'Cerrig')
SELECT cod FROM bocsys WHERE gwerth > (SELECT MAX(gwerth) FROM bocsys WHERE cynnwys = 'Cerrig')
SELECT cod, cynnwys FROM bocsys WHERE gwerth > (SELECT MAX(gwerth) FROM bocsys WHERE cynnwys = 'Siswrn')
SELECT cod, cynnwys FROM bocsys WHERE gwerth > (SELECT MAX(gwerth) FROM bocsys WHERE cynnwys = 'Siswrn')
SELECT SUM(b.gwerth) FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.capasiti = (SELECT MAX(capasiti) FROM warysau)
SELECT SUM(b.gwerth) FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.capasiti = (SELECT MAX(capasiti) FROM warysau)
SELECT warws, AVG(gwerth) AS gwerth_cyfartalog FROM bocsys GROUP BY warws HAVING AVG(gwerth) > 150
SELECT warws, AVG(gwerth) AS gwerth_cyfartalog FROM bocsys GROUP BY warws HAVING AVG(gwerth) > 150
SELECT "cynnwys", SUM("gwerth") AS cyfanswm_gwerth, COUNT(*) AS nifer_bocsys FROM "bocsys" GROUP BY "cynnwys"
SELECT cynnwys, SUM(gwerth) AS cyfanswm_gwerth, COUNT(*) AS nifer_bocsys FROM bocsys GROUP BY cynnwys
SELECT "lleoliad", SUM("capasiti") AS cyfanswm_capasiti, AVG("capasiti") AS capasiti_cyfartalog, MAX("capasiti") AS capasiti_uchaf FROM "warysau" GROUP BY "lleoliad"
SELECT "lleoliad", SUM("capasiti") AS cyfanswm_capasiti, AVG("capasiti") AS capasiti_cyfartalog, MAX("capasiti") AS capasiti_uchaf FROM "warysau" GROUP BY "lleoliad"
SELECT SUM("capasiti") FROM "warysau"
SELECT SUM("capasiti") FROM "warysau"
SELECT w.lleoliad, MAX(b.gwerth) AS gwerth_uchaf FROM bocsys b JOIN warysau w ON b.warws = w.cod GROUP BY w.lleoliad
SELECT w.lleoliad, MAX(b.gwerth) AS gwerth_uchaf FROM warysau w JOIN bocsys b ON w.cod = b.warws GROUP BY w.lleoliad
SELECT w.cod, COUNT(b.cod) AS nifer_bocsys FROM warysau w LEFT JOIN bocsys b ON w.cod = b.warws GROUP BY w.cod
SELECT w."cod", w."lleoliad", COUNT(b."cod") AS nifer_bocsys FROM "warysau" w LEFT JOIN "bocsys" b ON w."cod" = b."warws" GROUP BY w."cod", w."lleoliad"
SELECT COUNT(DISTINCT w.lleoliad) FROM warysau w JOIN bocsys b ON w.cod = b.warws WHERE b.cynnwys = 'Cerrig'
SELECT COUNT(DISTINCT warws) FROM bocsys WHERE cynnwys = 'Cerrig'
SELECT bocsys.cod, warysau.lleoliad FROM bocsys JOIN warysau ON bocsys.warws = warysau.cod
SELECT bocsys.cod, warysau.lleoliad FROM bocsys JOIN warysau ON bocsys.warws = warysau.cod
SELECT b."cod" FROM "bocsys" b JOIN "warysau" w ON b."warws" = w."cod" WHERE w."lleoliad" = 'Chicago'
SELECT b.cod FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad = 'Chicago'
SELECT w.cod, w.lleoliad, COUNT(b.cod) AS nifer_bocsys FROM warysau w LEFT JOIN bocsys b ON w.cod = b.warws GROUP BY w.cod, w.lleoliad
SELECT w.cod, w.lleoliad, COUNT(b.cod) AS nifer_bocsys FROM warysau w LEFT JOIN bocsys b ON w.cod = b.warws GROUP BY w.cod, w.lleoliad
SELECT w.cod, w.lleoliad, COUNT(DISTINCT b.cynnwys) AS nifer_mathau_cynnwys FROM warysau w LEFT JOIN bocsys b ON w.cod = b.warws GROUP BY w.cod, w.lleoliad
SELECT w.cod, w.lleoliad, COUNT(DISTINCT b.cynnwys) AS mathau_gwahanol FROM warysau w LEFT JOIN bocsys b ON b.warws = w.cod GROUP BY w.cod, w.lleoliad
SELECT w.cod FROM warysau w JOIN bocsys b ON b.warws = w.cod GROUP BY w.cod, w.capasiti HAVING COUNT(b.cod) > w.capasiti
SELECT w.cod FROM warysau w JOIN bocsys b ON b.warws = w.cod GROUP BY w.cod, w.capasiti HAVING COUNT(b.cod) > w.capasiti
SELECT SUM(b.gwerth) FROM bocsys b WHERE b.warws NOT IN (SELECT w.cod FROM warysau w WHERE w.lleoliad = 'Chicago')
SELECT SUM(b.gwerth) FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad != 'Chicago'
SELECT enw_prifysgol, dinas, talaith FROM prifysgol ORDER BY enw_prifysgol ASC
SELECT enw_prifysgol, dinas, talaith FROM prifysgol ORDER BY enw_prifysgol ASC
SELECT COUNT(*) FROM prifysgol WHERE talaith = 'Illinois' OR talaith = 'Ohio'
SELECT COUNT(*) FROM prifysgol WHERE talaith = 'Illinois' OR talaith = 'Ohio'
SELECT MAX(cofrestriad), AVG(cofrestriad), MIN(cofrestriad) FROM prifysgol
SELECT MAX(cofrestriad), AVG(cofrestriad), MIN(cofrestriad) FROM prifysgol
SELECT enw_tim FROM prifysgol WHERE cofrestriad > (SELECT AVG(cofrestriad) FROM prifysgol)
SELECT enw_tim FROM prifysgol WHERE cofrestriad > (SELECT AVG(cofrestriad) FROM prifysgol)
SELECT DISTINCT cynhadledd_gartref FROM prifysgol
SELECT DISTINCT "cynhadledd_gartref" FROM "prifysgol"
SELECT cynhadledd_gartref, COUNT(*) AS nifer_prifysgolion FROM prifysgol GROUP BY cynhadledd_gartref
SELECT cynhadledd_gartref, COUNT(*) FROM prifysgol GROUP BY cynhadledd_gartref
SELECT talaith FROM prifysgol GROUP BY talaith ORDER BY COUNT(*) DESC LIMIT 1
SELECT talaith FROM prifysgol GROUP BY talaith ORDER BY COUNT(*) DESC LIMIT 1
SELECT cynhadledd_gartref FROM prifysgol GROUP BY cynhadledd_gartref HAVING AVG(cofrestriad) > 2000
SELECT cynhadledd_gartref FROM prifysgol GROUP BY cynhadledd_gartref HAVING AVG(cofrestriad) > 2000
SELECT cynhadledd_gartref FROM prifysgol GROUP BY cynhadledd_gartref ORDER BY SUM(cofrestriad) ASC LIMIT 1
SELECT cynhadledd_gartref FROM prifysgol GROUP BY cynhadledd_gartref ORDER BY MIN(cofrestriad) ASC LIMIT 1
SELECT enw_prif_bwnc, cod_prif_bwnc FROM prif_bwnc ORDER BY cod_prif_bwnc
SELECT enw_prif_bwnc, cod_prif_bwnc FROM prif_bwnc ORDER BY cod_prif_bwnc
SELECT pb.enw_prif_bwnc, spb.safle FROM safle_prif_bwnc spb JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc JOIN prifysgol p ON spb.id_prifysgol = p.id_prifysgol WHERE p.enw_prifysgol = 'Augustana College'
SELECT T1.safle, T3.enw_prif_bwnc FROM safle_prif_bwnc T1 JOIN prifysgol T2 ON T1.id_prifysgol = T2.id_prifysgol JOIN prif_bwnc T3 ON T1.id_prif_bwnc = T3.id_prif_bwnc WHERE T2.enw_prifysgol = 'Augustana College'
SELECT p.enw_prifysgol, p.dinas, p.talaith FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE spb.safle = 1 AND pb.enw_prif_bwnc = 'Cyfrifeg'
SELECT p.enw_prifysgol, p.dinas, p.talaith FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.enw_prif_bwnc = 'Cyfrifeg' AND spb.safle = 1
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol WHERE spb.safle = 1 GROUP BY p.id_prifysgol, p.enw_prifysgol ORDER BY COUNT(*) DESC LIMIT 1
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol WHERE spb.safle = 1 GROUP BY p.id_prifysgol, p.enw_prifysgol ORDER BY COUNT(*) DESC LIMIT 1
SELECT enw_prifysgol FROM prifysgol WHERE id_prifysgol NOT IN (SELECT id_prifysgol FROM safle_prif_bwnc WHERE safle = 1)
SELECT enw_prifysgol FROM prifysgol WHERE id_prifysgol NOT IN (SELECT id_prifysgol FROM safle_prif_bwnc WHERE safle = 1)
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.enw_prif_bwnc = 'Cyfrifeg' INTERSECT SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.enw_prif_bwnc = 'Addysg Drefol'
SELECT p.enw_prifysgol FROM prifysgol p WHERE p.id_prifysgol IN ( SELECT spb.id_prifysgol FROM safle_prif_bwnc spb JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.enw_prif_bwnc = 'Cyfrifeg' ) AND p.id_prifysgol IN ( SELECT spb.id_prifysgol FROM safle_prif_bwnc spb JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.enw_prif_bwnc = 'Addysg Drefol' )
SELECT p.enw_prifysgol, s.safle FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE p.talaith = 'Wisconsin'
SELECT p.enw_prifysgol, s.safle FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE p.talaith = 'Wisconsin'
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol ORDER BY s.pwynt_ymchwil DESC LIMIT 1
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol ORDER BY s.pwynt_ymchwil DESC LIMIT 1
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol ORDER BY s.pwynt_enw_da ASC
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol ORDER BY s.pwynt_enw_da ASC
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.enw_prif_bwnc = 'Cyfrifeg' AND spb.safle <= 3
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.enw_prif_bwnc = 'Cyfrifeg' AND spb.safle <= 3
SELECT SUM(p.cofrestriad) FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE s.safle <= 5
SELECT SUM(p.cofrestriad) FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE s.safle <= 5
SELECT p.enw_prifysgol, s.pwynt_dyfynnu FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE s.pwynt_enw_da >= ( SELECT MIN(top3.pwynt_enw_da) FROM ( SELECT pwynt_enw_da FROM safle_cyffredinol ORDER BY pwynt_enw_da DESC LIMIT 3 ) top3 )
SELECT p.enw_prifysgol, s.pwynt_dyfynnu FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol ORDER BY s.pwynt_enw_da DESC LIMIT 3
SELECT talaith FROM prifysgol WHERE cofrestriad < 3000 GROUP BY talaith HAVING COUNT(*) > 2
SELECT talaith FROM prifysgol WHERE cofrestriad < 3000 GROUP BY talaith HAVING COUNT(*) > 2
SELECT teitl FROM ffilmiau WHERE gradd IS NULL
SELECT teitl FROM ffilmiau WHERE gradd IS NULL
SELECT teitl FROM ffilmiau WHERE gradd = 'G'
SELECT teitl FROM ffilmiau WHERE gradd = 'G'
SELECT f.teitl FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm WHERE s.enw = 'Odeon'
SELECT f.teitl FROM ffilmiau f JOIN sinemau s ON s.ffilm = f.cod WHERE s.enw = 'Odeon'
SELECT f.teitl, s.enw FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod
SELECT f.teitl, s.enw FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod
SELECT COUNT(*) FROM ffilmiau WHERE gradd = 'G'
SELECT COUNT(*) FROM ffilmiau WHERE gradd = 'G'
SELECT COUNT(DISTINCT ffilm) FROM sinemau WHERE ffilm IS NOT NULL
SELECT COUNT(DISTINCT ffilm) FROM sinemau WHERE ffilm IS NOT NULL
SELECT COUNT(DISTINCT ffilm) FROM sinemau WHERE ffilm IS NOT NULL
SELECT COUNT(DISTINCT ffilm) FROM sinemau WHERE ffilm IS NOT NULL
SELECT COUNT(DISTINCT cod) FROM sinemau
SELECT COUNT(DISTINCT "cod") FROM "sinemau"
SELECT gradd FROM ffilmiau WHERE teitl LIKE '%Dinesydd%'
SELECT f.gradd FROM ffilmiau f WHERE f.teitl LIKE '%Dinesydd%'
SELECT sinemau.enw FROM sinemau JOIN ffilmiau ON sinemau.ffilm = ffilmiau.cod WHERE ffilmiau.gradd = 'G' OR ffilmiau.gradd = 'PG'
SELECT sinemau.enw FROM sinemau JOIN ffilmiau ON sinemau.ffilm = ffilmiau.cod WHERE ffilmiau.gradd = 'G' OR ffilmiau.gradd = 'PG'
SELECT f.teitl FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm WHERE s.enw = 'Odeon' OR s.enw = 'Imperial'
SELECT DISTINCT f.teitl FROM ffilmiau f JOIN sinemau s ON s.ffilm = f.cod WHERE s.enw = 'Odeon' OR s.enw = 'Imperial'
SELECT f.teitl FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm WHERE s.enw IN ('Odeon', 'Imperial') GROUP BY f.cod, f.teitl HAVING COUNT(DISTINCT s.enw) = 2
SELECT f.teitl FROM ffilmiau f JOIN sinemau s ON s.ffilm = f.cod WHERE s.enw IN ('Odeon', 'Imperial') GROUP BY f.cod, f.teitl HAVING COUNT(DISTINCT s.enw) = 2
SELECT teitl FROM ffilmiau WHERE cod NOT IN (SELECT ffilm FROM sinemau WHERE enw = 'Odeon')
SELECT teitl FROM ffilmiau WHERE cod NOT IN (SELECT ffilm FROM sinemau WHERE enw = 'Odeon')
SELECT teitl FROM ffilmiau ORDER BY teitl ASC
SELECT teitl FROM ffilmiau ORDER BY teitl ASC
SELECT teitl FROM ffilmiau ORDER BY gradd
SELECT teitl, gradd FROM ffilmiau ORDER BY gradd
SELECT enw FROM sinemau GROUP BY enw ORDER BY COUNT(*) DESC LIMIT 1
SELECT enw FROM sinemau GROUP BY enw ORDER BY COUNT(*) DESC LIMIT 1
SELECT f.teitl FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm GROUP BY f.cod, f.teitl ORDER BY COUNT(*) DESC LIMIT 1
SELECT f.teitl FROM ffilmiau f JOIN sinemau s ON s.ffilm = f.cod GROUP BY f.cod, f.teitl ORDER BY COUNT(*) DESC LIMIT 1
SELECT gradd, COUNT(*) AS nifer FROM ffilmiau GROUP BY gradd
SELECT gradd, COUNT(*) AS nifer FROM ffilmiau GROUP BY gradd
SELECT COUNT(*) FROM ffilmiau WHERE gradd IS NOT NULL
SELECT COUNT(*) FROM ffilmiau WHERE gradd IS NOT NULL
SELECT enw FROM sinemau WHERE ffilm IS NOT NULL
SELECT enw FROM sinemau WHERE ffilm IS NOT NULL
SELECT enw FROM sinemau WHERE ffilm IS NULL
SELECT enw FROM sinemau WHERE ffilm IS NULL
SELECT sinemau.enw FROM sinemau JOIN ffilmiau ON sinemau.ffilm = ffilmiau.cod WHERE ffilmiau.gradd = 'G'
SELECT sinemau.enw FROM sinemau JOIN ffilmiau ON sinemau.ffilm = ffilmiau.cod WHERE ffilmiau.gradd = 'G'
SELECT teitl FROM ffilmiau
SELECT teitl FROM ffilmiau
SELECT DISTINCT "gradd" FROM "ffilmiau"
SELECT DISTINCT "gradd" FROM "ffilmiau"
SELECT * FROM ffilmiau WHERE gradd IS NULL
SELECT * FROM ffilmiau WHERE gradd IS NULL
SELECT teitl FROM ffilmiau WHERE cod NOT IN (SELECT ffilm FROM sinemau WHERE ffilm IS NOT NULL)
SELECT teitl FROM ffilmiau WHERE cod NOT IN (SELECT ffilm FROM sinemau WHERE ffilm IS NOT NULL)
SELECT c.enw FROM pecyn p JOIN cleient c ON p.derbynnydd = c.rhif_cyfrif ORDER BY p.pwysau DESC LIMIT 1
SELECT c.enw FROM cleient c JOIN pecyn p ON c.rhif_cyfrif = p.derbynnydd ORDER BY p.pwysau DESC LIMIT 1
SELECT SUM(p.pwysau) FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE c.enw = 'Leo Wong'
SELECT SUM(p.pwysau) FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE c.enw = 'Leo Wong'
SELECT swydd FROM gweithiwr WHERE enw = 'Amy Wong'
SELECT swydd FROM gweithiwr WHERE enw = 'Amy Wong'
SELECT cyflog, swydd FROM gweithiwr WHERE enw = 'Turanga Leela'
SELECT cyflog, swydd FROM gweithiwr WHERE enw = 'Turanga Leela'
SELECT AVG(cyflog) FROM gweithiwr WHERE swydd = 'intern'
SELECT AVG(cyflog) FROM gweithiwr WHERE swydd = 'intern'
SELECT a.lefel FROM a_chliriad a JOIN gweithiwr g ON a.gweithiwr = g.id_gweithiwr WHERE g.swydd = 'Meddyg'
SELECT a.lefel FROM a_chliriad a JOIN gweithiwr g ON a.gweithiwr = g.id_gweithiwr WHERE g.swydd = 'Meddyg'
SELECT p.rhif_pecyn FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE c.enw = 'Leo Wong'
SELECT COUNT(*) FROM pecyn JOIN cleient ON pecyn.anfonwr = cleient.rhif_cyfrif WHERE cleient.enw = 'Leo Wong'
SELECT p.rhif_pecyn FROM pecyn p JOIN cleient c ON p.derbynnydd = c.rhif_cyfrif WHERE c.enw = 'Leo Wong'
SELECT p.rhif_pecyn FROM pecyn p JOIN cleient c ON p.derbynnydd = c.rhif_cyfrif WHERE c.enw = 'Leo Wong'
SELECT p.* FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif OR p.derbynnydd = c.rhif_cyfrif WHERE c.enw = 'Leo Wong'
SELECT DISTINCT p.rhif_pecyn FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif OR p.derbynnydd = c.rhif_cyfrif WHERE c.enw = 'Leo Wong'
SELECT COUNT(*) FROM pecyn p JOIN cleient anfonwr ON p.anfonwr = anfonwr.rhif_cyfrif JOIN cleient derbynnydd ON p.derbynnydd = derbynnydd.rhif_cyfrif WHERE anfonwr.enw = 'Ogden Wernstrom' AND derbynnydd.enw = 'Leo Wong'
SELECT COUNT(*) FROM pecyn p JOIN cleient anfonwr ON p.anfonwr = anfonwr.rhif_cyfrif JOIN cleient derbynnydd ON p.derbynnydd = derbynnydd.rhif_cyfrif WHERE anfonwr.enw = 'Ogden Wernstrom' AND derbynnydd.enw = 'Leo Wong'
SELECT p.cynnwys FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE c.enw = 'John Zoidfarb'
SELECT p.cynnwys FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE c.enw = 'John Zoidfarb'
SELECT p.rhif_pecyn, p.pwysau FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE c.enw LIKE '%John%' ORDER BY p.pwysau DESC LIMIT 1
SELECT p.rhif_pecyn, p.pwysau FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE c.enw LIKE '%John%' ORDER BY p.pwysau DESC LIMIT 1
SELECT rhif_pecyn, pwysau FROM pecyn ORDER BY pwysau ASC LIMIT 3
SELECT rhif_pecyn, pwysau FROM pecyn ORDER BY pwysau ASC LIMIT 3
SELECT c.enw, COUNT(*) AS nifer_pecynnau FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif GROUP BY p.anfonwr, c.enw ORDER BY nifer_pecynnau DESC LIMIT 1
SELECT c.enw, COUNT(*) AS nifer_pecynnau FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif GROUP BY p.anfonwr, c.enw ORDER BY nifer_pecynnau DESC LIMIT 1
SELECT c.enw, COUNT(*) AS nifer_pecynnau FROM pecyn p JOIN cleient c ON p.derbynnydd = c.rhif_cyfrif GROUP BY p.derbynnydd, c.enw ORDER BY nifer_pecynnau ASC LIMIT 1
SELECT c.enw, COUNT(*) AS nifer FROM pecyn p JOIN cleient c ON p.derbynnydd = c.rhif_cyfrif GROUP BY p.derbynnydd, c.enw ORDER BY nifer ASC LIMIT 1
SELECT c.enw FROM cleient c JOIN pecyn p ON c.rhif_cyfrif = p.anfonwr GROUP BY c.rhif_cyfrif, c.enw HAVING COUNT(*) > 1
SELECT c.enw FROM cleient c JOIN pecyn p ON c.rhif_cyfrif = p.anfonwr GROUP BY c.rhif_cyfrif, c.enw HAVING COUNT(*) > 1
SELECT cyfesurynnau FROM planed WHERE enw = 'Mars'
SELECT cyfesurynnau FROM planed WHERE enw = 'Mars'
SELECT enw, cyfesurynnau FROM planed ORDER BY enw ASC
SELECT enw, cyfesurynnau FROM planed ORDER BY enw ASC
SELECT l.id_llwyth FROM llwyth l JOIN gweithiwr g ON l.rheolwr = g.id_gweithiwr WHERE g.enw = 'Phillip J. Fry'
SELECT l.id_llwyth FROM llwyth l JOIN gweithiwr g ON l.rheolwr = g.id_gweithiwr WHERE g.enw = 'Phillip J Fry'
SELECT dyddiad FROM llwyth
SELECT dyddiad FROM llwyth
SELECT l.id_llwyth FROM llwyth l JOIN planed p ON l.planed = p.id_planed WHERE p.enw = 'Mars'
SELECT l.id_llwyth FROM llwyth l JOIN planed p ON l.planed = p.id_planed WHERE p.enw = 'Mars'
SELECT l.id_llwyth FROM llwyth l JOIN planed p ON l.planed = p.id_planed JOIN gweithiwr g ON l.rheolwr = g.id_gweithiwr WHERE p.enw = 'Mars' AND g.enw = 'Turanga Leela'
SELECT l.id_llwyth FROM llwyth l JOIN planed p ON l.planed = p.id_planed JOIN gweithiwr g ON l.rheolwr = g.id_gweithiwr WHERE p.enw = 'Mars' AND g.enw = 'Turanga Leela'
SELECT l.id_llwyth FROM llwyth l LEFT JOIN planed p ON l.planed = p.id_planed LEFT JOIN gweithiwr g ON l.rheolwr = g.id_gweithiwr WHERE p.enw = 'Mars' OR g.enw = 'Turanga Leela'
SELECT l.id_llwyth FROM llwyth l JOIN planed p ON l.planed = p.id_planed JOIN gweithiwr g ON l.rheolwr = g.id_gweithiwr WHERE p.enw = 'Mars' AND g.enw = 'Turanga Leela'
SELECT p.enw, COUNT(l.id_llwyth) AS cyfanswm_llwythi FROM planed p LEFT JOIN llwyth l ON p.id_planed = l.planed GROUP BY p.id_planed, p.enw
SELECT p.enw, COUNT(l.id_llwyth) AS nifer_llwythi FROM planed p LEFT JOIN llwyth l ON p.id_planed = l.planed GROUP BY p.id_planed, p.enw
SELECT p.enw FROM planed p JOIN llwyth l ON l.planed = p.id_planed GROUP BY p.id_planed, p.enw ORDER BY COUNT(*) DESC LIMIT 1
SELECT p.enw FROM planed p JOIN llwyth l ON l.planed = p.id_planed GROUP BY p.id_planed, p.enw ORDER BY COUNT(*) DESC LIMIT 1
SELECT g.enw, COUNT(l.id_llwyth) AS nifer_llwythi FROM gweithiwr g JOIN llwyth l ON g.id_gweithiwr = l.rheolwr GROUP BY g.id_gweithiwr, g.enw
SELECT g.enw, COUNT(l.id_llwyth) AS nifer_llwythi FROM gweithiwr g JOIN llwyth l ON g.id_gweithiwr = l.rheolwr GROUP BY g.id_gweithiwr, g.enw
SELECT SUM(p.pwysau) FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN planed pl ON l.planed = pl.id_planed WHERE pl.enw = 'Mars'
SELECT SUM(p.pwysau) FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN planed pl ON l.planed = pl.id_planed WHERE pl.enw = 'Mars'
SELECT p.enw, SUM(pe.pwysau) AS cyfanswm_pwysau FROM planed p JOIN llwyth l ON l.planed = p.id_planed JOIN pecyn pe ON pe.llwyth = l.id_llwyth GROUP BY p.id_planed, p.enw
SELECT p.enw, SUM(pe.pwysau) AS cyfanswm_pwysau FROM planed p JOIN llwyth l ON l.planed = p.id_planed JOIN pecyn pe ON pe.llwyth = l.id_llwyth GROUP BY p.id_planed, p.enw
SELECT p.enw FROM planed p JOIN llwyth l ON l.planed = p.id_planed JOIN pecyn pk ON pk.llwyth = l.id_llwyth GROUP BY p.id_planed, p.enw HAVING SUM(pk.pwysau) > 30
SELECT p.enw FROM planed p JOIN llwyth l ON l.planed = p.id_planed JOIN pecyn pk ON pk.llwyth = l.id_llwyth GROUP BY p.id_planed, p.enw HAVING SUM(pk.pwysau) > 30
SELECT p.rhif_pecyn FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN planed pl ON l.planed = pl.id_planed JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE pl.enw = 'Omicron Persei 8' AND c.enw = 'Zapp Brannigan'
SELECT p.rhif_pecyn FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN planed pl ON l.planed = pl.id_planed WHERE c.enw = 'Zapp Brannigan' AND pl.enw = 'Omicron Persei 8'
SELECT p.rhif_pecyn FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN planed pl ON l.planed = pl.id_planed LEFT JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE pl.enw = 'Omicron Persei 8' OR c.enw = 'Zapp Brannigan'
SELECT COUNT(*) FROM pecyn p LEFT JOIN llwyth l ON p.llwyth = l.id_llwyth LEFT JOIN planed pl ON l.planed = pl.id_planed LEFT JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE pl.enw = 'Omicron Persei 8' OR c.enw = 'Zapp Brannigan'
SELECT rhif_pecyn, pwysau FROM pecyn WHERE pwysau BETWEEN 10 AND 30
SELECT rhif_pecyn, pwysau FROM pecyn WHERE pwysau BETWEEN 10 AND 30
SELECT g.enw FROM gweithiwr g WHERE g.id_gweithiwr NOT IN ( SELECT ac.gweithiwr FROM a_chliriad ac JOIN planed p ON ac.planed = p.id_planed WHERE p.enw = 'Mars' )
SELECT g.enw FROM gweithiwr g WHERE g.id_gweithiwr NOT IN ( SELECT ac.gweithiwr FROM a_chliriad ac JOIN planed p ON ac.planed = p.id_planed WHERE p.enw = 'Mars' )
SELECT g.enw FROM gweithiwr g JOIN a_chliriad ac ON g.id_gweithiwr = ac.gweithiwr JOIN planed p ON ac.planed = p.id_planed WHERE p.enw = 'Omega III'
SELECT g.enw FROM gweithiwr g JOIN a_chliriad ac ON g.id_gweithiwr = ac.gweithiwr JOIN planed p ON ac.planed = p.id_planed WHERE p.enw = 'Omega III'
SELECT p.enw FROM planed p JOIN a_chliriad ac ON p.id_planed = ac.planed GROUP BY p.id_planed, p.enw HAVING COUNT(*) = 1
SELECT p.enw FROM planed p JOIN a_chliriad ac ON ac.planed = p.id_planed GROUP BY p.id_planed, p.enw HAVING COUNT(*) = 1
SELECT enw FROM gweithiwr WHERE cyflog BETWEEN 5000 AND 10000
SELECT enw FROM gweithiwr WHERE cyflog BETWEEN 5000 AND 10000
SELECT enw FROM gweithiwr WHERE cyflog > (SELECT AVG(cyflog) FROM gweithiwr) OR cyflog > 5000
SELECT enw FROM gweithiwr WHERE cyflog > (SELECT AVG(cyflog) FROM gweithiwr) OR cyflog > 5000
SELECT COUNT(*) FROM gweithiwr WHERE id_gweithiwr NOT IN (SELECT gweithiwr FROM a_chliriad WHERE planed = (SELECT id_planed FROM planed WHERE enw = 'Mars'))
SELECT COUNT(*) FROM gweithiwr WHERE id_gweithiwr NOT IN (SELECT gweithiwr FROM a_chliriad WHERE planed = (SELECT id_planed FROM planed WHERE enw = 'Mars'))
SELECT COUNT(*) FROM "gem"
SELECT COUNT(*) FROM "gem"
SELECT teitl, datblygwyr FROM gem ORDER BY unedau_a_werthwyd_mewn_miliynau DESC
SELECT teitl, datblygwyr FROM gem ORDER BY unedau_a_werthwyd_mewn_miliynau DESC
SELECT AVG(unedau_a_werthwyd_mewn_miliynau) FROM gem WHERE datblygwyr != 'Nintendo'
SELECT AVG(unedau_a_werthwyd_mewn_miliynau) FROM gem WHERE datblygwyr != 'Nintendo'
SELECT enw_platfform, ardal_farchnad FROM platfform
SELECT enw_platfform, ardal_farchnad FROM platfform
SELECT enw_platfform, id_platfform FROM platfform WHERE safle_lawrlwytho = 1
SELECT enw_platfform, id_platfform FROM platfform WHERE safle_lawrlwytho = 1
SELECT MAX(safler_flwyddyn), MIN(safler_flwyddyn) FROM chwaraewr
SELECT MAX(safler_flwyddyn), MIN(safler_flwyddyn) FROM chwaraewr
SELECT COUNT(*) FROM "chwaraewr" WHERE "safler_flwyddyn" < 3
SELECT COUNT(*) FROM chwaraewr WHERE safler_flwyddyn <= 3
SELECT enw_chwaraewr FROM chwaraewr ORDER BY enw_chwaraewr ASC
SELECT enw_chwaraewr FROM chwaraewr ORDER BY enw_chwaraewr ASC
SELECT enw_chwaraewr, coleg FROM chwaraewr ORDER BY safler_flwyddyn DESC
SELECT enw_chwaraewr, coleg FROM chwaraewr ORDER BY safler_flwyddyn DESC
SELECT c.enw_chwaraewr, c.safle FROM chwaraewr c JOIN chwaraewr_gem cg ON c.id_chwaraewr = cg.id_chwaraewr JOIN gem g ON cg.id_gem = g.id_gem WHERE g.teitl = 'Byd Super Mario'
SELECT c.enw_chwaraewr, c.safle FROM chwaraewr c JOIN chwaraewr_gem cg ON c.id_chwaraewr = cg.id_chwaraewr JOIN gem g ON cg.id_gem = g.id_gem WHERE g.teitl = 'Byd Super Mario'
SELECT DISTINCT T1.datblygwyr FROM gem T1 JOIN chwaraewr_gem T2 ON T1.id_gem = T2.id_gem JOIN chwaraewr T3 ON T2.id_chwaraewr = T3.id_chwaraewr WHERE T3.coleg = "Auburn"
SELECT DISTINCT g.datblygwyr FROM chwaraewr c JOIN chwaraewr_gem cg ON c.id_chwaraewr = cg.id_chwaraewr JOIN gem g ON cg.id_gem = g.id_gem WHERE c.coleg = 'Auburn'
SELECT AVG(g.unedau_a_werthwyd_mewn_miliynau) FROM gem g JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.safle = 'Gard'
SELECT AVG(g.unedau_a_werthwyd_mewn_miliynau) FROM gem g JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.safle = 'Gard'
SELECT g.teitl, p.enw_platfform FROM gem g JOIN platfform p ON g.id_platfform = p.id_platfform
SELECT gem.teitl, platfform.enw_platfform FROM gem JOIN platfform ON gem.id_platfform = platfform.id_platfform
SELECT g.teitl FROM gem g JOIN platfform p ON g.id_platfform = p.id_platfform WHERE p.ardal_farchnad = 'Asia' OR p.ardal_farchnad = 'UDA'
SELECT g.teitl FROM gem g JOIN platfform p ON g.id_platfform = p.id_platfform WHERE p.ardal_farchnad = 'Asia' OR p.ardal_farchnad = 'UDA'
SELECT masnachfraint, COUNT(*) AS nifer_gemau FROM gem GROUP BY masnachfraint
SELECT masnachfraint, COUNT(*) AS nifer_gemau FROM gem GROUP BY masnachfraint
SELECT masnachfraint FROM gem GROUP BY masnachfraint ORDER BY COUNT(*) DESC LIMIT 1
SELECT masnachfraint FROM gem GROUP BY masnachfraint ORDER BY COUNT(*) DESC LIMIT 1
SELECT masnachfraint FROM gem GROUP BY masnachfraint HAVING COUNT(*) >= 2
SELECT masnachfraint FROM gem GROUP BY masnachfraint HAVING COUNT(*) >= 2
SELECT enw_chwaraewr FROM chwaraewr WHERE id_chwaraewr NOT IN (SELECT id_chwaraewr FROM chwaraewr_gem)
SELECT enw_chwaraewr FROM chwaraewr WHERE id_chwaraewr NOT IN (SELECT id_chwaraewr FROM chwaraewr_gem)
SELECT T3.teitl FROM chwaraewr T1 JOIN chwaraewr_gem T2 ON T1.id_chwaraewr = T2.id_chwaraewr JOIN gem T3 ON T2.id_gem = T3.id_gem WHERE T1.coleg = "Oklahoma" INTERSECT SELECT T3.teitl FROM chwaraewr T1 JOIN chwaraewr_gem T2 ON T1.id_chwaraewr = T2.id_chwaraewr JOIN gem T3 ON T2.id_gem = T3.id_gem WHERE T1.coleg = "Auburn"
SELECT DISTINCT g.teitl FROM gem g JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.coleg = 'Oklahoma' OR c.coleg = 'Auburn'
SELECT DISTINCT "masnachfraint" FROM "gem"
SELECT DISTINCT "masnachfraint" FROM "gem"
SELECT teitl FROM gem WHERE id_gem NOT IN (SELECT cg.id_gem FROM chwaraewr_gem cg JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.safle = 'Gard')
SELECT teitl FROM gem WHERE id_gem NOT IN (SELECT cg.id_gem FROM chwaraewr_gem cg JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.safle = 'Gard')
SELECT enw FROM gwasg ORDER BY elw_blynyddol_biliwn DESC
SELECT enw FROM gwasg ORDER BY elw_blynyddol_biliwn DESC
SELECT enw FROM gwasg WHERE elw_blynyddol_biliwn > 15 OR elw_misol_biliwn > 1
SELECT enw FROM gwasg WHERE elw_blynyddol_biliwn > 15 OR elw_misol_biliwn > 1
SELECT AVG(elw_blynyddol_biliwn), MAX(elw_blynyddol_biliwn) FROM gwasg
SELECT enw, AVG(elw_blynyddol_biliwn), MAX(elw_blynyddol_biliwn) FROM gwasg GROUP BY enw
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1
SELECT enw FROM gwasg WHERE elw_misol_biliwn = (SELECT MAX(elw_misol_biliwn) FROM gwasg) OR elw_misol_biliwn = (SELECT MIN(elw_misol_biliwn) FROM gwasg)
SELECT enw FROM gwasg WHERE elw_misol_biliwn = (SELECT MAX(elw_misol_biliwn) FROM gwasg) OR elw_misol_biliwn = (SELECT MIN(elw_misol_biliwn) FROM gwasg)
SELECT COUNT(*) FROM "awdur" WHERE "oedran" < 30
SELECT COUNT(*) FROM awdur WHERE oedran < 30
SELECT rhyw, AVG(oedran) FROM awdur GROUP BY rhyw
SELECT rhyw, AVG(oedran) FROM awdur GROUP BY rhyw
SELECT rhyw, COUNT(*) FROM awdur WHERE oedran > 30 GROUP BY rhyw
SELECT rhyw, COUNT(*) FROM awdur WHERE oedran > 30 GROUP BY rhyw
SELECT teitl FROM llyfr ORDER BY dyddiad_rhyddhau DESC
SELECT teitl FROM llyfr ORDER BY dyddiad_rhyddhau DESC
SELECT cyfres_lyfrau, COUNT(*) AS nifer_llyfrau FROM llyfr GROUP BY cyfres_lyfrau
SELECT cyfres_lyfrau, COUNT(*) AS cyfrifon FROM llyfr GROUP BY cyfres_lyfrau
SELECT teitl, dyddiad_rhyddhau FROM llyfr ORDER BY CAST(REPLACE(swm_gwerthiant, ',', '') AS NUMBER) DESC LIMIT 5
SELECT teitl, dyddiad_rhyddhau FROM llyfr ORDER BY CAST(REPLACE(swm_gwerthiant, ',', '') AS NUMBER) DESC LIMIT 5
SELECT cyfres_lyfrau FROM llyfr WHERE CAST(swm_gwerthiant AS NUMBER) > 1000 INTERSECT SELECT cyfres_lyfrau FROM llyfr WHERE CAST(swm_gwerthiant AS NUMBER) < 500
SELECT cyfres_lyfrau FROM llyfr WHERE CAST(swm_gwerthiant AS NUMBER) > 1000 INTERSECT SELECT cyfres_lyfrau FROM llyfr WHERE CAST(swm_gwerthiant AS NUMBER) < 500
SELECT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur WHERE l.cyfres_lyfrau = 'MM' INTERSECT SELECT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur WHERE l.cyfres_lyfrau = 'LT'
SELECT a.enw FROM awdur a WHERE a.id_awdur IN ( SELECT l.id_awdur FROM llyfr l WHERE l.cyfres_lyfrau = 'MM' ) AND a.id_awdur IN ( SELECT l.id_awdur FROM llyfr l WHERE l.cyfres_lyfrau = 'LT' )
SELECT enw, oedran FROM awdur WHERE id_awdur NOT IN (SELECT id_awdur FROM llyfr)
SELECT enw FROM awdur WHERE id_awdur NOT IN (SELECT id_awdur FROM llyfr)
SELECT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur GROUP BY a.id_awdur, a.enw HAVING COUNT(*) > 1
SELECT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur GROUP BY a.id_awdur, a.enw HAVING COUNT(*) > 1
SELECT l.teitl, a.enw AS enw_awdur, g.enw AS enw_gwasg FROM llyfr l JOIN awdur a ON l.id_awdur = a.id_awdur JOIN gwasg g ON l.id_gwasg = g.id_gwasg ORDER BY CAST(REPLACE(l.swm_gwerthiant, ',', '') AS NUMBER) DESC LIMIT 3
SELECT l.teitl, a.enw AS enw_awdur, g.enw AS enw_gwasg FROM llyfr l JOIN awdur a ON l.id_awdur = a.id_awdur JOIN gwasg g ON l.id_gwasg = g.id_gwasg ORDER BY CAST(REPLACE(l.swm_gwerthiant, ',', '') AS NUMBER) DESC LIMIT 3
SELECT g.enw, SUM(CAST(REPLACE(l.swm_gwerthiant, ',', '') AS REAL)) AS cyfanswm_gwerthiant FROM gwasg g LEFT JOIN llyfr l ON g.id_gwasg = l.id_gwasg GROUP BY g.id_gwasg, g.enw
SELECT g.enw, SUM(CAST(REPLACE(l.swm_gwerthiant, ',', '') AS REAL)) AS cyfanswm_gwerthiant FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg GROUP BY g.id_gwasg, g.enw
SELECT g.enw, COUNT(*) AS nifer_llyfrau FROM llyfr l JOIN gwasg g ON l.id_gwasg = g.id_gwasg WHERE CAST(l.swm_gwerthiant AS NUMBER) > 1000 GROUP BY g.id_gwasg, g.enw
SELECT g.enw, COUNT(l.id_llyfr) AS nifer_llyfrau FROM gwasg g LEFT JOIN llyfr l ON g.id_gwasg = l.id_gwasg AND CAST(l.swm_gwerthiant AS NUMBER) > 1000 GROUP BY g.id_gwasg, g.enw
SELECT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur ORDER BY CAST(REPLACE(l.swm_gwerthiant, ',', '') AS NUMBER) DESC LIMIT 1
SELECT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur ORDER BY CAST(REPLACE(l.swm_gwerthiant, ',', '') AS NUMBER) DESC LIMIT 1
SELECT a.enw, a.rhyw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur GROUP BY a.id_awdur, a.enw, a.rhyw ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.enw, a.rhyw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur GROUP BY a.id_awdur, a.enw, a.rhyw ORDER BY COUNT(*) DESC LIMIT 1
SELECT enw FROM awdur WHERE id_awdur NOT IN (SELECT l.id_awdur FROM llyfr l JOIN gwasg g ON l.id_gwasg = g.id_gwasg WHERE g.enw = 'Accor')
SELECT enw FROM awdur WHERE id_awdur NOT IN (SELECT l.id_awdur FROM llyfr l JOIN gwasg g ON l.id_gwasg = g.id_gwasg WHERE g.enw = 'Accor')
SELECT g.enw, g.elw_blynyddol_biliwn FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg GROUP BY g.id_gwasg, g.enw, g.elw_blynyddol_biliwn HAVING COUNT(*) > 2
SELECT g.enw, g.elw_blynyddol_biliwn FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg GROUP BY g.id_gwasg, g.enw, g.elw_blynyddol_biliwn HAVING COUNT(*) > 2
SELECT COUNT(*) FROM "awduron"
SELECT enw_awdur FROM awduron
SELECT "enw_awdur", "manylion_eraill" FROM "awduron"
SELECT manylion_eraill FROM awduron WHERE enw_awdur = 'Addison Denesik'
SELECT COUNT(*) FROM "dogfennau"
SELECT enw_awdur FROM dogfennau WHERE id_dogfen = 4
SELECT d.enw_awdur FROM dogfennau d WHERE d.enw_dogfen = 'Teithio i Frasil'
SELECT COUNT(*) FROM "dogfennau" WHERE "enw_awdur" = 'Era Kerluke'
SELECT enw_dogfen, disgrifiad_dogfen FROM dogfennau
SELECT id_dogfen, enw_dogfen FROM dogfennau WHERE enw_awdur = 'Bianka Cummings'
SELECT a.enw_awdur, a.manylion_eraill FROM awduron a JOIN dogfennau d ON a.enw_awdur = d.enw_awdur WHERE d.enw_dogfen = 'Teithio i Tsieina'
SELECT a.enw_awdur, COUNT(d.id_dogfen) AS nifer_dogfennau FROM awduron a LEFT JOIN dogfennau d ON a.enw_awdur = d.enw_awdur GROUP BY a.enw_awdur
SELECT enw_awdur FROM dogfennau GROUP BY enw_awdur ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.enw_awdur FROM awduron a JOIN dogfennau d ON a.enw_awdur = d.enw_awdur GROUP BY a.enw_awdur HAVING COUNT(*) >= 2
SELECT COUNT(*) FROM "prosesau_busnes"
SELECT id_proses_nesaf, enw_proses, disgrifiad_proses FROM prosesau_busnes WHERE id_proses = 9
SELECT p2.enw_proses FROM prosesau_busnes p1 JOIN prosesau_busnes p2 ON p1.id_proses_nesaf = p2.id_proses WHERE p1.id_proses = 9
SELECT COUNT(*) FROM "canlyniadau_proses"
SELECT cod_canlyniad_proses, disgrifiad_canlyniad_proses FROM canlyniadau_proses
SELECT disgrifiad_canlyniad_proses FROM canlyniadau_proses WHERE cod_canlyniad_proses = 'gweithio'
SELECT COUNT(*) FROM "statws_proses"
SELECT cod_statws_proses, disgrifiad_statws_proses FROM statws_proses
SELECT disgrifiad_statws_proses FROM statws_proses WHERE cod_statws_proses = 'ct'
SELECT COUNT(*) FROM "staff"
SELECT id_staff, manylion_staff FROM staff
SELECT manylion_staff FROM staff WHERE id_staff = 100
SELECT COUNT(*) FROM "rolau_staff_cyfeirio"
SELECT cod_rol_staff, disgrifiad_rol_staff FROM rolau_staff_cyfeirio
SELECT disgrifiad_rol_staff FROM rolau_staff_cyfeirio WHERE cod_rol_staff = 'HR'
SELECT COUNT(*) FROM "prosesau_dogfennau"
SELECT DISTINCT id_proses FROM prosesau_dogfennau
SELECT id_dogfen FROM dogfennau WHERE id_dogfen NOT IN (SELECT id_dogfen FROM prosesau_dogfennau)
SELECT id_proses FROM prosesau_busnes WHERE id_proses NOT IN (SELECT id_proses FROM prosesau_dogfennau)
SELECT cp.disgrifiad_canlyniad_proses, sp.disgrifiad_statws_proses FROM prosesau_dogfennau pd JOIN canlyniadau_proses cp ON pd.cod_canlyniad_proses = cp.cod_canlyniad_proses JOIN statws_proses sp ON pd.cod_statws_proses = sp.cod_statws_proses WHERE pd.id_dogfen = 0
SELECT pb.enw_proses FROM dogfennau d JOIN prosesau_dogfennau pd ON d.id_dogfen = pd.id_dogfen JOIN prosesau_busnes pb ON pd.id_proses = pb.id_proses WHERE d.enw_dogfen = 'Teithio i Frasil'
SELECT id_proses, COUNT(id_dogfen) FROM prosesau_dogfennau GROUP BY id_proses
SELECT COUNT(*) FROM staff_mewn_prosesau WHERE id_dogfen = 0 AND id_proses = 9
SELECT id_staff, COUNT(*) AS nifer_prosesau FROM staff_mewn_prosesau GROUP BY id_staff
SELECT cod_rol_staff, COUNT(*) AS nifer_prosesau FROM staff_mewn_prosesau GROUP BY cod_rol_staff
SELECT COUNT(DISTINCT cod_rol_staff) FROM staff_mewn_prosesau WHERE id_staff = 3
SELECT COUNT(*) FROM "asiantaethau"
SELECT COUNT(*) FROM "asiantaethau"
SELECT id_asiantaeth, manylion_asiantaeth FROM asiantaethau
SELECT id_asiantaeth, manylion_asiantaeth FROM asiantaethau
SELECT COUNT(*) FROM "cleientiaid"
SELECT COUNT(*) FROM "cleientiaid"
SELECT id_cleient, manylion_cleient FROM cleientiaid
SELECT id_cleient, manylion_cleient FROM cleientiaid
SELECT id_asiantaeth, COUNT(id_cleient) FROM cleientiaid GROUP BY id_asiantaeth
SELECT a.id_asiantaeth, a.manylion_asiantaeth, COUNT(c.id_cleient) AS nifer_cleientiaid FROM asiantaethau a LEFT JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth GROUP BY a.id_asiantaeth, a.manylion_asiantaeth
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth GROUP BY a.id_asiantaeth, a.manylion_asiantaeth ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth GROUP BY a.id_asiantaeth, a.manylion_asiantaeth ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth GROUP BY a.id_asiantaeth, a.manylion_asiantaeth HAVING COUNT(c.id_cleient) >= 2
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth GROUP BY a.id_asiantaeth, a.manylion_asiantaeth HAVING COUNT(c.id_cleient) >= 2
SELECT a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth WHERE c.manylion_cleient = 'Mac'
SELECT a.manylion_asiantaeth FROM cleientiaid c JOIN asiantaethau a ON c.id_asiantaeth = a.id_asiantaeth WHERE c.manylion_cleient = 'Mac'
SELECT c.manylion_cleient, a.manylion_asiantaeth FROM cleientiaid c JOIN asiantaethau a ON c.id_asiantaeth = a.id_asiantaeth
SELECT c.manylion_cleient, a.manylion_asiantaeth FROM cleientiaid c JOIN asiantaethau a ON c.id_asiantaeth = a.id_asiantaeth
SELECT "cod_sic", COUNT(*) AS nifer_cleientiaid FROM "cleientiaid" GROUP BY "cod_sic"
SELECT "cod_sic", COUNT(*) AS nifer_cleientiaid FROM "cleientiaid" GROUP BY "cod_sic"
SELECT id_cleient, manylion_cleient FROM cleientiaid WHERE cod_sic = 'Gwael'
SELECT id_cleient, manylion_cleient FROM cleientiaid WHERE cod_sic = 'Gwael'
SELECT DISTINCT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth
SELECT DISTINCT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth
SELECT id_asiantaeth FROM asiantaethau WHERE id_asiantaeth NOT IN (SELECT id_asiantaeth FROM cleientiaid)
SELECT id_asiantaeth FROM asiantaethau WHERE id_asiantaeth NOT IN (SELECT id_asiantaeth FROM cleientiaid)
SELECT COUNT(*) FROM "anfonebau"
SELECT COUNT(*) FROM "anfonebau"
SELECT id_anfoneb, statws_anfoneb, manylion_anfoneb FROM anfonebau
SELECT id_anfoneb, statws_anfoneb, manylion_anfoneb FROM anfonebau
SELECT id_cleient, COUNT(*) AS nifer_anfonebau FROM anfonebau GROUP BY id_cleient
SELECT "id_cleient", COUNT(*) AS "nifer_anfonebau" FROM "anfonebau" GROUP BY "id_cleient"
SELECT c.id_cleient, c.manylion_cleient FROM cleientiaid c JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient, c.manylion_cleient ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.id_cleient, c.manylion_cleient FROM cleientiaid c JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient, c.manylion_cleient ORDER BY COUNT(*) DESC LIMIT 1
SELECT id_cleient FROM anfonebau GROUP BY id_cleient HAVING COUNT(*) >= 2
SELECT id_cleient FROM anfonebau GROUP BY id_cleient HAVING COUNT(*) >= 2
SELECT statws_anfoneb, COUNT(*) AS nifer_anfonebau FROM anfonebau GROUP BY statws_anfoneb
SELECT statws_anfoneb, COUNT(*) AS nifer FROM anfonebau GROUP BY statws_anfoneb
SELECT statws_anfoneb FROM anfonebau GROUP BY statws_anfoneb ORDER BY COUNT(*) DESC LIMIT 1
SELECT statws_anfoneb FROM anfonebau GROUP BY statws_anfoneb ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.statws_anfoneb, a.manylion_anfoneb, c.id_cleient, c.manylion_cleient, ag.id_asiantaeth, ag.manylion_asiantaeth FROM anfonebau a JOIN cleientiaid c ON a.id_cleient = c.id_cleient JOIN asiantaethau ag ON c.id_asiantaeth = ag.id_asiantaeth
SELECT a.statws_anfoneb, a.manylion_anfoneb, c.id_cleient, c.manylion_cleient, ag.id_asiantaeth, ag.manylion_asiantaeth FROM anfonebau a JOIN cleientiaid c ON a.id_cleient = c.id_cleient JOIN asiantaethau ag ON c.id_asiantaeth = ag.id_asiantaeth
SELECT DISTINCT "math_cyfarfod", "manylion_eraill" FROM "cyfarfodydd"
SELECT "math_cyfarfod", "manylion_eraill" FROM "cyfarfodydd"
SELECT canlyniad_cyfarfod, pwrpas_cyfarfod FROM cyfarfodydd
SELECT canlyniad_cyfarfod, pwrpas_cyfarfod FROM cyfarfodydd
SELECT t.id_taliad, t.manylion_taliad FROM taliadau t JOIN anfonebau a ON t.id_anfoneb = a.id_anfoneb WHERE a.statws_anfoneb = 'Gweithio'
SELECT t.id_taliad, t.manylion_taliad FROM taliadau t JOIN anfonebau a ON t.id_anfoneb = a.id_anfoneb WHERE a.statws_anfoneb = 'Gweithio'
SELECT a.id_anfoneb, a.statws_anfoneb FROM anfonebau a WHERE a.id_anfoneb NOT IN (SELECT t.id_anfoneb FROM taliadau t)
SELECT a.id_anfoneb, a.statws_anfoneb FROM anfonebau a WHERE a.id_anfoneb NOT IN (SELECT t.id_anfoneb FROM taliadau t)
SELECT COUNT(*) FROM "taliadau"
SELECT COUNT(*) FROM "taliadau"
SELECT id_taliad, id_anfoneb, manylion_taliad FROM taliadau
SELECT id_taliad, id_anfoneb, manylion_taliad FROM taliadau
SELECT DISTINCT a.id_anfoneb, a.statws_anfoneb FROM anfonebau a JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb
SELECT DISTINCT a.id_anfoneb, a.statws_anfoneb FROM anfonebau a JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb
SELECT a.id_anfoneb, COUNT(t.id_taliad) AS nifer_taliadau FROM anfonebau a LEFT JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb GROUP BY a.id_anfoneb
SELECT id_anfoneb, COUNT(*) AS nifer_taliadau FROM taliadau GROUP BY id_anfoneb
SELECT a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb FROM anfonebau a JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb GROUP BY a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb FROM anfonebau a JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb GROUP BY a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(*) FROM "staff"
SELECT COUNT(*) FROM "staff"
SELECT id_asiantaeth, COUNT(*) AS nifer_staff FROM staff GROUP BY id_asiantaeth
SELECT id_asiantaeth, COUNT(*) AS nifer_staff FROM staff GROUP BY id_asiantaeth
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN staff s ON a.id_asiantaeth = s.id_asiantaeth GROUP BY a.id_asiantaeth, a.manylion_asiantaeth ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN staff s ON a.id_asiantaeth = s.id_asiantaeth GROUP BY a.id_asiantaeth, a.manylion_asiantaeth ORDER BY COUNT(*) DESC LIMIT 1
SELECT "canlyniad_cyfarfod", COUNT(*) AS nifer_cyfarfodydd FROM "cyfarfodydd" GROUP BY "canlyniad_cyfarfod"
SELECT "canlyniad_cyfarfod", COUNT(*) AS "nifer" FROM "cyfarfodydd" GROUP BY "canlyniad_cyfarfod"
SELECT id_cleient, COUNT(*) AS nifer_cyfarfodydd FROM cyfarfodydd GROUP BY id_cleient
SELECT "id_cleient", COUNT(*) AS "nifer_cyfarfodydd" FROM "cyfarfodydd" GROUP BY "id_cleient"
SELECT id_cleient, math_cyfarfod, COUNT(*) AS nifer_cyfarfodydd FROM cyfarfodydd GROUP BY id_cleient, math_cyfarfod
SELECT "math_cyfarfod", COUNT(*) AS "nifer" FROM "cyfarfodydd" GROUP BY "math_cyfarfod"
SELECT c.id_cyfarfod, c.canlyniad_cyfarfod, c.math_cyfarfod, cl.manylion_cleient FROM cyfarfodydd c JOIN cleientiaid cl ON c.id_cleient = cl.id_cleient
SELECT cyfarfodydd.id_cyfarfod, cyfarfodydd.canlyniad_cyfarfod, cyfarfodydd.math_cyfarfod, cleientiaid.manylion_cleient FROM cyfarfodydd JOIN cleientiaid ON cyfarfodydd.id_cleient = cleientiaid.id_cleient
SELECT id_cyfarfod, COUNT(id_staff) FROM staff_mewn_cyfarfodydd GROUP BY id_cyfarfod
SELECT id_cyfarfod, COUNT(id_staff) AS nifer_staff FROM staff_mewn_cyfarfodydd GROUP BY id_cyfarfod
SELECT id_staff, COUNT(*) AS nifer_cyfarfodydd FROM staff_mewn_cyfarfodydd GROUP BY id_staff ORDER BY COUNT(*) ASC LIMIT 1
SELECT id_staff FROM staff_mewn_cyfarfodydd GROUP BY id_staff ORDER BY COUNT(*) ASC LIMIT 1
SELECT COUNT(DISTINCT id_staff) FROM staff_mewn_cyfarfodydd
SELECT COUNT(DISTINCT id_staff) FROM staff_mewn_cyfarfodydd
SELECT COUNT(*) FROM staff WHERE id_staff NOT IN (SELECT id_staff FROM staff_mewn_cyfarfodydd)
SELECT COUNT(*) FROM staff WHERE id_staff NOT IN (SELECT id_staff FROM staff_mewn_cyfarfodydd)
SELECT id_cleient, manylion_cleient FROM cleientiaid WHERE id_cleient IN (SELECT id_cleient FROM cyfarfodydd) OR id_cleient IN (SELECT id_cleient FROM anfonebau)
SELECT c.id_cleient, c.manylion_cleient FROM cleientiaid c WHERE c.id_cleient IN (SELECT id_cleient FROM cyfarfodydd) OR c.id_cleient IN (SELECT id_cleient FROM anfonebau)
SELECT s.id_staff, s.manylion_staff FROM staff s JOIN staff_mewn_cyfarfodydd smc ON s.id_staff = smc.id_staff WHERE s.manylion_staff LIKE '%s%' GROUP BY s.id_staff, s.manylion_staff HAVING COUNT(smc.id_cyfarfod) >= 1
SELECT s.id_staff, s.manylion_staff FROM staff s JOIN staff_mewn_cyfarfodydd smc ON s.id_staff = smc.id_staff WHERE s.manylion_staff LIKE '%s%' GROUP BY s.id_staff, s.manylion_staff HAVING COUNT(smc.id_cyfarfod) >= 1
SELECT c.id_cleient, c.cod_sic, c.id_asiantaeth FROM cleientiaid c WHERE c.id_cleient IN ( SELECT id_cleient FROM cyfarfodydd GROUP BY id_cleient HAVING COUNT(*) = 1 ) AND c.id_cleient IN ( SELECT id_cleient FROM anfonebau )
SELECT c.id_cleient, c.cod_sic, c.id_asiantaeth FROM cleientiaid c JOIN cyfarfodydd cy ON c.id_cleient = cy.id_cleient WHERE c.id_cleient IN (SELECT id_cleient FROM anfonebau) GROUP BY c.id_cleient, c.cod_sic, c.id_asiantaeth HAVING COUNT(*) = 1
SELECT c.dyddiad_ac_amser_dechrau, c.dyddiad_ac_amser_gorffen, cl.manylion_cleient, s.manylion_staff FROM cyfarfodydd c JOIN cleientiaid cl ON c.id_cleient = cl.id_cleient JOIN staff_mewn_cyfarfodydd smc ON c.id_cyfarfod = smc.id_cyfarfod JOIN staff s ON smc.id_staff = s.id_staff
SELECT c.dyddiad_ac_amser_dechrau, c.dyddiad_ac_amser_gorffen, cl.manylion_cleient, s.manylion_staff FROM cyfarfodydd c JOIN cleientiaid cl ON c.id_cleient = cl.id_cleient JOIN staff_mewn_cyfarfodydd smc ON c.id_cyfarfod = smc.id_cyfarfod JOIN staff s ON smc.id_staff = s.id_staff
