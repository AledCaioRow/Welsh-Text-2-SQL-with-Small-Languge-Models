SELECT COUNT(*) FROM clwb
SELECT COUNT(*) FROM clwb
SELECT enw FROM clwb ORDER BY id_clwb ASC
SELECT DISTINCT enw FROM clwb ORDER BY enw
SELECT c.enw AS "clwb enw", c.rheolwr AS "rheolwr", c.capten AS "capten" FROM clwb c
SELECT "rheolwr", "capten" FROM "clwb"
SELECT "enw" FROM "clwb" WHERE "gwneuthurwr" != 'Nike'
SELECT DISTINCT c.enw FROM clwb c LEFT JOIN chwaraewr w ON c.id_clwb = w.id_clwb AND w.gwneuthurwr = 'Nike' WHERE w.id_chwaraewr IS NULL
SELECT enw FROM chwaraewr ORDER BY nifer_buddugoliaethau DESC
SELECT enw, nifer_buddugoliaethau FROM chwaraewr ORDER BY nifer_buddugoliaethau DESC
SELECT enw FROM chwaraewr WHERE enillion = (SELECT MAX(enillion) FROM chwaraewr)
SELECT enw FROM chwaraewr WHERE enillion = (SELECT MAX(enillion) FROM chwaraewr)
SELECT DISTINCT c.gwlad FROM chwaraewr c WHERE c.enillion > 1200000
SELECT DISTINCT c.gwlad FROM chwaraewr c WHERE c.enillion > 1200000
SELECT c.gwlad FROM chwaraewr c JOIN ( SELECT id_chwaraewr, gwlad, enillion FROM chwaraewr WHERE nifer_buddugoliaeth > 2 GROUP BY id_chwaraewr, gwlad ORDER BY enillion DESC LIMIT 1 ) top ON c.id_chwaraewr = top.id_chwaraewr
SELECT c.gwlad FROM chwaraewr c WHERE c.nifer_buddugoliaeth > 2 GROUP BY c.id_chwaraewr, c.gwlad HAVING SUM(c.nifer_buddugoliaeth) = (SELECT MAX(nifer_buddugoliaeth) FROM chwaraewr)
SELECT c.enw AS enw_clwb, ch.enw AS enw_chwaraewr FROM chwaraewr ch JOIN clwb c ON ch.id_clwb = c.id_clwb
SELECT c.enw AS "clwb_enw", ch.enw AS "chwaraewr_enw" FROM clwb c JOIN chwaraewr ch ON c.id_clwb = ch.id_clwb
SELECT DISTINCT c.enw FROM clwb c JOIN chwaraewr w ON c.id_clwb = w.id_clwb WHERE w.nifer_buddugoliaeth > 2
SELECT DISTINCT c.enw FROM clwb c JOIN chwaraewr w ON c.id_clwb = w.id_clwb WHERE w.nifer_buddugoliaethau > 2
SELECT c.enw FROM chwaraewr c JOIN clwb cl ON c.id_clwb = cl.id_clwb WHERE cl.rheolwr = 'Sam Allardyce'
SELECT c.enw FROM chwaraewr c JOIN clwb cl ON c.id_clwb = cl.id_clwb WHERE cl.rheolwr = 'Sam Allardyce'
SELECT c.enw FROM clwb c JOIN chwaraewr w ON c.id_clwb = w.id_clwb GROUP BY c.id_clwb, c.enw ORDER BY (SELECT AVG(enillion) FROM chwaraewr WHERE id_clwb = c.id_clwb) DESC
SELECT c.enw, SUM(cw.enillion) AS total_enillion FROM clwb c JOIN chwaraewr cw ON c.id_clwb = cw.id_clwb GROUP BY c.id_clwb, c.enw ORDER BY total_enillion DESC
SELECT c.gwneuthurwr, COUNT(c.id_clwb) AS nifer_clwb FROM chwaraewr c GROUP BY c.gwneuthurwr HAVING COUNT(c.id_clwb) > 1
SELECT COUNT(DISTINCT c.id_clwb) AS num_clubs_per_technician FROM clwb c JOIN chwaraewr ch ON c.id_clwb = ch.id_clwb GROUP BY ch.gwneuthurwr
SELECT c.gwneuthurwr, COUNT(c.id_clwb) AS nifer_clybiau FROM chwaraewr c JOIN clwb c2 ON c.id_clwb = c2.id_clwb GROUP BY c.gwneuthurwr, c.id_clwb HAVING COUNT(c.id_clwb) = (SELECT MAX(nifer) FROM ( SELECT COUNT(id_clwb) AS nifer FROM chwaraewr c GROUP BY c.gwneuthurwr )) ORDER BY nifer_clybiau DESC LIMIT 1
SELECT c.gwneuthurwr, COUNT(c.id_clwb) AS cyffredinol FROM clwb c JOIN chwaraewr ch ON c.id_clwb = ch.id_clwb GROUP BY c.gwneuthurwr ORDER BY cyffredinol DESC LIMIT 1
SELECT c."gwneuthurwr" AS "Gwneuthurwr" FROM "chwaraewr" c JOIN "clwb" cl ON c."id_clwb" = cl."id_clwb" GROUP BY c."id_chwaraewr", c."gwneuthurwr" HAVING COUNT(DISTINCT cl."id_clwb") > 1
SELECT gwneuthurwr, COUNT(id_clwb) as clwb_count FROM chwaraewr GROUP BY gwneuthurwr HAVING COUNT(id_clwb) > 1
SELECT DISTINCT c.gwlad FROM chwaraewr c JOIN clwb cl ON c.id_clwb = cl.id_clwb WHERE c.id_clwb IN ( SELECT id_clwb FROM chwaraewr GROUP BY id_clwb HAVING COUNT(*) > 1 )
SELECT DISTINCT gwlad FROM chwaraewr WHERE id_clwb IN ( SELECT id_clwb FROM chwaraewr GROUP BY id_clwb HAVING COUNT(DISTINCT gwlad) > 1 )
SELECT "enw" FROM "clwb" WHERE NOT EXISTS (SELECT 1 FROM "chwaraewr" WHERE "chwaraewr"."id_clwb" = "clwb"."id_clwb")
SELECT "enw" FROM "clwb" WHERE NOT EXISTS (SELECT 1 FROM "chwaraewr" WHERE "chwaraewr"."id_clwb" = "clwb"."id_clwb")
SELECT DISTINCT c.gwlad FROM chwaraewr c WHERE c.enillion > 1400000 UNION SELECT DISTINCT c.gwlad FROM chwaraewr c WHERE c.enillion < 1100000
SELECT c.gwlad FROM chwaraewr c WHERE c.enillion > 1400000 OR c.enillion < 1100000 GROUP BY c.gwlad HAVING COUNT(DISTINCT c.id_clwb) > 0
SELECT DISTINCT gwlad FROM chwaraewr
SELECT DISTINCT COUNT(DISTINCT c.gwlad) AS faint_wledydd FROM chwaraewr c GROUP BY c.gwlad
SELECT enillion FROM chwaraewr WHERE gwlad IN ('Awstralia', 'Zimbabwe')
SELECT enillion FROM chwaraewr WHERE gwlad IN ('Awstralia', 'Zimbabwe')
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cyntaf_cwsmer, cwsmeriaid.cyfenw_cwsmer FROM cwsmeriaid JOIN archebion ON cwsmeriaid.id_cwsmer = archebion.id_cwsmer GROUP BY cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cyntaf_cwsmer, cwsmeriaid.cyfenw_cwsmer HAVING COUNT(DISTINCT archebion.id_cwsmer) > 2 AND EXISTS ( SELECT 1 FROM dulliau_talu_cwsmer JOIN cwsmeriaid ON dulliau_talu_cwsmer.id_cwsmer = cwsmeriaid.id_cwsmer GROUP BY cwsmeriaid.id_cwsmer HAVING COUNT(DISTINCT dulliau_talu_cwsmer.cod_dull_talu) >= 3 )
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.cod_rhyw, cwsmeriaid.enw_cyntaf_cwsmer, cwsmeriaid.cyfenw_cwsmer FROM cwsmeriaid JOIN archebion ON cwsmeriaid.id_cwsmer = archebion.id_cwsmer JOIN eitemau_llwyth ON archebion.id_archeb = eitemau_llwyth.id_eitem_archeb JOIN llwythi ON eitemau_llwyth.id_eitem_archeb = eitemau_llwyth.id_eitem_archeb JOIN eitemau_archeb ON eitemau_llwyth.id_eitem_archeb = eitemau_archeb.id_eitem_archeb WHERE archebion.id_cwsmer IN ( SELECT id_cwsmer FROM archebion GROUP BY id_cwsmer HAVING COUNT(DISTINCT id_archeb) > 1 ) AND EXISTS ( SELECT 1 FROM dulliau_t
SELECT a.id_archeb, a.cod_statws_archeb, (SELECT COUNT(DISTINCT e.id_cynnyrch) FROM eitemau_archeb e WHERE e.id_archeb = a.id_archeb) AS nifer_cynnyrch FROM archebion a WHERE EXISTS (SELECT 1 FROM eitemau_archeb e WHERE e.id_archeb = a.id_archeb)
SELECT a.id_archeb, a.cod_statws_archeb, COUNT(e.id_cynnyrch) AS faint_cynhyrchion, e.id_cynnyrch FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb GROUP BY a.id_archeb, a.cod_statws_archeb, e.id_cynnyrch ORDER BY a.id_archeb
SELECT DISTINCT a.dyddiad_gosod_archeb FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb GROUP BY a.id_archeb, a.dyddiad_gosod_archeb HAVING COUNT(e.id_eitem_archeb) > 1 OR a.dyddiad_gosod_archeb = (SELECT MIN(dyddiad_gosod_archeb) FROM archebion)
SELECT DISTINCT a.dyddiad_gosod_archeb FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb GROUP BY a.id_archeb, a.dyddiad_gosod_archeb HAVING COUNT(e.id_eitem_archeb) > 1 ORDER BY a.dyddiad_gosod_archeb ASC
SELECT c.enw_cyntaf_cwsmer, c.llythyren_ganol_cwsmer, c.cyfenw_cysmer FROM cwsmeriaid c WHERE c.id_cwsmer NOT IN ( SELECT DISTINCT a.id_cwsmer FROM archebion a WHERE a.cod_statws_archeb NOT LIKE '%gwna%' )
SELECT c.cyfenw_cwsmer, c.enw_cyntaf_cwsmer, c.llythyren_ganol_cwsmer FROM cwsmeriaid c WHERE c.id_cwsmer NOT IN ( SELECT DISTINCT a.id_cwsmer FROM archebion a )
SELECT c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch, c.lliw_cynnyrch FROM cynhyrchion c LEFT JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch LEFT JOIN archebion a ON e.id_archeb = a.id_archeb GROUP BY c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch, c.lliw_cynnyrch HAVING COUNT(DISTINCT a.id_archeb) < 2
SELECT c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch, c.lliw_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN llwythi l ON a.id_archeb = l.id_archeb WHERE a.cod_statws_archeb NOT IN ('gwnaed', 'cydnodiad', 'cydnodiad_yn_edig') AND l.rhif_olrhain_llwyth IS NOT NULL GROUP BY c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch, c.lliw_cynnyrch HAVING COUNT(DISTINCT a.id_archeb) < 2
SELECT a.id_archeb, a.dyddiad_gosod_archeb FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch GROUP BY a.id_archeb, a.dyddiad_gosod_archeb HAVING COUNT(DISTINCT c.id_cynnyrch) >= 2
SELECT a.id_archeb, a.dyddiad_gosod_archeb FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch GROUP BY a.id_archeb, a.dyddiad_gosod_archeb HAVING COUNT(DISTINCT e.id_cynnyrch) >= 2
SELECT c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch FROM eitemau_archeb e JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch JOIN archebion a ON e.id_archeb = a.id_archeb JOIN llwythi l ON e.id_eitem_archeb = l.id_eitem_archeb JOIN eitemau_llwyth el ON l.id_llwyth = el.id_llwyth GROUP BY c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch HAVING COUNT(DISTINCT l.id_archeb) > (SELECT COUNT(DISTINCT id_archeb) FROM eitemau_archeb GROUP BY id_cynnyrch) ORDER BY COUNT(DISTINCT l.id_archeb) DESC
SELECT c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch JOIN archebion a ON e.id_archeb = a.id_archeb JOIN llwythi l ON a.id_archeb = l.id_archeb JOIN eitemau_llwyth el ON l.id_llwyth = el.id_llwyth JOIN eitemau_archeb e2 ON el.id_eitem_archeb = e2.id_eitem_archeb GROUP BY c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch HAVING COUNT(DISTINCT e2.id_eitem_archeb) > 1 ORDER BY c.id_cynnyrch
SELECT a.id_archeb, SUM(c.pris_cynnyrch) AS swm_pris FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch GROUP BY a.id_archeb ORDER BY swm_pris ASC LIMIT 1
SELECT a.id_archeb, a.dyddiad_gosod_archeb, SUM(e.pris_cynnyrch * COALESCE(COUNT(eitemau_llwyth.id_llwyth), 0)) AS cost_archeb FROM archebion a LEFT JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb AND e.cod_statws_eitem_archeb = 'gwnaed' LEFT JOIN llwythi l ON e.id_eitem_archeb = l.id_eitem_archeb LEFT JOIN eitemau_llwyth eil ON l.id_llwyth = eil.id_llwyth GROUP BY a.id_archeb, a.dyddiad_gosod_archeb ORDER BY cost_archeb ASC LIMIT 1
SELECT cod_dull_talu, COUNT(*) AS dull_talu_cwsmer FROM dulliau_talu_cwsmer JOIN cwsmeriaid ON cwsmeriaid.id_cwsmer = dulliau_talu_cwsmer.id_cwsmer GROUP BY cod_dull_talu ORDER BY dull_talu_cwsmer DESC LIMIT 1
SELECT cod_dull_talu FROM ( SELECT cod_dull_talu, COUNT(*) as count FROM dulliau_talu_cwsmer GROUP BY cod_dull_talu ) ORDER BY count DESC LIMIT 1
SELECT cwsmeriaid.cod_rhyw, COUNT(DISTINCT eitemau_archeb.id_cynnyrch) AS nifer_cynhyrchion FROM eitemau_archeb JOIN archebion ON eitemau_archeb.id_archeb = archebion.id_archeb JOIN llwythi ON archebion.id_cwsmer = llwythi.id_archeb JOIN cwsmeriaid ON llwythi.id_cwsmer = cwsmeriaid.id_cwsmer GROUP BY cwsmeriaid.cod_rhyw HAVING COUNT(DISTINCT eitemau_archeb.id_cynnyrch) > 0 ORDER BY nifer_cynhyrchion DESC
SELECT c.enw_cynnyrch, COUNT(DISTINCT d.cod_dull_talu) AS rhyw_pryfed FROM cynhyrchion c LEFT JOIN dulliau_talu_cwsmer d ON c.id_cynnyrch_rhiant IS NOT NULL LEFT JOIN cwsmeriaid w ON d.id_cwsmer = w.id_cwsmer GROUP BY c.id_cynnyrch, c.enw_cynnyrch HAVING COUNT(DISTINCT d.cod_dull_talu) > 1 ORDER BY c.enw_cynnyrch
SELECT a.id_archeb, a.dyddiad_gosod_archeb FROM archebion a WHERE a.id_cwsmer IN ( SELECT id_cwsmer FROM cwsmeriaid WHERE cod_rhyw IS NOT NULL )
SELECT DISTINCT a.cod_statws_archeb FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch WHERE c.id_cynnyrch_rhiant IS NOT NULL
SELECT c.cyfenw_cwsmer, c.llythyren_ganol_cwsmer, c.enw_cyntaf_cwsmer, d.cod_dull_talu FROM cwsmeriaid c LEFT JOIN dulliau_talu_cwsmer d ON c.id_cwsmer = d.id_cwsmer GROUP BY c.id_cwsmer, c.cyfenw_cwsmer, c.llythyren_ganol_cwsmer, c.enw_cyntaf_cwsmer, d.cod_dull_talu ORDER BY c.cyfenw_cwsmer
SELECT enw_cyntaf_cwsmer, cyfenw_cwsmer, cyfrinair_mewngofnodi, (SELECT COUNT(DISTINCT cod_dull_talu) FROM dulliau_talu_cwsmer WHERE id_cwsmer = cwsmeriaid.id_cwsmer) AS duliau_talu FROM cwsmeriaid ORDER BY enw_cyntaf_cwsmer
SELECT a.cod_statws_anfoneb, a.dyddiad_anfoneb, l.dyddiad_llwyth FROM anfonebau a LEFT JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb ORDER BY a.cod_statws_anfoneb, a.dyddiad_anfoneb, l.dyddiad_llwyth
SELECT a.rhif_anfoneb, a.cod_statws_anfoneb, l.dyddiad_llwyth FROM anfonebau a LEFT JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb ORDER BY a.rhif_anfoneb
SELECT c.enw_cynnyrch, l.dyddiad_llwyth FROM eitemau_llwyth e JOIN eitemau_archeb ea ON e.id_eitem_archeb = ea.id_eitem_archeb JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN llwythi l ON a.id_archeb = l.id_archeb JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch WHERE EXISTS ( SELECT 1 FROM eitemau_llwyth e2 JOIN eitemau_archeb ea2 ON e2.id_eitem_archeb = ea2.id_eitem_archeb JOIN archebion a2 ON ea2.id_archeb = a2.id_archeb JOIN llwythi l2 ON a2.id_archeb = l2.id_archeb WHERE e.id_llwyth = l2.id_llwyth AND l2.dyddiad_llwyth = l
SELECT c.enw_cynnyrch, l.dyddiad_llwyth FROM eitemau_llwyth e JOIN eitemau_archeb ea ON e.id_eitem_archeb = ea.id_eitem_archeb JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch JOIN llwythi l ON e.id_llwyth = l.id_llwyth WHERE a.cod_statws_archeb = 'cludo'
SELECT DISTINCT e.cod_statws_eitem_archeb, l.rhif_olrhain_llwyth FROM eitemau_archeb e JOIN archebion a ON e.id_archeb = a.id_archeb JOIN llwythi l ON a.id_cwsmer = l.id_archeb WHERE e.cod_statws_eitem_archeb IN ('harchebu', 'cludo') ORDER BY e.cod_statws_eitem_archeb, l.rhif_olrhain_llwyth
SELECT DISTINCT e.cod_statws_eitem_archeb, e.rhif_olrhain_llwyth FROM eitemau_llwyth ll JOIN eitemau_archeb e ON ll.id_eitem_archeb = e.id_eitem_archeb JOIN llwythi l ON ll.id_llwyth = l.id_llwyth WHERE l.rhif_anfoneb IN (SELECT rhif_anfoneb FROM anfonebau WHERE cod_statws_anfoneb = 'cludo') AND e.cod_statws_eitem_archeb IN (SELECT cod_statws_eitem_archeb FROM eitemau_archeb WHERE id_archeb IN (SELECT id_archeb FROM archebion WHERE cod_statws_archeb = 'archebu'))
SELECT c.enw_cynnyrch, c.lliw_cynnyrch FROM eitemau_llwyth e JOIN eitemau_archeb ea ON e.id_eitem_archeb = ea.id_eitem_archeb JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN llwythi l ON e.id_llwyth = l.id_llwyth AND l.rhif_anfoneb = (SELECT rhif_anfoneb FROM anfonebau WHERE cod_statws_anfoneb = 'cludo')
SELECT c.enw_cynnyrch, c.lliw_cynnyrch FROM cynhyrchion c JOIN eitemau_llwyth e ON c.id_cynnyrch = e.id_eitem_archeb JOIN llwythi l ON e.id_llwyth = l.id_llwyth
SELECT DISTINCT c.enw_cynnyrch, c.pris_cynnyrch, c.disgrifiad_cynnyrch FROM cynhyrchion c JOIN eitemau_llwyth el ON c.id_cynnyrch = el.id_eitem_archeb JOIN llwythi l ON el.id_llwyth = l.id_llwyth JOIN archebion a ON l.id_archeb = a.id_archeb JOIN cwsmeriaid cs ON a.id_cwsmer = cs.id_cwsmer WHERE cs.enw_mewngofnodi = 'Benyw'
SELECT c.enw_cynnyrch, c.pris_cynnyrch, c.disgrifiad_cynnyrch FROM cynhyrchion c JOIN eitemau_llwyth el ON c.id_cynnyrch = el.id_eitem_archeb JOIN llwythi l ON el.id_llwyth = l.id_llwyth JOIN archebion a ON l.id_archeb = a.id_archeb JOIN cwsmeriaid cs ON a.id_cwsmer = cs.id_cwsmer WHERE cs.enw_cyntaf_cwsmer = 'Benyw'
SELECT a.cod_statws_anfoneb FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb JOIN eitemau_llwyth e ON l.id_llwyth = e.id_llwyth JOIN eitemau_archeb ea ON e.id_eitem_archeb = ea.id_eitem_archeb JOIN archebion ar ON ea.id_archeb = ar.id_archeb WHERE ar.id_archeb NOT IN ( SELECT ar.id_archeb FROM archebion ar JOIN llwythi l ON ar.id_archeb = l.id_archeb WHERE l.rhif_olrhain_llwyth IS NOT NULL ) GROUP BY a.rhif_anfoneb, a.cod_statws_anfoneb HAVING COUNT(DISTINCT ar.id_archeb) = 0
SELECT DISTINCT a.cod_statws_anfoneb FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb JOIN eitemau_llwyth e ON l.id_llwyth = e.id_llwyth JOIN eitemau_archeb ea ON e.id_eitem_archeb = ea.id_eitem_archeb JOIN archebion ar ON ea.id_archeb = ar.id_archeb WHERE ar.dyddiad_gosod_archeb > (SELECT MAX(dyddiad_llwyth) FROM llwythi WHERE id_archeb IN (SELECT id_archeb FROM eitemau_archeb))
SELECT a.id_archeb, a.dyddiad_gosod_archeb, SUM(c.pris_cynnyrch) AS cyfanswm_cost FROM archebion a LEFT JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb LEFT JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch GROUP BY a.id_archeb, a.dyddiad_gosod_archeb
SELECT a.id_archeb, a.dyddiad_gosod_archeb, SUM(e.pris_cynnyrch) AS cyfanswm_swm_dalwyd FROM archebion a LEFT JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb LEFT JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch GROUP BY a.id_archeb, a.dyddiad_gosod_archeb
SELECT COUNT(DISTINCT cwsmeriaid.id_cwsmer) AS "Number of Customers with Arches" FROM cwsmeriaid LEFT JOIN archebion ON cwsmeriaid.id_cwsmer = archebion.id_cwsmer WHERE archebion.id_cwsmer IS NOT NULL
SELECT DISTINCT cwsmeriaid.id_cwsmer FROM cwsmeriaid JOIN archebion ON cwsmeriaid.id_cwsmer = archebion.id_cwsmer WHERE archebion.cod_statws_archeb IS NOT NULL
SELECT COUNT(DISTINCT e.id_eitem_archeb) AS "Cyflawniad o Gyflyrau Eitem" FROM eitemau_archeb e JOIN archebion a ON e.id_archeb = a.id_archeb WHERE a.cod_statws_archeb IN ('gwneud', 'gwneud_dig', 'gwneud_dig_yn_ddig', 'gwneud_dig_yn_ddig_yn_dig')
SELECT DISTINCT e.cod_statws_eitem_archeb FROM eitemau_archeb e JOIN archebion a ON e.id_archeb = a.id_archeb WHERE a.cod_statws_archeb = 'gwahanol'
SELECT COUNT(DISTINCT cod_dull_talu) AS "Faint o ddulliau talu gwahanol" FROM "dulliau_talu_cwsmer"
SELECT COUNT(DISTINCT d.cod_dull_talu) AS "Faint o ddulliau talu gwahanol" FROM "dulliau_talu_cwsmer" d JOIN "cwsmeriaid" c ON d.id_cwsmer = c.id_cwsmer
SELECT "enw_mewngofnodi", "cyfrinair_mewngofnodi" FROM "cwsmeriaid" WHERE "rhif_ffon" LIKE '+12%'
SELECT DISTINCT enw_mewngofnodi, cyfrinair_mewngofnodi FROM cwsmeriaid WHERE rhif_ffon LIKE '12%'
SELECT DISTINCT maint_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE '%Dell%'
SELECT DISTINCT maint_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE '%Dell%'
SELECT c.pris_cynnyrch, c.maint_cynnyrch FROM cynhyrchion c WHERE c.id_cynnyrch_rhiant IS NOT NULL AND c.pris_cynnyrch > ( SELECT AVG(pris_cynnyrch) FROM cynhyrchion WHERE id_cynnyrch_rhiant IS NOT NULL )
SELECT c.enw_cynnyrch, c.pris_cynnyrch, c.maint_cynnyrch FROM cynhyrchion c WHERE c.pris_cynnyrch > ( SELECT AVG(pris_cynnyrch) FROM cynhyrchion )
SELECT "enw_cynnyrch", "pris_cynnyrch", "lliw_cynnyrch" FROM "cynhyrchion" WHERE "id_cynnyrch_rhiant" IS NULL
SELECT COUNT(*) FROM cynhyrchion WHERE id_cynnyrch_rhiant IS NULL
SELECT cwsmeriaid.id_cwsmer FROM cwsmeriaid LEFT JOIN dulliau_talu_cwsmer ON cwsmeriaid.id_cwsmer = dulliau_talu_cwsmer.id_cwsmer WHERE dulliau_talu_cwsmer.id_cwsmer IS NULL
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cyntaf_cwsmer FROM cwsmeriaid LEFT JOIN dulliau_talu_cwsmer ON cwsmeriaid.id_cwsmer = dulliau_talu_cwsmer.id_cwsmer WHERE dulliau_talu_cwsmer.id_cwsmer IS NULL
SELECT DISTINCT "cod_statws_archeb", "dyddiad_gosod_archeb" FROM "archebion" ORDER BY "cod_statws_archeb", "dyddiad_gosod_archeb"
SELECT "cod_statws_archeb", "dyddiad_gosod_archeb" FROM "archebion" ORDER BY "dyddiad_gosod_archeb"
SELECT cwsmeriaid.cyfenw_cwsmer, cwsmeriaid.tref_dinas, cwsmeriaid.sir FROM cwsmeriaid WHERE cwsmeriaid.gwlad = 'UDA'
SELECT cwsmeriaid.cyfeiriad_e_bost, cwsmeriaid.tref_dinas, cwsmeriaid.sir FROM cwsmeriaid WHERE cwsmeriaid.gwlad = 'Unol Daleithiau'
SELECT DISTINCT c.enw_cynnyrch, cws.enw_cyntaf_cwsmer FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN llwythi l ON a.id_cwsmer = l.id_archeb JOIN eitemau_llwyth el ON l.id_llwyth = el.id_llwyth JOIN dulliau_talu_cwsmer dt ON l.id_archeb = dt.id_cwsmer JOIN cwsmeriaid cws ON dt.id_cwsmer = cws.id_cwsmer WHERE c.enw_cynnyrch IS NOT NULL AND cws.enw_cyntaf_cwsmer IS NOT NULL
SELECT DISTINCT c.enw_cyntaf_cwsmer AS enw_cyntaf, c.id_cwsmer AS cwsmer_id FROM cwsmeriaid c JOIN eitemau_llwyth e ON c.id_cwsmer = e.id_eitem_archeb.id_archeb.id_cwsmer JOIN eitemau_archeb ea ON e.id_eitem_archeb = ea.id_eitem_archeb JOIN cynhyrchion cy ON ea.id_cynnyrch = cy.id_cynnyrch GROUP BY c.id_cwsmer, c.enw_cyntaf_cwsmer ORDER BY c.enw_cyntaf_cwsmer
SELECT COUNT(DISTINCT e.id_eitem_archeb) AS "Number of items being auctioned" FROM eitemau_llwyth e JOIN llwythi l ON e.id_llwyth = l.id_llwyth WHERE l.dyddiad_llwyth > (SELECT MAX(dyddiad_anfoneb) FROM anfonebau)
SELECT COUNT(DISTINCT e.id_cynnyrch) AS "Number of Items Transferred" FROM eitemau_llwyth e JOIN eitemau_archeb ea ON e.id_eitem_archeb = ea.id_eitem_archeb JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN llwythi l ON a.id_archeb = l.id_archeb JOIN anfonebau ab ON l.rhif_anfoneb = ab.rhif_anfoneb JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch WHERE ab.cod_statws_anfoneb NOT IN ('gweler', 'cydnodi', 'gweler arall', 'gweler arall arall') AND l.dyddiad_llwyth > (SELECT MAX(dyddiad_anfoneb) FROM anfonebau)
SELECT AVG(pris_cynnyrch) AS pris_cyfartalog FROM cynhyrchion
SELECT AVG(pris_cynnyrch) AS cost_per_item_average FROM cynhyrchion
SELECT AVG(pris_cynnyrch) AS pris_cyfartalog FROM cynhyrchion WHERE id_cynnyrch IN ( SELECT id_cynnyrch FROM eitemau_archeb WHERE cod_statws_eitem_archeb = 'archeb' )
SELECT AVG(pris_cynnyrch) AS cyfartaledd_pris FROM cynhyrchion WHERE id_cynnyrch IN ( SELECT DISTINCT id_cynnyrch FROM eitemau_archeb WHERE cod_statws_eitem_archeb = 'archeb' )
SELECT DISTINCT cyfeiriad_e_bost, tref_dinas, sir FROM cwsmeriaid WHERE id_cwsmer IN ( SELECT DISTINCT id_cwsmer FROM cwsmeriaid GROUP BY id_cwsmer ORDER BY COUNT(id_cwsmer) ASC LIMIT 1 )
SELECT DISTINCT cwsmeriaid.cyfeiriad_e_bost, cwsmeriaid.tref_dinas, cwsmeriaid.sir FROM cwsmeriaid LEFT JOIN archebion ON cwsmeriaid.id_cwsmer = archebion.id_cwsmer LEFT JOIN llwythi ON archebion.id_archeb = llwythi.id_archeb LEFT JOIN eitemau_llwyth ON llwythi.id_llwyth = eitemau_llwyth.id_llwyth LEFT JOIN eitemau_archeb ON eitemau_llwyth.id_eitem_archeb = eitemau_archeb.id_eitem_archeb LEFT JOIN cynhyrchion ON eitemau_archeb.id_cynnyrch = cynhyrchion.id_cynnyrch WHERE cwsmeriaid.cod_rhyw = 'archebu' GROUP BY cwsmeriaid.id_cwsmer, cwsmeriaid.cyfeiriad_e_bost, cwsmeriaid.tref_dinas, c
SELECT a.dyddiad_gosod_archeb FROM archebion a JOIN cwsmeriaid c ON a.id_cwsmer = c.id_cwsmer JOIN dulliau_talu_cwsmer d ON c.id_cwsmer = d.id_cwsmer GROUP BY a.id_archeb, a.dyddiad_gosod_archeb HAVING COUNT(d.id_cwsmer) >= 2 ORDER BY a.dyddiad_gosod_archeb DESC
SELECT DISTINCT a.dyddiad_gosod_archeb FROM archebion a JOIN cwsmeriaid c ON a.id_cwsmer = c.id_cwsmer JOIN dulliau_talu_cwsmer d ON c.id_cwsmer = d.id_cwsmer GROUP BY a.dyddiad_gosod_archeb HAVING COUNT(d.id_cwsmer) >= 2
SELECT "cod_statws_archeb" FROM "archebion" WHERE "cod_statws_archeb" NOT IN ( SELECT DISTINCT "cod_statws_archeb" FROM "archebion" ) ORDER BY COUNT(*) DESC LIMIT 1
SELECT "cod_statws_archeb" FROM "archebion" GROUP BY "cod_statws_archeb" ORDER BY COUNT(*) ASC LIMIT 1
SELECT c.id_cynnyrch, c.disgrifiad_cynnyrch FROM cynhyrchion c JOIN eitemau_llwyth e ON c.id_cynnyrch = e.id_eitem_archeb.id_cynnyrch JOIN llwythi l ON e.id_llwyth = l.id_llwyth JOIN archebion a ON l.id_archeb = a.id_archeb JOIN cwsmeriaid cs ON a.id_cwsmer = cs.id_cwsmer JOIN dulliau_talu_cwsmer dt ON cs.id_cwsmer = dt.id_cwsmer WHERE EXISTS ( SELECT 1 FROM eitemau_llwyth e2 JOIN llwythi l2 ON e2.id_llwyth = l2.id_llwyth JOIN archebion a2 ON l2.id_archeb = a2.id_archeb JOIN cwsmeriaid cs2 ON a2.id_cwsmer = cs2.id_cwsmer JOIN dulliau_talu_cwsmer dt2 ON cs
SELECT c.id_cynnyrch, c.disgrifiad_cynnyrch FROM cynhyrchion c JOIN eitemau_llwyth e ON c.id_cynnyrch = e.id_eitem_archeb.id_cynnyrch JOIN llwythi l ON e.id_llwyth = l.id_llwyth JOIN archebion a ON l.id_archeb = a.id_archeb JOIN cwsmeriaid cs ON a.id_cwsmer = cs.id_cwsmer JOIN dulliau_talu_cwsmer dt ON cs.id_cwsmer = dt.id_cwsmer WHERE EXISTS ( SELECT 1 FROM eitemau_llwyth e2 JOIN llwythi l2 ON e2.id_llwyth = l2.id_llwyth WHERE l2.id_archeb = a.id_archeb AND e2.id_eitem_archeb.id_cynnyrch = c.id_cynnyrch GROUP BY c.id_cynnyrch HAVING COUNT(DISTINCT
SELECT a.rhif_anfoneb, a.dyddiad_anfoneb FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb GROUP BY a.rhif_anfoneb, a.dyddiad_anfoneb HAVING COUNT(l.id_llwyth) >= 2
SELECT a.rhif_anfoneb, a.dyddiad_anfoneb FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb GROUP BY a.rhif_anfoneb, a.dyddiad_anfoneb HAVING COUNT(l.id_llwyth) >= 2
SELECT DISTINCT "rhif_olrhain_llwyth", "dyddiad_llwyth" FROM "llwythi"
SELECT rhif_olrhain_llwyth, dyddiad_llwyth FROM llwythi ORDER BY dyddiad_llwyth
SELECT c.lliw_cynnyrch, c.disgrifiad_cynnyrch, c.maint_cynnyrch FROM cynhyrchion c WHERE c.pris_cynnyrch < (SELECT MAX(pris_cynnyrch) FROM cynhyrchion)
SELECT c.lliw_cynnyrch, c.disgrifiad_cynnyrch, c.maint_cynnyrch FROM cynhyrchion c LEFT JOIN (SELECT MAX(pris_cynnyrch) AS max_pris FROM cynhyrchion) max ON c.pris_cynnyrch <= max.max_pris WHERE c.pris_cynnyrch != (SELECT MAX(pris_cynnyrch) FROM cynhyrchion)
SELECT c.enw FROM cyfarwyddwr c JOIN gweinyddiaeth_cyfarwyddwr g ON c.id_cyfarwyddwr = g.id_cyfarwyddwr JOIN sianel s ON g.id_sianel = s.id_sianel JOIN rhaglen r ON s.id_sianel = r.id_sianel WHERE c.oedran < ( SELECT AVG(oedran) FROM cyfarwyddwr )
SELECT c.enw FROM cyfarwyddwr c JOIN gweinyddiaeth_cyfarwyddwr gc ON c.id_cyfarwyddwr = gc.id_cyfarwyddwr WHERE gc.id_sianel = ( SELECT id_sianel FROM rhaglen WHERE teitl = ( SELECT teitl FROM rhaglen ORDER BY blwyddyn_dechrau DESC LIMIT 1 ) )
SELECT COUNT(DISTINCT s.id_sianel) FROM sianel s WHERE s.rhyngrwyd LIKE '%bbc%'
SELECT COUNT(DISTINCT sianel_ddaearol_ddigidol) AS "Faint o sianeli daearol digidol gwahanol" FROM sianel
SELECT teitl FROM rhaglen ORDER BY blwyddyn_dechrau DESC
SELECT c.enw, COUNT(r.id_rhaglen) AS nifer_raglenni FROM cyfarwyddwr c JOIN gweinyddiaeth_cyfarwyddwr gc ON c.id_cyfarwyddwr = gc.id_cyfarwyddwr JOIN sianel s ON gc.id_sianel = s.id_sianel JOIN rhaglen r ON s.id_sianel = r.id_sianel AND c.id_cyfarwyddwr = r.id_cyfarwyddwr GROUP BY c.id_cyfarwyddwr, c.enw ORDER BY nifer_raglenni DESC LIMIT 1
SELECT c.enw, c.oedran FROM cyfarwyddwr c JOIN ( SELECT id_cyfarwyddwr, COUNT(*) as raglen_cyf FROM rhaglen GROUP BY id_cyfarwyddwr ORDER BY raglen_cyf DESC LIMIT 1 ) r ON c.id_cyfarwyddr = r.id_cyfarwyddwr
SELECT teitl FROM rhaglen WHERE blwyddyn_dechrau = (SELECT MAX(blwyddyn_dechrau) FROM rhaglen)
SELECT s.enw, s.rhyngrwyd FROM sianel s JOIN rhaglen r ON s.id_sianel = r.id_sianel GROUP BY s.id_sianel, s.enw, s.rhyngrwyd HAVING COUNT(r.id_rhaglen) > 1
SELECT s.enw, COUNT(r.id_rhaglen) AS nifer_rhaglen FROM sianel s LEFT JOIN rhaglen r ON s.id_sianel = r.id_sianel GROUP BY s.id_sianel, s.enw
SELECT COUNT(DISTINCT s.id_sianel) AS nifer_sianeli_nad_ynt FROM sianel s LEFT JOIN rhaglen r ON s.id_sianel = r.id_sianel WHERE r.id_rhaglen IS NULL
SELECT c.enw FROM cyfarwyddwr c JOIN rhaglen r ON c.id_cyfarwyddwr = r.id_cyfarwyddwr WHERE r.teitl = 'Dracula'
SELECT s.enw, s.rhyngrwyd FROM sianel s JOIN gweinyddiaeth_cyfarwyddwr gc ON s.id_sianel = gc.id_sianel JOIN cyfarwyddwr c ON gc.id_cyfarwyddwr = c.id_cyfarwyddwr GROUP BY s.id_sianel, s.enw, s.rhyngrwyd HAVING COUNT(gc.id_cyfarwyddwr) = (SELECT MAX(COUNT(*) AS cnt) FROM gweinyddiaeth_cyfarwyddwr gc2)
SELECT c.enw FROM cyfarwyddwr c WHERE c.oedran BETWEEN 30 AND 60
SELECT s.enw FROM sianel s JOIN gweinyddiaeth_cyfarwyddwr gc ON s.id_sianel = gc.id_sianel JOIN cyfarwyddwr c ON gc.id_cyfarwyddwr = c.id_cyfarwyddwr WHERE c.oedran IN (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39) AND NOT EXISTS ( SELECT 1 FROM rhaglen r WHERE r.id_cyfarwyddwr = c.id_cyfarwyddwr AND c.oed
SELECT s.id_sianel, s.enw FROM sianel s LEFT JOIN gweinyddiaeth_cyfarwyddwr gc ON s.id_sianel = gc.id_sianel LEFT JOIN cyfarwyddwr c ON gc.id_cyfarwyddwr = c.id_cyfarwyddwr WHERE c.enw = 'Hank Baskett' OR c.enw IS NULL
SELECT COUNT(*) AS radio_count FROM radio
SELECT trosglwyddydd FROM radio ORDER BY erp_kw
SELECT s.enw_sioe_deledu, sd.dyddiad_darlledu_gwreiddiol FROM sioe_deledu_sianel_dinas sd JOIN sioe_deledu s ON sd.id_sioe_deledu = s.id_sioe_deledu
SELECT "enw_gorsaf" FROM "sianel_dinas" WHERE "cysylltiad" != 'ABC'
SELECT t.trosglwyddydd FROM radio r JOIN radio_sianel_dinas rs ON r.id_radio = rs.id_radio JOIN sianel_dinas s ON rs.id_sianel_dinas = s.id JOIN sioe_deledu_sianel_dinas sd ON s.id = sd.id_sianel_dinas JOIN sioe_deledu d ON sd.id_sioe_deledu = d.id_sioe_deledu WHERE r.erp_kw IN ('150', '30')
SELECT trosglwyddydd FROM radio JOIN radio_sianel_dinas ON radio.id_radio = radio_sianel_dinas.id_radio JOIN sianel_dinas ON radio_sianel_dinas.id_sianel_dinas = sianel_dinas.id WHERE erp_kw = (SELECT MAX(erp_kw) FROM radio)
SELECT SUM(erp_kw) AS "ERP_cyfartalog" FROM radio
SELECT s.dinas, s.yn_eiddo_ers, COUNT(DISTINCT rs.ar_lein) AS nifer_cysylltiadau FROM sianel_dinas s LEFT JOIN radio_sianel_dinas rs ON s.id = rs.id_sianel_dinas GROUP BY s.id, s.dinas, s.yn_eiddo_ers ORDER BY s.yn_eiddo_ers DESC
SELECT cysylltiad, COUNT(*) AS cyfartedd FROM sianel_dinas GROUP BY cysylltiad ORDER BY cyfartedd DESC LIMIT 1
SELECT "cysylltiad" FROM "sianel_dinas" WHERE "yn_eiddo_ers" > 3 ORDER BY "id"
SELECT s.dinas, s.enw_gorsaf FROM sianel_dinas s JOIN radio_sianel_dinas rs ON s.id = rs.id_sianel_dinas ORDER BY s.enw_gorsaf
SELECT r.trosglwyddydd, sd.dinas FROM radio_sianel_dinas rsd JOIN radio r ON rsd.id_radio = r.id_radio JOIN sianel_dinas sd ON rsd.id_sianel_dinas = sd.id ORDER BY r.trosglwyddydd, sd.dinas
SELECT r.trosglwyddydd, sd.enw_gorsaf FROM radio_sianel_dinas sn JOIN radio r ON sn.id_radio = r.id_radio JOIN sianel_dinas sd ON sn.id_sianel_dinas = sd.id ORDER BY r.erp_kw DESC
SELECT r.trosglwyddydd, COUNT(sd.id) AS nifer_sianeli FROM radio r JOIN radio_sianel_dinas rsd ON r.id_radio = rsd.id_radio GROUP BY r.id_radio, r.trosglwyddydd
SELECT DISTINCT r.trosglwyddydd FROM radio r LEFT JOIN radio_sianel_dinas rsd ON r.id_radio = rsd.id_radio WHERE rsd.id_sianel_dinas IS NULL
SELECT c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE c.cyflymder_brig = (SELECT MAX(cyflymder_brig) FROM cerbyd WHERE pwer > 6000)
SELECT c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd WHERE c.pwer > 6000 GROUP BY c.id_cerbyd, c.model HAVING MAX(c.cyflymder_brig) = ( SELECT MAX(c2.cyflymder_brig) FROM cerbyd c2 WHERE c2.pwer > 6000 )
SELECT g.enw FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr WHERE g.dinasyddiaeth = 'Yr Unol Daleithiau'
SELECT g.enw FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr WHERE g.dinasyddiaeth = 'Unol Daleithoedd'
SELECT g.enw, COUNT(c.id_cerbyd) AS cyfres_rasio FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd GROUP BY g.id_gyrrwr, g.enw ORDER BY cyfres_rasio DESC LIMIT 1
SELECT g.id_gyrrwr, COUNT(c.id_cerbyd) AS nifer_gerbydau FROM gyrrwr_cerbyd c JOIN gyrrwr g ON c.id_gyrrwr = g.id_gyrrwr GROUP BY g.id_gyrrwr ORDER BY nifer_gerbydau DESC LIMIT 1
SELECT MAX(pwer) AS "Pŵer Mwyaf", AVG(pwer) AS "Pŵer Cyfartalog" FROM cerbyd WHERE adeiladwr = 'Zhuzhou'
SELECT c.pwer, (SELECT AVG(pwer) FROM cerbyd WHERE adeiladwr = 'Zhuzhou') AS pwer_cyfartalog FROM cerbyd c WHERE c.adeiladwr = 'Zhuzhou' ORDER BY pwer DESC LIMIT 1
SELECT c.id_cerbyd FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd GROUP BY c.id_cerbyd HAVING COUNT(gc.id_gyrrwr) = (SELECT MIN(COUNT(*) FROM gyrrwr_cerbyd)) ORDER BY c.id_cerbyd
SELECT c.id_cerbyd FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd GROUP BY c.id_cerbyd HAVING COUNT(gc.id_gyrrwr) = (SELECT MIN(COUNT(*) FROM gyrrwr_cerbyd)) ORDER BY c.id_cerbyd
SELECT c.cyflymder_brig, c.pwer FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd WHERE c.blwyddyn_adeiladu = '1996'
SELECT cyflymder_brig, pwer FROM cerbyd WHERE blwyddyn_adeiladu = '1996'
SELECT c.model, c.blwyddyn_adeiladu, c.adeiladwr FROM cerbyd c
SELECT "blwyddyn_adeiladu", "model", "adeiladwr" FROM "cerbyd"
SELECT COUNT(DISTINCT g.id_gyrrwr) AS "Faint o yrwyr" FROM gyrrwr_cerbyd gc JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE gc.id_cerbyd IN ( SELECT id_cerbyd FROM cerbyd WHERE "blwyddyn_adeiladu" = '2012' )
SELECT COUNT(DISTINCT g.id_gyrrwr) AS nifer_gyrwyr_wahanol FROM gyrrwr_cerbyd gc JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE gc.id_cerbyd IN ( SELECT id_cerbyd FROM cerbyd WHERE "blwyddyn_adeiladu" = '2012' )
SELECT COUNT(*) FROM gyrrwr_cerbyd WHERE cyfres_rasio = 'NASCAR'
SELECT COUNT(DISTINCT g.id_gyrrwr) FROM gyrrwr_cerbyd gc JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE g.cyfres_rasio LIKE '%NASCAR%'
SELECT AVG("cyflymder_brig") AS cyflymder_brig_cyfartalog FROM "cerbyd"
SELECT AVG("cyflymder_brig") FROM "cerbyd"
SELECT g.enw FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd WHERE c.pwer > 5000
SELECT g.enw FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd WHERE c.pwer > 5000
SELECT c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd WHERE c.cyfanswm_cynhyrchu > '100' OR c.cyflymder_brig > 150
SELECT c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd WHERE c.cyfanswm_cynhyrchu > '100' OR c.cyflymder_brig > 150
SELECT c.model, c.blwyddyn_adeiladu FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd WHERE c.model LIKE '%DJ%'
SELECT c.model, c.blwyddyn_adeiladu FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE c.model LIKE '%DJ%'
SELECT DISTINCT c.model FROM cerbyd c LEFT JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd WHERE gc.id_gyrrwr IS NULL
SELECT c.model FROM cerbyd c LEFT JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd WHERE gc.id_gyrrwr IS NULL
SELECT c.id_cerbyd, c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr r ON gc.id_gyrrwr = r.id_gyrrwr WHERE r.enw IN ('Ziyang', 'Ziyang') OR gc.id_gyrrwr IN ( SELECT id_gyrrwr FROM gyrrwr_cerbyd WHERE id_cerbyd IN ( SELECT id_cerbyd FROM cerbyd WHERE cyfres_rasio = 'Ziyang' ) )
SELECT c.id_cerbyd, c.model FROM cerbyd c WHERE EXISTS ( SELECT 1 FROM gyrrwr_cerbyd gc WHERE gc.id_cerbyd = c.id_cerbyd AND gc.id_gyrrwr IN ( SELECT id_gyrrwr FROM gyrrwr WHERE enw = 'Union' ) ) OR EXISTS ( SELECT 1 FROM cerbyd WHERE id_cerbyd = c.id_cerbyd AND adeiladwr = 'Ziyang' )
SELECT c.id_cerbyd, c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE ( (SELECT COUNT(*) FROM gyrrwr_cerbyd gc2 WHERE gc2.id_gyrrwr = gc.id_gyrrwr) > 2 OR EXISTS (SELECT 1 FROM gyrrwr g2 WHERE g2.enw = 'Jeff Gordon' AND g2.id_gyrrwr = gc.id_gyrrwr) )
SELECT c.id_cerbyd, c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE g.enw IN ('Jeff Gordon') OR gc.id_gyrrwr IN ( SELECT id_gyrrwr FROM gyrrwr_cerbyd GROUP BY id_gyrrwr HAVING COUNT(DISTINCT id_gyrrwr) > 2 )
SELECT COUNT(*) AS "Faint o cerbydau" FROM cerbyd WHERE cyflymder_brig = (SELECT MAX(cyflymder_brig) FROM cerbyd)
SELECT COUNT(*) FROM cerbyd WHERE cyflymder_brig = (SELECT MAX(cyflymder_brig) FROM cerbyd)
SELECT g.enw FROM gyrrwr g ORDER BY g.enw
SELECT g.enw FROM gyrrwr g ORDER BY g.enw
SELECT g.enw, COUNT(g.id_gyrrwr) AS cyfrif_o_yrwyr FROM gyrrwr_cerbyd gc JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr GROUP BY g.enw, g.cyfres_rasio ORDER BY g.cyfres_rasio
SELECT COUNT(DISTINCT g.id_gyrrwr) AS nifer_gyrwyr FROM gyrrwr_cerbyd gc JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr GROUP BY g.cyfres_rasio
SELECT g.enw, g.dinasyddiaeth FROM gyrrwr_cerbyd gc JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE EXISTS ( SELECT 1 FROM cerbyd c WHERE c.id_cerbyd = gc.id_cerbyd AND c.model = 'DJ1' )
SELECT g.enw, g.dinasyddiaeth FROM gyrrwr_cerbyd gc JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd WHERE c.model = 'DJ1'
SELECT COUNT(*) AS count_of_gyrrwr_without_cerbyd FROM gyrrwr LEFT JOIN gyrrwr_cerbyd ON gyrrwr.id_gyrrwr = gyrrwr_cerbyd.id_gyrrwr WHERE gyrrwr_cerbyd.id_gyrrwr IS NULL
SELECT COUNT(*) FROM gyrrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM gyrrwr_cerbyd)
SELECT COUNT(*) FROM arholiadau
SELECT COUNT(*) FROM arholiadau
SELECT DISTINCT cod_pwnc FROM arholiadau ORDER BY NULL
SELECT a.cod_pwnc, m.enw_cyntaf, m.enw_canol, m.cyfenw FROM arholiadau a JOIN cwestiynau_mewn_arholiadau cm ON a.id_arholiad = cm.id_arholiad JOIN atebion_myfyriwr am ON cm.id_arholiad = am.id_arholiad JOIN myfyrwyr m ON am.id_myfyriwr = m.id_myfyriwr GROUP BY a.cod_pwnc, m.enw_cyntaf, m.enw_canol, m.cyfenw ORDER BY m.enw_cyntaf, m.enw_canol, m.cyfenw
SELECT m.enw_cyntaf, m.enw_canol, a.dyddiad_arholiad FROM myfyrwyr m JOIN atebion_myfyriwr am ON m.id_myfyriwr = am.id_myfyriwr JOIN cwestiynau_mewn_arholiadau cma ON am.id_arholiad = cma.id_arholiad JOIN cwestiynau cw ON cma.id_cwestiwn = cw.id_cwestiwn JOIN arholiadau a ON cma.id_arholiad = a.id_arholiad WHERE cw.cod_math_cwestiwn != 'Cronfa Ddata' GROUP BY m.enw_cyntaf, m.enw_canol, a.dyddiad_arholiad ORDER BY a.dyddiad_arholiad DESC
SELECT a.dyddiad_arholiad, e.enw_arholiad FROM arholiadau a JOIN cwestiynau_mewn_arholiadau cm ON a.id_arholiad = cm.id_arholiad JOIN atebion_myfyriwr am ON cm.id_arholiad = am.id_arholiad JOIN myfyrwyr m ON am.id_myfyriwr = m.id_myfyriwr WHERE m.cod_pwnc != 'Cronfa Ddata' ORDER BY a.dyddiad_arholiad
SELECT ar.dyddiad_arholiad FROM arholiadau ar WHERE ar.cod_pwnc LIKE '%data%' ORDER BY ar.dyddiad_arholiad
SELECT ar.dyddiad_arholiad FROM arholiadau ar WHERE ar.cod_pwnc LIKE '%data%' ORDER BY ar.dyddiad_arholiad DESC
SELECT c.cod_math_cwestiwn, COUNT(ac.id_cwestiwn) AS cyfrifau FROM cwestiynau c LEFT JOIN cwestiynau_mewn_arholiadau ac ON c.id_cwestiwn = ac.id_cwestiwn GROUP BY c.cod_math_cwestiwn ORDER BY c.cod_math_cwestiwn
SELECT c.cod_math_cwestiwn, COUNT(ac.id_cwestiwn) AS nifer_achosion FROM cwestiynau c LEFT JOIN cwestiynau_mewn_arholiadau ac ON c.id_cwestiwn = ac.id_cwestiwn GROUP BY c.cod_math_cwestiwn
SELECT a.testun_ateb_myfyriwr FROM atebion_myfyriwr a JOIN myfyrwyr m ON a.id_myfyriwr = m.id_myfyriwr WHERE a.sylwadau = 'Arferol'
SELECT DISTINCT a.testun_ateb_myfyriwr FROM atebion_myfyriwr a JOIN myfyrwyr m ON a.id_myfyriwr = m.id_myfyriwr WHERE boddhaol_yn = 'Arferol'
SELECT COUNT(DISTINCT sylwadau) AS faint_sylwadau_gwahanol FROM atebion_myfyriwr
SELECT COUNT(DISTINCT sylwadau) AS nifer_sylwadau_gwahanol FROM atebion_myfyriwr
SELECT DISTINCT "testun_ateb_myfyriwr" FROM "atebion_myfyriwr" ORDER BY "id_myfyriwr"
SELECT testun_ateb_myfyriwr, id_ateb_myfyriwr FROM atebion_myfyriwr ORDER BY id_ateb_myfyriwr
SELECT m.enw_cyntaf, a.dyddiad_arholiad FROM myfyrwyr m JOIN atebion_myfyriwr am ON m.id_myfyriwr = am.id_myfyriwr JOIN cwestiynau_mewn_arholiadau cma ON am.id_arholiad = cma.id_arholiad JOIN arholiadau a ON cma.id_arholiad = a.id_arholiad WHERE am.dyddiad_ateb IS NOT NULL
SELECT m.enw_cyntaf, a.dyddiad_ateb FROM atebion_myfyriwr m JOIN myfyrwyr my ON m.id_myfyriwr = my.id_myfyriwr JOIN cwestiynau_mewn_arholiadau c ON m.id_arholiad = c.id_arholiad JOIN arholiadau a ON c.id_arholiad = a.id_arholiad
SELECT m.cyfeiriad_e_bost, a.dyddiad_arholiad FROM myfyrwyr m JOIN atebion_myfyriwr am ON m.id_myfyriwr = am.id_myfyriwr JOIN cwestiynau_mewn_arholiadau cma ON am.id_arholiad = cma.id_arholiad JOIN arholiadau a ON cma.id_arholiad = a.id_arholiad ORDER BY a.dyddiad_arholiad
SELECT m.cyfeiriad_e_bost, a.dyddiad_ateb FROM atebion_myfyriwr a JOIN myfyrwyr m ON a.id_myfyriwr = m.id_myfyriwr ORDER BY a.dyddiad_ateb
SELECT a.asesiad FROM asesiadau_myfyriwr a JOIN atebion_dilys d ON a.id_ateb_dilys = d.id_ateb_dilys WHERE a.asesiad IN ( SELECT DISTINCT asesiad FROM asesiadau_myfyriwr GROUP BY asesiad ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT a.asesiad FROM asesiadau_myfyriwr a JOIN atebion_myfyriwr m ON a.id_ateb_myfyriwr = m.id_ateb_myfyriwr JOIN myfyrwyr w ON m.id_myfyriwr = w.id_myfyriwr WHERE w.id_myfyriwr IN ( SELECT id_myfyriwr FROM myfyrwyr ORDER BY id_myfyriwr LIMIT 1 )
SELECT DISTINCT m.enw_cyntaf FROM myfyrwyr m JOIN atebion_myfyriwr am ON m.id_myfyriwr = am.id_myfyriwr WHERE am.id_arholiad IN ( SELECT c.id_arholiad FROM cwestiynau_mewn_arholiadau c GROUP BY c.id_arholiad HAVING COUNT(DISTINCT am.id_arholiad) >= 2 )
SELECT DISTINCT m.enw_cyntaf FROM myfyrwyr m JOIN atebion_myfyriwr am ON m.id_myfyriwr = am.id_myfyriwr WHERE am.id_arholiad IN ( SELECT c.id_arholiad FROM cwestiynau_mewn_arholiadau c JOIN arholiadau a ON c.id_arholiad = a.id_arholiad GROUP BY c.id_arholiad HAVING COUNT(DISTINCT am.id_arholiad) >= 2 )
SELECT testun_ateb_dilys FROM atebion_dilys GROUP BY testun_ateb_dilys ORDER BY COUNT(*) DESC LIMIT 1
SELECT testun_ateb_dilys FROM atebion_dilys ORDER BY id_ateb_dilys DESC LIMIT 1
SELECT myfyrwyr.id_myfyriwr, myfyrwyr.cyfenw FROM myfyrwyr WHERE myfyrwyr.rhywedd_mfu != 'M'
SELECT DISTINCT cyfenw FROM myfyrwyr WHERE rhywedd_mfu NOT LIKE 'M%'
SELECT m.enw_cyntaf, m.enw_canol, m.cyfenw, m.rhywedd_mfu, m.cyfeiriad_myfyriwr, m.cyfeiriad_e_bost, m.ffon_symudol, m.ffon_cartref, COUNT(a.id_ateb_myfyriwr) AS nifer_cyfatebol FROM myfyrwyr m LEFT JOIN atebion_myfyriwr a ON m.id_myfyriwr = a.id_myfyriwr GROUP BY m.id_myfyriwr, m.enw_cyntaf, m.enw_canol, m.cyfenw, m.rhywedd_mfu, m.cyfeiriad_myfyriwr, m.cyfeiriad_e_bost, m.ffon_symudol, m.ffon_cartref ORDER BY m.id_myfyriwr
SELECT m.rhywedd_mfu AS "Rhywedd", COUNT(DISTINCT a.id_myfyriwr) AS "Nifer Myfyrwyr" FROM myfyrwyr m LEFT JOIN atebion_myfyriwr a ON m.id_myfyriwr = a.id_myfyriwr GROUP BY m.rhywedd_mfu ORDER BY m.rhywedd_mfu
SELECT myfyrwyr.cyfenw FROM myfyrwyr WHERE myfyrwyr.rhywedd_mfu IN ('F', 'M')
SELECT DISTINCT m.cyfenw FROM myfyrwyr m WHERE m.rhywedd_mfu IN ('F', 'M')
SELECT "enw_cyntaf" FROM "myfyrwyr" WHERE "id_myfyriwr" NOT IN ( SELECT DISTINCT "id_myfyriwr" FROM "atebion_myfyriwr" WHERE "id_myfyriwr" IN ( SELECT "id_myfyriwr" FROM "myfyrwyr" ) )
SELECT DISTINCT m.enw_cyntaf FROM myfyrwyr m LEFT JOIN atebion_myfyriwr am ON m.id_myfyriwr = am.id_myfyriwr WHERE am.id_myfyriwr IS NULL
SELECT t.testun_ateb_myfyriwr FROM atebion_myfyriwr m JOIN myfyrwyr w ON m.id_myfyriwr = w.id_myfyriwr WHERE m.sylwadau IN ('Arferol', 'Absennol')
SELECT a.id_myfyriwr, m.enw_cyntaf, m.enw_canol, m.cyfenw, a.sylwadau FROM atebion_myfyriwr a JOIN myfyrwyr m ON a.id_myfyriwr = m.id_myfyriwr WHERE a.sylwadau IN ('Arferol', 'Absennol') GROUP BY a.id_myfyriwr, m.enw_cyntaf, m.enw_canol, m.cyfenw
SELECT c.cod_math_cwestiwn FROM cwestiynau c JOIN cwestiynau_mewn_arholiadau cm ON c.id_cwestiwn = cm.id_cwestiwn GROUP BY c.cod_math_cwestiwn HAVING COUNT(cm.id_cwestiwn) >= 3
SELECT DISTINCT cod_math_cwestiwn FROM cwestiynau WHERE id_cwestiwn IN ( SELECT id_cwestiwn FROM cwestiynau_mewn_arholiadau GROUP BY id_cwestiwn HAVING COUNT(*) >= 3 )
SELECT m.id_myfyriwr, m.enw_cyntaf, m.enw_canol, m.cyfenw, m.rhywedd_mfu, m.cyfeiriad_myfyriwr, m.cyfeiriad_e_bost, m.ffon_symudol, m.ffon_cartref FROM myfyrwyr m
SELECT m.id_myfyriwr, m.enw_cyntaf, m.enw_canol, m.cyfenw, m.rhywedd_mfu, m.cyfeiriad_myfyriwr, m.cyfeiriad_e_bost, m.ffon_symudol, m.ffon_cartref FROM myfyrwyr m
SELECT DISTINCT "manylion_cyfeiriad" FROM "cyfeiriadau"
SELECT COUNT(*) FROM cyfeiriadau
SELECT id_cyfeiriad, manylion_cyfeiriad FROM cyfeiriadau
SELECT DISTINCT id_cyfeiriad, manylion_cyfeiriad FROM cyfeiriadau
SELECT c.enw_cynnyrch FROM cynhyrchion c WHERE EXISTS ( SELECT 1 FROM eitemau_archeb e WHERE e.id_cynnyrch = c.id_cynnyrch )
SELECT COUNT(*) FROM cynhyrchion
SELECT id_cynnyrch, cod_math_cynnyrch, enw_cynnyrch FROM cynhyrchion
SELECT id_cynnyrch, cod_math_cynnyrch, enw_cynnyrch FROM cynhyrchion
SELECT pris_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch = 'Monitor'
SELECT cod_math_cynnyrch, enw_cynnyrch, pris_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch = 'Monitor'
SELECT c.enw_cynnyrch, MIN(c.pris_cynnyrch) AS pris_leiaf, AVG(c.pris_cynnyrch) AS cyfartalog, MAX(c.pris_cynnyrch) AS pris_mwyaf FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch GROUP BY c.id_cynnyrch, c.enw_cynnyrch
SELECT c.enw_cynnyrch, MIN(e.pris_cynnyrch) AS pris_leiaf, AVG(e.pris_cynnyrch) AS cyfartalog, MAX(e.pris_cynnyrch) AS pris_mwyaf FROM cynhyrchion c LEFT JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch GROUP BY c.id_cynnyrch, c.enw_cynnyrch
SELECT AVG(pris_cynnyrch) AS pris_cyfartalog FROM cynhyrchion WHERE cod_math_cynnyrch = 'Dillad'
SELECT SUM(pris_cynnyrch) AS bris_cyfartalog FROM cynhyrchion WHERE cod_dull_talu = 'Dillad'
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd'
SELECT COUNT(*) FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd'
SELECT enw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch IN ( SELECT id_cynnyrch FROM eitemau_archeb GROUP BY id_cynnyrch HAVING SUM(pris_cynnyrch) > ( SELECT AVG(pris_cynnyrch) FROM cynhyrchion ) )
SELECT c.enw_cynnyrch, c.pris_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch JOIN archebion_cwsmeriaid a ON e.id_archeb = a.id_archeb JOIN cwsmeriaid w ON a.id_cwsmer = w.id_cwsmer WHERE c.pris_cynnyrch > ( SELECT AVG(c.pris_cynnyrch) FROM cynhyrchion c )
SELECT c.enw_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch JOIN archebion_cwsmeriaid a ON e.id_archeb = a.id_archeb JOIN cwsmeriaid w ON a.id_cwsmer = w.id_cwsmer WHERE c.cod_math_cynnyrch = 'Caledwedd' AND c.pris_cynnyrch > ( SELECT AVG(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' )
SELECT c.enw_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch JOIN archebion_cwsmeriaid a ON e.id_archeb = a.id_archeb JOIN cwsmeriaid w ON a.id_cwsmer = w.id_cwsmer WHERE w.cod_dull_talu = 'Caledwedd' AND c.pris_cynnyrch > ( SELECT AVG(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' )
SELECT e.maint_archeb, c.enw_cynnyrch FROM eitemau_archeb e JOIN archebion_cwsmeriaid a ON e.id_archeb = a.id_archeb JOIN cwsmeriaid s ON a.id_cwsmer = s.id_cwsmer JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch WHERE s.cod_dull_talu = 'Dillad' ORDER BY a.dyddiad_archeb DESC LIMIT 1
SELECT e.maint_archeb AS enw_cynnyrch FROM eitemau_archeb e JOIN archebion_cwsmeriaid a ON e.id_archeb = a.id_archeb JOIN cwsmeriaid c ON a.id_cwsmer = c.id_cwsmer WHERE c.cod_dull_talu = 'Dillad' AND c.rhif_cwsmer IN ( SELECT ffon_cwsmer FROM cwsmeriaid WHERE cyfeiriad_cwsmer = 'drutaf' )
SELECT c.id_cynnyrch, c.enw_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch WHERE e.maint_archeb LIKE '%Caledwedd%' ORDER BY c.id_cynnyrch ASC LIMIT 1
SELECT id_cynnyrch, enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch DESC LIMIT 1
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch DESC
SELECT enw_cynnyrch, pris_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch DESC
SELECT c.enw_cynnyrch, c.pris_cynnyrch FROM cynhyrchion c WHERE c.cod_math_cynnyrch = 'Caledwedd' ORDER BY c.pris_cynnyrch DESC
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' ORDER BY pris_cynnyrch
SELECT c.cod_math_cynnyrch, COUNT(e.id_cynnyrch) AS nifer_cynnyrch FROM cynhyrchion c LEFT JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch GROUP BY c.cod_math_cynnyrch ORDER BY c.cod_math_cynnyrch
SELECT DISTINCT c.enw_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch WHERE c.cod_math_cynnyrch IS NOT NULL
SELECT c.cod_math_cynnyrch, AVG(c.pris_cynnyrch) AS pris_cyfartalog FROM cynhyrchion c GROUP BY c.cod_math_cynnyrch
SELECT AVG(pris_cynnyrch) AS pris_cyfartalog FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT DISTINCT cod_math_cynnyrch FROM cynhyrchion WHERE id_cynnyrch IN ( SELECT DISTINCT id_cynnyrch FROM eitemau_archeb GROUP BY id_cynnyrch HAVING COUNT(*) >= 2 )
SELECT DISTINCT c.enw_cynnyrch FROM eitemau_archeb e JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch WHERE EXISTS ( SELECT 1 FROM eitemau_archeb e2 WHERE e2.id_cynnyrch = e.id_cynnyrch AND e2.id_eitem_archeb != e.id_eitem_archeb )
SELECT cod_math_cynnyrch FROM ( SELECT cod_math_cynnyrch, COUNT(*) as cynhyrchion FROM cynhyrchion GROUP BY cod_math_cynnyrch ) ORDER BY cynhyrchion DESC LIMIT 1
SELECT cod_math_cynnyrch FROM eitemau_archeb JOIN cynhyrchion ON eitemau_archeb.id_cynnyrch = cynhyrchion.id_cynnyrch GROUP BY cod_math_cynnyrch ORDER BY COUNT(*) DESC LIMIT 1
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cwsmer FROM cwsmeriaid WHERE cwsmeriaid.cod_dull_talu IS NULL
SELECT COUNT(*) FROM cwsmeriaid
SELECT id_cwsmer, enw_cwsmer FROM cwsmeriaid
SELECT id_cwsmer, enw_cwsmer FROM cwsmeriaid
SELECT cyfeiriad_cwsmer, ffon_cwsmer, e_bost_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = 'Jeromy'
SELECT cyfeiriad_cwsmer, ffon_cwsmer, e_bost_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = 'Jeromy'
SELECT c.cod_dull_talu, COUNT(cws.id_cwsmer) AS nifer_cwsmeriaid FROM cwsmeriaid c JOIN cyfeiriadau cy ON c.id_cyfeiriad = cy.id_cyfeiriad GROUP BY c.cod_dull_talu ORDER BY c.cod_dull_talu
SELECT cwsmeriaid.rhif_cwsmer, cwsmeriaid.cod_dull_talu FROM cwsmeriaid WHERE cwsmeriaid.cod_dull_talu IN ( SELECT DISTINCT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu HAVING COUNT(DISTINCT cwsmeriaid.id_cwsmer) = ( SELECT COUNT(DISTINCT id_cwsmer) FROM cwsmeriaid ) )
SELECT cod_dull_talu FROM cwsmeriaid WHERE id_cwsmer IN ( SELECT id_cwsmer FROM eitemau_archeb GROUP BY id_cwsmer ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT cod_dull_talu FROM cwsmeriaid WHERE id_cwsmer IN ( SELECT id_cwsmer FROM archebion_cwsmeriaid GROUP BY id_cwsmer HAVING COUNT(*) > 1 )
SELECT cwsmer.enw_cwsmer FROM cwsmeriaid cwsmer JOIN archebion_cwsmeriaid archeb ON cwsmer.id_cwsmer = archeb.id_cwsmer JOIN eitemau_archeb eitem ON archeb.id_archeb = eitem.id_archeb JOIN cynhyrchion cynnyr ON eitem.id_cynnyrch = cynnyr.id_cynnyrch WHERE cwsmer.cod_dull_talu IN ( SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY COUNT(*) ASC LIMIT 1 ) GROUP BY cwsmer.id_cwsmer, cwsmer.enw_cwsmer HAVING COUNT(DISTINCT archeb.id_archeb) = ( SELECT COUNT(DISTINCT id_archeb) FROM archebion_cwsmeriaid JOIN eitemau_archeb ON archeb.id_archeb = eitem.id_archeb WHERE eitem.id_cynnyrch = cwsmer
SELECT cwsmer.enw_cwsmer FROM cwsmeriaid cwsmer JOIN cyfeiriadau cyfeiriad ON cwsmer.id_cyfeiriad = cyfeiriad.id_cyfeiriad JOIN ( SELECT cod_dull_talu, COUNT(*) as cyfres FROM cwsmeriaid JOIN cyfeiriadau ON cwsmeriaid.id_cyfeiriad = cyfeiriad.id_cyfeiriad GROUP BY cod_dull_talu ORDER BY cyfres ASC LIMIT 1 ) min_dull ON cwsmer.cod_dull_talu = min_dull.cod_dull_talu WHERE cwsmer.cod_dull_talu = ( SELECT cod_dull_talu FROM cwsmeriaid JOIN cyfeiriadau ON cwsmeriaid.id_cyfeiriad = cyfeiriad.id_cyfeiriad GROUP BY cod_dull_talu ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT "cod_dull_talu", "rhif_cwsmer" FROM "cwsmeriaid" WHERE "enw_cwsmer" = 'Jeromy'
SELECT "cod_dull_talu" FROM "cwsmeriaid" WHERE "enw_cwsmer" = 'Jeromy'
SELECT DISTINCT cod_dull_talu FROM cwsmeriaid WHERE id_cyfeiriad IN ( SELECT id_cyfeiriad FROM cyfeiriadau WHERE manylion_cyfeiriad LIKE '%gwsmeriaid%' )
SELECT DISTINCT cwsmeriaid.cod_dull_talu FROM cwsmeriaid JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer WHERE archebion_cwsmeriaid.cod_statws_archeb IS NOT NULL
SELECT c.id_cynnyrch, c.cod_math_cynnyrch FROM cynhyrchion c ORDER BY c.enw_cynnyrch
SELECT DISTINCT c.id_cynnyrch, c.cod_math_cynnyrch FROM eitemau_archeb e JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch ORDER BY c.enw_cynnyrch ASC
SELECT c.enw_cynnyrch, COUNT(e.id_cynnyrch) AS nifer_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch GROUP BY c.id_cynnyrch, c.enw_cynnyrch HAVING COUNT(e.id_cynnyrch) = (SELECT MIN(COUNT(e2.id_cynnyrch)) FROM cynhyrchion c2 JOIN eitemau_archeb e2 ON c2.id_cynnyrch = e2.id_cynnyrch)
SELECT cod_math_cynnyrch FROM eitemau_archeb JOIN cynhyrchion ON eitemau_archeb.id_cynnyrch = cynhyrchion.id_cynnyrch GROUP BY cod_math_cynnyrch ORDER BY COUNT(*) ASC LIMIT 1
SELECT DISTINCT "cod_statws_archeb" FROM "archebion_cwsmeriaid"
SELECT COUNT(*) FROM archebion_cwsmeriaid
SELECT a.id_archeb, a.dyddiad_archeb, a.cod_statws_archeb FROM archebion_cwsmeriaid a JOIN cwsmeriaid c ON a.id_cwsmer = c.id_cwsmer JOIN cyfeiriadau cy ON c.id_cyfeiriad = cy.id_cyfeiriad WHERE c.rhif_cwsmer = 'JEROMY' AND c.enw_cwsmer IS NULL OR c.enw_cwsmer = 'Jeromy'
SELECT a.id_archeb, a.dyddiad_archeb, a.cod_statws_archeb FROM archebion_cwsmeriaid a JOIN cwsmeriaid c ON a.id_cwsmer = c.id_cwsmer JOIN eitemau_archeb e ON a.id_cwsmer = e.id_cwsmer JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch WHERE c.enw_cynnyrch = 'Jeromy'
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cwsmer, COUNT(archebion_cwsmeriaid.id_archeb) AS nifer_archebion FROM cwsmeriaid LEFT JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer GROUP BY cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cwsmer ORDER BY cwsmeriaid.id_cwsmer
SELECT c.enw_cynnyrch, c.id_cynnyrch, COUNT(a.id_archeb) AS nifer_archebion FROM cynhyrchion c LEFT JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch LEFT JOIN archebion_cwsmeriaid a ON e.id_archeb = a.id_archeb GROUP BY c.id_cynnyrch, c.enw_cynnyrch ORDER BY c.id_cynnyrch
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cwsmer, cwsmeriaid.ffon_cwsmer, cwsmeriaid.e_bost_cwsmer FROM cwsmeriaid JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer GROUP BY cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cwsmer, cwsmeriaid.ffon_cwsmer, cwsmeriaid.e_bost_cwsmer HAVING COUNT(archebion_cwsmeriaid.id_archeb) = ( SELECT MAX(COUNT(archebion_cwsmeriaid.id_archeb)) FROM cwsmeriaid JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer )
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cwsmer, cwsmeriaid.ffon_cwsmer, cwsmeriaid.e_bost FROM cwsmeriaid JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer JOIN eitemau_archeb ON archebion_cwsmeriaid.id_archeb = eitemau_archeb.id_archeb GROUP BY cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cwsmer, cwsmeriaid.ffon_cwsmer, cwsmeriaid.e_bost HAVING COUNT(eitemau_archeb.id_eitem_archeb) = ( SELECT COUNT(*) FROM eitemau_archeb GROUP BY id_cynnyrch ORDER BY COUNT(*) DESC LIMIT 1 OFFSET 0 )
SELECT cod_statws_archeb, COUNT(*) AS nifer_archebion FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY cod_statws_archeb
SELECT DISTINCT cod_statws_archeb FROM archebion_cwsmeriaid
SELECT cod_statws_archeb, COUNT(*) AS cyfrwng FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY cyfrwng DESC LIMIT 1
SELECT DISTINCT cod_statws_archeb FROM archebion_cwsmeriaid JOIN eitemau_archeb ON archebion_cwsmeriaid.id_archeb = eitemau_archeb.id_archeb GROUP BY cod_statws_archeb HAVING COUNT(eitemau_archeb.id_eitem_archeb) > ( SELECT COUNT(*) FROM archebion_cwsmeriaid ) ORDER BY COUNT(eitemau_archeb.id_eitem_archeb) DESC
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cwsmer FROM cwsmeriaid LEFT JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer WHERE archebion_cwsmeriaid.id_archeb IS NULL
SELECT COUNT(DISTINCT c.id_cwsmer) AS nifer_cwsmeriaid_nid_archeb FROM cwsmeriaid c LEFT JOIN archebion_cwsmeriaid a ON c.id_cwsmer = a.id_cwsmer WHERE a.id_archeb IS NULL
SELECT enw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN ( SELECT DISTINCT id_cynnyrch FROM eitemau_archeb )
SELECT enw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN ( SELECT DISTINCT id_cynnyrch FROM eitemau_archeb WHERE id_cynnyrch IS NOT NULL )
SELECT c.enw_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch JOIN archebion_cwsmeriaid a ON e.id_archeb = a.id_archeb WHERE c.enw_cynnyrch = 'Monitor' AND a.cod_statws_archeb IN ('archeb', 'archebwyd', 'archebwyd wedi'i garcharu')
SELECT COUNT(DISTINCT e.id_cynnyrch) AS cyfanswm_nifer_cynnyrchion FROM eitemau_archeb e JOIN archebion_cwsmeriaid a ON e.id_archeb = a.id_archeb JOIN cwsmeriaid c ON a.id_cwsmer = c.id_cwsmer WHERE c.cod_dull_talu = 'Monitor'
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cwsmer FROM cwsmeriaid JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer JOIN eitemau_archeb ON archebion_cwsmeriaid.id_archeb = eitemau_archeb.id_archeb JOIN cynhyrchion ON eitemau_archeb.id_cynnyrch = cynhyrchion.id_cynnyrch WHERE cynhyrchion.enw_cynnyrch = 'Monitor'
SELECT COUNT(DISTINCT cwsmeriaid.id_cwsmer) AS nifer_cwsmeriaid FROM cwsmeriaid JOIN eitemau_archeb ON cwsmeriaid.id_cwsmer = eitemau_archeb.id_cwsmer JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer JOIN cynhyrchion ON eitemau_archeb.id_cynnyrch = cynhyrchion.id_cynnyrch WHERE cynhyrchion.cod_math_cynnyrch = 'Monitor'
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cwsmer FROM cwsmeriaid LEFT JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer WHERE archebion_cwsmeriaid.id_archeb IS NULL
SELECT COUNT(DISTINCT cwsmeriaid.id_cwsmer) AS nifer_cwsmeriaid FROM cwsmeriaid JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer
SELECT id_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion_cwsmeriaid)
SELECT DISTINCT cwsmeriaid.id_cwsmer FROM cwsmeriaid LEFT JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer WHERE archebion_cwsmeriaid.id_archeb IS NULL
SELECT DISTINCT a.dyddiad_archeb, a.id_archeb FROM archebion_cwsmeriaid a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb WHERE ( (SELECT COUNT(*) FROM eitemau_archeb e2 WHERE e2.id_cynnyrch = e.id_cynnyrch) > 3 OR ( SELECT COUNT(*) FROM eitemau_archeb e2 WHERE e2.id_cynnyrch = e.id_cynnyrch GROUP BY e.id_cynnyrch HAVING SUM(1) > 6 ) )
SELECT a.id_archeb FROM eitemau_archeb e JOIN archebion_cwsmeriaid a ON e.id_archeb = a.id_archeb WHERE e.maint_archeb NOT LIKE '%6%' AND e.id_cynnyrch IN ( SELECT id_cynnyrch FROM eitemau_archeb GROUP BY id_cynnyrch HAVING COUNT(id_cynnyrch) > 3 ) AND a.dyddiad_archeb IN ( SELECT dyddiad_archeb FROM archebion_cwsmeriaid GROUP BY dyddiad_archeb HAVING COUNT(*) > 1 )
SELECT SUM(nifer_lloriau) AS total_adeiladau FROM adeilad
SELECT SUM(nifer_lloriau) AS nifer_adeiladau FROM adeilad
SELECT enw FROM adeilad ORDER BY nifer_lloriau DESC
SELECT enw FROM adeiladad ORDER BY nifer_lloriau ASC
SELECT cyfeiriad FROM adeilad ORDER BY blwyddyn_cwblhau
SELECT cyfeiriad FROM adeilad ORDER BY blwyddyn_cwblhau DESC
SELECT MAX(nifer_lloriau) FROM adeilad WHERE blwyddyn_cwblhau = 1980
SELECT MAX(nifer_lloriau) FROM adeilad WHERE blwyddyn_cwblhau = 1980
SELECT r.enw, r.poblogaeth FROM rhanbarth r
SELECT AVG(rhanbarth.poblogaeth) AS cyfrifwch_boblogaeth_gyfartalog FROM adeilad
SELECT r.enw FROM rhanbarth r ORDER BY r.enw ASC
SELECT r.enw FROM rhanbarth r ORDER BY r.enw
SELECT r.prifddinas FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth WHERE r.arwynebedd > 10000 GROUP BY r.id_rhanbarth, r.prifddinas
SELECT r.prifddinas FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth WHERE r.arwynebedd > 10000 GROUP BY r.id_rhanbarth, r.prifddinas
SELECT r.prifddinas FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth WHERE r.poblogaeth = (SELECT MAX(poblogaeth) FROM rhanbarth)
SELECT r.prifddinas FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth WHERE r.poblogaeth = (SELECT MAX(poblogaeth) FROM rhanbarth)
SELECT r.enw FROM rhanbarth r ORDER BY r.arwynebedd DESC LIMIT 5
SELECT r.enw FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth ORDER BY r.arwynebedd DESC LIMIT 5
SELECT a.enw AS enw_adeilad, r.enw AS enw_rhanbarth FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth
SELECT a.enw, r.enw FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth
SELECT r.enw FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth GROUP BY r.id_rhanbarth, r.enw HAVING COUNT(a.id_adeilad) > 1
SELECT r.enw FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth GROUP BY r.id_rhanbarth, r.enw HAVING COUNT(a.id_adeilad) > 1
SELECT r.prifddinas FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth GROUP BY r.id_rhanbarth, r.prifddinas HAVING COUNT(a.id_adeilad) = (SELECT MAX(nifer_lloriau) FROM adeilad)
SELECT r.prifddinas FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth WHERE r.id_rhanbarth IN ( SELECT id_rhanbarth FROM adeilad GROUP BY id_rhanbarth ORDER BY SUM(nifer_lloriau) DESC LIMIT 1 )
SELECT a.cyfeiriad, r.prifddinas FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth
SELECT a.cyfeiriad, r.enw FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth
SELECT SUM(nifer_lloriau) AS nifer_lloriau FROM adeilad WHERE id_rhanbarth IN (SELECT id_rhanbarth FROM rhanbarth WHERE enw = 'Abruzzo')
SELECT SUM(nifer_lloriau) AS nifer_lloriau FROM adeilad WHERE id_rhanbarth IN (SELECT id_rhanbarth FROM rhanbarth WHERE enw = 'Abruzzo')
SELECT blwyddyn_cwblhau, nifer_lloriau FROM adeilad GROUP BY blwyddyn_cwblhau ORDER BY blwyddyn_cwblhau
SELECT blwyddyn_cwblhau, nifer_lloriau FROM adeilad GROUP BY blwyddyn_cwblhau ORDER BY blwyddyn_cwblhau
SELECT blwyddyn_cwblhau FROM adeilad WHERE id_adeilad IN ( SELECT id_adeilad FROM adeilad GROUP BY id_adeilad ORDER BY nifer_lloriau DESC LIMIT 1 )
SELECT blwyddyn_cwblhau AS flwyddyn FROM adeilad JOIN ( SELECT id_rhanbarth, MAX(nifer_lloriau) AS max_lloriau FROM adeilad GROUP BY id_rhanbarth ) adeilad_max ON adeilad.id_rhanbarth = adeilad_max.id_rhanbarth WHERE adeilad.nifer_lloriau = adeilad_max.max_lloriau GROUP BY adeilad.id_rhanbarth, adeilad.blwyddyn_cwblhau ORDER BY MAX(nifer_lloriau) DESC, blwyddyn_cwblhau DESC LIMIT 1
SELECT r.enw AS rhanbarth_enw FROM rhanbarth r LEFT JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth WHERE a.id_adeilad IS NULL
SELECT r.enw FROM rhanbarth r WHERE NOT EXISTS (SELECT 1 FROM adeilad a WHERE a.id_rhanbarth = r.id_rhanbarth)
SELECT DISTINCT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau > 20 OR nifer_lloriau < 15
SELECT DISTINCT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau > 20 OR nifer_lloriau < 15 GROUP BY blwyddyn_cwblhau
SELECT cyfeiriad FROM adeilad
SELECT DISTINCT cyfeiriad FROM adeilad
SELECT blwyddyn_cwblhau FROM adeilad ORDER BY nifer_lloriau DESC
SELECT adeilad.enw, adeilad.blwyddyn_cwblhau FROM adeilad JOIN rhanbarth ON adeilad.id_rhanbarth = rhanbarth.id_rhanbarth ORDER BY adeilad.nifer_lloriau DESC
SELECT s.manylion_sianel FROM sianeli s ORDER BY s.manylion_sianel
SELECT s.manylion_sianel FROM sianeli s ORDER BY s.manylion_sianel ASC
SELECT COUNT("id_gwasanaeth") AS "Faint o wasanaethau sydd" FROM "gwasanaethau"
SELECT COUNT(*) FROM gwasanaethau
SELECT cod_math_haen_ddadansoddol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_math_haen_ddadansoddol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol ORDER BY COUNT(*) DESC LIMIT 1
SELECT g.id_gwasanaeth, g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau ca ON g.id_gwasanaeth = ca.id_gwasanaeth JOIN cwsmeriaid c ON ca.id_cwsmer = c.id_cwsmer WHERE c.manylion_cwsmer = 'Hardy Kutch'
SELECT g.manylion_gwasanaeth FROM cwsmeriaid_a_gwasanaethau ca JOIN gwasanaethau g ON ca.id_gwasanaeth = g.id_gwasanaeth WHERE EXISTS ( SELECT 1 FROM cwsmeriaid c JOIN rhyngweithiadau_cwsmer r ON c.id_cwsmer = r.id_cwsmer WHERE c.manylion_cwsmer = 'Hardy Kutch' AND r.id_gwasanaeth = ca.id_gwasanaeth )
SELECT g.manylion_gwasanaeth FROM gwasanaethau g JOIN rhyngweithiadau_cwsmer r ON g.id_gwasanaeth = r.id_gwasanaeth WHERE r.cod_statws IN ('1', '2', '3', '4', '5') -- Assuming these codes represent usage counts GROUP BY g.id_gwasanaeth, g.manylion_gwasanaeth HAVING COUNT(r.id_rhyngweithiad_cwsmer) > 3
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau ca ON g.id_gwasanaeth = ca.id_cwsmeriaid_a_gwasanaethau JOIN rhyngweithiadau_cwsmer r ON ca.id_cwsmeriaid_a_gwasanaethau = r.id_cwsmeriaid_a_gwasanaeth WHERE r.cod_statws IN ('1', '2', '3', '4', '5') -- Assuming these are valid status codes for usage GROUP BY g.id_gwasanaeth, g.manylion_gwasanaeth HAVING COUNT(DISTINCT r.id_rhyngweithiad_cwsmer) > 3
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer JOIN gwasanaethau g ON ca.id_gwasanaeth = g.id_gwasanaeth JOIN ( SELECT id_cwsmer, COUNT(*) as gwasanaeth_count FROM cwsmeriaid_a_gwasanaethau GROUP BY id_cwsmer HAVING COUNT(*) = ( SELECT COUNT(*) FROM cwsmeriaid_a_gwasanaethau GROUP BY id_cwsmer ORDER BY COUNT(*) DESC LIMIT 1 ) ) popular ON c.id_cwsmer = popular.id_cwsmer
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer JOIN rhyngweithiadau_cwsmer r ON ca.id_cwsmeriaid_a_gwasanaethau = r.id_cwsmeriaid_a_gwasanaethau GROUP BY c.id_cwsmer HAVING COUNT(DISTINCT r.id_gwasanaeth) = ( SELECT MAX(COUNT(DISTINCT r2.id_gwasanaeth)) FROM cwsmeriaid c2 JOIN cwsmeriaid_a_gwasanaethau ca2 ON c2.id_cwsmer = ca2.id_cwsmer JOIN rhyngweithiadau_cwsmer r2 ON ca2.id_cwsmeriaid_a_gwasanaethau = r2.id_cwsmeriaid_a_gwasanaethau )
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer JOIN rhyngweithiadau_cwsmer r ON ca.id_cwsmeriaid_a_gwasanaethau = r.id_cwsmeriaid_a_gwasanaethau JOIN haen_ddadansoddol h ON r.id_rhyngweithiad_cwsmer = h.id_dadansoddol GROUP BY c.id_cwsmer, c.manylion_cwsmer HAVING COUNT(DISTINCT h.cod_math_haen_ddadansoddol) = ( SELECT MAX(count) FROM ( SELECT COUNT(DISTINCT cod_math_haen_ddadansoddol) AS count FROM haen_ddadansoddol JOIN cwsmeriaid_a_gwasanaethau ON haen_ddadansoddol.id_cwsmeriaid_a_gwasanaethau = cwsmeriaid_a_gwasanaethau.id_cwsmeriaid_a_gwasana
SELECT c.manylion_cwsmer, COUNT(DISTINCT rg.id_gwasanaeth) AS nifer_wasanaethau FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer JOIN rhyngweithiadau_cwsmer rg ON ca.id_cwsmeriaid_a_gwasanaethau = rg.id_cwsmeriaid_a_gwasanaethau GROUP BY c.id_cwsmer, c.manylion_cwsmer HAVING COUNT(DISTINCT rg.id_gwasanaeth) = ( SELECT MAX(nifer_wasanaethau) FROM ( SELECT COUNT(DISTINCT rg.id_gwasanaeth) AS nifer_wasanaethau FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer JOIN rhyngweithiadau_cwsmer rg ON ca.id_cwsmeriaid_a_gwasanaethau = rg.id_cwsmeriaid_a_gwasanaethau GROUP BY
SELECT c.manylion_cwsmer FROM cwsmeriaid c LEFT JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer LEFT JOIN rhyngweithiadau_cwsmer r ON ca.id_cwsmeriaid_a_gwasanaethau = r.id_cwsmeriaid_a_gwasanaeth WHERE ca.id_cwsmeriaid_a_gwasanaethau IS NULL
SELECT c.manylion_cwsmer FROM cwsmeriaid c WHERE NOT EXISTS ( SELECT 1 FROM cwsmeriaid_a_gwasanaethau ca WHERE ca.id_cwsmer = c.id_cwsmer )
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer JOIN rhyngweithiadau_cwsmer r ON ca.id_cwsmeriaid_a_gwasanaethau = r.id_cwsmeriaid_a_gwasanaethau WHERE r.id_gwasanaeth IN ( SELECT id_gwasanaeth FROM cwsmeriaid_a_gwasanaethau JOIN rhyngweithiadau_cwsmer ON cwsmeriaid_a_gwasanaethau.id_cwsmeriaid_a_gwasanaethau = rhyngweithiadau_cwsmer.id_cwsmeriaid_a_gwasanaethau GROUP BY id_gwasanaeth HAVING COUNT(DISTINCT id_gwasanaeth) = ( SELECT COUNT(DISTINCT id_gwasanaeth) FROM cwsmeriaid_a_gwasanaethau GROUP BY id_gwasanaeth ) ) GROUP BY c.id_cwsmer ORDER BY COUNT(DISTINCT r.id
SELECT c.manylion_cwsmer, COUNT(r.id_rhyngweithiad_cwsmer) AS defnyddiad_leiaf FROM cwsmeriaid c JOIN rhyngweithiadau_cwsmer r ON c.id_cwsmer = r.id_cwsmer JOIN gwasanaethau g ON r.id_gwasanaeth = g.id_gwasanaeth GROUP BY c.id_cwsmer, c.manylion_cwsmer HAVING COUNT(r.id_rhyngweithiad_cwsmer) = ( SELECT MIN(COUNT(r2.id_rhyngweithiad_cwsmer)) FROM cwsmeriaid c2 JOIN rhyngweithiadau_cwsmer r2 ON c2.id_cwsmer = r2.id_cwsmer JOIN gwasanaethau g2 ON r2.id_gwasanaeth = g2.id_gwasanaeth WHERE g2.id_gwasanaeth = r.id_gwasanaeth ) ORDER BY defnyddiad_leiaf
SELECT COUNT(DISTINCT "id_cwsmeriaid_a_gwasanaethau") AS faint_cwsmeriaid_a_gwasanaethau FROM "haen_ddadansoddol"
SELECT COUNT(DISTINCT c.id_cwsmer) AS nifer_cwsmeriaid FROM cwsmeriaid_a_gwasanaethau c JOIN haen_ddadansoddol h ON c.id_cwsmeriaid_a_gwasanaethau = h.id_cwsmeriaid_a_gwasanaethau
SELECT DISTINCT c.id_cwsmer FROM cwsmeriaid c WHERE c.manylion_cwsmer LIKE '%Kutch%'
SELECT c.manylion_cwsmer FROM cwsmeriaid c WHERE EXISTS ( SELECT 1 FROM cwsmeriaid_a_gwasanaethau ca WHERE ca.id_cwsmer = c.id_cwsmer AND c.manylion_cwsmer LIKE '%Kutch%' )
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau ca ON g.id_gwasanaeth = ca.id_cwsmeriaid_a_gwasanaeth JOIN rhyngweithiadau_cwsmer r ON g.id_gwasanaeth = r.id_gwasanaeth WHERE ca.id_cwsmer IN ( SELECT id_cwsmer FROM cwsmeriaid WHERE manylion_cwsmer = 'Hardy Kutch' ) OR r.cod_statws = 'da'
SELECT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau ca ON g.id_gwasanaeth = ca.id_gwasanaeth JOIN rhyngweithiadau_cwsmer r ON ca.id_cwsmeriaid_a_gwasanaethau = r.id_cwsmeriaid_a_gwasanaeth WHERE EXISTS ( SELECT 1 FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca2 ON c.id_cwsmer = ca2.id_cwsmer JOIN rhyngweithiadau_cwsmer r2 ON ca2.id_cwsmeriaid_a_gwasanaethau = r2.id_cwsmeriaid_a_gwasanaeth WHERE c.manylion_cwsmer = 'Hardy Kutch' AND r2.cod_statws = 'da' AND r.id_rhyngweithiad_cwsmer = r2.id_rhyngweithiad_cwsmer )
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau ca ON g.id_gwasanaeth = ca.id_cwsmeriaid_a_gwasanaeth JOIN rhyngweithiadau_cwsmer r ON ca.id_cwsmeriaid_a_gwasanaeth = r.id_cwsmeriaid_a_gwasanaeth JOIN cwsmeriaid c ON c.id_cwsmer = r.id_cwsmer WHERE c.manylion_cwsmer = 'Hardy Kutch' AND r.cod_statws = 'gwael'
SELECT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau ca ON g.id_gwasanaeth = ca.id_cwsmeriaid_a_gwasanaethau JOIN rhyngweithiadau_cwsmer r ON ca.id_cwsmeriaid_a_gwasanaethau = r.id_cwsmeriaid_a_gwasanaeth JOIN cwsmeriaid c ON r.id_cwsmer = c.id_cwsmer WHERE c.manylion_cwsmer = 'Hardy Kutch' AND r.cod_statws = 'gwael'
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN rhyngweithiadau_cwsmer r ON g.id_gwasanaeth = r.id_gwasanaeth JOIN sianeli s ON r.id_sianel = s.id_sianel WHERE s.manylion_sianel = '15 ij'
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN rhyngweithiadau_cwsmer r ON g.id_gwasanaeth = r.id_gwasanaeth JOIN sianeli s ON r.id_sianel = s.id_sianel WHERE s.manylion_sianel = '15 ij'
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN rhyngweithiadau_cwsmer r ON c.id_cwsmer = r.id_cwsmer WHERE r.cod_statws = 'Sownd' AND EXISTS ( SELECT 1 FROM cwsmeriaid_a_gwasanaethau ca JOIN gwasanaethau g ON ca.id_gwasanaeth = g.id_gwasanaeth JOIN sianeli s ON ca.id_gwasanaeth = r.id_gwasanaeth AND s.manylion_sianel = 'gwael' WHERE ca.id_cwsmeriaid_a_gwasanaeth = r.id_gwasanaeth )
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN rhyngweithiadau_cwsmer r ON c.id_cwsmer = r.id_cwsmer WHERE r.cod_statws = 'Sownd' AND EXISTS ( SELECT 1 FROM cwsmeriaid_a_gwasanaethau ca JOIN gwasanaethau g ON ca.id_gwasanaeth = g.id_gwasanaeth JOIN sianeli s ON r.id_sianel = s.id_sianel WHERE ca.id_cwsmeriaid_a_gwasanaeth = r.id_cwsmeriaid_a_gwasanaeth AND g.manylion_gwasanaeth = 'gwael' AND s.manylion_sianel = 'gwael' )
SELECT COUNT(*) AS count_integrated_platforms FROM platfform_integreiddio WHERE cod_statws IN ('llwyddiannus', 'llwyddodd', 'llwyddodd', 'llwyddodd')
SELECT COUNT(*) FROM platfform_integreiddio WHERE manylion_platfform_integreiddio LIKE '%Llwyddiant%'
SELECT DISTINCT c.manylion_cwsmer FROM cwsmeriaid c JOIN rhyngweithiadau_cwsmer r ON c.id_cwsmer = r.id_cwsmer JOIN platfform_integreiddio p ON r.id_rhyngweithiad_cwsmer = p.id_rhyngweithiad_cwsmer WHERE p.manylion_platfform_integreiddio LIKE '%aflwyddiannus%'
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN rhyngweithiadau_cwsmer r ON c.id_cwsmer = r.id_cwsmer JOIN platfform_integreiddio p ON r.id_rhyngweithiad_cwsmer = p.id_rhyngweithiad_cwsmer WHERE p.manylion_platfform_integreiddio = 'Methu'
SELECT g.manylion_gwasanaeth FROM gwasanaethau g LEFT JOIN cwsmeriaid_a_gwasanaethau ca ON g.id_gwasanaeth = ca.id_gwasanaeth LEFT JOIN rhyngweithiadau_cwsmer r ON g.id_gwasanaeth = r.id_gwasanaeth WHERE ca.id_cwsmeriaid_a_gwasanaeth IS NULL OR r.id_cwsmer IS NULL
SELECT g.manylion_gwasanaeth FROM gwasanaethau g LEFT JOIN cwsmeriaid_a_gwasanaethau ca ON g.id_gwasanaeth = ca.id_gwasanaeth LEFT JOIN cwsmeriaid c ON ca.id_cwsmer = c.id_cwsmer WHERE ca.id_cwsmeriaid_a_gwasanaeth IS NULL
SELECT cod_math_haen_ddadansoddol, COUNT(*) AS cyfrif_defnydd_cyfatebol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol
SELECT "cod_math_haen_ddadansoddol", COUNT("id_dadansoddol") AS "gwaith_ddefnyddio" FROM "haen_ddadansoddol" GROUP BY "cod_math_haen_ddadansoddol"
SELECT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau ca ON g.id_gwasanaeth = ca.id_cwsmeriaid_a_gwasanaeth JOIN rhyngweithiadau_cwsmer r ON ca.id_cwsmeriaid_a_gwasanaeth = r.id_cwsmeriaid_a_gwasanaeth WHERE r.cod_statws = 'anfodlon'
SELECT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau ca ON g.id_gwasanaeth = ca.id_gwasanaeth JOIN haen_ddadansoddol h ON ca.id_cwsmeriaid_a_gwasanaeth = h.id_cwsmeriaid_a_gwasanaeth WHERE h.cod_math_haen_ddadansoddol = 'anfodlon'
SELECT COUNT(*) FROM cerbydau
SELECT COUNT(*) FROM cerbydau
SELECT enw FROM cerbydau ORDER BY blwyddyn_model
SELECT enw, blwyddyn_model FROM cerbydau ORDER BY blwyddyn_model ASC
SELECT DISTINCT "math_o_system_yriant" FROM "cerbydau"
SELECT DISTINCT "math_o_system_yriant" FROM "cerbydau"
SELECT c.enw, c.math_o_system_yriant, c.cost_flynyddol_tanwydd FROM cerbydau c WHERE c.blwyddyn_model IN (2013, 2014)
SELECT c.enw, c.math_o_system_yriant, h.cost_flynyddol_tanwydd FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau WHERE c.blwyddyn_model IN (2013, 2014)
SELECT DISTINCT "math_o_system_yriant" FROM "cerbydau" WHERE "blwyddyn_model" IN (2013, 2014)
SELECT DISTINCT "math_o_system_yriant" FROM "cerbydau" WHERE "blwyddyn_model" IN (2013, 2014) AND EXISTS ( SELECT 1 FROM "hanes_rhentu" hr WHERE hr."id_cerbydau" = "cerbydau".id AND hr."id_cerbydau" IN ( SELECT "id_cerbydau" FROM "hanes_rhentu" WHERE "id_cwsmer" IN (SELECT "id" FROM "cwsmeriaid") AND "id_gostyngiad" IN (SELECT "id" FROM "gostyngiad") ) )
SELECT math_o_system_yriant, COUNT(id) AS nifer_cerbydau FROM cerbydau GROUP BY math_o_system_yriant ORDER BY math_o_system_yriant
SELECT math_o_system_yriant, COUNT(*) AS number_of_cerbs FROM cerbydau GROUP BY math_o_system_yriant ORDER BY math_o_system_yriant
SELECT "math_o_system_yriant" FROM "cerbydau" WHERE "id" IN ( SELECT DISTINCT "id_cerbydau" FROM "hanes_rhentu" GROUP BY "id_cerbydau" ORDER BY COUNT("id_cerbydau") DESC LIMIT 1 )
SELECT "math_o_system_yriant" AS "System_Renting_Type" FROM "cerbydau" GROUP BY "math_o_system_yriant" ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.enw AS "Cerbyd", MIN(h.cyfanswm_oriau) AS "Isafswm Gost Flynyddol", MAX(h.cyfanswm_oriau) AS "Uchafswm Gost Flynyddol", AVG(h.cyfanswm_oriau) AS "Cyfartaledd Gost Flynyddol" FROM cerbydau c LEFT JOIN hanes_rhentu h ON c.id = h.id_cerbydau GROUP BY c.id, c.enw ORDER BY c.enw
SELECT c.enw AS cerbyd, MIN(h.cyfanswm_oriau) AS isafswm_cost, MAX(h.cyfanswm_oriau) AS uchafswm_cost, AVG(h.cyfanswm_oriau) AS cyfartaledd_cost FROM cerbydau c LEFT JOIN hanes_rhentu h ON c.id = h.id_cerbydau AND h.cost_flynyddol_tanwydd IS NOT NULL GROUP BY c.id, c.enw ORDER BY c.enw
SELECT c.enw, c.blwyddyn_model FROM cerbydau c WHERE c.cyfradd_economi_tanwydd_dinas <= c.cyfradd_economi_tanwydd_priffordd
SELECT c.enw, c.blwyddyn_model FROM cerbydau c WHERE c.cyfradd_economi_tanwydd_dinas <= c.cyfradd_economi_tanwydd_priffordd OR c.cyfradd_economi_tanwydd_dinas = c.cyfradd_economi_tanwydd_priffordd
SELECT c.math_o_system_yriant, AVG(h.cyfanswm_oriau) / NULLIF(COUNT(h.id_cerbydau), 0) AS cyfartaledd_gost_flynyddol FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau GROUP BY c.math_o_system_yriant HAVING COUNT(h.id_cerbydau) >= 2 ORDER BY c.math_o_system_yriant
SELECT c.enw AS "cerbydau_enw", c.math_o_system_yriant, AVG(h.cost_flynyddol_tanwydd) AS "costau_blynyddol_tanwydd_cyfartalog" FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau GROUP BY c.id, c.enw, c.math_o_system_yriant HAVING COUNT(c.id) >= 2 ORDER BY c.math_o_system_yriant, c.enw
SELECT c.enw, c.oedran, c.credyd_aelodaeth FROM cwsmeriaid c
SELECT c.enw, c.oedran, c.credyd_aelodaeth FROM cwsmeriaid c
SELECT c.enw, c.oedran FROM cwsmeriaid c JOIN hanes_rhentu h ON c.id = h.id_cwsmer JOIN gostyngiad g ON h.id_gostyngiad = g.id WHERE g.credyd_aelodaeth = (SELECT MAX(credyd_aelodaeth) FROM gostyngiad)
SELECT c.enw, c.oedran FROM cwsmeriaid c JOIN hanes_rhentu h ON c.id = h.id_cwsmer JOIN gostyngiad g ON h.id_gostyngiad = g.id WHERE g.credyd_aelodaeth = (SELECT MAX(credyd_aelodaeth) FROM gostyngiad)
SELECT AVG("oedran") AS "cyfartaledd_oedran" FROM "cwsmeriaid" WHERE "credyd_aelodaeth" > (SELECT AVG("credyd_aelodaeth") FROM "cwsmeriaid")
SELECT AVG("oedran") AS "cyfartaledd_oedran" FROM "cwsmeriaid" WHERE "credyd_aelodaeth" > (SELECT AVG("credyd_aelodaeth") FROM "cwsmeriaid")
SELECT g.id, g.enw, g.credyd_aelodaeth FROM gostyngiad g
SELECT id, enw, credyd_aelodaeth FROM gostyngiad
SELECT c.enw AS cerbyd_enw, hr.cyfanswm_oriau FROM hanes_rhentu hr JOIN cerbydau c ON hr.id_cerbydau = c.id GROUP BY c.enw, hr.cyfanswm_oriau ORDER BY c.enw
SELECT c.enw AS cerbyd_enw, hr.cyfanswm_oriau FROM hanes_rhentu hr JOIN cerbydau c ON hr.id_cerbydau = c.id GROUP BY c.enw, hr.cyfanswm_oriau ORDER BY c.enw
SELECT c.enw FROM cerbydau c WHERE NOT EXISTS ( SELECT 1 FROM hanes_rhentu h WHERE h.id_cerbydau = c.id )
SELECT c.enw FROM cerbydau c LEFT JOIN hanes_rhentu h ON c.id = h.id_cerbydau WHERE h.id IS NULL
SELECT c.enw FROM cwsmeriaid c JOIN hanes_rhentu h ON c.id = h.id_cwsmer GROUP BY c.id, c.enw HAVING COUNT(h.id) >= 2
SELECT c.enw FROM cwsmeriaid c JOIN hanes_rhentu h ON c.id = h.id_cwsmer GROUP BY c.id, c.enw HAVING COUNT(h.id) >= 2
SELECT c.enw, c.blwyddyn_model FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau GROUP BY c.id, c.enw, c.blwyddyn_model HAVING COUNT(h.id) = (SELECT MAX(COUNT(*) AS max_count) FROM hanes_rhentu) ORDER BY c.blwyddyn_model
SELECT c.enw, c.blwyddyn_model FROM hanes_rhentu h JOIN cerbydau c ON h.id_cerbydau = c.id JOIN (SELECT id_cerbydau, COUNT(*) as nifer_rentu FROM hanes_rhentu GROUP BY id_cerbydau ORDER BY nifer_rentu DESC LIMIT 1) max_rentus ON h.id_cerbydau = max_rentus.id_cerbydau
SELECT c.enw FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau ORDER BY SUM(h.cyfanswm_oriau) DESC
SELECT c.enw FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau GROUP BY c.id, c.enw ORDER BY SUM(h.cyfanswm_oriau) DESC
SELECT g.enw FROM gostyngiad g JOIN ( SELECT id_gostyngiad, COUNT(*) as count FROM hanes_rhentu GROUP BY id_gostyngiad ORDER BY count DESC LIMIT 1 ) h ON g.id = h.id_gostyngiad
SELECT g.enw FROM gostyngiad g JOIN hanes_rhentu h ON g.id = h.id_gostyngiad GROUP BY g.id, g.enw HAVING COUNT(h.id) = (SELECT MAX(COUNT(id)) FROM hanes_rhentu)
SELECT c.enw, c.math_o_system_yriant FROM hanes_rhentu h JOIN cerbydau c ON h.id_cerbydau = c.id WHERE h.cyfanswm_oriau > 30
SELECT c.enw, c.math_o_system_yriant FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau WHERE EXISTS ( SELECT 1 FROM hanes_rhentu hr WHERE hr.id_cerbydau = c.id AND hr.cyfanswm_oriau > 30 )
SELECT c.enw, AVG(c.cyfradd_economi_tanwydd_dinas) AS avg_dinas, AVG(c.cyfradd_economi_tanwydd_priffordd) AS avg_priffordd FROM cerbydau c GROUP BY c.enw ORDER BY c.enw
SELECT c.enw AS "cerbydau_enw", AVG(c.cyfradd_economi_tanwydd_dinas) AS "avg_dinas", AVG(c.cyfradd_economi_tanwydd_priffordd) AS "avg_priffordd" FROM cerbydau c GROUP BY c.enw ORDER BY c.enw
SELECT SUM(swm_benthyciad) AS swm_cyfartalog_benthyciad FROM benthyciadau_myfyriwr WHERE id_myfyriwr = (SELECT id_myfyriwr FROM myfyrwyr LIMIT 1)
SELECT SUM(swm_benthyciad) AS swm_cyfartalog_benthyciad FROM benthyciadau_myfyriwr
SELECT m.id_myfyriwr, m.data_bywgraffyddol FROM myfyrwyr m JOIN dosbarthiadau d ON m.id_myfyriwr = d.id_myfyriwr GROUP BY m.id_myfyriwr HAVING COUNT(d.id_dosbarth) >= 2 OR ( SELECT COUNT(*) FROM cadwn_ol c WHERE c.id_myfyriwr = m.id_myfyriwr ) < 2
SELECT m.id_myfyriwr, m.data_bywgraffyddol, COUNT(d.id_dosbarth) AS dosbarth_count, SUM(CASE WHEN c.id_cadwn_ol IS NOT NULL THEN 1 ELSE 0 END) AS cadwn_ol_count FROM myfyrwyr m LEFT JOIN dosbarthiau d ON m.id_myfyriwr = d.id_myfyriwr LEFT JOIN cadwn_ol c ON m.id_myfyriwr = c.id_myfyriwr GROUP BY m.id_myfyriwr, m.data_bywgraffyddol HAVING (dosbarth_count >= 2 OR dosbarth_count <= 1) AND (cadwn_ol_count > 0) ORDER BY m.id_myfyriwr
SELECT a.manylion_athro FROM athrawon a WHERE EXISTS ( SELECT 1 FROM dosbarthiau d WHERE d.id_athro = a.id_athro AND d.manylion_dosbarth LIKE '%data%' AND NOT EXISTS ( SELECT 1 FROM dosbarthiau d2 WHERE d2.id_athro = a.id_athro AND d2.manylion_dosbarth LIKE '%rhwyd%' ) )
SELECT a.manylion_athro FROM athrawon a WHERE NOT EXISTS ( SELECT 1 FROM dosbarthiadau d WHERE d.id_athro = a.id_athro AND d.manylion_dosbarth LIKE '%data%' ) AND EXISTS ( SELECT 1 FROM dosbarthiadau d WHERE d.id_athro = a.id_athro AND d.manylion_dosbarth LIKE '%rhwyd%' )
SELECT m.data_bywgraffyddol FROM myfyrwyr m JOIN cadwn_ol c ON m.id_myfyriwr = c.id_myfyriwr LEFT JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr WHERE c.dyddiad_ac_amser_dechrau_cadwn_ol > b.dyddiad_benthyciad AND NOT EXISTS ( SELECT 1 FROM cadwn_ol c2 WHERE c2.id_myfyriwr = m.id_myfyriwr AND c2.dyddiad_ac_amser_dechrau_cadwn_ol < b.dyddiad_benthyciad )
SELECT m.data_bywgraffyddol FROM myfyrwyr m WHERE NOT EXISTS ( SELECT 1 FROM cadwn_ol c WHERE c.id_myfyriwr = m.id_myfyriwr ) AND NOT EXISTS ( SELECT 1 FROM benthyciadau_myfyriwr b WHERE b.id_myfyriwr = m.id_myfyriwr )
SELECT b.swm_benthyciad, b.dyddiad_benthyciad FROM benthyciadau_myfyriwr b JOIN cyflawniadau c ON b.id_myfyriwr = c.id_myfyriwr WHERE c.cod_math_cyflawniad IN ( SELECT cod_math_cyflawniad FROM math_cyflawniad_cyfeirio ) GROUP BY b.id_myfyriwr, b.swm_benthyciad, b.dyddiad_benthyciad HAVING COUNT(c.id_cyflawniad) >= 2
SELECT b.swm_benthyciad, b.dyddiad_benthyciad FROM benthyciadau b JOIN myfyrwyr m ON b.id_myfyriwr = m.id_myfyriwr WHERE ( SELECT COUNT(*) FROM cyflawniadau c WHERE c.id_myfyriwr = b.id_myfyriwr ) >= 2 ORDER BY b.dyddiad_benthyciad DESC
SELECT a.id_athro, a.manylion_athro, (SELECT COUNT(*) FROM dosbarthiadau d JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr WHERE d.id_athro = a.id_athro) AS cymhareb_cyrsiau FROM athrawon a ORDER BY cymhareb_cyrsiau DESC LIMIT 1
SELECT a.id_athro, a.manylion_athro FROM dosbarthiadau d JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr JOIN cyfeiriadau_myfyrwyr c ON d.id_myfyriwr = c.id_myfyriwr GROUP BY a.id_athro, a.manylion_athro HAVING COUNT(c.id_cyfeiriad_myfyriwr) = ( SELECT MAX(count) FROM ( SELECT COUNT(*) AS count FROM cyfeiriadau_myfyrwyr GROUP BY id_athro ) )
SELECT DISTINCT "disgrifiad_math_cadwn_ol" AS disgrifiad_cadwn FROM "math_cadwn_ol_cyfeirio"
SELECT "disgrifiad_math_cadwn_ol" AS "Disgrifiad Sesiwn Cadw'n Ôl" FROM "math_cadwn_ol_cyfeirio" WHERE "cod_math_cadwn_ol" IN ( SELECT "cod_math_cadwn_ol" FROM "cadwn_ol" WHERE "dyddiad_ac_amser_dechrau_cadwn_ol" > CURRENT_TIMESTAMP )
SELECT m.manylion_myfyriwr, c.disgrifiad_math_cyfeiriad FROM myfyrwyr m JOIN cyfeiriadau_myfyrwyr cm ON m.id_myfyriwr = cm.id_myfyriwr JOIN mathau_cyfeiriad_cyfeirio mc ON cm.cod_math_cyfeiriad = mc.cod_math_cyfeiriad WHERE cm.cod_math_cyfeiriad IS NOT NULL
SELECT m.manylion_myfyriwr, c.disgrifiad_math_cyfeiriad FROM myfyrwyr m JOIN cyfeiriadau_myfyrwyr cm ON m.id_myfyriwr = cm.id_myfyriwr JOIN mathau_cyfeiriad_cyfeirio mc ON cm.cod_math_cyfeiriad = mc.cod_math_cyfeiriad ORDER BY m.id_myfyriwr
SELECT c.manylion_cyfeiriad, m.data_bywgraffyddol FROM cyfeiriadau c JOIN cyfeiriadau_myfyrwyr cm ON c.id_cyfeiriad = cm.id_cyfeiriad JOIN myfyrwyr m ON cm.id_myfyriwr = m.id_myfyriwr
SELECT c.manylion_cyfeiriad, m.data_bywgraffyddol FROM cyfeiriadau c JOIN myfyrwyr m ON c.id_cyfeiriad_myfyriwr IN ( SELECT id_cyfeiriad_myfyriwr FROM cyfeiriadau_myfyrwyr WHERE id_myfyriwr = m.id_myfyriwr )
SELECT m.data_bywgraffyddol, t.dyddiad_trawsgrifiad FROM myfyrwyr m LEFT JOIN trawsgrifiadau t ON m.id_myfyriwr = t.id_myfyriwr
SELECT m.data_bywgraffyddol, t.dyddiad_trawsgrifiad FROM myfyrwyr m JOIN trawsgrifiadau t ON m.id_myfyriwr = t.id_myfyriwr
SELECT COUNT(DISTINCT m.id_myfyriwr) AS "Faint o fyfyrwyr", m.manylion_myfyriwr AS "Fanylion y canlyniad" FROM myfyrwyr m JOIN monitro_ymddygiad m ON m.id_myfyriwr = m.id_myfyriwr GROUP BY m.id_myfyriwr, m.manylion_myfyriwr ORDER BY COUNT(DISTINCT m.id_myfyriwr) DESC LIMIT 1
SELECT COUNT(DISTINCT id_myfyriwr) AS cyfrif_mynyddoedd, MAX(manylion_monitro_ymddygiad) AS cyfres_manylion FROM monitro_ymddygiad GROUP BY id_myfyriwr ORDER BY COUNT(DISTINCT id_myfyriwr) DESC LIMIT 1
SELECT m.data_bywgraffyddol, m.manylion_myfyriwr FROM myfyrwyr m JOIN monitro_ymddygiad m ON m.id_myfyriwr = m.id_myfyriwr WHERE ( SELECT COUNT(*) FROM monitro_ymddygiad WHERE id_myfyriwr = m.id_myfyriwr ) = ( SELECT COUNT(DISTINCT manylion_monitro_ymddygiad) FROM monitro_ymddygiad WHERE id_myfyriwr IN ( SELECT id_myfyriwr FROM monitro_ymddygiad GROUP BY id_myfyriwr HAVING COUNT(DISTINCT manylion_monitro_ymddygiad) = 3 ) ) AND ( SELECT COUNT(DISTINCT manylion_monitro_ymddygiad) FROM monitro_ymddygiad WHERE id_myfyriwr = m.id_myfyriwr ) = 1
SELECT m.data_bywgraffyddol, m.manylion_myfyriwr, COUNT(DISTINCT t.id_myfyriwr) AS myfyriwr_count FROM myfyrwyr m LEFT JOIN monitro_ymddygiad t ON m.id_myfyriwr = t.id_myfyriwr GROUP BY m.id_myfyriwr, m.data_bywgraffyddol, m.manylion_myfyriwr HAVING COUNT(DISTINCT t.id_myfyriwr) >= 3 ORDER BY myfyriwr_count DESC
SELECT m.data_bywgraffyddol FROM myfyrwyr m WHERE m.id_myfyriwr IN ( SELECT id_myfyriwr FROM monitro_ymddygiad GROUP BY id_myfyriwr HAVING COUNT(DISTINCT manylion_monitro_ymddygiad) = 1 )
SELECT m.data_bywgraffyddol FROM myfyrwyr m JOIN monitro_ymddygiad m ON m.id_myfyriwr = m.id_myfyriwr GROUP BY m.id_myfyriwr ORDER BY COUNT(m.id_myfyriwr) DESC LIMIT 1
SELECT m.data_bywgraffyddol, d.dyddiad_digwyddiad FROM myfyrwyr m JOIN digwyddiadau_myfyriwr d ON m.id_myfyriwr = d.id_myfyriwr ORDER BY m.id_myfyriwr, d.dyddiad_digwyddiad
SELECT m.data_bywgraffyddol, d.dyddiad_digwyddiad FROM myfyrwyr m JOIN digwyddiadau_myfyriwr d ON m.id_myfyriwr = d.id_myfyriwr
SELECT m.disgrifiad_math_digwyddiad, COUNT(d.id_digwyddiad) AS nifer_fyfyrwyr FROM mathau_digwyddiad_cyfeirio m JOIN digwyddiadau_myfyriwr d ON m.cod_math_digwyddiad = d.cod_math_digwyddiad GROUP BY m.cod_math_digwyddiad, m.disgrifiad_math_digwyddiad ORDER BY nifer_fyfyrwyr DESC LIMIT 1
WITH myfyrwyr_wrth_digwyddiad AS ( SELECT d.cod_math_digwyddiad, d.dyddiad_digwyddiad, COUNT(m.id_myfyriwr) AS nifer_myfyrwyr, GROUP_CONCAT(DISTINCT m.manylion_eraill ORDER BY m.id_myfyriwr SEPARATOR ', ') AS math_digwyddiad_disgrifiad FROM digwyddiadau_myfyriwr d JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr GROUP BY d.cod_math_digwyddiad, d.dyddiad_digwyddiad ) SELECT MAX(nifer_myfyrwyr) AS nifer_fwyaf, math_digwyddiad_disgrifiad FROM myfyrwyr_wrth_digwyddiad GROUP BY math_digwyddiad_disgrifiad ORDER BY nifer_myfyrwyr DESC LIMIT 1
SELECT c.id_cyflawniad, c.dyddiad_cyflawniad, m.disgrifiad_math_cyflawniad, c.manylion_cyflawniad, c.manylion_eraill FROM cyflawniadau c JOIN math_cyflawniad_cyfeirio m ON c.cod_math_cyflawniad = m.cod_math_cyflawniad ORDER BY c.dyddiad_cyflawniad
SELECT c.manylion_cyflawniad, m.disgrifiad_math_cyflawniad FROM cyflawniadau c JOIN math_cyflawniad_cyfeirio m ON c.cod_math_cyflawniad = m.cod_math_cyflawniad
SELECT COUNT(DISTINCT a.id_athro) AS num_athrowyr FROM dosbarthiadau d JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr LEFT JOIN cyflawniadau c ON d.id_myfyriwr = c.id_myfyriwr WHERE c.id_cyflawniad IS NULL
SELECT COUNT(DISTINCT a.id_athro) AS nifer_athrawon FROM dosbarthiadau d JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr LEFT JOIN cyflawniadau c ON d.id_myfyriwr = c.id_myfyriwr AND c.dyddiad_cyflawniad IS NOT NULL LEFT JOIN dosbarthiadau d2 ON d2.id_athro = a.id_athro AND d2.id_myfyriwr = m.id_myfyriwr WHERE c.id_cyflawniad IS NULL GROUP BY a.id_athro
SELECT "dyddiad_trawsgrifiad", "manylion_trawsgrifiad" FROM "trawsgrifiadau"
SELECT "id_trawsgrifiad", "dyddiad_trawsgrifiad", "manylion_trawsgrifiad" FROM "trawsgrifiadau"
SELECT "math_cyflawniad_cyfeirio"."disgrifiad_math_cyflawniad" AS "cod_math", "cyflawniadau"."manylion_cyflawniad" AS "manylion_cyflawniad", "cyflawniadau"."dyddiad_cyflawniad" AS "dyddiad_cyflawniad" FROM "cyflawniadau" JOIN "math_cyflawniad_cyfeirio" ON "cyflawniadau"."cod_math_cyflawniad" = "math_cyflawniad_cyfeirio"."cod_math_cyflawniad" ORDER BY "cyflawniadau"."dyddiad_cyflawniad"
SELECT "cod_math_cyflawniad" AS "cod_y_math", "manylion_cyflawniad" AS "manylion", "dyddiad_cyflawniad" AS "dyddiad" FROM "cyflawniadau" ORDER BY "id_cyflawniad"
SELECT "dyddiad_ac_amser_dechrau_cadwn_ol" AS "Amser Dechrau", "dyddiad_ac_amser_gorffen_cadwn_ol" AS "Amser Gorffen" FROM "cadwn_ol" ORDER BY "id_myfyriwr"
SELECT "dyddiad_ac_amser_dechrau_cadwn_ol" AS "Amser Dechrau", "dyddiad_ac_amser_gorffen_cadwn_ol" AS "Amser Gorffen" FROM "cadwn_ol" ORDER BY "id_cadwn_ol"
SELECT "manylion_myfyriwr" FROM "myfyrwyr" WHERE "manylion_myfyriwr" LIKE '%Suite%'
SELECT m.data_bywgraffyddol FROM myfyrwyr m WHERE m.manylion_myfyriwr LIKE '%Suite%'
SELECT a.manylion_athro, m.manylion_myfyriwr FROM dosbarthiadau d JOIN athrawon a ON d.id_athro = a.id_athro JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr GROUP BY a.manylion_athro, m.manylion_myfyriwr
SELECT a.manylion_athro AS "manylion_athro", m.manylion_myfyriwr AS "manylion_myfyriwr" FROM dosbarthiadau d JOIN athrawon a ON d.id_athro = a.id_athro JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr GROUP BY a.id_athro, m.id_myfyriwr
WITH max_mathes AS ( SELECT a.id_athro, COUNT(c.cod_math_cyflawniad) AS nifer_cyflawniadau FROM dosbarthiadau d JOIN athrawon a ON d.id_athro = a.id_athro JOIN cyflawniadau c ON d.id_myfyriwr = c.id_myfyriwr GROUP BY a.id_athro ORDER BY nifer_cyflawniadau DESC LIMIT 1 ) SELECT a.manylion_athro, m.nifer_cyflawniadau FROM max_mathes m JOIN athrawon a ON m.id_athro = a.id_athro
SELECT a.id_athro, COUNT(d.id_dosbarth) AS nifer_cyrsiau FROM athrawon a LEFT JOIN dosbarthiadau d ON a.id_athro = d.id_athro GROUP BY a.id_athro ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT m.id_myfyriwr, COUNT(c.id_cyfeiriad_myfyriwr) AS nifer_cyrsiau FROM myfyrwyr m JOIN cyfeiriadau_myfyrwyr c ON m.id_myfyriwr = c.id_myfyriwr GROUP BY m.id_myfyriwr ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT m.id_myfyriwr, COUNT(c.id_cyfeiriad_myfyriwr) AS nifer_cyrsiau FROM myfyrwyr m LEFT JOIN cyfeiriadau_myfyrwyr c ON m.id_myfyriwr = c.id_myfyriwr GROUP BY m.id_myfyriwr ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT m.id_myfyriwr, m.manylion_myfyriwr FROM dosbarthiadau d JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr WHERE d.id_athro IN ( SELECT id_athro FROM dosbarthiadau GROUP BY id_athro HAVING COUNT(DISTINCT cod_math_digwyddiad) = 2 )
SELECT m.id_myfyriwr, m.manylion_myfyriwr FROM myfyrwyr m JOIN dosbarthiadau d ON m.id_myfyriwr = d.id_myfyriwr WHERE d.id_athro IN ( SELECT id_athro FROM dosbarthiadau GROUP BY id_athro HAVING COUNT(DISTINCT cod_math_digwyddiad) = 2 )
SELECT DISTINCT cod_math_cadwn_ol, disgrifiad_math_cadwn_ol FROM math_cadwn_ol_cyfeirio ORDER BY COUNT(cod_math_cadwn_ol) ASC LIMIT 1
SELECT "disgrifiad_math_cadwn_ol", COUNT(*) AS cyfres FROM "cadwn_ol" GROUP BY "disgrifiad_math_cadwn_ol" ORDER BY cyfres ASC LIMIT 1
SELECT m.data_bywgraffyddol, b.swm_benthyciad, m.manylion_myfyriwr FROM myfyrwyr m JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr WHERE b.swm_benthyciad > ( SELECT AVG(b.swm_benthyciad) FROM benthyciadau_myfyriwr b ) ORDER BY b.swm_benthyciad DESC
SELECT m.data_bywgraffyddol, m.manylion_myfyriwr FROM myfyrwyr m JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr WHERE b.swm_benthyciad > ( SELECT AVG(swm_benthyciad) FROM benthyciadau_myfyriwr )
SELECT MIN("dyddiad_benthyciad") AS "dyddiad_cynharaf_benthyciad" FROM "benthyciadau_myfyriwr"
SELECT MIN("dyddiad_benthyciad") AS "dyddiad_cynharaf_benthyciad" FROM "benthyciadau_myfyriwr"
SELECT m.data_bywgraffyddol FROM myfyrwyr m JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr WHERE b.swm_benthyciad = (SELECT MIN(swm_benthyciad) FROM benthyciadau_myfyriwr)
SELECT manylion_myfyriwr FROM myfyrwyr WHERE id_myfyriwr IN ( SELECT id_myfyriwr FROM benthyciadau_myfyriwr ORDER BY swm_benthyciad ASC LIMIT 1 )
SELECT t.dyddiad_trawsgrifiad FROM trawsgrifiadau t JOIN benthyciadau_myfyriwr b ON t.id_myfyriwr = b.id_myfyriwr WHERE b.swm_benthyciad = (SELECT MAX(b.swm_benthyciad) FROM benthyciadau_myfyriwr b) ORDER BY t.dyddiad_trawsgrifiad DESC LIMIT 1
SELECT t.dyddiad_trawsgrifiad FROM trawsgrifiadau t JOIN benthyciadau_myfyriwr b ON t.id_myfyriwr = b.id_myfyriwr JOIN myfyrwyr m ON t.id_myfyriwr = m.id_myfyriwr JOIN (SELECT id_myfyriwr, MAX(swm_benthyciad) as swm_max FROM benthyciadau_myfyriwr GROUP BY id_myfyriwr) max_b ON t.id_myfyriwr = max_b.id_myfyriwr AND b.swm_benthyciad = max_b.swm_max WHERE t.id_myfyriwr = max_b.id_myfyriwr
SELECT a.manylion_athro FROM dosbarthiadau d JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr JOIN athrawon a ON d.id_athro = a.id_athro JOIN trawsgrifiadau t ON m.id_myfyriwr = t.id_myfyriwr ORDER BY t.dyddiad_trawsgrifiad ASC LIMIT 1
SELECT a.manylion_athro FROM dosbarthiadau d JOIN athrawon a ON d.id_athro = a.id_athro JOIN trawsgrifiadau t ON d.id_myfyriwr = t.id_myfyriwr ORDER BY t.dyddiad_trawsgrifiad ASC LIMIT 1
SELECT m.id_myfyriwr, SUM(b.swm_benthyciad) AS cyfanswm_benthyciad FROM myfyrwyr m LEFT JOIN benthyciadau b ON m.id_myfyriwr = b.id_myfyriwr GROUP BY m.id_myfyriwr ORDER BY m.id_myfyriwr
SELECT m.id_myfyriwr, SUM(b.swm_benthyciad) AS cyfanswm_benthyciad FROM myfyrwyr m LEFT JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr GROUP BY m.id_myfyriwr ORDER BY m.id_myfyriwr
SELECT m.id_myfyriwr, m.data_bywgraffyddol, COUNT(c.id_cyfeiriad_myfyriwr) AS cyrsi_y_cymryd FROM myfyrwyr m LEFT JOIN cyfeiriadau_myfyrwyr c ON m.id_myfyriwr = c.id_myfyriwr GROUP BY m.id_myfyriwr, m.data_bywgraffyddol ORDER BY cyrsi_y_cymryd DESC
SELECT m.id_myfyriwr, m.data_bywgraffyddol, COUNT(d.id_dosbarth) AS nifer_y_cyrsiau FROM myfyrwyr m LEFT JOIN dosbarthiadau d ON m.id_myfyriwr = d.id_myfyriwr GROUP BY m.id_myfyriwr, m.data_bywgraffyddol ORDER BY m.id_myfyriwr
SELECT COUNT(DISTINCT id_myfyriwr) AS num_students_completed_ol FROM cadwn_ol WHERE dyddiad_ac_amser_gorffen_cadwn_ol IS NOT NULL
SELECT COUNT(DISTINCT id_myfyriwr) FROM cadwn_ol
SELECT cod_math_cyfeiriad, disgrifiad_math_cyfeiriad FROM mathau_cyfeiriad_cyfeirio ORDER BY COUNT(cod_math_cyfeiriad) DESC LIMIT 1
SELECT "disgrifiad_math_cyfeiriad" AS "Math o Gyfeiriad" FROM "mathau_cyfeiriad_cyfeirio" ORDER BY 1 DESC LIMIT 1
SELECT m.data_bywgraffyddol FROM myfyrwyr m LEFT JOIN benthyciadau b ON m.id_myfyriwr = b.id_myfyriwr LEFT JOIN digwyddiadau_myfyriwr d ON m.id_myfyriwr = d.id_myfyriwr WHERE b.id_benthyciad_myfyriwr IS NULL AND d.id_digwyddiad IS NOT NULL
SELECT m.data_bywgraffyddol FROM myfyrwyr m WHERE m.id_myfyriwr NOT IN ( SELECT b.id_myfyriwr FROM benthyciadau_myfyriwr b ) AND m.id_myfyriwr IN ( SELECT t.id_myfyriwr FROM trawsgrifiadau t )
SELECT c.dyddiad_o, c.dyddiad_tan FROM cyfeiriadau_myfyrwyr c JOIN myfyrwyr m ON c.id_myfyriwr = m.id_myfyriwr JOIN trawsgrifiadau t ON m.id_myfyriwr = t.id_myfyriwr WHERE t.id_trawsgrifiad IN (SELECT id_trawsgrifiad FROM trawsgrifiadau GROUP BY id_trawsgrifiad HAVING COUNT(DISTINCT id_myfyriwr) = 2)
SELECT c.dyddiad_o AS "Amser Dechrau Cyfeiriad", c.dyddiad_tan AS "Amser Gorffen Cyfeiriad" FROM cyfeiriadau_myfyrwyr c JOIN myfyrwyr m ON c.id_myfyriwr = m.id_myfyriwr JOIN trawsgrifiadau t ON m.id_myfyriwr = t.id_myfyriwr WHERE t.id_trawsgrifiad IN ( SELECT id_trawsgrifiad FROM trawsgrifiadau GROUP BY id_trawsgrifiad HAVING COUNT(*) = 2 ) ORDER BY c.id_myfyriwr
SELECT MIN("dyddiad_ac_amser_dechrau_cadwn_ol") AS "Pryd y dechreuodd yr holl sesiynau cadw'n ôl" FROM "cadwn_ol"
SELECT c.dyddiad_ac_amser_dechrau_cadwn_ol FROM cadwn_ol c ORDER BY c.dyddiad_ac_amser_dechrau_cadwn_ol DESC
SELECT DISTINCT awdur.enw FROM llyfr_awdur JOIN awdur ON llyfr_awdur.awdur = awdur.id_awdur
SELECT awdur.enw FROM awdur
SELECT "enw", "cyfeiriad" FROM "cleient"
SELECT "enw", "cyfeiriad" FROM "cleient"
SELECT l.teitl, l.isbn, l.pris_gwerthu FROM llyfr l
SELECT l.teitl, l.isbn, l.pris_gwerthu FROM llyfr l
SELECT l.teitl, l.pris_prynu FROM llyfr l WHERE l.pris_gwerthu IS NULL
SELECT COUNT(*) AS nifer_llyfrau FROM llyfr
SELECT awdur.enw FROM awdur WHERE awdur.id_awdur IN ( SELECT DISTINCT llyfr_awdur.awdur FROM llyfr_awdur WHERE llyfr_awdur.awdur IN ( SELECT DISTINCT llyfr.awdur FROM llyfr WHERE llyfr.pris_prynu IS NOT NULL ) )
SELECT COUNT(DISTINCT awdur.id_awdur) AS nifer_awdur FROM llyfr_awdur JOIN awdur ON llyfr_awdur.awdur = awdur.id_awdur
SELECT COUNT("id_cleient") FROM "cleient"
SELECT COUNT(*) FROM "cleient"
SELECT "enw", "cyfeiriad" FROM "cleient" ORDER BY "enw"
SELECT "enw", "cyfeiriad" FROM "cleient" ORDER BY "enw" ASC
SELECT DISTINCT l.teitl AS deitl_llyfr, a.enw AS enw_awdur FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur
SELECT l.teitl, a.enw FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur
SELECT DISTINCT a.id_archeb, c.enw FROM archebion a JOIN cleient c ON a.id_cleient = c.id_cleient
SELECT DISTINCT a.id_archeb, c.enw FROM archebion a JOIN cleient c ON a.id_cleient = c.id_cleient ORDER BY a.id_archeb
SELECT a.enw, COUNT(l.isbn) AS nifer_llyfrau FROM awdur a LEFT JOIN llyfr_awdur la ON a.id_awdur = la.awdur LEFT JOIN llyfr l ON la.isbn = l.isbn GROUP BY a.enw
SELECT awdur.enw, COUNT(DISTINCT llyfr_awdur.isbn) AS faint_lyfrau FROM awdur LEFT JOIN llyfr_awdur ON awdur.id_awdur = llyfr_awdur.awdur GROUP BY awdur.enw
SELECT l.isbn, SUM(a.swm) AS nifer_archebion FROM llyfr l LEFT JOIN archeb_lyfrau a ON l.isbn = a.isbn GROUP BY l.isbn
SELECT DISTINCT l.isbn, COUNT(DISTINCT a.id_archeb) AS num_archeb FROM llyfr l LEFT JOIN archeb_lyfrau a ON l.isbn = a.isbn GROUP BY l.isbn
SELECT l.isbn, SUM(a.swm) AS swm_cyfanswm FROM llyfr l LEFT JOIN archeb_lyfrau a ON l.isbn = a.isbn GROUP BY l.isbn
SELECT l.isbn, l.teitl, SUM(a.swm) AS cyfanswm_swm FROM llyfr l LEFT JOIN archeb_lyfrau a ON l.isbn = a.isbn GROUP BY l.isbn, l.teitl
SELECT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn GROUP BY l.isbn, l.teitl HAVING COUNT(al.isbn) = (SELECT MAX(swm) FROM archeb_lyfrau)
SELECT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn GROUP BY l.isbn, l.teitl HAVING SUM(al.swm) = (SELECT MAX(SUM(swm)) FROM archeb_lyfrau) ORDER BY l.teitl
SELECT l.teitl, l.pris_prynu FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur d ON la.awdur = d.id_awdur GROUP BY l.isbn, l.teitl HAVING SUM(al.swm) = (SELECT MAX(SUM(swm)) FROM archeb_lyfrau s) ORDER BY l.pris_prynu DESC LIMIT 1
SELECT l.teitl, l.pris_prynu FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN (SELECT id_archeb, SUM(swm) as swm_total FROM archeb_lyfrau GROUP BY id_archeb ORDER BY swm_total DESC LIMIT 1) max_archeb ON a.id_archeb = max_archeb.id_archeb WHERE l.isbn IN (SELECT al.isbn FROM archeb_lyfrau al JOIN archebion a ON al.id_archeb = a.id_archeb JOIN (SELECT id_archeb, SUM(swm) as swm_total FROM archeb_lyfrau GROUP BY id_archeb ORDER BY swm_total DESC LIMIT 1) max_archeb ON a.id_archeb = max_archeb.id_archeb)
SELECT l.teitl, a.dyddiad_archeb FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb
SELECT DISTINCT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn WHERE al.id_archeb IN ( SELECT id_archeb FROM archebion WHERE dyddiad_archeb > date('now', '-1 month') )
SELECT DISTINCT a.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient, a.enw HAVING COUNT(a.id_archeb) >= 1
SELECT DISTINCT a.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb JOIN llyfr l ON al.isbn = l.isbn JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur d ON la.awdur = d.id_awdur
SELECT c.enw, COUNT(a.id_archeb) AS nifer_archeb FROM cleient c LEFT JOIN archebion a ON c.id_cleient = a.id_cleient GROUP BY c.enw
SELECT c.enw, COUNT(DISTINCT a.id_archeb) AS num_archebion FROM cleient c LEFT JOIN archebion a ON c.id_cleient = a.id_cleient GROUP BY c.enw
SELECT a.enw, c.numcc FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient, c.enw, c.numcc HAVING COUNT(a.id_archeb) = (SELECT MAX(numcc) FROM cleient)
SELECT a.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN (SELECT id_cleient, COUNT(*) as n FROM archebion GROUP BY id_cleient) c2 ON c.id_cleient = c2.id_cleient JOIN awdur a ON c.enw = a.enw WHERE c2.n = (SELECT MAX(n) FROM (SELECT COUNT(*) as n FROM archebion GROUP BY id_cleient))
SELECT c.enw, SUM(a.swm) AS cyfanswm_llyfrau FROM cleient c LEFT JOIN archebion a ON c.id_cleient = a.id_cleient LEFT JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb LEFT JOIN llyfr l ON al.isbn = l.isbn GROUP BY c.enw
SELECT c.enw, SUM(CASE WHEN a.id_archeb IS NOT NULL THEN 1 ELSE 0 END) AS total_books_archived, SUM(a.swm) AS total_archived_books_weight FROM cleient c LEFT JOIN archebion a ON c.id_cleient = a.id_cleient LEFT JOIN llyfr_awdur la ON c.id_cleient = la.awdur LEFT JOIN llyfr l ON la.awdur = l.awdur LEFT JOIN archeb_lyfrau al ON l.isbn = al.isbn GROUP BY c.enw
SELECT a.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb JOIN llyfr l ON al.isbn = l.isbn GROUP BY c.id_cleient, a.enw HAVING SUM(al.swm) = (SELECT MAX(SUM(al2.swm)) FROM archeb_lyfrau al2 JOIN archebion a2 ON al2.id_archeb = a2.id_archeb JOIN cleient c2 ON a2.id_cleient = c2.id_cleient)
SELECT a.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau l ON a.id_archeb = l.id_archeb JOIN llyfr f ON l.isbn = f.isbn WHERE l.swm = (SELECT MAX(swm) FROM archeb_lyfrau) GROUP BY c.id_cleient, a.enw HAVING SUM(f.pris_gwerthu) = (SELECT MAX(SUM(f.pris_gwerthu)) FROM archeb_lyfrau l JOIN llyfr f ON l.isbn = f.isbn JOIN archebion a ON l.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient)
SELECT l.teitl, l.isbn FROM llyfr l LEFT JOIN archeb_lyfrau al ON l.isbn = al.isbn WHERE al.isbn IS NULL
SELECT l.teitl FROM llyfr l LEFT JOIN archeb_lyfrau al ON l.isbn = al.isbn WHERE al.isbn IS NULL
SELECT "enw" FROM "cleient" WHERE "id_cleient" NOT IN (SELECT "id_cleient" FROM "archebion")
SELECT "enw" FROM "cleient" WHERE "id_cleient" NOT IN (SELECT DISTINCT "id_cleient" FROM "archebion")
SELECT MAX("pris_gwerthu") AS "Uchaf", MIN("pris_gwerthu") AS "Isaf" FROM "llyfr"
SELECT MIN(pris_gwerthu) AS isaf, MAX(pris_gwerthu) AS uchaf FROM llyfr
SELECT AVG(pris_prynu) AS "Pris Prynu Cyfartalog", AVG(pris_gwerthu) AS "Pris Gwerthu Cyfartalog" FROM llyfr
SELECT AVG(pris_prynu) AS cyfartalog_pris_prynu, AVG(pris_gwerthu) AS cyfartalog_pris_gwerthu FROM llyfr
SELECT MAX(pris_gwerthu - pris_prynu) FROM llyfr
SELECT MAX(pris_gwerthu - pris_prynu) FROM llyfr
SELECT l.teitl AS deitl_llyfr FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE l.pris_gwerthu > ( SELECT AVG(l.pris_gwerthu) FROM llyfr l WHERE l.isbn IN (SELECT al.isbn FROM archeb_lyfrau al) )
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb WHERE l.pris_gwerthu > ( SELECT AVG(l.pris_gwerthu) FROM llyfr l WHERE l.isbn IN (SELECT al.isbn FROM archeb_lyfrau al) )
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE l.pris_gwerthu = (SELECT MIN(pris_gwerthu) FROM llyfr)
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn WHERE l.pris_gwerthu = (SELECT MIN(pris_gwerthu) FROM llyfr)
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE l.pris_prynu = (SELECT MAX(pris_prynu) FROM llyfr)
SELECT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE l.pris_prynu = (SELECT MAX(pris_prynu) FROM llyfr)
SELECT AVG(pris_gwerthu) AS pris_gwerthu_cyfartalog FROM llyfr WHERE awdur IN ( SELECT id_awdur FROM llyfr_awdur JOIN awdur ON llyfr_awdur.awdur = awdur.id_awdur WHERE awdur.enw = 'George Orwell' )
SELECT SUM(pris_gwerthu) AS bris_gwerthu_cyfartalog FROM llyfr WHERE awdur IN ( SELECT id_awdur FROM llyfr_awdur JOIN awdur ON llyfr_awdur.awdur = awdur.id_awdur WHERE awdur.enw = 'George Orwell' )
SELECT l.teitl, l.pris_gwerthu FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON la.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN awdur d ON la.awdur = d.id_awdur WHERE d.enw = 'Plato'
SELECT l.teitl, l.pris_gwerthu FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON la.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN awdur d ON la.awdur = d.id_awdur WHERE d.enw = 'Plato'
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE a.enw = 'George Orwell' AND l.pris_gwerthu = (SELECT MIN(pris_gwerthu) FROM llyfr)
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE a.enw = 'George Orwell' AND l.pris_gwerthu = (SELECT MIN(pris_gwerthu) FROM llyfr)
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON la.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN awdur d ON la.awdur = d.id_awdur WHERE d.enw = 'Plato' AND l.pris_prynu < l.pris_gwerthu
SELECT l.teitl, l.pris_gwerthu FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON la.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN awdur d ON a.id_cleient IN ( SELECT id_cleient FROM cleient WHERE enw = 'Plato' ) JOIN ( SELECT DISTINCT awdur, AVG(pris_gwerthu) as avg_price FROM llyfr GROUP BY awdur ) avg ON avg.awdur = l.awdur WHERE l.pris_gwerthu < avg.avg_price ORDER BY l.teitl
SELECT a.enw FROM awdur a JOIN llyfr_awdur la ON a.id_awdur = la.awdur JOIN llyfr l ON la.isbn = l.isbn WHERE l.teitl = 'Balchder a Rhagfarn'
SELECT a.enw FROM llyfr_awdur la JOIN llyfr l ON la.isbn = l.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE l.teitl IN ('Balchder', 'Rhagfarn')
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON la.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN awdur d ON la.awdur = d.id_awdur WHERE d.enw LIKE '%Plato%'
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON la.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN awdur d ON la.awdur = d.id_awdur WHERE d.enw LIKE '%Plato%'
SELECT a.dyddiad_archeb, a.dyddiad_dod_i_ben FROM archebion a JOIN archeb_lyfrau l ON a.id_archeb = l.id_archeb JOIN llyfr f ON l.isbn = f.isbn WHERE f.teitl IN ('Balchder a Rhagfarn')
SELECT COUNT(DISTINCT a.id_archeb) AS nifer_archebion FROM archebion a JOIN cleient c ON a.id_cleient = c.id_cleient WHERE c.enw IN ('Balchder', 'Rhagfarn')
SELECT DISTINCT a.id_archeb FROM archeb_lyfrau al JOIN llyfr l ON al.isbn = l.isbn WHERE l.teitl IN ('Balchder a Rhagfarn', 'Y Tywysog Bach') GROUP BY a.id_archeb HAVING COUNT(DISTINCT l.isbn) = 2
SELECT a.id_archeb FROM archeb_lyfrau al JOIN llyfr l ON al.isbn = l.isbn WHERE l.teitl IN ('Balchder', 'Rhagfarn a Y Tywysog Bach') GROUP BY al.isbn HAVING COUNT(DISTINCT l.teitl) = 2 UNION SELECT a.id_archeb FROM archeb_lyfrau al JOIN llyfr l ON al.isbn = l.isbn WHERE l.teitl = 'Y Tywysog Bach' GROUP BY al.isbn HAVING COUNT(DISTINCT l.teitl) = 1 AND al.isbn IN ( SELECT al2.isbn FROM archeb_lyfrau al2 JOIN llyfr l2 ON al2.isbn = l2.isbn WHERE l2.teitl = 'Balchder' GROUP BY al2.isbn HAVING COUNT(DISTINCT l2.teitl) = 1 )
SELECT DISTINCT l.isbn FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient AND c.enw = 'Peter Doe' OR c.enw = 'James Smith'
SELECT DISTINCT l.isbn FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE c.enw IN ('Peter Doe', 'James Smith')
SELECT DISTINCT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE c.enw IN ('Peter Doe', 'James Smith') AND c.id_cleient NOT IN ( SELECT a.id_cleient FROM archebion a JOIN cleient c ON a.id_cleient = c.id_cleient WHERE c.enw = 'Peter Doe' ) AND c.id_cleient NOT IN ( SELECT a.id_cleient FROM archebion a JOIN cleient c ON a.id_cleient = c.id_cleient WHERE c.enw = 'James Smith' )
SELECT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient AND c.enw = 'Peter Doe' WHERE NOT EXISTS ( SELECT 1 FROM archeb_lyfrau al2 JOIN archebion a2 ON al2.id_archeb = a2.id_archeb JOIN cleient c2 ON a2.id_cleient = c2.id_cleient AND c2.enw = 'James Smith' WHERE al.isbn = al2.isbn )
SELECT DISTINCT c.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau l ON a.id_archeb = l.id_archeb JOIN llyfr f ON l.isbn = f.isbn WHERE f.teitl LIKE '%Balchder%Rhagfarn%'
SELECT a.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient WHERE a.dyddiad_archeb BETWEEN '2023-01-01' AND '2023-12-31' AND a.dyddiad_dod_i_ben BETWEEN '2023-01-01' AND '2023-12-31' AND c.enw IN ('Balchder', 'Rhagfarn')
SELECT COUNT(*) FROM llyfr
SELECT teitl FROM llyfr ORDER BY math
SELECT l.teitl, l.tudalennau FROM llyfr l ORDER BY l.tudalennau DESC
SELECT "math", "rhyddhau" AS "dyddiadau_rhyddhau" FROM "llyfr" ORDER BY "id_llyfr"
SELECT l.teitl, MAX(l.penodau) AS nifer_fwyaf_penodau, MIN(l.penodau) AS nifer_leiaf_penodau FROM llyfr l GROUP BY l.id_llyfr, l.teitl ORDER BY l.id_llyfr
SELECT t.teitl FROM llyfr t WHERE t.math != 'Bardd'
SELECT AVG(sgor) FROM adolygiad
SELECT l.teitl, a.sgor FROM llyfr l JOIN adolygiad a ON l.id_llyfr = a.id_llyfr ORDER BY l.id_llyfr
SELECT l.teitl, l.math, l.penodau, a.sgor FROM llyfr l JOIN adolygiad a ON l.id_llyfr = a.id_llyfr WHERE l.penodau = (SELECT MAX(penodau) FROM llyfr)
SELECT l.id_llyfr, l.teitl, l.math, l.tudalennau, l.penodau, l.sain, l.rhyddhau FROM llyfr l JOIN adolygiad a ON l.id_llyfr = a.id_llyfr WHERE l.id_llyfr IN ( SELECT id_llyfr FROM llyfr GROUP BY id_llyfr ORDER BY tudalennau ASC LIMIT 1 )
SELECT l.teitl FROM llyfr l JOIN adolygiad a ON l.id_llyfr = a.id_llyfr WHERE a.safle = (SELECT MAX(safle) FROM adolygiad)
SELECT SUM(darllenwyr_mewn_miliynau) AS nifer_gyfartalog FROM adolygiad JOIN llyfr ON adolygiad.id_llyfr = llyfr.id_llyfr WHERE math = 'Nofel'
SELECT "math", COUNT(*) AS "nifer_llyfrau" FROM "llyfr" GROUP BY "math"
SELECT math, COUNT(*) as cyfartedd FROM llyfr GROUP BY math ORDER BY cyfartedd DESC LIMIT 1
SELECT DISTINCT "math" FROM "llyfr" WHERE "id_llyfr" IN ( SELECT "id_llyfr" FROM "adolygiad" GROUP BY "id_llyfr" HAVING COUNT("id_llyfr") >= 3 )
SELECT l.teitl FROM llyfr l JOIN adolygiad a ON l.id_llyfr = a.id_llyfr ORDER BY a.sgor
SELECT l.teitl, l.sain, COUNT(a.id_adolygiad) AS nifer_darllenwyr FROM llyfr l LEFT JOIN adolygiad a ON l.id_llyfr = a.id_llyfr GROUP BY l.id_llyfr, l.teitl, l.sain ORDER BY nifer_darllenwyr DESC
SELECT llyfr.id_llyfr, llyfr.teitl FROM llyfr LEFT JOIN adolygiad ON llyfr.id_llyfr = adolygiad.id_llyfr WHERE adolygiad.id_adolygiad IS NULL
SELECT DISTINCT l.math FROM llyfr l WHERE l.penodau > 75 OR l.penodau < 50
SELECT DISTINCT "math" FROM "llyfr"
SELECT "teitl", "math" FROM "llyfr" WHERE "id_llyfr" NOT IN (SELECT "id_llyfr" FROM "adolygiad")
SELECT COUNT(*) FROM cwsmer
SELECT COUNT(*) FROM cwsmer
SELECT enw FROM cwsmer ORDER BY lefel_aelodaeth
SELECT s.enw FROM cwsmer s ORDER BY s.lefel_aelodaeth
SELECT "cwsmer"."enw", "cwsmer"."cenedligrwydd", "cwsmer"."credyd_cerdyn" FROM "cwsmer"
SELECT "cwsmer"."enw", "cwsmer"."cenedligrwydd", "cwsmer"."credyd_cerdyn" FROM "cwsmer"
SELECT "enw" FROM "cwsmer" WHERE "cenedligrwydd" IN ('Lloegr', 'Awstralia')
SELECT DISTINCT c.enw FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer WHERE c.cenedligrwydd IN ('Lloegr', 'Awstralia')
SELECT SUM(credyd_cerdyn) AS credyd_cerdyn_cyfartalog FROM cwsmer WHERE lefel_aelodaeth > 1
SELECT SUM(credyd_cerdyn) AS cyfartalog_credyd_cerdyn FROM cwsmer WHERE lefel_aelodaeth > 1
SELECT c.credyd_cerdyn FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer WHERE c.lefel_aelodaeth = (SELECT MAX(lefel_aelodaeth) FROM cwsmer)
SELECT c.credyd_cerdyn FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer WHERE c.lefel_aelodaeth = (SELECT MAX(lefel_aelodaeth) FROM cwsmer) AND a.id_cwsmer = c.id_cwsmer
SELECT cwsmer.cenedligrwydd, COUNT(DISTINCT cwsmer.id_cwsmer) AS nifer_cwsmer FROM cwsmer LEFT JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer GROUP BY cwsmer.cenedligrwydd ORDER BY nifer_cwsmer DESC
SELECT cwsmer.cenedligrwydd, COUNT(DISTINCT archeb_cwsmer.id_cwsmer) AS nifer_cwsmeriaid FROM cwsmer LEFT JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer GROUP BY cwsmer.cenedligrwydd ORDER BY cwsmer.cenedligrwydd
SELECT c.cenedligrwydd, COUNT(*) AS cyffredinol FROM cwsmer c GROUP BY c.cenedligrwydd ORDER BY cyffredinol DESC LIMIT 1
SELECT c.cenedligrwydd, COUNT(a.id_cwsmer) AS nifer_gwsmeriaid FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer GROUP BY c.cenedligrwydd ORDER BY nifer_gwsmeriaid DESC LIMIT 1
SELECT DISTINCT c.enw FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer WHERE c.credyd_cerdyn < 50 OR c.credyd_cerdyn > 75
SELECT DISTINCT c.cenedligrwydd FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer WHERE c.credyd_cerdyn > 50 OR c.credyd_cerdyn < 75
SELECT c.enw, a.enw_saig FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer ORDER BY c.enw
SELECT c.enw_saig, cs.enw FROM archeb_cwsmer a JOIN cwsmer cs ON a.id_cwsmer = cs.id_cwsmer JOIN cangen c ON a.id_cangen = c.id_cangen
SELECT c.enw, a.enw_saig FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer ORDER BY a.maint DESC
SELECT a.enw_saig, c.enw FROM archeb_cwsmer a JOIN cwsmer c ON a.id_cwsmer = c.id_cwsmer ORDER BY a.maint DESC
SELECT c.enw, SUM(a.maint) AS cyfanswm_meintiau FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer GROUP BY c.id_cwsmer, c.enw ORDER BY c.enw
SELECT c.enw, SUM(a.maint) AS cyfanswm_meintiau FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer GROUP BY c.id_cwsmer, c.enw ORDER BY c.enw
SELECT c.enw, SUM(a.maint) AS cyfanswm_maint FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer GROUP BY c.id_cwsmer, c.enw HAVING SUM(a.maint) > 1
SELECT c.enw FROM cwsmer c WHERE EXISTS ( SELECT 1 FROM archeb_cwsmer a WHERE a.id_cwsmer = c.id_cwsmer AND (SELECT SUM(maint) FROM archeb_cwsmer WHERE id_cwsmer = c.id_cwsmer) > 1 )
SELECT DISTINCT c.rheolwr FROM cangen c JOIN archeb_cwsmer a ON c.id_cangen = a.id_cangen
SELECT c.rheolwr FROM cangen c JOIN archeb_cwsmer a ON c.id_cangen = a.id_cangen GROUP BY c.id_cangen, c.rheolwr ORDER BY c.id_cangen
SELECT "enw" AS cwsmer_enw FROM "cwsmer" WHERE NOT EXISTS ( SELECT 1 FROM "archeb_cwsmer" WHERE "archeb_cwsmer"."id_cwsmer" = "cwsmer"."id_cwsmer" )
SELECT "enw" FROM "cwsmer" WHERE "id_cwsmer" NOT IN (SELECT "id_cwsmer" FROM "archeb_cwsmer")
SELECT COUNT(*) FROM aelod
SELECT a.enw FROM aelod a ORDER BY a.oedran
SELECT a.enw, a.cenedligrwydd FROM aelod a
SELECT a.enw FROM aelod a WHERE a.cenedligrwydd != 'Lloegr'
SELECT a.enw FROM aelod a WHERE a.oedran IN (19, 20)
SELECT a.enw FROM aelod a JOIN arweinydd_clwb ac ON a.id_aelod = ac.id_aelod WHERE a.oedran = (SELECT MIN(oedran) FROM aelod)
SELECT a.enw, COUNT(a.id_aelod) AS nifer_aelod FROM aelod a JOIN arweinydd_clwb ac ON a.id_aelod = ac.id_aelod JOIN clwb c ON ac.id_clwb = c.id_clwb GROUP BY a.enw, c.enw_clwb ORDER BY nifer_aelod DESC
SELECT MAX(cenedligrwydd) AS "genedligrwydd_mwyaf_cyffredin" FROM aelod
SELECT a.enw AS "cenhedl" FROM aelod a JOIN arweinydd_clwb ac ON a.id_aelod = ac.id_aelod GROUP BY a.id_aelod, a.enw HAVING COUNT(ac.id_aelod) >= 2 UNION SELECT c.enw_clwb AS "cenhedl" FROM clwb c JOIN arweinydd_clwb ac ON c.id_clwb = ac.id_clwb GROUP BY c.id_clwb, c.enw_clwb HAVING COUNT(ac.id_clwb) >= 2 UNION SELECT a.enw AS "cenhedl" FROM aelod a JOIN arweinydd_clwb ac ON a.id_aelod = ac.id_clwb GROUP BY a.id_aelod, a.enw HAVING COUNT(ac.id_clwb) >= 2
SELECT DISTINCT a.enw AS arweinydd, c.enw_clwb AS clwb FROM arweinydd_clwb a JOIN aelod a ON a.id_aelod = a.id_aelod JOIN clwb c ON a.id_clwb = c.id_clwb ORDER BY a.enw, c.enw_clwb
SELECT DISTINCT arweinydd_clwb.arweinydd_tim FROM arweinydd_clwb JOIN clwb ON arweinydd_clwb.id_clwb = clwb.id_clwb WHERE clwb.safle_cyffredinol > 100
SELECT arweinydd_clwb.arweinydd_tim AS "Enw'r Arweinydd" FROM arweinydd_clwb JOIN clwb ON arweinydd_clwb.id_clwb = clwb.id_clwb WHERE arweinydd_clwb.blwyddyn_ymuno < '2018'
SELECT arweinydd_tim FROM clwb WHERE enw_clwb = 'Houston'
SELECT a.enw FROM aelod a LEFT JOIN arweinydd_clwb ac ON a.id_aelod = ac.id_aelod WHERE ac.id_clwb IS NULL
SELECT DISTINCT a.enw, a.cenedligrwydd FROM aelod a WHERE a.oedran < 22 OR a.oedran > 19
SELECT AVG(oedran) AS oedran_cyfartalog FROM aelod JOIN arweinydd_clwb ON aelod.id_aelod = arweinydd_clwb.id_aelod
SELECT enw_clwb FROM clwb WHERE safle_cyffredinol IN ( SELECT id_clwb FROM arweinydd_clwb WHERE arweinydd_tim LIKE '%state%' )
SELECT DISTINCT is_setiau_casgliad.enw_is_set_casgliad FROM is_setiau_casgliad JOIN aelodau_is_set_casgliad ON is_setiau_casgliad.id_is_set_casgliad = aelodau_is_set_casgliad.id_is_set_casgliad WHERE aelodau_is_set_casgliad.id_casgliad_cysylltiedig IS NOT NULL
SELECT "enw_is_set_casgliad" FROM "is_setiau_casgliad"
SELECT "manylion_is_set_casgliad" FROM "is_setiau_casgliad" WHERE "enw_is_set_casgliad" = 'Prif gasgliad'
SELECT c.enw_casgliad, c.disgrifiad_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig JOIN is_setiau_casgliad s ON a.id_is_set_casgliad = s.id_is_set_casgliad WHERE s.enw_is_set_casgliad = 'Prif gasgliad'
SELECT is_setiau_dogfen.enw_is_set_dogfen FROM is_setiau_dogfen
SELECT "enw_is_set_dogfen" FROM "is_setiau_dogfen"
SELECT manylion_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT "manylion_is_set_dogfen" FROM "is_setiau_dogfen" WHERE "enw_is_set_dogfen" = 'Gorau ar gyfer 2000'
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen
SELECT DISTINCT id_gwrthrych_dogfen FROM gwrthrychau_dogfen
SELECT "id_gwrthrych_dogfen" AS "id_dogfen" FROM "gwrthrychau_dogfen" WHERE "perchennog" = 'Marlin'
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT perchennog FROM gwrthrychau_dogfen WHERE disgrifiad = 'Casgliad Braeden'
SELECT g.perchennog FROM gwrthrychau_dogfen g JOIN dogfennau_mewn_casgliadau dm ON g.id_gwrthrych_dogfen = dm.id_gwrthrych_dogfen JOIN casgliadau c ON dm.id_casgliad = c.id_casgliad WHERE c.enw_casgliad = 'Casgliad Braeden' OR c.disgrifiad_casgliad LIKE '%Casgliad Braeden%'
SELECT perchennog FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen_cysylltiedig FROM aelodau_is_set_dogfen WHERE id_is_set_dogfen IN ( SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Marlin' ) )
SELECT g.perchennog FROM gwrthrychau_dogfen g WHERE g.id_gwrthrych_dogfen NOT IN ( SELECT id_gwrthrych_dogfen_cysylltiedig FROM aelodau_is_set_dogfen WHERE perchennog = 'Marlin' )
SELECT g.disgrifiad FROM gwrthrychau_dogfen g JOIN dogfennau_mewn_casgliadau dm ON g.id_gwrthrych_dogfen = dm.id_gwrthrych_dogfen JOIN casgliadau c ON dm.id_casgliad = c.id_casgliad JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig JOIN is_setiau_casgliad isc ON a.id_is_set_casgliad = isc.id_is_set_casgliad JOIN aelodau_is_set_dogfen ad ON g.id_gwrthrych_dogfen = ad.id_gwrthrych_dogfen_cysylltiedig JOIN is_setiau_dogfen isd ON ad.id_is_set_dogfen = isd.id_is_set_dogfen WHERE g.id_gwrthrych_dogfen_rhiant IS NOT NULL
SELECT g.disgrifiad FROM gwrthrychau_dogfen g JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen_cysylltiedig JOIN is_setiau_dogfen s ON a.id_is_set_dogfen = s.id_is_set_dogfen WHERE g.id_gwrthrych_dogfen_rhiant IS NOT NULL GROUP BY g.id_gwrthrych_dogfen HAVING COUNT(DISTINCT a.id_gwrthrych_dogfen_cysylltiedig) = 1
SELECT COUNT(*) AS "Brosedd o ddogfennau" FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT COUNT(*) FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT DISTINCT a.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a WHERE a.id_gwrthrych_dogfen_cysylltiedig IS NULL
SELECT DISTINCT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NULL
SELECT g.id_gwrthrych_dogfen, COUNT(g.id_gwrthrych_dogfen) AS nifer_dogfennau FROM gwrthrychau_dogfen g LEFT JOIN dogfennau_mewn_casgliadau dm ON g.id_gwrthrych_dogfen = dm.id_gwrthrych_dogfen GROUP BY g.id_gwrthrych_dogfen HAVING COUNT(g.id_gwrthrych_dogfen) > 1 ORDER BY nifer_dogfennau DESC
SELECT g.id_gwrthrych_dogfen, COUNT(ag.id_gwrthrych_dogfen) AS nifer_dogfennau_plentyn FROM gwrthrychau_dogfen g LEFT JOIN aelodau_is_set_dogfen ag ON g.id_gwrthrych_dogfen = ag.id_gwrthrych_dogfen_cysylltiedig GROUP BY g.id_gwrthrych_dogfen ORDER BY g.id_gwrthrych_dogfen
SELECT "enw_casgliad" FROM "casgliadau"
SELECT enw_casgliad FROM casgliadau
SELECT disgrifiad_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau'
SELECT "disgrifiad_casgliad" FROM "casgliadau" WHERE "enw_casgliad" = 'Gorau'
SELECT enw_casgliad FROM casgliadau WHERE id_casgliad_rhiant IN ( SELECT id_is_set_casgliad FROM is_setiau_casgliad WHERE enw_is_set_casgliad = 'Braf' )
SELECT DISTINCT c.enw_casgliad FROM casgliadau c JOIN dogfennau_mewn_casgliadau dm ON c.id_casgliad = dm.id_casgliad JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig WHERE a.id_is_set_casgliad IN ( SELECT id_is_set_casgliad FROM is_setiau_casgliad WHERE enw_is_set_casgliad = 'Braf' )
SELECT DISTINCT c.enw_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig LEFT JOIN casgliadau r ON c.id_casgliad_rhiant = r.id_casgliad WHERE r.id_casgliad IS NULL
SELECT DISTINCT c.enw_casgliad FROM casgliadau c LEFT JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig LEFT JOIN casgliadau r ON a.id_casgliad_cysylltiedig = r.id_casgliad_rhiant WHERE r.id_casgliad IS NULL
SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_gwrthrych_dogfen_cysylltiedig IS NOT NULL GROUP BY id_gwrthrych_dogfen HAVING COUNT(DISTINCT id_is_set_dogfen) > 1
SELECT DISTINCT a.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a WHERE a.id_gwrthrych_dogfen_cysylltiedig IN ( SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IN ( SELECT id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau GROUP BY id_gwrthrych_dogfen HAVING COUNT(DISTINCT id_casgliad) > 1 ) )
SELECT c.enw_casgliad FROM casgliadau c JOIN dogfennau_mewn_casgliadau dm ON c.id_casgliad = dm.id_casgliad WHERE dm.id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_is_set_dogfen IN ( SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen LIKE '%Gorau%' ) )
SELECT COUNT(DISTINCT "id_casgliad_rhiant") AS nifer_casgliadau FROM "aelodau_is_set_casgliad" WHERE "id_is_set_casgliad" IN ( SELECT "id_is_set_casgliad" FROM "is_setiau_casgliad" WHERE "enw_is_set_casgliad" = 'Gorau' )
SELECT a.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a JOIN is_setiau_dogfen i ON a.id_is_set_dogfen = i.id_is_set_dogfen WHERE i.enw_is_set_dogfen LIKE '%Ransom%' OR i.manylion_is_set_dogfen LIKE '%Ransom%'
SELECT DISTINCT a.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a JOIN is_setiau_dogfen d ON a.id_is_set_dogfen = d.id_is_set_dogfen WHERE d.enw_is_set_dogfen = 'Ransom'
SELECT is_setiau_casgliad.id_is_set_casgliad, is_setiau_casgliad.enw_is_set_casgliad, COUNT(casgliadau.id_casgliad) AS nifer_casgliadau FROM is_setiau_casgliad LEFT JOIN aelodau_is_set_casgliad ON is_setiau_casgliad.id_is_set_casgliad = aelodau_is_set_casgliad.id_is_set_casgliad LEFT JOIN casgliadau ON aelodau_is_set_casgliad.id_casgliad_cysylltiedig = casgliadau.id_casgliad GROUP BY is_setiau_casgliad.id_is_set_casgliad, is_setiau_casgliad.enw_is_set_casgliad
SELECT is_setiau_casgliad.id_is_set_casgliad, is_setiau_casgliad.enw_is_set_casgliad, COUNT(casgliadau.id_casgliad) AS nifer_casgliadau FROM is_setiau_casgliad LEFT JOIN casgliadau ON is_setiau_casgliad.id_is_set_casgliad = aelodau_is_set_casgliad.id_is_set_casgliad LEFT JOIN dogfennau_mewn_casgliadau ON casgliadau.id_casgliad = dogfennau_mewn_casgliadau.id_casgliad LEFT JOIN gwrthrychau_dogfen ON dogfennau_mewn_casgliadau.id_gwrthrych_dogfen = gwrthrychau_dogfen.id_gwrthrych_dogfen GROUP BY is_setiau_casgliad.id_is_set_casgliad, is_setiau_casgliad.enw_is_set_casgliad
SELECT a.id_gwrthrych_dogfen, COUNT(a.id_gwrthrych_dogfen_cysylltiedig) AS nifer_plant FROM aelodau_is_set_dogfen a JOIN gwrthrychau_dogfen g ON a.id_gwrthrych_dogfen_cysylltiedig = g.id_gwrthrych_dogfen GROUP BY a.id_gwrthrych_dogfen ORDER BY nifer_plant DESC LIMIT 1
SELECT g.id_gwrthrych_dogfen, COUNT(a.id_gwrthrych_dogfen_cysylltiedig) AS faint_o_blant FROM gwrthrychau_dogfen g LEFT JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen GROUP BY g.id_gwrthrych_dogfen
SELECT i.id_is_set_dogfen, (SELECT COUNT(*) FROM aelodau_is_set_dogfen a WHERE a.id_gwrthrych_dogfen_cysylltiedig IS NOT NULL AND a.id_gwrthrych_dogfen = i.id_is_set_dogfen) AS nifer_dogfennau_cysylltiedig FROM is_setiau_dogfen i ORDER BY nifer_dogfennau_cysylltiedig ASC
SELECT g.id_gwrthrych_dogfen, COUNT(dogfennau.id_gwrthrych_dogfen) AS nifer_dogfennau FROM gwrthrychau_dogfen g LEFT JOIN dogfennau_mewn_casgliadau dogfennau ON g.id_gwrthrych_dogfen = dogfennau.id_gwrthrych_dogfen GROUP BY g.id_gwrthrych_dogfen ORDER BY nifer_dogfennau ASC LIMIT 1
SELECT id_is_set_dogfen, COUNT(id_gwrthrych_dogfen_cysylltiedig) AS nifer_dogfennau_cysylltiedig FROM aelodau_is_set_dogfen GROUP BY id_is_set_dogfen HAVING COUNT(id_gwrthrych_dogfen_cysylltiedig) BETWEEN 2 AND 4 ORDER BY id_is_set_dogfen
SELECT COUNT(DISTINCT a.id_gwrthrych_dogfen) AS dogfen_count, (SELECT COUNT(*) FROM aelodau_is_set_dogfen WHERE id_gwrthrych_dogfen_cysylltiedig BETWEEN 2 AND 4) AS cysylltiedig_count FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant BETWEEN 2 AND 4
SELECT DISTINCT g.perchennog FROM gwrthrychau_dogfen g JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen_cysylltiedig JOIN is_setiau_dogfen i ON a.id_is_set_dogfen = i.id_is_set_dogfen WHERE i.enw_is_set_dogfen = 'Braeden'
SELECT DISTINCT g.perchennog FROM gwrthrychau_dogfen g JOIN dogfennau_mewn_casgliadau dm ON g.id_gwrthrych_dogfen = dm.id_gwrthrych_dogfen JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen_cysylltiedig JOIN is_setiau_dogfen isd ON a.id_is_set_dogfen = isd.id_is_set_dogfen WHERE EXISTS ( SELECT 1 FROM aelodau_is_set_casgliad ac JOIN is_setiau_casgliad isc ON ac.id_is_set_casgliad = isc.id_is_set_casgliad WHERE ac.id_is_set_casgliad_cysylltiedig = isd.id_is_set_dogfen AND isc.enw_is_set_casgliad = 'Braeden' )
SELECT "enw_is_set_dogfen" FROM "is_setiau_dogfen" WHERE EXISTS ( SELECT 1 FROM "aelodau_is_set_dogfen" JOIN "gwrthrychau_dogfen" ON "aelodau_is_set_dogfen"."id_gwrthrych_dogfen_cysylltiedig" = "gwrthrychau_dogfen"."id_gwrthrych_dogfen" WHERE "gwrthrychau_dogfen"."perchennog" = 'Braeden' )
SELECT DISTINCT is_setiau_dogfen.enw_is_set_dogfen FROM aelodau_is_set_dogfen JOIN gwrthrychau_dogfen ON aelodau_is_set_dogfen.id_gwrthrych_dogfen_cysylltiedig = gwrthrychau_dogfen.id_gwrthrych_dogfen WHERE gwrthrychau_dogfen.perchennog = 'Braeden'
SELECT is_setiau_dogfen.id_is_set_dogfen, is_setiau_dogfen.enw_is_set_dogfen, (SELECT COUNT(*) FROM dogfennau_mewn_casgliad WHERE id_casgliad IN ( SELECT id_casgliad_rhiant FROM aelodau_is_set_dogfen WHERE id_gwrthrych_dogfen_cysylltiedig IN ( SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_is_set_dogfen = is_setiau_dogfen.id_is_set_dogfen ) ) ) OR id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_is_set_dogfen = is_setiau_dogfen.id_is_set_dogfen ) ) AS nifer_d
SELECT is_setiau_dogfen.id_is_set_dogfen, is_setiau_dogfen.enw_is_set_dogfen, (SELECT COUNT(*) FROM dogfennau_mewn_casgliad WHERE id_casgliad IN ( SELECT id_casgliad_rhiant FROM aelodau_is_set_dogfen WHERE id_gwrthrych_dogfen_cysylltiedig IN ( SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_is_set_dogfen = is_setiau_dogfen.id_is_set_dogfen ) ) ) AND id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_is_set_dogfen = is_setiau_dogfen.id_is_set_dogfen ) ) AS nifer_d
SELECT is_setiau_dogfen.id_is_set_dogfen, is_setiau_dogfen.enw_is_set_dogfen, COUNT(dogfennau.id_gwrthrych_dogfen) AS nifer_dogfennau FROM is_setiau_dogfen JOIN dogfennau_mewn_casgliadau ON dogfennau_mewn_casgliadau.id_casgliad = is_setiau_dogfen.id_is_set_dogfen JOIN aelodau_is_set_dogfen ON aelodau_is_set_dogfen.id_gwrthrych_dogfen = dogfennau_mewn_casgliadau.id_gwrthrych_dogfen GROUP BY is_setiau_dogfen.id_is_set_dogfen, is_setiau_dogfen.enw_is_set_dogfen ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT is_setiau_dogfen.id_is_set_dogfen, is_setiau_dogfen.enw_is_set_dogfen, COUNT(gwrthrychau_dogfen.id_gwrthrych_dogfen) AS nifer_dogfennau FROM is_setiau_dogfen JOIN aelodau_is_set_dogfen ON aelodau_is_set_dogfen.id_is_set_dogfen = is_setiau_dogfen.id_is_set_dogfen JOIN gwrthrychau_dogfen ON gwrthrychau_dogfen.id_gwrthrych_dogfen = aelodau_is_set_dogfen.id_gwrthrych_dogfen_cysylltiedig GROUP BY is_setiau_dogfen.id_is_set_dogfen, is_setiau_dogfen.enw_is_set_dogfen HAVING COUNT(gwrthrychau_dogfen.id_gwrthrych_dogfen) = ( SELECT MAX(COUNT(gwrthrychau_dogfen.id_gwrthrych_dogfen)) FROM is_setiau_dog
SELECT a.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a WHERE a.id_is_set_dogfen IN ( SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000' )
SELECT a.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a JOIN is_setiau_dogfen s ON a.id_is_set_dogfen = s.id_is_set_dogfen WHERE s.enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT isd.enw_is_set_dogfen, gd.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a JOIN is_setiau_dogfen isd ON a.id_is_set_dogfen = isd.id_is_set_dogfen JOIN gwrthrychau_dogfen gd ON a.id_gwrthrych_dogfen_cysylltiedig = gd.id_gwrthrych_dogfen WHERE a.id_gwrthrych_dogfen_cysylltiedig = a.id_gwrthrych_dogfen
SELECT isd.enw_is_set_dogfen, gd.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen ai JOIN is_setiau_dogfen isd ON ai.id_is_set_dogfen = isd.id_is_set_dogfen JOIN gwrthrychau_dogfen gd ON ai.id_gwrthrych_dogfen = gd.id_gwrthrych_dogfen WHERE ai.id_gwrthrych_dogfen_cysylltiedig IS NOT NULL GROUP BY isd.enw_is_set_dogfen, gd.id_gwrthrych_dogfen ORDER BY isd.enw_is_set_dogfen
SELECT c.enw_casgliad FROM dogfennau_mewn_casgliadau d JOIN casgliadau c ON d.id_casgliad = c.id_casgliad JOIN gwrthrychau_dogfen w ON d.id_gwrthrych_dogfen = w.id_gwrthrych_dogfen WHERE w.perchennog = 'Ransom'
SELECT "enw_casgliad" FROM "casgliadau" WHERE "perchennog" = 'Ransom' AND EXISTS ( SELECT 1 FROM "dogfennau_mewn_casgliadau" dm JOIN "gwrthrychau_dogfen" g ON dm."id_gwrthrych_dogfen" = g."id_gwrthrych_dogfen" WHERE dm."id_casgliad" = "casgliadau"."id_casgliad" AND g."perchennog" = 'Ransom' )
SELECT a.id_gwrthrych_dogfen, d.id_is_set_dogfen, d.enw_is_set_dogfen FROM dogfennau_mewn_casgliadau a JOIN casgliadau c ON a.id_casgliad = c.id_casgliad JOIN aelodau_is_set_casgliad e ON c.id_casgliad = e.id_casgliad_cysylltiedig JOIN is_setiau_casgliad s ON e.id_is_set_casgliad = s.id_is_set_casgliad JOIN gwrthrychau_dogfen g ON a.id_gwrthrych_dogfen = g.id_gwrthrych_dogfen JOIN aelodau_is_set_dogfen d ON g.id_gwrthrych_dogfen = d.id_gwrthrych_dogfen WHERE e.id_is_set_casgliad IN (SELECT id_is_set_casgliad FROM is_setiau_casgliad)
SELECT g.id_gwrthrych_dogfen, COUNT(d.id_casgliad) AS faint_gasgliadau FROM gwrthrychau_dogfen g LEFT JOIN dogfennau_mewn_casgliadau d ON g.id_gwrthrych_dogfen = d.id_gwrthrych_dogfen GROUP BY g.id_gwrthrych_dogfen
SELECT COUNT(*) AS "Brosedd o ddogfennau" FROM dogfennau_mewn_casgliadau WHERE casgliadau.enw_casgliad = 'Gorau'
SELECT COUNT(*) AS nifer_dogfennau FROM dogfennau_mewn_casgliadau JOIN casgliadau ON dogfennau_mewn_casgliadau.id_casgliad = casgliadau.id_casgliad WHERE casgliadau.enw_casgliad = 'Gorau'
SELECT g.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau d JOIN casgliadau c ON d.id_casgliad = c.id_casgliad JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig JOIN is_setiau_casgliad s ON a.id_is_set_casgliad = s.id_is_set_casgliad WHERE c.enw_casgliad = 'Gorau'
SELECT COUNT("id_gwrthrych_dogfen") AS nifer_gwrthrych FROM "dogfennau_mewn_casgliadau" WHERE "casgliadau"."enw_casgliad" = 'Gorau'
SELECT c.enw_casgliad, c.id_casgliad, COUNT(d.id_gwrthrych_dogfen) AS nifer_dogfennau FROM casgliadau c JOIN dogfennau_mewn_casgliadau d ON c.id_casgliad = d.id_casgliad GROUP BY c.id_casgliad, c.enw_casgliad ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT c.enw_casgliad, c.id_casgliad, COUNT(d.id_gwrthrych_dogfen) AS nifer_dogfennau FROM casgliadau c JOIN dogfennau_mewn_casgliadau d ON c.id_casgliad = d.id_casgliad WHERE c.enw_casgliad = 'Gorau' GROUP BY c.id_casgliad, c.enw_casgliad HAVING COUNT(d.id_gwrthrych_dogfen) = (SELECT MAX(nifer) FROM ( SELECT COUNT(d.id_gwrthrych_dogfen) AS nifer FROM dogfennau_mewn_casgliadau d JOIN casgliadau c ON d.id_casgliad = c.id_casgliad WHERE c.enw_casgliad = 'Gorau' ) subquery) ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT g.id_gwrthrych_dogfen FROM gwrthrychau_dogfen g JOIN dogfennau_mewn_casgliadau dm ON g.id_gwrthrych_dogfen = dm.id_gwrthrych_dogfen JOIN casgliadau c ON dm.id_casgliad = c.id_casgliad JOIN aelodau_is_set_casgliad ais ON c.id_casgliad = ais.id_casgliad_cysylltiedig JOIN is_setiau_casgliad isc ON ais.id_is_set_casgliad = isc.id_is_set_casgliad WHERE isc.enw_is_set_casgliad = 'Gorau' AND g.perchennog LIKE '%2000%'
SELECT DISTINCT a.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a JOIN is_setiau_dogfen s ON a.id_is_set_dogfen = s.id_is_set_dogfen AND s.enw_is_set_dogfen = 'Gorau for 2000' JOIN aelodau_is_set_casgliad c ON a.id_gwrthrych_dogfen_cysylltiedig = c.id_casgliad_cysylltiedig JOIN casgliadau d ON c.id_casgliad_cysylltiedig = d.id_casgliad AND d.enw_casgliad = 'Gorau' JOIN gwrthrychau_dogfen g ON a.id_gwrthrych_dogfen = g.id_gwrthrych_dogfen
SELECT g.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau d JOIN casgliadau c ON d.id_casgliad = c.id_casgliad JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig JOIN is_setiau_casgliad s ON a.id_is_set_casgliad = s.id_is_set_casgliad WHERE c.enw_casgliad = 'Gorau' AND NOT EXISTS ( SELECT 1 FROM aelodau_is_set_dogfen d2 JOIN is_setiau_dogfen d ON d2.id_is_set_dogfen = d.id_is_set_dogfen WHERE d2.id_gwrthrych_dogfen = g.id_gwrthrych_dogfen AND d.enw_is_set_dogfen = 'Gorau' AND d.manylion_is_set_dogfen LIKE '%2000%' )
SELECT DISTINCT g.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau d JOIN casgliadau c ON d.id_casgliad = c.id_casgliad JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig WHERE c.enw_casgliad = 'Gorau' AND a.id_is_set_casgliad NOT IN ( SELECT id_is_set_casgliad FROM is_setiau_casgliad WHERE enw_is_set_casgliad = 'Gorau for 2000' )
SELECT DISTINCT a.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a JOIN is_setiau_dogfen s ON a.id_is_set_dogfen = s.id_is_set_dogfen WHERE s.enw_is_set_dogfen = 'Gorau' AND s.manylion_is_set_dogfen LIKE '%2000%' UNION SELECT d.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau d JOIN casgliadau c ON d.id_casgliad = c.id_casgliad JOIN aelodau_is_set_casgliad ac ON c.id_casgliad = ac.id_casgliad_cysylltiedig JOIN is_setiau_casgliad sc ON ac.id_is_set_casgliad = sc.id_is_set_casgliad WHERE sc.enw_is_set_casgliad = 'Gorau'
SELECT DISTINCT a.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a LEFT JOIN is_setiau_dogfen s ON a.id_is_set_dogfen = s.id_is_set_dogfen AND s.enw_is_set_dogfen = 'Gorau for 2000' UNION SELECT DISTINCT d.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau d JOIN casgliadau c ON d.id_casgliad = c.id_casgliad AND c.enw_casgliad = 'Gorau' JOIN gwrthrychau_dogfen g ON d.id_gwrthrych_dogfen = g.id_gwrthrych_dogfen
SELECT DISTINCT c.enw_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig JOIN is_setiau_casgliad s ON a.id_is_set_casgliad = s.id_is_set_casgliad WHERE c.enw_casgliad = 'Gorau'
SELECT c.enw_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig JOIN is_setiau_casgliad s ON a.id_is_set_casgliad = s.id_is_set_casgliad WHERE s.enw_is_set_casgliad = 'Gorau'
SELECT c.enw_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig WHERE EXISTS ( SELECT 1 FROM casgliadau c2 WHERE c2.id_casgliad_rhiant = c.id_casgliad AND c2.enw_casgliad = 'Gorau' )
SELECT COUNT(DISTINCT c.id_casgliad) AS "Number of Collections" FROM aelodau_is_set_casgliad a JOIN is_setiau_casgliad s ON a.id_is_set_casgliad = s.id_is_set_casgliad JOIN casgliadau c ON a.id_casgliad_cysylltiedig = c.id_casgliad WHERE s.enw_is_set_casgliad = 'Gorau'
SELECT "enw_is_set_casgliad" FROM "is_setiau_casgliad" WHERE EXISTS ( SELECT 1 FROM "aelodau_is_set_casgliad" a JOIN "casgliadau" c ON a.id_casgliad_cysylltiedig = c.id_casgliad WHERE c.enw_casgliad = 'Gorau' )
SELECT "id_is_set_casgliad", "enw_is_set_casgliad", "manylion_is_set_casgliad" FROM "is_setiau_casgliad" WHERE EXISTS ( SELECT 1 FROM "aelodau_is_set_casgliad" a JOIN "casgliadau" c ON a."id_casgliad_cysylltiedig" = c."id_casgliad" WHERE c."enw_casgliad" = 'Gorau' )
SELECT COUNT(*) AS "NumberOfSongs" FROM caneuon WHERE enw LIKE '%Cariad%'
SELECT c.enw FROM caneuon c ORDER BY c.enw ASC
SELECT c.enw, c.iaith FROM caneuon c
SELECT MAX(ansawdd_sain_llais) AS sgôr_uchaf, MIN(ansawdd_sain_llais) AS sgôr_isaf FROM sgor_perfformiad
SELECT s.ansawdd_sain_llais, s.tempo_rhythm, s.presenoldeb_llwyfan FROM sgor_perfformiad s JOIN cyfranogwyr c ON s.id_cyfranogwr = c.id WHERE c.enw = 'Freeway'
SELECT c.id, c.iaith, c.artist_gwreiddiol FROM caneuon c LEFT JOIN sgor_perfformiad s ON c.id = s.id_caneuon WHERE c.enw != 'Love' AND s.id_caneuon IS NULL
SELECT c.enw, c.artist_gwreiddiol FROM caneuon c JOIN sgor_performiad s ON c.id = s.id_caneuon WHERE c.cyfieithiad_saesneg = 'All the streets of love'
SELECT s.ansawdd_sain_llais, s.presenoldeb_llwyfan FROM sgor_perfformiad s JOIN caneuon c ON s.id_caneuon = c.id WHERE c.cyfieithiad_saesneg IS NOT NULL
SELECT c.id, c.enw FROM cyfranogwyr c JOIN sgor_perfformiad s ON c.id = s.id_cyfranogwr JOIN caneuon n ON s.id_caneuon = n.id GROUP BY c.id, c.enw HAVING COUNT(DISTINCT n.id) >= 2
SELECT c.id, c.enw, c.poblogrwydd FROM cyfranogwyr c JOIN sgor_perfformiad s ON c.id = s.id_cyfranogwr JOIN caneuon n ON s.id_caneuon = n.id GROUP BY c.id, c.enw, c.poblogrwydd ORDER BY COUNT(s.id_caneuon) DESC
SELECT c.id, c.enw FROM cyfranogwyr c JOIN sgor_perfformiad s ON c.id = s.id_cyfranogwr WHERE s.ansawdd_sain_llais = 5 OR s.tempo_rhythm = 5
SELECT ansawdd_sain_llais FROM sgor_perfformiad JOIN caneuon ON sgor_perfformiad.id_caneuon = caneuon.id WHERE caneuon.cyfieithiad_saesneg = 'Merched y Balcanau' AND caneuon.iaith = 'Saesneg'
SELECT c.id, c.enw FROM caneuon c JOIN ( SELECT c.id_caneuon, COUNT(*) as cyfranogwyr FROM sgor_perfformiad GROUP BY c.id_caneuon ORDER BY cyfranogwyr DESC LIMIT 1 ) perf ON c.id = perf.id_caneuon JOIN cyfranogwyr g ON perf.id_cyfranogwr = g.id
SELECT COUNT(*) AS berfformiadau FROM sgor_perfformiad WHERE presenoldeb_llwyfan BETWEEN 7 AND 9
SELECT COUNT(*) AS "NumberOfUnperformedSongs" FROM caneuon WHERE EXISTS ( SELECT 1 FROM sgor_perfformiad WHERE id_caneuon = caneuon.id AND id_cyfranogwr NOT IN (SELECT id FROM cyfranogwyr WHERE poblogrwydd = 0) )
SELECT c.iaith, AVG(s.tempo_rhythm) AS sgoriau_rhythm_cyfartalog FROM caneuon c LEFT JOIN sgor_perfformiad s ON c.id = s.id_caneuon GROUP BY c.iaith
SELECT DISTINCT c.enw FROM sgor_perfformiad s JOIN caneuon c ON s.id_caneuon = c.id WHERE c.iaith = 'Saesneg' AND EXISTS (SELECT 1 FROM cyfranogwyr g WHERE g.id = s.id_cyfranogwr)
SELECT c.enw, c.poblogrwydd FROM cyfranogwyr c JOIN sgor_perfformiad s ON c.id = s.id_cyfranogwr JOIN caneuon n ON s.id_caneuon = n.id WHERE n.iaith IN ('Croateg', 'Saesneg')
SELECT c.enw FROM caneuon c JOIN sgor_performiad s ON c.id = s.id_caneuon WHERE c.cyfieithiad_saesneg LIKE '%Yw%'
SELECT c.enw, sg.ansawdd_sain_llais FROM sgor_perfformiad sg JOIN caneuon c ON sg.id_caneuon = c.id JOIN cyfranogwyr gw ON sg.id_cyfranogwr = gw.id WHERE sg.tempo_rhythm > 5 ORDER BY sg.ansawdd_sain_llais DESC
SELECT COUNT("cod_dinas") AS "ddinasoedd_gennym" FROM "myfyriwr"
SELECT COUNT(DISTINCT "cod_dinas") FROM "dinas"
SELECT DISTINCT t.talaith FROM myfyriwr m JOIN pellter_uniongyrchol p ON m.cod_dinas = p.cod_dinas1 OR m.cod_dinas = p.cod_dinas2 JOIN dinas d ON m.cod_dinas = d.cod_dinas JOIN dinas t ON p.cod_dinas1 = t.cod_dinas OR p.cod_dinas2 = t.cod_dinas WHERE m.cod_dinas IS NOT NULL
SELECT DISTINCT t.talaith FROM myfyriwr m JOIN pellter_uniongyrchol p ON m.cod_dinas = p.cod_dinas1 OR m.cod_dinas = p.cod_dinas2 JOIN dinas d ON m.cod_dinas = d.cod_dinas JOIN dinas t ON p.cod_dinas1 = t.cod_dinas OR p.cod_dinas2 = t.cod_dinas WHERE m.cod_dinas IS NOT NULL
SELECT DISTINCT gwlad FROM myfyriwr WHERE gwlad IS NOT NULL
SELECT DISTINCT gwlad FROM dinas
SELECT dinas.cod_dinas, dinas.enw_dinas, dinas.talaith, dinas.gwlad FROM dinas
SELECT DISTINCT dinas.enw_dinas, dinas.cod_dinas, dinas.talaith, dinas.gwlad FROM dinas
SELECT lledred, hydred FROM dinas WHERE enw_dinas = 'Baltimore'
SELECT lledred, hydred FROM dinas WHERE enw_dinas = 'Baltimore'
SELECT "enw_dinas" FROM "dinas" WHERE "talaith" = 'PA'
SELECT enw_dinas FROM dinas WHERE talaith = 'PA'
SELECT "enw_dinas", "talaith", "gwlad" FROM "dinas" WHERE "gwlad" = 'Canada'
SELECT COUNT(DISTINCT "cod_dinas") FROM "dinas" WHERE "gwlad" = 'Canada'
SELECT enw_dinas FROM dinas ORDER BY lledred
SELECT enw_dinas FROM dinas ORDER BY lledred
SELECT d.talaith, COUNT(d.cod_dinas) AS nifer_dinasoedd FROM dinas d GROUP BY d.talaith
SELECT COUNT(DISTINCT dinas.cod_dinas) AS num_dinas_per_talaith, dinas.talaith FROM dinas GROUP BY dinas.talaith
SELECT d.gwlad, COUNT(d.cod_dinas) AS nifer_dinasoedd FROM dinas d GROUP BY d.gwlad
SELECT COUNT(DISTINCT dinas.cod_dinas), dinas.gwlad FROM dinas GROUP BY dinas.gwlad ORDER BY COUNT(DISTINCT dinas.cod_dinas) DESC
SELECT DISTINCT t.talaith FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 JOIN myfyriwr m ON m.cod_dinas = d.cod_dinas GROUP BY t.talaith HAVING COUNT(DISTINCT d.cod_dinas) >= 2
SELECT t.talaith FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 GROUP BY d.talaith, d.cod_dinas HAVING COUNT(DISTINCT d.cod_dinas) >= 2
SELECT t.talaith, COUNT(d.cod_dinas) AS nifer_dinasoedd FROM dinas d JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY t.talaith ORDER BY nifer_dinasoedd DESC LIMIT 1
SELECT t.talaith FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 GROUP BY d.talaith, d.cod_dinas HAVING COUNT(p.cod_dinas1) + COUNT(p.cod_dinas2) = (SELECT MAX(SUM(COUNT(*))) FROM ( SELECT COUNT(cod_dinas1) + COUNT(cod_dinas2) AS dinas_count FROM pellter_uniongyrchol GROUP BY cod_dinas1, cod_dinas2 )) ORDER BY COUNT(p.cod_dinas1) + COUNT(p.cod_dinas2) DESC LIMIT 1
SELECT gwlad, COUNT(*) AS nifer_dinasoedd FROM dinas GROUP BY gwlad ORDER BY nifer_dinasoedd ASC LIMIT 1
SELECT gwlad FROM myfyriwr JOIN pellter_uniongyrchol ON cod_dinas1 = cod_dinas JOIN dinas ON dinas.cod_dinas = pellter_uniongyrchol.cod_dinas1 GROUP BY gwlad HAVING COUNT(DISTINCT dinas.cod_dinas) = (SELECT MIN(COUNT(DISTINCT cod_dinas)) FROM dinas JOIN pellter_uniongyrchol ON dinas.cod_dinas = pellter_uniongyrchol.cod_dinas1 JOIN myfyriwr ON myfyriwr.cod_dinas = pellter_uniongyrchol.cod_dinas1)
SELECT "enw_cyntaf", "cyfenw" FROM "myfyriwr" WHERE "talaith" = 'MD'
SELECT cyfenw, enw_cyntaf FROM myfyriwr WHERE cod_dinas IN (SELECT cod_dinas FROM dinas WHERE talaith = 'MD')
SELECT COUNT(*) FROM "myfyriwr" WHERE EXISTS ( SELECT 1 FROM "dinas" WHERE "cod_dinas" = 'CN' AND "gwlad" = 'Cymru' )
SELECT COUNT(*) FROM myfyriwr WHERE cod_dinas IN (SELECT cod_dinas FROM dinas WHERE gwlad = 'Tsieina')
SELECT "enw_cyntaf", "prif_bwnc" FROM "myfyriwr" WHERE "cod_dinas" = 'Baltimore' AND "talaith" = 'Maryland' AND "gwlad" = 'Unedig'
SELECT "enw_cyntaf", "prif_bwnc" FROM "myfyriwr" WHERE "cod_dinas" = 'BALTIMORE' AND EXISTS ( SELECT 1 FROM "pellter_uniongyrchol" WHERE "cod_dinas1" = 'BALTIMORE' OR "cod_dinas2" = 'BALTIMORE' )
SELECT COUNT(*) AS nifer_myfyrwyr, gwlad FROM myfyriwr JOIN dinas ON myfyriwr.cod_dinas = dinas.cod_dinas GROUP BY gwlad
SELECT COUNT("id_myfyriwr") AS count_fyfyrwyr_per_country FROM "myfyriwr" JOIN "dinas" ON "myfyriwr"."cod_dinas" = "dinas"."cod_dinas" GROUP BY "dinas"."gwlad" ORDER BY "dinas"."gwlad"
SELECT SUM(cynghorydd) AS nifer_myfyrwyr FROM myfyriwr
SELECT COUNT("id_myfyriwr") AS Faint_o_Fyfyrwyr FROM "myfyriwr" JOIN "pellter_uniongyrchol" ON "myfyriwr"."cod_dinas" IN ( SELECT "cod_dinas1" FROM "pellter_uniongyrchol" UNION SELECT "cod_dinas2" FROM "pellter_uniongyrchol" ) GROUP BY "cod_dinas"
SELECT t.talaith, COUNT(m.id_myfyriwr) AS nifer_fyfyrwyr FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas GROUP BY t.talaith ORDER BY nifer_fyfyrwyr DESC LIMIT 1
SELECT t.talaith FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 JOIN myfyriwr m ON p.cod_dinas1 = m.cod_dinas GROUP BY d.talaith ORDER BY SUM(m.prif_bwnc) DESC LIMIT 1
SELECT "gwlad", COUNT(*) AS "nifer_mryfyrwyr" FROM "myfyriwr" GROUP BY "gwlad" ORDER BY "nifer_mryfyrwyr" ASC LIMIT 1
SELECT gwlad, COUNT(*) AS nifer_mryfyrwyr FROM myfyriwr JOIN dinas ON myfyriwr.cod_dinas = dinas.cod_dinas GROUP BY gwlad ORDER BY nifer_mryfyrwyr ASC LIMIT 1
SELECT d.enw_dinas FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.cod_dinas, d.enw_dinas HAVING COUNT(m.id_myfyriwr) >= 3
SELECT DISTINCT d.enw_dinas FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.cod_dinas, d.enw_dinas HAVING COUNT(m.id_myfyriwr) >= 3
SELECT DISTINCT t.talaith FROM dinas d JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.cod_dinas, d.talaith HAVING COUNT(m.id_myfyriwr) > 5
SELECT DISTINCT t.talaith FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas JOIN (SELECT t.talaith, COUNT(*) AS myfyriwr_count FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas GROUP BY t.talaith) t ON d.talaith = t.talaith WHERE myfyriwr_count > 5
SELECT "id_myfyriwr" FROM "myfyriwr" WHERE "cod_dinas" NOT IN (SELECT "cod_dinas" FROM "dinas" WHERE "gwlad" = 'UDA')
SELECT id_myfyriwr FROM myfyriwr WHERE cod_dinas NOT IN (SELECT cod_dinas FROM pellter_uniongyrchol WHERE pellter = 1)
SELECT "id_myfyriwr" FROM "myfyriwr" WHERE "rhyw" = 'F' AND EXISTS ( SELECT 1 FROM "pellter_uniongyrchol" p JOIN "dinas" d ON p."cod_dinas1" = d."cod_dinas" WHERE d."talaith" = 'PA' )
SELECT id_myfyriwr FROM myfyriwr WHERE talaith IN (SELECT talaith FROM dinas WHERE cod_dinas IN (SELECT cod_dinas2 FROM pellter_uniongyrchol WHERE pellter = 1)) AND rhyw = 'benywaidd'
SELECT "id_myfyriwr" FROM "myfyriwr" WHERE "rhyw" = 'Gwrywaidd' AND EXISTS ( SELECT 1 FROM "pellter_uniongyrchol" WHERE "cod_dinas1" NOT IN (SELECT "cod_dinas" FROM "dinas" WHERE "gwlad" = 'UDA') OR "cod_dinas2" NOT IN (SELECT "cod_dinas" FROM "dinas" WHERE "gwlad" = 'UDA') )
SELECT "id_myfyriwr" FROM "myfyriwr" WHERE "rhyw" = 'Gwrywaidd' AND "id_myfyriwr" NOT IN ( SELECT "id_myfyriwr" FROM "myfyriwr" WHERE "prif_bwnc" = 1 )
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = 'BAL' AND cod_dinas2 = 'CHI'
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = 'BAL' AND cod_dinas2 = 'CHI'
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = '01' AND cod_dinas2 = '18'
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = '01' AND cod_dinas2 = '18'
SELECT AVG(p.pellter) AS cyfartalog, MIN(p.pellter) AS lleiaf, MAX(p.pellter) AS mwyaf FROM pellter_uniongyrchol p JOIN dinas d1 ON p.cod_dinas1 = d1.cod_dinas JOIN dinas d2 ON p.cod_dinas2 = d2.cod_dinas
SELECT AVG(p.pellter) AS cyfartalog, MIN(p.pellter) AS lleiaf, MAX(p.pellter) AS mwyaf FROM pellter_uniongyrchol p JOIN dinas d1 ON p.cod_dinas1 = d1.cod_dinas JOIN dinas d2 ON p.cod_dinas2 = d2.cod_dinas WHERE d1.cod_dinas < d2.cod_dinas
SELECT d.enw_dinas FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 WHERE p.pellter = (SELECT MAX(pellter) FROM pellter_uniongyrchol) LIMIT 2
SELECT DISTINCT d.cod_dinas FROM pellter_uniongyrchol p JOIN dinas d ON p.cod_dinas1 = d.cod_dinas OR p.cod_dinas2 = d.cod_dinas WHERE p.pellter = (SELECT MAX(pellter) FROM pellter_uniongyrchol)
SELECT d.enw_dinas, p.pellter FROM pellter_uniongyrchol p JOIN dinas d ON p.cod_dinas1 = d.cod_dinas UNION SELECT d.enw_dinas, p.pellter FROM pellter_uniongyrchol p JOIN dinas d ON p.cod_dinas2 = d.cod_dinas WHERE p.pellter > (SELECT AVG(pellter) FROM pellter_uniongyrchol) ORDER BY p.pellter DESC LIMIT 2
SELECT DISTINCT d.cod_dinas FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 WHERE p.pellter > (SELECT AVG(pellter) FROM pellter_uniongyrchol)
SELECT d.enw_dinas FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 WHERE p.pellter < 1000 LIMIT 2
SELECT DISTINCT d.cod_dinas FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas IN (p.cod_dinas1, p.cod_dinas2) WHERE p.pellter < 1000
SELECT SUM(pellter) AS cyfanswm_pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = 'BAL' OR cod_dinas2 = 'BAL'
SELECT SUM(pellter) AS swm_y_pellteroedd FROM pellter_uniongyrchol WHERE cod_dinas1 = 'BAL' OR cod_dinas2 = 'BAL'
SELECT AVG(pellter) AS cyfartalog_pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = 'Boston' OR cod_dinas2 = 'Boston'
SELECT AVG(pellter) AS cyfartalog_pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = 'Boston' OR cod_dinas2 = 'Boston'
SELECT d.enw_dinas FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 WHERE p.cod_dinas2 = 'Chicago' ORDER BY p.pellter LIMIT 1
SELECT d.enw_dinas FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 WHERE p.cod_dinas2 = 'Chicago' ORDER BY p.pellter ASC LIMIT 1
SELECT enw_dinas FROM dinas WHERE gwlad = 'Unwyl' AND lledred = (SELECT MAX(lledred) FROM dinas WHERE gwlad = 'Unwyl')
SELECT d.enw_dinas FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 WHERE p.pellter = (SELECT MAX(pellter) FROM pellter_uniongyrchol) AND d.talaith = 'Boston'
SELECT d.cod_dinas, SUM(p.pellter) AS cyfanswm_pellter FROM dinas d LEFT JOIN pellter_uniongyrchol p ON d.cod_dinas IN (p.cod_dinas1, p.cod_dinas2) GROUP BY d.cod_dinas
SELECT d.cod_dinas, SUM(p.pellter) AS swm_pellteroedd FROM dinas d LEFT JOIN pellter_uniongyrchol p ON d.cod_dinas IN (p.cod_dinas1, p.cod_dinas2) GROUP BY d.cod_dinas
SELECT d.enw_dinas, AVG(p.pellter) AS pellter_cyfartalog FROM dinas d LEFT JOIN pellter_uniongyrchol p ON d.cod_dinas IN (p.cod_dinas1, p.cod_dinas2) GROUP BY d.cod_dinas, d.enw_dinas
SELECT d.enw_dinas, (SUM(p.pellter)::NUMBER / NULLIF(COUNT(DISTINCT p.cod_dinas1) + COUNT(DISTINCT p.cod_dinas2), 0)) AS cyfartalog_pellter FROM dinas d LEFT JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 GROUP BY d.cod_dinas, d.enw_dinas ORDER BY d.enw_dinas
SELECT SUM(pellter) AS total_union FROM pellter_uniongyrchol WHERE (cod_dinas1 IN (SELECT cod_dinas FROM myfyriwr WHERE enw_cyntaf = 'Smith' AND cyfenw = 'Linda') OR cod_dinas2 IN (SELECT cod_dinas FROM myfyriwr WHERE enw_cyntaf = 'Smith' AND cyfenw = 'Linda')) AND (cod_dinas1 IN (SELECT cod_dinas FROM myfyriwr WHERE enw_cyntaf = 'Kim' AND cyfenw = 'Tracy') OR cod_dinas2 IN (SELECT cod_dinas FROM myfyriwr WHERE enw_cyntaf = 'Kim' AND cyfenw = 'Tracy'))
SELECT p.pellter FROM pellter_uniongyrchol p JOIN myfyriwr m ON m.cod_dinas = p.cod_dinas1 WHERE m.enw_cyntaf IN ('Linda Smith', 'Tracy Kim') UNION SELECT p.pellter FROM pellter_uniongyrchol p JOIN myfyriwr m ON m.cod_dinas = p.cod_dinas2 WHERE m.enw_cyntaf IN ('Linda Smith', 'Tracy Kim')
SELECT "enw_cyntaf", "cyfenw" FROM "myfyriwr" WHERE "cod_dinas" IN ( SELECT "cod_dinas1" FROM "pellter_uniongyrchol" WHERE "cod_dinas2" = ( SELECT "cod_dinas" FROM "dinas" WHERE "enw_dinas" = 'Linda Smith' ) )
SELECT "enw_cyntaf" || ' ' || "cyfenw" AS "Enw_Llawn" FROM "myfyriwr" WHERE "cod_dinas" IN ( SELECT "cod_dinas1" FROM "pellter_uniongyrchol" WHERE "cod_dinas2" = ( SELECT "cod_dinas" FROM "dinas" WHERE "enw_dinas" = 'Linda Smith' ) )
SELECT t.talaith FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas WHERE m.enw_cyntaf = 'Linda' AND m.id_myfyriwr IN ( SELECT m2.id_myfyriwr FROM myfyriwr m2 JOIN pellter_uniongyrchol p ON m2.cod_dinas = p.cod_dinas1 WHERE m2.enw_cyntaf = 'Linda' AND p.pellter = 1 )
SELECT t.talaith FROM myfyriwr m JOIN pellter_uniongyrchol p ON m.cod_dinas = p.cod_dinas1 JOIN dinas t ON p.cod_dinas1 = t.cod_dinas WHERE m.enw_cyntaf = 'Linda' AND m.cod_dinas IN ( SELECT p.cod_dinas1 FROM pellter_uniongyrchol p JOIN myfyriwr m ON p.cod_dinas1 = m.cod_dinas WHERE m.enw_cyntaf = 'Linda' )
SELECT m.enw, m.oedran FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE m.oedran > 30
SELECT m.enw, m.oedran FROM morwyr m WHERE m.oedran > 30
SELECT m.enw, m.oedran FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE m.oedran < 30
SELECT m.enw, m.oedran FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE m.oedran < 30
SELECT c.enw, c.lliw FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch WHERE EXISTS (SELECT 1 FROM morwyr m WHERE m.id_morwr = 1 AND m.id_morwr = a.id_morwr)
SELECT DISTINCT a.id_cwch FROM archebion a JOIN morwyr m ON a.id_morwr = m.id_morwr WHERE m.id_morwr = 1
SELECT "enw" FROM "cychod" WHERE "id_cwch" = 102
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_cwch = 102
SELECT DISTINCT id_cwch FROM archebion
SELECT DISTINCT c.id_cwch FROM archebion a JOIN cychod c ON a.id_cwch = c.id_cwch
SELECT m.enw FROM morwyr m WHERE m.enw LIKE '%e%'
SELECT m.enw FROM morwyr m WHERE m.enw LIKE '%e%'
SELECT DISTINCT m.id_morwr FROM morwyr m WHERE m.oedran > ( SELECT MAX(m2.oedran) FROM morwyr m2 WHERE m2.id_morwr != m.id_morwr )
SELECT DISTINCT a.id_morwr FROM archebion a JOIN morwyr m ON a.id_morwr = m.id_morwr WHERE m.oedran = ( SELECT MIN(oedran) FROM morwyr WHERE id_morwr != a.id_morwr )
SELECT m.enw FROM morwyr m WHERE m.id_morwr NOT IN ( SELECT id_morwr FROM archebion a JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.sgor > 7 ) AND m.oedran > ( SELECT MAX(a.oedran) FROM archebion a JOIN morwyr m2 ON a.id_morwr = m2.id_morwr WHERE m2.sgor > 7 )
SELECT DISTINCT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE EXISTS ( SELECT 1 FROM morwyr m2 WHERE m2.id_morwr != m.id_morwr AND m2.sgor > 7 AND m.oedran < m2.oedran )
SELECT m.id_morwr, m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr GROUP BY m.id_morwr, m.enw HAVING COUNT(a.id_cwch) >= 1
SELECT m.enw, m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr GROUP BY m.id_morwr, m.enw HAVING COUNT(a.id_cwch) >= 1
SELECT m.id_morwr, m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr GROUP BY m.id_morwr, m.enw HAVING COUNT(a.id_cwch) > 1
SELECT DISTINCT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr GROUP BY m.id_morwr, m.enw HAVING COUNT(a.id_cwch) >= 2
SELECT DISTINCT m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT m.sgor FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT m.id_morwr AS sid, m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT m.id_morwr, m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT DISTINCT m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT DISTINCT m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE EXISTS ( SELECT 1 FROM cychod c WHERE c.id_cwch IN ( (SELECT id_cwch FROM archebion WHERE lliw = 'coch'), (SELECT id_cwch FROM archebion WHERE lliw = 'glas') ) )
SELECT m.id_morwr AS sid, m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT m.id_morwr, m.enw FROM morwyr m WHERE EXISTS ( SELECT 1 FROM archebion a WHERE a.id_morwr = m.id_morwr AND ( (a.id_cwch IN (SELECT id_cwch FROM cychod WHERE lliw = 'coch')) OR (a.id_cwch IN (SELECT id_cwch FROM cychod WHERE lliw = 'glas')) ) )
SELECT DISTINCT m.id_morwr FROM morwyr m LEFT JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_morwr IS NULL
SELECT DISTINCT m.id_morwr FROM morwyr m LEFT JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_morwr IS NULL
SELECT m.enw, m.id_morwr FROM morwyr m LEFT JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_morwr IS NULL
SELECT "id_morwr", "enw" FROM "morwyr" WHERE NOT EXISTS ( SELECT 1 FROM "archebion" WHERE "archebion"."id_morwr" = "morwyr"."id_morwr" )
SELECT m.id_morwr FROM morwyr m LEFT JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_morwr IS NULL
SELECT m.id_morwr FROM morwyr m LEFT JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_morwr IS NULL
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_cwch = 103
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_cwch = (SELECT id_cwch FROM cychod WHERE id_cwch = 103)
SELECT m.enw FROM morwyr m WHERE m.id_morwr IN ( SELECT a.id_morwr FROM archebion a WHERE EXISTS ( SELECT 1 FROM morwyr m2 WHERE m2.enw = 'Luis' AND m2.id_morwr = a.id_morwr ) AND m.sgor > ( SELECT MAX(m2.sgor) FROM morwyr m2 WHERE m2.enw = 'Luis' ) )
SELECT m.enw FROM morwyr m WHERE EXISTS ( SELECT 1 FROM archebion a WHERE a.id_morwr = m.id_morwr AND ( SELECT MAX(a2.id_morwr) FROM archebion a2 WHERE a2.id_cwch = a.id_cwch AND a2.diwrnod = 'Luis' ) < m.id_morwr )
SELECT m.enw FROM morwyr m WHERE m.id_morwr NOT IN ( SELECT am.id_morwr FROM archebion am WHERE EXISTS ( SELECT 1 FROM archebion a WHERE a.id_morwr = am.id_morwr AND a.diwrnod = 'Luis' ) ) AND m.sgor > ( SELECT MAX(sgor) FROM morwyr WHERE enw = 'Luis' )
SELECT m.enw FROM morwyr m WHERE m.id_morwr IN ( SELECT id_morwr FROM archebion WHERE id_cwch IN ( SELECT id_cwch FROM cychod WHERE enw = 'Luis' ) ) AND m.sgor > ( SELECT MAX(sgor) FROM morwyr WHERE enw = 'Luis' )
SELECT m.enw, m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE m.sgor > 2
SELECT m.enw, m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE m.sgor >= 3
SELECT m.enw, m.oedran FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.diwrnod = 'hynaf' ORDER BY m.id_morwr ASC LIMIT 1
SELECT m.enw, m.oedran FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE m.oedran = (SELECT MAX(oedran) FROM morwyr)
SELECT COUNT(*) AS faint_o_forwyr FROM morwyr
SELECT COUNT(*) FROM morwyr WHERE sgor = 0
SELECT AVG(oedran) FROM morwyr WHERE sgor = 7
SELECT AVG(oedran) AS oedran_cyfartalog FROM morwyr WHERE sgor >= 7
SELECT COUNT(*) AS "Faint o forwyr" FROM morwyr WHERE enw LIKE 'D%'
SELECT COUNT(*) FROM morwyr WHERE enw LIKE 'D%'
SELECT AVG(m.sgor) AS sgor_cyfartalog, MAX(m.oedran) AS oedran_mwyaf FROM morwyr m
SELECT AVG(m.sgor) AS sgor_cyfartalog, MAX(m.oedran) AS oedran_mwyaf FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr GROUP BY m.id_morwr
SELECT COUNT(*) AS nifer_archebion, c.enw AS enw_cwch FROM cychod c LEFT JOIN archebion a ON c.id_cwch = a.id_cwch GROUP BY c.id_cwch, c.enw
SELECT COUNT(*) AS cychod_count FROM cychod WHERE EXISTS ( SELECT 1 FROM archebion WHERE id_cwch = cychod.id_cwch )
SELECT COUNT(*) AS nifer_archebion FROM archebion WHERE id_cwch > 50
SELECT COUNT(*) AS cychod_count FROM cychod WHERE EXISTS ( SELECT 1 FROM archebion WHERE id_cwch = cychod.id_cwch AND id_morwr IN ( SELECT id_morwr FROM morwyr WHERE id_morwr > 50 ) )
SELECT COUNT(*) AS nifer_archebion FROM archebion JOIN cychod ON archebion.id_cwch = cychod.id_cwch WHERE cychod.lliw != 'mwy nag 1'
SELECT COUNT(*) AS FaintArchebion FROM archebion WHERE id_cwch IN ( SELECT id_cwch FROM cychod WHERE id_cwch IN ( SELECT id_cwch FROM archebion GROUP BY id_cwch HAVING COUNT(DISTINCT id_morwr) > 1 ) )
SELECT COUNT(*) AS nifer_archebion FROM archebion WHERE EXISTS ( SELECT 1 FROM cychod WHERE id_cwch = archebion.id_cwch AND EXISTS ( SELECT 1 FROM morwyr WHERE id_morwr = archebion.id_morwr AND id_morwr > 1 ) )
SELECT c.enw AS cwch_enw, COUNT(a.id_morwr) AS arweiniad FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch WHERE EXISTS ( SELECT 1 FROM morwyr m WHERE m.id_morwr = a.id_morwr AND m.id_morwr > 1 ) GROUP BY c.id_cwch, c.enw ORDER BY arweiniad DESC
SELECT AVG(m.sgor) AS sgor_cyfartalog, AVG(m.oedran) AS oedran_cyfartalog FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'coch' GROUP BY m.id_morwr
SELECT AVG(m.sgor) AS sgor_cyfartalog, AVG(m.oedran) AS oedran_cyfartalog FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'coch'
SELECT enw, sgor, oedran FROM morwyr ORDER BY sgor DESC, oedran DESC
SELECT m.enw, m.sgor, m.oedran FROM morwyr m ORDER BY m.sgor DESC, m.oedran DESC
SELECT SUM(1) AS nifer_cychod FROM archebion
SELECT c.enw, c.lliw FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch WHERE a.diwrnod LIKE '%faint%'
SELECT c.enw FROM cychod c WHERE c.lliw = 'coch'
SELECT COUNT(*) FROM cychod WHERE lliw = 'coch' AND lliw IS NOT NULL
SELECT c.enw FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch JOIN morwyr m ON m.id_morwr = a.id_morwr WHERE m.oedran BETWEEN 20 AND 30 GROUP BY c.id_cwch, c.enw
SELECT c.enw FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch JOIN morwyr m ON m.id_morwr = a.id_morwr WHERE m.oedran BETWEEN 20 AND 30
SELECT m.enw FROM morwyr m WHERE m.id_morwr IN ( SELECT a.id_morwr FROM archebion a WHERE a.id_cwch IN (SELECT id_cwch FROM cychod WHERE lliw = 'coch') ) AND m.sgor > ( SELECT AVG(sgor) FROM morwyr )
SELECT m.enw FROM morwyr m WHERE m.id_morwr IN ( SELECT a.id_morwr FROM archebion a WHERE a.id_cwch IN (SELECT id_cwch FROM cychod WHERE lliw = 'coch') ) AND m.sgor > ( SELECT AVG(sgor) FROM morwyr )
SELECT MAX(sgor) FROM morwyr
SELECT MAX(sgor) FROM morwyr
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.enw = 'Melon'
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.enw = 'Melon'
SELECT m.enw, m.oedran FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr ORDER BY m.sgor DESC
SELECT m.enw, m.oedran FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr ORDER BY m.sgor DESC
SELECT "model" FROM "clustffon" ORDER BY "pris" DESC LIMIT 1
SELECT c.id_clustffon, c.model, c.dosbarth, c.gwneuthuriad, c.padiau_clust, c.pris FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon WHERE c.pris = (SELECT MAX(pris) FROM clustffon)
SELECT DISTINCT "model" FROM "clustffon" ORDER BY "dosbarth"
SELECT c.model FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon GROUP BY c.id_clustffon, c.model ORDER BY c.model
SELECT c.dosbarth, COUNT(*) AS nifer FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon GROUP BY c.dosbarth ORDER BY nifer DESC LIMIT 1
SELECT c.dosbarth, COUNT(s.id_clustffon) AS nifer_clustffon FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon GROUP BY c.dosbarth ORDER BY nifer_clustffon DESC LIMIT 1
SELECT c.dosbarth FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon GROUP BY c.dosbarth, c.id_clustffon HAVING COUNT(s.id_clustffon) > 2
SELECT c.id_clustffon, c.dosbarth FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon GROUP BY c.id_clustfon, c.dosbarth HAVING COUNT(s.id_clustffon) <= 2
SELECT c.id_clustffon, c.dosbarth, COUNT(s.id_siop) AS nifer FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon JOIN siop si ON s.id_siop = si.id_siop WHERE c.pris > 200 GROUP BY c.id_clustffon, c.dosbarth ORDER BY c.dosbarth
SELECT c.id_clustffon, c.model, c.dosbarth FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon WHERE s.nifer > 200 GROUP BY c.id_clustfon, c.model, c.dosbarth HAVING SUM(s.nifer) > 200
SELECT COUNT(DISTINCT "padiau_clust") AS nifer_badiau_clust FROM "clustffon"
SELECT COUNT(DISTINCT "padiau_clust") FROM "clustffon"
SELECT c.id_clustffon, c.model, c.dosbarth FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon GROUP BY c.id_clustffon, c.model, c.dosbarth HAVING SUM(s.nifer) >= 2 ORDER BY SUM(s.nifer) DESC LIMIT 2
SELECT c.id_clustffon, c.model, c.dosbarth, SUM(s.nifer) AS total_stock FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon GROUP BY c.id_cluston, c.model, c.dosbarth ORDER BY total_stock DESC LIMIT 2
SELECT "model", "dosbarth", "gwneuthuriad" FROM "clustffon" ORDER BY "id_clustffon"
SELECT c.model, c.dosbarth, c.gwneuthuriad, c.pris FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon JOIN siop si ON s.id_siop = si.id_siop WHERE c.pris = (SELECT MAX(pris) FROM clustffon)
SELECT AVG(pris) FROM clustffon
SELECT c.model, c.gwneuthuriad, AVG(s.nifer * c.pris) AS avg_cost FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon GROUP BY c.model, c.gwneuthuriad ORDER BY c.gwneuthuriad, c.model
SELECT c.dosbarth FROM clustffon c WHERE c.padiau_clust IN ('Powlenni', 'Padiau Cysur')
SELECT c.dosbarth FROM clustffon c WHERE c.padiau_clust IN ('Powlenni', 'Padiau Cysur') GROUP BY c.dosbarth
SELECT c.padiau_clust FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon WHERE c.gwneuthuriad != 'Plastig' AND NOT EXISTS ( SELECT 1 FROM stoc s2 WHERE s2.id_clustffon = c.id_clustffon AND s2.nifer > 0 )
SELECT c.id_clustffon, c.model, c.dosbarth, c.gwneuthuriad, c.padiau_clust, c.pris FROM clustffon c LEFT JOIN stoc s ON c.id_clustffon = s.id_clustffon WHERE c.gwneuthuriad != 'Plastig' AND s.id_siop IS NULL
SELECT c.model FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon JOIN siop si ON s.id_siop = si.id_siop JOIN ( SELECT AVG(pris) AS avg_pris FROM clustffon ) avg ON 1 = 1 WHERE c.pris < ( SELECT AVG(pris) FROM clustffon )
SELECT c.model FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon JOIN siop si ON s.id_siop = si.id_siop WHERE c.pris < ( SELECT AVG(pris) FROM clustffon ) GROUP BY c.id_clustffon, c.model HAVING COUNT(s.id_siop) > 0
SELECT s.enw FROM siop s ORDER BY s.dyddiad_agor
SELECT s.enw FROM siop s ORDER BY s.dyddiad_agor
SELECT s.enw, s.parcio FROM siop s JOIN stoc st ON s.id_siop = st.id_siop WHERE s.cymdogaeth = 'Tarzana'
SELECT s.enw, s.parcio FROM siop s JOIN stoc st ON s.id_siop = st.id_siop WHERE s.cymdogaeth = 'Tarzana'
SELECT DISTINCT c.dosbarth FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon JOIN siop si ON s.id_siop = si.id_siop
SELECT COUNT(DISTINCT siop.cymdogaeth) AS nifer_cymdogaethau FROM siop JOIN stoc ON siop.id_siop = stoc.id_siop
SELECT s.cymdogaeth, SUM(s.nifer) AS total_stock FROM siop s LEFT JOIN stoc s_stoc ON s.id_siop = s_stoc.id_siop GROUP BY s.cymdogaeth ORDER BY s.cymdogaeth
SELECT s.cymdogaeth, COUNT(s.id_siop) AS nifer_siop FROM siop s LEFT JOIN stoc st ON s.id_siop = st.id_siop GROUP BY s.cymdogaeth HAVING COUNT(st.id_siop) > 0
SELECT s.enw, SUM(s.nifer) AS nifer_clustffon FROM siop s JOIN stoc st ON s.id_siop = st.id_siop JOIN clustffon c ON st.id_clustffon = c.id_clustffon GROUP BY s.id_siop, s.enw HAVING SUM(s.nifer) = (SELECT MAX(nifer) FROM stoc) ORDER BY nifer_clustffon DESC LIMIT 1
SELECT s.enw, SUM(s.nifer) AS cyfanswm_nifer FROM siop s JOIN stoc st ON s.id_siop = st.id_siop JOIN clustffon c ON st.id_clustffon = c.id_clustffon GROUP BY s.enw
SELECT s.enw FROM siop s JOIN stoc st ON s.id_siop = st.id_siop GROUP BY s.id_siop, s.enw HAVING COUNT(DISTINCT st.id_clustffon) > 1
SELECT siop.enw FROM siop LEFT JOIN stoc ON siop.id_siop = stoc.id_siop LEFT JOIN clustffon ON stoc.id_clustffon = clustffon.id_clustffon WHERE clustffon.id_clustffon IS NULL
SELECT c.id_clustffon, c.model FROM clustffon c LEFT JOIN stoc s ON c.id_clustffon = s.id_clustffon LEFT JOIN siop si ON s.id_siop = si.id_siop WHERE s.id_siop IS NULL AND NOT EXISTS ( SELECT 1 FROM stoc s2 WHERE s2.id_clustffon = c.id_clustffon )
SELECT c.model FROM clustffon c LEFT JOIN stoc s ON c.id_clustffon = s.id_clustffon WHERE s.id_siop IS NULL
SELECT c.id_clustffon, c.model, c.dosbarth, c.gwneuthuriad, c.padiau_clust, c.pris, (SELECT SUM(nifer) FROM stoc s WHERE s.id_clustffon = c.id_clustffon) AS total_stock FROM clustffon c JOIN siop s ON EXISTS (SELECT 1 FROM stoc WHERE id_siop = s.id_siop AND id_clustffon = c.id_clustfon) ORDER BY total_stock DESC LIMIT 1
SELECT c.model FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon GROUP BY c.id_clustffon, c.model HAVING SUM(s.nifer) = (SELECT MAX(SUM(nifer)) FROM stoc)
SELECT c.id_clustffon, c.model, c.dosbarth FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon JOIN siop w ON s.id_siop = w.id_siop WHERE w.enw = 'Woodman'
SELECT SUM(nifer) FROM stoc WHERE id_siop = (SELECT id_siop FROM siop WHERE parcio = 'Woodman')
SELECT s.cymdogaeth FROM siop s LEFT JOIN stoc st ON s.id_siop = st.id_siop WHERE st.id_clustffon IS NULL
SELECT s.cymdogaeth FROM siop s LEFT JOIN stoc st ON s.id_siop = st.id_siop LEFT JOIN clustffon c ON st.id_clustffon = c.id_clustffon WHERE c.id_clustffon IS NULL
SELECT COUNT(*) FROM cynhadledd
SELECT COUNT(*) AS cyfanswm_nifer_cynadledd FROM cynhadledd
SELECT DISTINCT enw_cynhadledd FROM cynhadledd
SELECT DISTINCT enw_cynhadledd FROM cynhadledd
SELECT c.enw_cynhadledd, c.blwyddyn, c.lleoliad FROM cynhadledd c
SELECT c.enw_cynhadledd, c.blwyddyn, c.lleoliad FROM cynhadledd c
SELECT c.enw_cynhadledd, COUNT(cc.id_cynhadledd) AS nifer_cynhadledd FROM cynhadledd c LEFT JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd GROUP BY c.id_cynhadledd, c.enw_cynhadledd ORDER BY c.enw_cynhadledd
SELECT c.enw_cynhadledd, COUNT(cc.id_cynhadledd) AS faint_weithiau FROM cynhadledd c LEFT JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd GROUP BY c.enw_cynhadledd
SELECT c.blwyddyn, COUNT(c.id_cynhadledd) AS nifer_cynhadledd FROM cynhadledd c GROUP BY c.blwyddyn ORDER BY c.blwyddyn
SELECT COUNT(DISTINCT id_cynhadledd) AS number_of_meetings_per_year FROM cynhadledd GROUP BY blwyddyn
SELECT blwyddyn, COUNT(*) AS nifer_cynhadledd FROM cynhadledd GROUP BY blwyddyn ORDER BY nifer_cynhadledd ASC LIMIT 1
SELECT blwyddyn, COUNT(*) AS nifer_cynhadledd FROM cynhadledd GROUP BY blwyddyn ORDER BY nifer_cynhadledd ASC LIMIT 1
SELECT DISTINCT s.lleoliad FROM cynhadledd c JOIN sefydliad s ON c.lleoliad = s.lleoliad GROUP BY s.lleoliad HAVING COUNT(c.id_cynhadledd) >= 2
SELECT DISTINCT s.lleoliad FROM sefydliad s JOIN cynhadledd c ON s.id_sefydliad = c.id_sefydliad JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd GROUP BY s.lleoliad HAVING COUNT(DISTINCT cc.id_cynhadledd) >= 2
SELECT s.enw_sefydliad, s.lleoliad, s.sefydlwyd FROM sefydliad s
SELECT s.enw_sefydliad, s.lleoliad, s.sefydlwyd FROM sefydliad s
SELECT COUNT(DISTINCT s.id_sefydliad) AS sefydliad_count FROM sefydliad s WHERE s.sefydlwyd BETWEEN 1850 AND 1900
SELECT COUNT(DISTINCT s.id_sefydliad) AS sefydliad_count FROM sefydliad s WHERE s.sefydlwyd BETWEEN 1850 AND 1900
SELECT s.enw_sefydliad, s.lleoliad FROM sefydliad s JOIN (SELECT id_sefydliad, MAX(blwyddyn) as max_blwyddyn FROM cynhadledd GROUP BY id_sefydliad) latest ON s.id_sefydliad = latest.id_sefydliad JOIN (SELECT id_sefydliad, MAX(sefydlwyd) as max_sefydlwyd FROM sefydliad GROUP BY id_sefydliad) latest_sefydliad ON s.id_sefydliad = latest_sefydliad.id_sefydliad WHERE latest.max_blwyddyn = latest_sefydliad.max_sefydlwyd
SELECT s.enw_sefydliad, s.lleoliad FROM sefydliad s JOIN staff st ON s.id_sefydliad = st.id_sefydliad JOIN cyfranogiad_cynhadledd cc ON st.id_staff = cc.id_staff WHERE s.sefydlwyd = ( SELECT MAX(s.sefydlwyd) FROM sefydliad s JOIN staff st ON s.id_sefydliad = st.id_sefydliad JOIN cyfranogiad_cynhadledd cc ON st.id_staff = cc.id_staff GROUP BY s.id_sefydliad )
SELECT s.enw_sefydliad, COUNT(st.id_staff) AS nifer_staff FROM sefydliad s LEFT JOIN staff st ON s.id_sefydliad = st.id_sefydliad WHERE s.sefydlwyd > 1800 GROUP BY s.id_sefydliad, s.enw_sefydliad
SELECT s.enw_sefydliad, COUNT(c.id_staff) AS aelodau FROM sefydliad s JOIN staff st ON s.id_sefydliad = st.id_sefydliad JOIN cyfranogiad_cynhadledd cc ON st.id_staff = cc.id_staff WHERE s.sefydlwyd > 1800 GROUP BY s.id_sefydliad, s.enw_sefydliad ORDER BY s.id_sefydliad
SELECT s.enw_sefydliad FROM sefydliad s LEFT JOIN staff st ON s.id_sefydliad = st.id_sefydliad WHERE st.id_staff IS NULL
SELECT s.enw_sefydliad FROM sefydliad s LEFT JOIN staff st ON s.id_sefydliad = st.id_sefydliad WHERE st.id_staff IS NULL
SELECT s.enw FROM staff s JOIN sefydliad s ON s.id_sefydliad = s.id_sefydliad WHERE s.oedran > (SELECT AVG(oedran) FROM staff)
SELECT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff WHERE s.oedran > ( SELECT AVG(s.oedran) FROM staff s WHERE s.id_sefydliad IN ( SELECT id_sefydliad FROM staff GROUP BY id_sefydliad ) )
SELECT MAX(staff.oedran) AS oedran_mwyaf, MIN(staff.oedran) AS oedran_lleiaf FROM staff WHERE staff.cenedligrwydd = 'Unol Daleithiau'
SELECT MIN(oedran) AS oedrann_mae, MAX(oedran) AS oedrann_iaf FROM staff
SELECT DISTINCT c.enw_cynhadledd FROM cynhadledd c JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd JOIN staff s ON cc.id_staff = s.id_staff WHERE s.cenedligrwydd = 'Canada'
SELECT c.enw_cynhadledd FROM cynhadledd c JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd JOIN staff s ON cc.id_staff = s.id_staff WHERE s.cenedligrwydd = 'Canada'
SELECT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff WHERE c.rol IN ('Siaradwr', 'Noddwr')
SELECT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff WHERE c.rol IN ('Siaradwr', 'Noddwr')
SELECT DISTINCT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff WHERE c.rol IN ('ACL', 'Naccl')
SELECT DISTINCT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff WHERE c.id_cynhadledd IN ( SELECT id_cynhadledd FROM cynhadledd WHERE enw_cynhadledd IN ('ACL', 'NACCL') )
SELECT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff JOIN cynhadledd d ON c.id_cynhadledd = d.id_cynhadledd WHERE d.blwyddyn BETWEEN 2003 AND 2004
SELECT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff JOIN cynhadledd d ON c.id_cynhadledd = d.id_cynhadledd WHERE d.blwyddyn BETWEEN 2003 AND 2004
SELECT c.enw_cynhadledd, c.blwyddyn, COUNT(cc.id_staff) AS nifer_cyfranogwyr FROM cynhadledd c LEFT JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd GROUP BY c.id_cynhadledd, c.enw_cynhadledd, c.blwyddyn
SELECT c.id_cynhadledd, c.enw_cynhadledd, c.blwyddyn, (SELECT COUNT(*) FROM cyfranogiad_cynhadledd WHERE id_cynhadledd = c.id_cynhadledd) AS nifer_cyfranogwyr FROM cynhadledd c
SELECT c.enw_cynhadledd FROM cynhadledd c JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd JOIN staff s ON cc.id_staff = s.id_staff GROUP BY c.id_cynhadledd, c.enw_cynhadledd ORDER BY SUM(1) AS count DESC LIMIT 2
SELECT c.enw_cynhadledd FROM cynhadledd c JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd JOIN staff s ON cc.id_staff = s.id_staff GROUP BY c.id_cynhadledd, c.enw_cynhadledd HAVING COUNT(s.id_staff) IN (SELECT COUNT(*) FROM staff WHERE id_sefydliad = s.id_sefydliad GROUP BY s.id_sefydliad ORDER BY COUNT(*) DESC LIMIT 2) ORDER BY c.enw_cynhadledd
SELECT s.enw, s.cenedligrwydd FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff
SELECT DISTINCT s.enw, s.cenedligrwydd FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff
SELECT s.enw_sefydliad, s.lleoliad FROM sefydliad s WHERE NOT EXISTS ( SELECT 1 FROM staff WHERE s.id_sefydliad = staff.id_sefydliad ) AND NOT EXISTS ( SELECT 1 FROM cyfranogiad_cynhadledd WHERE cyfranogiad_cynhadledd.id_sefydliad = s.id_sefydliad )
SELECT s.enw_sefydliad, s.lleoliad FROM sefydliad s LEFT JOIN staff st ON s.id_sefydliad = st.id_sefydliad LEFT JOIN cyfranogiad_cynhadledd c ON st.id_staff = c.id_staff WHERE s.sefydlwyd = 2004 AND (st.id_staff IS NULL OR c.id_staff IS NULL) AND s.lleoliad IS NOT NULL
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran ASC LIMIT 1
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran ASC LIMIT 1
SELECT sgiliau_peilot.enw_peilot, sgiliau_peilot.oedran FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE sgiliau_peilot.oedran < (SELECT AVG(oedran) FROM sgiliau_peilot) ORDER BY sgiliau_peilot.oedran ASC
SELECT sgiliau_peilot.enw_peilot, sgiliau_peilot.oedran FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad LIKE '%iau%' ORDER BY sgiliau_peilot.oedran ASC
SELECT sgiliau_peilot.enw_peilot, sgiliau_peilot.enw_awyren, sgiliau_peilot.oedran FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE sgiliau_peilot.oedran < 30
SELECT sgiliau_peilot.enw_peilot, sgiliau_peilot.enw_awyren, awyrendy.lleoliad, sgiliau_peilot.oedran FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE sgiliau_peilot.oedran < 30
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad = 'Piper Cub' AND sgiliau_peilot.oedran < 35
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.enw_awyren = 'Piper Cub' AND sgiliau_peilot.oedran < 35
SELECT lleoliad FROM awyrendy WHERE enw_awyren = 'F-14 Fighter'
SELECT lleoliad FROM awyrendy WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE enw_peilot = 'F-14 Fighter')
SELECT awyrendy.enw_awyren, awyrendy.lleoliad FROM awyrendy JOIN sgiliau_peilot ON awyrendy.enw_awyren = sgiliau_peilot.enw_awyren WHERE sgiliau_peilot.oedran = 0
SELECT COUNT(DISTINCT awyrendy.lleoliad) AS nifer_leoliadau FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren
SELECT a.lleoliad FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE p.enw_peilot = 'Jones' AND p.oedran = 32
SELECT awyrendy.enw_awyren FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE sgiliau_peilot.oedran = 32 AND sgiliau_peilot.enw_peilot LIKE '%Jones%'
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "oedran" > 40
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > 40
SELECT sgiliau_peilot.enw_peilot, awyrendy.lleoliad FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad LIKE 'B-52%' AND sgiliau_peilot.oedran < 35
SELECT COUNT(DISTINCT sgiliau_peilot.enw_peilot) AS cyfrwch_nifer FROM sgiliau_peilot WHERE sgiliau_peilot.oedran < 35 AND EXISTS (SELECT 1 FROM awyrendy WHERE awyrendy.enw_awyren = 'B-52 Bombers')
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad = 'Piper Cub' AND sgiliau_peilot.oedran = (SELECT MIN(oedran) FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad = 'Piper Cub')
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad = 'Piper Cub'
SELECT a.enw_awyren FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE p.oedran = (SELECT MAX(oedran) FROM sgiliau_peilot)
SELECT a.enw_awyren FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE p.oedran = (SELECT MAX(oedran) FROM sgiliau_peilot)
SELECT enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren ORDER BY awyrendy.lleoliad ASC LIMIT 1
SELECT a.enw_awyren, COUNT(*) AS hedfan_am_lleiaf FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren GROUP BY a.enw_awyren ORDER BY COUNT(*) DESC LIMIT 1
SELECT sgiliau_peilot.enw_peilot, awyrendy.lleoliad FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad = 'Chicago'
SELECT COUNT(DISTINCT sgiliau_peilot.enw_peilot) AS peilot_count FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad = 'Chicago'
SELECT a.enw_awyren, a.lleoliad FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE p.oedran = 41 AND p.enw_peilot = 'Smith'
SELECT sgiliau_peilot.enw_awyren FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE sgiliau_peilot.oedran = 41 AND sgiliau_peilot.enw_peilot = 'Smith'
SELECT awyrendy.enw_awyren, awyrendy.lleoliad FROM awyrendy WHERE awyrendy.enw_awyren NOT IN ( SELECT DISTINCT sgiliau_peilot.enw_awyren FROM sgiliau_peilot )
SELECT COUNT(DISTINCT awyrendy.enw_awyren) AS nifer_awyrennau_gwahanol FROM sgiliau_peilot LEFT JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren
SELECT a.lleoliad FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE p.enw_peilot = 'Smith'
SELECT COUNT(DISTINCT awyrendy.enw_awyren) FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE sgiliau_peilot.enw_peilot = 'Smith'
SELECT awyrendy.enw_awyren, awyrendy.lleoliad FROM awyrendy JOIN sgiliau_peilot ON awyrendy.enw_awyren = sgiliau_peilot.enw_awyren WHERE sgiliau_peilot.oedran > 40
SELECT COUNT(DISTINCT awyrendy.enw_awyren) AS awyrenn_hedfani FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE sgiliau_peilot.oedran > 40
SELECT enw_peilot, oedran FROM sgiliau_peilot WHERE oedran BETWEEN 30 AND 40 ORDER BY oedran DESC
SELECT a.enw_peilot, s.oedran FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren WHERE s.oedran BETWEEN 30 AND 40 ORDER BY s.oedran ASC
SELECT enw_peilot, oedran FROM sgiliau_peilot ORDER BY oedran DESC
SELECT enw_peilot, oedran FROM sgiliau_peilot ORDER BY oedran DESC
SELECT a.lleoliad FROM awyrendy a ORDER BY a.enw_awyren
SELECT a.lleoliad, a.enw_awyren FROM awyrendy a ORDER BY a.enw_awyren
SELECT DISTINCT awyrendy.enw_awyren, sgiliau_peilot.oedran FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren ORDER BY awyrendy.lleoliad
SELECT DISTINCT awyrendy.enw_awyren FROM awyrendy ORDER BY awyrendy.enw_awyren
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot WHERE sgiliau_peilot.oedran > 40 OR sgiliau_peilot.oedran < 30
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > 40 OR oedran < 30
SELECT sgiliau_peilot.enw_peilot, sgiliau_peilot.oedran FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad IN ('Piper Cub', 'F-14 Fighter') AND ( (awyrendy.lleoliad = 'Piper Cub' AND sgiliau_peilot.oedran > 35) OR (awyrendy.lleoliad = 'F-14 Fighter' AND sgiliau_peilot.oedran < 30) )
SELECT sgiliau_peilot.enw_peilot, sgiliau_peilot.oedran FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE (awyrendy.lleoliad LIKE '%Piper Cub%' OR awyrendy.lleoliad LIKE '%F-14 Fighter%') AND ( (awyrendy.lleoliad LIKE '%Piper Cub%' AND sgiliau_peilot.oedran > 35) OR (awyrendy.lleoliad LIKE '%F-14 Fighter%' AND sgiliau_peilot.oedran < 30) )
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad LIKE '%Piper Cub%' AND awyrendy.lleoliad NOT LIKE '%B-52 Bomber%'
SELECT DISTINCT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad LIKE '%Piper Cub%' AND NOT EXISTS ( SELECT 1 FROM awyrendy WHERE enw_awyren = sgiliau_peilot.enw_awyren AND lleoliad LIKE '%B-52 Bomber%' )
SELECT sgiliau_peilot.enw_peilot, sgiliau_peilot.oedran FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad IN ('Piper Cub', 'B-52 Bomber')
SELECT DISTINCT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad IN ('Piper Cub', 'B-52 Bomber')
SELECT AVG(oedran) AS cyfartalog, MIN(oedran) AS lleiaf FROM sgiliau_peilot
SELECT SUM(oedran) AS cyfartalog_oedran, MIN(oedran) AS lleiaf_oedran FROM sgiliau_peilot
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad IN ('Austin', 'Boston')
SELECT DISTINCT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad IN ('Austin', 'Boston')
SELECT sgiliau_peilot.enw_peilot, awyrendy.lleoliad FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad IN ('Piper Cub', 'F-14 Fighter')
SELECT DISTINCT sgiliau_peilot.enw_peilot FROM sgiliau_peilot WHERE sgiliau_peilot.enw_awyren IN ( SELECT enw_awyren FROM awyrendy WHERE lleoliad LIKE '%Piper Cub%' OR enw_awyren IN ( SELECT enw_awyren FROM awyrendy WHERE lleoliad LIKE '%F-14 Fighter%' ) )
SELECT awyrendy.enw_awyren, (SELECT AVG(sgiliau_peilot.oedran) FROM sgiliau_peilot WHERE sgiliau_peilot.enw_awyren = awyrendy.enw_awyren) AS cyfartalog_oedran FROM awyrendy
SELECT SUM(oedran) AS cyfartalog_oedran FROM sgiliau_peilot GROUP BY enw_awyren
SELECT COUNT(DISTINCT awyrendy.enw_awyren) AS nifer_awyrennau FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren
SELECT COUNT(*) AS nifer_cofnodion, enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren
SELECT a.enw_awyren, s.oedran AS hyd_peilot FROM awyrendy a JOIN sgiliau_peilot s ON a.enw_awyren = s.enw_awyren ORDER BY a.enw_awyren
SELECT DISTINCT awyrendy.enw_awyren, sgiliau_peilot.enw_peilot FROM awyrendy LEFT JOIN sgiliau_peilot ON awyrendy.enw_awyren = sgiliau_peilot.enw_awyren ORDER BY awyrendy.enw_awyren, sgiliau_peilot.oedran ASC
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren ORDER BY sgiliau_peilot.oedran ASC LIMIT 1
SELECT DISTINCT awyrendy.enw_awyren, sgiliau_peilot.enw_peilot FROM awyrendy LEFT JOIN sgiliau_peilot ON awyrendy.enw_awyren = sgiliau_peilot.enw_awyren WHERE sgiliau_peilot.oedran = (SELECT MIN(oedran) FROM sgiliau_peilot GROUP BY enw_awyren)
SELECT awyrendy.enw_awyren, MAX(sgiliau_peilot.oedran) AS oedran_mwyaf FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren GROUP BY awyrendy.enw_awyren, sgiliau_peilot.enw_awyren ORDER BY awyrendy.enw_awyren
SELECT sg.enw_peilot, MAX(sg.oedran) AS oedran_mwyaf FROM sgiliau_peilot sg LEFT JOIN awyrendy aw ON sg.enw_awyren = aw.enw_awyren GROUP BY sg.enw_peilot ORDER BY oedran_mwyaf DESC
SELECT awyrendy.enw_awyren, SUM(sgiliau_peilot.oedran) AS cyfartalog_oedran FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren GROUP BY awyrendy.enw_awyren
SELECT awyrendy.enw_awyren, awyrendy.lleoliad, COUNT(sgiliau_peilot.enw_peilot) AS peilot_count, AVG(sgiliau_peilot.oedran) AS hoedrannau_cyfartalog FROM awyrendy LEFT JOIN sgiliau_peilot ON awyrendy.enw_awyren = sgiliau_peilot.enw_awyren GROUP BY awyrendy.enw_awyren, awyrendy.lleoliad ORDER BY awyrendy.enw_awyren
SELECT COUNT(DISTINCT sgiliau_peilot.enw_peilot) AS peilot_count FROM sgiliau_peilot WHERE sgiliau_peilot.oedran < 35 AND sgiliau_peilot.enw_awyren IN (SELECT enw_awyren FROM awyrendy)
SELECT awyrendy.enw_awyren, SUM(sgiliau_peilot.oedran) / COUNT(sgiliau_peilot.enw_peilot) AS cyfartalog_oedran, COUNT(DISTINCT sgiliau_peilot.enw_peilot) AS faint_beilotiaid FROM awyrendy LEFT JOIN sgiliau_peilot ON awyrendy.enw_awyren = sgiliau_peilot.enw_awyren WHERE awyrendy.enw_awyren IN ( SELECT enw_awyren FROM sgiliau_peilot WHERE oedran < 35 ) GROUP BY awyrendy.enw_awyren HAVING COUNT(DISTINCT sgiliau_peilot.enw_peilot) > 0
SELECT a.lleoliad FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE p.oedran = (SELECT MIN(oedran) FROM sgiliau_peilot)
SELECT a.lleoliad FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE p.oedran = (SELECT MIN(oedran) FROM sgiliau_peilot)
SELECT "enw_peilot", "oedran" FROM "sgiliau_peilot" WHERE "enw_awyren" IN (SELECT "enw_awyren" FROM "awyrendy" WHERE "lleoliad" = 'Austin')
SELECT sgiliau_peilot.enw_peilot, sgiliau_peilot.oedran FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad = 'Austin'
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "oedran" > ( SELECT "oedran" FROM "sgiliau_peilot" WHERE "enw_awyren" = ( SELECT "enw_awyren" FROM "awyrendy" WHERE "lleoliad" = 'Piper Cub' ) ) ORDER BY "oedran" DESC
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot WHERE sgiliau_peilot.oedran > ( SELECT MAX(sgiliau_peilot.oedran) FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad LIKE '%Piper Cub%' ) ORDER BY sgiliau_peilot.enw_peilot
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > 0 AND enw_awyren IN (SELECT enw_awyren FROM awyrendy WHERE lleoliad LIKE '%F-14%')
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad LIKE '%F-14%' AND sgiliau_peilot.oedran > 0
SELECT DISTINCT awyrendy.enw_awyren FROM awyrendy WHERE awyrendy.enw_awyren IN ( SELECT sgiliau_peilot.enw_awyren FROM sgiliau_peilot WHERE sgiliau_peilot.enw_peilot LIKE '%Bomber%' )
SELECT DISTINCT awyrendy.enw_awyren FROM awyrendy WHERE awyrendy.enw_awyren LIKE '%Bomber%'
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > (SELECT oedran FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' LIMIT 1)
SELECT sgiliau_peilot.enw_peilot, awyrendy.lleoliad FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE sgiliau_peilot.oedran > ( SELECT MIN(oedran) FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' )
SELECT enw FROM dosbarth WHERE arwynebedd_km = (SELECT MAX(arwynebedd_km) FROM dosbarth)
SELECT d.arwynebedd_km, d.gwefan_llywodraeth FROM dosbarth d JOIN dosbarth_llefarydd dl ON d.id_dosbarth = dl.id_dosbarth JOIN llefarydd l ON dl.id_llefarydd = l.id_llefarydd WHERE d.poblogaeth = (SELECT MIN(poblogaeth) FROM dosbarth)
SELECT d.enw, d.poblogaeth FROM dosbarth d WHERE d.arwynebedd_km > (SELECT AVG(arwynebedd_km) FROM dosbarth)
SELECT MAX("arwynebedd_km") AS "Arwynebedd Mwyaf", ROUND(AVG("arwynebedd_km"), 2) AS "Arwynebedd Cyfartalog" FROM "dosbarth"
SELECT SUM(dosbarth.poblogaeth) AS cyfanswm_poblogaeth FROM dosbarth JOIN dosbarth_llefarydd ON dosbarth.id_dosbarth = dosbarth_llefarydd.id_dosbarth JOIN llefarydd ON dosbarth_llefarydd.id_llefarydd = llefarydd.id_llefarydd WHERE dosbarth.arwynebedd_km IN ( SELECT arwynebedd_km FROM dosbarth ORDER BY arwynebedd_km DESC LIMIT 3 )
SELECT d.id_dosbarth, d.enw, d.gwefan_llywodraeth FROM dosbarth d ORDER BY d.poblogaeth
SELECT d.enw FROM dosbarth d WHERE d.gwefan_llywodraeth LIKE '%gov%'
SELECT d.id_dosbarth, d.enw FROM dosbarth d WHERE d.poblogaeth > 4000 OR d.arwynebedd_km > 3000
SELECT l.enw, ll.teitl_araith FROM llefarydd l JOIN dosbarth_llefarydd dl ON l.id_llefarydd = dl.id_llefarydd JOIN dosbarth d ON dl.id_dosbarth = d.id_dosbarth WHERE d.id_dosbarth IS NOT NULL
SELECT AVG(pwyntiau) AS "Pwyntiau Cyfartalog", AVG(oedran) AS "Oedrannau Cyfartalog" FROM llefarydd WHERE safle = 1
SELECT l.enw, l.pwyntiau FROM llefarydd l WHERE l.oedran < 40
SELECT l.enw FROM llefarydd l JOIN dosbarth_llefarydd dl ON l.id_llefarydd = dl.id_llefarydd WHERE l.oedran = (SELECT MIN(oedran) FROM llefarydd)
SELECT l.enw, l.oedran, l.teitl_araith, l.safle, l.pwyntiau FROM llefarydd l WHERE l.pwyntiau < ( SELECT AVG(pwyntiau) FROM llefarydd )
SELECT d.enw FROM dosbarth d JOIN dosbarth_llefarydd dl ON d.id_dosbarth = dl.id_dosbarth JOIN llefarydd l ON dl.id_llefarydd = l.id_llefarydd GROUP BY d.id_dosbarth, d.enw HAVING COUNT(l.id_llefarydd) = (SELECT MAX(COUNT(l2.id_llefarydd)) FROM dosbarth d2 JOIN dosbarth_llefarydd dl2 ON d2.id_dosbarth = dl2.id_dosbarth JOIN llefarydd l2 ON dl2.id_llefarydd = l2.id_llefarydd)
SELECT DISTINCT l.enw FROM llefarydd l JOIN dosbarth_llefarydd dl ON l.id_llefarydd = dl.id_llefarydd WHERE dl.blwyddyn_dechrau < '2004' AND dl.id_dosbarth IN (SELECT id_dosbarth FROM dosbarth)
SELECT d.enw, COUNT(l.id_llefarydd) AS nifer_llefarydd FROM dosbarth d LEFT JOIN dosbarth_llefarydd dl ON d.id_dosbarth = dl.id_dosbarth LEFT JOIN llefarydd l ON dl.id_llefarydd = l.id_llefarydd GROUP BY d.id_dosbarth, d.enw ORDER BY d.enw
SELECT d.enw FROM dosbarth d JOIN dosbarth_llefarydd dl ON d.id_dosbarth = dl.id_dosbarth JOIN llefarydd l ON dl.id_llefarydd = l.id_llefarydd WHERE l.safle IN (1, 2) GROUP BY d.id_dosbarth, d.enw ORDER BY d.enw
SELECT d.enw FROM dosbarth d JOIN dosbarth_llefarydd dl ON d.id_dosbarth = dl.id_dosbarth JOIN llefarydd l ON dl.id_llefarydd = l.id_llefarydd GROUP BY d.id_dosbarth, d.enw HAVING COUNT(dl.id_llefarydd) > 1
SELECT COUNT(*) AS nifer_dosbarthau FROM dosbarth LEFT JOIN dosbarth_llefarydd ON dosbarth.id_dosbarth = dosbarth_llefarydd.id_dosbarth WHERE dosbarth_llefarydd.id_llefarydd IS NULL
SELECT l.enw FROM llefarydd l WHERE NOT EXISTS ( SELECT 1 FROM dosbarth_llefarydd dl WHERE dl.id_llefarydd = l.id_llefarydd )
SELECT SUM(dosbarth.poblogaeth) AS total_population, SUM(dosbarth.poblogaeth * 1.0 / COUNT(d_l.dosbarth)) AS avg_population FROM dosbarth d LEFT JOIN dosbarth_llefarydd d_l ON d.id_dosbarth = d_l.id_dosbarth LEFT JOIN llefarydd l ON d_l.id_llefarydd = l.id_llefarydd GROUP BY d.id_dosbarth
SELECT c.teitl FROM cerfluniau c JOIN artistiaid a ON c.id_cerflunydd = a.id_artist WHERE c.blwyddyn = (SELECT MAX(c.blwyddyn) FROM cerfluniau)
SELECT c.teitl FROM cerfluniau c JOIN artistiaid a ON c.id_cerflunydd = a.id_artist WHERE c.blwyddyn = (SELECT MAX(blwyddyn) FROM cerfluniau)
SELECT teitl, lleoliad FROM paentiadau WHERE blwyddyn = (SELECT MIN(blwyddyn) FROM paentiadau)
SELECT p.teitl, p.lleoliad FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.blwyddyn = (SELECT MIN(pa.blwyddyn) FROM paentiadau pa)
SELECT "enw_cyntaf" AS "Cerflunydd Enw" FROM "cerfluniau" WHERE "lleoliad" = 'Oriel 226'
SELECT c.enw_cyntaf FROM cerfluniau c JOIN artistiaid a ON c.id_cerflunydd = a.id_artist WHERE c.lleoliad = 'Oriel 226'
SELECT teitl, lleoliad FROM paentiadau
SELECT p.teitl, p.lleoliad FROM paentiadau p
SELECT "teitl", "lleoliad" FROM "cerfluniau"
SELECT c.teitl, c.lleoliad FROM cerfluniau c JOIN artistiaid a ON c.id_cerflunydd = a.id_artist
SELECT "cyfrwng", "cyfrwng_ar" FROM "paentiadau" WHERE "id_paentiad" = 80
SELECT "cyfrwng", "cyfrwng_ar" FROM "paentiadau" WHERE "id_paentiad" = 80
SELECT DISTINCT enw_cyntaf, cyfenw FROM artistiaid WHERE blwyddyn_geni > 1850 ORDER BY enw_cyntaf, cyfenw
SELECT DISTINCT enw_cyntaf || ' ' || cyfenw AS enw_llawn FROM artistiaid WHERE blwyddyn_geni > 1850
SELECT "enw_cyntaf", "blwyddyn" FROM "cerfluniau" WHERE "lleoliad" != 'Oriel 226'
SELECT c.enw_cyntaf, c.blwyddyn FROM cerfluniau c JOIN artistiaid a ON c.id_cerflunydd = a.id_artist WHERE c.lleoliad != 'Oriel 226' AND c.blwyddyn IS NOT NULL
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.blwyddyn < 1900 ORDER BY a.id_artist
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.blwyddyn < 1900 ORDER BY a.id_artist
SELECT DISTINCT a.blwyddyn_geni FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.blwyddyn > 1920
SELECT a.blwyddyn_geni FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.blwyddyn > 1920
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE a.blwyddyn_marwolaeth IS NULL ORDER BY a.blwyddyn_geni ASC, a.cyfenw ASC LIMIT 1
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE a.blwyddyn_marwolaeth IS NULL AND (a.blwyddyn_marwolaeth - COALESCE(p.blwyddyn, 0)) IS NULL ORDER BY a.blwyddyn_geni - COALESCE(p.blwyddyn, 0) DESC LIMIT 1
SELECT "blwyddyn_geni" - "blwyddyn_marwolaeth" AS oedran FROM "artistiaid" WHERE "blwyddyn_marwolaeth" IS NOT NULL
SELECT MAX(artistiaid.blwyddyn_geni) - MIN(paentiadau.blwyddyn) AS oedran_artist FROM artistiaid JOIN paentiadau ON artistiaid.id_artist = paentiadau.id_peintiwr WHERE artistiaid.blwyddyn_marwolaeth IS NULL
SELECT "enw_cyntaf", EXTRACT(YEAR FROM AGE(CURRENT_DATE, DATE("blwyddyn_marwolaeth"))) AS oedran FROM "artistiaid" WHERE "blwyddyn_marwolaeth" IS NOT NULL ORDER BY "blwyddyn_marwolaeth" DESC LIMIT 1
SELECT "enw_cyntaf", EXTRACT(YEAR FROM AGE(CURRENT_DATE, DATE("artistiaid"."blwyddyn_marwolaeth"))) AS oedran FROM "artistiaid" WHERE "artistiaid"."id_artist" IN ( SELECT DISTINCT "id_peintiwr" FROM "paentiadau" UNION SELECT DISTINCT "id_cerflunydd" FROM "cerfluniau" ) ORDER BY "artistiaid"."blwyddyn_marwolaeth" ASC LIMIT 1
SELECT COUNT(*) FROM paentiadau WHERE lleoliad = 'Oriel 240'
SELECT COUNT(*) FROM paentiadau WHERE lleoliad = 'Oriel 240'
SELECT COUNT(*) AS num_paintings FROM paentiadau WHERE id_peintiwr IN ( SELECT id_artist FROM artistiaid WHERE blwyddyn_marwolaeth IS NOT NULL AND blwyddyn_marwolaeth - blwyddyn_geni >= 70 )
SELECT COUNT(*) AS nifer_paentiadau FROM paentiadau WHERE id_peintiwr IN ( SELECT id_artist FROM artistiaid WHERE blwyddyn_marwolaeth IS NULL OR blwyddyn_marwolaeth > blwyddyn_geni )
SELECT p.teitl, p.blwyddyn FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.enw_cyntaf = 'Mary' AND a.cyfenw IS NULL ORDER BY p.blwyddyn DESC
SELECT p.teitl, p.blwyddyn FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.enw_cyntaf = 'Mary' AND a.blwyddyn_geni IS NOT NULL ORDER BY p.id_paentiad
SELECT lled_mm FROM paentiadau WHERE id_peintiwr IN ( SELECT id_artist FROM artistiaid WHERE blwyddyn_geni < 1850 )
SELECT SUM(lled_mm) AS llydan_tot FROM paentiadau WHERE id_peintiwr IN ( SELECT id_artist FROM artistiaid WHERE blwyddyn_geni < 1850 )
SELECT p.lleoliad, p.cyfrwng FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.enw_cyntaf = 'Pablo' ORDER BY p.id_paentiad
SELECT DISTINCT p.lleoliad, p.cyfrwng FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.enw_cyntaf = 'Pablo' ORDER BY p.lleoliad, p.cyfrwng
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd ORDER BY a.enw_cyntaf, a.cyfenw
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr UNION SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE a.id_artist IN (SELECT DISTINCT p.id_peintiwr FROM paentiadau p) OR a.id_artist IN (SELECT DISTINCT c.id_cerflunydd FROM cerfluniau c)
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' OR p.cyfrwng_ar = 'lithograffig' GROUP BY a.id_artist HAVING COUNT(DISTINCT p.cyfrwng) = 2 AND EXISTS (SELECT 1 FROM paentiadau p2 WHERE p2.id_peintiwr = a.id_artist AND p2.cyfrwng = 'olew') AND EXISTS (SELECT 1 FROM paentiadau p3 WHERE p3.id_peintiwr = a.id_artist AND p3.cyfrwng_ar = 'lithograffig')
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' AND p.cyfrwng_ar = 'lithograffig' ORDER BY a.id_artist
SELECT a.blwyddyn_geni FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.blwyddyn = 1884 AND p.lleoliad = 'cynfas'
SELECT a.blwyddyn_geni FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.blwyddyn = 1884
SELECT DISTINCT a.enw_cyntaf FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng_ar = 'olew' AND p.lleoliad = 'Oriel 241' ORDER BY a.enw_cyntaf
SELECT a.enw_cyntaf FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' AND p.lleoliad = 'Oriel 241' ORDER BY a.id_artist ASC LIMIT 1
SELECT cyfrwng, COUNT(*) AS niferoedd_y_gweithiau FROM paentiadau UNION ALL SELECT cyfrwng, COUNT(*) AS niferoedd_y_gweithiau FROM cerfluniau GROUP BY cyfrwng, cyfrwng_ar ORDER BY niferoedd_y_gweithiau DESC
SELECT cyfrwng, COUNT(*) AS weithiau FROM paentiadau UNION ALL SELECT cyfrwng_ar, COUNT(*) AS weithiau FROM paentiadau UNION ALL SELECT cyfrwng, COUNT(*) AS weithiau FROM cerfluniau GROUP BY cyfrwng
SELECT cyfrwng, AVG(uchder_mm) AS uchder_cyfartalog FROM paentiadau GROUP BY cyfrwng ORDER BY cyfrwng
SELECT cyfrwng, AVG(uchder_mm) AS uchder_cyfartalog FROM paentiadau GROUP BY cyfrwng ORDER BY cyfrwng
SELECT p.lleoliad, COUNT(p.id_paentiad) AS niferoedd_paentiadau FROM paentiadau p WHERE p.blwyddyn < 1900 GROUP BY p.lleoliad ORDER BY niferoedd_paentiadau DESC
SELECT COUNT(DISTINCT "lleoliad") AS "Faint o baentiadau mewn gwahanol leoliadau" FROM "paentiadau" WHERE "blwyddyn" < 1900
SELECT p.teitl FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.cyfrwng = 'olew' AND p.blwyddyn > 1910
SELECT teitl FROM paentiadau WHERE cyfrwng = 'olew' AND blwyddyn > 1910
SELECT p.id_peintiwr FROM paentiadau p WHERE p.cyfrwng = 'olew' AND p.lleoliad = 'Oriel 240'
SELECT DISTINCT p.id_peintiwr FROM paentiadau p WHERE p.cyfrwng = 'olew' AND p.lleoliad = 'Oriel 240'
SELECT p.teitl FROM paentiadau p WHERE p.uchder_mm > ( SELECT AVG(p2.uchder_mm) FROM paentiadau p2 WHERE p2.cyfrwng = 'cynfas' )
SELECT DISTINCT p.teitl FROM paentiadau p WHERE p.uchder_mm > ( SELECT MAX(u.uchder_mm) FROM paentiadau u WHERE u.cyfrwng = 'cynfas' )
SELECT DISTINCT p.id_paentiad FROM paentiadau p WHERE p.lleoliad = 'Oriel 240' AND p.blwyddyn > ( SELECT blwyddyn FROM paentiadau WHERE lleoliad = 'Oriel 240' ORDER BY blwyddyn DESC LIMIT 1 )
SELECT DISTINCT p.id_paentiad FROM paentiadau p WHERE p.lleoliad = 'Oriel 240' AND p.blwyddyn > ( SELECT MAX(p2.blwyddyn) FROM paentiadau p2 WHERE p2.lleoliad = 'Oriel 240' )
SELECT MIN(id_paentiad) FROM paentiadau
SELECT MIN(id_paentiad) AS id_paentiad FROM paentiadau WHERE blwyddyn = (SELECT MIN(blwyddyn) FROM paentiadau)
SELECT a.enw_cyntaf FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.teitl LIKE '%benyw%'
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.teitl LIKE '%benyw%'
SELECT "teitl" FROM "paentiadau" ORDER BY "cyfrwng_ar"
SELECT p.teitl FROM paentiadau p ORDER BY p.cyfrwng_ar
SELECT teitl FROM paentiadau ORDER BY uchder_mm DESC
SELECT teitl, uchder_mm FROM paentiadau ORDER BY uchder_mm ASC
SELECT p.teitl AS "Paentiad Teitl", c.teitl AS "Cerflun Teitl" FROM paentiadau p LEFT JOIN cerfluniau c ON p.id_peintiwr = c.id_cerflunydd WHERE p.blwyddyn BETWEEN 1900 AND 1950 OR c.blwyddyn BETWEEN 1900 AND 1950 ORDER BY CASE WHEN p.teitl IS NOT NULL THEN 0 ELSE 1 END
SELECT p.teitl AS "teitl_paentiad", c.teitl AS "teitl_cerflun" FROM paentiadau p LEFT JOIN cerfluniau c ON p.id_peintiwr = c.id_cerflunydd WHERE p.blwyddyn BETWEEN 1900 AND 1950 OR c.blwyddyn BETWEEN 1900 AND 1950 UNION SELECT p.teitl AS "teitl_paentiad" FROM paentiadau p WHERE p.blwyddyn BETWEEN 1900 AND 1950 UNION SELECT c.teitl AS "teitl_cerflun" FROM cerfluniau c WHERE c.blwyddyn BETWEEN 1900 AND 1950 ORDER BY CASE WHEN "teitl_paentiad" IS NOT NULL THEN 1 ELSE 2 END
SELECT "teitl" AS "teitl_paentiadau" FROM "paentiadau" WHERE "id_peintiwr" = 222 UNION SELECT "teitl" AS "teitl_cerfluniau" FROM "cerfluniau" WHERE "id_cerflunydd" = 222 ORDER BY "teitl_paentiadau" COLLATE NOCASE, "teitl_cerfluniau" COLLATE NOCASE
SELECT DISTINCT p.teitl AS teitl_paentiad FROM paentiadau p WHERE p.id_peintiwr = 222 UNION SELECT DISTINCT c.teitl AS teitl_cerflun FROM cerfluniau c WHERE c.id_cerflunydd = 222 ORDER BY CASE WHEN teitl_paentiad IS NOT NULL THEN 0 ELSE 1 END
SELECT a.id_artist FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.blwyddyn < 1900 GROUP BY a.id_artist ORDER BY COUNT(p.id_paentiad) DESC LIMIT 1
SELECT a.id_artist FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.blwyddyn < 1900 GROUP BY a.id_artist ORDER BY COUNT(p.id_paentiad) DESC LIMIT 1
SELECT a.enw_cyntaf FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd GROUP BY a.id_artist ORDER BY COUNT(c.id_cerflun) DESC LIMIT 1
SELECT a.enw_cyntaf, COUNT(p.id_paentiad) AS nifer_weithiau FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd LEFT JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.id_artist, a.enw_cyntaf HAVING COUNT(p.id_paentiad) = (SELECT MAX(nifer_weithiau) FROM (SELECT COUNT(p.id_paentiad) AS nifer_weithiau FROM artistiaid a LEFT JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.id_artist))
SELECT p.teitl FROM paentiadau p WHERE p.lled_mm < 600 OR p.uchder_mm > 800
SELECT teitl FROM paentiadau WHERE lled_mm < 600 OR uchder_mm > 800
SELECT DISTINCT p.lleoliad FROM paentiadau p WHERE p.blwyddyn < 1885 OR p.blwyddyn >= 1930
SELECT DISTINCT p.lleoliad FROM paentiadau p WHERE p.blwyddyn < 1885 OR p.blwyddyn >= 1930
SELECT DISTINCT p.id_paentiad FROM paentiadau p WHERE p.uchder_mm > 500 AND p.uchder_mm < 2000
SELECT id_paentiad FROM paentiadau WHERE uchder_mm < 500 AND lled_mm < 2000
SELECT DISTINCT p.lleoliad FROM paentiadau p WHERE p.cyfrwng IN ('panel', 'cynfas')
SELECT DISTINCT p.lleoliad FROM paentiadau p WHERE p.cyfrwng_ar IN ('panel', 'cynfas')
SELECT DISTINCT p.lleoliad FROM paentiadau p WHERE p.blwyddyn < 1885 OR p.blwyddyn > 1930
SELECT DISTINCT p.lleoliad FROM paentiadau p WHERE p.blwyddyn < 1885 OR p.blwyddyn > 1930
SELECT AVG(uchder_mm) AS uchder_cyfartalog, AVG(lled_mm) AS lled_cyfartalog FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = 'Oriel 241'
SELECT AVG("uchder_mm") AS uchder_cyfartalog, AVG("lled_mm") AS lled_cyfartalog FROM "paentiadau" WHERE "cyfrwng" = 'olew' AND "lleoliad" = 'Oriel 241'
SELECT MAX("uchder_mm") AS uchder_mwyaf, "id_paentiad" FROM "paentiadau" WHERE "blwyddyn" < 1900 GROUP BY "id_paentiad" ORDER BY "uchder_mm" DESC
SELECT "id_paentiad", "uchder_mm" FROM "paentiadau" WHERE "blwyddyn" < 1900 ORDER BY "uchder_mm" DESC LIMIT 1
SELECT MAX("uchder_mm") AS uchder_mwyaf, MAX("lled_mm") AS lled_mwyaf FROM "paentiadau" GROUP BY "blwyddyn"
SELECT p.blwyddyn, MAX(p.uchder_mm) AS uchder_mwyaf, MAX(p.lled_mm) AS lled_mwyaf FROM paentiadau p GROUP BY p.blwyddyn
SELECT a.enw_cyntaf, AVG(p.uchder_mm) AS uchder_cyfartalog, AVG(p.lled_mm) AS lled_cyfartalog FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.enw_cyntaf ORDER BY a.enw_cyntaf
SELECT a.enw_cyntaf, AVG(p.uchder_mm) AS uchder_cyfartalog, AVG(p.lled_mm) AS lled_cyfartalog FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist GROUP BY a.enw_cyntaf ORDER BY a.enw_cyntaf
SELECT a.enw_cyntaf, COUNT(p.id_paentiad) AS nifer_gweithiau FROM artistiaid a LEFT JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.enw_cyntaf HAVING COUNT(p.id_paentiad) >= 2 ORDER BY a.enw_cyntaf
SELECT a.enw_cyntaf, COUNT(p.id_paentiad) AS "faint o weithiau" FROM artistiaid a LEFT JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.id_artist, a.enw_cyntaf HAVING COUNT(p.id_paentiad) >= 2 ORDER BY a.enw_cyntaf
SELECT a.blwyddyn_marwolaeth FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.id_artist HAVING COUNT(p.id_paentiad) = 3 ORDER BY a.blwyddyn_marwolaeth DESC
SELECT a.blwyddyn_marwolaeth FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.id_paentiad IN ( SELECT id_paentiad FROM paentiadau GROUP BY id_paentiad HAVING COUNT(*) < 4 ) AND a.blwyddyn_marwolaeth IS NOT NULL
SELECT a.blwyddyn_marwolaeth FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd GROUP BY a.id_artist, a.blwyddyn_marwolaeth HAVING COUNT(c.id_cerflun) = (SELECT MIN(COUNT(*)) FROM cerfluniau JOIN artistiaid ON cerfluniau.id_cerflunydd = artistiaid.id_artist)
SELECT a.blwyddyn_marwolaeth, COUNT(c.id_cerflunydd) AS nifer_cerfluniau FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd GROUP BY a.id_artist, a.blwyddyn_marwolaeth ORDER BY nifer_cerfluniau ASC, a.blwyddyn_marwolaeth ASC LIMIT 1
SELECT p.id_paentiad, p.uchder_mm FROM paentiadau p WHERE p.lleoliad = 'Oriel 240' ORDER BY p.lled_mm DESC LIMIT 1
SELECT id_paentiad, uchder_mm FROM paentiadau WHERE lleoliad = 'Oriel 240' ORDER BY uchder_mm DESC LIMIT 1
SELECT DISTINCT p.id_paentiad FROM paentiadau p WHERE p.lleoliad = 'Oriel 240' AND p.blwyddyn < (SELECT MAX(p2.blwyddyn) FROM paentiadau p2 WHERE p2.lleoliad = 'Oriel 240')
SELECT p.id_paentiad FROM paentiadau p WHERE p.lleoliad = 'Oriel 240' AND p.blwyddyn < (SELECT MIN(p2.blwyddyn) FROM paentiadau p2 WHERE p2.lleoliad = 'Oriel 240') AND p.id_peintiwr IN (SELECT id_artist FROM artistiaid)
SELECT DISTINCT p.id_paentiad FROM paentiadau p WHERE p.uchder_mm > ( SELECT MAX(u.uchder_mm) FROM paentiadau u WHERE u.blwyddyn > 1900 )
SELECT p.id_paentiad FROM paentiadau p WHERE p.id_paentiad < (SELECT id_paentiad FROM paentiadau WHERE blwyddyn > 1900 ORDER BY uchder_mm DESC LIMIT 1)
SELECT a.id_artist, a.enw_cyntaf, COUNT(p.id_paentiad) AS nifer_paentiadau FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' GROUP BY a.id_artist ORDER BY nifer_paentiadau DESC LIMIT 3
SELECT a.id_artist, COUNT(p.id_paentiad) AS nifer_paentiadau FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' GROUP BY a.id_artist ORDER BY nifer_paentiadau DESC LIMIT 1
SELECT id_paentiad, lleoliad, teitl FROM paentiadau WHERE cyfrwng = 'olew' ORDER BY blwyddyn
SELECT id_paentiad, blwyddyn, lleoliad, teitl FROM paentiadau WHERE cyfrwng = 'olew' ORDER BY blwyddyn
SELECT p.teitl, p.blwyddyn, p.lleoliad, p.uchder_mm FROM paentiadau p WHERE p.uchder_mm > 1000 ORDER BY p.teitl
SELECT p.teitl, p.blwyddyn, p.lleoliad, a.enw_cyntaf FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.uchder_mm > 1000 ORDER BY p.cyfrwng
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE a.id_artist NOT IN ( SELECT c.id_cerflunydd FROM cerfluniau c JOIN artistiaid a2 ON c.id_cerflunydd = a2.id_artist )
SELECT DISTINCT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE a.id_artist IN ( SELECT id_peintiwr FROM paentiadau WHERE blwyddyn IS NOT NULL ) ORDER BY a.enw_cyntaf, a.cyfenw
SELECT DISTINCT p.lleoliad FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.blwyddyn < 1885 AND a.cyfenw NOT LIKE '%cynfas%' AND p.cyfrwng_ar NOT LIKE '%cynfas%'
SELECT p.id_paentiad, p.teitl, p.blwyddyn FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.blwyddyn < 1885 AND p.cyfrwng_ar IS NULL
SELECT "ffordd", "safle_blaen", "gyrrwr_buddugol" FROM "ras" ORDER BY "ffordd"
SELECT COUNT(*) FROM ras
SELECT g.enw_gyrrwr, r.tim_buddugol FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr ORDER BY g.oedran DESC
SELECT g.enw_gyrrwr, r.gyrrwr_buddugol FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr ORDER BY g.enw_gyrrwr
SELECT DISTINCT r.id_gyrrwr, r.gwr_buddugol FROM ras r WHERE r.safle_blaen != 'Junior Strous' AND EXISTS ( SELECT 1 FROM ras r2 WHERE r2.id_gyrrwr = r.id_gyrrwr AND r2.tim_buddugol IS NOT NULL )
SELECT g.enw_gyrrwr, r.enw_ras FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr WHERE r.gyrrwr_buddugol IS NOT NULL AND r.gyrrwr_buddugol != 'Junior Strous' AND r.safle_blaen IS NOT NULL
SELECT g.gwneuthurwr, g.oedran FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr ORDER BY g.oedran DESC
SELECT gwneuthurwr, oedran FROM gyrrwr ORDER BY oedran ASC
SELECT DISTINCT cystadleuydd FROM gyrrwr WHERE oedran >= 20
SELECT DISTINCT cystadleuydd FROM gyrrwr WHERE oedran >= 20
SELECT MAX(oedran) AS oedran_mwyaf, MIN(oedran) AS oedran_leiaf FROM gyrrwr
SELECT MIN(oedran) AS oedran_mwyaf, MAX(oedran) AS oedran_mwyaf FROM gyrrwr
SELECT DISTINCT "gwneuthurwr" FROM "gyrrwr" WHERE "oedran" > 30 OR "oedran" < 20
SELECT COUNT(DISTINCT peiriant) AS nifer_peiriannau FROM gyrrwr WHERE oedran > 30 OR oedran < 20
SELECT enw_gyrrwr FROM gyrrwr ORDER BY oedran DESC
SELECT enw_gyrrwr FROM gyrrwr ORDER BY enw_gyrrwr ASC
SELECT g.enw_gyrrwr, r.enw_ras FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr
SELECT g.enw_gyrrwr, r.enw_ras FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr
SELECT g.enw_gyrrwr, COUNT(r.ffordd) AS nifer_rasys FROM gyrrwr g LEFT JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.id_gyrrwr, g.enw_gyrrwr ORDER BY g.enw_gyrrwr
SELECT DISTINCT g.id_gyrrwr, g.enw_gyrrwr FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr GROUP BY g.id_gyrrwr, g.enw_gyrrwr ORDER BY g.id_gyrrwr
SELECT g.oedran FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.id_gyrrwr, g.oedran HAVING COUNT(r.ffordd) = (SELECT MAX(COUNT(ffordd)) FROM ras)
SELECT g.oedran FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.id_gyrrwr, g.oedran HAVING COUNT(r.ffordd) = (SELECT MAX(COUNT(r2.ffordd)) FROM ras r2)
SELECT g.enw_gyrrwr, g.oedran FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.id_gyrrwr, g.enw_gyrrwr, g.oedran HAVING COUNT(r.id_gyrrwr) >= 2
SELECT g.enw_gyrrwr, g.oedran FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.ffordd IN ( SELECT affordd FROM ras GROUP BY affordd HAVING COUNT(*) >= 2 )
SELECT DISTINCT r.enw_ras FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr WHERE g.oedran >= 26
SELECT DISTINCT r.enw_ras FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr WHERE g.oedran >= 26
SELECT g.enw_gyrrwr FROM gyrrwr g LEFT JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr AND r.gwneuthurwr = 'Bugatti' WHERE r.id_gyrrwr IS NULL
SELECT g.enw_gyrrwr FROM gyrrwr g LEFT JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr AND r.gwneuthurwr = 'Bugatti' WHERE r.id_gyrrwr IS NULL
SELECT gwneuthurwr, COUNT(DISTINCT id_gyrrwr) AS nifer_gyrwyr FROM ras GROUP BY gwneuthurwr ORDER BY nifer_gyrwyr DESC
SELECT COUNT(DISTINCT g.id_gyrrwr) AS faint_yrwyr FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr GROUP BY r.id_gyrrwr HAVING COUNT(DISTINCT r.gwrneuthurwr) = 1
SELECT peiriant, COUNT(*) AS cyfartedd FROM "gyrrwr" GROUP BY peiriant ORDER BY cyfartedd DESC LIMIT 1
SELECT peiriant, COUNT(*) AS cyfartedd FROM "gyrrwr" GROUP BY peiriant ORDER BY cyfartedd DESC LIMIT 1
SELECT DISTINCT peiriant FROM gyrrwr JOIN ras ON gyrrwr.id_gyrrwr = ras.id_gyrrwr WHERE ras.id_gyrrwr IN ( SELECT id_gyrrwr FROM ras GROUP BY id_gyrrwr HAVING COUNT(DISTINCT ras.id_gyrrwr) >= 2 )
SELECT DISTINCT peiriant FROM gyrrwr JOIN ras ON gyrrwr.id_gyrrwr = ras.id_gyrrwr GROUP BY peiriant HAVING COUNT(DISTINCT ras.id_gyrrwr) >= 2
SELECT g.enw_gyrrwr FROM gyrrwr g LEFT JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.id_gyrrwr IS NULL
SELECT DISTINCT g.enw_gyrrwr FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr
SELECT DISTINCT gwneuthurwr FROM gyrrwr WHERE oedran < 20 OR oedran > 30 JOIN ras ON gyrrwr.id_gyrrwr = ras.id_gyrrwr GROUP BY gwneuthurwr
SELECT DISTINCT gwneuthurwr FROM gyrrwr WHERE oedran BETWEEN 21 AND 30 JOIN ras ON gyrrwr.id_gyrrwr = ras.id_gyrrwr GROUP BY gwneuthurwr
SELECT DISTINCT "tim_buddugol" AS tim FROM "ras" WHERE "adroddiad" IS NOT NULL GROUP BY "tim_buddugol" HAVING COUNT(*) > 1
SELECT g.id_gyrrwr, COUNT(r.ffordd) AS ras_count FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.id_gyrrwr HAVING COUNT(r.ffordd) > 1 ORDER BY g.id_gyrrwr
SELECT DISTINCT g.enw_gyrrwr FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr WHERE r.safle_blaen IN ('James Hinchcliffe', 'Carl Skerlong') ORDER BY g.id_gyrrwr DESC
SELECT g.enw_gyrrwr FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.safle_blaen IN ('James Hinchcliffe', 'Carl Skerlong') GROUP BY g.id_gyrrwr, g.enw_gyrrwr HAVING COUNT(DISTINCT r.safle_blaen) = 2
SELECT g.enw_gyrrwr FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.safle_blaen = 'James Hinchcliffe' AND r.adroddiad IS NOT NULL
SELECT g.enw_gyrrwr FROM gyrrwr g LEFT JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr AND r.safle_blaen = 'James Hinchcliffe' WHERE r.id_gyrrwr IS NULL
SELECT COUNT(*) FROM ieithoedd
SELECT COUNT(*) FROM ieithoedd
SELECT ieithoedd.enw FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith ORDER BY ieithoedd_swyddogol.id_gwlad
SELECT ieithoedd.enw FROM ieithoedd ORDER BY ieithoedd.id
SELECT DISTINCT i.enw FROM ieithoedd i WHERE i.id IN ( SELECT is.id_iaith FROM ieithoedd_swyddogol is WHERE is.id_gwlad IN ( SELECT g.id FROM gwledydd g WHERE g.enw LIKE '%eg%' ) )
SELECT DISTINCT i.enw FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith WHERE i.enw LIKE '%eg%'
SELECT g.enw FROM gwledydd g JOIN ieithoedd_swyddogol i ON g.id = i.id_gwlad ORDER BY g.sgor_gyffredinol DESC
SELECT g.enw FROM gwledydd g ORDER BY g.sgor_gyffredinol DESC
SELECT AVG(sgor_cyfiawnder) AS sgor_cyfiawnder_cyfartalog FROM gwledydd
SELECT AVG(sgor_cyfiawnder) AS cyfartalog_sgor_cyfiawnder FROM gwledydd
SELECT MAX(sgor_iechyd) AS sgor_iechyd_mwyaf, MIN(sgor_iechyd) AS sgor_iechyd_leiaf FROM gwledydd WHERE id NOT IN (SELECT id_gwlad FROM ieithoedd_swyddogol WHERE enw = 'Norwy')
SELECT MAX(sgor_iechyd) AS sgor_iechyd_mwyaf, MIN(sgor_iechyd) AS sgor_iechyd_leiaf FROM gwledydd WHERE enw != 'Norwy'
SELECT COUNT(DISTINCT ieithoedd.id) AS Faint_Ieithoedd_Swyddogol FROM ieithoedd_swyddogol JOIN ieithoedd ON ieithoedd_swyddogol.id_iaith = ieithoedd.id
SELECT COUNT(DISTINCT ieithoedd.id) AS nifer_ieithoedd_swyddogol FROM ieithoedd_swyddogol JOIN ieithoedd ON ieithoedd_swyddogol.id_iaith = ieithoedd.id
SELECT g.enw FROM gwledydd g ORDER BY g.sgor_addysg DESC
SELECT g.enw FROM gwledydd g ORDER BY g.sgor_addysg DESC
SELECT g.enw FROM gwledydd g JOIN ieithoedd_swyddogol i ON g.id = i.id_gwlad JOIN ieithoedd ie ON i.id_iaith = ie.id WHERE g.sgor_gwleidyddiaeth = (SELECT MAX(sgor_gwleidyddiaeth) FROM gwledydd)
SELECT g.enw FROM gwledydd g JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad WHERE g.sgor_gwleidyddiaeth = (SELECT MAX(sgor_gwleidyddiaeth) FROM gwledydd)
SELECT g.enw AS "Gwlad", i.enw AS "Iaith" FROM gwledydd g JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad JOIN ieithoedd i ON is.id_iaith = i.id ORDER BY g.enw
SELECT g.enw, i.enw FROM gwledydd g JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad JOIN ieithoedd i ON is.id_iaith = i.id ORDER BY g.id
SELECT i.enw AS "Iaith", COUNT(g.id) AS "Nifer o Gwledydd" FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith JOIN gwledydd g ON is.id_gwlad = g.id GROUP BY i.id, i.enw ORDER BY i.enw
SELECT i.enw AS "enw_iaith", COUNT(g.id) AS "nifer_gwledydd" FROM ieithoedd i LEFT JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith LEFT JOIN gwledydd g ON is.id_gwlad = g.id GROUP BY i.id, i.enw ORDER BY i.enw
SELECT i.enw, COUNT(is.id_gwlad) AS nifer_wledydd FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith JOIN gwledydd g ON is.id_gwlad = g.id GROUP BY i.id, i.enw HAVING COUNT(is.id_gwlad) = (SELECT MAX(nifer_wledydd) FROM ( SELECT COUNT(is.id_gwlad) AS nifer_wledydd FROM ieithoedd_swyddogol is JOIN gwledydd g ON is.id_gwlad = g.id GROUP BY is.id_gwlad )) ORDER BY nifer_wledydd DESC LIMIT 1
SELECT g.enw, i.enw, g.sgor_gyffredinol FROM gwledydd g JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad JOIN ieithoedd i ON is.id_iaith = i.id ORDER BY g.sgor_gyffredinol DESC LIMIT 1
SELECT DISTINCT i.enw AS "Iaith" FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith JOIN gwledydd g ON is.id_gwlad = g.id GROUP BY i.id, i.enw HAVING COUNT(DISTINCT g.id) >= 2
SELECT i.enw AS "ieithoedd" FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith JOIN gwledydd g ON is.id_gwlad = g.id GROUP BY i.id, i.enw HAVING COUNT(DISTINCT g.id) >= 2 ORDER BY i.enw
SELECT AVG(sgor_gyffredinol) AS cyfartalog_sgor_gyffredinol FROM gwledydd WHERE id IN (SELECT id_gwlad FROM ieithoedd_swyddogol WHERE id_iaith IN (SELECT id FROM ieithoedd WHERE enw = 'Saesneg'))
SELECT AVG("sgor_gyffredinol") AS sgor_gyffredinol_arall FROM "gwledydd" WHERE "enw" IN (SELECT "enw" FROM "ieithoedd_swyddogol" IS JOIN "ieithoedd" ON "ieithoedd_swyddogol"."id_iaith" = "ieithoedd"."id" AND "ieithoedd"."enw" = 'Saesneg')
SELECT i.enw FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith GROUP BY i.id, i.enw HAVING COUNT(is.id_iaith) = 3 ORDER BY i.enw
SELECT i.enw AS iaith, COUNT(is.id_gwlad) AS nifer_wledydd FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith GROUP BY i.id, i.enw HAVING COUNT(is.id_gwlad) = ( SELECT MAX(nifer_wledydd) FROM ( SELECT COUNT(is.id_gwlad) AS nifer_wledydd FROM ieithoedd_swyddogol is GROUP BY is.id_iaith ) ) ORDER BY nifer_wledydd DESC LIMIT 3
SELECT i.enw AS "Iaith" FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith JOIN gwledydd g ON is.id_gwlad = g.id ORDER BY g.sgor_gyffredinol DESC
SELECT i.enw AS "Enw y Iaith", g.enw AS "Gwlad", g.sgor_gyffredinol FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith JOIN gwledydd g ON is.id_gwlad = g.id ORDER BY g.sgor_gyffredinol DESC, i.enw
SELECT g.enw FROM gwledydd g JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad GROUP BY g.id, g.enw HAVING COUNT(is.id_iaith) = (SELECT MAX(COUNT(*) AS cnt) FROM gwledydd g JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad GROUP BY g.id)
SELECT g.enw, COUNT(is.id_iaith) AS nifer_ieithoedd FROM gwledydd g JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad GROUP BY g.id, g.enw HAVING COUNT(is.id_iaith) = (SELECT MAX(COUNT(*) AS nifer) FROM gwledydd g JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad) ORDER BY nifer_ieithoedd DESC LIMIT 1
SELECT ieithoedd.enw FROM ieithoedd LEFT JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith WHERE ieithoedd.id NOT IN (SELECT DISTINCT ieithoedd_swyddogol.id_iaith FROM ieithoedd_swyddogol)
SELECT i.enw FROM ieithoedd i WHERE NOT EXISTS ( SELECT 1 FROM ieithoedd_swyddogol isw WHERE isw.id_iaith = i.id )
SELECT g.enw FROM gwledydd g LEFT JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad WHERE is.id_gwlad IS NULL
SELECT g.enw FROM gwledydd g LEFT JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad WHERE is.id_iaith IS NULL
SELECT DISTINCT i.enw FROM ieithoedd i JOIN ieithoedd_swyddogol s ON i.id = s.id_iaith JOIN gwledydd g ON s.id_gwlad = g.id WHERE g.sgor_gyffredinol IN (95, 90) AND (g.sgor_gyffredinol > 95 OR g.sgor_gyffredinol < 90)
SELECT DISTINCT i.enw FROM ieithoedd i JOIN ieithoedd_swyddogol s ON i.id = s.id_iaith JOIN gwledydd g ON s.id_gwlad = g.id WHERE (g.sgor_gyffredinol > 95 OR g.sgor_gyffredinol < 90)
SELECT DISTINCT gwlad, tref_dinas FROM cyfeiriadau WHERE tref_dinas IS NOT NULL
SELECT DISTINCT gwlad, tref_dinas FROM cyfeiriadau
SELECT DISTINCT s.sir_talaith_rhanbarth FROM eiddo e JOIN ystafelloedd y ON e.id_eiddo = y.id_eiddo JOIN cyfeiriadau c ON e.id_cyfeiriad_eiddo = c.id_cyfeiriad JOIN cyfeiriadau cy ON c.id_cyfeiriad = cy.id_cyfeiriad WHERE cy.sir_talaith_rhanbarth IS NOT NULL
SELECT DISTINCT s.sir_talaith_rhanbarth FROM eiddo e JOIN cyfeiriadau c ON e.id_cyfeiriad_eiddo = c.id_cyfeiriad JOIN ystafelloedd y ON e.id_eiddo = y.id_eiddo CROSS JOIN eiddo e2 JOIN cyfeiriadau c2 ON e2.id_cyfeiriad_eiddo = c2.id_cyfeiriad WHERE e.id_eiddo = e2.id_eiddo
SELECT d.disgrifiad_nodwedd FROM nodweddion n JOIN nodweddion_eiddo e ON n.id_nodwedd = e.id_nodwedd WHERE n.enw_nodwedd = 'pen to'
SELECT disgrifiad_nodwedd FROM nodweddion WHERE enw_nodwedd = 'pen to'
SELECT n.enw_nodwedd, n.disgrifiad_nodwedd FROM nodweddion n JOIN nodweddion_eiddo ne ON n.id_nodwedd = ne.id_nodwedd JOIN eiddo e ON ne.id_eiddo = e.id_eiddo GROUP BY n.id_nodwedd, n.enw_nodwedd, n.disgrifiad_nodwedd ORDER BY SUM(CASE WHEN ne.id_eiddo IS NOT NULL THEN 1 ELSE 0 END) DESC, n.enw_nodwedd
SELECT n.enw_nodwedd, COUNT(n.id_nodwedd) AS nodwedd_count FROM nodweddion n JOIN nodweddion_eiddo ne ON n.id_nodwedd = ne.id_nodwedd GROUP BY n.id_nodwedd, n.enw_nodwedd HAVING COUNT(n.id_nodwedd) = (SELECT MAX(COUNT(id_nodwedd)) FROM nodweddion_eiddo ne2 GROUP BY ne2.id_nodwedd) ORDER BY nodwedd_count DESC, n.enw_nodwedd ASC LIMIT 1
SELECT MIN(nifer_ystafelloedd) AS nifer_ystafelloedd_leiaf FROM eiddo
SELECT MIN(nifer_ystafelloedd) AS nifer_ystafell_isaf FROM eiddo
SELECT COUNT(e.id_eiddo) AS nifer_eiddo FROM eiddo e WHERE e.mannau_parcio = '1' OR e.garej_ie_na = '1'
SELECT COUNT(DISTINCT e.id_eiddo) AS nifer_eiddo FROM eiddo e WHERE e.mannau_parcio = '1' OR e.garej_ie_na = '1'
SELECT d.cod_categori_oedran FROM defnyddwyr d JOIN manylion_defnyddiwr_eraill m ON d.id_defnyddiwr = m.id_defnyddiwr WHERE m.manylion_defnyddiwr_eraill LIKE '%Mam%' GROUP BY d.cod_categori_oedran
SELECT DISTINCT d.cod_categori_oedran FROM defnyddwyr d JOIN hanes_eiddo_defnyddr h ON d.id_defnyddiwr = h.id_defnyddiwr JOIN eiddo e ON h.id_eiddo = e.id_eiddo JOIN nodweddion_eiddo ne ON e.id_eiddo = ne.id_eiddo WHERE ne.gwerth_nodwedd = 'Mam'
SELECT d.enw_cyntaf FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog GROUP BY d.id_defnyddiwr, d.enw_cyntaf HAVING COUNT(e.id_eiddo) = ( SELECT MAX(COUNT(e2.id_eiddo)) FROM defnyddwyr d2 JOIN eiddo e2 ON d2.id_defnyddiwr = e2.id_defnyddiwr_perchennog )
SELECT enw_cyntaf FROM eiddo JOIN defnyddwyr ON defnyddwyr.id_defnyddiwr_perchennog = eiddo.id_defnyddiwr_perchennog GROUP BY enw_cyntaf, defnyddwyr.id_defnyddiwr_perchennog ORDER BY COUNT(eiddo.id_eiddo) DESC LIMIT 1
SELECT COUNT(DISTINCT y.id_ystafell) AS nifer_ystafelloedd FROM ystafelloedd y JOIN eiddo e ON y.id_eiddo = e.id_eiddo WHERE e.garej_ie_na IS NOT NULL
SELECT AVG(n.number_of_rooms) AS avg_room_count FROM eiddo e JOIN ystafelloedd y ON e.id_eiddo = y.id_eiddo JOIN nodweddion_eiddo n ON e.id_eiddo = n.id_eiddo JOIN nodweddion d ON n.id_nodwedd = d.id_nodwedd WHERE d.enw_nodwedd = 'gardd'
SELECT DISTINCT tref_dinas FROM cyfeiriadau WHERE EXISTS ( SELECT 1 FROM eiddo e JOIN ystafelloedd y ON e.id_eiddo = y.id_eiddo WHERE y.cod_math_ystafell = 'pwll nofio' AND e.id_cyfeiriad_eiddo = cyfeiriadau.id_cyfeiriad )
SELECT DISTINCT tref_dinas FROM cyfeiriadau WHERE EXISTS ( SELECT 1 FROM eiddo e JOIN ystafelloedd y ON e.id_eiddo = y.id_eiddo WHERE y.cod_math_ystafell = 'pyllau_nofio' AND e.id_cyfeiriad_eiddo = cyfeiriadau.id_cyfeiriad )
SELECT e.id_eiddo, e.pris_isaf FROM eiddo e WHERE e.pris_isaf = (SELECT MIN(pris_isaf) FROM eiddo)
SELECT e.id_eiddo, e.pris_gofynnol_gwerthwr FROM eiddo e JOIN mathau_eiddo_cyf m ON e.cod_math_eiddo = m.cod_math_eiddo WHERE e.pris_gofynnol_gwerthwr = (SELECT MIN(pris_gofynnol_gwerthwr) FROM eiddo)
SELECT AVG(nifer_ystafelloedd) AS "Faint o ystafelloedd ar gyfartaledd" FROM eiddo
SELECT SUM(nifer_ystafelloedd) AS nifer_ystafelloedd_cyfartalog FROM eiddo
SELECT COUNT(DISTINCT "cod_math_ystafell") AS nifer_feintiau_ystafell FROM "ystafelloedd"
SELECT COUNT(DISTINCT cod_math_ystafell) AS nifer_feintiau_ystafell FROM ystafelloedd
SELECT d.id_defnyddiwr, c.llinyn_chwilio FROM chwiliadau_defnyddiwr c JOIN defnyddwyr d ON c.id_defnyddiwr = d.id_defnyddiwr WHERE c.dilyniant_chwilio IN ( SELECT MAX(d2.dilyniant_chwilio) FROM chwiliadau_defnyddiwr d2 GROUP BY d2.id_defnyddiwr HAVING COUNT(d2.dilyniant_chwilio) >= 2 ) GROUP BY d.id_defnyddiwr, c.llinyn_chwilio ORDER BY d.id_defnyddiwr
SELECT d.id_defnyddiwr, c.dilyniant_chwilio FROM defnyddwyr d JOIN chwiliadau_defnyddiwr c ON d.id_defnyddiwr = c.id_defnyddiwr GROUP BY d.id_defnyddiwr, c.dilyniant_chwilio HAVING COUNT(c.dilyniant_chwilio) >= 2
SELECT MAX("dyddiad_ac_amser_chwilio") AS amser_chwiliad_diweddaraf FROM "chwiliadau_defnyddiwr"
SELECT MAX("dyddiad_ac_amser_chwilio") AS amser_chwiliad_mwyaf_diweddar FROM "chwiliadau_defnyddiwr"
SELECT d.enw_mewngofnodi, c.dyddiad_ac_amser_chwilio, c.llinyn_chwilio FROM defnyddwyr d LEFT JOIN chwiliadau_defnyddiwr c ON d.id_defnyddiwr = c.id_defnyddiwr ORDER BY c.llinyn_chwilio
SELECT c.llinyn_chwilio, h.stamp_dyddiad FROM chwiliadau_defnyddiwr c JOIN hanes_eiddo_defnyddiwr h ON c.id_defnyddiwr = h.id_defnyddiwr ORDER BY c.llinyn_chwilio, h.stamp_dyddiad
SELECT DISTINCT c.cod_post_zip FROM eiddo e JOIN cyfeiriadau c ON e.id_cyfeiriad_eiddo = c.id_cyfeiriad WHERE NOT EXISTS ( SELECT 1 FROM defnyddwyr d WHERE d.id_defnyddiwr_perchennog = e.id_defnyddiwr_perchennog ) AND ( SELECT COUNT(*) FROM eiddo e2 WHERE e2.id_defnyddiwr_perchennog = e.id_defnyddiwr_perchennog ) > 1
SELECT DISTINCT c.cod_post_zip FROM cyfeiriadau c JOIN eiddo e ON c.id_cyfeiriad = e.id_cyfeiriad_eiddo JOIN defnyddwyr d ON e.id_defnyddiwr_perchennog = d.id_defnyddiwr WHERE d.id_defnyddiwr IN ( SELECT id_defnyddiwr FROM eiddo GROUP BY id_defnyddiwr HAVING COUNT(DISTINCT id_eiddo) <= 2 ) AND e.id_defnyddiwr_perchennog IS NOT NULL
SELECT d.id_defnyddiwr, c.disgrifiad_categori_defnyddiwr FROM defnyddwyr d JOIN categoriau_defnyddiwr c ON d.cod_categori_defnyddiwr = c.cod_categori_defnyddiwr WHERE d.id_defnyddiwr IN ( SELECT d2.id_defnyddiwr FROM defnyddwyr d2 JOIN chwiliadau_defnyddiwr ch ON d2.id_defnyddiwr = ch.id_defnyddiwr GROUP BY d2.id_defnyddiwr HAVING COUNT(ch.dilyniant_chwilio) = 1 )
SELECT d.id_defnyddiwr, d.cod_categori_defnyddiwr FROM defnyddwyr d JOIN chwiliadau_defnyddiwr c ON d.id_defnyddiwr = c.id_defnyddiwr GROUP BY d.id_defnyddiwr, d.cod_categori_defnyddiwr HAVING COUNT(c.dilyniant_chwilio) = 1
SELECT d.cod_categori_oedran FROM defnyddwyr d JOIN hanes_eiddo_defnyddr h ON d.id_defnyddiwr = h.id_defnyddiwr JOIN eiddo e ON h.id_eiddo = e.id_eiddo JOIN chwiliadau_defnyddr c ON e.id_eiddo = c.id_defnyddiwr ORDER BY c.dilyniant_chwilio ASC LIMIT 1
SELECT d.cod_categori_oedran FROM defnyddwyr d JOIN chwiliadau_defnyddiwr c ON d.id_defnyddiwr = c.id_defnyddiwr WHERE c.dilyniant_chwilio = (SELECT MIN(c2.dilyniant_chwilio) FROM chwiliadau_defnyddiwr c2)
SELECT enw_mewngofnodi FROM defnyddwyr WHERE cod_categori_defnyddiwr = 'Dinesydd Hŷn' ORDER BY enw_cyntaf
SELECT enw_mewngofnodi FROM defnyddwyr WHERE dyddiad_cofrestru < (SELECT CURRENT_DATE - INTERVAL '1 year') ORDER BY enw_cyntaf
SELECT COUNT(*) AS total_chwiliadau FROM chwiliadau_defnyddiwr
SELECT COUNT(*) AS nifer_chwiliadau FROM chwiliadau_defnyddiwr WHERE yn_brynwr = 'YES'
SELECT dyddiad_cofrestru FROM defnyddwyr WHERE enw_mewngofnodi = 'ratione'
SELECT dyddiad_cofrestru FROM defnyddwyr WHERE enw_mewngofnodi = 'ratione'
SELECT enw_mewngofnodi, enw_cyntaf, enw_canol, cyfenw FROM defnyddwyr WHERE yn_werthwr = '1' AND id_defnyddiwr IN ( SELECT id_defnyddiwr FROM eiddo WHERE pris_gofynnol_gwerthwr = 1 )
SELECT enw_cyntaf, enw_canol, cyfenw, enw_mewngofnodi FROM defnyddwyr WHERE yn_werthwr = '1'
SELECT e.enw_eiddo, cy.llinell_2_rhif_stryd, cy.tref_dinas FROM eiddo e JOIN cyfeiriadau cy ON e.id_cyfeiriad_eiddo = cy.id_cyfeiriad WHERE e.dyddiad_oddi_ar_y_farchnad IS NOT NULL AND e.dyddiad_oddi_ar_y_farchnad <= CURRENT_TIME ORDER BY e.dyddiad_oddi_ar_y_farchnad DESC
SELECT DISTINCT cyfeiriadau.tref_dinas, cyfeiriadau.sir_talaith_rhanbarth, cyfeiriadau.llinell_2_rhif_stryd FROM cyfeiriadau JOIN defnyddwyr ON cyfeiriadau.id_cyfeiriad_defnyddiwr = defnyddwyr.id_cyfeiriad_defnyddiwr WHERE defnyddwyr.dyddiad_cofrestru < CURRENT_DATE - INTERVAL '1 year'
SELECT COUNT(DISTINCT e.id_eiddo) AS nifer_eiddo FROM eiddo e JOIN nodweddion_eiddo ne ON e.id_eiddo = ne.id_eiddo GROUP BY e.id_eiddo HAVING COUNT(ne.id_nodwedd) >= 2
SELECT COUNT(DISTINCT e.id_eiddo) AS nifer_eiddo FROM eiddo e JOIN nodweddion_eiddo ne ON e.id_eiddo = ne.id_eiddo WHERE ne.id_nodwedd IN ( SELECT id_nodwedd FROM nodweddion WHERE id_nodwedd IN ( SELECT DISTINCT id_nodwedd FROM nodweddion_eiddo GROUP BY id_nodwedd HAVING COUNT(DISTINCT id_eiddo) >= 2 ) )
SELECT e.id_eiddo, COUNT(l.dilyniant_llun) AS nifer_lluniau FROM eiddo e LEFT JOIN lluniau_eiddo l ON e.id_eiddo = l.id_eiddo GROUP BY e.id_eiddo
SELECT e.id_eiddo, COUNT(l.id_eiddo) AS nifer_lluniau FROM eiddo e LEFT JOIN lluniau_eiddo l ON e.id_eiddo = l.id_eiddo GROUP BY e.id_eiddo
SELECT d.id_defnyddiwr, COUNT(l.id_eiddo) AS nifer_lluniau FROM defnyddwyr d LEFT JOIN lluniau_eiddo l ON d.id_defnyddiwr = l.id_eiddo GROUP BY d.id_defnyddiwr
SELECT d.id_defnyddiwr, COUNT(l.id_eiddo) AS nifer_lluniau FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog JOIN lluniau_eiddo l ON e.id_eiddo = l.id_eiddo GROUP BY d.id_defnyddiwr
SELECT SUM(pris_uchaf) AS cyfanswm_pris_uchaf FROM eiddo WHERE id_defnyddiwr_perchennog IN ( SELECT id_defnyddiwr FROM defnyddwyr WHERE cod_categori_defnyddiwr IN ('famau sengl', 'fyfyrwyr') )
SELECT SUM(pris_uchaf) AS cyfanswm_pris_uchaf FROM eiddo WHERE id_defnyddiwr_perchennog IN ( SELECT id_defnyddiwr FROM defnyddwyr WHERE cod_categori_defnyddiwr IN ( SELECT cod_categori_defnyddiwr FROM categoriau_defnyddiwr_cyf WHERE disgrifiad_categori_defnyddiwr IN ('Famau sengl', 'Mryfyr') ) )
SELECT hed.stamp_dyddiad, e.enw_eiddo FROM hanes_eiddo_defnyddiwr hed JOIN eiddo e ON hed.id_eiddo = e.id_eiddo ORDER BY hed.stamp_dyddiad
SELECT h.stamp_dyddiad, e.enw_eiddo FROM hanes_eiddo_defnyddiwr h JOIN eiddo e ON h.id_eiddo = e.id_eiddo ORDER BY h.stamp_dyddiad
SELECT "cod_math_eiddo", "disgrifiad_math_eiddo" FROM "mathau_eiddo_cyf" ORDER BY COUNT("eiddo"."cod_math_eiddo") DESC LIMIT 1
SELECT "cod_math_eiddo", "disgrifiad_math_eiddo" FROM "mathau_eiddo_cyf" JOIN "eiddo" ON "mathau_eiddo_cyf"."cod_math_eiddo" = "eiddo"."cod_math_eiddo" JOIN "ystafelloedd" ON "eiddo"."id_eiddo" = "ystafelloedd"."id_eiddo" GROUP BY "cod_math_eiddo", "disgrifiad_math_eiddo" ORDER BY COUNT("eiddo"."id_eiddo") DESC LIMIT 1
SELECT "disgrifiad_categori_oedran" FROM "categoriau_oedran_cyf" WHERE "cod_categori_oedran" = 'Dros 60'
SELECT "disgrifiad_categori_oedran" FROM "categoriau_oedran_cyf" WHERE "cod_categori_oedran" = 'Dros 60'
SELECT m.disgrifiad_math_ystafell AS "Math ystafell", COUNT(*) AS "Nifer o Eiddo" FROM ystafelloedd j JOIN eiddo e ON j.id_eiddo = e.id_eiddo JOIN mathau_ystafell_cyf m ON j.cod_math_ystafell = m.cod_math_ystafell GROUP BY j.rhif_ystafell, m.disgrifiad_math_ystafell ORDER BY m.disgrifiad_math_ystafell
SELECT y.cod_math_ystafell, COUNT(y.rhif_ystafell) AS nifer_ystafelloedd FROM ystafelloedd y GROUP BY y.cod_math_ystafell, y.rhif_ystafell ORDER BY y.cod_math_ystafell
SELECT gwlad FROM cyfeiriadau JOIN eiddo ON eiddo.id_cyfeiriad_eiddo = cyfeiriadau.id_cyfeiriad JOIN defnyddwyr ON defnyddwyr.id_defnyddiwr_perchennog = eiddo.id_defnyddiwr_perchennog JOIN defnyddwyr AS d2 ON d2.id_defnyddiwr = defnyddwyr.id_defnyddiwr WHERE d2.enw_cyntaf = 'Robbie'
SELECT gwlad FROM defnyddwyr d JOIN cyfeiriadau c ON d.id_cyfeiriad_defnyddiwr = c.id_cyfeiriad WHERE d.enw_cyntaf = 'Robbie'
SELECT DISTINCT enw_cyntaf, enw_canol, cyfenw FROM defnyddwyr WHERE id_defnyddiwr IN ( SELECT id_defnyddiwr_perchennog FROM eiddo WHERE id_cyfeiriad_eiddo IN ( SELECT id_cyfeiriad FROM cyfeiriadau WHERE manylion_cyfeiriad_eraill LIKE '%%cyfeiriad%% AND tref_dinas IN ( SELECT tref_dinas FROM cyfeiriadau WHERE cod_post_zip IN ( SELECT cod_post_zip FROM cyfeiriadau WHERE sir_talaith_rhanbarth = 'Cymru' ) ) ) )
SELECT enw_mewngofnodi, enw_cyntaf, cyfenw FROM defnyddwyr WHERE id_defnyddwr IN ( SELECT id_defnyddwr_perchennog FROM eiddo WHERE id_cyfeiriad_eiddo IN ( SELECT id_cyfeiriad FROM cyfeiriadau WHERE tref_dinas IS NOT NULL ) )
SELECT d.enw_mewngofnodi, d.cyfrinair, e.enw_eiddo, e.disgrifiad_eiddo, c.cod_categori_oedran, d2.disgrifiad_categori_defnyddiwr FROM defnyddwyr d LEFT JOIN eiddo e ON d.id_defnyddiwr_perchennog = e.id_defnyddiwr_perchennog LEFT JOIN categoriau_defnyddiwr d2 ON d.cod_categori_defnyddiwr = d2.cod_categori_defnyddiwr LEFT JOIN categoriau_oedran_cyf co ON d.cod_categori_oedran = co.cod_categori_oedran LEFT JOIN hanes_eiddo_defnyddiwr he ON d.id_defnyddiwr = he.id_defnyddiwr WHERE e.id_defnyddiwr_perchennog IS NULL AND d.id_defnyddiwr_perchennog IS NOT NULL AND d.yn_brynwr = '1'
SELECT l.chwilio, d.dyddiad_ac_amser_chwilio FROM chwiliadau_defnyddiwr l JOIN defnyddwyr d ON l.id_defnyddiwr = d.id_defnyddiwr WHERE d.id_defnyddiwr NOT IN ( SELECT id_defnyddiwr_perchennog FROM eiddo WHERE id_defnyddiwr_perchennog IS NOT NULL )
SELECT d.id_defnyddiwr, d.enw_mewngofnodi FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog JOIN hanes_eiddo_defnyddr h ON h.id_defnyddwr = d.id_defnyddiwr JOIN (SELECT id_defnyddwr, COUNT(*) as chwilio_count FROM chwiliadau_defnyddr GROUP BY id_defnyddwr HAVING COUNT(*) >= 2) c ON d.id_defnyddwr = c.id_defnyddwr WHERE e.id_eiddo IN ( SELECT id_eiddo FROM eiddo GROUP BY id_eiddo HAVING COUNT(*) >= 2 ) AND d.id_defnyddiwr IN ( SELECT id_defnyddwr FROM chwiliadau_defnyddr GROUP BY id_defnyddwr HAVING COUNT(*) >= 2 ) ORDER BY d.id_defnyddiwr
SELECT d.id_defnyddiwr, d.cyfenw FROM defnyddwyr d JOIN chwiliadau_defnyddiwr c ON d.id_defnyddiwr = c.id_defnyddiwr WHERE c.dilyniant_chwilio IN ( SELECT COUNT(*) AS cnt FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING SUM(1) <= 2 ) AND d.id_defnyddiwr IN ( SELECT COUNT(*) AS cnt FROM eiddo e JOIN hanes_eiddo_defnyddwr h ON e.id_eiddo = h.id_eiddo AND h.id_defnyddiwr = d.id_defnyddiwr GROUP BY d.id_defnyddiwr HAVING SUM(1) >= 2 )
SELECT COUNT(*) FROM beic WHERE pysau < 780
SELECT b.enw_cynnyrch, b.pwysau FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bbf ON b.id = bbf.id_beic JOIN beiciwr bw ON bbf.id_beiciwr = bw.id ORDER BY b.pris ASC
SELECT b.enw, b.cenedl, bw.rhagras FROM beiciwr b JOIN beicwyr_yn_berchen_ar_feiciau bw ON b.id = bw.id_beiciwr
SELECT MIN(pwysau) AS pwysau_lleiaf, MAX(pwysau) AS pwysau_mwyaf FROM beic
SELECT AVG(pris) FROM beic WHERE deunydd = 'Carbon CC'
SELECT b.enw, b.canlyniad FROM beiciwr b JOIN beicwyr_yn_berchen_ar_feiciau bfb ON b.id = bfb.id_beiciwr WHERE b.cenedl != 'Rwsia'
SELECT DISTINCT b.id, b.enw_cynnyrch FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bfb ON b.id = bfb.id_beic WHERE bfb.blwyddyn_brynu > 2015
SELECT b.id, b.enw_cynnyrch FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bfb ON b.id = bfb.id_beic GROUP BY b.id, b.enw_cynnyrch HAVING COUNT(bfb.id_beiciwr) >= 4
SELECT b.id, b.enw FROM beiciwr b JOIN ( SELECT beiciwr_id, COUNT(*) as feiciau_count FROM beicwyr_yn_berchen_ar_feiciau GROUP BY beiciwr_id ORDER BY feiciau_count DESC LIMIT 1 ) c ON b.id = c.beiciwr_id
SELECT DISTINCT b.enw_cynnyrch FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bbf ON b.id = bbf.id_beic JOIN beiciwr bf ON bbf.id_beiciwr = bf.id WHERE bf.cenedl IN ('Rwsia', 'Prydain Fawr')
SELECT COUNT(DISTINCT b.rhagras) AS lefelau_gwahanol FROM beiciwr b
SELECT COUNT(DISTINCT b.id_beiciwr) AS number_of_bikers FROM beiciwr b JOIN beicwyr_yn_berchen_ar_feiciau bfb ON b.id = bfb.id_beiciwr WHERE bfb.blwyddyn_brynu > 2015
SELECT DISTINCT b.enw_cynnyrch FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bfb ON b.id = bfb.id_beic JOIN beiciwr bf ON bfb.id_beiciwr = bf.id WHERE bf.canlyniad > '4:21.558' AND bf.rhagras = 1
SELECT b.enw_cynnyrch, b.pris FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bwb ON b.id = bwb.id_beic JOIN beiciwr bw ON bw.id = bwb.id_beiciwr WHERE bw.enw IN ('Bradley Wiggins', 'Antonio Tauler')
SELECT b.enw, b.cenedl, b.canlyniad FROM beiciwr b WHERE EXISTS ( SELECT 1 FROM beicwyr_yn_berchen_ar_feiciau bfb WHERE bfb.id_beiciwr = b.id AND bfb.blwyddyn_brynu IS NOT NULL )
SELECT b.enw_cynnyrch FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bfb ON b.id = bfb.id_beic WHERE b.deunydd LIKE '%ffibr%'
SELECT b.id_beiciwr, SUM(1) AS beiciau_yn_berchen FROM beicwyr_yn_berchen_ar_feiciau b JOIN beiciwr p ON b.id_beiciwr = p.id GROUP BY b.id_beiciwr ORDER BY b.id_beiciwr
SELECT nwyddau.id, nwyddau.blas FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id WHERE eitemau.eitem = 'Cacen' ORDER BY derbynebau.dyddiad DESC LIMIT 1
SELECT nwyddau.id, nwyddau.blas FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE eitem = 'Cacen'
SELECT nwyddau.id, nwyddau.blas FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id WHERE nwyddau.id = 'Cwci'
SELECT cwsmeriaid.id, nwyddau.blas FROM cwsmeriaid JOIN eitemau ON cwsmeriaid.id = derbynebau.id_cwsmer JOIN derbynebau ON derbynebau.derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE eitemau.eitem = 'Cwci'
SELECT nwyddau.id FROM nwyddau WHERE blas = 'Afal'
SELECT id_cwsmer FROM derbynebau WHERE id_cwsmer IN ( SELECT id FROM cwsmeriaid WHERE cyfenw IN ( SELECT blas FROM nwyddau WHERE id = 'Afal' ) )
SELECT nwyddau.id FROM nwyddau WHERE nwyddau.pris < 3.0
SELECT nwyddau.id FROM nwyddau WHERE nwyddau.pris < 3.00
SELECT DISTINCT cwsmeriaid.id FROM derbynebau JOIN eitemau ON derbynebau.derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id WHERE nwyddau.blas = 'Lemwn' AND nwyddau.bwyd = 'Cacen'
SELECT DISTINCT d.derbynneb FROM eitemau e JOIN nwyddau n ON e.eitem = n.id JOIN derbynebau d ON e.derbynneb = d.derbynneb JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE n.id = 'Cacen' AND n.blas = 'Lemwn'
SELECT nwyddau.id, COUNT(derbynebau.id_cwsmer) AS faint_cwsmeriaid FROM nwyddau LEFT JOIN eitemau ON nwyddau.id = eitemau.eitem LEFT JOIN derbynebau ON eitemau.derbynneb = derbynebau.rhif_derbynneb GROUP BY nwyddau.id HAVING COUNT(derbynebau.id_cwsmer) > 0
SELECT COUNT(DISTINCT c.id) FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.bwyd IS NOT NULL AND n.bwyd != '' AND n.bwyd IN (SELECT bwyd FROM nwyddau WHERE bwyd IS NOT NULL AND bwyd != '') GROUP BY c.id
SELECT cwsmeriaid.id FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb WHERE eitemau.trefnol IS NOT NULL GROUP BY cwsmeriaid.id HAVING COUNT(derbynebau.rhif_derbynneb) >= 15
SELECT cwsmeriaid.id FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer GROUP BY cwsmeriaid.id HAVING COUNT(derbynebau.rhif_derbynneb) >= 15
SELECT c.cyfenw FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer WHERE d.rhif_derbynneb IN ( SELECT e.derbynneb FROM eitemau e GROUP BY e.derbynneb HAVING COUNT(e.trefnol) > 10 )
SELECT c.cyfenw FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer WHERE d.rhif_derbynneb > 10 GROUP BY c.id, c.cyfenw HAVING COUNT(d.rhif_derbynneb) > 10
SELECT nwyddau.id, nwyddau.blas, nwyddau.bwyd, nwyddau.pris FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE eitemau.derbynneb IN ( SELECT derbynneb FROM derbynebau WHERE id_cwsmer = (SELECT id FROM cwsmeriaid WHERE cyfenw = 'becws') )
SELECT COUNT(DISTINCT nwyddau.id) FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.bwyd = 'Cacen' AND eitemau.derbynneb IN (SELECT derbynneb FROM derbynebau WHERE id_cwsmer = (SELECT id FROM cwsmeriaid WHERE cyfenw = 'hwn'))
SELECT nwyddau.blas FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE eitem = 'Croissant' AND trefnol IS NOT NULL
SELECT nwyddau.blas FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem WHERE eitemau.trefnol IS NOT NULL
SELECT nwyddau.id, nwyddau.blas, nwyddau.bwyd, nwyddau.pris FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb WHERE derbynebau.id_cwsmer = 15
SELECT nwyddau.id, nwyddau.blas, nwyddau.bwyd, nwyddau.pris FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.rhif_derbynneb WHERE derbynebau.id_cwsmer = 15
SELECT nwyddau.id, AVG(nwyddau.pris) AS pris_cyfartalog, MAX(nwyddau.pris) AS pris_uchaf, MIN(nwyddau.pris) AS pris_isaf FROM nwyddau GROUP BY nwyddau.id
SELECT n.bwyd, AVG(n.pris) AS pris_cyfartalog, MIN(n.pris) AS pris_isaf, MAX(n.pris) AS pris_uchaf FROM nwyddau n WHERE n.bwyd IS NOT NULL
SELECT d.derbynneb FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE c.enw_cyntaf IN ('Cacen', 'Cwci')
SELECT DISTINCT e.derbynneb FROM eitemau e JOIN nwyddau n ON e.eitem = n.id WHERE n.bwyd IN ('cacennau', 'cwcis') JOIN derbynebau d ON e.derbynneb = d.derbynneb
SELECT "derbynneb" FROM "eitemau" WHERE "trefnol" IN ( SELECT "id_cwsmer" FROM "derbynebau" WHERE "id_cwsmer" IN ( SELECT "id" FROM "cwsmeriaid" WHERE "cyfenw" = 'LOGAN Croissant' ) )
SELECT "derbynneb" FROM "eitemau" WHERE EXISTS ( SELECT 1 FROM "derbynebau" d JOIN "cwsmeriaid" c ON d."id_cwsmer" = c."id" WHERE c."cyfenw" = 'Logan' AND d."rhif_derbynneb" IN ( SELECT "trefnol" FROM "eitemau" WHERE "eitem" = 'croissant' ) )
SELECT d.rhif_derbynneb, d.dyddiad FROM derbynebau d JOIN eitemau e ON d.id_cwsmer = c.id JOIN cwsmeriaid c ON c.id = d.id_cwsmer JOIN nwyddau n ON n.id = e.eitem ORDER BY d.rhif_derbynneb ASC LIMIT 1
SELECT "rhif_derbynneb", "dyddiad" FROM "derbynebau" WHERE "id_cwsmer" IN ( SELECT "id" FROM "cwsmeriaid" WHERE "cyfenw" = ( SELECT "cyfenw" FROM "nwyddau" ORDER BY "pris" ASC LIMIT 1 ) )
SELECT nwyddau.id, eitemau.eitem FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.rhif_derbynneb GROUP BY eitemau.eitem, nwyddau.id HAVING COUNT(derbynebau.rhif_derbynneb) = (SELECT MIN(COUNT(derbynebau.rhif_derbynneb)) FROM eitemau JOIN derbynebau ON eitemau.derbynneb = derbynebau.rhif_derbynneb GROUP BY eitemau.eitem, nwyddau.id)
SELECT nwyddau.id, COUNT(eitemau.derbynneb) AS cyfartedd FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb GROUP BY nwyddau.id ORDER BY cyfartedd ASC LIMIT 1
SELECT nwyddau.id, COUNT(eitemau.derbynneb) AS cant_o_nwyddau FROM nwyddau LEFT JOIN eitemau ON nwyddau.id = eitemau.eitem GROUP BY nwyddau.id ORDER BY nwyddau.bwyd
SELECT nwyddau.id, COUNT(eitemau.derbynneb) AS nifer_nwyddau FROM nwyddau LEFT JOIN eitemau ON nwyddau.id = eitemau.eitem GROUP BY nwyddau.id ORDER BY nwyddau.id
SELECT nwyddau.id, AVG(nwyddau.pris) AS pris_cyfartalog FROM nwyddau GROUP BY nwyddau.id
SELECT nwyddau.id, AVG(nwyddau.pris) AS pris_cyfartalog FROM nwyddau GROUP BY nwyddau.id
SELECT nwyddau.id FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb WHERE nwyddau.blas = 'Bricyllen' AND nwyddau.pris < 5 AND derbynebau.id_cwsmer IS NOT NULL
SELECT nwyddau.id FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem WHERE nwyddau.blas = 'Bricyllen' AND nwyddau.pris < 5
SELECT nwyddau.blas FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.pris > 10 AND eitemau.trefnol IS NOT NULL
SELECT nwyddau.blas FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem WHERE nwyddau.pris > 10 AND nwyddau.id IN ( SELECT eitem FROM eitemau WHERE trefnol IS NOT NULL )
SELECT nwyddau.id, nwyddau.pris FROM nwyddau WHERE nwyddau.pris < (SELECT AVG(pris) FROM nwyddau)
SELECT nwyddau.id, nwyddau.pris FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id WHERE nwyddau.pris < (SELECT AVG(pris) FROM nwyddau) GROUP BY nwyddau.id, nwyddau.pris
SELECT nwyddau.id FROM nwyddau WHERE nwyddau.id NOT IN ( SELECT eitemau.eitem FROM eitemau WHERE eitemau.trefnol IS NULL ) AND nwyddau.id IN ( SELECT eitemau.eitem FROM eitemau WHERE eitemau.trefnol IS NOT NULL )
SELECT nwyddau.id FROM nwyddau WHERE nwyddau.pris < 1 AND EXISTS ( SELECT 1 FROM eitemau WHERE eitemau.eitem = nwyddau.id AND eitemau.trefnol IS NOT NULL )
SELECT DISTINCT e.derbynneb FROM eitemau e JOIN nwyddau n ON e.eitem = n.id JOIN derbynebau d ON e.derbynneb = d.derbynneb WHERE n.pris > 13 ORDER BY e.derbynneb
SELECT DISTINCT "derbynneb" FROM "eitemau" JOIN "derbynebau" ON "eitemau"."derbynneb" = "derbynebau"."rhif_derbynneb" JOIN "nwyddau" ON "eitemau"."eitem" = "nwyddau"."id" WHERE "nwyddau"."pris" > 13.00
SELECT d.dyddiad FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 15 ORDER BY d.dyddiad
SELECT d.dyddiad FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 15.00
SELECT "id" FROM "nwyddau" WHERE "id" LIKE '%APP%'
SELECT nwyddau.id FROM nwyddau WHERE nwyddau.id LIKE '%APP%'
SELECT nwyddau.pris FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem WHERE eitemau.derbynneb = 70
SELECT nwyddau.id, nwyddau.pris FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem WHERE eitemau.trefnol = 70
SELECT cyfenw FROM cwsmeriaid ORDER BY id
SELECT c.cyfenw FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer WHERE d.trefnol = (SELECT MAX(trefnol) FROM eitemau)
SELECT nwyddau.id FROM nwyddau ORDER BY nwyddau.id
SELECT DISTINCT nwyddau.id FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem
SELECT "derbynneb", "trefnol", "eitem", "dyddiad" FROM "eitemau" JOIN "derbynebau" ON "eitemau"."derbynneb" = "derbynebau"."rhif_derbynneb" WHERE "eitemau"."eitem" = 'Pastai' AND "nwyddau"."blas" = 'Afal' OR "derbynebau"."id_cwsmer" = 12
SELECT DISTINCT "derbynneb" FROM "eitemau" JOIN "derbynebau" ON "eitemau"."derbynneb" = "derbynebau"."rhif_derbynneb" WHERE ("eitemau"."eitem" = 'Pastai' AND "nwyddau"."blas" = 'Afal') OR ("derbynebau"."id_cwsmer" = 12)
SELECT MAX("dyddiad") AS "dyddiad_diweddaraf", d."derbynneb" AS "derbynneb", e."eitem" AS "eitem", n."blas" AS "blas", n."bwyd" AS "bwyd", n."pris" AS "pris" FROM "derbynebau" d JOIN "eitemau" e ON d."derbynneb" = e."derbynneb" JOIN "nwyddau" n ON e."eitem" = n."id" GROUP BY d."derbynneb", e."eitem", n."id" ORDER BY "dyddiad" DESC LIMIT 1
SELECT "rhif_derbynneb", "dyddiad" FROM "derbynebau" ORDER BY "dyddiad" DESC LIMIT 1
SELECT d.derbynneb, d.dyddiad, d.id_cwsmer, n.id, n.blas, n.bwyd, n.pris FROM derbynebau d LEFT JOIN nwyddau n ON d.derbynneb = ANY(SELECT derbynneb FROM eitemau WHERE n.id = eitem) WHERE d.dyddiad = (SELECT MIN(dyddiad) FROM derbynebau) OR EXISTS (SELECT 1 FROM nwyddau n2 WHERE n2.pris > 10 AND n.id = n2.id)
SELECT DISTINCT d.derbynneb FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 10 UNION SELECT DISTINCT d.derbynneb FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb WHERE d.dyddiad = (SELECT MIN(d.dyddiad) FROM derbynebau d)
SELECT cwsmeriaid.id FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.pris BETWEEN 3 AND 7 GROUP BY cwsmeriaid.id HAVING COUNT(DISTINCT eitemau.derbynneb) > 0
SELECT cwsmeriaid.id FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.pris BETWEEN 3 AND 7
SELECT c.enw_cyntaf, c.cyfenw FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb ORDER BY d.dyddiad ASC LIMIT 1
SELECT c.cyfenw, c.enw_cyntaf FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb ORDER BY d.dyddiad ASC LIMIT 1
SELECT AVG(nwyddau.pris) AS pris_cyfartalog FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem WHERE nwyddau.blas IN ('Mwyaren Ddu', 'Llusen')
SELECT AVG(nwyddau.pris) AS pris_cyfartalog FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem WHERE nwyddau.blas IN ('Mwyaren Ddu', 'Llusen')
SELECT nwyddau.pris FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem WHERE nwyddau.blas = 'Caws'
SELECT nwyddau.id, nwyddau.blas FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE eitemau.trefnol IN ( SELECT trefnol FROM derbynebau JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id WHERE cwsmeriaid.cyfenw = 'Caws' ) ORDER BY nwyddau.blas DESC LIMIT 1
SELECT nwyddau.id, MAX(nwyddau.pris) AS pris_uchaf, MIN(nwyddau.pris) AS pris_isaf, AVG(nwyddau.pris) AS pris_cyfartalog FROM nwyddau GROUP BY nwyddau.id ORDER BY nwyddau.blas
SELECT nwyddau.id, nwyddau.blas, MAX(nwyddau.pris) AS pris_mwyaf, MIN(nwyddau.pris) AS pris_leiaf, AVG(nwyddau.pris) AS pris_cyfartalog FROM nwyddau GROUP BY nwyddau.id, nwyddau.blas ORDER BY nwyddau.blas
SELECT nwyddau.id, nwyddau.bwyd, nwyddau.pris FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb GROUP BY nwyddau.id, nwyddau.bwyd, nwyddau.pris ORDER BY nwyddau.bwyd HAVING MIN(nwyddau.pris) = MIN(nwyddau.pris) AND MAX(nwyddau.pris) = MAX(nwyddau.pris) UNION ALL SELECT nwyddau.id, nwyddau.bwyd, nwyddau.pris FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem GROUP BY nwyddau.id, nwyddau.bwyd, nwyddau.pris ORDER BY nwyddau.bwyd HAVING MIN(nwyddau.pris) = MIN(nwyddau.pris) AND MAX(nwyddau.pris) = MAX(nwyddau.pris)
SELECT MIN(nwyddau.pris) AS pris_leiaf, MAX(nwyddau.pris) AS pris_mwyaf FROM nwyddau WHERE nwyddau.bwyd IS NOT NULL
SELECT d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb GROUP BY d.dyddiad ORDER BY SUM(1) DESC LIMIT 3
SELECT d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id GROUP BY d.dyddiad ORDER BY SUM(1) DESC LIMIT 3
SELECT c.id, COUNT(d.rhif_derbynneb) AS gwaith FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer GROUP BY c.id ORDER BY COUNT(d.rhif_derbynneb) DESC
SELECT cwsmeriaid.id, COUNT(derbynebau.rhif_derbynneb) AS nifer_pryniannau FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer GROUP BY cwsmeriaid.id ORDER BY nifer_pryniannau DESC LIMIT 1
SELECT d.dyddiad, COUNT(DISTINCT c.id) AS faint_gwsmeriaid FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id GROUP BY d.dyddiad
SELECT c.id, COUNT(d.rhif_derbynneb) AS cwsmeriaid FROM cwsmeriaid c LEFT JOIN derbynebau d ON c.id = d.id_cwsmer GROUP BY c.id ORDER BY d.dyddiad
SELECT c.enw_cyntaf, c.cyfenw FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.blas = 'Afal'
SELECT c.cyfenw, c.enw_cyntaf FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.blas = 'Afal'
SELECT cwsmeriaid.id FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.pris < 1 AND eitemau.eitem = 'Croissant'
SELECT cwsmeriaid.id FROM cwsmeriaid WHERE cwsmeriaid.id IN ( SELECT DISTINCT id_cwsmer FROM derbynebau WHERE trefnol > 1 )
SELECT nwyddau.id, nwyddau.pris FROM nwyddau WHERE nwyddau.pris <= ( SELECT AVG(pris) FROM nwyddau WHERE id IN ( SELECT eitem FROM eitemau WHERE trefnol IS NOT NULL ) )
SELECT nwyddau.id FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.rhif_derbynneb JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id WHERE nwyddau.blas LIKE '%Tarten%' GROUP BY nwyddau.id ORDER BY LENGTH(nwyddau.blas) ASC LIMIT 1
SELECT nwyddau.id FROM nwyddau WHERE nwyddau.pris > (SELECT AVG(pris) * 2 FROM nwyddau)
SELECT nwyddau.id FROM nwyddau WHERE nwyddau.blas > (SELECT AVG(nwyddau.blas) FROM nwyddau) AND nwyddau.id IN ( SELECT eitemau.eitem FROM eitemau WHERE eitemau.trefnol IS NOT NULL ) GROUP BY nwyddau.id HAVING COUNT(*) > 1
SELECT nwyddau.id, nwyddau.blas, nwyddau.bwyd FROM nwyddau ORDER BY nwyddau.pris
SELECT nwyddau.id, nwyddau.blas, nwyddau.bwyd FROM nwyddau ORDER BY nwyddau.pris
SELECT nwyddau.id, nwyddau.blas FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id ORDER BY nwyddau.blas
SELECT nwyddau.id, nwyddau.blas FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE eitem IN ( SELECT eitem FROM eitemau WHERE trefnol IS NOT NULL AND trefnol IN ( SELECT trefnol FROM derbynebau WHERE id_cwsmer = (SELECT id FROM cwsmeriaid WHERE cyfenw = 'cacennau') ) ) ORDER BY nwyddau.blas
SELECT nwyddau.id, eitemau.eitem FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.blas = 'Siocled' AND (SELECT COUNT(*) FROM derbynebau WHERE derbynebau.derbynneb = eitemau.derbynneb) <= 10
SELECT nwyddau.id, eitemau.eitem FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.rhif_derbynneb WHERE nwyddau.blas = 'Siocled' GROUP BY eitemau.eitem, nwyddau.id HAVING COUNT(derbynebau.rhif_derbynneb) = 10 ORDER BY eitemau.derbynneb DESC
SELECT nwyddau.blas FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem JOIN derbynebau ON eitemau.derbynneb = derbynebau.rhif_derbynneb WHERE derbynebau.id_cwsmer IN (SELECT cwsmeriaid.id FROM cwsmeriaid WHERE cwsmeriaid.cyfenw = 'Cacen') AND NOT EXISTS ( SELECT 1 FROM derbynebau d2 JOIN eitemau e2 ON e2.derbynneb = d2.rhif_derbynneb WHERE d2.id_cwsmer = (SELECT cwsmeriaid.id FROM cwsmeriaid WHERE cwsmeriaid.cyfenw = 'Tarten') AND e2.eitem = nwyddau.id )
SELECT nwyddau.blas FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE eitemau.trefnol IS NULL
SELECT nwyddau.id, nwyddau.blas, COUNT(eitemau.derbynneb) AS poblogaidd FROM nwyddau LEFT JOIN eitemau ON nwyddau.id = eitemau.eitem GROUP BY nwyddau.id ORDER BY poblogaidd DESC LIMIT 3
SELECT nwyddau.id, nwyddau.blas, nwyddau.bwyd FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.rhif_derbynneb WHERE derbynebau.id_cwsmer = (SELECT id FROM cwsmeriaid WHERE id = 1) ORDER BY derbynebau.dyddiad DESC LIMIT 3
SELECT cwsmeriaid.id FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE SUM(nwyddau.pris) > 150 GROUP BY cwsmeriaid.id
SELECT cwsmeriaid.id FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE SUM(nwyddau.pris) > 150 GROUP BY cwsmeriaid.id
SELECT cwsmeriaid.id FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.blas > 5 GROUP BY cwsmeriaid.id HAVING SUM(nwyddau.pris) > 5
SELECT cwsmeriaid.id FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE (SELECT COUNT(*) FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb WHERE d.id_cwsmer = cwsmeriaid.id) > 5 GROUP BY cwsmeriaid.id HAVING AVG(nwyddau.pris) > 5
SELECT d.dyddiad FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 100 AND d.dyddiad IN ( SELECT dyddiad FROM derbynebau WHERE id_cwsmer = c.id GROUP BY dyddiad HAVING SUM(n.pris) > 100 )
SELECT d.dyddiad FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 100 GROUP BY d.dyddiad, n.id HAVING SUM(n.pris) > 100
SELECT COUNT(*) FROM gyrrwr
SELECT SUM("lapiau") AS total_laps FROM "gyrrwr"
SELECT COUNT(DISTINCT g.id_gyrrwr) AS nifer_gyrwyr FROM gyrrwr g JOIN gyrrwr_tim gt ON g.id_gyrrwr = gt.id_gyrrwr JOIN tim t ON gt.id_tim = t.id_tim WHERE g.pwyntiau > 150 GROUP BY g.gwneuthuriad
SELECT t.tim, COUNT(g.id_gyrrwr) AS cyfrif FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr WHERE g.pwyntiau > '150' GROUP BY t.tim
SELECT SUM(gyrrwr.oedran) AS cyfartalog_oedran FROM gyrrwr JOIN gyrrwr_tim ON gyrrwr.id_gyrrwr = gyrrwr_tim.id_gyrrwr JOIN tim ON gyrrwr_tim.id_tim = tim.id_tim GROUP BY tim.gwneuthuriad
SELECT g.gwneuthuriad, AVG(g.oedran) AS oedran_cyfartalog FROM gyrrwr g JOIN gyrrwr_tim gt ON g.id_gyrrwr = gt.id_gyrrwr GROUP BY g.gwneuthuriad
SELECT SUM(lapiau) AS lapiau_cyfartalog FROM gyrrwr WHERE oedran < 20
SELECT SUM(lapiau) AS cyfrifwedd_lapiau FROM gyrrwr WHERE oedran < 20
SELECT t.rheolwr, t.noddwr, g.car FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr ORDER BY g.perchennog_car
SELECT t.tim, t.gwneuthuriad, t.rheolwr, t.noddwr FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr WHERE g.car IS NOT NULL ORDER BY g.perchennog_car
SELECT g.gwneuthuriad FROM gyrrwr g JOIN gyrrwr_tim gt ON g.id_gyrrwr = gt.id_gyrrwr GROUP BY g.id_gyrrwr, g.gwneuthuriad HAVING COUNT(gt.id_tim) > 1
SELECT g.gyrrwr, g.gwneuthuriad FROM gyrrwr g JOIN gyrrwr_tim gt ON g.id_gyrrwr = gt.id_gyrrwr GROUP BY g.id_gyrrwr, g.gyrrwr, g.gwneuthuriad HAVING COUNT(gt.id_tim) > 1
SELECT t.gwneuthuriad FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr WHERE g.perchennog_car = 'Buddy Arrington'
SELECT t.tim, t.gwneuthuriad FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr WHERE g.perchennog_car = 'Buddy Arrington'
SELECT MAX(pwyntiau), MIN(pwyntiau) FROM gyrrwr
SELECT MAX(pwyntiau), MIN(pwyntiau) FROM gyrrwr
SELECT COUNT(id_gyrrwr) AS "Number of Drivers" FROM gyrrwr WHERE pwyntiau < 150
SELECT COUNT(*) FROM gyrrwr WHERE CAST(pwyntiau AS INTEGER) < 150
SELECT gyrrwr.gyrrwr FROM gyrrwr ORDER BY gyrrwr.oedran
SELECT gyrrwr.gyrrwr FROM gyrrwr ORDER BY gyrrwr.oedran DESC
SELECT gyrrwr.gyrrwr FROM gyrrwr ORDER BY gyrrwr.pwyntiau
SELECT g.gyrrwr, g.pwyntiau FROM gyrrwr g ORDER BY g.pwyntiau DESC
SELECT g.gyrrwr, g.gwlad FROM gyrrwr g
SELECT g.gyrrwr, g.gwlad FROM gyrrwr g
SELECT g.pwyntiau FROM gyrrwr g JOIN gyrrwr_tim gt ON g.id_gyrrwr = gt.id_gyrrwr JOIN tim t ON gt.id_tim = t.id_tim JOIN gwlad gw ON t.prifddinas = gw.gwlad AND gw.prifddinas = 'Dulyn' WHERE g.pwyntiau IS NOT NULL ORDER BY CAST(SUBSTR(g.pwyntiau, 1, 3) AS INTEGER) DESC LIMIT 1
SELECT pwyntiau FROM gyrrwr WHERE gwlad IN ( SELECT gwlad FROM gwlad WHERE prifddinas = 'Dulyn' )
SELECT AVG(oedran) AS oedran_cyfartalog FROM gwlad JOIN gyrrwr ON gwlad.gwlad = gyrrwr.gwlad WHERE gwlad.iaith_frodorol_swyddogol = 'Saesneg'
SELECT SUM(oedran) AS cyfartalog_oedran FROM gwlad WHERE iaith_frodorol_swyddogol = 'Saesneg' JOIN gyrrwr ON gwlad.id_gwlad = gyrrwr.gwlad WHERE gyrrwr.id_gyrrwr IN ( SELECT id_gyrrwr FROM gyrrwr_tim WHERE id_tim IN ( SELECT id_tim FROM tim WHERE perchennog_car IS NOT NULL ) )
SELECT DISTINCT g.gwlad FROM gwlad g JOIN gyrrwr r ON g.id_gwlad = r.gwlad JOIN gyrrwr_tim gt ON r.id_gyrrwr = gt.id_gyrrwr WHERE r.pwyntiau > 150
SELECT DISTINCT gwlad.gwlad FROM gwlad JOIN gyrrwr ON gwlad.id_gwlad = gyrrwr.gwlad WHERE gyrrwr.pwyntiau LIKE '%150%' ORDER BY gwlad.gwlad
SELECT g.gwlad, g.prifddinas FROM gwlad g JOIN gyrrwr r ON g.id_gwlad = r.gwlad JOIN gyrrwr_tim gt ON r.id_gyrrwr = gt.id_gyrrwr JOIN tim t ON gt.id_tim = t.id_tim GROUP BY g.id_gwlad, g.gwlad, g.prifddinas HAVING COUNT(r.id_gyrrwr) = ( SELECT COUNT(*) FROM gyrrwr r2 JOIN gyrrwr_tim gt2 ON r2.id_gyrrwr = gt2.id_gyrrwr WHERE r2.gwlad = g.id_gwlad ) ORDER BY g.prifddinas DESC LIMIT 1
SELECT g.prifddinas FROM gwlad g JOIN gyrrwr_tim gt ON g.id_gwlad = gt.id_gyrrwr JOIN gyrrwr r ON gt.id_gyrrwr = r.id_gyrrwr WHERE r.pwyntiau = (SELECT MAX(pwyntiau) FROM gyrrwr)
SELECT g.gwneuthuriad, COUNT(g.id_gyrrwr) AS nifer_gyrwyr FROM gyrrwr g JOIN gyrrwr_tim gt ON g.id_gyrrwr = gt.id_gyrrwr GROUP BY g.gwneuthuriad
SELECT t.tim, COUNT(g.id_gyrrwr) AS nifer_gyrwyr FROM tim t LEFT JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim LEFT JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr GROUP BY t.tim, t.gwneuthuriad ORDER BY t.gwneuthuriad
SELECT t.gwneuthuriad FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr GROUP BY t.id_tim, t.gwneuthuriad HAVING COUNT(g.id_gyrrwr) = (SELECT MAX(COUNT(id_gyrrwr)) FROM gyrrwr_tim gt2 JOIN gyrrwr g2 ON gt2.id_gyrrwr = g2.id_gyrrwr)
SELECT t.gwneuthuriad, COUNT(g.id_gyrrwr) AS nifer_gyrrwr FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr GROUP BY t.id_tim, t.gwneuthuriad ORDER BY nifer_gyrrwr DESC LIMIT 1
SELECT t.tim, t.gwneuthuriad FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr GROUP BY t.id_tim, t.tim, t.gwneuthuriad HAVING COUNT(g.id_gyrrwr) >= 3
SELECT t.gwneuthuriad FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr GROUP BY t.id_tim, t.gwneuthuriad HAVING COUNT(g.id_gyrrwr) >= 3
SELECT t.tim FROM tim t LEFT JOIN gyrrwr g ON t.id_tim = g.id_tim WHERE g.id_gyrrwr IS NULL
SELECT g.gwlad, g.gwlad AS gwlad FROM gwlad g LEFT JOIN gyrrwr_tim gt ON g.id_gwlad IS NULL LEFT JOIN gyrrwr r ON gt.id_gyrrwr = r.id_gyrrwr WHERE r.id_gyrrwr IS NULL
SELECT DISTINCT g.gwlad FROM gwlad g JOIN gyrrwr r ON g.id_gwlad = r.gwlad JOIN gyrrwr_tim gt ON r.id_gyrrwr = gt.id_gyrrwr JOIN tim t ON gt.id_tim = t.id_tim WHERE t.gwneuthuriad IN ('Dodge', 'Chevrolet')
SELECT DISTINCT g.gwlad FROM gwlad g JOIN gyrrwr r ON g.id_gwlad = r.gwlad JOIN gyrrwr_tim gt ON r.id_gyrrwr = gt.id_gyrrwr JOIN tim t ON gt.id_tim = t.id_tim WHERE t.gwneuthuriad IN ('Dodge', 'Chevrolet')
SELECT SUM(pwyntiau) AS cyfanswm_pwyntiau, AVG(pwyntiau) AS cyfartaledd_pwyntiau FROM gyrrwr
SELECT SUM(pwyntiau) AS cyfanswm_pwyntiau, AVG(pwyntiau) AS cyfartaledd_pwyntiau FROM "gyrrwr"
SELECT "gwlad".gwlad FROM "gwlad" LEFT JOIN "gyrrwr" ON "gwlad".id_gwlad = "gyrrwr".gwlad WHERE "gyrrwr".id_gyrrwr IS NULL
SELECT g.gwlad FROM gwlad g LEFT JOIN gyrrwr r ON g.id_gwlad = r.gwlad WHERE r.id_gyrrwr IS NULL
SELECT t.rheolwr, t.noddwr FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr GROUP BY t.id_tim, t.rheolwr, t.noddwr HAVING COUNT(g.id_gyrrwr) = (SELECT MAX(COUNT(id_gyrrwr)) FROM gyrrwr_tim gt2 JOIN gyrrwr g2 ON gt2.id_gyrrwr = g2.id_gyrrwr)
SELECT t.rheolwr, t.noddwr, COUNT(g.id_gyrrwr) AS nifer_gyrrwr FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr GROUP BY t.id_tim, t.rheolwr, t.noddwr ORDER BY nifer_gyrrwr DESC LIMIT 1
SELECT t.rheolwr, t.perchennog_car FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr WHERE g.oedran >= 2 GROUP BY t.id_tim, t.rheolwr, t.perchennog_car HAVING COUNT(g.id_gyrrwr) >= 2
SELECT t.rheolwr, t.perchennog_car FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr WHERE g.id_gyrrwr IN ( SELECT id_gyrrwr FROM gyrrwr GROUP BY id_gyrrwr HAVING COUNT(id_gyrrwr) >= 2 )
SELECT COUNT(*) FROM sefydliad
SELECT COUNT(*) FROM sefydliad
SELECT enw FROM sefydliad ORDER BY gwaddol
SELECT enw FROM sefydliad ORDER BY enw
SELECT s.enw, s.sefydlwyd AS flwyddyn_sefydlwyd FROM sefydliad s ORDER BY s.sefydlwyd, s.enw
SELECT s.enw, s.sefydlwyd AS blynyddoedd_sefydlu FROM sefydliad s ORDER BY s.sefydlwyd
SELECT DISTINCT dinas, talaith FROM sefydliad
SELECT "dinas", "talaith" FROM "sefydliad"
SELECT MIN(cofrestriad) AS cofrestriad_isaf, MAX(cofrestriad) AS cofrestriad_uchaf FROM sefydliad
SELECT MIN("cofrestriad"), MAX("cofrestiad") FROM "sefydliad"
SELECT c.cysylltiad FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad WHERE s.dinas != 'Vancouver'
SELECT c.cysylltiad FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad WHERE s.dinas != 'Vancouver' AND s.dinas IS NOT NULL
SELECT s.stadiwm FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad ORDER BY s.capasiti DESC
SELECT stadiwm FROM sefydliad ORDER BY capasiti DESC
SELECT s.stadiwm FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad WHERE s.cofrestriad = (SELECT MAX(cofrestriad) FROM sefydliad)
SELECT s.stadiwm FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad WHERE s.cofrestriad = (SELECT MAX(cofrestriad) FROM sefydliad)
SELECT "enw", "llysenw" FROM "sefydliad" s JOIN "pencampwriaeth" p ON s."id_sefydliad" = p."id_sefydliad"
SELECT s.enw, p.llysenw FROM sefydliad s LEFT JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad
SELECT s.enw, p.llysenw FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad WHERE s.cofrestriad = (SELECT MIN(cofrestriad) FROM sefydliad) ORDER BY s.id_sefydliad
SELECT s.enw FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad WHERE s.cofrestriad = (SELECT MIN(cofrestriad) FROM sefydliad)
SELECT s.enw, p.nifer_pencampwriaethau FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad ORDER BY p.nifer_pencampwriaethau DESC
SELECT s.enw, p.nifer_pencampwriaethau FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad ORDER BY p.nifer_pencampwriaethau DESC
SELECT s.enw FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad WHERE p.nifer_pencampwriaethau >= 1
SELECT s.enw FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad WHERE p.nifer_pencampwriaethau >= 1 GROUP BY s.id_sefydliad, s.enw HAVING COUNT(p.id_sefydliad) >= 1
SELECT SUM(nifer_pencampwriaethau) AS cyfanswm_pencampwriaethau FROM pencampwriaeth WHERE id_sefydliad IN ( SELECT id_sefydliad FROM sefydliad WHERE cysylltiad = 'Cyhoeddus' )
SELECT SUM(nifer_pencampwriaethau) AS cyfanswm_pencampwriaethau FROM pencampwriaeth WHERE cysylltiad = 'Cyhoeddus'
SELECT DISTINCT cysylltiad, COUNT(*) AS nifer_sefydliadau FROM sefydliad GROUP BY cysylltiad ORDER BY nifer_sefydliadau DESC
SELECT COUNT(DISTINCT cysylltiad) AS nifer_sefydliadau FROM sefydliad GROUP BY cysylltiad
SELECT c.cysylltiad, COUNT(*) as cyfartedd FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad GROUP BY c.cysylltiad ORDER BY cyfartedd DESC LIMIT 1
SELECT cysylltiad, COUNT(*) AS nifer FROM sefydliad GROUP BY cysylltiad ORDER BY nifer DESC LIMIT 1
SELECT COUNT(DISTINCT t.id_sefydliad) AS nifer_sefydliaid FROM sefydliad t WHERE t.sefydlwyd > 1 AND t.id_sefydliad NOT IN ( SELECT DISTINCT id_sefydliad FROM pencampwriaeth )
SELECT s.id_sefydliad, s.sefydlwyd, COUNT(DISTINCT s.id_sefydliad) AS nifer_sefydliadau FROM sefydliad s WHERE s.sefydlwyd > 1 GROUP BY s.id_sefydliad, s.sefydlwyd ORDER BY s.sefydlwyd DESC
SELECT enw FROM sefydliad ORDER BY capasiti DESC
SELECT llysenw FROM pencampwriaeth ORDER BY (SELECT capasiti FROM sefydliad WHERE sefydliad.id_sefydliad = pencampwriaeth.id_sefydliad) DESC
SELECT SUM(cofrestriad) AS cyfanswm_cofrestriad FROM sefydliad WHERE dinas IN ('Vancouver', 'Calgary')
SELECT s.id_sefydliad, s.enw, s.dinas, s.cofrestriad FROM sefydliad s WHERE s.dinas IN ('Vancouver', 'Calgary')
SELECT DISTINCT t.talaith FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad WHERE s.sefydlwyd < 1920 OR s.sefydlwyd > 1950 GROUP BY t.talaith
SELECT DISTINCT t.talaith FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad WHERE s.sefydlwyd < 1920 OR s.sefydlwyd > 1950 GROUP BY s.id_sefydliad, t.talaith HAVING COUNT(DISTINCT s.id_sefydliad) = 1
SELECT COUNT(DISTINCT talaith) FROM sefydliad
SELECT COUNT(DISTINCT talaith) FROM sefydliad
SELECT w.cod, w.lleoliad, w.capasiti FROM warysau w
SELECT w.cod, w.lleoliad, w.capasiti FROM warysau w JOIN bocsys b ON w.cod = b.warws
SELECT cynnwys FROM bocsys WHERE warws IN (SELECT cod FROM warysau WHERE lleoliad = 'Efrog Newydd')
SELECT b.cynnwys FROM bocsys b WHERE b.cod NOT IN (SELECT cod FROM bocsys WHERE warws IS NULL) AND EXISTS (SELECT 1 FROM warys WHERE cod IN (SELECT warws FROM bocsys WHERE warws IS NOT NULL))
SELECT b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.gwerth > 150
SELECT b.cynnwys FROM bocsys b JOIN warysau w ON b.cod = w.cod WHERE b.gwerth > 150
SELECT b.cod, b.gwerth, (b.gwerth * b.warws) / b.warws AS avg_value FROM bocsys b JOIN warys s ON b.warws = s.cod
SELECT b.gwerth, w.capasiti, (b.gwerth * b.warws) / w.capasiti AS cyfartalog FROM bocsys b JOIN warysau w ON b.warws = w.cod GROUP BY b.cod, w.cod
SELECT SUM(gwerth) AS cyfanswm_gwerth, AVG(gwerth) AS cyfartalog_gwerth FROM bocsys
SELECT AVG(gwerth) AS cyfartalog_gwerth, SUM(gwerth) AS cyfanswm_gwerth FROM bocsys
SELECT SUM(capasiti) AS cyfanswm_capasiti, AVG(capasiti) AS cyfartalog_capasiti FROM warysau
SELECT AVG(warysau.capasiti), SUM(warysau.capasiti) FROM warysau
SELECT b.cynnwys, AVG(b.gwerth) AS gwerth_cyfartalog, MAX(b.gwerth) AS gwerth_uchaf FROM bocsys b GROUP BY b.cynnwys
SELECT b.cod, b.cynnwys, AVG(b.gwerth) AS gwerthoedd_cyfartalog, MAX(b.gwerth) AS gwerthoedd_uchaf FROM bocsys b GROUP BY b.cod, b.cynnwys
SELECT b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.gwerth + (SELECT SUM(capasiti) FROM warysau) = (SELECT MAX(gwerth + (SELECT SUM(capasiti) FROM warysau)) FROM bocsys)
SELECT b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.gwerth = (SELECT MAX(gwerth) FROM bocsys)
SELECT AVG(gwerth) FROM bocsys
SELECT AVG(gwerth) FROM bocsys
SELECT DISTINCT cynnwys FROM bocsys
SELECT DISTINCT b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod
SELECT SUM(gwerth) AS total_cynnwys FROM bocsys
SELECT DISTINCT cynnwys FROM bocsys
SELECT "lleoliad" FROM "warysau"
SELECT DISTINCT "lleoliad" FROM "warysau"
SELECT b.cod, b.cynnwys, b.gwerth, b.warws FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'Efrog Newydd')
SELECT b.cod FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'Efrog Newydd') ORDER BY b.cod
SELECT SUM(b.gwerth) FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'New York')
SELECT SUM(gwerth) FROM bocsys WHERE cod IN ('Chicago', 'New York')
SELECT b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'New York')
SELECT b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cod IN ( SELECT "cod" FROM bocsys WHERE "cynnwys" LIKE '%Chicago%' UNION ALL SELECT "cod" FROM bocsys WHERE "cynnwys" LIKE '%New York%' )
SELECT b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad = 'Efrog Newydd' AND NOT EXISTS (SELECT 1 FROM warysau w2 WHERE w2.cod = b.warws)
SELECT "cynnwys" FROM "bocsys" WHERE EXISTS (SELECT 1 FROM "warysau" WHERE "cod" = "bocsys"."warws" AND "lleoliad" LIKE '%Efrog%Newydd%')
SELECT w.lleoliad FROM warysau w JOIN bocsys b ON w.cod = b.warws WHERE b.cynnwys IN ('Cerrig', 'Siswrn') AND b.cynnwys != 'Siswrn'
SELECT w.lleoliad FROM warysau w JOIN bocsys b ON w.cod = b.warws WHERE b.cynnwys LIKE '%Cerrig%' AND b.cynnwys NOT LIKE '%Siswrn%'
SELECT b.cod, b.cynnwys, b.gwerth, b.warws, w.lleoliad, w.capasiti FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cynnwys IN ('Cerrig', 'Siswrn')
SELECT DISTINCT w.cod, w.lleoliad, w.capasiti FROM warysau w JOIN bocsys b ON w.cod = b.warws WHERE b.cynnwys IN ('Cerrig', 'Siswrn')
SELECT w.lleoliad FROM warysau w JOIN bocsys b ON w.cod = b.warws WHERE b.cynnwys IN ('Cerrig', 'Siswrn')
SELECT w.lleoliad FROM warysau w JOIN bocsys b ON w.cod = b.warws WHERE b.cynnwys IN ('Cerrig', 'Siswrn')
SELECT b.cod, b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod ORDER BY b.gwerth
SELECT b.cod, b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod ORDER BY b.gwerth
SELECT b.cod, b.cynnwys, b.gwerth FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.gwerth = (SELECT MIN(gwerth) FROM bocsys)
SELECT b.cod, b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.gwerth = (SELECT MIN(gwerth) FROM bocsys)
SELECT b.cynnwys FROM bocsys b JOIN ( SELECT AVG(g.warws) AS avg_warws FROM bocsys g ) avg ON 1=1 WHERE b.gwerth > (SELECT AVG(g.warth) FROM bocsys g)
SELECT b.cynnwys FROM bocsys b JOIN ( SELECT AVG(gwerth) AS avg_gwerth FROM bocsys ) avg ON 1=1 WHERE b.gwerth > (SELECT avg_gwerth FROM avg)
SELECT b.cynnwys, b.gwerth FROM bocsys b ORDER BY b.cynnwys
SELECT DISTINCT b.cynnwys FROM bocsys b ORDER BY b.cod
SELECT b.cod, b.cynnwys, b.gwerth FROM bocsys b WHERE b.gwerth > (SELECT MAX(g.gwerth) FROM bocsys g WHERE g.cynnwys LIKE '%Cerrig%') AND b.cynnwys LIKE '%Cerrig%'
SELECT b.cod FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cynnwys LIKE '%Cerrig%' AND b.gwerth > ( SELECT MAX(gwerth) FROM bocsys WHERE cynnwys LIKE '%Cerrig%' )
SELECT b.cod, b.cynnwys, b.gwerth FROM bocsys b WHERE b.gwerth > ( SELECT AVG(g.gwerth) FROM bocsys g WHERE g.cynnwys = 'Siswrn' )
SELECT b.cod FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cynnwys LIKE '%Siswrn%' AND b.gwerth > (SELECT MAX(gwerth) FROM bocsys WHERE cynnwys LIKE '%Siswrn%')
SELECT SUM(b.gwerth) AS total_value FROM bocsys b JOIN warys s ON b.warws = s.cod WHERE s.capasiti = (SELECT MAX(s2.capasiti) FROM warys s2)
SELECT SUM(b.gwerth) AS cyfanswm_gwerth FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.capasiti = (SELECT MAX(capasiti) FROM warysau)
SELECT w.cod, (SELECT AVG(b.gwerth) FROM bocsys b WHERE b.cod IN (SELECT cod FROM warysau w WHERE EXISTS (SELECT 1 FROM bocsys b2 WHERE b2.cod = w.cod AND b2.gwerth IS NOT NULL AND b2.gwerth > 150))) AS avg_value FROM warysau w WHERE EXISTS (SELECT 1 FROM bocsys b WHERE b.cod = w.cod AND b.gwerth IS NOT NULL AND b.gwerth > 150)
SELECT b.gwerth, b.cod, b.cynnwys, w.capasiti FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.gwerth > 150 GROUP BY b.cod, b.gwerth, b.cynnwys, w.capasiti HAVING AVG(b.gwerth) > 150
SELECT b.cod, b.cynnwys, SUM(b.gwerth) AS gwerth_cyfanswm, SUM(b.warws) AS nifer_bocsys FROM bocsys b GROUP BY b.cod, b.cynnwys
SELECT b.cynnwys, SUM(b.gwerth) AS cyfanswm_gwerth, SUM(b.warws) AS nifur_bocsys FROM bocsys b GROUP BY b.cynnwys
SELECT SUM(warysau.capasiti) AS cyfanswm_capasiti, AVG(warysau.capasiti) AS capasiti_cyfartalog, MAX(warysau.capasiti) AS capasiti_uchaf FROM warysau
SELECT w.lleoliad, SUM(w.capasiti) AS cyfanswm_capasiti, AVG(w.capasiti) AS capasiti_cyfartalog, MAX(w.capasiti) AS capasiti_uchaf FROM warysau w GROUP BY w.lleoliad
SELECT SUM("capasiti") FROM "warysau"
SELECT SUM(capasiti) FROM warysau
SELECT b.gwerth FROM bocsys b JOIN warys s ON b.warws = s.cod ORDER BY s.cod LIMIT 1
SELECT b.cod, b.cynnwys, b.gwerth, w.lleoliad FROM bocsys b JOIN warysau w ON b.warws = w.cod ORDER BY b.gwerth DESC GROUP BY b.cod, b.cynnwys, w.lleoliad
SELECT w.cod, w.lleoliad, COUNT(b.cod) AS nifer_bocsys FROM warysau w LEFT JOIN bocsys b ON w.cod = b.warws GROUP BY w.cod, w.lleoliad
SELECT COUNT("cynnwys") AS FOCYS_CYDA_WARWS, "cod" FROM bocsys JOIN warysau ON bocsys.warws = warysau.cod GROUP BY "cod" HAVING COUNT("cynnwys") > 1
SELECT COUNT(DISTINCT b.cod) FROM bocsys b WHERE b.cynnwys LIKE '%Cerrig%'
SELECT COUNT(DISTINCT b.cod) AS number_of_sauces FROM bocsys b WHERE LOWER(b.cynnwys) = 'Cerrig'
SELECT b.cod, b.cynnwys, w.lleoliad FROM bocsys b JOIN warysau w ON b.warws = w.cod
SELECT b.cod, b.cynnwys, w.lleoliad FROM bocsys b JOIN warysau w ON b.warws = w.cod
SELECT b.cod, b.cynnwys, b.gwerth, b.warws FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE EXISTS (SELECT 1 FROM bocsys b2 WHERE b2.cod = b.cod AND b2.lleoliad LIKE '%Chicago%')
SELECT b.cod FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad = 'Chicago'
SELECT SUM(b.warws) AS total_bocsys_per_warws FROM bocsys b JOIN warys w ON b.warws = w.cod
SELECT b.cod, b.cynnwys, b.gwerth, b.warws, w.capasiti FROM bocsys b JOIN warysau w ON b.warws = w.cod GROUP BY b.cod, b.cynnwys, b.gwerth, b.warws, w.capasiti HAVING SUM(b.gwerth) > 0
SELECT COUNT(DISTINCT b.cod), b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod GROUP BY b.cod, b.cynnwys ORDER BY COUNT(DISTINCT b.cod) DESC
SELECT b.cynnwys, COUNT(DISTINCT b.cod) AS fathau FROM bocsys b JOIN warysau w ON b.warws = w.cod GROUP BY b.cod HAVING COUNT(DISTINCT b.cod) > 1
SELECT b.cod, b.cynnwys, b.gwerth, b.warws FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.capasiti < b.warws
SELECT b.cod FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.gwerth > w.capasiti
SELECT SUM(gwerth) FROM bocsys WHERE cod NOT IN (SELECT cod FROM warysau)
SELECT SUM(gwerth) FROM bocsys WHERE cod NOT IN (SELECT cod FROM warysau WHERE lleoliad = 'Chicago')
SELECT p.enw_prifysgol, p.dinas, p.talaith FROM prifysgol p ORDER BY p.enw_prifysgol
SELECT p.enw_prifysgol, p.dinas, p.talaith FROM prifysgol p ORDER BY p.enw_prifysgol
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE p.talaith IN ('Illinois', 'Ohio')
SELECT SUM(safle_cyffredinol.cyfanswm) AS cyfanswm_prifysgol FROM prifysgol JOIN safle_cyffredinol ON prifysgol.id_prifysgol = safle_cyffredinol.id_prifysgol WHERE prifysgol.talaith IN ('Illinois', 'Ohio')
SELECT MAX(cofrestriad) AS uchaf, AVG(cofrestriad) AS cyfartalog, MIN(cofrestriad) AS isaf FROM prifysgol
SELECT MAX(cofrestriad) AS uchaf, AVG(cofrestriad) AS cyfartalog, MIN(cofrestiad) AS isaf FROM prifysgol
SELECT p.enw_tim FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE p.cofrestriad > ( SELECT AVG(cofrestriad) FROM prifysgol ) ORDER BY p.id_prifysgol
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE s.cynhadledd_gartref IN ( SELECT DISTINCT s2.cynhadledd_gartref FROM safle_cyffredinol s2 WHERE s2.cofrestriad > ( SELECT AVG(s3.cofrestriad) FROM safle_cyffredinol s3 ) ) GROUP BY p.id_prifysgol, p.enw_prifysgol HAVING COUNT(DISTINCT s.cofrestriad) > ( SELECT AVG(s3.cofrestriad) FROM safle_cyffredinol s3 )
SELECT "cynhadledd_gartref" FROM "prifysgol"
SELECT DISTINCT "cynhadledd_gartref" FROM "prifysgol"
SELECT p.enw_prifysgol, pc.cynhadledd_gartref, COUNT(pc.safle) AS nifer_safle FROM prifysgol p JOIN safle_cyffredinol pc ON p.id_prifysgol = pc.id_prifysgol GROUP BY p.id_prifysgol, pc.cynhadledd_gartref ORDER BY p.enw_prifysgol
SELECT COUNT(DISTINCT p.id_prifysgol) AS faint_brifysgolion FROM safle_cyffredinol s JOIN prifysgol p ON s.id_prifysgol = p.id_prifysgol WHERE s.cynhadledd_gartref IS NOT NULL
SELECT t.talaith, COUNT(p.id_prifysgol) AS nifer_prifysgol FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol GROUP BY t.talaith ORDER BY nifer_prifysgol DESC LIMIT 1
SELECT t1.talaith, COUNT(t1.id_prifysgol) AS nifer_prifysgol FROM prifysgol t1 GROUP BY t1.talaith ORDER BY nifer_prifysgol DESC LIMIT 1
SELECT p.enw_prifysgol, p.dinas, p.talaith, p.cynhadledd_gartref FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE p.cofrestriad > 2000 GROUP BY p.id_prifysgol, p.enw_prifysgol, p.dinas, p.talaith, p.cynhadledd_gartref
SELECT "cynhadledd_gartref" FROM "prifysgol" WHERE "cofrestriad" > 2000
SELECT p.enw_prifysgol, p.cynhadledd_gartref, s.cyfanswm FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE s.cyfanswm = (SELECT MIN(cyfanswm) FROM safle_cyffredinol) ORDER BY p.id_prifysgol
SELECT "cynhadledd_gartref", COUNT("id_prifysgol") AS cofrestried FROM "prifysgol" JOIN "safle_cyffredinol" ON "prifysgol"."id_prifysgol" = "safle_cyffredinol"."id_prifysgol" WHERE "cysylltiad" IS NULL GROUP BY "cynhadledd_gartref" HAVING COUNT("id_prifysgol") = (SELECT MIN(COUNT("id_prifysgol")) FROM "prifysgol" JOIN "safle_cyffredinol" ON "prifysgol"."id_prifysgol" = "safle_cyffredinol"."id_prifysgol" WHERE "cysylltiad" IS NULL)
SELECT enw_prif_bwnc, cod_prif_bwnc FROM prif_bwnc ORDER BY cod_prif_bwnc
SELECT p.enw_prif_bwnc, pb.cod_prif_bwnc FROM prif_bwnc pb JOIN safle_prif_bwnc spb ON pb.id_prif_bwnc = spb.id_prif_bwnc JOIN prifysgol p ON spb.id_prifysgol = p.id_prifysgol ORDER BY pb.cod_prif_bwnc
SELECT p.enw_prif_bwnc, s.safle, s.pwynt_enw_da, s.pwynt_ymchwil, s.pwynt_dyfynnu, s.cyfanswm FROM safle_prif_bwnc spb JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc JOIN safle_cyffredinol sc ON spb.id_prifysgol = sc.id_prifysgol JOIN prifysgol p ON sc.id_prifysgol = p.id_prifysgol WHERE p.enw_prifysgol = 'Augustana College'
SELECT s.safle, pb.enw_prif_bwnc FROM safle_prif_bwnc s JOIN prif_bwnc pb ON s.id_prif_bwnc = pb.id_prif_bwnc WHERE s.id_prifysgol = ( SELECT id_prifysgol FROM prifysgol WHERE enw_prifysgol = 'Augustana College' )
SELECT p.enw_prifysgol, p.dinas, p.talaith FROM prifysgol p JOIN safle_prif_bwnc s ON p.id_prifysgol = s.id_prifysgol WHERE s.safle = 1 AND s.id_prif_bwnc = (SELECT cod_prif_bwnc FROM prif_bwnc WHERE enw_prif_bwnc = 'Cyfrifeg')
SELECT p.enw_prifysgol, p.dinas, p.talaith FROM prifysgol p JOIN safle_prif_bwnc s ON p.id_prifysgol = s.id_prifysgol JOIN prif_bwnc pb ON s.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.cod_prif_bwnc = 1 AND s.safle = 1
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE spb.safle = 1 GROUP BY p.id_prifysgol, p.enw_prifysgol HAVING COUNT(spb.id_prif_bwnc) = (SELECT MAX(COUNT(id_prif_bwnc)) FROM safle_prif_bwnc WHERE safle = 1)
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc s ON p.id_prifysgol = s.id_prifysgol JOIN prif_bwnc pb ON s.id_prif_bwnc = pb.id_prif_bwnc WHERE s.safle = 1 GROUP BY p.id_prifysgol, p.enw_prifysgol HAVING COUNT(s.id_prif_bwnc) = (SELECT MAX(COUNT(s2.id_prif_bwnc)) FROM prifysgol p2 JOIN safle_prif_bwnc s2 ON p2.id_prifysgol = s2.id_prifysgol WHERE s2.safle = 1)
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol WHERE spb.safle = 1 AND NOT EXISTS ( SELECT 1 FROM safle_cyffredinol s WHERE s.id_prifysgol = p.id_prifysgol )
SELECT p.enw_prifysgol FROM prifysgol p LEFT JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol WHERE spb.id_prif_bwnc IS NULL AND p.id_prifysgol IN ( SELECT id_prifysgol FROM safle_cyffredinol WHERE safle = 1 )
SELECT p.enw_prifysgol, pb.enw_prif_bwnc FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.cod_prif_bwnc = 1 OR pb.cod_prif_bwnc = 2
SELECT DISTINCT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol JOIN safle_cyffredinol sc ON p.id_prifysgol = sc.id_prifysgol JOIN safle_prif_bwnc spb2 ON sc.safle = spb2.safle JOIN prif_bwnc pb ON spb2.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.cod_prif_bwnc IN (1, 2)
SELECT p.enw_prifysgol, sc.safle FROM prifysgol p JOIN safle_cyffredinol sc ON p.id_prifysgol = sc.id_prifysgol WHERE p.talaith = 'Wisconsin'
SELECT p.enw_prifysgol, s.safle FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE p.talaith = 'Wisconsin'
SELECT enw_prifysgol FROM prifysgol JOIN safle_cyffredinol ON prifysgol.id_prifysgol = safle_cyffredinol.id_prifysgol WHERE safle_cyffredinol.pwynt_ymchwil = (SELECT MAX(pwynt_ymchwil) FROM safle_cyffredinol)
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE s.pwynt_ymchwil = (SELECT MAX(pwynt_ymchwil) FROM safle_cyffredinol)
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol ORDER BY s.pwynt_enw_da DESC
SELECT enw_prifysgol FROM prifysgol ORDER BY pwynt_enw_da DESC
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.cod_prif_bwnc = 3 OR pb.cod_prif_bwnc > 3 AND spb.safle >= 3
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE spb.safle >= 3 ORDER BY p.enw_prifysgol
SELECT p.cofrestriad, COUNT(s.safle) AS safle_count FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE s.safle <= 5 GROUP BY p.id_prifysgol, p.cofrestriad HAVING COUNT(s.safle) > 0
SELECT SUM("cyfanswm") AS cyfanswm_nifer_myfyrwyr FROM "safle_cyffredinol" WHERE "safle" <= 5
SELECT p.enw_prifysgol, s.pwynt_dyfynnu FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE s.pwynt_enw_da IN ( SELECT pwynt_enw_da FROM safle_cyffredinol ORDER BY pwynt_enw_da DESC LIMIT 3 ) ORDER BY s.pwynt_enw_da DESC
SELECT p.enw_prifysgol, s.pwynt_dyfynnu FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE s.pwynt_enw_da IN (SELECT MAX(pwynt_enw_da) FROM safle_cyffredinol GROUP BY id_prifysgol HAVING COUNT(DISTINCT pwynt_enw_da) = 3) ORDER BY s.pwynt_dyfynnu DESC
SELECT t1.talaith FROM prifysgol t1 JOIN safle_cyffredinol t2 ON t1.id_prifysgol = t2.id_prifysgol WHERE t1.id_prifysgol IN ( SELECT DISTINCT t3.id_prifysgol FROM prifysgol t3 JOIN safle_prif_bwnc t4 ON t3.id_prifysgol = t4.id_prifysgol GROUP BY t3.id_prifysgol HAVING COUNT(DISTINCT t4.id_prif_bwnc) > 1 ) AND t1.cofrestriad < 3000 GROUP BY t1.talaith
SELECT DISTINCT t.talaith FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE p.cofrestriad < 3000 GROUP BY p.id_prifysgol, p.talaith HAVING COUNT(DISTINCT p.id_prifysgol) > 2 AND p.talaith IS NOT NULL
SELECT COUNT(*) AS count_of_films_without_ratings FROM ffilmiau WHERE gradd IS NULL
SELECT enw FROM sinemau WHERE ffilm NOT IN (SELECT cod FROM ffilmiau)
SELECT s.enw FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod WHERE f.gradd = 'G'
SELECT s.enw FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod WHERE f.gradd = 'G'
SELECT teitl FROM ffilmiau WHERE cod IN (SELECT ffilm FROM sinemau WHERE enw = 'Odeon')
SELECT teitl FROM ffilmiau WHERE cod IN (SELECT ffilm FROM sinemau WHERE enw = 'Odeon')
SELECT s.enw, f.teitl FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod
SELECT DISTINCT s.enw, f.teitl FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod
SELECT COUNT(*) FROM ffilmiau WHERE gradd = 'G'
SELECT ffilmiau.cod, ffilmiau.teitl FROM ffilmiau JOIN sinemau ON ffilmiau.cod = sinemau.ffilm WHERE ffilmiau.gradd = 'G'
SELECT ffilmiau.teitl FROM ffilmiau JOIN sinemau ON ffilmiau.cod = sinemau.ffilm
SELECT ffilmiau.teitl FROM ffilmiau JOIN sinemau ON ffilmiau.cod = sinemau.ffilm WHERE sinemau.cod IS NOT NULL
SELECT ffilmiau.teitl FROM ffilmiau LEFT JOIN sinemau ON ffilmiau.cod = sinemau.ffilm WHERE sinemau.cod IS NULL GROUP BY ffilmiau.cod HAVING COUNT(sinemau.cod) = 0
SELECT ffilmiau.teitl FROM ffilmiau LEFT JOIN sinemau ON ffilmiau.cod = sinemau.ffilm GROUP BY ffilmiau.cod HAVING COUNT(sinemau.cod) > 1
SELECT s.enw FROM sinemau s WHERE s.ffilm IN (SELECT cod FROM ffilmiau)
SELECT s.enw FROM sinemau s WHERE s.ffilm IN (SELECT cod FROM ffilmiau)
SELECT ffilmiau.gradd FROM sinemau JOIN ffilmiau ON sinemau.ffilm = ffilmiau.cod WHERE sinemau.enw LIKE '%Dinesydd%'
SELECT ffilmiau.gradd FROM sinemau JOIN ffilmiau ON sinemau.ffilm = ffilmiau.cod WHERE sinemau.enw LIKE '%Dinesydd%'
SELECT enw FROM sinemau WHERE ffilm IN (SELECT cod FROM ffilmiau WHERE gradd IN ('G', 'PG'))
SELECT s.enw FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod WHERE f.gradd IN ('G', 'PG')
SELECT s.enw FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod WHERE s.enw IN ( SELECT enw FROM sinemau WHERE ffilm IN (SELECT cod FROM ffilmiau WHERE teitl IN ('Odeon', 'Imperial')) )
SELECT f.teitl FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm WHERE s.enw IN ('Odeon', 'Imperial')
SELECT s.enw FROM sinemau s WHERE s.ffilm IN ( SELECT cod FROM ffilmiau WHERE teitl IN ('Odeon', 'Imperial') )
SELECT ffilmiau.teitl FROM ffilmiau JOIN sinemau ON ffilmiau.cod = sinemau.ffilm WHERE sinemau.enw IN ('Odeon', 'Imperial') GROUP BY ffilmiau.cod HAVING COUNT(DISTINCT sinemau.enw) = 2
SELECT s.enw FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod WHERE s.enw LIKE '%Odeon%'
SELECT enw FROM sinemau WHERE ffilm IN (SELECT cod FROM ffilmiau WHERE teitl LIKE '%Odeon%')
SELECT teitl FROM ffilmiau ORDER BY gradd
SELECT teitl FROM ffilmiau ORDER BY gradd
SELECT teitl, gradd FROM ffilmiau ORDER BY gradd DESC
SELECT enw, gradd FROM sinemau ORDER BY gradd
SELECT s.enw, COUNT(s.ffilm) AS ffilm_count FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod GROUP BY s.cod, s.enw HAVING COUNT(s.ffilm) = (SELECT MAX(COUNT(ff.ffilm)) FROM sinemau ff JOIN ffilmiau f ON ff.ffilm = f.cod) ORDER BY ffilm_count DESC LIMIT 1
SELECT s.enw, COUNT(s.ffilm) AS ffilm_count FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod GROUP BY s.cod, s.enw ORDER BY ffilm_count DESC LIMIT 1
SELECT s.enw, COUNT(*) AS nifer_sinemau FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod GROUP BY s.enw, s.cod HAVING COUNT(*) = (SELECT MAX(nifer_sinemau) FROM ( SELECT COUNT(*) AS nifer_sinemau FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod GROUP BY s.ffilm )) ORDER BY nifer_sinemau DESC LIMIT 1
SELECT s.enw, COUNT(*) AS nifer_sinemau FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod GROUP BY s.enw, s.cod HAVING COUNT(*) = (SELECT MAX(nifer) FROM (SELECT COUNT(*) AS nifer FROM sinemau)) ORDER BY nifer_sinemau DESC LIMIT 1
SELECT COUNT(*) AS nifer_ffilmiau FROM ffilmiau
SELECT DISTINCT ffilmiau.cod, ffilmiau.teitl, ffilmiau.gradd FROM ffilmiau LEFT JOIN sinemau ON ffilmiau.cod = sinemau.ffilm GROUP BY ffilmiau.cod, ffilmiau.teitl, ffilmiau.gradd HAVING COUNT(sinemau.cod) = 0
SELECT COUNT(*) FROM ffilmiau WHERE gradd IS NOT NULL
SELECT ffilmiau.cod, ffilmiau.teitl, ffilmiau.gradd FROM ffilmiau LEFT JOIN sinemau ON ffilmiau.cod = sinemau.ffilm WHERE ffilmiau.gradd IS NOT NULL AND sinemau.cod IS NULL
SELECT enw FROM sinemau WHERE ffilm IN (SELECT cod FROM ffilmiau)
SELECT enw FROM sinemau WHERE ffilm IN (SELECT cod FROM ffilmiau)
SELECT s.enw FROM sinemau s WHERE s.ffilm IN (SELECT cod FROM ffilmiau)
SELECT enw FROM sinemau WHERE ffilm IS NULL
SELECT s.enw FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod WHERE f.gradd = 'G'
SELECT s.enw FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod WHERE f.gradd = 'G'
SELECT teitl FROM ffilmiau
SELECT enw FROM sinemau
SELECT DISTINCT gradd FROM ffilmiau
SELECT DISTINCT gradd FROM ffilmiau
SELECT ffilmiau.cod, ffilmiau.teitl FROM ffilmiau LEFT JOIN sinemau ON ffilmiau.cod = sinemau.ffilm WHERE sinemau.cod IS NULL
SELECT cod, teitl FROM ffilmiau WHERE gradd IS NULL
SELECT ffilmiau.teitl FROM ffilmiau LEFT JOIN sinemau ON ffilmiau.cod = sinemau.ffilm WHERE sinemau.cod IS NULL
SELECT s.enw FROM sinemau s WHERE NOT EXISTS (SELECT 1 FROM sinemau s2 WHERE s2.ffilm = s.ffilm)
SELECT cleient.enw FROM pecyn JOIN cleient ON pecyn.derbynnydd = cleient.rhif_cyfrif WHERE pecyn.llwyth = (SELECT llwyth.id_llwyth FROM llwyth WHERE llwyth.rheolwr = (SELECT gweithiwr.id_gweithiwr FROM a_chliriad JOIN planed ON a_chliriad.planed = planed.id_planed JOIN llwyth ON a_chliriad.planed = llwyth.planed WHERE a_chliriad.gweithiwr = (SELECT gweithiwr.id_gweithiwr FROM gweithiwr WHERE gweithiwr.enw = 'trymaf') ORDER BY llwyth.dyddiad DESC LIMIT 1)
SELECT c.enw FROM pecyn p JOIN cleient c ON p.derbynnydd = c.rhif_cyfrif WHERE p.rhif_pecyn = (SELECT MIN(rhif_pecyn) FROM pecyn WHERE llwyth = (SELECT llwyth.id_llwyth FROM llwyth WHERE cyflog = (SELECT cyflog FROM gweithiwr WHERE id_gweithiwr = (SELECT gweithiwr.gweithiwr FROM a_chliriad WHERE planed = (SELECT id_planed FROM planed WHERE enw = 'trymaf')))))
SELECT SUM(pwysau) FROM pecyn WHERE anfonwr IN (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong')
SELECT SUM(pwysau) FROM pecyn WHERE anfonwr IN (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Leo Wong')
SELECT "swydd" FROM "gweithiwr" WHERE "enw" = 'Amy Wong'
SELECT swydd FROM gweithiwr WHERE enw = 'Amy Wong'
SELECT cyflog, swydd FROM gweithiwr WHERE enw = 'Turanga Leela'
SELECT "cyflog", "swydd" FROM "gweithiwr" WHERE "enw" = 'Turanga Leela'
SELECT AVG(cyflog) FROM gweithiwr WHERE swydd = 'intern'
SELECT AVG(cyflog) FROM gweithiwr WHERE swydd LIKE '%intern%'
SELECT lefel FROM a_chliriad WHERE gweithiwr IN (SELECT id_gweithiwr FROM gweithiwr WHERE swydd = 'Meddyg')
SELECT lefel FROM a_chliriad WHERE gweithiwr IN (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Meddyg')
SELECT "rhif_pecyn" FROM "pecyn" WHERE "anfonwr" IN (SELECT "id_gweithiwr" FROM "gweithiwr" WHERE "enw" = 'Leo Wong')
SELECT COUNT(*) FROM pecyn WHERE anfonwr IN (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Leo Wong')
SELECT DISTINCT p.rhif_pecyn FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN a_chliriad ac ON l.rheolwr = ac.gweithiwr JOIN gweithiwr gw ON ac.gweithiwr = gw.id_gweithiwr JOIN cleient c ON gw.enw = 'Leo Wong' AND c.rhif_cyfrif = gw.id_gweithiwr JOIN pecyn p2 ON p.derbynnydd = p2.anfonwr AND p.rhif_pecyn = p2.rhif_pecyn
SELECT DISTINCT p.rhif_pecyn FROM pecyn p JOIN cleient c ON p.derbynnydd = c.rhif_cyfrif WHERE c.enw = 'Leo Wong'
SELECT c.enw, p.rhif_pecyn, p.cynnwys, p.pwysau FROM pecyn p JOIN cleient c ON p.derbynnydd = c.rhif_cyfrif OR p.anfonwr = c.rhif_cyfrif JOIN gweithiwr gw ON c.enw = 'Leo Wong' AND gw.id_gweithiwr = p.derbynnydd OR gw.id_gweithiwr = p.anfonwr
SELECT DISTINCT p.rhif_pecyn FROM pecyn p WHERE p.anfonwr IN (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Leo Wong') OR p.derbynnydd IN (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Leo Wong')
SELECT COUNT(*) FROM pecyn WHERE anfonwr IN (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Ogden Wernstrom') AND derbynnydd IN (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong')
SELECT COUNT(*) AS beynnau FROM pecyn WHERE anfonwr IN (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Ogden Wernstrom') AND derbynnydd IN (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong')
SELECT c.cynnwys FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN a_chliriad ac ON l.rheolwr = ac.gweithiwr JOIN planed pl ON l.planed = pl.id_planed JOIN gweithiwr gw ON ac.gweithiwr = gw.id_gweithiwr JOIN cleient c ON gw.enw = 'John Zoidfarb' AND c.rhif_cyfrif = gw.id_gweithiwr JOIN pecyn p2 ON p2.anfonwr = c.rhif_cyfrif
SELECT c.cynnwys FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN a_chliriad ac ON l.rheolwr = ac.gweithiwr JOIN planed pl ON l.planed = pl.id_planed JOIN gweithiwr gw ON ac.gweithiwr = gw.id_gweithiwr JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE gw.enw = 'John Zoidfarb'
SELECT p.rhif_pecyn, p.pwysau FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN a_chliriad ac ON l.rheolwr = ac.gweithiwr JOIN gweithiwr gw ON ac.gweithiwr = gw.id_gweithiwr JOIN cleient c ON gw.enw = 'John' JOIN llwyth l2 ON l2.rheolwr = ac.gweithiwr JOIN pecyn p2 ON p2.llwyth = l2.id_llwyth AND p2.anfonwr = c.rhif_cyfrif WHERE p.rhif_pecyn = p2.rhif_pecyn AND p.anfonwr = c.rhif_cyfrif
SELECT p.rhif_pecyn, p.pwysau FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN a_chliriad ac ON l.rheolwr = ac.gweithiwr JOIN gweithiwr gw ON ac.gweithiwr = gw.id_gweithiwr JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE c.enw ILIKE '%John%' ORDER BY l.dyddiad DESC, p.rhif_pecyn
SELECT "rhif_pecyn", "pwysau" FROM "pecyn" WHERE "pwysau" IN ( SELECT "pwysau" FROM "pecyn" ORDER BY "pwysau" ASC LIMIT 3 ) ORDER BY "rhif_pecyn" ASC
SELECT p.rhif_pecyn, p.pwysau FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth ORDER BY p.pwysau ASC LIMIT 3
SELECT c.enw, SUM(p.pwysau) AS nifer_pecynnau FROM cleient c JOIN pecyn p ON c.rhif_cyfrif = p.anfonwr GROUP BY c.enw ORDER BY nifer_pecynnau DESC LIMIT 1
SELECT c.enw FROM cleient c JOIN pecyn p ON c.rhif_cyfrif = p.anfonwr GROUP BY c.rhif_cyfrif, c.enw HAVING COUNT(p.rhif_pecyn) = ( SELECT MAX(COUNT(p2.rhif_pecyn)) FROM pecyn p2 JOIN cleient c2 ON c2.rhif_cyfrif = p2.anfonwr GROUP BY c2.rhif_cyfrif )
SELECT c.enw, SUM(p.pwysau) AS nifer_pecynnau FROM cleient c JOIN pecyn p ON c.rhif_cyfrif = p.derbynnydd GROUP BY c.enw ORDER BY nifer_pecynnau ASC LIMIT 1
SELECT COUNT(*) AS nifer_leiaf_pecynnau FROM pecyn WHERE derbynnydd IN ( SELECT rhif_cyfrif FROM cleient WHERE enw = 'bwy' ) AND anfonwr NOT IN ( SELECT rhif_cyfrif FROM cleient WHERE enw = 'bwy' )
SELECT c.enw FROM cleient c WHERE EXISTS ( SELECT 1 FROM pecyn p WHERE p.anfonwr = c.rhif_cyfrif GROUP BY p.anfonwr HAVING COUNT(*) > 1 )
SELECT c.enw FROM cleient c JOIN pecyn p ON c.rhif_cyfrif = p.anfonwr GROUP BY c.rhif_cyfrif, c.enw HAVING COUNT(p.rhif_pecyn) > 1
SELECT cyfesurynnau FROM planed WHERE enw = 'Mars'
SELECT cyfesurynnau FROM planed WHERE enw = 'Mars'
SELECT p.enw, p.cyfesurynnau FROM planed p ORDER BY p.enw
SELECT p.enw, p.cyfesurynnau FROM planed p ORDER BY p.enw
SELECT DISTINCT p.id_llwyth FROM llwyth l JOIN a_chliriad a ON l.rheolwr = a.gweithiwr JOIN gweithiwr w ON a.gweithiwr = w.id_gweithiwr WHERE w.enw = 'Phillip J. Fry'
SELECT DISTINCT p.llwyth FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN a_chliriad ac ON l.rheolwr = ac.gweithiwr JOIN gweithiwr gw ON ac.gweithiwr = gw.id_gweithiwr WHERE gw.enw = 'Phillip J Fry'
SELECT DISTINCT "dyddiad" FROM "llwyth"
SELECT DISTINCT "dyddiad" FROM "llwyth"
SELECT DISTINCT p.id_planed FROM llwyth l JOIN a_chliriad a ON l.rheolwr = a.gweithiwr JOIN planed p ON l.planed = p.id_planed WHERE p.enw = 'Mars'
SELECT DISTINCT a_chliriad.gweithiwr FROM a_chliriad JOIN llwyth ON a_chliriad.planed = llwyth.planed JOIN gweithiwr ON a_chliriad.gweithiwr = gweithiwr.id_gweithiwr WHERE gweithiwr.enw = 'Mars' LIMIT 1
SELECT DISTINCT p.id_llwyth FROM llwyth l JOIN a_chliriad a ON l.planed = a.planed AND a.lefel = 10 JOIN gweithiwr w ON l.rheolwr = w.id_gweithiwr JOIN planed pl ON l.planed = pl.id_planed WHERE pl.enw = 'Mars' AND w.enw = 'Turanga Leela'
SELECT DISTINCT p.id_planed FROM llwyth l JOIN a_chliriad a ON l.rheolwr = a.gweithiwr JOIN planed p ON l.planed = p.id_planed JOIN gweithiwr g ON a.gweithiwr = g.id_gweithiwr WHERE g.enw = 'Turanga Leela'
SELECT DISTINCT p.id_llwyth FROM llwyth l JOIN a_chliriad a ON l.rheolwr = a.gweithiwr JOIN planed p ON l.planed = p.id_planed WHERE p.enw IN ('Mars', 'Turanga Leela') OR EXISTS ( SELECT 1 FROM a_chliriad a2 JOIN gweithiwr g ON a2.gweithiwr = g.id_gweithiwr WHERE g.enw = 'Turanga Leela' AND a2.planed = l.planed )
SELECT DISTINCT p.anfonwr AS rhif_pecyn FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN a_chliriad ac ON l.rheolwr = ac.gweithiwr JOIN gweithiwr gw ON ac.gweithiwr = gw.id_gweithiwr WHERE gw.enw = 'Turanga Leela' AND l.dyddiad LIKE '%Mars%'
SELECT p.enw, SUM(pe.pwysau) AS cyfanswm_llwythi FROM planed p LEFT JOIN llwyth l ON p.id_planed = l.planed LEFT JOIN pecyn pe ON l.id_llwyth = pe.llwyth GROUP BY p.enw
SELECT p.enw, COUNT(l.id_llwyth) AS "brosiects" FROM planed p LEFT JOIN llwyth l ON p.id_planed = l.planed GROUP BY p.enw
SELECT p.enw FROM planed p JOIN a_chliriad ac ON p.id_planed = ac.planed JOIN llwyth l ON ac.planed = l.planed GROUP BY p.enw, p.id_planed HAVING COUNT(l.id_llwyth) = (SELECT MAX(COUNT(l2.id_llwyth)) FROM planed p2 JOIN llwyth l2 ON p2.id_planed = l2.planed)
SELECT p.enw FROM planed p JOIN llwyth l ON p.id_planed = l.planed JOIN a_chliriad ac ON p.id_planed = ac.planed GROUP BY p.id_planed, p.enw HAVING SUM(ac.lefel) = (SELECT MAX(SUM(ac.lefel)) FROM a_chliriad ac JOIN llwyth l ON ac.planed = l.planed)
SELECT g.enw, COUNT(p.id_llwyth) AS nifer_llwythi FROM gweithiwr g LEFT JOIN llwyth l ON g.id_gweithiwr = l.rheolwr GROUP BY g.id_gweithiwr, g.enw ORDER BY nifer_llwythi DESC
SELECT COUNT(DISTINCT ll.id_llwyth) AS nifer_llwythi, g.enw FROM gweithiwr g JOIN llwyth ll ON g.id_gweithiwr = ll.rheolwr GROUP BY g.id_gweithiwr, g.enw ORDER BY g.enw
SELECT SUM(pwysau) FROM pecyn WHERE llwyth IN (SELECT id_llwyth FROM llwyth WHERE rheolwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Mars'))
SELECT SUM(pwysau) FROM pecyn WHERE anfonwr IN (SELECT id_gweithiwr FROM gweithiwr WHERE swydd = 'Mars')
SELECT p.enw, SUM(p.pwysau) AS cyfanswm_pwysau FROM planed p LEFT JOIN pecyn p ON p.llwyth = p.llwyth GROUP BY p.enw
SELECT p.enw, SUM(p.pwysau) AS cyfanswm_pwysau FROM planed p JOIN a_chliriad ac ON p.id_planed = ac.planed JOIN llwyth l ON ac.planed = l.planed JOIN pecyn pe ON l.id_llwyth = pe.llwyth GROUP BY p.enw
SELECT p.enw FROM planed p JOIN llwyth l ON p.id_planed = l.planed JOIN pecyn pe ON l.id_llwyth = pe.llwyth WHERE SUM(pe.pwysau) > 30 GROUP BY p.id_planed, p.enw HAVING SUM(pe.pwysau) > 30
SELECT p.enw FROM planed p JOIN llwyth l ON p.id_planed = l.planed JOIN pecyn pe ON l.id_llwyth = pe.llwyth WHERE SUM(pe.pwysau) > 30 GROUP BY p.id_planed, p.enw HAVING COUNT(DISTINCT pe.llwyth) > 0
SELECT DISTINCT p.rhif_pecyn FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN planed pl ON l.planed = pl.id_planed JOIN a_chliriad ac ON pl.id_planed = ac.planed JOIN gweithiwr gw ON ac.gweithiwr = gw.id_gweithiwr WHERE l.dyddiad IN ('Omicron Persei 8') AND gw.enw = 'Zapp Brannigan' AND p.anfonwr = (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Zapp Brannigan')
SELECT COUNT("rhif_pecyn") AS rhif_pecynnau FROM "pecyn" WHERE "anfonwr" = (SELECT "id_gweithiwr" FROM "gweithiwr" WHERE "enw" = 'Zapp Brannigan') AND "llwyth" = (SELECT "id_llwyth" FROM "llwyth" WHERE "dyddiad" = '2023-12-25 00:00:00' AND "planed" = 8)
SELECT DISTINCT p.rhif_pecyn FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN planed pl ON l.planed = pl.id_planed WHERE pl.enw = 'Omicron Persei 8' OR p.anfonwr = ( SELECT c.rhif_cyfrif FROM cleient c WHERE c.enw = 'Zapp Brannigan' )
SELECT COUNT(*) AS rhif_pecynnau FROM pecyn WHERE llwyth IN ( SELECT id_llwyth FROM llwyth WHERE planed IN ( SELECT id_planed FROM planed WHERE enw = 'Omicron Persei 8' ) ) OR anfonwr IN ( SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Zapp Brannigan' )
SELECT "rhif_pecyn", "pwysau" FROM "pecyn" WHERE "pwysau" BETWEEN 10 AND 30
SELECT rhif_pecyn, pysau FROM pecyn WHERE llwyth IN ( SELECT id_llwyth FROM llwyth WHERE rheolwr IN (SELECT id_gweithiwr FROM gweithiwr) AND planed IN (SELECT id_planed FROM planed) AND DATEDIFF('day', '2000-01-01', dyddiad) BETWEEN 0 AND 30 ) AND rhif_pecyn BETWEEN 10 AND 30
SELECT g.enw FROM gweithiwr g LEFT JOIN a_chliriad a ON g.id_gweithiwr = a.gweithiwr WHERE a.gweithiwr IS NULL
SELECT g.enw FROM gweithiwr g LEFT JOIN a_chliriad a ON g.id_gweithiwr = a.gweithiwr WHERE a.gweithiwr IS NULL
SELECT g.enw FROM gweithiwr g JOIN a_chliriad a ON g.id_gweithiwr = a.gweithiwr WHERE a.planed IN ( SELECT p.id_planed FROM planed p WHERE p.enw = 'Omega III' )
SELECT g.enw FROM gweithiwr g JOIN a_chliriad a ON g.id_gweithiwr = a.gweithiwr JOIN planed p ON a.planed = p.id_planed WHERE p.enw = 'Omega III'
SELECT p.enw FROM planed p JOIN a_chliriad ac ON p.id_planed = ac.planed WHERE ac.gweithiwr = (SELECT id_gweithiwr FROM gweithiwr LIMIT 1)
SELECT p.enw FROM planed p JOIN a_chliriad ac ON p.id_planed = ac.planed JOIN gweithiwr gw ON ac.gweithiwr = gw.id_gweithiwr WHERE gw.id_gweithiwr IN ( SELECT anfonwr FROM pecyn GROUP BY anfonwr HAVING COUNT(DISTINCT llwyth) = 1 )
SELECT g.enw FROM gweithiwr g WHERE g.cyflog BETWEEN 5000 AND 10000
SELECT g.enw FROM gweithiwr g WHERE g.cyflog BETWEEN 5000 AND 10000
SELECT g.enw FROM gweithiwr g WHERE g.cyflog > ( SELECT AVG(cyflog) FROM gweithiwr ) AND g.cyflog > 5000
SELECT g.enw FROM gweithiwr g WHERE g.cyflog > (SELECT AVG(cyflog) FROM gweithiwr) OR g.cyflog > 5000
SELECT COUNT(DISTINCT g.id_gweithiwr) FROM gweithiwr g LEFT JOIN a_chliriad a ON g.id_gweithiwr = a.gweithiwr WHERE a.planed IS NULL AND g.id_gweithiwr NOT IN (SELECT DISTINCT a.gweithiwr FROM a_chliriad a)
SELECT COUNT(DISTINCT g.id_gweithiwr) AS nifer_gweithwyr FROM gweithiwr g LEFT JOIN a_chliriad a ON g.id_gweithiwr = a.gweithiwr WHERE a.gweithiwr IS NULL AND g.swydd LIKE '%Mars%'
SELECT COUNT(*) FROM gem
SELECT COUNT(*) FROM gem
SELECT g.teitl, g.datblygwyr FROM gem g JOIN (SELECT id_gem, MAX(unedau_a_werthwyd_mewn_miliynau) as max_uned FROM gem GROUP BY id_gem) ranked ON g.id_gem = ranked.id_gem WHERE g.unedau_a_werthwyd_mewn_miliynau = ranked.max_uned ORDER BY ranked.max_uned DESC
SELECT g.teitl, g.datblygwyr FROM gem g ORDER BY g.unedau_a_werthwyd_mewn_miliynau
SELECT AVG("unedau_a_werthwyd_mewn_miliynau") AS cyfartaledd_unedau FROM "gem" WHERE "masnachfraint" LIKE '%Nintendo%' AND "dyddiad_rhyddhau" IS NULL
SELECT AVG("unedau_a_werthwyd_mewn_miliynau") AS cyfartalog_unedau FROM "gem" WHERE "masnachfraint" LIKE '%Nintendo%'
SELECT "enw_platfform", "ardal_farchnad" FROM "platfform"
SELECT p.enw_platfform, p.ardal_farchnad FROM platfform p JOIN gem g ON p.id_platfform = g.id_platfform WHERE g.unedau_a_werthwyd_mewn_miliynau > 0
SELECT p.id_platfform, p.enw_platfform FROM platfform p WHERE p.safle_lawrlwytho = 1
SELECT id_platfform, enw_platfform FROM platfform WHERE safle_lawrlwytho = 1
SELECT MAX(safler_flwyddyn) AS gwerth_uchaf, MIN(safler_flwyddyn) AS gwerth_isaf FROM chwaraewr
SELECT MAX(safler_flwyddyn) AS uchaf, MIN(safler_flwyddyn) AS isaf FROM chwaraewr WHERE safle IN (SELECT safle FROM chwaraewr)
SELECT COUNT(DISTINCT c.id_chwaraewr) AS "Number_of_Players" FROM chwaraewr c WHERE c.safler_flwyddyn < 3
SELECT COUNT(DISTINCT c.id_chwaraewr) AS nifer_chwaraewyr FROM chwaraewr c WHERE c.safler_flwyddyn = 3 AND EXISTS (SELECT 1 FROM chwaraewr_gem cg WHERE cg.id_chwaraewr = c.id_chwaraewr AND cg.a_ywn_weithredol = 1)
SELECT c.enw_chwaraewr FROM chwaraewr c JOIN chwaraewr_gem cg ON c.id_chwaraewr = cg.id_chwaraewr JOIN gem g ON cg.id_gem = g.id_gem ORDER BY g.ardal_farchnad
SELECT DISTINCT c.enw_chwaraewr FROM chwaraewr c JOIN chwaraewr_gem cg ON c.id_chwaraewr = cg.id_chwaraewr JOIN gem g ON cg.id_gem = g.id_gem ORDER BY g.ardal_farchnad
SELECT c.enw_chwaraewr, c.coleg FROM chwaraewr c JOIN chwaraewr_gem cg ON c.id_chwaraewr = cg.id_chwaraewr JOIN gem g ON cg.id_gem = g.id_gem WHERE c.safler_flwyddyn = (SELECT MAX(safler_flwyddyn) FROM chwaraewr WHERE safle = (SELECT safle FROM chwaraewr WHERE id_chwaraewr = c.id_chwaraewr)) ORDER BY c.safle
SELECT c.enw_chwaraewr, c.coleg FROM chwaraewr c JOIN chwaraewr_gem cg ON c.id_chwaraewr = cg.id_chwaraewr JOIN gem g ON cg.id_gem = g.id_gem ORDER BY c.safler_flwyddyn
SELECT c.enw_chwaraewr, c.safle FROM chwaraewr_gem g JOIN gem g ON g.id_gem = g.id_gem JOIN chwaraewr c ON c.id_chwaraewr = g.id_chwaraewr WHERE g.teitl = 'Byd Super Mario'
SELECT c.enw_chwaraewr, c.safle FROM chwaraewr_gem g JOIN gem g ON g.id_gem = g.id_gem JOIN platfform p ON p.id_platfform = g.id_platfform JOIN chwaraewr c ON c.id_chwaraewr = g.id_chwaraewr WHERE gteitl = 'Byd Super Mario'
SELECT DISTINCT g.datblygwyr FROM gem g JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.coleg = 'Auburn'
SELECT DISTINCT g.datblygwyr FROM gem g JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.coleg = 'Auburn'
SELECT SUM("unedau_a_werthwyd_mewn_miliynau") AS cyfartalog_unedau FROM "gem" WHERE "id_platfform" IN ( SELECT "id_platfform" FROM "chwaraewr" WHERE "safle" = 'Gard' GROUP BY "id_platfform" HAVING COUNT(DISTINCT "id_chwaraewr") > 0 )
SELECT AVG("unedau_a_werthwyd_mewn_miliynau") AS cyfartalog_unedau FROM "gem" WHERE EXISTS ( SELECT 1 FROM "chwaraewr_gem" cg JOIN "chwaraewr" ch ON cg."id_chwaraewr" = ch."id_chwaraewr" WHERE ch."safle" = 'Gard' AND cg."id_gem" = "gem"."id_gem" )
SELECT g.teitl, p.enw_platfform FROM gem g JOIN platfform p ON g.id_platfform = p.id_platfform
SELECT g.teitl, p.enw_platfform FROM gem g JOIN platfform p ON g.id_platfform = p.id_platfform
SELECT g.teitl FROM gem g JOIN platfform p ON g.id_platfform = p.id_platfform WHERE p.ardal_farchnad IN ('Asia', 'UDA') ORDER BY g.teitl
SELECT g.teitl FROM gem g JOIN platfform p ON g.id_platfform = p.id_platfform WHERE p.ardal_farchnad IN ('Asia', 'UDA') ORDER BY g.teitl
SELECT g.masnachfraint, COUNT(g.id_gem) AS nifer_gemau FROM gem g GROUP BY g.masnachfraint
SELECT COUNT(*) AS num_gems_per_copyright, masnachfraint FROM gem GROUP BY masnachfraint ORDER BY num_gems_per_copyright DESC
SELECT g.masnachfraint FROM gem g JOIN ( SELECT id_gem, COUNT(*) as gem_count FROM chwaraewr_gem GROUP BY id_gem ) c ON g.id_gem = c.id_gem WHERE c.gem_count = (SELECT MAX(gem_count) FROM ( SELECT COUNT(*) as gem_count FROM chwaraewr_gem GROUP BY id_gem )) ORDER BY g.masnachfraint
SELECT g.masnachfraint FROM gem g JOIN ( SELECT id_gem, COUNT(*) as gem_count FROM chwaraewr_gem GROUP BY id_gem ) c ON g.id_gem = c.id_gem WHERE c.gem_count = (SELECT MAX(gem_count) FROM ( SELECT COUNT(*) as gem_count FROM chwaraewr_gem GROUP BY id_gem ))
SELECT DISTINCT g.masnachfraint FROM gem g JOIN (SELECT id_gem FROM gem GROUP BY id_gem HAVING COUNT(*) >= 2) g2 ON g.id_gem = g2.id_gem
SELECT DISTINCT g.masnachfraint FROM gem g JOIN ( SELECT id_gem FROM gem GROUP BY id_gem HAVING COUNT(*) > 1 ) g2 ON g.id_gem = g2.id_gem
SELECT c.enw_chwaraewr FROM chwaraewr c LEFT JOIN chwaraewr_gem cg ON c.id_chwaraewr = cg.id_chwaraewr WHERE cg.id_chwaraewr IS NULL
SELECT DISTINCT c.enw_chwaraewr FROM chwaraewr c LEFT JOIN chwaraewr_gem cg ON c.id_chwaraewr = cg.id_chwaraewr WHERE cg.id_chwaraewr IS NULL
SELECT g.teitl FROM gem g JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.coleg IN ('Oklahoma', 'Auburn')
SELECT g.teitl FROM gem g JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem JOIN chwaraewr c ON c.id_chwaraewr = cg.id_chwaraewr WHERE c.coleg IN ('Oklahoma', 'Auburn') GROUP BY g.id_gem, g.teitl
SELECT DISTINCT masnachfraint FROM gem
SELECT DISTINCT masnachfraint FROM gem
SELECT g.teitl FROM gem g LEFT JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem LEFT JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.safle = 'Gard' AND cg.a_ywn_weithredol IS NULL
SELECT g.teitl FROM gem g LEFT JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem LEFT JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr LEFT JOIN (SELECT id_chwaraewr FROM chwaraewr WHERE safle = 'Gard') cg_gard ON cg_gard.id_chwaraewr = c.id_chwaraewr WHERE cg.id_chwaraewr IS NULL
SELECT g.enw FROM gwasg g ORDER BY g.elw_blynyddol_biliwn DESC
SELECT g.enw FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg WHERE l.id_gwasg IN ( SELECT id_gwasg FROM llyfr GROUP BY id_gwasg ORDER BY l.id_gwasg HAVING SUM(l.elw_blynyddol_biliwn) > 0 ) ORDER BY SUM(l.elw_blynyddol_biliwn) DESC
SELECT g.enw FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg WHERE l.elw_blynyddol_biliwn > 15 OR l.elw_misol_biliwn > 1 GROUP BY g.id_gwasg, g.enw HAVING SUM(CASE WHEN l.elw_blynyddol_biliwn > 15 THEN 1 ELSE 0 END) > 0 OR SUM(CASE WHEN l.elw_misol_biliwn > 1 THEN 1 ELSE 0 END) > 0
SELECT g.enw FROM gwasg g WHERE g.elw_blynyddol_biliwn > 15000000 OR g.elw_misol_biliwn > 1000000
SELECT MAX("elw_blynyddol_biliwn") AS "elw_uchaf_blwyddyn", AVG("elw_blynyddol_biliwn") AS "elw_cyfartalog_blwyddyn" FROM "gwasg"
SELECT gwasg.id_gwasg, AVG(gwasg.elw_blynyddol_biliwn) AS elw_blynyddol_cyfartalog, MAX(gwasg.elw_blynyddol_biliwn) AS elw_blynyddol_uchaf FROM gwasg GROUP BY gwasg.id_gwasg
SELECT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur WHERE l.id_gwasg IN ( SELECT id_gwasg FROM llyfr WHERE elw_misol_biliwn = (SELECT MAX(elw_misol_biliwn) FROM gwasg) )
SELECT g.enw FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg WHERE g.elw_misol_biliwn = (SELECT MAX(elw_misol_biliwn) FROM gwasg)
SELECT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur WHERE l.id_gwasg IN ( SELECT id_gwasg FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1 ) UNION SELECT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur WHERE l.id_gwasg IN ( SELECT id_gwasg FROM gwasg ORDER BY elw_misol_biliwn ASC LIMIT 1 )
SELECT g.enw FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg WHERE l.id_gwasg IN ( SELECT id_gwasg FROM llyfr ORDER BY elw_misol_biliwn DESC LIMIT 1 ) OR l.id_gwasg IN ( SELECT id_gwasg FROM llyfr ORDER BY elw_misol_biliwn ASC LIMIT 1 )
SELECT COUNT(DISTINCT awdur.id_awdur), awdur.oedran FROM awdur WHERE awdur.oedran < 30
SELECT COUNT(DISTINCT awdur.id_awdur) FROM awdur WHERE awdur.oedran < 30
SELECT AVG(awdur.oedran) AS cyfartalog_oedran FROM awdur
SELECT a.rhyw, AVG(a.oedran) AS cyfartalog_oedran FROM awdur a GROUP BY a.rhyw, a.oedran ORDER BY a.rhyw
SELECT COUNT(DISTINCT a.id_awdur) AS nifer_awduron FROM awdur a WHERE a.oedran > 30
SELECT a.enw, a.oedran FROM awdur a WHERE a.oedran > 30
SELECT teitl, dyddiad_rhyddhau FROM llyfr ORDER BY CAST(dyddiad_rhyddhau AS INTEGER) DESC
SELECT teitl FROM llyfr ORDER BY dyddiad_rhyddhau
SELECT COUNT(*) AS nifer_llyfrau, cyfres_lyfrau FROM llyfr GROUP BY cyfres_lyfrau
SELECT l.cyfres_lyfrau, COUNT(l.id_llyfr) AS cyfrifon FROM llyfr l GROUP BY l.cyfres_lyfrau
SELECT l.teitl, l.dyddiad_rhyddhau FROM llyfr l JOIN gwasg g ON l.id_gwasg = g.id_gwasg ORDER BY l.swm_gwerthiant ASC LIMIT 5
SELECT l.teitl, l.dyddiad_rhyddhau FROM llyfr l JOIN awdur a ON l.id_awdur = a.id_awdur ORDER BY l.swm_gwerthiant ASC LIMIT 5
SELECT l.teitl, l.cyfres_lyfrau FROM llyfr l WHERE l.swm_gwerthiant LIKE '%1000%' AND l.swm_gwerthiant LIKE '%500%'
SELECT l.teitl, l.cyfres_lyfrau, l.swm_gwerthiant FROM llyfr l WHERE l.swm_gwerthiant IN ( SELECT swm_gwerthiant FROM llyfr WHERE swm_gwerthiant > 1000 UNION SELECT swm_gwerthiant FROM llyfr WHERE swm_gwerthiant < 500 )
SELECT a.enw FROM awdur a WHERE EXISTS ( SELECT 1 FROM llyfr l WHERE l.id_awdur = a.id_awdur AND l.cyfres_lyfrau IN ('MM', 'LT') )
SELECT awdur.enw FROM awdur JOIN llyfr ON awdur.id_awdur = llyfr.id_awdur WHERE llyfr.cyfres_lyfrau IN ('MM', 'LT')
SELECT a.enw, a.oedran FROM awdur a WHERE NOT EXISTS ( SELECT 1 FROM llyfr l WHERE l.id_awdur = a.id_awdur )
SELECT awdur.enw FROM awdur WHERE NOT EXISTS ( SELECT 1 FROM llyfr WHERE llyfr.id_awdur = awdur.id_awdur )
SELECT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur GROUP BY a.id_awdur, a.enw HAVING COUNT(l.id_llyfr) > 1
SELECT DISTINCT awdur.enw FROM awdur JOIN llyfr ON awdur.id_awdur = llyfr.id_awdur WHERE awdur.id_awdur IN ( SELECT id_awdur FROM llyfr GROUP BY id_awdur HAVING COUNT(*) > 1 )
SELECT l.teitl, a.enw AS "enw_awdur", g.enw AS "enw_cyhoeddwr" FROM llyfr l JOIN awdur a ON l.id_awdur = a.id_awdur JOIN gwasg g ON l.id_gwasg = g.id_gwasg ORDER BY l.swm_gwerthiant ASC LIMIT 3
SELECT l.teitl, a.enw AS awdur, g.enw AS gwasg FROM llyfr l JOIN awdur a ON l.id_awdur = a.id_awdur JOIN gwasg g ON l.id_gwasg = g.id_gwasg ORDER BY l.swm_gwerthiant ASC LIMIT 3
SELECT g.enw, SUM(l.swm_gwerthiant) AS cyfanswm_swm_gwerthiant FROM gwasg g LEFT JOIN llyfr l ON g.id_gwasg = l.id_gwasg GROUP BY g.id_gwasg, g.enw ORDER BY g.enw
SELECT g.enw, SUM(l.swm_gwerthiant) AS swm_cyfanswm FROM gwasg g LEFT JOIN llyfr l ON g.id_gwasg = l.id_gwasg GROUP BY g.id_gwasg, g.enw ORDER BY g.enw
SELECT g.enw, COUNT(l.id_llyfr) AS nifer_llyfrau FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg WHERE l.swm_gwerthiant LIKE '%1000%' GROUP BY g.id_gwasg, g.enw HAVING COUNT(l.id_llyfr) > 1000
SELECT g.enw AS gwasg_name, COUNT(l.id_llyfr) AS llyfrau_count FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg WHERE l.swm_gwerthiant > '1000' GROUP BY g.id_gwasg, g.enw
SELECT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur WHERE l.swm_gwerthiant = 'gwerthu orau'
SELECT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur WHERE l.swm_gwerthiant = 'orau'
SELECT a.enw, a.rhyw, COUNT(l.id_llyfr) AS nifer_lyfrau FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur GROUP BY a.id_awdur, a.enw, a.rhyw HAVING COUNT(l.id_llyfr) = ( SELECT MAX(nifer_lyfrau) FROM ( SELECT COUNT(*) AS nifer_lyfrau FROM llyfr GROUP BY id_awdur ) )
SELECT a.enw, a.rhyw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur GROUP BY a.id_awdur, a.enw, a.rhyw HAVING COUNT(l.id_llyfr) = (SELECT MAX(COUNT(l2.id_llyfr)) FROM llyfr l2)
SELECT a.enw FROM awdur a LEFT JOIN llyfr l ON a.id_awdur = l.id_awdur AND l.id_gwasg = (SELECT id_gwasg FROM gwasg WHERE enw = 'Accor') WHERE l.id_llyfr IS NULL
SELECT awdur.enw FROM awdur JOIN llyfr ON awdur.id_awdur = llyfr.id_awdur WHERE llyfr.id_gwasg IN ( SELECT id_gwasg FROM gwasg WHERE enw = 'Accor' )
SELECT g.enw, g.elw_blynyddol_biliwn FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg GROUP BY g.id_gwasg, g.enw HAVING COUNT(l.id_llyfr) > 2
SELECT g.enw, l.swm_blynyddol_biliwn FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg WHERE l.cyfres_lyfrau LIKE '%2%' GROUP BY g.id_gwasg, g.enw HAVING COUNT(l.id_llyfr) > 2 ORDER BY g.elw_blynyddol_biliwn DESC
SELECT awduron.enw_awdur FROM awduron JOIN staff_mewn_prosesau ON staff_mewn_prosesau.id_dogfen = staff_mewn_prosesau.id_dogfen WHERE staff_mewn_prosesau.id_staff IS NOT NULL
SELECT enw_awdur FROM awduron
SELECT awduron.enw_awdur, awduron.manylion_eraill FROM awduron
SELECT manylion_eraill FROM awduron WHERE enw_awdur = 'Addison Denesik'
SELECT COUNT(*) AS nifer_dogfennau FROM dogfennau
SELECT enw_awdur FROM dogfennau WHERE id_dogfen = 4
SELECT awduron.enw_awdur FROM dogfennau JOIN awduron ON dogfennau.enw_awdur = awduron.enw_awdur WHERE dogfennau.enw_dogfen = 'Teithio i Frasil'
SELECT enw_dogfen, disgrifiad_dogfen FROM dogfennau WHERE enw_awdur = 'Era Kerluke'
SELECT enw_dogfen, disgrifiad_dogfen FROM dogfennau
SELECT id_dogfen, enw_dogfen FROM dogfennau WHERE enw_awdur = 'Bianka Cummings'
SELECT awduron.enw_awdur, awduron.manylion_eraill FROM dogfennau JOIN awduron ON dogfennau.enw_awdur = awduron.enw_awdur WHERE dogfennau.enw_dogfen = 'Teithio i Tsieina'
SELECT awduron.enw_awdur, COUNT(dogfennau.id_dogfen) AS nifer_dogfennau FROM awduron LEFT JOIN dogfennau ON awduron.enw_awdur = dogfennau.enw_awdur GROUP BY awduron.enw_awdur
SELECT awduron.enw_awdur FROM awduron JOIN dogfennau ON awduron.enw_awdur = dogfennau.enw_awdur GROUP BY awduron.enw_awdur HAVING COUNT(dogfennau.id_dogfen) = ( SELECT MAX(count) FROM ( SELECT COUNT(id_dogfen) AS count FROM dogfennau GROUP BY dogfennau.enw_awdur ) )
SELECT awduron.enw_awdur FROM awduron JOIN dogfennau ON awduron.enw_awdur = dogfennau.enw_awdur GROUP BY awduron.enw_awdur HAVING COUNT(dogfennau.id_dogfen) >= 2
SELECT DISTINCT p.enw_proses FROM prosesau_busnes p WHERE p.id_proses IN ( SELECT id_proses FROM staff_mewn_prosesau WHERE dyddiad_o IS NOT NULL )
SELECT id_proses_nesaf, enw_proses, disgrifiad_proses FROM prosesau_busnes WHERE id_proses = 9
SELECT enw_proses FROM prosesau_busnes WHERE id_proses_nesaf = ( SELECT id_proses FROM prosesau_busnes WHERE id_proses = 9 LIMIT 1 )
SELECT COUNT(*) AS nifer_canlyniadau FROM canlyniadau_proses
SELECT cod_canlyniad_proses, disgrifiad_canlyniad_proses FROM canlyniadau_proses
SELECT disgrifiad_canlyniad_proses FROM canlyniadau_proses WHERE cod_canlyniad_proses = 'gweithio'
SELECT COUNT(DISTINCT "cod_statws_proses") AS nifer_statwsau_proses FROM "statws_proses"
SELECT cod_statws_proses, disgrifiad_statws_proses FROM statws_proses
SELECT disgrifiad_statws_proses FROM statws_proses WHERE cod_statws_proses = 'ct'
SELECT s.id_staff, s.manylion_staff FROM staff s JOIN staff_mewn_prosesau sm ON s.id_staff = sm.id_staff WHERE sm.dyddiad_o IS NOT NULL
SELECT id_staff, manylion_staff FROM staff
SELECT s.manylion_staff, rs.disgrifiad_rol_staff, p.enw_proses, pd.disgrifiad_proses, pd.cod_statws_proses, sp.dyddiad_o, sp.dyddiad_tan FROM staff s JOIN staff_mewn_prosesau sm ON s.id_staff = sm.id_staff JOIN procesau_dogfennau pd ON sm.id_dogfen = pd.id_dogfen JOIN procesau_busnes p ON sm.id_proses = p.id_proses JOIN rolau_staff_cyfeirio rs ON sm.cod_rol_staff = rs.cod_rol_staff JOIN statws_proses sp ON pd.cod_statws_proses = sp.cod_statws_proses WHERE s.id_staff = 100
SELECT COUNT(DISTINCT cod_rol_staff) AS nifer_rolau_staff FROM rolau_staff_cyfeirio
SELECT cod_rol_staff, disgrifiad_rol_staff FROM rolau_staff_cyfeirio
SELECT disgrifiad_rol_staff FROM rolau_staff_cyfeirio WHERE cod_rol_staff = 'HR'
SELECT COUNT(DISTINCT id_dogfen) AS num_dogfennau FROM procesau_dogfennau
SELECT DISTINCT id_proses FROM procesau_dogfennau
SELECT id_dogfen FROM dogfennau WHERE id_proses IS NULL
SELECT id_proses FROM prosesau_busnes WHERE id_proses_nesaf IS NULL
SELECT d.disgrifiad_dogfen, ppr.cod_canlyniad_proses, ppr.cod_statws_proses, cpr.disgrifiad_canlyniad_proses, spr.disgrifiad_statws_proses FROM dogfennau d JOIN procesau_dogfennau ppr ON d.id_dogfen = ppr.id_dogfen JOIN canlyniadau_proses cpr ON ppr.cod_canlyniad_proses = cpr.cod_canlyniad_proses JOIN statws_proses spr ON ppr.cod_statws_proses = spr.cod_statws_proses WHERE d.id_dogfen = 0
SELECT enw_proses FROM procesau_busnes WHERE EXISTS ( SELECT 1 FROM procesau_dogfennau pd JOIN dogfennau d ON pd.id_dogfen = d.id_dogfen WHERE d.enw_dogfen = 'Teithio i Frasil' )
SELECT p.id_proses, COUNT(d.id_dogfen) AS nifer_dogfennau FROM prosesau_busnes p LEFT JOIN prosesau_dogfennau pd ON p.id_proses = pd.id_proses GROUP BY p.id_proses
SELECT s.id_staff, rs.cod_rol_staff, s.manylion_staff FROM staff_mewn_prosesau sm JOIN staff s ON sm.id_staff = s.id_staff JOIN rolau_staff_cyfeirio rs ON sm.cod_rol_staff = rs.cod_rol_staff WHERE sm.id_dogfen = 0 AND sm.id_proses = 9
SELECT s.id_staff, COUNT(pd.id_dogfen) AS nifer_proses FROM staff s LEFT JOIN staff_mewn_prosesau sm ON s.id_staff = sm.id_staff LEFT JOIN procesau_dogfennau pd ON sm.id_dogfen = pd.id_dogfen GROUP BY s.id_staff
SELECT r.disgrifiad_rol_staff, COUNT(p.id_proses) AS nifer_prosesau FROM rolau_staff_cyfeirio r LEFT JOIN staff_mewn_prosesau sm ON r.cod_rol_staff = sm.cod_rol_staff LEFT JOIN procesau_dogfennau pd ON sm.id_dogfen = pd.id_dogfen GROUP BY r.cod_rol_staff, r.disgrifiad_rol_staff ORDER BY r.disgrifiad_rol_staff
SELECT r.disgrifiad_rol_staff FROM rolau_staff_cyfeirio r JOIN staff_mewn_prosesau sm ON r.cod_rol_staff = sm.cod_rol_staff WHERE sm.id_staff = 3
SELECT COUNT(*) FROM asiantaethau
SELECT COUNT(*) FROM asiantaethau
SELECT id_asiantaeth, manylion_asiantaeth FROM asiantaethau
SELECT id_asiantaeth, manylion_asiantaeth FROM asiantaethau
SELECT COUNT(*) FROM cleientiaid
SELECT COUNT(*) FROM cleientiaid
SELECT id_cleient, manylion_cleient FROM cleientiaid
SELECT id_cleient, manylion_cleient FROM cleientiaid
SELECT a.id_asiantaeth, COUNT(c.id_cleient) AS nifer_cleientiaid FROM asiantaethau a LEFT JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth GROUP BY a.id_asiantaeth
SELECT a.id_asiantaeth, COUNT(c.id_cleient) AS cleientiaid FROM asiantaethau a LEFT JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth GROUP BY a.id_asiantaeth
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth GROUP BY a.id_asiantaeth, a.manylion_asiantaeth HAVING COUNT(c.id_cleient) = (SELECT MAX(COUNT(id_cleient)) FROM cleientiaid)
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth GROUP BY a.id_asiantaeth, a.manylion_asiantaeth HAVING COUNT(c.id_cleient) = (SELECT MAX(COUNT(id_cleient)) FROM cleientiaid)
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth GROUP BY a.id_asiantaeth, a.manylion_asiantaeth HAVING COUNT(c.id_cleient) >= 2
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth GROUP BY a.id_asiantaeth HAVING COUNT(c.id_cleient) >= 2
SELECT a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth WHERE EXISTS (SELECT 1 FROM cleientiaid c2 WHERE c2.id_asiantaeth = a.id_asiantaeth AND c2.manylion_cleient LIKE '%Mac%')
SELECT a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth WHERE c.manylion_cleient LIKE '%Mac%'
SELECT c.id_cleient, c.manylion_cleient, a.manylion_asiantaeth FROM cleientiaid c JOIN asiantaethau a ON c.id_asiantaeth = a.id_asiantaeth
SELECT c.manylion_cleient, a.manylion_asiantaeth FROM cleientiaid c JOIN asiantaethau a ON c.id_asiantaeth = a.id_asiantaeth
SELECT cod_sic, COUNT(*) AS nifer_cleientiaid FROM cleientiaid GROUP BY cod_sic
SELECT COUNT(DISTINCT c.id_cleient), c.cod_sic FROM cleientiaid c GROUP BY c.cod_sic
SELECT c.id_cleient, c.manylion_cleient FROM cleientiaid c WHERE c.cod_sic = 'Gwael'
SELECT c.id_cleient, c.manylion_cleient FROM cleientiaid c WHERE c.cod_sic = 'Gwael'
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a LEFT JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth WHERE c.id_cleient IS NULL
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth WHERE c.id_cleient IS NOT NULL
SELECT a.id_asiantaeth FROM asiantaethau a LEFT JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth WHERE c.id_cleient IS NULL
SELECT a.id_asiantaeth FROM asiantaethau a LEFT JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth WHERE c.id_cleient IS NULL
SELECT COUNT(*) FROM anfonebau
SELECT COUNT(*) FROM anfonebau
SELECT a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb FROM anfonebau a JOIN cleientiaid c ON a.id_cleient = c.id_cleient
SELECT a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb FROM anfonebau a
SELECT c.id_cleient, COUNT(a.id_anfoneb) AS nifer_anfonebau FROM cleientiaid c LEFT JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient
SELECT COUNT("id_anfoneb") AS "Number_of_Calls" FROM "anfonebau" GROUP BY "id_cleient"
SELECT c.id_cleient, c.manylion_cleient FROM cleientiaid c JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient, c.manylion_cleient HAVING COUNT(a.id_cleient) = ( SELECT MAX(COUNT(*) FROM cleientiaid c2 JOIN anfonebau a2 ON c2.id_cleient = a2.id_cleient GROUP BY c2.id_cleient ) ORDER BY COUNT(a.id_cleient) DESC
SELECT c.id_cleient, c.manylion_cleient FROM cleientiaid c JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient, c.manylion_cleient HAVING COUNT(a.id_anfoneb) = (SELECT MAX(COUNT(*) AS max_anfonebau) FROM cleientiaid c2 JOIN anfonebau a2 ON c2.id_cleient = a2.id_cleient)
SELECT DISTINCT c.id_cleient FROM cleientiaid c JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient HAVING COUNT(a.id_cleient) >= 2
SELECT DISTINCT c.id_cleient FROM cleientiaid c JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient HAVING COUNT(a.id_cleient) >= 2
SELECT a.statws_anfoneb, COUNT(a.id_anfoneb) AS nifer_anfonebau FROM anfonebau a GROUP BY a.statws_anfoneb ORDER BY a.statws_anfoneb
SELECT COUNT(DISTINCT a.id_anfoneb) AS "Number of Callbacks" FROM anfonebau a GROUP BY a.statws_anfoneb
SELECT "statws_anfoneb", COUNT(*) AS nifer_anfonebau FROM "anfonebau" GROUP BY "statws_anfoneb" ORDER BY nifer_anfonebau DESC LIMIT 1
SELECT a.statws_anfoneb FROM anfonebau a JOIN ( SELECT id_anfoneb, COUNT(*) as count FROM anfonebau GROUP BY id_anfoneb ORDER BY count DESC LIMIT 1 ) b ON a.id_anfoneb = b.id_anfoneb
SELECT a.id_asiantaeth, a.manylion_asiantaeth, c.id_cleient, c.manylion_cleient, ab.statws_anfoneb, ab.manylion_anfoneb FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth JOIN anfonebau ab ON c.id_cleient = ab.id_cleient ORDER BY a.id_asiantaeth, ab.statws_anfoneb
SELECT a.manylion_asiantaeth, c.manylion_cleient, c.id_cleient, c.cod_sic, c.id_asiantaeth, c.id_cleient, c.manylion_cleient, an.statws_anfoneb, an.manylion_anfoneb FROM cleientiaid c JOIN anfonebau an ON c.id_cleient = an.id_cleient JOIN asiantaethau a ON c.id_asiantaeth = a.id_asiantaeth WHERE an.statws_anfoneb IS NOT NULL ORDER BY c.id_cleient
SELECT "math_cyfarfod", COUNT(DISTINCT "id_cyfarfod") AS "cyfres_cyfarfodydd" FROM "cyfarfodydd" GROUP BY "math_cyfarfod"
SELECT DISTINCT "math_cyfarfod", "manylion_eraill" FROM "cyfarfodydd"
SELECT "canlyniad_cyfarfod", "pwrpas_cyfarfod" FROM "cyfarfodydd"
SELECT "canlyniad_cyfarfod", "pwrpas_cyfarfod" FROM "cyfarfodydd"
SELECT t.id_taliad, t.manylion_taliad FROM taliadau t JOIN anfonebau a ON t.id_anfoneb = a.id_anfoneb WHERE a.statws_anfoneb = 'Gweithio'
SELECT t.id_taliad, t.manylion_taliad FROM taliadau t JOIN anfonebau a ON t.id_anfoneb = a.id_anfoneb WHERE a.statws_anfoneb = 'Gweithio'
SELECT DISTINCT a.id_anfoneb, a.statws_anfoneb FROM anfonebau a LEFT JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb WHERE t.id_anfoneb IS NULL
SELECT a.id_anfoneb, a.statws_anfoneb FROM anfonebau a LEFT JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb WHERE t.id_anfoneb IS NULL
SELECT COUNT(*) FROM taliadau
SELECT COUNT(*) FROM taliadau
SELECT t.id_taliad, an.id_anfoneb, t.manylion_taliad FROM taliadau t JOIN anfonebau an ON t.id_anfoneb = an.id_anfoneb ORDER BY t.id_taliad
SELECT t.id_taliad, an.id_anfoneb, t.manylion_taliad FROM taliadau t JOIN anfonebau an ON t.id_anfoneb = an.id_anfoneb ORDER BY t.id_taliad
SELECT DISTINCT a.id_anfoneb, a.statws_anfoneb FROM anfonebau a JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb
SELECT DISTINCT a.id_anfoneb, a.statws_anfoneb FROM anfonebau a JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb
SELECT a.id_anfoneb, COUNT(t.id_taliad) AS nifer_taliadau FROM anfonebau a LEFT JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb GROUP BY a.id_anfoneb
SELECT COUNT(t.id_taliad) AS "Number of Taliaedau per Anfoneb" FROM taliadau t JOIN anfonebau a ON t.id_anfoneb = a.id_anfoneb GROUP BY a.id_anfoneb
SELECT a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb FROM anfonebau a JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb GROUP BY a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb HAVING COUNT(t.id_anfoneb) = (SELECT MAX(COUNT(t2.id_anfoneb)) FROM taliadau t2)
SELECT a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb FROM anfonebau a JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb GROUP BY a.id_anfoneb HAVING COUNT(t.id_anfoneb) = (SELECT MAX(COUNT(*) AS max_taliad) FROM taliadau) ORDER BY a.id_anfoneb
SELECT COUNT(*) AS staff_count FROM staff
SELECT COUNT(DISTINCT s.id_staff) FROM staff s
SELECT a.id_asiantaeth, COUNT(s.id_staff) AS nifer_staff FROM asiantaethau a LEFT JOIN staff s ON a.id_asiantaeth = s.id_asiantaeth GROUP BY a.id_asiantaeth
SELECT a.id_asiantaeth, COUNT(s.id_staff) AS nifer_staff FROM asiantaethau a LEFT JOIN staff s ON a.id_asiantaeth = s.id_asiantaeth GROUP BY a.id_asiantaeth
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN staff s ON a.id_asiantaeth = s.id_asiantaeth GROUP BY a.id_asiantaeth, a.manylion_asiantaeth HAVING COUNT(s.id_staff) = (SELECT MAX(COUNT(s2.id_staff)) FROM asiantaethau a2 JOIN staff s2 ON a2.id_asiantaeth = s2.id_asiantaeth) ORDER BY COUNT(s.id_staff) DESC LIMIT 1
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN staff s ON a.id_asiantaeth = s.id_asiantaeth GROUP BY a.id_asiantaeth, a.manylion_asiantaeth HAVING COUNT(s.id_staff) = (SELECT MAX(COUNT(s2.id_staff)) FROM asiantaethau a2 JOIN staff s2 ON a2.id_asiantaeth = s2.id_asiantaeth)
SELECT cyfarfodydd.canlyniad_cyfarfod, COUNT(cyfarfodydd.id_cyfarfod) AS nifer_cyfarfodydd FROM cyfarfodydd GROUP BY cyfarfodydd.canlyniad_cyfarfod ORDER BY nifer_cyfarfodydd DESC
SELECT c.canlyniad_cyfarfod, COUNT(c.id_cyfarfod) AS cyfarfodydd FROM cyfarfodydd c GROUP BY c.canlyniad_cyfarfod ORDER BY c.canlyniad_cyfarfod
SELECT c.id_cleient, COUNT(cy.id_cyfarfod) AS nifer_cyfarfodydd FROM cleientiaid c LEFT JOIN cyfarfodydd cy ON c.id_cleient = cy.id_cleient GROUP BY c.id_cleient
SELECT COUNT("id_cyfarfod") AS cyfarfodydd_per_cleient, "id_cleient" FROM "cyfarfodydd" GROUP BY "id_cleient"
SELECT c.cod_sic, COUNT(c.id_cleient) AS nifer_cyfarfodydd, GROUP_CONCAT(DISTINCT cyf.math_cyfarfod) AS mathau_cyfarfodydd FROM cleientiaid c LEFT JOIN cyfarfodydd cyf ON c.id_cleient = cyf.id_cleient GROUP BY c.cod_sic ORDER BY nifer_cyfarfodydd DESC
SELECT math_cyfarfod, COUNT(*) AS cyfartedd FROM cyfarfodydd GROUP BY math_cyfarfod ORDER BY math_cyfarfod
SELECT c.id_cyfarfod, c.canlyniad_cyfarfod, c.math_cyfarfod, cl.manylion_cleient FROM cyfarfodydd c JOIN cleientiaid cl ON c.id_cleient = cl.id_cleient
SELECT c.id_cyfarfod, c.canlyniad_cyfarfod, c.math_cyfarfod, ccleient.manylion_cleient FROM cyfarfodydd c JOIN cleientiaid ccleient ON c.id_cleient = ccleient.id_cleient
SELECT c.id_cyfarfod, (SELECT COUNT(*) FROM staff_mewn_cyfarfodydd WHERE id_cyfarfod = c.id_cyfarfod) AS nifer_staff FROM cyfarfodydd c
SELECT COUNT(DISTINCT s.id_staff) AS nifer_staff FROM staff_mewn_cyfarfodydd smc JOIN cyfarfodydd c ON smc.id_cyfarfod = c.id_cyfarfod GROUP BY c.id_cyfarfod
SELECT s.id_staff FROM staff_mewn_cyfarfodydd smc JOIN staff s ON smc.id_staff = s.id_staff JOIN cyfarfodydd c ON smc.id_cyfarfod = c.id_cyfarfod WHERE c.id_cleient IN ( SELECT id_cleient FROM cyfarfodydd WHERE id_cleient IN ( SELECT id_cleient FROM staff_mewn_cyfarfodydd smc JOIN staff s ON smc.id_staff = s.id_staff GROUP BY c.id_cleient HAVING COUNT(DISTINCT smc.id_cyfarfod) > 1 ) ) AND s.id_staff NOT IN ( SELECT s2.id_staff FROM staff s2 JOIN staff_mewn_cyfarfodydd smc2 ON s2.id_staff = smc2.id_staff JOIN cyfarfodydd c2 ON smc2.id_cyfarfod = c2.id_cyfarfod GROUP BY s2.id_staff HAVING COUNT(DISTINCT c2.id
SELECT s.id_staff FROM staff_mewn_cyfarfodydd smc JOIN staff s ON smc.id_staff = s.id_staff JOIN cyfarfodydd c ON smc.id_cyfarfod = c.id_cyfarfod GROUP BY s.id_staff HAVING COUNT(DISTINCT c.id_cleient) > 1 ORDER BY COUNT(DISTINCT c.id_cyfarfod) ASC LIMIT 1
SELECT COUNT(DISTINCT s.id_staff) AS staff_count FROM staff_mewn_cyfarfodydd smc JOIN staff s ON smc.id_staff = s.id_staff
SELECT COUNT(DISTINCT s.id_staff) AS nifer_staff FROM staff_mewn_cyfarfodydd smc JOIN staff s ON smc.id_staff = s.id_staff
SELECT COUNT(DISTINCT s.id_staff) FROM staff s JOIN staff_mewn_cyfarfodydd sm ON s.id_staff = sm.id_staff
SELECT COUNT(DISTINCT s.id_staff) FROM staff s JOIN staff_mewn_cyfarfodydd sm ON s.id_staff = sm.id_staff
SELECT DISTINCT c.id_cleient, c.manylion_cleient FROM cleientiaid c LEFT JOIN cyfarfodydd f ON c.id_cleient = f.id_cleient LEFT JOIN anfonebau a ON c.id_cleient = a.id_cleient LEFT JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb
SELECT c.id_cleient, c.manylion_cleient FROM cleientiaid c LEFT JOIN anfonebau a ON c.id_cleient = a.id_cleient LEFT JOIN cyfarfodydd f ON c.id_cleient = f.id_cleient WHERE a.id_anfoneb IS NOT NULL OR f.id_cleient IS NOT NULL
SELECT s.id_staff, s.manylion_staff FROM staff s JOIN staff_mewn_cyfarfodydd smc ON s.id_staff = smc.id_staff JOIN cyfarfodydd c ON smc.id_cyfarfod = c.id_cyfarfod WHERE s.manylion_staff LIKE '%s%' GROUP BY s.id_staff, s.manylion_staff HAVING COUNT(DISTINCT c.id_cyfarfod) >= 1
SELECT s.id_staff, s.manylion_staff FROM staff s JOIN staff_mewn_cyfarfodydd smc ON s.id_staff = smc.id_staff JOIN cyfarfodydd c ON smc.id_cyfarfod = c.id_cyfarfod WHERE s.manylion_staff LIKE '%s%' GROUP BY s.id_staff, s.manylion_staff HAVING COUNT(DISTINCT smc.id_cyfarfod) >= 1
SELECT c.id_cleient, c.cod_sic, a.id_asiantaeth FROM cleientiaid c JOIN anfonebau aon ON c.id_cleient = aon.id_cleient WHERE EXISTS ( SELECT 1 FROM cyfarfodydd cf WHERE cf.id_cleient = c.id_cleient AND cf.dyddiad_ac_amser_dechrau IS NOT NULL )
SELECT c.id_cleient, c.cod_sic, a.id_asiantaeth FROM cleientiaid c JOIN cyfarfodydd f ON c.id_cleient = f.id_cleient JOIN staff_mewn_cyfarfodydd s ON f.id_cyfarfod = s.id_cyfarfod JOIN staff st ON s.id_staff = st.id_staff JOIN anfonebau a ON c.id_cleient = a.id_cleient WHERE f.id_cyfarfod IN ( SELECT id_cyfarfod FROM cyfarfodydd WHERE DISTINCT id_cleient IN ( SELECT id_cleient FROM cleientiaid WHERE id_asiantaeth IN ( SELECT id_asiantaeth FROM staff WHERE id_staff IN ( SELECT id_staff FROM staff_mewn_cyfarfodydd GROUP BY id_staff HAVING COUNT(DISTINCT id_cyfarfod) = 1 ) ) ) )
SELECT c.canlyniad_cyfarfod, c.math_cyfarfod, c.biladwy_ie_na, c.dyddiad_ac_amser_dechrau, c.dyddiad_ac_amser_gorffen, cl.manylion_cleient, s.manylion_staff FROM cyfarfodydd c JOIN cleientiaid cl ON c.id_cleient = cl.id_cleient LEFT JOIN staff s ON c.id_cyfarfod IN (SELECT id_cyfarfod FROM staff_mewn_cyfarfodydd WHERE id_staff = s.id_staff)
SELECT c.manylion_cleient, s.manylion_staff, cyf.dyddiad_ac_amser_dechrau, cyf.dyddiad_ac_amser_gorffen FROM cyfarfodydd cyf JOIN cleientiaid c ON cyf.id_cleient = c.id_cleient LEFT JOIN staff s ON cyf.id_cleient IN ( SELECT id_cleient FROM cleientiaid JOIN staff ON cleientiaid.id_asiantaeth = staff.id_asiantaeth WHERE staff.id_staff IN ( SELECT id_staff FROM staff_mewn_cyfarfodydd WHERE id_cyfarfod = cyf.id_cleient ) )
