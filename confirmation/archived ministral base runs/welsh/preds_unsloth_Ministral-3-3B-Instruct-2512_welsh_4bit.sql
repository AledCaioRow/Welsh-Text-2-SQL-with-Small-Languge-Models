SELECT COUNT(*) FROM clwb
SELECT COUNT(*) FROM clwb
SELECT enw FROM clwb ORDER BY id_clwb ASC
SELECT enw FROM clwb ORDER BY enw
SELECT c.enw AS "enw_clwb", c.rheolwr AS "rheolwr", c.capten AS "capten" FROM clwb c
SELECT "rheolwr", "capten" FROM "clwb"
SELECT clwb.enw FROM clwb WHERE clwb.gwneuthurwr != 'Nike'
SELECT "enw" FROM "clwb" WHERE "gwneuthurwr" != 'Nike'
SELECT enw FROM chwaraewr ORDER BY nifer_buddugoliaethau DESC
SELECT enw FROM chwaraewr ORDER BY nifer_buddugoliaethau DESC
SELECT enw FROM chwaraewr WHERE enillion = (SELECT MAX(enillion) FROM chwaraewr)
SELECT enw FROM chwaraewr WHERE enillion = (SELECT MAX(enillion) FROM chwaraewr)
SELECT DISTINCT c.gwlad FROM chwaraewr c JOIN clwb cl ON c.id_clwb = cl.id_clwb WHERE c.enillion > 1200000
SELECT DISTINCT c.gwlad FROM chwaraewr c JOIN clwb cl ON c.id_clwb = cl.id_clwb WHERE c.enillion > 1200000
SELECT c.gwlad FROM chwaraewr c JOIN ( SELECT id_chwaraewr, gwlad, enillion FROM chwaraewr WHERE nifer_buddugoliaethau > 2 GROUP BY id_chwaraewr, gwlad ORDER BY enillion DESC LIMIT 1 ) top ON c.id_chwaraewr = top.id_chwaraewr
SELECT c.gwlad FROM chwaraewr c JOIN ( SELECT id_chwaraewr, gwlad, MAX(nifer_buddugoliaeth) as max_buddugoliaeth FROM chwaraewr GROUP BY id_chwaraewr, gwlad HAVING MAX(nifer_buddugoliaeth) > 2 ) filtered ON c.id_chwaraewr = filtered.id_chwaraewr GROUP BY c.id_chwaraewr, c.gwlad ORDER BY MAX(c.nifer_buddugoliaeth) DESC LIMIT 1
SELECT c.enw AS enw_clwb, ch.enw AS enw_chwaraewr FROM clwb c JOIN chwaraewr ch ON c.id_clwb = ch.id_clwb
SELECT c.enw AS "clwb_enw", ch.enw AS "chwaraewr_enw" FROM clwb c JOIN chwaraewr ch ON c.id_clwb = ch.id_clwb
SELECT c.enw FROM clwb c JOIN chwaraewr w ON c.id_clwb = w.id_clwb WHERE w.nifer_buddugoliaethau > 2
SELECT DISTINCT c.enw FROM clwb c JOIN chwaraewr w ON c.id_clwb = w.id_clwb WHERE w.nifer_buddugoliaethau > 2
SELECT c.enw FROM chwaraewr c JOIN clwb cl ON c.id_clwb = cl.id_clwb WHERE cl.rheolwr = 'Sam Allardyce'
SELECT c.enw FROM chwaraewr c JOIN clwb cl ON c.id_clwb = cl.id_clwb WHERE cl.rheolwr = 'Sam Allardyce'
SELECT c.enw FROM clwb c JOIN chwaraewr w ON c.id_clwb = w.id_clwb GROUP BY c.id_clwb, c.enw HAVING AVG(w.enillion) > 0 ORDER BY AVG(w.enillion) DESC
SELECT c.enw AS enw_clwb FROM clwb c JOIN chwaraewr ch ON c.id_clwb = ch.id_clwb GROUP BY c.id_clwb, c.enw ORDER BY SUM(ch.enillion) DESC
SELECT c.gwneuthurwr, COUNT(c.id_clwb) AS nifer_clwb FROM chwaraewr c GROUP BY c.gwneuthurwr HAVING COUNT(c.id_clwb) > 1
SELECT COUNT(DISTINCT c.id_clwb) AS "nifer_clwb", c.gwneuthurwr FROM clwb c JOIN chwaraewr ch ON c.id_clwb = ch.id_clwb GROUP BY c.id_clwb, c.gwneuthurwr HAVING COUNT(DISTINCT ch.id_clwb) = 1
SELECT c.gwneuthurwr, COUNT(c.id_clwb) AS cyfanswm FROM clwb c JOIN chwaraewr ch ON c.id_clwb = ch.id_clwb GROUP BY c.gwneuthurwr ORDER BY cyfanswm DESC LIMIT 1
SELECT gwneuthurwr, COUNT(*) AS cyffredinol FROM chwaraewr GROUP BY gwneuthurwr ORDER BY cyffredinol DESC LIMIT 1
SELECT gwneuthurwr FROM chwaraewr WHERE id_clwb IN ( SELECT id_clwb FROM chwaraewr GROUP BY id_clwb HAVING COUNT(DISTINCT id_clwb) > 1 )
SELECT gwneuthurwr FROM clwb WHERE id_clwb IN ( SELECT DISTINCT id_clwb FROM chwaraewr GROUP BY id_clwb HAVING COUNT(DISTINCT gwneuthurwr) > 1 )
SELECT DISTINCT c.gwlad FROM chwaraewr c JOIN clwb cl ON c.id_clwb = cl.id_clwb WHERE c.id_chwaraewr IN ( SELECT id_chwaraewr FROM chwaraewr GROUP BY id_chwaraewr HAVING COUNT(*) > 1 )
SELECT DISTINCT gwlad FROM chwaraewr WHERE id_clwb IN ( SELECT id_clwb FROM chwaraewr GROUP BY id_clwb HAVING COUNT(DISTINCT id_clwb) > 1 )
SELECT "enw" FROM "clwb" WHERE NOT EXISTS (SELECT 1 FROM "chwaraewr" WHERE "chwaraewr"."id_clwb" = "clwb"."id_clwb")
SELECT "enw" FROM "clwb" WHERE NOT EXISTS (SELECT 1 FROM "chwaraewr" WHERE "chwaraewr"."id_clwb" = "clwb"."id_clwb")
SELECT DISTINCT c.gwlad FROM chwaraewr c WHERE c.enillion > 1400000 UNION SELECT DISTINCT c.gwlad FROM chwaraewr c WHERE c.enillion < 1100000
SELECT gwlad FROM chwaraewr WHERE enillion > 1400000 OR enillion < 1100000 GROUP BY gwlad HAVING COUNT(DISTINCT id_chwaraewr) > 1
SELECT DISTINCT COUNT(DISTINCT gwlad) AS nifer_gwledydd FROM chwaraewr
SELECT DISTINCT gwlad FROM chwaraewr
SELECT enillion FROM chwaraewr WHERE gwlad IN ('Awstralia', 'Zimbabwe')
SELECT enillion FROM chwaraewr WHERE gwlad = 'Awstralia' OR gwlad = 'Zimbabwe'
SELECT c.id_cwsmer, c.enw_cyntaf_cwsmer, c.cyfenw_cwsmer FROM cwsmeriaid c JOIN archebion a ON c.id_cwsmer = a.id_cwsmer GROUP BY c.id_cwsmer, c.enw_cyntaf_cwsmer, c.cyfenw_cwsmer HAVING COUNT(a.id_archeb) > 2 JOIN dulliau_talu_cwsmer dt ON c.id_cwsmer = dt.id_cwsmer GROUP BY c.id_cwsmer, c.enw_cyntaf_cwsmer, c.cyfenw_cwsmer HAVING COUNT(DISTINCT dt.cod_dull_talu) >= 3
SELECT cws.id_cwsmer, cws.enw_cyntaf_cwsmer, cws.cyfenw_cwsmer FROM cwsmeriaid cws JOIN archebion a ON cws.id_cwsmer = a.id_cwsmer JOIN eitemau_archeb ea ON a.id_archeb = ea.id_archeb JOIN llwythi l ON ea.id_archeb = l.id_archeb JOIN eitemau_llwyth el ON l.id_llwyth = el.id_llwyth WHERE a.cod_statws_archeb = 'archeb' -- Assuming 'archeb' means 'archived' AND COUNT(DISTINCT l.id_archeb) > 1 AND COUNT(DISTINCT ea.id_cynnyrch) >= 3 GROUP BY cws.id_cwsmer, cws.enw_cyntaf_cwsmer, cws.cyfenw_cwsmer HAVING COUNT(DISTINCT l.id_arche
SELECT a.id_archeb, a.cod_statws_archeb, COUNT(DISTINCT e.id_cynnyrch) AS nifer_cynhyrchion FROM archebion a LEFT JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb GROUP BY a.id_archeb, a.cod_statws_archeb ORDER BY a.id_archeb
SELECT a.id_archeb, a.cod_statws_archeb, COUNT(e.id_cynnyrch) AS faint_cynhyrchion, c.id_cynnyrch, c.enw_cynnyrch FROM archebion a LEFT JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb LEFT JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch GROUP BY a.id_archeb, a.cod_statws_archeb, c.id_cynnyrch, c.enw_cynnyrch ORDER BY a.id_archeb
SELECT DISTINCT a.dyddiad_gosod_archeb FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb GROUP BY a.id_archeb, a.dyddiad_gosod_archeb HAVING COUNT(e.id_eitem_archeb) > 1 ORDER BY a.dyddiad_gosod_archeb
SELECT DISTINCT "dyddiad_gosod_archeb" AS dyddiad_archeb FROM "archebion" WHERE "id_cynnyrch" IN ( SELECT "id_cynnyrch" FROM "eitemau_archeb" GROUP BY "id_cynnyrch" HAVING COUNT("id_cynnyrch") > 1 ) UNION ALL SELECT MIN("dyddiad_gosod_archeb") AS dyddiad_archeb FROM "archebion" JOIN "eitemau_archeb" ON "archebion"."id_archeb" = "eitemau_archeb"."id_archeb" GROUP BY "archebion"."id_archeb", "archebion"."dyddiad_gosod_archeb" HAVING COUNT("eitemau_archeb"."id_cynnyrch") > 1
SELECT c.enw_cyntaf_cwsmer, c.llythyren_ganol_cwsmer, c.cyfenw_cwsmer FROM cwsmeriaid c WHERE c.id_cwsmer NOT IN ( SELECT DISTINCT ar.id_cwsmer FROM archebion ar )
SELECT enw_cyntaf_cwsmer, cyfenw_cwsmer, LENGTH(cyfenw_cwsmer) AS llythrennau_canol FROM cwsmeriaid WHERE id_cwsmer NOT IN ( SELECT DISTINCT id_cwsmer FROM archebion )
SELECT c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch, c.lliw_cynnyrch FROM cynhyrchion c LEFT JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch LEFT JOIN archebion a ON e.id_archeb = a.id_archeb GROUP BY c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch, c.lliw_cynnyrch HAVING COUNT(DISTINCT a.id_archeb) < 2
SELECT c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch, c.lliw_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb WHERE a.id_cwsmer IN ( SELECT id_cwsmer FROM archebion GROUP BY id_cwsmer HAVING COUNT(DISTINCT a.id_archeb) < 2 )
SELECT a.id_archeb, a.dyddiad_gosod_archeb FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch GROUP BY a.id_archeb, a.dyddiad_gosod_archeb HAVING COUNT(DISTINCT c.id_cynnyrch) >= 2
SELECT a.id_archeb, a.dyddiad_gosod_archeb FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb GROUP BY a.id_archeb, a.dyddiad_gosod_archeb HAVING COUNT(e.id_cynnyrch) >= 2
SELECT c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch JOIN archebion a ON e.id_archeb = a.id_archeb JOIN llwythi l ON a.id_archeb = l.id_archeb JOIN eitemau_llwyth el ON l.id_llwyth = el.id_llwyth JOIN eitemau_archeb e2 ON el.id_eitem_archeb = e2.id_eitem_archeb WHERE e.cod_statws_eitem_archeb = 'restru' AND e2.cod_statws_eitem_archeb != 'restru' GROUP BY c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch HAVING COUNT(e2
SELECT c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch JOIN archebion a ON e.id_archeb = a.id_archeb JOIN llwythi l ON a.id_archeb = l.id_archeb JOIN eitemau_llwyth el ON l.id_llwyth = el.id_llwyth WHERE a.dyddiad_gosod_archeb > (SELECT MAX(dyddiad_gosod_archeb) FROM archebion) GROUP BY c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch
SELECT a.id_archeb, SUM(c.pris_cynnyrch) AS swm_pris FROM eitemau_archeb e JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch JOIN archebion a ON e.id_archeb = a.id_archeb GROUP BY a.id_archeb ORDER BY swm_pris ASC LIMIT 1
SELECT a.id_archeb, SUM(e.pris_cynnyrch) AS cost_archeb FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch WHERE a.cod_statws_archeb = 'gwnaed' -- Assuming 'gwnaed' means active/valid GROUP BY a.id_archeb, c.lliw_cynnyrch ORDER BY SUM(e.pris_cynnyrch) ASC LIMIT 1
SELECT cod_dull_talu, COUNT(*) AS dull_talu_popular FROM dulliau_talu_cwsmer JOIN cwsmeriaid ON dulliau_talu_cwsmer.id_cwsmer = cwsmeriaid.id_cwsmer GROUP BY cod_dull_talu ORDER BY dull_talu_popular DESC LIMIT 1
SELECT cod_dull_talu FROM ( SELECT dulli.cod_dull_talu, COUNT(*) AS cynhyrchion_count FROM cynhyrchion JOIN eitemau_archeb ON cynhyrchion.id_cynnyrch = eitemau_archeb.id_cynnyrch JOIN eitemau_llwyth ON eitemau_archeb.id_eitem_archeb = eitemau_llwyth.id_eitem_archeb JOIN llwythi ON eitemau_llwyth.id_llwyth = llwythi.id_llwyth JOIN archebion ON llwythi.id_archeb = archebion.id_archeb JOIN cwsmeriaid ON archebion.id_cwsmer = cwsmeriaid.id_cwsmer JOIN dulliau_talu_cwsmer ON cwsmeriaid.id_cwsmer = dulliau_talu_cwsmer.id_cwsmer GROUP BY dulli.cod_dull_talu ) JOIN ( SELECT dulli.cod_dull_talu
SELECT "cod_rhyw" AS "Rhyw", COUNT(DISTINCT "id_cwsmer") AS "Nifer o Gwsmeriaid" FROM "cwsmeriaid" WHERE EXISTS ( SELECT 1 FROM "dulliau_talu_cwsmer" dtc JOIN "eitemau_llwyth" eel ON dtc."id_cwsmer" = eel."id_llwyth" JOIN "llwythi" l ON eel."id_llwyth" = l."id_llwyth" JOIN "eitemau_archeb" ea ON eel."id_eitem_archeb" = ea."id_eitem_archeb" JOIN "archebion" a ON ea."id_archeb" = a."id_archeb" JOIN "cynhyrchion" c ON ea."id_cynnyrch" = c."id_cynnyrch" WHERE c."pris_cynnyrch" > 0 ) GROUP BY "cod_rhyw" ORDER BY "cod
SELECT c.enw_cynnyrch, c.pris_cynnyrch FROM cynhyrchion c WHERE EXISTS ( SELECT 1 FROM eitemau_llwyth e JOIN llwythi l ON e.id_llwyth = l.id_llwyth JOIN archebion a ON l.id_archeb = a.id_archeb JOIN cwsmeriaid s ON a.id_cwsmer = s.id_cwsmer JOIN dulliau_talu_cwsmer d ON s.id_cwsmer = d.id_cwsmer WHERE d.cod_dull_talu = 'rhyw' )
SELECT a.id_archeb FROM archebion a WHERE EXISTS ( SELECT 1 FROM cwsmeriaid c WHERE a.id_cwsmer = c.id_cwsmer AND NOT EXISTS ( SELECT 1 FROM dulliau_talu_cwsmer d WHERE d.id_cwsmer = c.id_cwsmer ) )
SELECT DISTINCT a.cod_statws_archeb FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch WHERE c.id_cynnyrch_rhiant IS NOT NULL
SELECT cwsmeriaid.cod_rhyw, cwsmeriaid.enw_cyntaf_cwsmer, cwsmeriaid.llythyren_ganol_cwsmer, cwsmeriaid.cyfenw_cwsmer, GROUP_CONCAT(DISTINCT d.cod_dull_talu ORDER BY d.cod_dull_talu SEPARATOR ', ') AS dulliau_talu FROM cwsmeriaid LEFT JOIN dulliau_talu_cwsmer d ON cwsmeriaid.id_cwsmer = d.id_cwsmer GROUP BY cwsmeriaid.id_cwsmer, cwsmeriaid.cod_rhyw, cwsmeriaid.enw_cyntaf_cwsmer, cwsmeriaid.llythyren_ganol_cwsmer, cwsmeriaid.cyfenw_cwsmer ORDER BY cwsmeriaid.cod_rhyw
SELECT enw_cyntaf_cwsmer, cyfenw_cwsmer, cyfeiriad_e_bost, (SELECT COUNT(DISTINCT cod_dull_talu) FROM dulliau_talu_cwsmer WHERE id_cwsmer = cwsmeriaid.id_cwsmer) AS duliau_talu FROM cwsmeriaid ORDER BY enw_cyntaf_cwsmer
SELECT a.cod_statws_anfoneb, a.dyddiad_anfoneb, l.dyddiad_llwyth FROM anfonebau a LEFT JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb ORDER BY a.dyddiad_anfoneb, l.dyddiad_llwyth
SELECT a.rhif_anfoneb, a.cod_statws_anfoneb, l.dyddiad_llwyth FROM anfonebau a LEFT JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb ORDER BY a.rhif_anfoneb
SELECT c.enw_cynnyrch, l.dyddiad_llwyth FROM eitemau_llwyth e JOIN eitemau_archeb ea ON e.id_eitem_archeb = ea.id_eitem_archeb JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch JOIN llwythi l ON e.id_llwyth = l.id_llwyth WHERE a.cod_statws_archeb = 'cludo'
SELECT c.enw_cynnyrch, l.dyddiad_llwyth FROM eitemau_llwyth e JOIN eitemau_archeb ea ON e.id_eitem_archeb = ea.id_eitem_archeb JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch JOIN llwythi l ON e.id_llwyth = l.id_llwyth WHERE a.cod_statws_archeb = 'cludo' GROUP BY c.enw_cynnyrch, l.dyddiad_llwyth ORDER BY c.enw_cynnyrch, l.dyddiad_llwyth
SELECT DISTINCT e.cod_statws_eitem_archeb AS cod_statws_eitemau FROM eitemau_archeb e JOIN archebion a ON e.id_archeb = a.id_archeb JOIN llwythi l ON a.id_archeb = l.id_archeb JOIN eitemau_llwyth el ON l.id_llwyth = el.id_llwyth WHERE l.rhif_anfoneb IN (SELECT rhif_anfoneb FROM anfonebau WHERE cod_statws_anfoneb = 'cludo') GROUP BY e.cod_statws_eitem_archeb
SELECT e.cod_statws_eitem_archeb, eitemau_llwyth.rhif_olrhain_llwyth FROM eitemau_archeb e JOIN archebion a ON e.id_archeb = a.id_archeb JOIN llwythi l ON a.id_archeb = l.id_archeb JOIN eitemau_llwyth ON eitemau_llwyth.id_eitem_archeb = e.id_eitem_archeb WHERE a.cod_statws_archeb IN ('cludo', 'archebu') GROUP BY e.cod_statws_eitem_archeb, eitemau_llwyth.rhif_olrhain_llwyth
SELECT c.enw_cynnyrch, c.lliw_cynnyrch FROM eitemau_llwyth e JOIN eitemau_archeb ea ON e.id_eitem_archeb = ea.id_eitem_archeb JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch JOIN llwythi l ON e.id_llwyth = l.id_llwyth WHERE a.dyddiad_gosod_archeb = l.dyddiad_llwyth
SELECT enw_cynnyrch, lliw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch IN ( SELECT id_cynnyrch FROM eitemau_archeb WHERE cod_statws_eitem_archeb = 'cludo' AND id_archeb IN ( SELECT id_archeb FROM archebion WHERE cod_statws_archeb = 'cludo' AND id_cwsmer IN ( SELECT id_cwsmer FROM cwsmeriaid WHERE tref_dinas = 'Cludo' ) ) )
SELECT DISTINCT c.enw_cynnyrch, c.pris_cynnyrch, c.disgrifiad_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN archebion ar ON ea.id_archeb = ar.id_archeb JOIN llwythi l ON ar.id_cwsmer = l.id_archeb JOIN cwsmeriaid cs ON l.id_cwsmer = cs.id_cwsmer WHERE cs.gwlad = 'Benyw' AND cs.sir IN ('Cymru', 'Wales') -- Assuming 'Benyw' refers to female customers in Wales/Cymru AND cs.tref_dinas IS NOT NULL
SELECT c.enw_cynnyrch, c.pris_cynnyrch, c.disgrifiad_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch JOIN archebion a ON e.id_archeb = a.id_archeb JOIN llwythi l ON a.id_archeb = l.id_archeb JOIN cwsmeriaid s ON l.id_archeb = ( SELECT id_archeb FROM archebion WHERE id_cwsmer = ( SELECT id_cwsmer FROM cwsmeriaid WHERE enw_mewngofnodi = 'Benyw' ) ) JOIN eitemau_llwyth ll ON l.id_llwyth = ll.id_llwyth WHERE ll.id_eitem_archeb = e.id_eitem_archeb
SELECT a.cod_statws_anfoneb FROM anfonebau a JOIN archebion ar ON a.rhif_anfoneb = ar.rhif_anfoneb JOIN eitemau_archeb ei ON ei.id_archeb = ar.id_archeb JOIN cynhyrchion c ON ei.id_cynnyrch = c.id_cynnyrch WHERE ar.id_cwsmer IN ( SELECT id_cwsmer FROM archebion WHERE cod_statws_archeb NOT LIKE '%cludo%' ) GROUP BY a.rhif_anfoneb, a.cod_statws_anfoneb
SELECT DISTINCT a.cod_statws_anfoneb FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb JOIN eitemau_llwyth e ON l.id_llwyth = e.id_llwyth JOIN eitemau_archeb ea ON e.id_eitem_archeb = ea.id_eitem_archeb JOIN archebion ar ON ea.id_archeb = ar.id_archeb WHERE ar.dyddiad_gosod_archeb NOT IN ( SELECT MAX(dyddiad_llwyth) FROM llwythi l WHERE l.id_archeb = ar.id_archeb AND l.rhif_anfoneb = a.rhif_anfoneb GROUP BY l.id_archeb, l.rhif_anfoneb )
SELECT a.id_archeb, a.dyddiad_gosod_archeb, SUM(e.cod_statws_eitem_archeb::NUMBER) AS cyfanswm_cost FROM archebion a LEFT JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb LEFT JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch LEFT JOIN cwsmeriaid cs ON a.id_cwsmer = cs.id_cwsmer LEFT JOIN dulliau_talu_cwsmer dt ON cs.id_cwsmer = dt.id_cwsmer GROUP BY a.id_archeb, a.dyddiad_gosod_archeb ORDER BY a.id_archeb
SELECT a.id_archeb, a.dyddiad_gosod_archeb, SUM(e.pris_cynnyrch) AS cyfanswm_swm_dalwyd FROM archebion a LEFT JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb LEFT JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch GROUP BY a.id_archeb, a.dyddiad_gosod_archeb
SELECT DISTINCT cwsmeriaid.id_cwsmer FROM cwsmeriaid JOIN archebion ON cwsmeriaid.id_cwsmer = archebion.id_cwsmer
SELECT DISTINCT cwsmeriaid.id_cwsmer FROM cwsmeriaid JOIN archebion ON cwsmeriaid.id_cwsmer = archebion.id_cwsmer WHERE archebion.cod_statws_archeb IS NOT NULL
SELECT DISTINCT e.cod_statws_eitem_archeb FROM eitemau_archeb e JOIN archebion a ON e.id_archeb = a.id_archeb WHERE a.cod_statws_archeb NOT IN ('gwahardd', 'casiad', 'gwarchaf') AND e.cod_statws_eitem_archeb NOT IN ('gwahardd', 'casiad', 'gwarchaf')
SELECT c.enw_cynnyrch, a.cod_statws_eitem_archeb FROM eitemau_archeb e JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch JOIN archebion ar ON e.id_archeb = ar.id_archeb WHERE ar.cod_statws_archeb = 'gwahanol'
SELECT COUNT(DISTINCT cod_dull_talu) AS "Faint o ddulliau talu gwahanol" FROM dulliau_talu_cwsmer
SELECT DISTINCT c.cod_dull_talu FROM "dulliau_talu_cwsmer" d JOIN "cwsmeriaid" c ON d.id_cwsmer = c.id_cwsmer
SELECT "enw_mewngofnodi", "cyfrinair_mewngofnodi" FROM "cwsmeriaid" WHERE "rhif_ffon" LIKE '+12%'
SELECT enw_mewngofnodi, cyfrinair_mewngofnodi FROM cwsmeriaid WHERE rhif_ffon LIKE '+12%'
SELECT DISTINCT maint_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE '%Dell%'
SELECT "lliw_cynnyrch" AS meintiau FROM "cynhyrchion" WHERE "enw_cynnyrch" LIKE '%Dell%'
SELECT c.enw_cynnyrch, c.pris_cynnyrch, c.maint_cynnyrch FROM cynhyrchion c WHERE c.pris_cynnyrch > ( SELECT AVG(pris_cynnyrch) FROM cynhyrchion )
SELECT c.enw_cynnyrch, c.pris_cynnyrch, c.maint_cynnyrch FROM cynhyrchion c WHERE c.pris_cynnyrch > ( SELECT AVG(pris_cynnyrch) FROM cynhyrchion )
SELECT "enw_cynnyrch", "disgrifiad_cynnyrch" FROM "cynhyrchion" WHERE "id_cynnyrch_rhiant" IS NULL
SELECT COUNT(*) FROM cynhyrchion WHERE id_cynnyrch_rhiant IS NULL
SELECT cwsmeriaid.id_cwsmer FROM cwsmeriaid LEFT JOIN dulliau_talu_cwsmer ON cwsmeriaid.id_cwsmer = dulliau_talu_cwsmer.id_cwsmer WHERE dulliau_talu_cwsmer.id_cwsmer IS NULL
SELECT cwsmeriaid.id_cwsmer FROM cwsmeriaid LEFT JOIN dulliau_talu_cwsmer ON cwsmeriaid.id_cwsmer = dulliau_talu_cwsmer.id_cwsmer WHERE dulliau_talu_cwsmer.id_cwsmer IS NULL
SELECT DISTINCT "cod_statws_archeb", "dyddiad_gosod_archeb" FROM "archebion"
SELECT "cod_statws_archeb", "dyddiad_gosod_archeb" FROM "archebion" ORDER BY "dyddiad_gosod_archeb"
SELECT cyfeiriad_e_bost, tref_dinas, sir FROM cwsmeriaid WHERE gwlad = 'UDA'
SELECT cyfeiriad_e_bost, tref_dinas, sir FROM cwsmeriaid WHERE gwlad = 'Unol Daleithiau'
SELECT DISTINCT c.enw_cynnyrch, cws.enw_cyntaf_cwsmer FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN llwythi l ON a.id_cwsmer = l.id_archeb JOIN eitemau_llwyth el ON l.id_llwyth = el.id_llwyth JOIN archebion a2 ON el.id_eitem_archeb = ea.id_eitem_archeb JOIN cwsmeriaid cws ON a2.id_cwsmer = cws.id_cwsmer WHERE a.dyddiad_gosod_archeb BETWEEN (SELECT MIN(dyddiad_anfoneb) FROM anfonebau) AND (SELECT MAX(dyddiad_anfoneb) FROM anfonebau)
SELECT c.enw_cyntaf_cwsmer, GROUP_CONCAT(DISTINCT c.enw_cynnyrch ORDER BY c.enw_cynnyrch SEPARATOR ', ') AS gynhyrchion FROM cwsmeriaid c LEFT JOIN archebion a ON c.id_cwsmer = a.id_cwsmer LEFT JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb LEFT JOIN cynhyrchion cy ON e.id_cynnyrch = cy.id_cynnyrch WHERE a.cod_statws_archeb = 'gwnaed' OR a.cod_statws_archeb IS NULL GROUP BY c.id_cwsmer, c.enw_cyntaf_cwsmer ORDER BY c.enw_cyntaf_cwsmer
SELECT e.cod_statws_eitem_archeb FROM eitemau_archeb e WHERE e.cod_statws_eitem_archeb IN ('cludo', 'cludwyd')
SELECT c.enw_cynnyrch FROM cynhyrchion c JOIN eitemau_llwyth e ON c.id_cynnyrch = e.id_eitem_archeb JOIN llwythi l ON e.id_llwyth = l.id_llwyth WHERE l.dyddiad_llwyth > l.dyddiad_llwyth::date - 365
SELECT AVG(pris_cynnyrch) AS pris_cyfartalog FROM cynhyrchion
SELECT AVG(pris_cynnyrch) AS cost_per_item_average FROM cynhyrchion
SELECT AVG(pris_cynnyrch) AS pris_cyfartalog FROM cynhyrchion WHERE id_cynnyrch IN ( SELECT id_cynnyrch FROM eitemau_archeb WHERE cod_statws_eitem_archeb = 'archeb' )
SELECT AVG(pris_cynnyrch) AS cyfartaledd_pris FROM cynhyrchion JOIN eitemau_archeb ON cynhyrchion.id_cynnyrch = eitemau_archeb.id_cynnyrch JOIN archebion ON eitemau_archeb.id_archeb = archebion.id_archeb WHERE archebion.cod_statws_archeb = 'arbenig'
SELECT cyfeiriad_e_bost, tref_dinas, sir FROM cwsmeriaid WHERE id_cwsmer IN ( SELECT DISTINCT id_cwsmer FROM cwsmeriaid GROUP BY id_cwsmer ORDER BY COUNT(id_cwsmer) ASC LIMIT 1 )
SELECT c.cyfeiriad_e_bost, c.tref_dinas, c.sir FROM cwsmeriaid c JOIN archebion a ON c.id_cwsmer = a.id_cwsmer JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb JOIN cynhyrchion y ON e.id_cynnyrch = y.id_cynnyrch WHERE c.gwlad = 'Cymru' AND y.cod_statws_anfoneb IN ('gwnaed', 'gwnaed ar hyn o bryd') GROUP BY c.id_cwsmer ORDER BY COUNT(a.id_archeb) ASC
SELECT a.dyddiad_gosod_archeb FROM archebion a JOIN cwsmeriaid c ON a.id_cwsmer = c.id_cwsmer JOIN dulliau_talu_cwsmer d ON c.id_cwsmer = d.id_cwsmer GROUP BY a.id_archeb, a.dyddiad_gosod_archeb HAVING COUNT(d.id_cwsmer) >= 2 ORDER BY a.dyddiad_gosod_archeb
SELECT DISTINCT a.dyddiad_gosod_archeb FROM archebion a JOIN cwsmeriaid c ON a.id_cwsmer = c.id_cwsmer JOIN dulliau_talu_cwsmer d ON c.id_cwsmer = d.id_cwsmer GROUP BY a.dyddiad_gosod_archeb, a.id_archeb HAVING COUNT(d.id_cwsmer) >= 2
SELECT "cod_statws_archeb" FROM "archebion" WHERE "cod_statws_archeb" NOT IN ( SELECT DISTINCT "cod_statws_archeb" FROM "archebion" ) ORDER BY COUNT(*) DESC LIMIT 1
SELECT "cod_statws_archeb" FROM "archebion" GROUP BY "cod_statws_archeb" ORDER BY COUNT(*) ASC LIMIT 1
SELECT id_cynnyrch, disgrifiad_cynnyrch FROM eitemau_llwyth JOIN eitemau_archeb ON eitemau_llwyth.id_eitem_archeb = eitemau_archeb.id_eitem_archeb JOIN archebion ON eitemau_archeb.id_archeb = archebion.id_archeb JOIN llwythi ON archebion.id_archeb = llwythi.id_archeb JOIN cynhyrchion ON eitemau_archeb.id_cynnyrch = cynhyrchion.id_cynnyrch JOIN (SELECT DISTINCT id_cynnyrch, COUNT(*) as count_llwyth FROM eitemau_llwyth GROUP BY id_cynnyrch HAVING COUNT(*) > 3) AS high_value_cynhyrch ON cynhyrchion.id_cynnyrch = high_value_cynhyrch.id_cynnyrch GROUP BY id_cynnyrch, disgr
SELECT id_cynnyrch, disgrifiad_cynnyrch FROM eitemau_llwyth JOIN eitemau_archeb ON eitemau_llwyth.id_eitem_archeb = eitemau_archeb.id_eitem_archeb JOIN archebion ON eitemau_archeb.id_archeb = archebion.id_archeb JOIN llwythi ON archebion.id_archeb = llwythi.id_archeb JOIN anfonebau ON llwythi.rhif_anfoneb = anfonebau.rhif_anfoneb JOIN cynhyrchion ON eitemau_archeb.id_cynnyrch = cynhyrchion.id_cynnyrch WHERE llwythi.dyddiad_llwyth > (SELECT MAX(dyddiad_llwyth) FROM llwythi) GROUP BY id_cynnyrch, disgrifiad_cynnyrch HAVING COUNT(DISTINCT llwythi.id_llwyth) > 3
SELECT a.rhif_anfoneb, a.dyddiad_anfoneb FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb GROUP BY a.rhif_anfoneb, a.dyddiad_anfoneb HAVING COUNT(l.id_llwyth) >= 2
SELECT a.rhif_anfoneb, a.dyddiad_anfoneb FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb GROUP BY a.rhif_anfoneb, a.dyddiad_anfoneb HAVING COUNT(l.id_llwyth) >= 2
SELECT DISTINCT "rhif_olrhain_llwyth", "dyddiad_llwyth" FROM "llwythi"
SELECT rhif_olrhain_llwyth, dyddiad_llwyth FROM llwythi ORDER BY dyddiad_llwyth
SELECT lliw_cynnyrch, maint_cynnyrch, disgrifiad_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch < (SELECT MAX(pris_cynnyrch) FROM cynhyrchion)
SELECT lliw_cynnyrch, disgrifiad_cynnyrch, maint_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN ( SELECT id_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch = (SELECT MAX(pris_cynnyrch) FROM cynhyrchion) )
SELECT c.enw FROM cyfarwyddwr c JOIN gweinyddiaeth_cyfarwyddwr g ON c.id_cyfarwyddwr = g.id_cyfarwyddwr WHERE c.oedran > ( SELECT AVG(oedran) FROM cyfarwyddwr )
SELECT c.enw FROM cyfarwyddwr c JOIN gweinyddiaeth_cyfarwyddwr g ON c.id_cyfarwyddr = g.id_cyfarwyddwr WHERE g.id_sianel = (SELECT id_sianel FROM sianel WHERE enw = 'hynaf')
SELECT COUNT(DISTINCT s.id_sianel) AS "Faint o sianeli" FROM sianel s WHERE s.rhyngrwyd LIKE '%bbc%'
SELECT COUNT(DISTINCT sianel_ddaearol_ddigidol) AS "Faint o sianeli daearol digidol gwahanol" FROM sianel
SELECT teitl, blwyddyn_dechrau FROM rhaglen ORDER BY blwyddyn_dechrau DESC
SELECT c.enw, SUM(rr.id_rhaglen) AS nifer_raglenni FROM cyfarwyddwr c JOIN gweinyddiaeth_cyfarwyddwr gc ON c.id_cyfarwyddwr = gc.id_cyfarwyddwr JOIN sianel s ON gc.id_sianel = s.id_sianel JOIN rhaglen rr ON s.id_sianel = rr.id_sianel AND rr.id_cyfarwyddwr = c.id_cyfarwyddwr GROUP BY c.id_cyfarwyddwr, c.enw ORDER BY nifer_raglenni DESC LIMIT 1
SELECT c.enw, c.oedran FROM cyfarwyddwr c JOIN ( SELECT id_cyfarwyddwr, COUNT(*) as raglen_cyfri FROM rhaglen GROUP BY id_cyfarwyddwr ORDER BY raglen_cyfri DESC LIMIT 1 ) r ON c.id_cyfarwyddr = r.id_cyfarwyddwr
SELECT teitl FROM rhaglen WHERE blwyddyn_dechrau = (SELECT MAX(blwyddyn_dechrau) FROM rhaglen)
SELECT s.enw, s.rhyngrwyd FROM sianel s JOIN rhaglen r ON s.id_sianel = r.id_sianel GROUP BY s.id_sianel, s.enw, s.rhyngrwyd HAVING COUNT(r.id_rhaglen) > 1
SELECT s.enw, COUNT(r.id_rhaglen) AS nifer_rhaglen FROM sianel s LEFT JOIN rhaglen r ON s.id_sianel = r.id_sianel GROUP BY s.id_sianel, s.enw
SELECT COUNT(*) FROM sianel WHERE id_sianel NOT IN (SELECT DISTINCT id_sianel FROM rhaglen)
SELECT c.enw FROM cyfarwyddwr c JOIN rhaglen r ON c.id_cyfarwyddwr = r.id_cyfarwyddwr WHERE r.teitl = 'Dracula'
SELECT s.enw, s.rhyngrwyd FROM sianel s JOIN gweinyddiaeth_cyfarwyddwr gc ON s.id_sianel = gc.id_sianel JOIN cyfarwyddwr c ON gc.id_cyfarwyddwr = c.id_cyfarwyddwr JOIN ( SELECT id_cyfarwyddwr, COUNT(*) as nifer_gyfarwyddwyr FROM gweinyddiaeth_cyfarwyddwr GROUP BY id_cyfarwyddwr ORDER BY nifer_gyfarwyddwyr DESC LIMIT 1 ) max_c ON c.id_cyfarwyddwr = max_c.id_cyfarwyddwr JOIN sianel s ON s.id_sianel = max_c.id_sianel
SELECT c.enw FROM cyfarwyddwr c WHERE c.oedran BETWEEN 30 AND 60
SELECT s.enw FROM sianel s JOIN gweinyddiaeth_cyfarwyddwr gc ON s.id_sianel = gc.id_sianel JOIN cyfarwyddwr c ON gc.id_cyfarwyddwr = c.id_cyfarwyddwr WHERE c.oedran IN (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39) AND NOT EXISTS ( SELECT 1 FROM cyfarwyddwr c2 WHERE c2.id_cyfarwyddwr = gc.id_cyfarwyddwr AND c2
SELECT s.id_sianel, s.enw FROM sianel s LEFT JOIN gweinyddiaeth_cyfarwyddwr gc ON s.id_sianel = gc.id_sianel LEFT JOIN cyfarwyddwr c ON gc.id_cyfarwyddwr = c.id_cyfarwyddwr WHERE c.enw = 'Hank Baskett' OR c.enw IS NULL
SELECT COUNT(*) AS "NumberOfRadioStations" FROM radio
SELECT trosglwyddydd FROM radio ORDER BY erp_kw
SELECT s.enw_sioe_deledu, sd.dyddiad_darlledu_gwreiddiol FROM sioe_deledu_sianel_dinas sd JOIN sioe_deledu s ON sd.id_sioe_deledu = s.id_sioe_deledu
SELECT "enw_gorsaf" FROM "sianel_dinas" WHERE "cysylltiad" != 'ABC'
SELECT t.trosglwyddydd FROM radio r JOIN radio_sianel_dinas rsd ON r.id_radio = rsd.id_radio JOIN sianel_dinas sd ON rsd.id_sianel_dinas = sd.id JOIN radio r JOIN radio_sianel_dinas rsd ON r.id_radio = rsd.id_radio JOIN sianel_dinas sd ON rsd.id_sianel_dinas = sd.id WHERE r.erp_kw NOT LIKE '%150%' AND r.erp_kw NOT LIKE '%30%' OR r.erp_kw LIKE '%150%' AND r.erp_kw LIKE '%30%'
SELECT trosglwyddydd FROM radio JOIN radio_sianel_dinas ON radio.id_radio = radio_sianel_dinas.id_radio JOIN sianel_dinas ON radio_sianel_dinas.id_sianel_dinas = sianel_dinas.id WHERE ERP_KW = (SELECT MAX(ERP_KW) FROM radio)
SELECT AVG(CAST(erp_kw AS FLOAT)) AS cyfartalog_erp FROM radio
SELECT s.dinas, s.yn_eiddo_ers, COUNT(DISTINCT rs.ar_lein) AS nifer_cysylltiadau, GROUP_CONCAT(DISTINCT rs.cysylltiad ORDER BY rs.ar_lein SEPARATOR ', ') AS cysylltiadau FROM sianel_dinas s LEFT JOIN radio_sianel_dinas rs ON s.id = rs.id_sianel_dinas GROUP BY s.id, s.dinas, s.yn_eiddo_ers ORDER BY s.yn_eiddo_ers DESC
SELECT cysylltiad, COUNT(*) AS cyfartidd FROM sianel_dinas GROUP BY cysylltiad ORDER BY cyfartidd DESC LIMIT 1
SELECT "cysylltiad" FROM "sianel_dinas" WHERE "yn_eiddo_ers" > 3 ORDER BY "id"
SELECT s.dinas, s.enw_gorsaf FROM sianel_dinas s JOIN radio_sianel_dinas rs ON s.id = rs.id_sianel_dinas ORDER BY s.enw_gorsaf
SELECT r.trosglwyddydd, sd.dinas FROM radio_sianel_dinas rsd JOIN radio r ON rsd.id_radio = r.id_radio JOIN sianel_dinas sd ON rsd.id_sianel_dinas = sd.id ORDER BY r.trosglwyddydd, sd.dinas
SELECT r.trosglwyddydd, sd.enw_gorsaf FROM radio_sianel_dinas rsd JOIN radio r ON rsd.id_radio = r.id_radio JOIN sianel_dinas sd ON rsd.id_sianel_dinas = sd.id ORDER BY r.erp_kw
SELECT r.trosglwyddydd, COUNT(rs.id_sianel_dinas) AS nifer_sianeli FROM radio r LEFT JOIN radio_sianel_dinas rs ON r.id_radio = rs.id_radio GROUP BY r.id_radio, r.trosglwyddydd ORDER BY nifer_sianeli DESC
SELECT DISTINCT r.trosglwyddydd FROM radio r LEFT JOIN radio_sianel_dinas rsd ON r.id_radio = rsd.id_radio WHERE rsd.id_sianel_dinas IS NULL
SELECT c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE c.cyflymder_brig = ( SELECT MAX(c2.cyflymder_brig) FROM cerbyd c2 WHERE c2.pwer > 6000 )
SELECT c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd WHERE c.pwer > 6000 GROUP BY c.id_cerbyd, c.model HAVING MAX(c.cyflymder_brig) = ( SELECT MAX(c2.cyflymder_brig) FROM cerbyd c2 WHERE c2.pwer > 6000 )
SELECT g.enw FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr WHERE g.dinasyddiaeth = 'Yr Unol Daleithiau'
SELECT g.enw FROM gyrrwr g WHERE g.dinasyddiaeth = 'Unol Daleithoedd'
SELECT g.enw, COUNT(c.id_cerbyd) AS cyfres_rasio FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd GROUP BY g.id_gyrrwr, g.enw HAVING COUNT(c.id_cerbyd) = (SELECT MAX(cyfres_rasio) FROM gyrrwr_cerbyd gc2) ORDER BY cyfres_rasio DESC LIMIT 1
SELECT g.id_gyrrwr, COUNT(c.id_cerbyd) AS nifer_gerbydau FROM gyrrwr_cerbyd gc JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd GROUP BY g.id_gyrrwr ORDER BY nifer_gerbydau DESC LIMIT 1
SELECT MAX(pwer) AS "Pwer Mwyaf", AVG(pwer) AS "Pwer Cyfartalog" FROM cerbyd JOIN gyrrwr_cerbyd ON cerbyd.id_cerbyd = gyrrwr_cerbyd.id_cerbyd JOIN gyrrwr ON gyrrwr_cerbyd.id_gyrrwr = gyrrwr.id_gyrrwr WHERE adeiladwr = 'Zhuzhou'
SELECT MAX(pwer) AS "Pwer Mwyaf", AVG(pwer) AS "Pwer Cyfartalog" FROM cerbyd JOIN gyrrwr_cerbyd ON cerbyd.id_cerbyd = gyrrwr_cerbyd.id_cerbyd JOIN gyrrwr ON gyrrwr_cerbyd.id_gyrrwr = gyrrwr.id_gyrrwr WHERE adeiladwr = 'Zhuzhou'
SELECT c.id_cerbyd FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr JOIN ( SELECT id_gyrrwr, COUNT(*) AS nifer_weithiau FROM gyrrwr_cerbyd GROUP BY id_gyrrwr ORDER BY nifer_weithiau ASC LIMIT 1 ) min_weithiau ON g.id_gyrrwr = min_weithiau.id_gyrrwr WHERE c.id_cerbyd IN (SELECT id_cerbyd FROM gyrrwr_cerbyd)
SELECT c.id_cerbyd FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd GROUP BY c.id_cerbyd ORDER BY (SELECT COUNT(*) FROM gyrrwr_cerbyd gc2 WHERE gc2.id_gyrrw = gc.id_gyrrwr) ASC LIMIT 1
SELECT c.cyflymder_brig, c.pwer FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd WHERE c.blwyddyn_adeiladu = '1996'
SELECT c.cyflymder_brig, c.pwer FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd WHERE c.blwyddyn_adeiladu = '1996'
SELECT c.model, c.blwyddyn_adeiladu, c.adeiladwr FROM cerbyd c
SELECT c.model, c.blwyddyn_adeiladu, c.adeiladwr FROM cerbyd c
SELECT COUNT(DISTINCT g.id_gyrrwr) AS "Faint_o_yrwyr" FROM gyrrwr_cerbyd gc JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE gc.id_cerbyd IN ( SELECT id_cerbyd FROM cerbyd WHERE "blwyddyn_adeiladu" = '2012' )
SELECT COUNT(DISTINCT g.id_gyrrwr) AS nifer_gyrwyr_wahanol FROM gyrrwr_cerbyd gc JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE gc.id_cerbyd IN ( SELECT id_cerbyd FROM cerbyd WHERE blwyddyn_adeiladu = '2012' )
SELECT COUNT(*) AS "NumberOfRacers" FROM gyrrwr WHERE dinasyddiaeth = 'NASCAR'
SELECT COUNT(DISTINCT g.id_gyrrwr) AS nifer_gyrwyr FROM gyrrwr_cerbyd gc JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE gc.id_gyrrwr IN ( SELECT id_gyrrwr FROM gyrrwr_cerbyd WHERE cyfres_rasio LIKE '%NASCAR%' )
SELECT AVG("cyflymder_brig") AS cyflymder_brig_cyfartalog FROM "cerbyd"
SELECT AVG("cyflymder_brig") AS cyflymder_brig_cyfartalog FROM "cerbyd"
SELECT g.enw FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd WHERE c.pwer > 5000
SELECT g.enw FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrw = gc.id_gyrrw JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd WHERE c.pwer > 5000
SELECT c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd WHERE c.cyfanswm_cynhyrchu > '100' OR c.cyflymder_brig > 150
SELECT c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd WHERE c.cyfanswm_cynhyrchu > '100' OR c.cyflymder_brig > 150
SELECT c.model, c.blwyddyn_adeiladu FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd WHERE c.model LIKE '%DJ%'
SELECT c.model, c.blwyddyn_adeiladu FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE c.model LIKE '%DJ%'
SELECT DISTINCT c.model FROM cerbyd c LEFT JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd LEFT JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE gc.id_gyrrwr IS NULL
SELECT c.model FROM cerbyd c LEFT JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd LEFT JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE gc.id_gyrrwr IS NULL
SELECT c.id_cerbyd, c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE g.enw IN ('Ziyang', 'Ziyang') OR gc.id_gyrrwr IN ( SELECT id_gyrrwr FROM gyrrwr_cerbyd WHERE id_cerbyd IN ( SELECT id_cerbyd FROM cerbyd WHERE adeiladwr = 'Ziyang' ) )
SELECT c.id_cerbyd, c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd WHERE gc.id_gyrrwr IN ( SELECT id_gyrrwr FROM gyrrwr WHERE enw IN ('Union', 'Union') ) OR c.adeiladwr = 'Ziyang'
SELECT c.id_cerbyd, c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE ( (SELECT COUNT(*) FROM gyrrwr_cerbrd gc2 WHERE gc2.id_gyrrwr = g.id_gyrrwr) > 2 OR EXISTS (SELECT 1 FROM gyrrwr g2 WHERE g2.enw = 'Jeff Gordon' AND g2.id_gyrrwr = gc.id_gyrrwr) )
SELECT c.id_cerbyd, c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE g.enw IN ('Jeff Gordon') OR (SELECT COUNT(*) FROM gyrrwr_cerbyd gc2 WHERE gc2.id_gyrrwr = gc.id_gyrrwr) > 2
SELECT COUNT(*) AS "Faint o cerbydau" FROM cerbyd WHERE cyflymder_brig = (SELECT MAX(cyflymder_brig) FROM cerbyd)
SELECT COUNT(*) AS nifer_cerbydau FROM cerbyd WHERE cyflymder_brig = (SELECT MAX(cyflymder_brig) FROM cerbyd)
SELECT g.enw FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrw = gc.id_gyrrw ORDER BY g.enw
SELECT g.enw FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrw = gc.id_gyrrw ORDER BY g.enw
SELECT g.enw, COUNT(g.id_gyrrwr) AS cyfrif_o_yrwyr FROM gyrrwr_cerbyd gc JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr GROUP BY g.enw, g.cyfres_rasio ORDER BY g.cyfres_rasio
SELECT COUNT(DISTINCT g.id_gyrrwr) AS nifer_gyrwyr FROM gyrrwr_cerbyd gc JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr GROUP BY g.cyfres_rasio
SELECT g.enw, g.dinasyddiaeth FROM gyrrwr_cerbyd gc JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE EXISTS ( SELECT 1 FROM cerbyd c WHERE c.id_cerbyd = gc.id_cerbyd AND c.model = 'DJ1' )
SELECT g.enw, g.dinasyddiaeth FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd WHERE c.model = 'DJ1'
SELECT COUNT(*) AS "Number_of_gyrrwr_without_any_cerbyd" FROM gyrrwr WHERE NOT EXISTS (SELECT 1 FROM gyrrwr_cerbyd WHERE gyrrwr.id_gyrrwr = gyrrwr.id_gyrrwr)
SELECT COUNT(*) AS nifer_gyrwyr_nid_ydynt_wedi_gyrru FROM gyrrwr WHERE id_gyrrwr NOT IN (SELECT DISTINCT id_gyrrwr FROM gyrrwr_cerbyd)
SELECT COUNT(*) AS "Number_of_Assessments" FROM arholiadau
SELECT COUNT(*) FROM arholiadau
SELECT DISTINCT "cod_pwnc" FROM "arholiadau" ORDER BY "cod_pwnc"
SELECT a.cod_pwnc FROM arholiadau a JOIN cwestiynau_mewn_arholiadau cm ON a.id_arholiad = cm.id_arholiad GROUP BY a.cod_pwnc ORDER BY a.cod_pwnc
SELECT a.dyddiad_arholiad, am.enw_arholiad, a.cod_pwnc FROM arholiadau a JOIN cwestiynau_mewn_arholiadau cm ON a.id_arholiad = cm.id_arholiad JOIN cwestiynau c ON cm.id_cwestiwn = c.id_cwestiwn JOIN atebion_myfyriwr am ON cm.id_arholiad = am.id_arholiad WHERE c.cod_math_cwestiwn != 'Cronfa Ddata' GROUP BY a.id_arholiad, a.dyddiad_arholiad, am.enw_arholiad, a.cod_pwnc ORDER BY a.dyddiad_arholiad
SELECT a.dyddiad_arholiad, a.enw_arholiad FROM arholiadau a WHERE a.cod_pwnc != 'Cronfa Ddata' ORDER BY a.dyddiad_arholiad
SELECT DISTINCT ar.ddyddiad_arholiad FROM arholiadau ar WHERE ar.cod_pwnc LIKE '%data%' ORDER BY ar.ddyddiad_arholiad
SELECT DISTINCT a.dyddiad_arholiad FROM arholiadau a JOIN cwestiynau_mewn_arholiadau cm ON a.id_arholiad = cm.id_arholiad JOIN cwestiynau c ON cm.id_cwestiwn = c.id_cwestiwn WHERE c.cod_math_cwestiwn = 'data' ORDER BY a.dyddiad_arholiad
SELECT c.cod_math_cwestiwn, COUNT(c.id_cwestiwn) AS cyfrifau FROM cwestiynau c GROUP BY c.cod_math_cwestiwn ORDER BY c.cod_math_cwestiwn
SELECT c.cod_math_cwestiwn, COUNT(a.id_cwestiwn) AS nifer_achosion FROM cwestiynau c LEFT JOIN cwestiynau_mewn_arholiadau cm ON c.id_cwestiwn = cm.id_cwestiwn GROUP BY c.cod_math_cwestiwn
SELECT a.testun_ateb_myfyriwr FROM atebion_myfyriwr a JOIN myfyrwyr m ON a.id_myfyriwr = m.id_myfyriwr WHERE a.sylwadau = 'Arferol'
SELECT DISTINCT a.testun_ateb_myfyriwr FROM atebion_myfyriwr a JOIN myfyrwyr m ON a.id_myfyriwr = m.id_myfyriwr WHERE boddhaol_yn = 'Arferol'
SELECT COUNT(DISTINCT sylwadau) AS "Faint o sylwadau gwahanol" FROM atebion_myfyriwr
SELECT COUNT(DISTINCT sylwadau) AS nifer_sylwadau_gwahanol FROM atebion_myfyriwr
SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr ORDER BY id_myfyriwr
SELECT testun_ateb_myfyriwr, COUNT(id_ateb_myfyriwr) AS amlder FROM atebion_myfyriwr GROUP BY testun_ateb_myfyriwr ORDER BY amlder DESC
SELECT m.enw_cyntaf, a.dyddiad_arholiad FROM myfyrwyr m JOIN atebion_myfyriwr am ON m.id_myfyriwr = am.id_myfyriwr JOIN cwestiynau_mewn_arholiad cua ON am.id_arholiad = cua.id_arholiad JOIN arholiadau a ON cua.id_arholiad = a.id_arholiad ORDER BY m.enw_cyntaf, a.dyddiad_arholiad
SELECT m.enw_cyntaf, a.dyddiad_ateb FROM atebion_myfyriwr m JOIN myfyrwyr my ON m.id_myfyriwr = my.id_myfyriwr JOIN cwestiynau_mewn_arholiadau c ON m.id_arholiad = c.id_arholiad JOIN arholiadau a ON c.id_arholiad = a.id_arholiad
SELECT m.cyfeiriad_e_bost, a.dyddiad_arholiad FROM myfyrwyr m JOIN atebion_myfyriwr am ON m.id_myfyriwr = am.id_myfyriwr JOIN arholiadau a ON am.id_arholiad = a.id_arholiad ORDER BY a.dyddiad_arholiad
SELECT m.cyfeiriad_e_bost, a.dyddiad_ateb FROM atebion_myfyriwr m JOIN myfyrwyr w ON m.id_myfyriwr = w.id_myfyriwr JOIN cwestiynau_mewn_arholiadau c ON m.id_arholiad = c.id_arholiad JOIN arholiadau a ON c.id_arholiad = a.id_arholiad ORDER BY a.dyddiad_ateb
SELECT a.asesiad FROM asesiadau_myfyriwr a JOIN atebion_dilys d ON a.id_ateb_dilys = d.id_ateb_dilys WHERE a.id_ateb_dilys IN ( SELECT id_ateb_dilys FROM atebion_dilys GROUP BY id_ateb_dilys HAVING COUNT(DISTINCT a.id_ateb_dilys) = ( SELECT COUNT(DISTINCT id_ateb_dilys) FROM asesiadau_myfyriwr GROUP BY id_ateb_dilys ) ) ORDER BY COUNT(*) ASC LIMIT 1
SELECT a.asesiad FROM asesiadau_myfyriwr a JOIN atebion_myfyriwr m ON a.id_ateb_myfyriwr = m.id_ateb_myfyriwr JOIN myfyrwyr w ON m.id_myfyriwr = w.id_myfyriwr JOIN cwestiynau_mewn_arholiadau c ON m.id_arholiad = c.id_arholiad JOIN arholiadau r ON c.id_arholiad = r.id_arholiad WHERE w.id_myfyriwr IN ( SELECT m.id_myfyriwr FROM atebion_myfyriwr m GROUP BY m.id_myfyriwr HAVING COUNT(DISTINCT m.id_arholiad) = ( SELECT COUNT(DISTINCT ar.id_arholiad) FROM cwestiynau_mewn_arholiadau ar GROUP BY ar.id_arholiad ) )
SELECT DISTINCT m.enw_cyntaf FROM myfyrwyr m JOIN atebion_myfyriwr am ON m.id_myfyriwr = am.id_myfyriwr WHERE am.id_arholiad IN ( SELECT c.id_arholiad FROM cwestiynau_mewn_arholiadau c GROUP BY c.id_arholiad HAVING COUNT(DISTINCT am.id_arholiad) >= 2 )
SELECT DISTINCT m.enw_cyntaf FROM myfyrwyr m JOIN atebion_myfyriwr am ON m.id_myfyriwr = am.id_myfyriwr JOIN cwestiynau_mewn_arholiadau cma ON am.id_arholiad = cma.id_arholiad JOIN arholiadau a ON cma.id_arholiad = a.id_arholiad GROUP BY m.id_myfyriwr, m.enw_cyntaf HAVING COUNT(DISTINCT am.id_cwestiwn) >= 2
SELECT testun_ateb_dilys FROM atebion_dilys WHERE id_ateb_dilys IN ( SELECT id_ateb_dilys FROM atebion_myfyriwr GROUP BY id_ateb_dilys ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT testun_ateb_dilys FROM atebion_dilys ORDER BY id_ateb_dilys DESC LIMIT 1
SELECT "cyfenw" FROM "myfyrwyr" WHERE "rhywedd_mfu" != 'M'
SELECT DISTINCT cyfenw FROM myfyrwyr WHERE rhywedd_mfu NOT LIKE 'M%'
SELECT m.enw_cyntaf, m.enw_canol, m.cyfenw, m.rhywedd_mfu, COUNT(a.id_myfyriwr) AS nifer_cyfatebol FROM myfyrwyr m LEFT JOIN atebion_myfyriwr a ON m.id_myfyriwr = a.id_myfyriwr GROUP BY m.id_myfyriwr, m.enw_cyntaf, m.enw_canol, m.cyfenw, m.rhywedd_mfu ORDER BY nifer_cyfatebol DESC
SELECT "rhywedd_mfu" AS "rhywedd", COUNT(DISTINCT "id_myfyriwr") AS "nifer_myfyriwr" FROM "myfyrwyr" GROUP BY "rhywedd_mfu"
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu IN ('F', 'M')
SELECT DISTINCT m.cyfenw FROM myfyrwyr m WHERE m.rhywedd_mfu IN ('F', 'M')
SELECT "enw_cyntaf" FROM "myfyrwyr" WHERE "id_myfyriwr" NOT IN ( SELECT DISTINCT "id_myfyriwr" FROM "atebion_myfyriwr" )
SELECT DISTINCT m.enw_cyntaf FROM myfyrwyr m LEFT JOIN atebion_myfyriwr am ON m.id_myfyriwr = am.id_myfyriwr WHERE am.id_arholiad IS NULL
SELECT a.testun_ateb_myfyriwr FROM atebion_myfyriwr a JOIN myfyrwyr m ON a.id_myfyriwr = m.id_myfyriwr WHERE a.sylwadau IN ('Arferol', 'Absennol')
SELECT m.enw_cyntaf, m.enw_canol, m.cyfenw, a.sylwadau, a.dyddiad_ateb FROM myfyrwyr m JOIN atebion_myfyriwr a ON m.id_myfyriwr = a.id_myfyriwr WHERE a.sylwadau IN ('Arferol', 'Absennol') ORDER BY a.dyddiad_ateb DESC
SELECT c.cod_math_cwestiwn FROM cwestiynau c JOIN cwestiynau_mewn_arholiadau cm ON c.id_cwestiwn = cm.id_cwestiwn GROUP BY c.cod_math_cwestiwn HAVING COUNT(cm.id_cwestiwn) >= 3
SELECT DISTINCT cod_math_cwestiwn FROM cwestiynau WHERE id_cwestiwn IN ( SELECT id_cwestiwn FROM cwestiynau_mewn_arholiadau GROUP BY id_cwestiwn HAVING COUNT(*) >= 3 )
SELECT m.id_myfyriwr, m.enw_cyntaf, m.enw_canol, m.cyfenw, m.rhywedd_mfu, m.cyfeiriad_myfyriwr, m.cyfeiriad_e_bost, m.ffon_symudol, m.ffon_cartref FROM myfyrwyr m
SELECT m.id_myfyriwr, m.enw_cyntaf, m.enw_canol, m.cyfenw, m.rhywedd_mfu, m.cyfeiriad_myfyriwr, m.cyfeiriad_e_bost, m.ffon_symudol, m.ffon_cartref FROM myfyrwyr m
SELECT DISTINCT "manylion_cyfeiriad" FROM "cyfeiriadau"
SELECT COUNT(*) FROM cyfeiriadau
SELECT id_cyfeiriad, manylion_cyfeiriad FROM cyfeiriadau
SELECT DISTINCT id_cyfeiriad, manylion_cyfeiriad FROM cyfeiriadau
SELECT "enw_cynnyrch" FROM "cynhyrchion" WHERE "pris_cynnyrch" = 0
SELECT COUNT(*) FROM cynhyrchion
SELECT id_cynnyrch, cod_math_cynnyrch, enw_cynnyrch FROM cynhyrchion
SELECT id_cynnyrch, cod_math_cynnyrch, enw_cynnyrch FROM cynhyrchion
SELECT pris_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch = 'Monitor'
SELECT "cod_math_cynnyrch", "enw_cynnyrch", "pris_cynnyrch" FROM "cynhyrchion" WHERE "cod_math_cynnyrch" = 'Monitor'
SELECT c.enw_cynnyrch, MIN(c.pris_cynnyrch) AS pris_lleiaf, AVG(c.pris_cynnyrch) AS cyfartalog_pris, MAX(c.pris_cynnyrch) AS pris_mwyaf FROM cynhyrchion c GROUP BY c.id_cynnyrch, c.enw_cynnyrch
SELECT MAX(c.pris_cynnyrch) AS pris_y_mwyaf, AVG(c.pris_cynnyrch) AS cyfartalog_pris, MIN(c.pris_cynnyrch) AS pris_y_leaaf FROM cynhyrchion c
SELECT AVG(pris_cynnyrch) AS pris_cyfartalog FROM cynhyrchion WHERE cod_math_cynnyrch = 'Dillad'
SELECT SUM(pris_cynnyrch) AS bris_cyfartalog_cynnyrch FROM cynhyrchion WHERE cod_dull_talu = 'Dillad'
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd'
SELECT COUNT(*) FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd'
SELECT enw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch IN ( SELECT id_cynnyrch FROM eitemau_archeb GROUP BY id_cynnyrch HAVING SUM(pris_cynnyrch) > ( SELECT AVG(pris_cynnyrch) FROM cynhyrchion ) )
SELECT enw_cynnyrch, pris_cynnyrch FROM cynhyrchion WHERE id_cynnyrch IN ( SELECT id_cynnyrch FROM eitemau_archeb GROUP BY id_cynnyrch HAVING SUM(pris_cynnyrch) > ( SELECT AVG(pris_cynnyrch) FROM cynhyrchion ) )
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' AND pris_cynnyrch > ( SELECT AVG(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' )
SELECT c.enw_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch JOIN archebion_cwsmeriaid a ON e.id_archeb = a.id_archeb JOIN cwsmeriaid cs ON a.id_cwsmer = cs.id_cwsmer WHERE cs.cod_dull_talu = 'Caledwedd' AND c.pris_cynnyrch > ( SELECT AVG(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' )
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Dillad' ORDER BY id_cynnyrch DESC LIMIT 1
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Dillad drutaf'
SELECT c.id_cynnyrch, c.enw_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch WHERE c.cod_math_cynnyrch = 'Caledwedd' AND e.maint_archeb = 'rhataf'
SELECT id_cynnyrch, enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch DESC LIMIT 1
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch DESC
SELECT enw_cynnyrch, (pris_cynnyrch * 1.0) AS pris_digynnol FROM cynhyrchion ORDER BY pris_digynnol ASC
SELECT "enw_cynnyrch", "pris_cynnyrch" FROM "cynhyrchion" WHERE "cod_math_cynnyrch" = 'Caledwedd' ORDER BY "pris_cynnyrch" ASC
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' ORDER BY pris_cynnyrch ASC
SELECT c.cod_math_cynnyrch, COUNT(e.id_cynnyrch) AS nifer_cynnyrch FROM cynhyrchion c LEFT JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch GROUP BY c.cod_math_cynnyrch ORDER BY nifer_cynnyrch DESC
SELECT DISTINCT c.enw_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch WHERE c.cod_math_cynnyrch IS NOT NULL
SELECT c.cod_math_cynnyrch, AVG(c.pris_cynnyrch) AS pris_cyfartalog FROM cynhyrchion c GROUP BY c.cod_math_cynnyrch
SELECT AVG(pris_cynnyrch) AS pris_cyfartalog FROM cynhyrchion
SELECT DISTINCT cod_math_cynnyrch FROM cynhyrchion WHERE id_cynnyrch IN ( SELECT DISTINCT id_cynnyrch FROM eitemau_archeb GROUP BY id_cynnyrch HAVING COUNT(*) >= 2 )
SELECT c.enw_cynnyrch, COUNT(e.id_cynnyrch) AS rhif_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch GROUP BY c.id_cynnyrch, c.enw_cynnyrch HAVING COUNT(e.id_cynnyrch) >= 2 ORDER BY COUNT(e.id_cynnyrch) DESC
SELECT cod_math_cynnyrch FROM ( SELECT cod_math_cynnyrch, COUNT(*) as cynhyrchion_count FROM cynhyrchion JOIN eitemau_archeb ON cynhyrchion.id_cynnyrch = eitemau_archeb.id_cynnyrch GROUP BY cod_math_cynnyrch ) ORDER BY cynhyrchion_count DESC LIMIT 1
SELECT cod_math_cynnyrch FROM eitemau_archeb JOIN cynhyrchion ON eitemau_archeb.id_cynnyrch = cynhyrchion.id_cynnyrch GROUP BY eitemau_archeb.id_cynnyrch, cod_math_cynnyrch HAVING COUNT(eitemau_archeb.id_archeb) = ( SELECT COUNT(*) FROM eitemau_archeb e GROUP BY e.id_cynnyrch, e.cod_math_cynnyrch ORDER BY COUNT(e.id_archeb) DESC LIMIT 1 ) ORDER BY COUNT(eitemau_archeb.id_archeb) DESC LIMIT 1
SELECT DISTINCT cwsmeriaid.id_cwsmer FROM cwsmeriaid WHERE cwsmeriaid.id_cwsmer NOT IN ( SELECT DISTINCT archebion_cwsmeriaid.id_cwsmer FROM archebion_cwsmeriaid WHERE archebion_cwsmeriaid.cod_statws_archeb != 'gwsmer' )
SELECT COUNT(*) FROM cwsmeriaid
SELECT id_cwsmer, enw_cwsmer FROM cwsmeriaid
SELECT id_cwsmer, enw_cwsmer FROM cwsmeriaid
SELECT cyfeiriad_cwsmer, ffon_cwsmer, e_bost_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = 'Jeromy'
SELECT cyfeiriad_cwsmer, ffon_cwsmer, e_bost_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = 'Jeromy'
SELECT cod_dull_talu, COUNT(*) AS nifer_cwsmeriaid FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY nifer_cwsmeriaid DESC
SELECT cwsmeriaid.rhif_cwsmer, cwsmeriaid.enw_cwsmer, cwsmeriaid.cod_dull_talu FROM cwsmeriaid WHERE cwsmeriaid.cod_dull_talu IN ( SELECT DISTINCT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu HAVING COUNT(DISTINCT cwsmeriaid.id_cwsmer) = ( SELECT COUNT(DISTINCT id_cwsmer) FROM cwsmeriaid ) )
SELECT cod_dull_talu FROM cwsmeriaid WHERE id_cwsmer IN ( SELECT id_cwsmer FROM eitemau_archeb GROUP BY id_cwsmer ORDER BY COUNT(*) DESC LIMIT 1 ) GROUP BY cod_dull_talu ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT cod_dull_talu FROM cwsmeriaid WHERE id_cyfeiriad IN ( SELECT id_cyfeiriad FROM cyfeiriadau )
SELECT c.enw_cwsmer FROM cwsmeriaid c JOIN archebion_cwsmeriaid a ON c.id_cwsmer = a.id_cwsmer JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch WHERE c.cod_dull_talu IN ( SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu HAVING COUNT(*) = ( SELECT MIN(COUNT(1)) FROM cwsmeriaid GROUP BY cod_dull_talu ) ) GROUP BY c.id_cwsmer, c.enw_cwsmer ORDER BY c.id_cwsmer
SELECT c.enw_cwsmer FROM cwsmeriaid c JOIN cyfeiriadau cy ON c.id_cyfeiriad = cy.id_cyfeiriad JOIN ( SELECT cod_dull_talu, COUNT(*) as cyfres FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY cyfres ASC LIMIT 1 ) dull_talu ON c.cod_dull_talu = dull_talu.cod_dull_talu WHERE c.id_cwsmer IN ( SELECT id_cwsmer FROM archebion_cwsmeriaid GROUP BY id_cwsmer HAVING SUM(CASE WHEN cod_statws_archeb = 'gwnaed' THEN 1 ELSE 0 END) > 0 )
SELECT "cod_dull_talu", "rhif_cwsmer" FROM "cwsmeriaid" WHERE "enw_cwsmer" = 'Jeromy'
SELECT "cod_dull_talu" FROM "cwsmeriaid" WHERE "enw_cwsmer" = 'Jeromy'
SELECT DISTINCT cod_dull_talu FROM cwsmeriaid WHERE id_cyfeiriad IN ( SELECT id_cyfeiriad FROM cyfeiriadau WHERE manylion_cyfeiriad LIKE '%gwsmeriaid%' )
SELECT DISTINCT cod_dull_talu FROM cwsmeriaid
SELECT c.id_cynnyrch, c.cod_math_cynnyrch FROM cynhyrchion c ORDER BY c.enw_cynnyrch
SELECT c.id_cynnyrch, c.cod_math_cynnyrch FROM cynhyrchion c ORDER BY c.enw_cynnyrch ASC
SELECT c.enw_cynnyrch, COUNT(e.id_cynnyrch) AS nifer_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch GROUP BY c.id_cynnyrch, c.enw_cynnyrch HAVING COUNT(e.id_cynnyrch) = (SELECT MIN(COUNT(e2.id_cynnyrch)) FROM cynhyrchion c2 JOIN eitemau_archeb e2 ON c2.id_cynnyrch = e2.id_cynnyrch)
SELECT cod_math_cynnyrch FROM eitemau_archeb JOIN cynhyrchion ON eitemau_archeb.id_cynnyrch = cynhyrchion.id_cynnyrch GROUP BY cod_math_cynnyrch, eitemau_archeb.id_cynnyrch HAVING COUNT(eitemau_archeb.id_cynnyrch) = ( SELECT COUNT(*) FROM eitemau_archeb GROUP BY cod_math_cynnyrch ORDER BY COUNT(eitemau_archeb.id_cynnyrch) DESC LIMIT 1 ) ORDER BY COUNT(eitemau_archeb.id_cynnyrch) ASC LIMIT 1
SELECT DISTINCT id_cwsmer FROM cwsmeriaid
SELECT COUNT(*) FROM "archebion_cwsmeriaid"
SELECT a.id_archeb, a.dyddiad_archeb, a.cod_statws_archeb FROM archebion_cwsmeriaid a JOIN cwsmeriaid c ON a.id_cwsmer = c.id_cwsmer JOIN cyfeiriadau cy ON c.id_cyfeiriad = cy.id_cyfeiriad WHERE c.enw_cwsmer = 'Jeromy' AND c.cyfeiriad_cwsmer IS NOT NULL
SELECT a.id_archeb, a.dyddiad_archeb, a.cod_statws_archeb FROM archebion_cwsmeriaid a JOIN cwsmeriaid c ON a.id_cwsmer = c.id_cwsmer JOIN eitemau_archeb e ON a.id_cwsmer = e.id_cwsmer JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch WHERE c.enw_cynnyrch = 'Jeromy'
SELECT cwsmer.enw_cwsmer, cwsmer.id_cwsmer, COUNT(archeb.id_archeb) AS nifer_archebion FROM cwsmeriaid cwsmer LEFT JOIN archebion_cwsmeriaid archeb ON cwsmer.id_cwsmer = archeb.id_cwsmer GROUP BY cwsmer.id_cwsmer, cwsmer.enw_cwsmer ORDER BY cwsmer.id_cwsmer
SELECT c.enw_cynnyrch, c.id_cynnyrch, COUNT(a.id_archeb) AS nifer_archebion FROM cynhyrchion c LEFT JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch LEFT JOIN archebion_cwsmeriaid a ON e.id_archeb = a.id_archeb LEFT JOIN cwsmeriaid s ON a.id_cwsmer = s.id_cwsmer GROUP BY c.id_cynnyrch, c.enw_cynnyrch ORDER BY c.enw_cynnyrch
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cwsmer, cwsmeriaid.ffon_cwsmer, cwsmeriaid.e_bost_cwsmer FROM cwsmeriaid JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer GROUP BY cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cwsmer, cwsmeriaid.ffon_cwsmer, cwsmeriaid.e_bost_cwsmer HAVING COUNT(archebion_cwsmeriaid.id_archeb) = ( SELECT MAX(COUNT(archebion_cwsmeriaid.id_archeb)) FROM cwsmeriaid JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer )
SELECT cwsmer.id_cwsmer, cwsmer.enw_cwsmer, cwsmer.ffon_cwsmer, cwsmer.e_bost_cwsmer FROM cwsmeriaid cwsmer JOIN archebion_cwsmeriaid a ON cwsmer.id_cwsmer = a.id_cwsmer JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb GROUP BY cwsmer.id_cwsmer, cwsmer.enw_cwsmer, cwsmer.ffon_cwsmer, cwsmer.e_bost_cwsmer HAVING COUNT(e.id_eitem_archeb) = ( SELECT MAX(COUNT(e2.id_eitem_archeb)) FROM cwsmeriaid cwsmer2 JOIN archebion_cwsmeriaid a2 ON cwsmer2.id_cwsmer = a2.id_cwsmer JOIN eitemau_archeb e2 ON a2.id_archeb = e2.id_archeb )
SELECT cod_statws_archeb, COUNT(*) AS nifer_archebion FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY nifer_archebion DESC
SELECT DISTINCT a.cod_statws_archeb FROM archebion_cwsmeriaid a WHERE EXISTS ( SELECT 1 FROM eitemau_archeb e WHERE e.id_archeb = a.id_archeb )
SELECT cod_statws_archeb FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT cod_statws_archeb FROM archebion_cwsmeriaid WHERE id_cwsmer IN ( SELECT id_cwsmer FROM eitemau_archeb GROUP BY id_cwsmer HAVING COUNT(DISTINCT id_archeb) > 1 )
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cwsmer FROM cwsmeriaid LEFT JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer WHERE archebion_cwsmeriaid.id_archeb IS NULL
SELECT COUNT(*) FROM cwsmeriaid WHERE id_archeb IS NULL
SELECT enw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN ( SELECT DISTINCT id_cynnyrch FROM eitemau_archeb )
SELECT enw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN ( SELECT DISTINCT id_cynnyrch FROM eitemau_archeb WHERE id_cynnyrch IS NOT NULL )
SELECT c.enw_cynnyrch, a.dyddiad_archeb FROM eitemau_archeb e JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch JOIN archebion_cwsmeriaid a ON e.id_archeb = a.id_archeb WHERE c.enw_cynnyrch = 'Monitor' AND a.cod_statws_archeb NOT IN ('gwahardd', 'clywed', 'gweler') ORDER BY a.dyddiad_archeb DESC
SELECT COUNT(DISTINCT e.id_cynnyrch) AS cyfanswm_nifer_cynnyrchion FROM eitemau_archeb e JOIN archebion_cwsmeriaid a ON e.id_archeb = a.id_archeb JOIN cwsmeriaid c ON a.id_cwsmer = c.id_cwsmer WHERE c.cod_dull_talu = 'Monitor'
SELECT cwsmer.enw_cwsmer FROM cwsmeriaid cwsmer JOIN archebion_cwsmeriaid archeb ON cwsmer.id_cwsmer = archeb.id_cwsmer JOIN eitemau_archeb eitem ON archeb.id_archeb = eitem.id_archeb JOIN cynhyrchion cynnyr ON eitem.id_cynnyrch = cynnyr.id_cynnyrch WHERE cynnyr.enw_cynnyrch = 'Monitor'
SELECT COUNT(DISTINCT c.id_cwsmer) AS nifer_cwsmeriaid FROM cwsmeriaid c JOIN eitemau_archeb e ON c.id_cwsmer = e.id_cwsmer JOIN cynhyrchion cy ON e.id_cynnyrch = cy.id_cynnyrch WHERE cy.cod_math_cynnyrch = 'Monitor'
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cwsmer FROM cwsmeriaid LEFT JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer WHERE archebion_cwsmeriaid.id_archeb IS NULL
SELECT COUNT(DISTINCT c.id_cwsmer) AS nifer_cwsmeriaid FROM cwsmeriaid c JOIN archebion_cwsmeriaid a ON c.id_cwsmer = a.id_cwsmer
SELECT id_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN ( SELECT DISTINCT id_cwsmer FROM archebion_cwsmeriaid )
SELECT DISTINCT cwsmeriaid.id_cwsmer FROM cwsmeriaid LEFT JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer WHERE archebion_cwsmeriaid.id_archeb IS NULL
SELECT DISTINCT a.dyddiad_archeb, a.id_archeb FROM archebion_cwsmeriaid a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb WHERE e.id_cynnyrch IN ( SELECT id_cynnyrch FROM eitemau_archeb GROUP BY id_cynnyrch HAVING SUM(1) > 3 ) UNION SELECT DISTINCT a.dyddiad_archeb, a.id_archeb FROM archebion_cwsmeriaid a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch GROUP BY a.id_archeb, a.dyddiad_archeb HAVING SUM(case when c.maint_archeb IS NULL then 1 else 0 end) > 0 AND SUM(1) > 6
SELECT a.id_archeb FROM archebion_cwsmeriaid a JOIN cwsmeriaid c ON a.id_cwsmer = c.id_cwsmer JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb WHERE ( SELECT COUNT(*) FROM eitemau_archeb e2 WHERE e2.id_archeb = a.id_archeb ) > 3 AND ( SELECT COUNT(*) FROM eitemau_archeb e3 WHERE e3.id_archeb = a.id_archeb ) > 0 AND ( SELECT COUNT(*) FROM eitemau_archeb e4 WHERE e4.id_archeb = a.id_archeb GROUP BY e4.id_cynnyrch HAVING COUNT(*) > 1 ) AND ( SELECT MAX(CAST(maint_archeb AS INTEGER)) FROM eitemau_archeb e5 WHERE e5.id_archeb = a.id_archeb )
SELECT SUM(nifer_lloriau) AS total_adeiladau FROM adeilad
SELECT SUM(nifer_lloriau) AS nifer_adeiladau FROM adeilad
SELECT enw FROM adeilad ORDER BY nifer_lloriau DESC
SELECT enw, nifer_lloriau FROM adeilad ORDER BY nifer_lloriau DESC
SELECT cyfeiriad FROM adeilad ORDER BY blwyddyn_cwblhau
SELECT adeilad.cyfeiriad FROM adeilad ORDER BY adeilad.blwyddyn_cwblhau DESC
SELECT MAX(nifer_lloriau) AS nifer_fwyaf FROM adeilad WHERE blwyddyn_cwblhau = 1980
SELECT a.nifer_lloriau FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth WHERE a.blwyddyn_cwblhau = 1980 GROUP BY a.id_adeilad ORDER BY nifer_lloriau DESC LIMIT 1
SELECT r.enw, r.poblogaeth, r.arwynebedd, (r.poblogaeth / r.arwynebedd) * 100000 AS boblogaeth_cyfartalog FROM rhanbarth r
SELECT AVG(r.poblogaeth) AS cyfrifwch_boblogaeth_gyfartalog FROM rhanbarth r
SELECT r.enw FROM rhanbarth r ORDER BY r.enw ASC
SELECT r.enw FROM rhanbarth r ORDER BY r.enw
SELECT r.prifddinas FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth WHERE r.arwynebedd > 10000 GROUP BY r.id_rhanbarth, r.prifddinas ORDER BY r.arwynebedd DESC
SELECT r.prifddinas FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth WHERE r.arwynebedd > 10000 GROUP BY r.id_rhanbarth, r.prifddinas ORDER BY r.arwynebedd DESC
SELECT r.enw, r.prifddinas FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth WHERE r.poblogaeth = (SELECT MAX(poblogaeth) FROM rhanbarth)
SELECT r.prifddinas FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth WHERE r.poblogaeth = (SELECT MAX(poblogaeth) FROM rhanbarth)
SELECT r.enw FROM rhanbarth r ORDER BY r.arwynebedd DESC LIMIT 5
SELECT r.enw FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth ORDER BY r.arwynebedd DESC LIMIT 5
SELECT a.enw AS enw_adeilad, r.enw AS enw_rhanbarth FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth
SELECT a.enw AS enw_adeilad, r.enw AS enw_rhanbarth FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth
SELECT r.enw FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth GROUP BY r.id_rhanbarth, r.enw HAVING COUNT(a.id_adeilad) > 1
SELECT r.enw FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth GROUP BY r.id_rhanbarth, r.enw HAVING COUNT(a.id_adeilad) > 1
SELECT r.prifddinas FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth GROUP BY r.id_rhanbarth, r.prifddinas HAVING COUNT(a.id_adeilad) = (SELECT MAX(nifer_lloriau) FROM adeilad)
SELECT r.enw, r.prifddinas FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth GROUP BY r.id_rhanbarth, r.enw, r.prifddinas HAVING COUNT(a.id_adeilad) = (SELECT MAX(nifer_lloriau) FROM adeilad)
SELECT a.cyfeiriad, r.prifddinas FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth
SELECT a.cyfeiriad, r.enw FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth
SELECT SUM(nifer_lloriau) AS nifer_lloriau_tot FROM adeilad WHERE id_rhanbarth IN (SELECT id_rhanbarth FROM rhanbarth WHERE enw = 'Abruzzo')
SELECT a.nifer_lloriau FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth WHERE r.enw = 'Abruzzo'
SELECT blwyddyn_cwblhau, nifer_lloriau FROM adeilad WHERE blwyddyn_cwblhau = (SELECT MAX(blwyddyn_cwblhau) FROM adeilad)
SELECT blwyddyn_cwblhau, nifer_lloriau FROM adeilad GROUP BY blwyddyn_cwblhau ORDER BY blwyddyn_cwblhau
SELECT blwyddyn_cwblhau AS flwyddyn_cwblhau FROM adeilad WHERE id_adeilad IN ( SELECT id_adeilad FROM adeilad GROUP BY id_adeilad ORDER BY nifer_lloriau DESC LIMIT 1 )
SELECT blwyddyn_cwblhau, COUNT(id_adeilad) FROM adeilad GROUP BY blwyddyn_cwblhau ORDER BY COUNT(id_adeilad) DESC, blwyddyn_cwblhau ASC LIMIT 1
SELECT r.enw FROM rhanbarth r LEFT JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth WHERE a.id_adeilad IS NULL
SELECT r.enw FROM rhanbarth r LEFT JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth WHERE a.id_rhanbarth IS NULL
SELECT DISTINCT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau > 20 OR nifer_lloriau < 15
SELECT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau > 20 OR nifer_lloriau < 15 GROUP BY blwyddyn_cwblhau HAVING COUNT(*) > 0 ORDER BY blwyddyn_cwblhau
SELECT cyfeiriad FROM adeiladad WHERE id_rhanbarth IS NOT NULL
SELECT DISTINCT cyfeiriad FROM adeilad
SELECT blwyddyn_cwblhau FROM adeilad ORDER BY nifer_lloriau DESC
SELECT adeilad.id_adeilad, adeilad.enw, adeilad.blwyddyn_cwblhau FROM adeilad ORDER BY adeilad.nifer_lloriau DESC
SELECT "manylion_sianel" FROM "sianeli" ORDER BY "manylion_sianel"
SELECT manylion_sianel FROM sianeli ORDER BY manylion_sianel ASC
SELECT COUNT("id_gwasanaeth") AS "Faint o wasanaethau" FROM "gwasanaethau"
SELECT COUNT(DISTINCT "id_gwasanaeth") FROM "gwasanaethau"
SELECT cod_math_haen_ddadansoddol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_math_haen_ddadansoddol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol ORDER BY COUNT(*) DESC LIMIT 1
SELECT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau ca ON g.id_gwasanaeth = ca.id_gwasanaeth JOIN cwsmeriaid c ON ca.id_cwsmer = c.id_cwsmer WHERE c.manylion_cwsmer = 'Hardy Kutch'
SELECT g.manylion_gwasanaeth FROM cwsmeriaid_a_gwasanaethau ca JOIN gwasanaethau g ON ca.id_gwasanaeth = g.id_gwasanaeth WHERE ca.id_cwsmer IN ( SELECT id_cwsmer FROM cwsmeriaid WHERE manylion_cwsmer = 'Hardy Kutch' )
SELECT g.manylion_gwasanaeth, COUNT(r.id_rhyngweithiad_cwsmer) AS nifer_yn_yn_yn FROM gwasanaethau g JOIN rhyngweithiadau_cwsmer r ON g.id_gwasanaeth = r.id_gwasanaeth GROUP BY g.id_gwasanaeth, g.manylion_gwasanaeth HAVING COUNT(r.id_rhyngweithiad_cwsmer) > 3 ORDER BY nifer_yn_yn DESC
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau ca ON g.id_gwasanaeth = ca.id_gwasanaeth JOIN rhyngweithiadau_cwsmer r ON ca.id_cwsmeriaid_a_gwasanaethau = r.id_cwsmeriaid_a_gwasanaethau JOIN cwsmeriaid c ON ca.id_cwsmer = c.id_cwsmer WHERE c.id_cwsmer IN ( SELECT id_cwsmer FROM cwsmeriaid_a_gwasanaethau JOIN rhyngweithiadau_cwsmer ON cwsmeriaid_a_gwasanaethau.id_cwsmeriaid_a_gwasanaethau = rhyngweithiadau_cwsmer.id_cwsmeriaid_a_gwasanaethau GROUP BY id_cwsmer HAVING COUNT(rhyngweithiadau_cwsmer.id_rhyngweithiad_cwsmer) > 3 )
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer JOIN gwasanaethau g ON ca.id_gwasanaeth = g.id_gwasanaeth JOIN rhyngweithiadau_cwsmer r ON ca.id_cwsmeriaid_a_gwasanaethau = r.id_cwsmeriaid_a_gwasanaethau WHERE r.cod_statws IN ('amlaf', 'amlaf', 'amlaf') -- Adjust condition if more specific statws exist GROUP BY c.id_cwsmer HAVING COUNT(DISTINCT g.id_gwasanaeth) > 1
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer JOIN (SELECT id_cwsmer, COUNT(*) as count_gwasanaeth FROM cwsmeriaid_a_gwasanaethau GROUP BY id_cwsmer) ca_counts ON ca.id_cwsmer = ca_counts.id_cwsmer WHERE ca_counts.count_gwasanaeth = (SELECT MAX(count_gwasanaeth) FROM (SELECT COUNT(*) as count_gwasanaeth FROM cwsmeriaid_a_gwasanaethau GROUP BY id_cwsmer))
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer JOIN rhyngweithiadau_cwsmer r ON ca.id_cwsmeriaid_a_gwasanaethau = r.id_cwsmeriaid_a_gwasanaeth JOIN gwasanaethau g ON r.id_gwasanaeth = g.id_gwasanaeth GROUP BY c.id_cwsmer HAVING COUNT(DISTINCT g.id_gwasanaeth) = ( SELECT MAX(DISTINCT COUNT(DISTINCT g2.id_gwasanaeth)) FROM cwsmeriaid c2 JOIN cwsmeriaid_a_gwasanaethau ca2 ON c2.id_cwsmer = ca2.id_cwsmer JOIN rhyngweithiadau_cwsmer r2 ON ca2.id_cwsmeriaid_a_gwasanaethau = r2.id_cwsmeriaid_a_gwasanaeth JOIN gwasanaethau g2 ON r2.id_gwasanaeth = g2.id_g
SELECT c.manylion_cwsmer, COUNT(DISTINCT rg.id_gwasanaeth) AS nifer_wasanaethau FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer JOIN rhyngweithiadau_cwsmer rg ON ca.id_cwsmeriaid_a_gwasanaethau = rg.id_cwsmeriaid_a_gwasanaethau GROUP BY c.id_cwsmer, c.manylion_cwsmer HAVING COUNT(DISTINCT rg.id_gwasanaeth) = ( SELECT MAX(nifer_wasanaethau) FROM ( SELECT COUNT(DISTINCT rg.id_gwasanaeth) AS nifer_wasanaethau FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer JOIN rhyngweithiadau_cwsmer rg ON ca.id_cwsmeriaid_a_gwasanaethau = rg.id_cwsmeriaid_a_gwasanaethau GROUP BY
SELECT c.manylion_cwsmer FROM cwsmeriaid c LEFT JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer LEFT JOIN gwasanaethau g ON ca.id_gwasanaeth = g.id_gwasanaeth WHERE ca.id_cwsmeriaid_a_gwasanaethau IS NULL
SELECT c.manylion_cwsmer FROM cwsmeriaid c WHERE NOT EXISTS ( SELECT 1 FROM cwsmeriaid_a_gwasanaethau ca WHERE ca.id_cwsmer = c.id_cwsmer )
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer JOIN gwasanaethau g ON ca.id_gwasanaeth = g.id_gwasanaeth JOIN ( SELECT g.id_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau ca ON g.id_gwasanaeth = ca.id_gwasanaeth JOIN rhyngweithiadau_cwsmer r ON ca.id_cwsmeriaid_a_gwasanaethau = r.id_cwsmeriaid_a_gwasanaeth GROUP BY g.id_gwasanaeth HAVING COUNT(DISTINCT r.id_rhyngweithiad_cwsmer) = ( SELECT COUNT(DISTINCT r.id_rhyngweithiad_cwsmer) FROM rhyngweithiadau_cwsmer r2 JOIN cwsmeriaid_a_gwasanaethau ca2 ON r2.id_cwsmeriaid_a_gwasanaeth = ca2
SELECT c.manylion_cwsmer, COUNT(r.id_rhyngweithiad_cwsmer) AS defnyddiadau_leiaf FROM cwsmeriaid c JOIN rhyngweithiadau_cwsmer r ON c.id_cwsmer = r.id_cwsmer JOIN gwasanaethau g ON r.id_gwasanaeth = g.id_gwasanaeth GROUP BY c.id_cwsmer, c.manylion_cwsmer HAVING COUNT(r.id_rhyngweithiad_cwsmer) = ( SELECT MIN(COUNT(r2.id_rhyngweithiad_cwsmer)) FROM cwsmeriaid c2 JOIN rhyngweithiadau_cwsmer r2 ON c2.id_cwsmer = r2.id_cwsmer JOIN gwasanaethau g2 ON r2.id_gwasanaeth = g2.id_gwasanaeth WHERE g2.id_gwasanaeth = r.id_gwasanaeth ) ORDER BY defnyddiadau_leiaf
SELECT COUNT(DISTINCT c.id_cwsmer), COUNT(DISTINCT g.id_gwasanaeth) FROM cwsmeriaid_a_gwasanaethau c JOIN cwsmeriaid c ON c.id_cwsmer = c.id_cwsmer JOIN gwasanaethau g ON c.id_gwasanaeth = g.id_gwasanaeth GROUP BY c.id_cwsmer, g.id_gwasanaeth
SELECT COUNT(DISTINCT c.id_cwsmer) AS nifer_cwsmeriaid FROM cwsmeriaid_a_gwasanaethau c JOIN gwasanaethau g ON c.id_gwasanaeth = g.id_gwasanaeth
SELECT DISTINCT c.id_cwsmer FROM cwsmeriaid c WHERE c.manylion_cwsmer LIKE '%Kutch%'
SELECT c.manylion_cwsmer FROM cwsmeriaid c WHERE EXISTS ( SELECT 1 FROM cwsmeriaid_a_gwasanaethau ca WHERE ca.id_cwsmer = c.id_cwsmer AND c.manylion_cwsmer LIKE '%Kutch%' )
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau ca ON g.id_gwasanaeth = ca.id_gwasmeriaid_a_gwasanaethau JOIN rhyngweithiadau_cwsmer r ON ca.id_cwsmeriaid_a_gwasanaethau = r.id_cwsmeriaid_a_gwasanaethau WHERE ca.id_cwsmer IN ( SELECT id_cwsmer FROM cwsmeriaid WHERE manylion_cwsmer = 'Hardy Kutch' ) OR r.cod_statws = 'da'
SELECT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau ca ON g.id_gwasanaeth = ca.id_gwasanaeth JOIN rhyngweithiadau_cwsmer r ON ca.id_cwsmeriaid_a_gwasanaethau = r.id_cwsmeriaid_a_gwasanaeth WHERE EXISTS ( SELECT 1 FROM cwsmeriaid c WHERE c.manylion_cwsmer = 'Hardy Kutch' AND EXISTS ( SELECT 1 FROM cwsmeriaid_a_gwasanaethau ca2 JOIN rhyngweithiadau_cwsmer r2 ON ca2.id_cwsmeriaid_a_gwasanaethau = r2.id_cwsmeriaid_a_gwasanaeth WHERE ca2.id_cwsmer = c.id_cwsmer AND r2.cod_statws = 'da' AND g.id_gwasanaeth = r2.id_gwasanaeth ) )
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau ca ON g.id_gwasanaeth = ca.id_gwasmeriaid_a_gwasanaethau JOIN rhyngweithiadau_cwsmer r ON ca.id_cwsmeriaid_a_gwasanaeth = r.id_cwsmeriaid_a_gwasanaethau JOIN cwsmeriaid c ON ca.id_cwsmer = c.id_cwsmer WHERE c.manylion_cwsmer = 'Hardy Kutch' AND r.cod_statws = 'gwael'
SELECT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau ca ON g.id_gwasanaeth = ca.id_gwasmeriaid_a_gwasanaethau JOIN rhyngweithiadau_cwsmer r ON ca.id_cwsmeriaid_a_gwasanaethau = r.id_cwsmeriaid_a_gwasanaethau JOIN cwsmeriaid c ON r.id_cwsmer = c.id_cwsmer WHERE c.manylion_cwsmer = 'Hardy Kutch' AND r.cod_statws = 'gwael'
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN rhyngweithiadau_cwsmer r ON g.id_gwasanaeth = r.id_gwasanaeth JOIN sianeli s ON r.id_sianel = s.id_sianel WHERE s.manylion_sianel = '15 ij'
SELECT DISTINCT g.manylion_gwasanaeth FROM gwasanaethau g JOIN rhyngweithiadau_cwsmer r ON g.id_gwasanaeth = r.id_gwasanaeth JOIN sianeli s ON r.id_sianel = s.id_sianel WHERE s.manylion_sianel = '15 ij'
SELECT DISTINCT c.manylion_cwsmer FROM cwsmeriaid c JOIN rhyngweithiadau_cwsmer r ON c.id_cwsmer = r.id_cwsmer WHERE r.cod_statws = 'Sownd' AND EXISTS ( SELECT 1 FROM cwsmeriaid_a_gwasanaethau ca JOIN gwasanaethau g ON ca.id_gwasanaeth = g.id_gwasanaeth JOIN sianeli s ON r.id_sianel = s.id_sianel WHERE ca.id_cwsmer = c.id_cwsmer AND g.manylion_gwasanaeth = 'gwael' AND s.manylion_sianel = 'gwael' )
SELECT DISTINCT c.manylion_cwsmer FROM cwsmeriaid c JOIN rhyngweithiadau_cwsmer r ON c.id_cwsmer = r.id_cwsmer WHERE r.cod_statws = 'Sownd' AND EXISTS ( SELECT 1 FROM sianeli s JOIN rhyngweithiadau_cwsmer rc ON rc.id_sianel = s.id_sianel WHERE rc.id_cwsmer = c.id_cwsmer AND s.manylion_sianel LIKE '%gwael%' )
SELECT COUNT("id_platfform_integreiddio") AS "Brosiectau_Integreiddio_Llwyddiannus" FROM "platfform_integreiddio" WHERE "manylion_platfform_integreiddio" LIKE '%llwyddiannus%'
SELECT COUNT(*) FROM "platfform_integreiddio" WHERE "manylion_platfform_integreiddio" LIKE '%Llwyddiant%'
SELECT DISTINCT c.manylion_cwsmer FROM cwsmeriaid c JOIN rhyngweithiadau_cwsmer r ON c.id_cwsmer = r.id_cwsmer JOIN platfform_integreiddio p ON r.id_rhyngweithiad_cwsmer = p.id_rhyngweithiad_cwsmer WHERE p.manylion_platfform_integreiddio ILIKE '%aflwyddiannus%'
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN rhyngweithiadau_cwsmer r ON c.id_cwsmer = r.id_cwsmer JOIN platfform_integreiddio p ON r.id_rhyngweithiad_cwsmer = p.id_rhyngweithiad_cwsmer WHERE p.manylion_platfform_integreiddio = 'Methu'
SELECT g.manylion_gwasanaeth FROM gwasanaethau g LEFT JOIN cwsmeriaid_a_gwasanaethau ca ON g.id_gwasanaeth = ca.id_gwasanaeth LEFT JOIN cwsmeriaid c ON ca.id_cwsmer = c.id_cwsmer LEFT JOIN rhyngweithiadau_cwsmer r ON g.id_gwasanaeth = r.id_gwasanaeth WHERE ca.id_cwsmeriaid_a_gwasanaeth IS NULL OR c.id_cwsmer IS NULL
SELECT g.manylion_gwasanaeth FROM gwasanaethau g LEFT JOIN cwsmeriaid_a_gwasanaethau ca ON g.id_gwasanaeth = ca.id_gwasanaeth LEFT JOIN cwsmeriaid c ON ca.id_cwsmer = c.id_cwsmer WHERE ca.id_cwsmeriaid_a_gwasanaethau IS NULL
SELECT cod_math_haen_ddadansoddol, SUM(1) AS cyfrif_defnydd_cyfatebol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol
SELECT haen_ddadansoddol.cod_math_haen_ddadansoddol, COUNT(DISTINCT rhyngweithiadau_cwsmer.id_rhyngweithiad_cwsmer) AS gwaith_ddefnyddio FROM haen_ddadansoddol LEFT JOIN cwsmeriaid_a_gwasanaethau ON haen_ddadansoddol.id_cwsmeriaid_a_gwasanaethau = cwsmeriaid_a_gwasanaethau.id_cwsmeriaid_a_gwasanaethau LEFT JOIN rhyngweithiadau_cwsmer ON cwsmeriaid_a_gwasanaethau.id_cwsmeriaid_a_gwasanaethau = rhyngweithiadau_cwsmer.id_gwasanaeth GROUP BY haen_ddadansoddol.cod_math_haen_ddadansoddol
SELECT g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau ca ON g.id_gwasanaeth = ca.id_gwasanaeth JOIN haen_ddadansoddol h ON ca.id_cwsmeriaid_a_gwasanaethau = h.id_cwsmeriaid_a_gwasanaethau WHERE h.adnabod_patrymau LIKE '%anfodlon%'
SELECT g.manylion_gwasanaeth FROM gwasanaethau g JOIN rhyngweithiadau_cwsmer r ON g.id_gwasanaeth = r.id_gwasanaeth WHERE r.cod_statws = 'anfodlon'
SELECT COUNT(*) FROM cerbydau
SELECT COUNT(*) FROM cerbydau
SELECT enw FROM cerbydau ORDER BY blwyddyn_model
SELECT enw, blwyddyn_model FROM cerbydau ORDER BY blwyddyn_model ASC
SELECT DISTINCT "math_o_system_yriant" FROM "cerbydau"
SELECT DISTINCT "math_o_system_yriant" FROM "cerbydau"
SELECT c.enw, c.math_o_system_yriant, c.cost_flynyddol_tanwydd FROM cerbydau c WHERE c.blwyddyn_model IN (2013, 2014)
SELECT c.enw, c.math_o_system_yriant, h.cost_flynyddol_tanwydd FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau WHERE c.blwyddyn_model IN (2013, 2014)
SELECT DISTINCT "math_o_system_yriant" FROM "cerbydau" WHERE "blwyddyn_model" IN (2013, 2014)
SELECT DISTINCT "math_o_system_yriant" FROM "cerbydau" WHERE "blwyddyn_model" IN (2013, 2014)
SELECT "math_o_system_yriant", COUNT("id") AS "nifer_cerbydau" FROM "cerbydau" GROUP BY "math_o_system_yriant"
SELECT COUNT("id") AS count_cerbydau_per_system FROM cerbydau GROUP BY "math_o_system_yriant"
SELECT "math_o_system_yriant" FROM "cerbydau" WHERE "id" IN ( SELECT DISTINCT "id_cerbydau" FROM "hanes_rhentu" GROUP BY "id_cerbydau" ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT "math_o_system_yriant", COUNT(*) AS cyfres FROM "cerbydau" GROUP BY "math_o_system_yriant" ORDER BY cyfres DESC LIMIT 1
SELECT c.enw AS cerbyd_enw, MIN(h.cyfanswm_oriau) AS isafswm_gost, MAX(h.cyfanswm_oriau) AS uchafswm_gost, AVG(h.cyfanswm_oriau) AS cyfartaledd_gost FROM cerbydau c LEFT JOIN hanes_rhentu h ON c.id = h.id_cerbydau GROUP BY c.id, c.enw ORDER BY c.enw
SELECT c.enw AS cerbyd, MIN(h.cyfanswm_oriau) AS isafswm_cost, MAX(h.cyfanswm_oriau) AS uchafswm_cost, AVG(h.cyfanswm_oriau) AS cyfartaledd_cost FROM cerbydau c LEFT JOIN hanes_rhentu h ON c.id = h.id_cerbydau GROUP BY c.id, c.enw ORDER BY c.enw
SELECT c.enw, c.blwyddyn_model FROM cerbydau c WHERE c.cyfradd_economi_tanwydd_dinas <= c.cyfradd_economi_tanwydd_priffordd
SELECT c.enw, c.blwyddyn_model FROM cerbydau c WHERE c.cyfradd_economi_tanwydd_dinas <= c.cyfradd_economi_tanwydd_priffordd OR c.cyfradd_economi_tanwydd_dinas = c.cyfradd_economi_tanwydd_priffordd
SELECT c.math_o_system_yriant, ROUND(AVG(h.cyfanswm_oriau) / NULLIF(COUNT(h.id_cerbydau), 0), 2) AS cyfartaledd_gost_flynyddol FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau GROUP BY c.math_o_system_yriant HAVING COUNT(h.id_cerbydau) >= 2 ORDER BY c.math_o_system_yriant
SELECT c.enw AS cerbyd_enw, c.math_o_system_yriant, AVG(h.cost_flynyddol_tanwydd) AS cost_flynyddol_tanwydd_cyfartalog FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau GROUP BY c.id, c.enw, c.math_o_system_yriant HAVING COUNT(h.id_cerbydau) >= 2 ORDER BY c.math_o_system_yriant, cost_flynyddol_tanwydd_cyfartalog DESC
SELECT c.enw, c.oedran, c.credyd_aelodaeth FROM cwsmeriaid c
SELECT c.enw, c.oedran, c.credyd_aelodaeth FROM cwsmeriaid c
SELECT c.enw, c.oedran FROM cwsmeriaid c JOIN hanes_rhentu h ON c.id = h.id_cwsmer JOIN gostyngiad g ON h.id_gostyngiad = g.id WHERE g.credyd_aelodaeth = (SELECT MAX(credyd_aelodaeth) FROM gostyngiad)
SELECT c.enw, c.oedran FROM cwsmeriaid c JOIN hanes_rhentu h ON c.id = h.id_cwsmer JOIN gostyngiad g ON h.id_gostyngiad = g.id WHERE g.credyd_aelodaeth = (SELECT MAX(credyd_aelodaeth) FROM gostyngiad)
SELECT AVG(oedran) AS cyfartaledd_oedran FROM cwsmeriaid WHERE credyd_aelodaeth > (SELECT AVG(credyd_aelodaeth) FROM cwsmeriaid)
SELECT AVG(cwsmeriaid.oedran) AS avg_age FROM cwsmeriaid WHERE oedran > (SELECT AVG(credyd_aelodaeth) FROM gostyngiad) AND id IN (SELECT id_cwsmer FROM hanes_rhentu)
SELECT g.id, g.enw, g.credyd_aelodaeth FROM gostyngiad g
SELECT id, enw, credyd_aelodaeth FROM gostyngiad
SELECT c.enw AS cerbyd_enw, hr.cyfanswm_oriau FROM hanes_rhentu hr JOIN cerbydau c ON hr.id_cerbydau = c.id GROUP BY c.enw, hr.cyfanswm_oriau ORDER BY c.enw
SELECT c.enw AS cerbyd_enw, hr.cyfanswm_oriau FROM hanes_rhentu hr JOIN cerbydau c ON hr.id_cerbydau = c.id GROUP BY c.enw, hr.cyfanswm_oriau ORDER BY c.enw
SELECT c.enw FROM cerbydau c LEFT JOIN hanes_rhentu h ON c.id = h.id_cerbydau WHERE h.id IS NULL
SELECT c.enw FROM cerbydau c LEFT JOIN hanes_rhentu h ON c.id = h.id_cerbydau WHERE h.id IS NULL
SELECT c.enw FROM cwsmeriaid c JOIN hanes_rhentu h ON c.id = h.id_cwsmer GROUP BY c.id, c.enw HAVING COUNT(h.id) >= 2
SELECT c.enw FROM cwsmeriaid c JOIN hanes_rhentu h ON c.id = h.id_cwsmer GROUP BY c.id, c.enw HAVING COUNT(h.id) >= 2
SELECT c.enw, c.blwyddyn_model FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau GROUP BY c.id, c.enw, c.blwyddyn_model HAVING COUNT(h.id) = (SELECT MAX(COUNT(1)) FROM hanes_rhentu)
SELECT c.enw, c.blwyddyn_model FROM hanes_rhentu h JOIN cerbydau c ON h.id_cerbydau = c.id JOIN ( SELECT id_cerbydau, COUNT(*) AS nifer_rentu FROM hanes_rhentu GROUP BY id_cerbydau ORDER BY nifer_rentu DESC LIMIT 1 ) max_rentus ON h.id_cerbydau = max_rentus.id_cerbydau
SELECT c.enw FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau ORDER BY h.cyfanswm_oriau DESC
SELECT c.enw, h.cyfanswm_oriau FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau ORDER BY h.cyfanswm_oriau DESC
SELECT g.enw FROM gostyngiad g JOIN hanes_rhentu h ON g.id = h.id_gostyngiad GROUP BY g.id, g.enw HAVING COUNT(h.id) = (SELECT MAX(COUNT(*) AS max_count) FROM hanes_rhentu)
SELECT g.enw FROM gostyngiad g JOIN hanes_rhentu h ON g.id = h.id_gostyngiad GROUP BY g.id, g.enw HAVING COUNT(h.id) = (SELECT MAX(COUNT(1)) FROM hanes_rhentu)
SELECT c.enw, c.math_o_system_yriant FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau WHERE h.cyfanswm_oriau > 30
SELECT c.enw, c.math_o_system_yriant FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau WHERE EXISTS ( SELECT 1 FROM hanes_rhentu h2 WHERE h2.id_cerbydau = c.id AND h2.cyfanswm_oriau > 30 )
SELECT c.enw, AVG(c.cyfradd_economi_tanwydd_dinas) AS cyfradd_dinas, AVG(c.cyfradd_economi_tanwydd_priffordd) AS cyfradd_priffordd FROM cerbydau c GROUP BY c.enw
SELECT c.enw AS "cerbyd_enw", AVG(c.cyfradd_economi_tanwydd_dinas) AS "cyfradd_economi_dinas", AVG(c.cyfradd_economi_tanwydd_priffordd) AS "cyfradd_economi_priffordd" FROM cerbydau c GROUP BY c.enw
SELECT SUM(swm_benthyciad) AS swm_cyfartalog_benthyciad FROM benthyciadau_myfyriwr
SELECT SUM(swm_benthyciad) AS swm_cyfartalog_benthyciad FROM benthyciadau_myfyriwr
SELECT m.id_myfyriwr, m.data_bywgraffyddol FROM myfyrwyr m JOIN dosbarthiadau d ON m.id_myfyriwr = d.id_myfyriwr JOIN cadwn_ol c ON m.id_myfyriwr = c.id_myfyriwr GROUP BY m.id_myfyriwr HAVING COUNT(d.id_dosbarth) >= 2 AND SUM(CASE WHEN c.dyddiad_ac_amser_dechrau_cadwn_ol IS NOT NULL THEN 1 ELSE 0 END) < 2
SELECT m.id_myfyriwr, m.data_bywgraffyddol FROM myfyrwyr m WHERE ( SELECT COUNT(*) FROM dosbarthiadau d WHERE d.id_myfyriwr = m.id_myfyriwr ) NOT BETWEEN 2 AND INFINITY AND ( SELECT COUNT(*) FROM cadwn_ol c WHERE c.id_myfyriwr = m.id_myfyriwr AND c.dyddiad_ac_amser_dechrau_cadwn_ol <= CURRENT_TIME AND c.dyddiad_ac_amser_gorffen_cadwn_ol >= CURRENT_TIME ) BETWEEN 0 AND 1
SELECT a.manylion_athro FROM athrawon a WHERE EXISTS ( SELECT 1 FROM dosbarthiau d WHERE d.id_athro = a.id_athro AND d.manylion_dosbarth LIKE '%data%' AND NOT EXISTS ( SELECT 1 FROM dosbarthiau d2 WHERE d2.id_athro = a.id_athro AND d2.manylion_dosbarth LIKE '%rhwyd%' ) )
SELECT a.manylion_athro FROM athrawon a WHERE NOT EXISTS ( SELECT 1 FROM dosbarthiadau d WHERE d.id_athro = a.id_athro AND d.manylion_dosbarth LIKE '%data%' ) AND EXISTS ( SELECT 1 FROM dosbarthiadau d WHERE d.id_athro = a.id_athro AND d.manylion_dosbarth LIKE '%rhwyd%' )
SELECT m.data_bywgraffyddol, c.dyddiad_ac_amser_dechrau_cadwn_ol, b.dyddiad_benthyciad FROM myfyrwyr m LEFT JOIN cadwn_ol c ON m.id_myfyriwr = c.id_myfyriwr AND c.dyddiad_ac_amser_dechrau_cadwn_ol <= (SELECT MAX(dyddiad_benthyciad) FROM benthyciadau_myfyriwr WHERE id_myfyriwr = m.id_myfyriwr) LEFT JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr WHERE c.id_cadwn_ol IS NULL OR b.dyddiad_benthyciad IS NULL
SELECT m.data_bywgraffyddol FROM myfyrwyr m WHERE NOT EXISTS ( SELECT 1 FROM cadwn_ol c WHERE c.id_myfyriwr = m.id_myfyriwr ) AND NOT EXISTS ( SELECT 1 FROM benthyciadau_myfyriwr b WHERE b.id_myfyriwr = m.id_myfyriwr )
SELECT b.swm_benthyciad, b.dyddiad_benthyciad FROM benthyciadau_myfyriwr b JOIN myfyrwyr m ON b.id_myfyriwr = m.id_myfyriwr JOIN cyflawniadau c ON m.id_myfyriwr = c.id_myfyriwr GROUP BY b.id_benthyciad_myfyriwr, b.swm_benthyciad, b.dyddiad_benthyciad HAVING COUNT(c.id_cyflawniad) >= 2 ORDER BY b.dyddiad_benthyciad DESC
SELECT b.swm_benthyciad, b.dyddiad_benthyciad FROM benthyciadau_myfyriwr b JOIN myfyrwyr m ON b.id_myfyriwr = m.id_myfyriwr WHERE EXISTS ( SELECT 1 FROM cyflawniadau c WHERE c.id_myfyriwr = b.id_myfyriwr ) AND EXISTS ( SELECT 1 FROM cyflawniadau c2 WHERE c2.id_myfyriwr = b.id_myfyriwr AND c2.id_cyflawniad != c.id_cyflawniad ) ORDER BY b.id_myfyriwr
SELECT a.id_athro, a.manylion_athro, (SELECT COUNT(*) FROM dosbarthiadau d JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr WHERE d.id_athro = a.id_athro) AS nifer_cyrsiau FROM athrawon a ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT a.id_athro, a.manylion_athro FROM dosbarthiadau d JOIN athrawon a ON d.id_athro = a.id_athro GROUP BY a.id_athro, a.manylion_athro HAVING COUNT(d.id_myfyriwr) = ( SELECT MAX(COUNT(d2.id_myfyriwr)) FROM dosbarthiadau d2 JOIN athrawon a2 ON d2.id_athro = a2.id_athro GROUP BY a2.id_athro )
SELECT DISTINCT c.disgrifiad_math_cadwn_ol FROM math_cadwn_ol_cyfeirio c JOIN cadwn_ol co ON c.cod_math_cadwn_ol = co.cod_math_cadwn_ol WHERE co.dyddiad_ac_amser_dechrau_cadwn_ol > '1900-01-01'
SELECT "disgrifiad_math_cadwn_ol" AS "Disgrifiad Sesiwn Cadw'n Ôl" FROM "math_cadwn_ol_cyfeirio" JOIN "cadwn_ol" ON "math_cadwn_ol_cyfeirio"."cod_math_cadwn_ol" = "cadwn_ol"."cod_math_cadwn_ol" WHERE "dyddiad_ac_amser_dechrau_cadwn_ol" > "dyddiad_ac_amser_gorffen_cadwn_ol"
SELECT m.manylion_myfyriwr, c.disgrifiad_math_cyfeiriad FROM myfyrwyr m JOIN cyfeiriadau_myfyrwyr cm ON m.id_myfyriwr = cm.id_myfyriwr JOIN mathau_cyfeiriad_cyfeirio mc ON cm.cod_math_cyfeiriad = mc.cod_math_cyfeiriad WHERE cm.id_cyfeiriad IS NULL AND cm.dyddiad_o IS NOT NULL AND cm.dyddiad_tan IS NOT NULL
SELECT m.manylion_myfyriwr, c.disgrifiad_math_cyfeiriad FROM myfyrwyr m JOIN cyfeiriadau_myfyrwyr cm ON m.id_myfyriwr = cm.id_myfyriwr JOIN mathau_cyfeiriad_cyfeirio mc ON cm.cod_math_cyfeiriad = mc.cod_math_cyfeiriad ORDER BY m.id_myfyriwr
SELECT c.manylion_cyfeiriad, m.data_bywgraffyddol FROM cyfeiriadau c JOIN cyfeiriadau_myfyrwyr cm ON c.id_cyfeiriad = cm.id_cyfeiriad JOIN myfyrwyr m ON cm.id_myfyriwr = m.id_myfyriwr
SELECT c.manylion_cyfeiriad, m.data_bywgraffyddol FROM cyfeiriadau c JOIN myfyrwyr m ON c.id_cyfeiriad IS NULL OR EXISTS ( SELECT 1 FROM cyfeiriadau_myfyrwyr cm WHERE cm.id_cyfeiriad = c.id_cyfeiriad AND cm.id_myfyriwr = m.id_myfyriwr )
SELECT m.data_bywgraffyddol, t.dyddiad_trawsgrifiad FROM myfyrwyr m JOIN trawsgrifiadau t ON m.id_myfyriwr = t.id_myfyriwr
SELECT m.data_bywgraffyddol, t.dyddiad_trawsgrifiad FROM myfyrwyr m JOIN trawsgrifiadau t ON m.id_myfyriwr = t.id_myfyriwr
SELECT COUNT(DISTINCT m.id_myfyriwr) AS "Faint o fyfyrwyr", m.manylion_myfyriwr AS "Fanylion y canlyniad" FROM monitro_ymddygiad m GROUP BY m.id_myfyriwr, m.manylion_myfyriwr ORDER BY COUNT(DISTINCT m.id_myfyriwr) DESC LIMIT 1
SELECT "manylion_monitro_ymddygiad", COUNT("id_monitro_ymddygiad") AS cyfrif_mor_afonol FROM "monitro_ymddygiad" GROUP BY "manylion_monitro_ymddygiad" ORDER BY COUNT("id_monitro_ymddygiad") DESC LIMIT 1
SELECT m.data_bywgraffyddol, m.manylion_myfyriwr FROM myfyrwyr m WHERE EXISTS ( SELECT 1 FROM monitro_ymddygiad m WHERE m.id_myfyriwr = m.id_myfyriwr GROUP BY m.id_myfyriwr HAVING COUNT(DISTINCT m.manylion_monitro_ymddygiad) = 1 AND SUM(CASE WHEN m.manylion_monitro_ymddygiad IS NOT NULL THEN 1 ELSE 0 END) > 3 )
SELECT m.manylion_myfyriwr, m.data_bywgraffyddol, COUNT(DISTINCT c.id_cyfeiriad_myfyriwr) AS cyfres_cyfeiriad FROM myfyrwyr m LEFT JOIN cyfeiriadau_myfyrwyr c ON m.id_myfyriwr = c.id_myfyriwr GROUP BY m.id_myfyriwr, m.manylion_myfyriwr, m.data_bywgraffyddol HAVING COUNT(DISTINCT c.id_cyfeiriad_myfyriwr) >= 3 UNION ALL SELECT m.manylion_myfyriwr, m.data_bywgraffyddol, 'monitro ymddygiad' AS activity_type FROM myfyrwyr m JOIN monitro_ymddygiad mo ON m.id_myfyriwr = mo.id_myfyriwr GROUP BY m.id_myfyriwr, m.manylion_myfyriwr, m.data_bywgraffyddol ORDER BY COUNT(DISTINCT CASE
SELECT m.data_bywgraffyddol FROM myfyrwyr m WHERE m.id_myfyriwr IN ( SELECT id_myfyriwr FROM monitro_ymddygiad GROUP BY id_myfyriwr HAVING COUNT(DISTINCT manylion_monitro_ymddygiad) = 1 )
SELECT m.data_bywgraffyddol FROM myfyrwyr m JOIN monitro_ymddygiad m ON m.id_myfyriwr = m.id_myfyriwr GROUP BY m.id_myfyriwr HAVING COUNT(m.id_myfyriwr) = (SELECT MAX(COUNT(id_myfyriwr)) FROM monitro_ymddygiad)
SELECT m.data_bywgraffyddol, d.dyddiad_digwyddiad FROM myfyrwyr m JOIN digwyddiadau_myfyriwr d ON m.id_myfyriwr = d.id_myfyriwr ORDER BY m.id_myfyriwr, d.dyddiad_digwyddiad
SELECT m.data_bywgraffyddol, d.dyddiad_digwyddiad FROM myfyrwyr m JOIN digwyddiadau_myfyriwr d ON m.id_myfyriwr = d.id_myfyriwr
SELECT COUNT(DISTINCT d.id_myfyriwr) AS nifer_fyfyrwyr, m.disgrifiad_math_digwyddiad, d.dyddiad_digwyddiad FROM digwyddiadau_myfyriwr d JOIN mathau_digwyddiad_cyfeirio m ON d.cod_math_digwyddiad = m.cod_math_digwyddiad GROUP BY d.id_myfyriwr, m.disgrifiad_math_digwyddiad ORDER BY COUNT(DISTINCT d.id_myfyriwr) DESC LIMIT 1
WITH myfyrwyr_agored AS ( SELECT id_myfyriwr FROM dosbarthiadau GROUP BY id_myfyriwr HAVING COUNT(id_myfyriwr) = (SELECT MAX(swm_benthyciad) FROM benthyciadau_myfyriwr) ), math_digwyddiad_most_popular AS ( SELECT cod_math_digwyddiad, disgrifiad_math_digwyddiad FROM mathau_digwyddiad_cyfeirio JOIN digwyddiadau_myfyriwr ON mathau_digwyddiad_cyfeirio.cod_math_digwyddiad = digwyddiadau_myfyriwr.cod_math_digwyddiad JOIN myfyrwyr_agored ON digwyddiadau_myfyriwr.id_myfyriwr = myfyrwyr_agored.id_myfyriwr GROUP BY cod_math_digwyddiad, disgrifiad_math_digwyddiad ORDER BY SUM(CASE WHEN id_myfyriwr IN (SELECT id_myfyriwr FROM dosbarthiadau) THEN
SELECT c.disgrifiad_math_cyflawniad, cy.cod_math_cyflawniad, cy.dyddiad_cyflawniad, cy.manylion_cyflawniad, cy.manylion_eraill FROM cyflawniadau cy JOIN math_cyflawniad_cyfeirio c ON cy.cod_math_cyflawniad = c.cod_math_cyflawniad ORDER BY cy.dyddiad_cyflawniad
SELECT c.disgrifiad_math_cyflawniad, m.manylion_cyflawniad FROM math_cyflawniad_cyfeirio c JOIN cyflawniadau m ON c.cod_math_cyflawniad = m.cod_math_cyflawniad ORDER BY m.id_cyflawniad
SELECT COUNT(DISTINCT a.id_athro) AS "Faint o athrawon" FROM dosbarthiadau d JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr LEFT JOIN cyflawniadau c ON d.id_myfyriwr = c.id_myfyriwr WHERE c.id_cyflawniad IS NULL
SELECT COUNT(DISTINCT a.id_athro) AS nifer_athrawon FROM dosbarthiadau d JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr LEFT JOIN cyflawniadau c ON d.id_myfyriwr = c.id_myfyriwr AND c.dyddiad_cyflawniad > '1900-01-01' WHERE c.id_cyflawniad IS NULL
SELECT "dyddiad_trawsgrifiad", "manylion_trawsgrifiad" FROM "trawsgrifiadau"
SELECT t.id_trawsgrifiad, t.dyddiad_trawsgrifiad, t.manylion_trawsgrifiad FROM trawsgrifiadau t ORDER BY t.dyddiad_trawsgrifiad
SELECT cod_math_cyflawniad, manylion_cyflawniad, dyddiad_cyflawniad FROM cyflawniadau ORDER BY dyddiad_cyflawniad
SELECT c.disgrifiad_math_cyflawniad AS "cod_math", m.manylion_cyflawniad AS "manylion", d.dyddiad_cyflawniad AS "dyddiad" FROM math_cyflawniad_cyfeirio c JOIN cyflawniadau d ON c.cod_math_cyflawniad = d.cod_math_cyflawniad ORDER BY d.id_cyflawniad
SELECT "dyddiad_ac_amser_dechrau_cadwn_ol" AS "Amser Dechrau", "dyddiad_ac_amser_gorffen_cadwn_ol" AS "Amser Gorffen" FROM "cadwn_ol" ORDER BY "id_myfyriwr"
SELECT "dyddiad_ac_amser_dechrau_cadwn_ol" AS "Amser Dechrau", "dyddiad_ac_amser_gorffen_cadwn_ol" AS "Amser Gorffen" FROM "cadwn_ol" ORDER BY "id_cadwn_ol"
SELECT "manylion_myfyriwr" FROM "myfyrwyr" WHERE "manylion_myfyriwr" LIKE '%Suite%'
SELECT m.data_bywgraffyddol FROM myfyrwyr m WHERE m.manylion_myfyriwr LIKE '%Suite%'
SELECT a.manylion_athro, m.manylion_myfyriwr FROM dosbarthiadau d JOIN athrawon a ON d.id_athro = a.id_athro JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr GROUP BY a.manylion_athro, m.manylion_myfyriwr
SELECT a.manylion_athro AS "manylion_athro", m.manylion_myfyriwr AS "manylion_myfyriwr" FROM dosbarthiadau d JOIN athrawon a ON d.id_athro = a.id_athro JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr GROUP BY a.id_athro, m.id_myfyriwr
WITH max_maths_per_teacher AS ( SELECT a.id_athro, COUNT(DISTINCT d.cod_math_digwyddiad) AS nifer_mathau FROM dosbarthiadau d JOIN athrawon a ON d.id_athro = a.id_athro GROUP BY a.id_athro ORDER BY nifer_mathau DESC LIMIT 1 ), top_teacher AS ( SELECT a.id_athro, a.manylion_athro FROM dosbarthiadau d JOIN athrawon a ON d.id_athro = a.id_athro JOIN digwyddiadau_myfyriwr dm ON d.id_myfyriwr = dm.id_myfyriwr AND d.id_athro = dm.id_athro JOIN mathau_digwyddiad_cyfeirio m ON dm.cod_math_digwyddiad = m.cod_math_digwyddiad GROUP BY a.id_athro, a.manylion_ath
SELECT a.id_athro, COUNT(d.id_dosbarth) AS nifer_cyrsiau FROM athrawon a LEFT JOIN dosbarthiadau d ON a.id_athro = d.id_athro GROUP BY a.id_athro ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT m.id_myfyriwr, COUNT(c.id_cyfeiriad_myfyriwr) AS nifer_cyrsiau FROM myfyrwyr m LEFT JOIN cyfeiriadau_myfyrwyr c ON m.id_myfyriwr = c.id_myfyriwr GROUP BY m.id_myfyriwr ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT m.id_myfyriwr, COUNT(c.id_cyfeiriad_myfyriwr) AS nifer_cyrsiau FROM myfyrwyr m LEFT JOIN cyfeiriadau_myfyrwyr c ON m.id_myfyriwr = c.id_myfyriwr GROUP BY m.id_myfyriwr ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT m.id_myfyriwr, m.manylion_myfyriwr FROM dosbarthiadau d JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr WHERE d.id_athro IN ( SELECT id_athro FROM dosbarthiadau GROUP BY id_athro HAVING COUNT(DISTINCT cod_math_cyflawniad) = ( SELECT COUNT(DISTINCT cod_math_cyflawniad) FROM math_cyflawniad_cyfeirio ) AND COUNT(DISTINCT cod_math_cadwn_ol) = ( SELECT COUNT(DISTINCT cod_math_cadwn_ol) FROM math_cadwn_ol_cyfeirio ) )
SELECT m.id_myfyriwr, m.manylion_myfyriwr FROM myfyrwyr m JOIN dosbarthiadau d ON m.id_myfyriwr = d.id_myfyriwr WHERE d.id_athro IN ( SELECT id_athro FROM dosbarthiadau GROUP BY id_athro HAVING COUNT(DISTINCT cod_math_cyflawniad) = 2 -- Adjust if you need to track specific math codes )
SELECT DISTINCT cod_math_cadwn_ol, disgrifiad_math_cadwn_ol FROM math_cadwn_ol_cyfeirio ORDER BY (SELECT COUNT(*) FROM cadwn_ol WHERE cod_math_cadwn_ol = cadwn_ol.cod_math_cadwn_ol) ASC LIMIT 1
SELECT "disgrifiad_math_cadwn_ol", COUNT(*) AS cyfres_cadwn FROM "cadwn_ol" GROUP BY "disgrifiad_math_cadwn_ol" ORDER BY COUNT(*) ASC LIMIT 1
SELECT m.data_bywgraffyddol, b.swm_benthyciad FROM myfyrwyr m JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr WHERE b.swm_benthyciad > ( SELECT AVG(swm_benthyciad) FROM benthyciadau_myfyriwr ) ORDER BY b.swm_benthyciad DESC
SELECT m.data_bywgraffyddol, m.manylion_myfyriwr FROM myfyrwyr m JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr WHERE b.swm_benthyciad > ( SELECT AVG(swm_benthyciad) FROM benthyciadau_myfyriwr )
SELECT MIN("dyddiad_benthyciad") AS "dyddiad_cynharaf" FROM "benthyciadau_myfyriwr"
SELECT MIN("dyddiad_benthyciad") AS ddyddiad_cynharaf FROM "benthyciadau_myfyriwr"
SELECT m.data_bywgraffyddol FROM myfyrwyr m JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr WHERE b.swm_benthyciad = (SELECT MIN(swm_benthyciad) FROM benthyciadau_myfyriwr)
SELECT manylion_myfyriwr FROM myfyrwyr WHERE id_myfyriwr IN ( SELECT id_myfyriwr FROM benthyciadau_myfyriwr ORDER BY swm_benthyciad ASC LIMIT 1 )
SELECT t.dyddiad_trawsgrifiad FROM trawsgrifiadau t JOIN benthyciadau_myfyriwr b ON t.id_myfyriwr = b.id_myfyriwr WHERE b.swm_benthyciad = (SELECT MAX(b.swm_benthyciad) FROM benthyciadau_myfyriwr b)
SELECT t.dyddiad_trawsgrifiad FROM trawsgrifiadau t JOIN benthyciadau_myfyriwr b ON t.id_myfyriwr = b.id_myfyriwr JOIN myfyrwyr m ON t.id_myfyriwr = m.id_myfyriwr WHERE b.swm_benthyciad = (SELECT MAX(b.swm_benthyciad) FROM benthyciadau_myfyriwr b)
SELECT a.manylion_athro FROM dosbarthiadau d JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr JOIN athrawon a ON d.id_athro = a.id_athro JOIN trawsgrifiadau t ON m.id_myfyriwr = t.id_myfyriwr WHERE t.id_trawsgrifiad = ( SELECT id_trawsgrifiad FROM trawsgrifiadau WHERE id_myfyriwr = m.id_myfyriwr ORDER BY dyddiad_trawsgrifiad ASC LIMIT 1 )
SELECT a.manylion_athro FROM athrawon a JOIN dosbarthiadau d ON a.id_athro = d.id_athro JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr JOIN trawsgrifiadau t ON m.id_myfyriwr = t.id_myfyriwr WHERE t.dyddiad_trawsgrifiad = (SELECT MIN(t2.dyddiad_trawsgrifiad) FROM trawsgrifiadau t2 WHERE t2.id_myfyriwr = t.id_myfyriwr)
SELECT m.id_myfyriwr, SUM(b.swm_benthyciad) AS cyfanswm_benthyciad FROM myfyrwyr m LEFT JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr GROUP BY m.id_myfyriwr ORDER BY m.id_myfyriwr
SELECT m.id_myfyriwr, SUM(b.swm_benthyciad) AS cyfanswm_benthyciad FROM myfyrwyr m LEFT JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr GROUP BY m.id_myfyriwr ORDER BY m.id_myfyriwr
SELECT m.id_myfyriwr, m.data_bywgraffyddol, COUNT(d.id_dosbarth) AS cyfrif_cyrsiau FROM myfyrwyr m LEFT JOIN dosbarthiadau d ON m.id_myfyriwr = d.id_myfyriwr GROUP BY m.id_myfyriwr, m.data_bywgraffyddol ORDER BY cyfrif_cyrsiau DESC
SELECT m.id_myfyriwr, m.data_bywgraffyddol, COUNT(d.id_dosbarth) AS nifer_y_cyrsiau FROM myfyrwyr m LEFT JOIN dosbarthiadau d ON m.id_myfyriwr = d.id_myfyriwr GROUP BY m.id_myfyriwr, m.data_bywgraffyddol ORDER BY m.id_myfyriwr
SELECT COUNT(DISTINCT id_myfyriwr) AS num_students FROM cadwn_ol
SELECT COUNT(DISTINCT id_myfyriwr) FROM cadwn_ol
SELECT cod_math_cyfeiriad, disgrifiad_math_cyfeiriad FROM mathau_cyfeiriad_cyfeirio JOIN cyfeiriadau_myfyrwyr ON mathau_cyfeiriad_cyfeirio.cod_math_cyfeiriad = cyfeiriadau_myfyrwyr.cod_math_cyfeiriad GROUP BY cod_math_cyfeiriad, disgrifiad_math_cyfeiriad ORDER BY COUNT(*) DESC LIMIT 1
SELECT "disgrifiad_math_cyfeiriad" AS "Math o Gyfeiriad" FROM "mathau_cyfeiriad_cyfeirio" ORDER BY "disgrifiad_math_cyfeiriad" ASC LIMIT 1
SELECT m.data_bywgraffyddol FROM myfyrwyr m WHERE NOT EXISTS ( SELECT 1 FROM benthyciadau_myfyriwr b WHERE b.id_myfyriwr = m.id_myfyriwr AND b.swm_benthyciad > 0 ) AND EXISTS ( SELECT 1 FROM digwyddiadau_myfyriwr d WHERE d.id_myfyriwr = m.id_myfyriwr )
SELECT m.data_bywgraffyddol FROM myfyrwyr m WHERE m.id_myfyriwr NOT IN ( SELECT b.id_myfyriwr FROM benthyciadau_myfyriwr b WHERE b.dyddiad_benthyciad IS NOT NULL ) AND m.id_myfyriwr IN ( SELECT d.id_myfyriwr FROM digwyddiadau_myfyriwr d WHERE d.dyddiad_digwyddiad IS NOT NULL )
SELECT c.dyddiad_o, c.dyddiad_tan FROM cyfeiriadau_myfyrwyr c JOIN myfyrwyr m ON c.id_myfyriwr = m.id_myfyriwr JOIN trawsgrifiadau t ON m.id_myfyriwr = t.id_myfyriwr WHERE t.id_myfyriwr IN ( SELECT id_myfyriwr FROM trawsgrifiadau GROUP BY id_myfyriwr HAVING COUNT(*) = 2 )
SELECT c.dyddiad_o AS "Amser Dechrau Cyfeiriad", c.dyddiad_tan AS "Amser Gorffen Cyfeiriad" FROM cyfeiriadau_myfyrwyr c JOIN myfyrwyr m ON c.id_myfyriwr = m.id_myfyriwr JOIN trawsgrifiadau t ON m.id_myfyriwr = t.id_myfyriwr WHERE t.id_trawsgrifiad IN ( SELECT id_trawsgrifiad FROM trawsgrifiadau GROUP BY id_trawsgrifiad HAVING COUNT(DISTINCT id_myfyriwr) = 2 )
SELECT MIN("dyddiad_ac_amser_dechrau_cadwn_ol") AS "Pryd y dechreuodd yr holl sesiynau cadw'n ôl" FROM "cadwn_ol"
SELECT "dyddiad_ac_amser_dechrau_cadwn_ol" AS "dyddiad_dechrau" FROM "cadwn_ol" ORDER BY "dyddiad_ac_amser_dechrau_cadwn_ol" DESC LIMIT 1
SELECT DISTINCT awdur.enw FROM llyfr_awdur JOIN awdur ON llyfr_awdur.awdur = awdur.id_awdur
SELECT awdur.enw FROM awdur
SELECT "enw", "cyfeiriad" FROM "cleient"
SELECT "enw", "cyfeiriad" FROM "cleient"
SELECT l.teitl, l.isbn, l.pris_gwerthu FROM llyfr l
SELECT l.teitl, l.isbn, l.pris_gwerthu FROM llyfr l
SELECT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn WHERE al.swm > 0
SELECT COUNT(*) AS nifer_llyfrau FROM llyfr
SELECT awdur.enw FROM awdur WHERE awdur.id_awdur IN ( SELECT DISTINCT llyfr_awdur.awdur FROM llyfr_awdur JOIN llyfr ON llyfr_awdur.isbn = llyfr.isbn WHERE llyfr.pris_gwerthu IS NOT NULL )
SELECT COUNT(DISTINCT awdur.id_awdur) AS nifer_awdur FROM llyfr_awdur JOIN awdur ON llyfr_awdur.awdur = awdur.id_awdur
SELECT COUNT("id_cleient") AS "Number_of_clients" FROM "cleient"
SELECT COUNT(*) FROM "cleient"
SELECT enw, cyfeiriad FROM cleient ORDER BY enw
SELECT enw, cyfeiriad FROM cleient ORDER BY id_cleient
SELECT l.teitl AS "Teitl y Llyfr", a.enw AS "Enw y Golygydd" FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur
SELECT l.teitl, a.enw FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur
SELECT DISTINCT a.id_archeb, c.id_cleient, c.enw FROM archebion a JOIN cleient c ON a.id_cleient = c.id_cleient
SELECT DISTINCT a.id_archeb, c.enw FROM archebion a JOIN cleient c ON a.id_cleient = c.id_cleient WHERE a.id_cleient IN ( SELECT id_cleient FROM archebion GROUP BY id_cleient HAVING COUNT(DISTINCT a.id_archeb) = (SELECT COUNT(*) FROM archebion) )
SELECT awdur.enw, COUNT(DISTINCT a.isbn) AS nifer_llyfrau FROM awdur JOIN llyfr_awdur a ON awdur.id_awdur = a.awdur JOIN llyfr l ON a.isbn = l.isbn GROUP BY awdur.id_awdur, awdur.enw ORDER BY nifer_llyfrau DESC
SELECT DISTINCT a.enw, COUNT(l.isbn) AS faint_lyfrau FROM awdur a LEFT JOIN llyfr_awdur la ON a.id_awdur = la.awdur LEFT JOIN llyfr l ON la.isbn = l.isbn GROUP BY a.enw
SELECT l.isbn, SUM(a.swm) AS nifer_archebion FROM llyfr l LEFT JOIN archeb_lyfrau a ON l.isbn = a.isbn GROUP BY l.isbn
SELECT l.isbn, COUNT(DISTINCT a.archb_lyfrau.id_archeb) AS "Gwaith Archebu" FROM llyfr l LEFT JOIN archeb_lyfrau a ON l.isbn = a.isbn GROUP BY l.isbn
SELECT l.isbn, SUM(a.swm) AS cyfanswm_swm FROM llyfr l LEFT JOIN archeb_lyfrau a ON l.isbn = a.isbn GROUP BY l.isbn
SELECT l.isbn, l.teitl, SUM(a.swm) AS cyfanswm_swm FROM llyfr l LEFT JOIN archeb_lyfrau a ON l.isbn = a.isbn GROUP BY l.isbn, l.teitl
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON la.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb GROUP BY l.isbn, l.teitl HAVING COUNT(a.id_archeb) = (SELECT MAX(swm) FROM archeb_lyfrau)
SELECT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn GROUP BY l.isbn, l.teitl HAVING SUM(al.swm) = (SELECT MAX(SUM(swm)) FROM archeb_lyfrau)
SELECT l.teitl, l.pris_prynu FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient GROUP BY l.isbn, l.teitl HAVING SUM(al.swm) = (SELECT MAX(SUM(swm)) FROM archeb_lyfrau) ORDER BY l.pris_prynu DESC LIMIT 1
SELECT l.teitl, l.pris_prynu FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN (SELECT id_archeb, SUM(swm) as swm_total FROM archeb_lyfrau GROUP BY id_archeb ORDER BY swm_total DESC LIMIT 1) max_archeb ON a.id_archeb = max_archeb.id_archeb JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur ON la.awdur = awdur.id_awdur WHERE la.awdur = ( SELECT awdur.id_awdur FROM llyfr_awdur la2 JOIN llyfr l2 ON la2.isbn = l2.isbn WHERE l2.isbn = ( SELECT al.isbn FROM archeb_lyfrau al JOIN archebion a ON al.id_archeb = a.id_archeb WHERE a.id_archeb =
SELECT l.teitl, a.dyddiad_archeb FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb
SELECT DISTINCT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn WHERE al.id_archeb IN ( SELECT id_archeb FROM archebion WHERE dyddiad_dod_i_ben >= datetime('now', '-1 days') )
SELECT DISTINCT a.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient, a.enw HAVING COUNT(a.id_cleient) >= 1
SELECT DISTINCT c.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau l ON a.id_archeb = l.id_archeb
SELECT c.enw, COUNT(a.id_archeb) AS nifer_archebion FROM cleient c LEFT JOIN archebion a ON c.id_cleient = a.id_cleient GROUP BY c.enw
SELECT c.enw, COUNT(DISTINCT a.id_archeb) AS num_archebion FROM cleient c LEFT JOIN archebion a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient, c.enw ORDER BY c.enw
SELECT a.enw, COUNT(a.id_archeb) AS nifer_archeb FROM archebion a JOIN cleient c ON a.id_cleient = c.id_cleient GROUP BY a.id_archeb, c.enw HAVING COUNT(a.id_archeb) = ( SELECT MAX(nifer_archeb) FROM ( SELECT COUNT(*) AS nifer_archeb FROM archebion GROUP BY id_cleient ) )
SELECT a.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN (SELECT id_cleient, COUNT(*) as n_archeb FROM archebion GROUP BY id_cleient) ar ON c.id_cleient = ar.id_cleient WHERE ar.n_archeb = (SELECT MAX(n_archeb) FROM (SELECT COUNT(*) as n_archeb FROM archebion GROUP BY id_cleient))
SELECT c.enw, SUM(a.swm) AS cyfanswm_llyfrau FROM cleient c LEFT JOIN archebion a ON c.id_cleient = a.id_cleient LEFT JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb LEFT JOIN llyfr l ON al.isbn = l.isbn GROUP BY c.id_cleient, c.enw ORDER BY cyfanswm_llyfrau DESC
SELECT c.enw, SUM(CASE WHEN a.id_archeb IS NOT NULL THEN 1 ELSE 0 END) AS llyfrau_archeb, SUM(CASE WHEN a.id_archeb IS NOT NULL THEN a.swm ELSE 0 END) AS cyfanswm_swm FROM cleient c LEFT JOIN archeb_lyfrau al ON c.id_cleient = al.id_archeb LEFT JOIN llyfr l ON al.isbn = l.isbn GROUP BY c.id_cleient, c.enw ORDER BY c.enw
SELECT a.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau l ON a.id_archeb = l.id_archeb JOIN llyfr f ON l.isbn = f.isbn GROUP BY c.id_cleient, a.enw HAVING SUM(f.pris_gwerthu) = (SELECT MAX(SUM(f.pris_gwerthu)) FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau l ON a.id_archeb = l.id_archeb JOIN llyfr f ON l.isbn = f.isbn)
SELECT a.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau l ON a.id_archeb = l.id_archeb JOIN llyfr f ON l.isbn = f.isbn WHERE (SELECT SUM(swm) FROM archeb_lyfrau WHERE id_archeb = a.id_archeb) = (SELECT MAX(SUM(swm)) FROM archeb_lyfrau)
SELECT l.teitl, l.isbn FROM llyfr l LEFT JOIN archeb_lyfrau al ON l.isbn = al.isbn WHERE al.isbn IS NULL
SELECT l.teitl FROM llyfr l LEFT JOIN archeb_lyfrau al ON l.isbn = al.isbn LEFT JOIN archebion a ON al.id_archeb = a.id_archeb WHERE a.id_archeb IS NULL
SELECT DISTINCT c.enw FROM cleient c LEFT JOIN archebion a ON c.id_cleient = a.id_cleient WHERE a.id_archeb IS NULL
SELECT DISTINCT c.enw FROM cleient c LEFT JOIN archebion a ON c.id_cleient = a.id_cleient WHERE a.id_cleient IS NULL
SELECT MAX("pris_gwerthu") AS "pris_gwerthu_uchaf", MIN("pris_gwerthu") AS "pris_gwerthu_isaf" FROM "llyfr"
SELECT MIN(pris_gwerthu) AS isaf_pris_gwerthu, MAX(pris_gwerthu) AS uchaf_pris_gwerthu FROM llyfr
SELECT AVG(pris_prynu) AS "Pris Prynu Cyfartalog", AVG(pris_gwerthu) AS "Pris Gwerthu Cyfartalog" FROM llyfr
SELECT AVG(pris_prynu) AS cyfartalog_pris_prynu, AVG(pris_gwerthu) AS cyfartalog_pris_gwerthu FROM llyfr
SELECT MAX(pris_gwerthu - pris_prynu) FROM llyfr
SELECT MAX(pris_gwerthu - pris_prynu) FROM llyfr
SELECT l.teitl AS deitl_llyfr FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE l.pris_gwerthu > ( SELECT AVG(l.pris_gwerthu) FROM llyfr l WHERE l.isbn IN (SELECT al.isbn FROM archeb_lyfrau al) )
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE l.pris_gwerthu > ( SELECT AVG(l.pris_gwerthu) FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient GROUP BY l.isbn )
SELECT l.teitl AS deitl_llyfr FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE l.pris_gwerthu = (SELECT MIN(pris_gwerthu) FROM llyfr)
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON la.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE l.pris_gwerthu = (SELECT MIN(l.pris_gwerthu) FROM llyfr l)
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE l.pris_prynu = (SELECT MAX(pris_prynu) FROM llyfr)
SELECT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE l.pris_prynu = (SELECT MAX(pris_prynu) FROM llyfr)
SELECT AVG(pris_gwerthu) AS pris_gwerthu_cyfartalog FROM llyfr WHERE awdur IN ( SELECT enw FROM awdur WHERE id_awdur = ( SELECT id_awdur FROM llyfr_awdur WHERE awdur IN ( SELECT id_awdur FROM llyfr_awdur JOIN awdur ON llyfr_awdur.awdur = awdur.id_awdur WHERE enw = 'George Orwell' ) ) )
SELECT SUM(pris_gwerthu) AS bris_gwerthu_cyfartalog FROM llyfr WHERE awdur IN ( SELECT enw FROM awdur WHERE id_awdur = ( SELECT id_awdur FROM llyfr_awdur WHERE awdur IN ( SELECT id_awdur FROM llyfr_awdur JOIN awdur ON llyfr_awdur.awdur = awdur.id_awdur WHERE enw = 'George Orwell' ) ) )
SELECT l.teitl, l.pris_gwerthu FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON la.awdur = al.awdur JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient JOIN awdur ar ON c.enw = ar.enw AND ar.enw = 'Plato' WHERE l.pris_gwerthu IS NOT NULL
SELECT l.teitl, l.pris_gwerthu FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON la.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN awdur d ON la.awdur = d.id_awdur WHERE d.enw = 'Plato'
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion ar ON al.id_archeb = ar.id_archeb JOIN cleient c ON ar.id_cleient = c.id_cleient WHERE a.enw = 'George Orwell' AND l.pris_gwerthu = (SELECT MIN(pris_gwerthu) FROM llyfr)
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient JOIN awdur d ON la.awdur = d.id_awdur WHERE d.enw = 'George Orwell' AND l.pris_gwerthu = (SELECT MIN(pris_gwerthu) FROM llyfr)
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON la.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient JOIN awdur ar ON c.enw = ar.enw WHERE ar.enw = 'Plato' AND l.pris_prynu < l.pris_gwerthu
SELECT l.teitl, l.pris_gwerthu FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON la.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient JOIN awdur ar ON c.enw = ar.enw AND ar.enw = 'Plato' WHERE l.pris_gwerthu < ( SELECT AVG(l.pris_gwerthu) FROM llyfr l )
SELECT a.enw FROM llyfr_awdur la JOIN awdur a ON la.awdur = a.id_awdur WHERE la.isbn IN ( SELECT l.isbn FROM llyfr l WHERE l.teitl = 'Balchder a Rhagfarn' )
SELECT a.enw FROM llyfr_awdur la JOIN llyfr l ON la.isbn = l.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE l.teitl IN ('Balchder', 'Rhagfarn')
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON la.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient JOIN awdur d ON la.awdur = d.id_awdur WHERE d.enw LIKE '%Plato%'
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON la.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient JOIN awdur d ON la.awdur = d.id_awdur WHERE d.enw LIKE '%Plato%'
SELECT a.id_archeb, a.dyddiad_archeb, a.dyddiad_dod_i_ben FROM archebion a JOIN archeb_lyfrau l ON a.id_archeb = l.id_archeb JOIN llyfr f ON l.isbn = f.isbn WHERE f.teitl LIKE '%Balchder%' OR f.teitl LIKE '%Rhagfarn%'
SELECT COUNT(*) AS nifer_archebion FROM archebion WHERE id_cleient IN ( SELECT id_cleient FROM cleient WHERE cyfeiriad IN ('Balchder', 'Rhagfarn') )
SELECT DISTINCT a.id_archeb FROM archeb_lyfrau al JOIN llyfr l ON al.isbn = l.isbn WHERE l.teitl IN ('Balchder a Rhagfarn', 'Y Tywysog Bach') AND EXISTS ( SELECT 1 FROM llyfr_awdur la JOIN awdur a ON la.awdur = a.id_awdur WHERE la.isbn = al.isbn )
SELECT a.id_archeb FROM archeb_lyfrau al JOIN llyfr l ON al.isbn = l.isbn WHERE l.teitl IN ('Balchder', 'Rhagfarn a Y Tywysog Bach') GROUP BY a.id_archeb HAVING COUNT(DISTINCT l.isbn) = 2
SELECT DISTINCT l.isbn FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE c.enw IN ('Peter Doe', 'James Smith')
SELECT DISTINCT l.isbn FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE c.enw IN ('Peter Doe', 'James Smith')
SELECT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient AND c.enw = 'Peter Doe' WHERE c.enw NOT IN ('Peter Doe', 'James Smith') OR EXISTS ( SELECT 1 FROM cleient c2 WHERE c2.enw = 'James Smith' AND c2.id_cleient = a.id_cleient )
SELECT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient AND c.enw = 'Peter Doe' WHERE NOT EXISTS ( SELECT 1 FROM archeb_lyfrau al2 JOIN archebion a2 ON al2.id_archeb = a2.id_archeb JOIN cleient c2 ON a2.id_cleient = c2.id_cleient AND c2.enw = 'James Smith' WHERE al.isbn = al2.isbn )
SELECT DISTINCT c.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau l ON a.id_archeb = l.id_archeb JOIN llyfr f ON l.isbn = f.isbn WHERE f.teitl LIKE '%Balchder%Rhagfarn%'
SELECT DISTINCT c.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient WHERE a.dyddiad_archeb BETWEEN '2023-01-01' AND '2023-12-31' AND a.dyddiad_dod_i_ben BETWEEN '2023-01-01' AND '2023-12-31' AND c.enw IN ( SELECT DISTINCT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn WHERE al.id_archeb IN ( SELECT id_archeb FROM archebion WHERE id_cleient = c.id_cleient AND dyddiad_archeb BETWEEN '2023-01-01' AND '2023-12-31' AND dyddiad_dod_i_ben BETWEEN '2023-01-01' AND '2023-12-31
SELECT "teitl" FROM "llyfr" ORDER BY "id_llyfr"
SELECT teitl FROM llyfr ORDER BY math
SELECT l.teitl, l.tudalennau FROM llyfr l ORDER BY l.tudalennau DESC
SELECT l.teitl, l.math, a.sgor FROM llyfr l LEFT JOIN adolygiad a ON l.id_llyfr = a.id_llyfr WHERE a.rhyddhau IS NULL
SELECT l.teitl, MAX(l.penodau) AS nifer_fwyaf_penodau, MIN(l.penodau) AS nifer_leiaf_penodau FROM llyfr l GROUP BY l.id_llyfr, l.teitl ORDER BY l.id_llyfr
SELECT teitl FROM llyfr WHERE math != 'Bardd'
SELECT AVG(sgor) FROM adolygiad
SELECT l.teitl, a.sgor FROM llyfr l JOIN adolygiad a ON l.id_llyfr = a.id_llyfr ORDER BY a.sgor DESC
SELECT l.teitl, l.penodau, a.sgor FROM llyfr l JOIN adolygiad a ON l.id_llyfr = a.id_llyfr WHERE l.penodau = (SELECT MAX(penodau) FROM llyfr)
SELECT l.id_llyfr, l.teitl, l.tudalennau, a.sgor FROM llyfr l JOIN adolygiad a ON l.id_llyfr = a.id_llyfr WHERE l.tudalennau = (SELECT MIN(tudalennau) FROM llyfr)
SELECT l.teitl FROM llyfr l JOIN adolygiad a ON l.id_llyfr = a.id_llyfr WHERE a.safle = (SELECT MAX(safle) FROM adolygiad)
SELECT SUM(darllenwyr_mewn_miliynau) AS nifer_gyfartalog FROM adolygiad JOIN llyfr ON adolygiad.id_llyfr = llyfr.id_llyfr WHERE llyfr.math = 'Nofel'
SELECT "math", COUNT(*) AS "nifer_llyfrau" FROM "llyfr" GROUP BY "math"
SELECT math, COUNT(*) AS cyfartedd FROM llyfr GROUP BY math ORDER BY cyfartedd DESC LIMIT 1
SELECT DISTINCT l.math FROM llyfr l JOIN adolygiad a ON l.id_llyfr = a.id_llyfr GROUP BY l.id_llyfr, l.math HAVING COUNT(a.id_adolygiad) >= 3
SELECT l.teitl FROM llyfr l JOIN adolygiad a ON l.id_llyfr = a.id_llyfr ORDER BY a.sgor
SELECT l.teitl, l.sain, COUNT(a.id_adolygiad) AS nifer_darllenwyr FROM llyfr l LEFT JOIN adolygiad a ON l.id_llyfr = a.id_llyfr GROUP BY l.id_llyfr, l.teitl, l.sain ORDER BY nifer_darllenwyr DESC
SELECT l.id_llyfr, l.teitl FROM llyfr l LEFT JOIN adolygiad a ON l.id_llyfr = a.id_llyfr WHERE a.id_adolygiad IS NULL
SELECT DISTINCT l.math FROM llyfr l WHERE l.id_llyfr IN ( SELECT a.id_llyfr FROM adolygiad a WHERE a.darllenwyr_mewn_miliynau > 0 GROUP BY a.id_llyfr HAVING SUM(CASE WHEN l.penodau > 75 THEN 1 ELSE 0 END) > 0 OR SUM(CASE WHEN l.penodau < 50 THEN 1 ELSE 0 END) > 0 )
SELECT DISTINCT "math" FROM "llyfr"
SELECT "math", "teitl" FROM "llyfr" WHERE NOT EXISTS ( SELECT 1 FROM "adolygiad" WHERE "id_llyfr" = "llyfr"."id_llyfr" )
SELECT COUNT(*) FROM cwsmer
SELECT COUNT(*) FROM cwsmer
SELECT enw FROM cwsmer ORDER BY lefel_aelodaeth
SELECT s.enw FROM cwsmer s JOIN archeb_cwsmer a ON s.id_cwsmer = a.id_cwsmer ORDER BY s.lefel_aelodaeth, a.enw_saig
SELECT cwsmer.enw, cwsmer.cenedligrwydd, cwsmer.credyd_cerdyn FROM cwsmer
SELECT "cwsmer"."enw", "cwsmer"."cenedligrwydd", "cwsmer"."credyd_cerdyn" FROM "cwsmer"
SELECT "enw" AS cwsmer_enw FROM "cwsmer" WHERE "cenedligrwydd" IN ('Lloegr', 'Awstralia')
SELECT DISTINCT c.enw FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer WHERE c.cenedligrwydd IN ('Lloegr', 'Awstralia')
SELECT AVG(credyd_cerdyn) AS credyd_cerdyn_cyfartalog FROM cwsmer WHERE lefel_aelodaeth > 1
SELECT SUM(credyd_cerdyn) AS cyfartalog_credyd_cerdyn FROM cwsmer WHERE lefel_aelodaeth > 1
SELECT c.credyd_cerdyn FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer WHERE c.lefel_aelodaeth = (SELECT MAX(lefel_aelodaeth) FROM cwsmer)
SELECT c.credyd_cerdyn FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer WHERE c.lefel_aelodaeth = (SELECT MAX(lefel_aelodaeth) FROM cwsmer) AND a.id_cwsmer = c.id_cwsmer
SELECT cwsmer.cenedligrwydd, COUNT(cwsmer.id_cwsmer) AS nifer_cwsmeriaid FROM cwsmer GROUP BY cwsmer.cenedligrwydd ORDER BY nifer_cwsmeriaid DESC
SELECT cwsmer.cenedligrwydd, COUNT(DISTINCT archeb_cwsmer.id_cwsmer) AS nifer_cwsmeriaid FROM cwsmer LEFT JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer GROUP BY cwsmer.cenedligrwydd ORDER BY cwsmer.cenedligrwydd
SELECT cenedligrwydd, COUNT(*) AS cyfartaledd FROM cwsmer GROUP BY cenedligrwydd ORDER BY cyfartaledd DESC LIMIT 1
SELECT c.cenedligrwydd, COUNT(cwsmer.id_cwsmer) AS nifer_gwsmeriaid FROM cwsmer JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer GROUP BY c.cenedligrwydd ORDER BY nifer_gwsmeriaid DESC LIMIT 1
SELECT DISTINCT c.enw FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer WHERE c.credyd_cerdyn < 50 OR c.credyd_cerdyn > 75
SELECT DISTINCT cenedligrwydd FROM cwsmer WHERE credyd_cerdyn > 50 OR credyd_cerdyn < 75
SELECT c.enw, a.enw_saig FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer ORDER BY c.enw
SELECT s.enw, a.enw_saig FROM cwsmer s JOIN archeb_cwsmer ac ON s.id_cwsmer = ac.id_cwsmer JOIN cangen c ON ac.id_cangen = c.id_cangen
SELECT c.enw, a.enw_saig FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer ORDER BY a.maint DESC
SELECT c.enw, a.enw_saig FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer ORDER BY a.maint DESC
SELECT c.enw, SUM(a.maint) AS cyfanswm_meintiau FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer GROUP BY c.id_cwsmer, c.enw ORDER BY c.enw
SELECT c.enw, SUM(a.maint) AS cyfanswm_meintiau FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer GROUP BY c.id_cwsmer, c.enw ORDER BY c.enw
SELECT c.id_cwsmer, SUM(a.maint) AS cyfanswm_maint FROM cwsmer c JOIN archeb_cwsmer a ON c.id_cwsmer = a.id_cwsmer GROUP BY c.id_cwsmer HAVING SUM(a.maint) > 1
SELECT s.enw FROM cwsmer s JOIN archeb_cwsmer a ON s.id_cwsmer = a.id_cwsmer WHERE SUM(a.maint) > 1
SELECT DISTINCT c.rheolwr FROM cangen c
SELECT DISTINCT c.rheolwr FROM cangen c JOIN archeb_cwsmer a ON c.id_cangen = a.id_cangen
SELECT "enw" AS cwsmer_enw FROM "cwsmer" WHERE NOT EXISTS ( SELECT 1 FROM "archeb_cwsmer" WHERE "archeb_cwsmer"."id_cwsmer" = "cwsmer"."id_cwsmer" )
SELECT "enw" FROM "cwsmer" WHERE NOT EXISTS ( SELECT 1 FROM "archeb_cwsmer" WHERE "id_cwsmer" = "cwsmer"."id_cwsmer" )
SELECT COUNT(*) FROM aelod
SELECT enw FROM aelod ORDER BY oedran
SELECT a.enw, a.cenedligrwydd FROM aelod a
SELECT a.enw FROM aelod a WHERE a.cenedligrwydd != 'Lloegr'
SELECT a.enw FROM aelod a WHERE a.oedran IN (19, 20)
SELECT a.enw FROM aelod a JOIN arweinydd_clwb ac ON a.id_aelod = ac.id_aelod WHERE a.oedran = (SELECT MIN(oedran) FROM aelod)
SELECT a.enw, COUNT(a.id_aelod) AS nifer_aelod FROM aelod a JOIN arweinydd_clwb ac ON a.id_aelod = ac.id_aelod GROUP BY a.enw ORDER BY nifer_aelod DESC
SELECT MAX(cenedligrwydd) AS genedligrwydd_mwyaf_cyffredin FROM aelod
SELECT a.enw AS cenhedl FROM aelod a JOIN arweinydd_clwb ac ON a.id_aelod = ac.id_aelod GROUP BY a.id_aelod, a.enw HAVING COUNT(DISTINCT ac.id_clwb) >= 2
SELECT DISTINCT arweinydd_clwb.arweinydd_tim, clwb.enw_clwb FROM arweinydd_clwb JOIN clwb ON arweinydd_clwb.id_clwb = clwb.id_clwb
SELECT arweinydd_clwb.arweinydd_tim AS enw_arweinydd FROM arweinydd_clwb JOIN clwb ON arweinydd_clwb.id_clwb = clwb.id_clwb WHERE clwb.safle_cyffredinol > 100
SELECT DISTINCT arweinydd_clwb.arweinydd_tim FROM arweinydd_clwb JOIN clwb ON arweinydd_clwb.id_clwb = clwb.id_clwb WHERE arweinydd_clwb.blwyddyn_ymuno < '2018'
SELECT arweinydd_tim FROM clwb WHERE enw_clwb = 'Houston'
SELECT a.enw FROM aelod a LEFT JOIN arweinydd_clwb ac ON a.id_aelod = ac.id_aelod WHERE ac.id_clwb IS NULL
SELECT DISTINCT a.enw FROM aelod a WHERE a.oedran > 22 OR a.oedran < 19
SELECT AVG(oedran) AS oedran_cyfartalog FROM aelod JOIN arweinydd_clwb ON aelod.id_aelod = arweinydd_clwb.id_aelod
SELECT enw_clwb FROM clwb WHERE id_clwb IN ( SELECT id_clwb FROM arweinydd_clwb WHERE arweinydd_tim LIKE '%state%' )
SELECT DISTINCT a.enw_is_set_casgliad FROM aelodau_is_set_casgliad a JOIN is_setiau_casgliad c ON a.id_is_set_casgliad = c.id_is_set_casgliad JOIN casgliadau g ON a.id_casgliad_cysylltiedig = g.id_casgliad
SELECT "enw_is_set_casgliad" FROM "is_setiau_casgliad"
SELECT "manylion_is_set_casgliad" FROM "is_setiau_casgliad" WHERE "enw_is_set_casgliad" = 'Prif gasgliad'
SELECT c.enw_casgliad, c.disgrifiad_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig JOIN is_setiau_casgliad s ON a.id_is_set_casgliad = s.id_is_set_casgliad WHERE s.enw_is_set_casgliad = 'Prif gasgliad'
SELECT is_setiau_dogfen.enw_is_set_dogfen FROM aelodau_is_set_dogfen JOIN is_setiau_dogfen ON aelodau_is_set_dogfen.id_is_set_dogfen = is_setiau_dogfen.id_is_set_dogfen ORDER BY is_setiau_dogfen.id_is_set_dogfen
SELECT enw_is_set_dogfen FROM "is_setiau_dogfen"
SELECT manylion_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT is_setiau_dogfen.enw_is_set_dogfen, is_setiau_dogfen.manylion_is_set_dogfen FROM is_setiau_dogfen WHERE EXISTS ( SELECT 1 FROM aelodau_is_set_dogfen JOIN gwrthrychau_dogfen ON aelodau_is_set_dogfen.id_gwrthrych_dogfen_cysylltiedig = gwrthrychau_dogfen.id_gwrthrych_dogfen WHERE gwrthrychau_dogfen.disgrifiad ILIKE '%Gorau ar gyfer 2000%' )
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen
SELECT DISTINCT id_gwrthrych_dogfen_rhiant AS id_gwrthrych FROM gwrthrychau_dogfen
SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen JOIN gwrthrychau_dogfen ON id_gwrthrych_dogfen = id_gwrthrych_dogfen_rhiant WHERE perchennog = 'Marlin'
SELECT DISTINCT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT perchennog FROM gwrthrychau_dogfen WHERE disgrifiad = 'Casgliad Braeden'
SELECT perchennog FROM gwrthrychau_dogfen WHERE EXISTS ( SELECT 1 FROM dogfennau_mewn_casgliadau JOIN casgliadau ON dogfennau_mewn_casgliadau.id_casgliad = casgliadau.id_casgliad WHERE casgliadau.enw_casgliad = 'Casgliad Braeden' )
SELECT perchennog FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen_cysylltiedig FROM aelodau_is_set_dogfen WHERE id_is_set_dogfen IN ( SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Marlin' ) )
SELECT g.perchennog FROM gwrthrychau_dogfen g WHERE g.id_gwrthrych_dogfen_rhiant IN ( SELECT id_gwrthrych_dogfen_cysylltiedig FROM aelodau_is_set_dogfen WHERE id_gwrthrych_dogfen_cysylltiedig IN ( SELECT id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau WHERE perchennog = 'Marlin' ) )
SELECT g.disgrifiad FROM gwrthrychau_dogfen g WHERE g.id_gwrthrych_dogfen_rhiant IS NOT NULL
SELECT g.disgrifiad FROM gwrthrychau_dogfen g WHERE g.id_gwrthrych_dogfen_rhiant IS NOT NULL GROUP BY g.id_gwrthrych_dogfen_rhiant HAVING COUNT(DISTINCT g.id_gwrthrych_dogfen) = 1
SELECT "disgrifiad" FROM "gwrthrychau_dogfen" WHERE "perchennog" = 'Marlin'
SELECT COUNT(*) AS nifer_dogfennau FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT DISTINCT a.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a LEFT JOIN gwrthrychau_dogfen g ON a.id_gwrthrych_dogfen_cysylltiedig = g.id_gwrthrych_dogfen_rhiant WHERE g.id_gwrthrych_dogfen_rhiant IS NULL
SELECT DISTINCT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NULL
SELECT g.id_gwrthrych_dogfen, COUNT(dogfennau.id_gwrthrych_dogfen) AS nifer_dogfennau FROM gwrthrychau_dogfen g LEFT JOIN dogfennau_mewn_casgliadau dogfennau ON g.id_gwrthrych_dogfen = dogfennau.id_gwrthrych_dogfen GROUP BY g.id_gwrthrych_dogfen HAVING COUNT(dogfennau.id_gwrthrych_dogfen) > 1 ORDER BY nifer_dogfennau DESC
SELECT g.id_gwrthrych_dogfen, COUNT(d.id_gwrthrych_dogfen) AS nifer_dogfennau_plentyn FROM gwrthrychau_dogfen g LEFT JOIN dogfennau_mewn_casgliadau d ON g.id_gwrthrych_dogfen = d.id_gwrthrych_dogfen LEFT JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen GROUP BY g.id_gwrthrych_dogfen ORDER BY g.id_gwrthrych_dogfen
SELECT "enw_casgliad" FROM "casgliadau"
SELECT enw_casgliad FROM casgliadau
SELECT disgrifiad_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau'
SELECT c.enw_casgliad, c.disgrifiad_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig JOIN is_setiau_casgliad s ON a.id_is_set_casgliad = s.id_is_set_casgliad WHERE s.enw_is_set_casgliad = 'Gorau'
SELECT enw_casgliad FROM casgliadau WHERE id_casgliad_rhiant IN ( SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE perchennog = 'Braf' )
SELECT DISTINCT c.enw_casgliad FROM casgliadau c JOIN dogfennau_mewn_casgliadau dm ON c.id_casgliad = dm.id_casgliad JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig WHERE a.id_is_set_casgliad IN ( SELECT id_is_set_casgliad FROM is_setiau_casgliad WHERE enw_is_set_casgliad = 'Braf' )
SELECT DISTINCT c.enw_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig LEFT JOIN casgliadau c2 ON c.id_casgliad_rhiant = c2.id_casgliad WHERE c.id_casgliad_rhiant IS NOT NULL AND c2.id_casgliad IS NULL
SELECT DISTINCT c.enw_casgliad FROM casgliadau c LEFT JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig LEFT JOIN casgliadau c2 ON a.id_casgliad_cysylltiedig = c2.id_casgliad WHERE c.id_casgliad != c2.id_casgliad AND c.id_casgliad_rhiant IS NULL
SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_gwrthrych_dogfen_cysylltiedig IN ( SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen GROUP BY id_gwrthrych_dogfen_rhiant HAVING COUNT(DISTINCT id_gwrthrych_dogfen) > 1 )
SELECT DISTINCT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_gwrthrych_dogfen_cysylltiedig IS NOT NULL AND id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau GROUP BY id_gwrthrych_dogfen HAVING COUNT(DISTINCT id_casgliad) > 1 )
SELECT c.enw_casgliad FROM casgliadau c JOIN dogfennau_mewn_casgliadau dm ON c.id_casgliad = dm.id_casgliad WHERE EXISTS ( SELECT 1 FROM aelodau_is_set_casgliad a WHERE a.id_is_set_casgliad = ( SELECT id_is_set_casgliad FROM is_setiau_casgliad WHERE enw_is_set_casgliad = 'Gorau' ) AND a.id_casgliad_cysylltiedig = c.id_casgliad )
SELECT COUNT(DISTINCT c.id_casgliad) AS nifer_casgliadau FROM casgliadau c JOIN dogfennau_mewn_casgliadau dm ON c.id_casgliad = dm.id_casgliad JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig WHERE c.enw_casgliad = 'Gorau' AND c.id_casgliad_rhiant IS NULL
SELECT a.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a JOIN gwrthrychau_dogfen g ON a.id_gwrthrych_dogfen_cysylltiedig = g.id_gwrthrych_dogfen WHERE g.perchennog = 'Ransom'
SELECT DISTINCT a.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a JOIN gwrthrychau_dogfen g ON a.id_gwrthrych_dogfen_cysylltiedig = g.id_gwrthrych_dogfen_rhiant WHERE EXISTS ( SELECT 1 FROM is_setiau_dogfen d WHERE d.id_is_set_dogfen = a.id_is_set_dogfen AND d.perchennog = 'Ransom' )
SELECT is_setiau_casgliad.id_is_set_casgliad, is_setiau_casgl.id_is_set_casgliad AS is_set_id, COUNT(casgliadau.id_casgliad) AS nifer_casgliadau FROM aelodau_is_set_casgliad JOIN is_setiau_casgliad ON aelodau_is_set_casgliad.id_is_set_casgliad = is_setiau_casgliad.id_is_set_casgliad JOIN casgliadau ON aelodau_is_set_casgliad.id_casgliad_cysylltiedig = casgliadau.id_casgliad GROUP BY is_setiau_casgliad.id_is_set_casgliad, is_setiau_casgl.id_is_set_casgliad ORDER BY is_setiau_casgliad.id_is_set_casgliad
SELECT is_setiau_casgliad.id_is_set_casgliad, is_setiau_casgliad.enw_is_set_casgliad, COUNT(casgliadau.id_casgliad) AS nifer_casgliadau FROM is_setiau_casgliad LEFT JOIN casgliadau ON is_setiau_casgliad.id_is_set_casgliad = aelodau_is_set_casgliad.id_is_set_casgliad LEFT JOIN aelodau_is_set_casgliad ON aelodau_is_set_casgliad.id_is_set_casgliad = is_setiau_casgliad.id_is_set_casgliad GROUP BY is_setiau_casgliad.id_is_set_casgliad, is_setiau_casgliad.enw_is_set_casgliad ORDER BY is_setiau_casgliad.id_is_set_casgliad
SELECT a.id_gwrthrych_dogfen, COUNT(a.id_gwrthrych_dogfen_cysylltiedig) AS nifer_plant FROM aelodau_is_set_dogfen a JOIN gwrthrychau_dogfen g ON a.id_gwrthrych_dogfen_cysylltiedig = g.id_gwrthrych_dogfen GROUP BY a.id_gwrthrych_dogfen ORDER BY nifer_plant DESC LIMIT 1
SELECT g.gwrthrych_id, COUNT(a.id_gwrthrych_dogfen_cysylltiedig) AS faint_o_blant FROM gwrthrychau_dogfen g LEFT JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen_cysylltiedig GROUP BY g.id_gwrthrych_dogfen
SELECT a.id_gwrthrych_dogfen, COUNT(a.id_gwrthrych_dogfen_cysylltiedig) AS nifer_dogfennau_cysylltiedig FROM aelodau_is_set_dogfen a GROUP BY a.id_gwrthrych_dogfen ORDER BY nifer_dogfennau_cysylltiedig ASC LIMIT 1
SELECT g.id_gwrthrych_dogfen, COUNT(d.id_gwrthrych_dogfen) AS nifer_dogfennau FROM gwrthrychau_dogfen g JOIN dogfennau_mewn_casgliadau d ON g.id_gwrthrych_dogfen = d.id_gwrthrych_dogfen GROUP BY g.id_gwrthrych_dogfen ORDER BY nifer_dogfennau ASC LIMIT 1
SELECT id_gwrthrych_dogfen, (SELECT COUNT(*) FROM aelodau_is_set_dogfen WHERE id_gwrthrych_dogfen_cysylltiedig = id_gwrthrych_dogfen) AS nifer_dogfennau_cysylltiedig FROM gwrthrychau_dogfen WHERE (SELECT COUNT(*) FROM dogfennau_mewn_casgliadau WHERE id_gwrthrych_dogfen = gwrthrychau_dogfen.id_gwrthrych_dogfen_rhiant) BETWEEN 2 AND 4
SELECT COUNT(DISTINCT a.id_gwrthrych_dogfen_cysylltiedig) AS faint_cysylltiedig, (SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_gwrthrych_dogfen_cysylltiedig BETWEEN 2 AND 4) FROM aelodau_is_set_dogfen WHERE id_gwrthrych_dogfen_cysylltiedig IN ( SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant BETWEEN 2 AND 4 )
SELECT DISTINCT perchennog FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen_cysylltiedig FROM aelodau_is_set_dogfen WHERE id_is_set_dogfen IN ( SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Braeden' ) )
SELECT DISTINCT g.perchennog FROM gwrthrychau_dogfen g JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen_cysylltiedig WHERE EXISTS ( SELECT 1 FROM aelodau_is_set_dogfen a2 JOIN is_setiau_dogfen s ON a2.id_is_set_dogfen = s.id_is_set_dogfen WHERE a2.id_gwrthrych_dogfen = g.id_gwrthrych_dogfen_rhiant AND s.enw_is_set_dogfen LIKE '%Braeden%' )
SELECT "enw_is_set_casgliad" FROM "aelodau_is_set_casgliad" JOIN "is_setiau_casgliad" ON "aelodau_is_set_casgliad"."id_is_set_casgliad" = "is_setiau_casgliad"."id_is_set_casgliad" JOIN "dogfennau_mewn_casgliadau" ON "aelodau_is_set_casgliad"."id_casgliad_cysylltiedig" = "dogfennau_mewn_casgliadau"."id_casgliad" JOIN "gwrthrychau_dogfen" ON "dogfennau_mewn_casgliadau"."id_gwrthrych_dogfen" = "gwrthrychau_dogfen"."id_gwrthrych_dogfen" JOIN "aelodau_is_set_dogfen" ON "gwrthrychau_dogfen"."id_gwrthrych_dogfen_rhiant" = "aelodau_is_set_dogfen"."id_gwrthrych_dogfen_cysylltied
SELECT DISTINCT e.enw_is_set_dogfen FROM aelodau_is_set_dogfen a JOIN is_setiau_dogfen e ON a.id_is_set_dogfen = e.id_is_set_dogfen JOIN gwrthrychau_dogfen g ON a.id_gwrthrych_dogfen_cysylltiedig = g.id_gwrthrych_dogfen WHERE g.perchennog = 'Braeden'
SELECT is_setiau_dogfen.id_is_set_dogfen AS "id_is_set", is_setiau_dogfen.enw_is_set_dogfen AS "enw", (SELECT COUNT(*) FROM dogfennau_mewn_casgliad JOIN aelodau_is_set_dogfen ON dogfennau_mewn_casgliad.id_gwrthrych_dogfen = aelodau_is_set_dogfen.id_gwrthrych_dogfen_cysylltiedig WHERE aelodau_is_set_dogfen.id_is_set_dogfen = is_setiau_dogfen.id_is_set_dogfen) AS "nifer_dogfennau" FROM is_setiau_dogfen
SELECT is_setiau_dogfen.id_is_set_dogfen, is_setiau_dogfen.enw_is_set_dogfen, (SELECT COUNT(*) FROM dogfennau_mewn_casgliad WHERE id_casgliad IN ( SELECT aelodau_is_set_dogfen.id_gwrthrych_dogfen_cysylltiedig FROM aelodau_is_set_dogfen WHERE id_gwrthrych_dogfen = is_setiau_dogfen.id_is_set_dogfen )) AS nifer_dogfennau FROM is_setiau_dogfen
SELECT is_setiau_dogfen.id_is_set_dogfen, is_setiau_dogfen.enw_is_set_dogfen, COUNT(dogfennau_mewn_casgliad.id_gwrthrych_dogfen) AS nifer_dogfennau FROM is_setiau_dogfen JOIN aelodau_is_set_dogfen ON aelodau_is_set_dogfen.id_is_set_dogfen = is_setiau_dogfen.id_is_set_dogfen JOIN dogfennau_mewn_casgliad ON dogfennau_mewn_casgliad.id_gwrthrych_dogfen = aelodau_is_set_dogfen.id_gwrthrych_dogfen_cysylltiedig GROUP BY is_setiau_dogfen.id_is_set_dogfen, is_setiau_dogfen.enw_is_set_dogfen ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT is_setiau_dogfen.id_is_set_dogfen, is_setiau_dogfen.enw_is_set_dogfen, COUNT(dogfennau_mewn_casgliad.id_gwrthrych_dogfen) AS nifer_dogfennau FROM is_setiau_dogfen JOIN aelodau_is_set_dogfen ON aelodau_is_set_dogfen.id_is_set_dogfen = is_setiau_dogfen.id_is_set_dogfen JOIN dogfennau_mewn_casgliad ON dogfennau_mewn_casgliad.id_gwrthrych_dogfen = aelodau_is_set_dogfen.id_gwrthrych_dogfen_cysylltiedig GROUP BY is_setiau_dogfen.id_is_set_dogfen, is_setiau_dogfen.enw_is_set_dogfen HAVING COUNT(dogfennau_mewn_casgliad.id_gwrthrych_dogfen) = ( SELECT MAX(nifer) FROM ( SELECT COUNT(dogfennau_mewn_cas
SELECT a.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a WHERE a.id_is_set_dogfen IN ( SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000' )
SELECT id_is_set_dogfen FROM aelodau_is_set_dogfen JOIN is_setiau_dogfen ON id_is_set_dogfen = is_setiau_dogfen.id_is_set_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT a.enw_is_set_dogfen, g.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a JOIN is_setiau_dogfen i ON a.id_is_set_dogfen = i.id_is_set_dogfen JOIN gwrthrychau_dogfen g ON a.id_gwrthrych_dogfen_cysylltiedig = g.id_gwrthrych_dogfen WHERE a.id_gwrthrych_dogfen_cysylltiedig IS NOT NULL ORDER BY g.id_gwrthrych_dogfen
SELECT a.enw_is_set_dogfen, g.id_gwrthrych_dogfen_rhiant FROM aelodau_is_set_dogfen a JOIN is_setiau_dogfen i ON a.id_is_set_dogfen = i.id_is_set_dogfen JOIN gwrthrychau_dogfen g ON a.id_gwrthrych_dogfen_cysylltiedig = g.id_gwrthrych_dogfen WHERE a.id_gwrthrych_dogfen_cysylltiedig = g.id_gwrthrych_dogfen_rhiant GROUP BY a.enw_is_set_dogfen, g.id_gwrthrych_dogfen_rhiant ORDER BY g.id_gwrthrych_dogfen_rhiant
SELECT c.enw_casgliad FROM casgliadau c JOIN dogfennau_mewn_casgliadau dm ON c.id_casgliad = dm.id_casgliad JOIN gwrthrychau_dogfen gd ON dm.id_gwrthrych_dogfen = gd.id_gwrthrych_dogfen JOIN aelodau_is_set_dogfen a ON gd.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen WHERE gd.perchennog = 'Ransom'
SELECT "enw_casgliad" FROM "casgliadau" WHERE "perchennog" = 'Ransom' AND EXISTS ( SELECT 1 FROM "dogfennau_mewn_casgliadau" JOIN "gwrthrychau_dogfen" ON "dogfennau_mewn_casgliadau"."id_gwrthrych_dogfen" = "gwrthrychau_dogfen"."id_gwrthrych_dogfen" WHERE "gwrthrychau_dogfen"."perchennog" = 'Ransom' )
SELECT a.id_gwrthrych_dogfen, d.id_is_set_dogfen, d.enw_is_set_dogfen FROM dogfennau_mewn_casgliadau a JOIN casgliadau c ON a.id_casgliad = c.id_casgliad JOIN aelodau_is_set_casgliad e ON c.id_casgliad = e.id_casgliad_cysylltiedig JOIN is_setiau_casgliad s ON e.id_is_set_casgliad = s.id_is_set_casgliad JOIN gwrthrychau_dogfen g ON a.id_gwrthrych_dogfen = g.id_gwrthrych_dogfen JOIN aelodau_is_set_dogfen d ON g.id_gwrthrych_dogfen = d.id_gwrthrych_dogfen_cysylltiedig WHERE e.id_is_set_casgliad IN (SELECT id_is_set_casgliad FROM is_setiau_casgliad)
SELECT g.id_gwrthrych_dogfen, COUNT(d.id_casgliad) AS faint_gasgliadau FROM gwrthrychau_dogfen g LEFT JOIN dogfennau_mewn_casgliadau d ON g.id_gwrthrych_dogfen = d.id_gwrthrych_dogfen GROUP BY g.id_gwrthrych_dogfen
SELECT COUNT(*) AS "Brosedd o ddogfennau" FROM dogfennau_mewn_casgliadau WHERE casgliadau.enw_casgliad = 'Gorau'
SELECT COUNT(*) AS nifer_dogfennau FROM casgliadau WHERE enw_casgliad = 'Gorau' JOIN dogfennau_mewn_casgliadau ON casgliadau.id_casgliad = dogfennau_mewn_casgliadau.id_casgliad
SELECT g.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau d JOIN casgliadau c ON d.id_casgliad = c.id_casgliad JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig JOIN is_setiau_casgliad s ON a.id_is_set_casgliad = s.id_is_set_casgliad WHERE s.enw_is_set_casgliad = 'Gorau'
SELECT COUNT("id_gwrthrych_dogfen") AS nifer_gwrthrych FROM "dogfennau_mewn_casgliadau" JOIN "casgliadau" ON "casgliadau"."id_casgliad" = "dogfennau_mewn_casgliadau"."id_casgliad" WHERE "casgliadau"."enw_casgliad" = 'Gorau'
SELECT c.enw_casgliad, c.id_casgliad, COUNT(d.id_gwrthrych_dogfen) AS nifer_dogfennau FROM casgliadau c JOIN dogfennau_mewn_casgliadau d ON c.id_casgliad = d.id_casgliad GROUP BY c.id_casgliad, c.enw_casgliad ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT c.enw_casgliad, c.id_casgliad, COUNT(d.id_gwrthrych_dogfen) AS nifer_dogfennau FROM casgliadau c JOIN dogfennau_mewn_casgliadau d ON c.id_casgliad = d.id_casgliad WHERE c.enw_casgliad = 'Gorau' GROUP BY c.id_casgliad, c.enw_casgliad ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT g.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau d JOIN gwrthrychau_dogfen g ON d.id_gwrthrych_dogfen = g.id_gwrthrych_dogfen JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen_cysylltiedig JOIN aelodau_is_set_dogfen a2 ON a.id_is_set_dogfen = a2.id_is_set_dogfen JOIN is_setiau_dogfen isd ON a2.id_is_set_dogfen = isd.id_is_set_dogfen JOIN aelodau_is_set_casgliad ac ON isd.id_is_set_dogfen = ac.id_is_set_dogfen JOIN casgliadau cas ON ac.id_casgliad_cysylltiedig = cas.id_casgliad_rhiant JOIN aelodau_is_set_casgliad ac2 ON ac2.id_is_set_casgliad = ac.id_is_set_casgliad J
SELECT DISTINCT g.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a JOIN gwrthrychau_dogfen g ON a.id_gwrthrych_dogfen = g.id_gwrthrych_dogfen JOIN is_setiau_dogfen s ON a.id_is_set_dogfen = s.id_is_set_dogfen JOIN aelodau_is_set_casgliad c ON a.id_gwrthrych_dogfen_cysylltiedig = c.id_casgliad_cysylltiedig JOIN casgliadau co ON c.id_casgliad_cysylltiedig = co.id_casgliad WHERE s.enw_is_set_dogfen = 'Gorau for 2000' AND co.enw_casgliad = 'Gorau'
SELECT g.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau d JOIN casgliadau c ON d.id_casgliad = c.id_casgliad JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig JOIN is_setiau_casgliad s ON a.id_is_set_casgliad = s.id_is_set_casgliad WHERE c.enw_casgliad = 'Gorau' AND NOT EXISTS ( SELECT 1 FROM aelodau_is_set_dogfen d2 JOIN is_setiau_dogfen d ON d2.id_is_set_dogfen = d.id_is_set_dogfen WHERE d2.id_gwrthrych_dogfen_cysylltiedig = g.id_gwrthrych_dogfen_rhiant AND d.enw_is_set_dogfen = 'Gorau' AND d.manylion_is_set_dogfen LIKE '%2000%' )
SELECT DISTINCT g.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau d JOIN casgliadau c ON d.id_casgliad = c.id_casgliad JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig WHERE c.enw_casgliad = 'Gorau' AND NOT EXISTS ( SELECT 1 FROM is_setiau_casgliad s WHERE s.enw_is_set_casgliad = 'Gorau for 2000' AND EXISTS ( SELECT 1 FROM aelodau_is_set_casgliad a2 WHERE a2.id_is_set_casgliad = s.id_is_set_casgliad AND a2.id_casgliad_cysylltiedig = c.id_casgliad ) )
SELECT g.id_gwrthrych_dogfen FROM gwrthrychau_dogfen g JOIN dogfennau_mewn_casgliadau dm ON g.id_gwrthrych_dogfen = dm.id_gwrthrych_dogfen JOIN casgliadau c ON dm.id_casgliad = c.id_casgliad JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig JOIN is_setiau_casgliad isc ON a.id_is_set_casgliad = isc.id_is_set_casgliad WHERE isc.enw_is_set_casgliad = 'Gorau' OR ( SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE manylion_is_set_dogfen LIKE '%2000%' AND enw_is_set_dogfen = 'Gorau' ) IS NOT NULL
SELECT DISTINCT a.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen a JOIN is_setiau_dogfen s ON a.id_is_set_dogfen = s.id_is_set_dogfen WHERE s.enw_is_set_dogfen = 'Gorau for 2000' UNION SELECT DISTINCT dg.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau dg JOIN casgliadau c ON dg.id_casgliad = c.id_casgliad JOIN aelodau_is_set_casgliad ac ON c.id_casgliad = ac.id_casgliad_cysylltiedig JOIN is_setiau_casgliad sc ON ac.id_is_set_casgliad = sc.id_is_set_casgliad WHERE sc.enw_is_set_casgliad = 'Gorau'
SELECT DISTINCT c.enw_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig WHERE a.id_is_set_casgliad IN ( SELECT id_is_set_casgliad FROM is_setiau_casgliad WHERE enw_is_set_casgliad = 'Gorau' )
SELECT DISTINCT c.enw_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig WHERE EXISTS ( SELECT 1 FROM is_setiau_casgliad s WHERE s.id_is_set_casgliad = a.id_is_set_casgliad AND s.enw_is_set_casgliad = 'Gorau' )
SELECT c.enw_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig WHERE EXISTS ( SELECT 1 FROM casgliadau c2 WHERE c2.id_casgliad_rhiant = c.id_casgliad AND c2.enw_casgliad = 'Gorau' )
SELECT c.enw_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig JOIN is_setiau_casgliad s ON a.id_is_set_casgliad = s.id_is_set_casgliad WHERE s.enw_is_set_casgliad = 'Gorau'
SELECT "enw_is_set_casgliad" FROM "aelodau_is_set_casgliad" JOIN "is_setiau_casgliad" ON "aelodau_is_set_casgliad"."id_is_set_casgliad" = "is_setiau_casgliad"."id_is_set_casgliad" JOIN "casgliadau" ON "aelodau_is_set_casgliad"."id_casgliad_cysylltiedig" = "casgliadau"."id_casgliad" WHERE "casgliadau"."enw_casgliad" = 'Gorau'
SELECT is_setiau_casgliad.enw_is_set_casgliad FROM aelodau_is_set_casgliad JOIN casgliadau ON aelodau_is_set_casgliad.id_casgliad_cysylltiedig = casgliadau.id_casgliad JOIN casgliadau ON casgliadau.enw_casgliad = 'Gorau' JOIN is_setiau_casgliad ON aelodau_is_set_casgliad.id_is_set_casgliad = is_setiau_casgliad.id_is_set_casgliad WHERE casgliadau.enw_casgliad = 'Gorau'
SELECT COUNT(*) AS "NumberOfSongs" FROM caneuon WHERE enw ILIKE '%Cariad%'
SELECT c.enw FROM caneuon c ORDER BY c.enw ASC
SELECT c.enw, c.iaith FROM caneuon c
SELECT MAX(ansawdd_sain_llais) AS sgôr_uchaf, MIN(ansawdd_sain_llais) AS sgôr_isaf FROM sgor_perfformiad
SELECT ansawdd_sain_llais, tempo_rhythm, presenoldeb_llwyfan FROM sgor_perfformiad WHERE artist_gwreiddiol = 'Freeway'
SELECT c.id, c.iaith, c.artist_gwreiddiol FROM caneuon c LEFT JOIN sgor_perfformiad s ON c.id = s.id_caneuon WHERE c.enw != 'Love' AND NOT EXISTS (SELECT 1 FROM sgor_perfformiad s2 WHERE s2.id_caneuon = c.id)
SELECT c.enw, c.artist_gwreiddiol FROM caneuon c JOIN sgor_performiad s ON c.id = s.id_caneuon WHERE c.cyfieithiad_saesneg = 'All the streets of love'
SELECT c.enw, s.presenoldeb_llwyfan FROM caneuon c JOIN sgor_perfformiad s ON c.id = s.id_caneuon WHERE c.iaith = 'Saesneg' GROUP BY c.enw, s.id_caneuon ORDER BY c.enw
SELECT c.id, c.enw FROM cyfranogwyr c JOIN sgor_perfformiad s ON c.id = s.id_cyfranogwr WHERE s.id_caneuon IN ( SELECT id FROM caneuon GROUP BY id HAVING COUNT(DISTINCT s.id_cyfranogwr) >= 2 )
SELECT c.id, c.enw, c.poblogrwydd FROM cyfranogwyr c JOIN sgor_perfformiad s ON c.id = s.id_cyfranogwr JOIN caneuon n ON s.id_caneuon = n.id GROUP BY c.id, c.enw, c.poblogrwydd ORDER BY COUNT(s.id_caneuon) DESC
SELECT c.id, c.enw FROM cyfranogwyr c JOIN sgor_perfformiad s ON c.id = s.id_cyfranogwr WHERE s.ansawdd_sain_llais = 5 OR s.tempo_rhythm = 5
SELECT ansawdd_sain_llais FROM sgor_perfformiad JOIN caneuon ON sgor_perfformiad.id_caneuon = caneuon.id WHERE caneuon.cyfieithiad_saesneg = 'Merched y Balcanau' AND caneuon.iaith = 'Saesneg'
SELECT c.id, c.enw FROM caneuon c JOIN ( SELECT c.id_caneuon, COUNT(DISTINCT sg.id_cyfranogwr) as cyfranogwyr_count FROM sgor_perfformiad sg JOIN cyfranogwyr ON sg.id_cyfranogwr = cyfranogwyr.id GROUP BY c.id_caneuon ) ranked ON c.id = ranked.id_caneuon ORDER BY cyfranogwyr_count DESC, c.id ASC LIMIT 1
SELECT COUNT(*) AS "berfformiadau" FROM sgor_perfformiad WHERE presenoldeb_llwyfan BETWEEN 7 AND 9
SELECT COUNT(*) AS "NumberOfUnperformedSongs" FROM caneuon WHERE EXISTS ( SELECT 1 FROM sgor_perfformiad WHERE id_caneuon = caneuon.id AND id_cyfranogwr NOT IN (SELECT id FROM cyfranogwyr WHERE poblogrwydd = 0) )
SELECT c.iaith, AVG(s.tempo_rhythm) AS sgoriau_rhythm_cyfartalog FROM caneuon c LEFT JOIN sgor_perfformiad s ON c.id = s.id_caneuon GROUP BY c.iaith ORDER BY c.iaith
SELECT DISTINCT c.enw FROM cyfranogwyr c JOIN sgor_perfformiad s ON c.id = s.id_cyfranogwr JOIN caneuon n ON s.id_caneuon = n.id WHERE n.iaith = 'Saesneg'
SELECT c.enw, c.poblogrwydd FROM cyfranogwyr c JOIN sgor_perfformiad s ON c.id = s.id_cyfranogwr JOIN caneuon n ON s.id_caneuon = n.id WHERE n.iaith IN ('Croateg', 'Saesneg')
SELECT c.enw FROM caneuon c JOIN sgor_perfformiad s ON c.id = s.id_caneuon WHERE c.artist_gwreiddiol LIKE '%Yw%'
SELECT c.artist_gwreiddiol, s.ansawdd_sain_llais FROM sgor_perfformiad s JOIN caneuon c ON s.id_caneuon = c.id WHERE s.tempo_rhythm > 5 ORDER BY s.ansawdd_sain_llais DESC
SELECT "enw_dinas", "talaith", "gwlad", "lledred", "hydred" FROM "dinas" WHERE "lledred" > 0 OR "hydred" > 0
SELECT COUNT(DISTINCT dinas.cod_dinas) AS nifer_dinasoedd FROM dinas
SELECT DISTINCT t.talaith FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY t.talaith
SELECT DISTINCT t.talaith FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas JOIN dinas t ON m.cod_dinas = t.cod_dinas WHERE m.rhyw = 'cyd-dinas' OR m.rhyw IS NULL
SELECT gwlad FROM dinas WHERE gwlad NOT IN (SELECT DISTINCT gwlad FROM pellter_uniongyrchol)
SELECT DISTINCT gwlad FROM dinas
SELECT d.cod_dinas, d.enw_dinas, d.talaith, d.gwlad FROM dinas d
SELECT dinas.enw_dinas, dinas.cod_dinas, dinas.talaith, dinas.gwlad FROM dinas
SELECT lledred, hydred FROM dinas WHERE enw_dinas = 'Baltimore'
SELECT lledred, hydred FROM dinas WHERE enw_dinas = 'Baltimore'
SELECT enw_dinas FROM dinas WHERE talaith = 'PA'
SELECT enw_dinas FROM dinas WHERE talaith = 'PA'
SELECT "enw_dinas", "talaith", "gwlad" FROM "dinas" WHERE "gwlad" = 'Canada'
SELECT COUNT(DISTINCT dinas.cod_dinas) FROM dinas WHERE dinas.gwlad = 'Canada'
SELECT enw_dinas FROM dinas ORDER BY lledred
SELECT enw_dinas FROM dinas WHERE gwlad = 'UDA' ORDER BY lledred
SELECT d.talaith, COUNT(d.cod_dinas) AS nifer_dinasoedd FROM dinas d GROUP BY d.talaith ORDER BY d.talaith
SELECT d.talaith, COUNT(d.cod_dinas) AS num_dinas FROM dinas d GROUP BY d.talaith HAVING COUNT(d.cod_dinas) > 1 ORDER BY d.talaith
SELECT d.gwlad, COUNT(d.cod_dinas) AS nifer_dinasoedd FROM dinas d GROUP BY d.gwlad
SELECT d.gwlad, COUNT(d.cod_dinas) AS num_dinas FROM dinas d GROUP BY d.gwlad HAVING COUNT(d.cod_dinas) > 1 ORDER BY num_dinas DESC
SELECT DISTINCT t.talaith FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY t.talaith HAVING COUNT(DISTINCT d.cod_dinas) >= 2
SELECT t.talaith FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 GROUP BY d.talaith, d.cod_dinas HAVING COUNT(DISTINCT CASE WHEN p.cod_dinas1 = d.cod_dinas THEN 1 ELSE NULL END + CASE WHEN p.cod_dinas2 = d.cod_dinas THEN 1 ELSE NULL END) >= 2
SELECT t.talaith, COUNT(d.cod_dinas) AS nifer_dinasoedd FROM dinas d JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY t.talaith ORDER BY nifer_dinasoedd DESC LIMIT 1
SELECT t.talaith FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 GROUP BY d.talaith ORDER BY COUNT(d.cod_dinas) DESC LIMIT 1
SELECT gwlad, COUNT(*) AS nifer_dinasoedd FROM dinas GROUP BY gwlad ORDER BY nifer_dinasoedd ASC LIMIT 1
SELECT gwlad FROM dinas JOIN pellter_uniongyrchol ON cod_dinas1 = cod_dinas UNION SELECT gwlad FROM dinas JOIN pellter_uniongyrchol ON cod_dinas2 = cod_dinas GROUP BY gwlad HAVING COUNT(*) = (SELECT MIN(COUNT(*)) FROM dinas JOIN pellter_uniongyrchol ON cod_dinas1 = cod_dinas UNION SELECT COUNT(*) FROM dinas JOIN pellter_uniongyrchol ON cod_dinas2 = cod_dinas GROUP BY gwlad)
SELECT "enw_cyntaf", "cyfenw" FROM "myfyriwr" JOIN "dinas" ON "myfyriwr"."cod_dinas" = "dinas"."cod_dinas" WHERE "dinas"."talaith" = 'MD'
SELECT CONCAT(cyfenw, ' ', enw_cyntaf) AS enwau_llawn FROM myfyriwr WHERE cod_dinas IN ( SELECT cod_dinas1 FROM pellter_uniongyrchol WHERE cod_dinas1 = 'MD' UNION SELECT cod_dinas2 FROM pellter_uniongyrchol WHERE cod_dinas2 = 'MD' )
SELECT id_myfyriwr, cyfenw, enw_cyntaf, oedran, rhyw, cod_dinas FROM myfyriwr WHERE cod_dinas IN ( SELECT cod_dinas2 FROM pellter_uniongyrchol WHERE cod_dinas2 IN (SELECT cod_dinas FROM dinas WHERE gwlad = 'Tsieina') )
SELECT COUNT(*) FROM myfyriwr WHERE cod_dinas IN (SELECT cod_dinas FROM dinas WHERE gwlad = 'Tsieina')
SELECT enw_cyntaf, prif_bwnc FROM myfyriwr WHERE cod_dinas = 'Baltimore' AND prif_bwnc IS NOT NULL
SELECT "enw_cyntaf", "prif_bwnc" FROM "myfyriwr" WHERE "cod_dinas" = 'BALTIMORE' AND "talaith" = 'MD'
SELECT COUNT(*) AS nifer_myfyrwyr, gwlad FROM myfyriwr JOIN dinas ON myfyriwr.cod_dinas = dinas.cod_dinas GROUP BY gwlad
SELECT COUNT("id_myfyriwr") AS count_fyfyrwyr_per_country FROM "myfyriwr" JOIN "dinas" ON "myfyriwr"."cod_dinas" = "dinas"."cod_dinas" GROUP BY "dinas"."gwlad" HAVING COUNT("id_myfyriwr") > 0 ORDER BY "dinas"."gwlad"
SELECT COUNT(*) AS nifer_myfyrwyr FROM myfyriwr
SELECT COUNT("id_myfyriwr") AS count_fyfyrwyr_per_dinas, "cod_dinas" AS dinas_code FROM "myfyriwr" GROUP BY "cod_dinas" HAVING COUNT("id_myfyriwr") > 0 ORDER BY "cod_dinas"
SELECT t.talaith, COUNT(m.id_myfyriwr) AS nifer_fyfyrwyr FROM dinas t LEFT JOIN "myfyriwr" m ON t.cod_dinas = m.cod_dinas GROUP BY t.talaith ORDER BY nifer_fyfyrwyr DESC LIMIT 1
SELECT t.talaith FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.talaith, d.cod_dinas HAVING COUNT(m.id_myfyriwr) = (SELECT MAX(COUNT(m2.id_myfyriwr)) FROM dinas d2 JOIN pellter_uniongyrchol p2 ON d2.cod_dinas = p2.cod_dinas1 OR d2.cod_dinas = p2.cod_dinas2 JOIN myfyriwr m2 ON d2.cod_dinas = m2.cod_dinas GROUP BY d2.talaith, d2.cod_dinas)
SELECT gwlad, COUNT(*) AS nifer_mryfyrwyr FROM myfyriwr JOIN dinas ON myfyriwr.cod_dinas = dinas.cod_dinas GROUP BY gwlad ORDER BY nifer_mryfyrwyr ASC LIMIT 1
SELECT gwlad, COUNT(*) AS myfyriwr_count FROM myfyriwr JOIN dinas ON myfyriwr.cod_dinas = dinas.cod_dinas GROUP BY gwlad ORDER BY myfyriwr_count ASC LIMIT 1
SELECT d.enw_dinas FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.cod_dinas, d.enw_dinas HAVING COUNT(m.id_myfyriwr) >= 3
SELECT d.enw_dinas FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.cod_dinas, d.enw_dinas HAVING COUNT(m.id_myfyriwr) >= 3
SELECT DISTINCT t.talaith FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas GROUP BY d.cod_dinas, t.talaith HAVING COUNT(m.id_myfyriwr) > 5
SELECT DISTINCT t.talaith FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 JOIN myfyriwr m ON d.cod_dinas = m.cod_dinas WHERE m.prif_bwnc > 5 GROUP BY d.cod_dinas, t.talaith HAVING COUNT(m.id_myfyriwr) > 5
SELECT DISTINCT "id_myfyriwr" FROM "myfyriwr" WHERE "cod_dinas" NOT IN ( SELECT "cod_dinas2" FROM "pellter_uniongyrchol" UNION SELECT "cod_dinas1" FROM "pellter_uniongyrchol" )
SELECT id_myfyriwr FROM myfyriwr WHERE cod_dinas NOT IN (SELECT cod_dinas FROM pellter_uniongyrchol)
SELECT DISTINCT m.id_myfyriwr FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas WHERE m.rhyw = 'F' AND d.talaith = 'PA'
SELECT id_myfyriwr FROM myfyriwr WHERE talaith IN ( SELECT talaith FROM dinas WHERE cod_dinas IN ( SELECT cod_dinas1 FROM pellter_uniongyrchol WHERE pellter = 1 ) )
SELECT DISTINCT m.id_myfyriwr FROM myfyriwr m JOIN pellter_uniongyrchol p ON m.cod_dinas = p.cod_dinas1 OR m.cod_dinas = p.cod_dinas2 WHERE m.rhyw = 'Gwrywaidd' AND (p.cod_dinas1 IS NULL OR p.cod_dinas2 IS NULL) AND m.cod_dinas NOT IN (SELECT cod_dinas FROM dinas WHERE talaith = 'UDA')
SELECT DISTINCT m.id_myfyriwr FROM myfyriwr m JOIN pellter_uniongyrchol p ON m.cod_dinas = p.cod_dinas1 OR m.cod_dinas = p.cod_dinas2 WHERE m.rhyw = 'Gwrywaidd' AND NOT EXISTS ( SELECT 1 FROM pellter_uniongyrchol p2 WHERE p2.cod_dinas1 = m.cod_dinas AND p2.cod_dinas2 = m.cod_dinas )
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = 'BAL' AND cod_dinas2 = 'CHI'
SELECT SUM(pellter) AS pellter_rhyw FROM pellter_uniongyrchol WHERE (cod_dinas1 = 'BAL' OR cod_dinas2 = 'BAL') AND (cod_dinas1 = 'CHI' OR cod_dinas2 = 'CHI')
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = 'Boston' AND cod_dinas2 = 'Newark'
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = 'Boston' AND cod_dinas2 = 'Newark' OR cod_dinas1 = 'Newark' AND cod_dinas2 = 'Boston'
SELECT AVG(p.pellter) AS cyfartalog, MIN(p.pellter) AS lleiaf, MAX(p.pellter) AS mwyaf FROM pellter_uniongyrchol p JOIN dinas d1 ON p.cod_dinas1 = d1.cod_dinas JOIN dinas d2 ON p.cod_dinas2 = d2.cod_dinas
SELECT AVG(p.pellter) AS cyfartalog, MIN(p.pellter) AS lleiaf, MAX(p.pellter) AS mwyaf FROM pellter_uniongyrchol p JOIN dinas d1 ON p.cod_dinas1 = d1.cod_dinas JOIN dinas d2 ON p.cod_dinas2 = d2.cod_dinas
SELECT d.enw_dinas FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 ORDER BY p.pellter DESC LIMIT 2
SELECT DISTINCT d.cod_dinas FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 WHERE p.pellter = (SELECT MAX(pellter) FROM pellter_uniongyrchol)
SELECT d.enw_dinas, p.pellter FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 WHERE p.pellter > ( SELECT AVG(p.pellter) FROM pellter_uniongyrchol p ) LIMIT 2
SELECT DISTINCT d.cod_dinas FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 WHERE p.pellter > ( SELECT AVG(pellter) FROM pellter_uniongyrchol ) UNION SELECT DISTINCT d.cod_dinas FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas2 WHERE p.pellter > ( SELECT AVG(pellter) FROM pellter_uniongyrchol )
SELECT d.enw_dinas, d.talaith FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 WHERE p.pellter < 1000 LIMIT 2
SELECT DISTINCT d.cod_dinas FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 OR d.cod_dinas = p.cod_dinas2 WHERE p.pellter < 1000
SELECT SUM(pellter) AS cyfanswm_pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = 'BAL' OR cod_dinas2 = 'BAL'
SELECT SUM(pellter) AS swm_y_pellteroedd FROM pellter_uniongyrchol WHERE cod_dinas1 = 'BAL' OR cod_dinas2 = 'BAL'
SELECT AVG(pellter) AS cyfartalog_pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = 'Boston' OR cod_dinas2 = 'Boston'
SELECT AVG(pellter) AS pellter_cyfartalog FROM pellter_uniongyrchol WHERE cod_dinas1 = 'Boston' OR cod_dinas2 = 'Boston'
SELECT d.enw_dinas FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 WHERE p.cod_dinas2 IN ( SELECT cod_dinas FROM dinas WHERE enw_dinas = 'Chicago' )
SELECT d.enw_dinas FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 WHERE d.gwlad = 'Unwyl' -- Assuming Chicago is in "Unwyl" (Wales) for this example AND ( (d.cod_dinas = 'LLN' AND p.pellter = 1) -- Hypothetical example with distances OR (d.cod_dinas = 'CWN' AND p.pellter = 2) ) ORDER BY p.pellter ASC LIMIT 1
SELECT enw_dinas FROM dinas WHERE gwlad = 'Unwyl' AND hydred > (SELECT hydred FROM dinas WHERE enw_dinas = 'Boston')
SELECT d.enw_dinas FROM dinas d JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 WHERE p.pellter = (SELECT MAX(pellter) FROM pellter_uniongyrchol) AND d.talaith = 'Boston'
SELECT d.cod_dinas, SUM(p.pellter) AS cyfanswm_pellter FROM dinas d LEFT JOIN pellter_uniongyrchol p ON d.cod_dinas IN (p.cod_dinas1, p.cod_dinas2) GROUP BY d.cod_dinas
SELECT d.cod_dinas, SUM(p.pellter) AS swm_pellteroedd FROM dinas d LEFT JOIN pellter_uniongyrchol p ON d.cod_dinas IN (p.cod_dinas1, p.cod_dinas2) GROUP BY d.cod_dinas
SELECT d.enw_dinas, AVG(p.pellter) AS pellter_cyfartalog FROM dinas d LEFT JOIN pellter_uniongyrchol p ON d.cod_dinas IN (p.cod_dinas1, p.cod_dinas2) GROUP BY d.cod_dinas, d.enw_dinas
SELECT d.enw_dinas, AVG(p.pellter) AS pellteroedd_cyfartalog FROM dinas d LEFT JOIN pellter_uniongyrchol p ON d.cod_dinas IN (p.cod_dinas1, p.cod_dinas2) GROUP BY d.cod_dinas, d.enw_dinas
SELECT m.id_myfyriwr, m.cyfenw, m.enw_cyntaf, d.enw_dinas, d.talaith, d.gwlad FROM myfyriwr m JOIN pellter_uniongyrchol p ON m.cod_dinas = p.cod_dinas1 JOIN pellter_uniongyrchol p2 ON m.cod_dinas = p.cod_dinas2 JOIN dinas d ON m.cod_dinas = d.cod_dinas WHERE m.enw_cyntaf = 'Smith' AND m.cyfenw = 'Linda' OR (m.enw_cyntaf = 'Kim' AND m.cyfenw = 'Tracy') AND EXISTS ( SELECT 1 FROM pellter_uniongyrchol p3 WHERE p3.cod_dinas1 = p.cod_dinas2 )
SELECT p.pellter FROM pellter_uniongyrchol p JOIN "myfyriwr" m1 ON p.cod_dinas1 = m1.cod_dinas JOIN "dinas" d1 ON p.cod_dinas1 = d1.cod_dinas JOIN "myfyriwr" m2 ON p.cod_dinas2 = m2.cod_dinas JOIN "dinas" d2 ON p.cod_dinas2 = d2.cod_dinas WHERE m1.enw_cyntaf = 'Linda Smith' OR m1.enw_cyntaf = 'Tracy Kim' AND m2.enw_cyntaf = 'Tracy Kim' OR m2.enw_cyntaf = 'Linda Smith'
SELECT enw_cyntaf, cyfenw FROM myfyriwr WHERE cod_dinas IN ( SELECT cod_dinas2 FROM pellter_uniongyrchol WHERE cod_dinas1 = (SELECT cod_dinas FROM dinas WHERE enw_dinas = 'Linda Smith') )
SELECT CONCAT(cyfenw, ' ', enw_cyntaf) AS enw_llawn FROM myfyriwr WHERE cod_dinas IN ( SELECT cod_dinas1 FROM pellter_uniongyrchol WHERE cod_dinas2 = 'LINDA_SMITH' )
SELECT t.talaith FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas WHERE m.enw_cyntaf = 'Linda' AND m.cod_dinas IN ( SELECT cod_dinas1 FROM pellter_uniongyrchol WHERE pellter = 1 )
SELECT t.talaith FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas WHERE m.enw_cyntaf = 'Linda' AND m.id_myfyriwr IN ( SELECT m2.id_myfyriwr FROM myfyriwr m2 JOIN pellter_uniongyrchol p ON m2.cod_dinas = p.cod_dinas1 WHERE p.pellter = 1 AND m2.enw_cyntaf = 'Linda' LIMIT 1 )
SELECT m.enw, m.oedran FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE m.oedran > 30
SELECT m.enw, m.oedran FROM morwyr m WHERE m.oedran > 30
SELECT m.enw, m.oedran FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE m.oedran > 30
SELECT m.enw, m.oedran FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE m.oedran < 30
SELECT c.enw, c.lliw FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch WHERE EXISTS (SELECT 1 FROM morwyr m WHERE m.id_morwr = 1 AND m.id_morwr = a.id_morwr)
SELECT DISTINCT c.id_cwch FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch WHERE EXISTS ( SELECT 1 FROM morwyr m WHERE m.id_morwr = 1 AND a.id_morwr = m.id_morwr )
SELECT "enw" FROM "cychod" WHERE "id_cwch" = 102
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_cwch = 102
SELECT DISTINCT id_cwch FROM archebion
SELECT DISTINCT c.id_cwch FROM archebion a JOIN cychod c ON a.id_cwch = c.id_cwch WHERE a.id_morwr IN (SELECT id_morwr FROM morwyr)
SELECT m.enw FROM morwyr m WHERE m.enw LIKE '%e%'
SELECT m.enw FROM morwyr m WHERE m.enw LIKE '%e%'
SELECT DISTINCT m.id_morwr FROM morwyr m WHERE m.oedran > ( SELECT MAX(m2.oedran) FROM morwyr m2 WHERE m2.id_morwr != m.id_morwr )
SELECT DISTINCT a.id_morwr FROM morwyr a JOIN archebion b ON a.id_morwr = b.id_morwr JOIN morwyr c ON b.id_cwch = c.id_morwr AND c.oedran < a.oedran WHERE c.id_morwr != a.id_morwr
SELECT m.enw FROM morwyr m WHERE m.id_morwr NOT IN ( SELECT id_morwr FROM morwyr WHERE sgor > 7 ) AND m.id_morwr IN ( SELECT id_morwr FROM morwyr WHERE oedran > ( SELECT MAX(oedran) FROM morwyr WHERE sgor > 7 ) )
SELECT DISTINCT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE EXISTS ( SELECT 1 FROM morwyr m2 WHERE m2.id_morwr != m.id_morwr AND m2.sgor > 7 AND ( SELECT COUNT(*) FROM archebion a2 WHERE a2.id_morwr = m2.id_morwr AND a2.diwrnod = (SELECT MAX(diwrnod) FROM archebion a3 WHERE a3.id_morwr = m.id_morwr) ) = 0 )
SELECT m.id_morwr, m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr GROUP BY m.id_morwr, m.enw HAVING COUNT(a.id_cwch) >= 1
SELECT m.enw, m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr GROUP BY m.id_morwr, m.enw HAVING COUNT(a.id_cwch) >= 1
SELECT m.id_morwr, m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr GROUP BY m.id_morwr, m.enw HAVING COUNT(a.id_cwch) > 1
SELECT DISTINCT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr GROUP BY m.id_morwr, m.enw HAVING COUNT(a.id_cwch) >= 2
SELECT DISTINCT m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT m.sgor FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT m.id_morwr AS sid, m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT m.enw, m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT DISTINCT m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT DISTINCT m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT m.id_morwr AS sid, m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT m.id_morwr, m.enw FROM morwyr m WHERE EXISTS ( SELECT 1 FROM archebion a WHERE a.id_morwr = m.id_morwr AND ( (SELECT c.lliw FROM cychod c WHERE c.id_cwch = a.id_cwch) IN ('coch', 'glas') ) )
SELECT DISTINCT m.id_morwr FROM morwyr m LEFT JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_morwr IS NULL
SELECT DISTINCT m.id_morwr FROM morwyr m LEFT JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_morwr IS NULL
SELECT m.enw, m.id_morwr FROM morwyr m LEFT JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_cwch IS NULL
SELECT m.enw, m.id_morwr FROM morwyr m LEFT JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_morwr IS NULL
SELECT m.id_morwr FROM morwyr m LEFT JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_morwr IS NULL
SELECT DISTINCT m.id_morwr FROM morwyr m LEFT JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_morwr IS NULL
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_cwch = 103
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_cwch = (SELECT id_cwch FROM cychod WHERE id_cwch = 103)
SELECT m.enw FROM morwyr m WHERE m.id_morwr NOT IN ( SELECT id_morwr FROM archebion a JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.enw = 'Luis' ) AND m.sgor > ( SELECT MAX(sgor) FROM morwyr m2 WHERE m2.enw = 'Luis' )
SELECT m.enw FROM morwyr m WHERE EXISTS ( SELECT 1 FROM archebion a WHERE a.id_morwr = m.id_morwr AND ( SELECT COUNT(*) FROM morwyr m2 WHERE m2.enw = 'Luis' AND m2.sgor < m.sgor ) > 0 )
SELECT m.enw FROM morwyr m WHERE m.id_morwr NOT IN ( SELECT am.id_morwr FROM archebion am WHERE EXISTS ( SELECT 1 FROM archebion a2 WHERE a2.id_morwr = am.id_morwr AND a2.diwrnod = 'Luis' ) ) AND m.sgor > ( SELECT MAX(sgor) FROM morwyr WHERE enw = 'Luis' )
SELECT m.enw FROM morwyr m WHERE m.id_morwr IN ( SELECT id_morwr FROM archebion a WHERE a.diwrnod IN ( SELECT c.id_cwch FROM cychod c WHERE c.enw = 'Luis' ) ) AND m.sgor > ( SELECT MAX(sgor) FROM morwyr WHERE enw = 'Luis' )
SELECT m.enw, m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE m.sgor > 2
SELECT m.enw, m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE m.sgor >= 3
SELECT m.enw, m.oedran FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.diwrnod = (SELECT MIN(diwrnod) FROM archebion)
SELECT m.enw, m.oedran FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE m.oedran = (SELECT MAX(oedran) FROM morwyr)
SELECT COUNT(*) AS faint_o_forwyr FROM morwyr
SELECT COUNT(*) AS "NumberOfFaintMorwyr" FROM archebion a JOIN morwyr m ON a.id_morwr = m.id_morwr WHERE m.oedran > 0 AND m.sgor > 0
SELECT AVG(oedran) AS oedran_cyfartalog FROM morwyr WHERE sgor = 7
SELECT AVG(oedran) AS oedran_cyfartalog FROM morwyr WHERE sgor >= 7
SELECT m.enw FROM morwyr m WHERE m.enw LIKE 'D%'
SELECT COUNT(*) AS nifer_morwyr FROM morwyr WHERE enw LIKE 'D%'
SELECT AVG(m.sgor) AS sgor_cyfartalog, MAX(m.oedran) AS oedran_mwyaf FROM morwyr m
SELECT AVG(m.sgor) AS sgor_cyfartalog, MAX(m.oedran) AS oedran_mwyaf FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr
SELECT COUNT(*) AS nifer_archebion FROM archebion GROUP BY id_cwch
SELECT COUNT(*) AS cychod_count FROM cychod WHERE EXISTS ( SELECT 1 FROM archebion WHERE id_cwch = cychod.id_cwch )
SELECT COUNT(*) AS nifer_archebion FROM archebion WHERE id_cwch > 50 GROUP BY id_cwch
SELECT COUNT(*) AS count_archebion FROM archebion WHERE id_cwch IN ( SELECT id_cwch FROM cychod WHERE id_cwch > 50 )
SELECT COUNT(*) AS nifer_archebion FROM archebion JOIN cychod ON archebion.id_cwch = cychod.id_cwch WHERE cychod.lliw != 'enw' -- Assuming "lliw" is a unique identifier
SELECT COUNT(*) AS count_archebion FROM archebion WHERE id_cwch IN ( SELECT id_cwch FROM cychod WHERE id_cwch IN ( SELECT id_cwch FROM archebion GROUP BY id_cwch HAVING COUNT(DISTINCT id_morwr) > 1 ) )
SELECT COUNT(*) AS nifer_archebion FROM archebion WHERE EXISTS ( SELECT 1 FROM cychod WHERE id_cwch = archebion.id_cwch AND EXISTS ( SELECT 1 FROM morwyr WHERE id_morwr = archebion.id_morwr AND id_morwr > 1 ) )
SELECT c.enw AS cwch_enw, a.diwrnod FROM archebion a JOIN cychod c ON a.id_cwch = c.id_cwch WHERE EXISTS ( SELECT 1 FROM morwyr m WHERE m.id_morwr = a.id_morwr AND m.id_morwr > 1 )
SELECT AVG(m.sgor) AS sgor_cyfartalog, AVG(m.oedran) AS oedran_cyfartalog FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'coch' GROUP BY m.id_morwr
SELECT AVG(m.sgor) AS sgor_cyfartalog, AVG(m.oedran) AS oedran_cyfartalog FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'coch'
SELECT enw, sgor, oedran FROM morwyr ORDER BY sgor DESC, oedran DESC
SELECT m.enw, m.sgor, m.oedran FROM morwyr m ORDER BY m.sgor DESC, m.oedran DESC
SELECT SUM(COUNT(*) OVER (PARTITION BY c.id_cwch)) AS cyfanswm_cychod FROM archebion a JOIN cychod c ON a.id_cwch = c.id_cwch
SELECT c.enw, c.lliw FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch WHERE a.diwrnod NOT IN ('cychod 1', 'cychod 2', 'cychod 3')
SELECT c.enw FROM cychod c WHERE c.lliw = 'coch'
SELECT COUNT(*) AS faint_coch FROM cychod WHERE lliw = 'coch'
SELECT c.enw FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch JOIN morwyr m ON m.id_morwr = a.id_morwr WHERE m.oedran BETWEEN 20 AND 30
SELECT c.enw FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch JOIN morwyr m ON m.id_morwr = a.id_morwr WHERE m.oedran BETWEEN 20 AND 30
SELECT m.enw FROM morwyr m WHERE m.id_morwr IN ( SELECT ar.id_morwr FROM archebion ar WHERE ar.id_cwch IN (SELECT id_cwch FROM cychod WHERE lliw = 'coch') ) AND m.sgor > ( SELECT AVG(sgor) FROM morwyr WHERE id_morwr IN ( SELECT ar.id_morwr FROM archebion ar WHERE ar.id_cwch IN (SELECT id_cwch FROM cychod WHERE lliw = 'coch') ) )
SELECT m.enw FROM morwyr m WHERE m.id_morwr IN ( SELECT ar.id_morwr FROM archebion ar WHERE ar.id_cwch IN (SELECT id_cwch FROM cychod WHERE lliw = 'coch') ) AND m.sgor > ( SELECT MAX(sgor) FROM morwyr WHERE id_morwr NOT IN ( SELECT ar.id_morwr FROM archebion ar WHERE ar.id_cwch IN (SELECT id_cwch FROM cychod WHERE lliw = 'coch') ) )
SELECT MAX(sgor) FROM morwyr
SELECT MAX(sgor) FROM morwyr
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.enw = 'Melon'
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.enw = 'Melon'
SELECT m.enw, m.oedran FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr ORDER BY m.sgor DESC
SELECT m.enw, m.oedran FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr ORDER BY m.sgor DESC
SELECT "model" FROM "clustffon" ORDER BY "pris" DESC LIMIT 1
SELECT c.id_clustffon, c.model, c.dosbarth, c.gwneuthuriad, c.padiau_clust, c.pris FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon JOIN siop si ON s.id_siop = si.id_siop WHERE c.pris = (SELECT MAX(pris) FROM clustffon)
SELECT DISTINCT "model" FROM "clustffon" ORDER BY "dosbarth"
SELECT "model" FROM "clustffon" ORDER BY "dosbarth" ASC
SELECT c.dosbarth, COUNT(*) AS nifer FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon GROUP BY c.dosbarth ORDER BY nifer DESC LIMIT 1
SELECT c.dosbarth, COUNT(s.id_clustffon) AS nifer_clustffon FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon GROUP BY c.dosbarth ORDER BY nifer_clustffon DESC LIMIT 1
SELECT c.id_clustffon, c.dosbarth FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon GROUP BY c.id_clustffon, c.dosbarth HAVING COUNT(s.id_clustffon) > 2
SELECT c.id_clustffon, c.dosbarth FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon GROUP BY c.id_clustfon, c.dosbarth HAVING COUNT(s.id_clustffon) <= 2
SELECT c.id_clustffon, c.dosbarth, COUNT(s.id_siop) AS nifer_clustffon FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon JOIN siop si ON s.id_siop = si.id_siop WHERE c.pris > 200 GROUP BY c.id_clustffon, c.dosbarth ORDER BY c.dosbarth
SELECT c.id_clustffon, c.model, c.dosbarth, c.padiau_clust FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon WHERE s.nifer * c.pris > 200 GROUP BY c.id_clustffon, c.model, c.dosbarth, c.padiau_clust HAVING SUM(s.nifer) > 0 AND MIN(c.pris) > 200 / SUM(s.nifer)
SELECT c.dosbarth, COUNT(s.id_siop) AS nifer_badlau FROM clustffon c LEFT JOIN stoc s ON c.id_clustffon = s.id_clustffon GROUP BY c.dosbarth HAVING COUNT(s.id_siop) > 1 ORDER BY nifer_badlau DESC
SELECT COUNT(DISTINCT "id_clustffon") AS nifer_badau_clust FROM "stoc"
SELECT c.id_clustffon, c.model, c.dosbarth FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon JOIN siop si ON s.id_siop = si.id_siop GROUP BY c.id_clustffon HAVING SUM(s.nifer) >= 2 ORDER BY SUM(s.nifer) DESC LIMIT 2
SELECT c.id_clustffon, c.padiau_clust FROM stoc s JOIN clustffon c ON s.id_clustffon = c.id_clustffon GROUP BY s.id_clustffon, c.padiau_clust ORDER BY SUM(s.nifer) DESC LIMIT 2
SELECT "model", "dosbarth", "gwneuthuriad" FROM "clustffon" ORDER BY "id_clustffon"
SELECT c.model, c.dosbarth, c.gwneuthuriad, c.pris FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon JOIN siop si ON s.id_siop = si.id_siop WHERE c.pris = (SELECT MAX(pris) FROM clustffon)
SELECT AVG(pris) AS cyfartalog_pris FROM clustffon
SELECT c.model, c.gwneuthuriad, AVG(s.nifer * c.pris) AS cyfartaledd_cost FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon GROUP BY c.model, c.gwneuthuriad ORDER BY c.gwneuthuriad, c.model
SELECT c.dosbarth FROM clustffon c WHERE c.padiau_clust IN ('Powlenni', 'Padiau Cysur')
SELECT DISTINCT c.dosbarth FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon WHERE c.padiau_clust IN ('Powlenni', 'Padiau Cysur')
SELECT c.id_clustffon, c.padiau_clust FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon WHERE NOT EXISTS ( SELECT 1 FROM stoc s2 JOIN clustffon c2 ON s2.id_clustffon = c2.id_clustffon WHERE c2.gwneuthuriad = 'Plastig' AND s2.id_clustffon = c.id_clustffon )
SELECT c.id_clustffon, c.model, c.dosbarth, c.gwneuthuriad, c.padiau_clust, c.pris FROM clustffon c LEFT JOIN stoc s ON c.id_clustffon = s.id_clustffon WHERE c.gwneuthuriad != 'Plastig' OR s.id_siop IS NULL
SELECT c.model FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon JOIN siop si ON s.id_siop = si.id_siop JOIN ( SELECT siop.id_siop, AVG(s.pris) AS avg_price FROM siop JOIN stoc ON siop.id_siop = stoc.id_siop GROUP BY siop.id_siop ) avg ON si.id_siop = avg.id_siop WHERE c.pris < avg.avg_price
SELECT c.model FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon JOIN siop si ON s.id_siop = si.id_siop WHERE c.pris < ( SELECT AVG(pris) FROM clustffon ) GROUP BY c.id_clustffon, c.model HAVING COUNT(s.id_siop) > 0
SELECT s.enw FROM siop s ORDER BY s.dyddiad_agor
SELECT s.enw FROM siop s ORDER BY s.dyddiad_agor
SELECT s.enw, s.parcio FROM siop s JOIN stoc st ON s.id_siop = st.id_siop WHERE s.cymdogaeth = 'Tarzana'
SELECT s.enw, s.parcio FROM siop s JOIN stoc st ON s.id_siop = st.id_siop WHERE s.cymdogaeth = 'Tarzana'
SELECT DISTINCT c.dosbarth FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon JOIN siop si ON s.id_siop = si.id_siop
SELECT COUNT(DISTINCT siop.cymdogaeth) AS nifer_cymdogaethau FROM siop JOIN stoc ON siop.id_siop = stoc.id_siop
SELECT s.cymdogaeth, SUM(s.nifer) AS total_stock FROM siop s LEFT JOIN stoc s_stoc ON s.id_siop = s_stoc.id_siop GROUP BY s.cymdogaeth ORDER BY s.cymdogaeth
SELECT s.enw, COUNT(s.id_siop) AS nifer_siopau FROM siop s JOIN stoc st ON s.id_siop = st.id_siop GROUP BY s.enw, s.id_siop HAVING COUNT(st.id_siop) > 1
SELECT s.enw, SUM(s.nifer) AS nifer_clustffon FROM siop s JOIN stoc st ON s.id_siop = st.id_siop JOIN clustffon c ON st.id_clustffon = c.id_clustffon GROUP BY s.id_siop, s.enw HAVING SUM(s.nifer) = (SELECT MAX(nifer_sum) FROM ( SELECT SUM(nifer) AS nifer_sum FROM stoc GROUP BY id_siop )) ORDER BY nifer_clustffon DESC LIMIT 1
SELECT siop.enw, SUM(stoc.nifer) AS cyfanswm_nifer FROM siop JOIN stoc ON siop.id_siop = stoc.id_siop JOIN clustffon ON stoc.id_clustffon = clustffon.id_clustffon GROUP BY siop.id_siop, siop.enw
SELECT s.enw FROM siop s JOIN stoc st ON s.id_siop = st.id_siop GROUP BY s.id_siop, s.enw HAVING COUNT(DISTINCT st.id_clustffon) > 1
SELECT siop.enw FROM siop LEFT JOIN stoc ON siop.id_siop = stoc.id_siop LEFT JOIN clustffon ON stoc.id_clustffon = clustffon.id_clustffon WHERE clustffon.id_clustffon IS NULL
SELECT c.id_clustffon, c.model, c.dosbarth FROM clustffon c LEFT JOIN stoc s ON c.id_clustffon = s.id_clustffon LEFT JOIN siop si ON s.id_siop = si.id_siop WHERE s.id_siop IS NULL AND NOT EXISTS ( SELECT 1 FROM stoc s2 WHERE s2.id_clustffon = c.id_clustffon )
SELECT c.model FROM clustffon c LEFT JOIN stoc s ON c.id_clustffon = s.id_clustffon LEFT JOIN siop si ON s.id_siop = si.id_siop WHERE s.id_siop IS NULL
SELECT c.id_clustffon, c.model, c.dosbarth, c.gwneuthuriad, c.padiau_clust, c.pris, (SELECT SUM(nifer) FROM stoc s WHERE s.id_clustffon = c.id_clustffon) AS total_stock FROM clustffon c JOIN siop s ON EXISTS (SELECT 1 FROM stoc WHERE id_siop = s.id_siop AND id_clustffon = c.id_clustffon) GROUP BY c.id_clustffon, c.model, c.dosbarth, c.gwneuthuriad, c.padiau_clust, c.pris ORDER BY total_stock DESC LIMIT 1
SELECT c.model FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon JOIN siop si ON s.id_siop = si.id_siop GROUP BY c.id_clustffon, c.model HAVING SUM(s.nifer) = (SELECT MAX(SUM(n.nifer)) FROM stoc n JOIN siop si2 ON n.id_siop = si2.id_siop JOIN clustffon c2 ON n.id_clustffon = c2.id_clustffon)
SELECT c.id_clustffon, c.model, c.dosbarth FROM clustffon c JOIN stoc s ON c.id_clustffon = s.id_clustffon JOIN siop w ON s.id_siop = w.id_siop WHERE w.enw = 'Woodman'
SELECT SUM(stoc.nifer) AS total_nifer FROM stoc JOIN siop ON stoc.id_siop = siop.id_siop JOIN clustffon ON stoc.id_clustffon = clustffon.id_clustffon WHERE siop.enw = 'Woodman'
SELECT s.cymdogaeth FROM siop s LEFT JOIN stoc st ON s.id_siop = st.id_siop LEFT JOIN clustffon cf ON st.id_clustffon = cf.id_clustffon WHERE cf.id_clustffon IS NULL
SELECT s.cymdogaeth FROM siop s LEFT JOIN stoc st ON s.id_siop = st.id_siop LEFT JOIN clustffon cf ON st.id_clustffon = cf.id_clustffon WHERE st.id_clustffon IS NULL
SELECT COUNT(*) FROM cynhadledd
SELECT SUM(1) AS cyfanswm_nifer_cynadledd FROM "cyfranogiad_cynhadledd"
SELECT DISTINCT enw_cynhadledd FROM cynhadledd
SELECT DISTINCT enw_cynhadledd FROM cynhadledd
SELECT c.enw_cynhadledd, c.blwyddyn, c.lleoliad FROM cynhadledd c
SELECT c.enw_cynhadledd, c.blwyddyn, c.lleoliad FROM cynhadledd c
SELECT c.enw_cynhadledd, COUNT(cc.id_cynhadledd) AS nifer_y_wythiau FROM cynhadledd c LEFT JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd GROUP BY c.id_cynhadledd, c.enw_cynhadledd
SELECT c.enw_cynhadledd, COUNT(cc.id_cynhadledd) AS faint_weithiau FROM cynhadledd c LEFT JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd GROUP BY c.id_cynhadledd, c.enw_cynhadledd
SELECT blwyddyn, COUNT(*) AS nifer_cynhadledd FROM cynhadledd GROUP BY blwyddyn ORDER BY blwyddyn
SELECT COUNT(DISTINCT id_cynhadledd) AS number_of_meetings_per_year FROM cynhadledd WHERE blwyddyn IN (SELECT DISTINCT blwyddyn FROM cynhadledd)
SELECT blwyddyn, COUNT(*) AS nifer_cynhadledd FROM cynhadledd GROUP BY blwyddyn ORDER BY nifer_cynhadledd ASC LIMIT 1
SELECT blwyddyn, COUNT(*) AS nifer_cynhadledd FROM cynhadledd GROUP BY blwyddyn ORDER BY nifer_cynhadledd ASC LIMIT 1
SELECT DISTINCT s.lleoliad FROM sefydliad s JOIN staff st ON s.id_sefydliad = st.id_sefydliad JOIN cyfranogiad_cynhadledd cc ON st.id_staff = cc.id_staff JOIN cynhadledd c ON cc.id_cynhadledd = c.id_cynhadledd WHERE c.lleoliad IS NOT NULL GROUP BY s.lleoliad HAVING COUNT(DISTINCT c.id_cynhadledd) >= 2
SELECT DISTINCT s.lleoliad FROM sefydliad s JOIN cynhadledd c ON s.id_sefydliad = c.id_cynhadledd JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd GROUP BY s.id_sefydliad, s.lleoliad HAVING COUNT(cc.id_cynhadledd) >= 2
SELECT s.enw_sefydliad, s.lleoliad, s.sefydlwyd FROM sefydliad s
SELECT s.enw_sefydliad, s.lleoliad, s.sefydlwyd FROM sefydliad s
SELECT COUNT(DISTINCT s.id_sefydliad) AS sefydliad_count FROM sefydliad s WHERE s.sefydlwyd BETWEEN 1850 AND 1900
SELECT COUNT(DISTINCT s.id_sefydliad) AS sefydliad_count FROM sefydliad s WHERE s.sefydlwyd BETWEEN 1850 AND 1900
SELECT sefydliad.enw_sefydliad, sefydliad.lleoliad FROM sefydliad WHERE sefydliad.sefydlwyd = (SELECT MAX(sefydliad.sefydlwyd) FROM sefydliad)
SELECT s.enw_sefydliad, s.lleoliad FROM sefydliad s JOIN staff st ON s.id_sefydliad = st.id_sefydliad WHERE s.sefydlwyd = (SELECT MAX(sefydlwyd) FROM sefydliad)
SELECT s.enw_sefydliad, COUNT(st.id_staff) AS nifer_staff FROM sefydliad s JOIN staff st ON s.id_sefydliad = st.id_sefydliad WHERE s.sefydlwyd > 1800 GROUP BY s.id_sefydliad, s.enw_sefydliad
SELECT s.enw_sefydliad, COUNT(c.id_staff) AS aelodau_staff FROM sefydliad s JOIN staff st ON s.id_sefydliad = st.id_sefydliad JOIN cyfranogiad_cynhadledd c ON st.id_staff = c.id_staff WHERE s.sefydlwyd > 1800 GROUP BY s.id_sefydliad, s.enw_sefydliad ORDER BY s.id_sefydliad
SELECT s.enw_sefydliad FROM sefydliad s LEFT JOIN staff st ON s.id_sefydliad = st.id_sefydliad WHERE st.id_staff IS NULL
SELECT s.enw_sefydliad FROM sefydliad s LEFT JOIN staff st ON s.id_sefydliad = st.id_sefydliad WHERE st.id_staff IS NULL
SELECT s.enw FROM staff s JOIN sefydliad s_sef ON s.id_sefydliad = s_sef.id_sefydliad WHERE s.oedran > (SELECT AVG(oedran) FROM staff)
SELECT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff WHERE s.oedran > ( SELECT AVG(oedran) FROM staff WHERE id_sefydliad IN (SELECT id_sefydliad FROM staff GROUP BY id_sefydliad) )
SELECT MIN(staff.oedran) AS oedran_mwyaf_ymag, MAX(staff.oedran) AS oedran_lleiaf_ymag FROM staff WHERE staff.cenedligrwydd = 'Unol Daleithiau'
SELECT MIN(oedran) AS oedrann_mae, MAX(oedran) AS oedrann_iaf FROM staff
SELECT DISTINCT c.enw_cynhadledd FROM cynhadledd c JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd JOIN staff s ON cc.id_staff = s.id_staff WHERE s.cenedligrwydd = 'Canada'
SELECT c.enw_cynhadledd FROM cynhadledd c JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd JOIN staff s ON cc.id_staff = s.id_staff WHERE s.cenedligrwydd = 'Canada'
SELECT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff WHERE c.rol IN ('Siaradwr', 'Noddwr')
SELECT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff WHERE c.rol IN ('Siaradwr', 'Noddwr')
SELECT DISTINCT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff WHERE c.rol IN ('ACL', 'Naccl')
SELECT DISTINCT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff WHERE c.id_cynhadledd IN ( SELECT id_cynhadledd FROM cynhadledd WHERE enw_cynhadledd IN ('ACL', 'NACCL') )
SELECT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff JOIN cynhadledd d ON c.id_cynhadledd = d.id_cynhadledd WHERE d.blwyddyn IN (2003, 2004)
SELECT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff JOIN cynhadledd d ON c.id_cynhadledd = d.id_cynhadledd WHERE d.blwyddyn IN (2003, 2004)
SELECT c.enw_cynhadledd, c.blwyddyn, COUNT(cc.id_staff) AS nifer_cyfranogwyr FROM cynhadledd c LEFT JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd GROUP BY c.id_cynhadledd, c.enw_cynhadledd, c.blwyddyn
SELECT c.id_cynhadledd, c.enw_cynhadledd, c.blwyddyn, (SELECT COUNT(*) FROM cyfranogiad_cynhadledd WHERE id_cynhadledd = c.id_cynhadledd) AS nifer_cyfranogwyr FROM cynhadledd c
SELECT c.enw_cynhadledd FROM cynhadledd c JOIN cyfranogiad_cynhadledd co ON c.id_cynhadledd = co.id_cynhadledd JOIN staff s ON co.id_staff = s.id_staff GROUP BY c.id_cynhadledd, c.enw_cynhadledd ORDER BY SUM(1) DESC LIMIT 2
SELECT c.enw_cynhadledd FROM cynhadledd c JOIN cyfranogiad_cynhadledd co ON c.id_cynhadledd = co.id_cynhadledd JOIN staff s ON co.id_staff = s.id_staff GROUP BY c.id_cynhadledd, c.enw_cynhadledd ORDER BY (SELECT COUNT(*) FROM cyfranogiad_cynhadledd co2 WHERE co2.id_cynhadledd = c.id_cynhadledd) DESC LIMIT 2
SELECT s.enw, s.cenedligrwydd FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff
SELECT DISTINCT s.enw, s.cenedligrwydd FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff WHERE c.id_cynhadledd IN ( SELECT id_cynhadledd FROM cynhadledd WHERE enw_cynhadledd LIKE '%ACL%' )
SELECT s.enw_sefydliad, s.lleoliad FROM sefydliad s WHERE NOT EXISTS ( SELECT 1 FROM staff st WHERE st.id_sefydliad = s.id_sefydliad AND EXISTS ( SELECT 1 FROM cyfranogiad_cynhadledd c WHERE c.id_staff = st.id_staff AND c.id_cynhadledd IN ( SELECT id_cynhadledd FROM cynhadledd WHERE blwyddyn = 2004 ) ) )
SELECT s.enw_sefydliad, s.lleoliad FROM sefydliad s LEFT JOIN staff st ON s.id_sefydliad = st.id_sefydliad LEFT JOIN cyfranogiad_cynhadledd cy ON st.id_staff = cy.id_staff WHERE s.sefydlwyd = 2004 AND cy.id_staff IS NULL
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran ASC LIMIT 1
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran ASC LIMIT 1
SELECT sgiliau_peilot.enw_peilot, awyrendy.lleoliad, (SELECT AVG(oedran) FROM sgiliau_peilot) AS oedran_cyfartalog FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE sgiliau_peilot.oedran < (SELECT AVG(oedran) FROM sgiliau_peilot) ORDER BY sgiliau_peilot.oedran DESC
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad < ( SELECT AVG(awyrendy.lleoliad) FROM awyrendy ) ORDER BY sgiliau_peilot.oedran ASC
SELECT sgiliau_peilot.enw_peilot, awyrendy.lleoliad FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE sgiliau_peilot.oedran < 30
SELECT sgiliau_peilot.enw_peilot, awyrendy.lleoliad, sgiliau_peilot.oedran FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE sgiliau_peilot.oedran < 30
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad = 'Piper Cub' AND sgiliau_peilot.oedran < 35
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.enw_awyren = 'Piper Cub' AND sgiliau_peilot.oedran < 35
SELECT lleoliad FROM awyrendy WHERE enw_awyren = 'F-14 Fighter'
SELECT lleoliad FROM awyrendy WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot WHERE oedran = 1)
SELECT a.enw_awyren, COUNT(s.enw_peilot) AS num_peilots FROM awyrendy a LEFT JOIN sgiliau_peilot s ON a.enw_awyren = s.enw_awyren GROUP BY a.enw_awyren HAVING COUNT(s.enw_peilot) > 1 ORDER BY num_peilots DESC
SELECT COUNT(DISTINCT awyrendy.lleoliad) AS nifer_leoliadau FROM awyrendy
SELECT a.enw_awyren, a.lleoliad FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE p.oedran = 32 AND p.enw_peilot = 'Jones'
SELECT a.enw_awyren FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE p.oedran = 32 AND p.enw_peilot = 'Jones'
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot WHERE sgiliau_peilot.oedran < 40
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > 40
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad = 'B-52 Bomber' AND sgiliau_peilot.oedran < 35
SELECT COUNT(DISTINCT sg.enw_peilot) AS count_b52_owners FROM sgiliau_peilot sg JOIN awyrendy aw ON sg.enw_awyren = aw.enw_awyren WHERE sg.oedran = 35 AND aw.lleoliad LIKE '%B-52%'
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad = 'Piper Cub' AND sgiliau_peilot.oedran = (SELECT MIN(oedran) FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad = 'Piper Cub')
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad = 'Piper Cub'
SELECT a.enw_awyren FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE a.lleoliad IS NOT NULL ORDER BY (SELECT COUNT(*) FROM sgiliau_peilot WHERE enw_awyren = a.enw_awyren) DESC LIMIT 1
SELECT a.enw_awyren FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE p.oedran = (SELECT MAX(oedran) FROM sgiliau_peilot)
SELECT a.enw_awyren, COUNT(s.enw_peilot) AS peilot_count FROM awyrendy a LEFT JOIN sgiliau_peilot s ON a.enw_awyren = s.enw_awyren GROUP BY a.enw_awyren ORDER BY peilot_count ASC LIMIT 1
SELECT a.enw_awyren, COUNT(s.enw_peilot) AS oedran FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren GROUP BY a.enw_awyren ORDER BY oedran DESC LIMIT 1
SELECT sgiliau_peilot.enw_peilot, awyrendy.lleoliad FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad = 'Chicago'
SELECT COUNT(DISTINCT sgiliau_peilot.enw_peilot) AS nifer_peilotiaid FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad = 'Chicago'
SELECT a.enw_awyren, a.lleoliad FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE p.oedran = 41 AND p.enw_peilot = 'Smith'
SELECT awyrendy.enw_awyren FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE sgiliau_peilot.enw_peilot = 'Smith' AND sgiliau_peilot.oedran = 41
SELECT a.enw_awyren, a.lleoliad FROM awyrendy a WHERE a.enw_awyren NOT IN ( SELECT DISTINCT enw_awyren FROM sgiliau_peilot )
SELECT COUNT(DISTINCT awyrendy.enw_awyren) AS nifer_awyrennau_gwahanol FROM sgiliau_peilot LEFT JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren
SELECT a.lleoliad FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE p.enw_peilot = 'Smith'
SELECT COUNT(DISTINCT awyrendy.enw_awyren) AS nifer_awyrennau FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE sgiliau_peilot.enw_peilot = 'Smith'
SELECT a.enw_awyren, a.lleoliad FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE p.oedran > 40
SELECT COUNT(DISTINCT awyrendy.enw_awyren) AS awyrennau_hedfani FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE sgiliau_peilot.oedran > 40
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE sgiliau_peilot.oedran BETWEEN 30 AND 40 ORDER BY sgiliau_peilot.oedran DESC
SELECT a.enw_awyren, s.oedran FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren WHERE s.oedran BETWEEN 30 AND 40 ORDER BY s.oedran ASC
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC
SELECT enw_peilot, oedran FROM sgiliau_peilot ORDER BY oedran DESC
SELECT a.lleoliad FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren ORDER BY p.enw_awyren
SELECT a.enw_awyren, a.lleoliad FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren ORDER BY p.enw_awyren
SELECT DISTINCT awyrendy.enw_awyren, awyrendy.lleoliad FROM awyrendy JOIN sgiliau_peilot ON awyrendy.enw_awyren = sgiliau_peilot.enw_awyren ORDER BY awyrendy.lleoliad
SELECT DISTINCT awyrendy.enw_awyren FROM awyrendy ORDER BY awyrendy.enw_awyren
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot WHERE sgiliau_peilot.oedran > 40 OR sgiliau_peilot.oedran < 30
SELECT COUNT(DISTINCT sgiliau_peilot.enw_peilot) AS nifer_peilotiaid FROM sgiliau_peilot WHERE sgiliau_peilot.oedran > 40 OR sgiliau_peilot.oedran < 30
SELECT sgiliau_peilot.enw_peilot, sgiliau_peilot.oedran FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad IN ('Piper Cub', 'F-14 Fighter') AND ( (awyrendy.lleoliad = 'Piper Cub' AND sgiliau_peilot.oedran > 35) OR (awyrendy.lleoliad = 'F-14 Fighter' AND sgiliau_peilot.oedran < 30) )
SELECT sgiliau_peilot.enw_peilot, sgiliau_peilot.oedran FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE ( awyrendy.lleoliad LIKE '%Piper Cub%' AND sgiliau_peilot.oedran > 35 OR awyrendy.lleoliad LIKE '%F-14 Fighter%' AND sgiliau_peilot.oedran < 30 )
SELECT s.oedran FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren WHERE a.lleoliad IN ('Piper Cub', 'B-52 Bomber') AND s.enw_awyren NOT IN ('B-52 Bomber')
SELECT DISTINCT sgiliau_peilot.enw_peilot FROM sgiliau_peilot LEFT JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad NOT IN ('Piper Cub', 'B-52 Bomber') OR awyrendy.lleoliad IS NULL
SELECT s.oedran FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren WHERE a.lleoliad IN ('Piper Cub', 'B-52 Bomber')
SELECT DISTINCT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad IN ('Piper Cub', 'B-52 Bomber')
SELECT AVG(oedran) AS cyfartalog_oedran, MIN(oedran) AS lleiaf_oedran FROM sgiliau_peilot
SELECT AVG(oedran) AS cyfartalog_oedran, MIN(oedran) AS lleiaf_oedran FROM sgiliau_peilot
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad IN ('Austin', 'Boston')
SELECT DISTINCT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad IN ('Austin', 'Boston')
SELECT s.oedran FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren WHERE a.lleoliad IN ('Piper Cub', 'F-14 Fighter')
SELECT DISTINCT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad IN ('Piper Cub', 'F-14 Fighter')
SELECT AVG(oedran) AS cyfartalog_oedran FROM sgiliau_peilot
SELECT AVG(oedran) AS cyfartalog_oedran FROM sgiliau_peilot
SELECT COUNT("enw_awyren") AS nifer_awyrennau FROM awyrendy
SELECT COUNT(*) AS nifer_cofnodion, enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren
SELECT a.enw_awyren, s.oedran AS hyd_peilot FROM awyrendy a JOIN sgiliau_peilot s ON a.enw_awyren = s.enw_awyren ORDER BY a.enw_awyren, s.oedran DESC LIMIT 1
SELECT awyren.enw_awyren, peilot.enw_peilot FROM awyrendy awyren JOIN sgiliau_peilot peilot ON awyren.enw_awyren = peilot.enw_awyren WHERE peilot.oedran = (SELECT MIN(oedran) FROM sgiliau_peilot) ORDER BY awyren.enw_awyren
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren ORDER BY sgiliau_peilot.oedran ASC LIMIT 1
SELECT DISTINCT awyrendy.enw_awyren, sgiliau_peilot.enw_peilot FROM awyrendy LEFT JOIN sgiliau_peilot ON awyrendy.enw_awyren = sgiliau_peilot.enw_awyren WHERE sgiliau_peilot.oedran = ( SELECT MIN(oedran) FROM sgiliau_peilot GROUP BY awyrendy.enw_awyren )
SELECT a.enw_awyren, MAX(s.oedran) AS oedran_mwyaf FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren GROUP BY a.enw_awyren, s.enw_peilot ORDER BY oedran_mwyaf DESC
SELECT sg.enw_peilot, MAX(sg.oedran) AS oedran_mwyaf FROM sgiliau_peilot sg LEFT JOIN awyrendy aw ON sg.enw_awyren = aw.enw_awyren GROUP BY sg.enw_peilot ORDER BY oedran_mwyaf DESC
SELECT awyrendy.enw_awyren, COUNT(sgiliau_peilot.enw_peilot) AS nifer_peilot, AVG(sgiliau_peilot.oedran) AS oedran_cyfartalog FROM awyrendy LEFT JOIN sgiliau_peilot ON awyrendy.enw_awyren = sgiliau_peilot.enw_awyren GROUP BY awyrendy.enw_awyren
SELECT awyrendy.lleoliad, COUNT(sgiliau_peilot.enw_peilot) AS beilotiaid, AVG(sgiliau_peilot.oedran) AS hoedrannau_cyfartalog FROM awyrendy LEFT JOIN sgiliau_peilot ON awyrendy.enw_awyren = sgiliau_peilot.enw_awyren GROUP BY awyrendy.lleoliad, awyrendy.enw_awyren ORDER BY awyrendy.lleoliad
SELECT COUNT(DISTINCT sgiliau_peilot.enw_peilot) AS nifer_peilot FROM sgiliau_peilot WHERE sgiliau_peilot.oedran < 35 AND sgiliau_peilot.enw_awyren IN ( SELECT awyrendy.enw_awyren FROM awyrendy WHERE awyrendy.lleoliad IS NOT NULL )
SELECT awyrendy.enw_awyren, awyrendy.lleoliad, (SELECT AVG(sgiliau_peilot.oedran) FROM sgiliau_peilot WHERE sgiliau_peilot.oedran < 35) AS cyfartalog_oedran, COUNT(sgiliau_peilot.enw_peilot) AS faint_peilotiaid FROM awyrendy LEFT JOIN sgiliau_peilot ON awyrendy.enw_awyren = sgiliau_peilot.enw_awyren WHERE awyrendy.enw_awyren IN ( SELECT DISTINCT awyrendy.enw_awyren FROM awyrendy JOIN sgiliau_peilot ON awyrendy.enw_awyren = sgiliau_peilot.enw_awyren WHERE sgiliau_peilot.oedran < 35 )
SELECT a.lleoliad FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE p.oedran = (SELECT MIN(oedran) FROM sgiliau_peilot)
SELECT a.lleoliad FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE p.oedran = (SELECT MIN(oedran) FROM sgiliau_peilot)
SELECT enw_peilot, oedran FROM sgiliau_peilot WHERE enw_awyren IN (SELECT enw_awyren FROM awyrendy WHERE lleoliad = 'Austin')
SELECT sgiliau_peilot.enw_peilot, sgiliau_peilot.oedran FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad = 'Austin'
SELECT "enw_peilot", "oedran" FROM "sgiliau_peilot" WHERE "oedran" > ( SELECT AVG("oedran") FROM "sgiliau_peilot" WHERE "enw_awyren" = ( SELECT "enw_awyren" FROM "awyrendy" WHERE "lleoliad" = 'Piper Cub' ) ) ORDER BY "oedran" DESC
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot WHERE sgiliau_peilot.oedran > ( SELECT MAX(sgiliau_peilot.oedran) FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad LIKE '%Piper Cub%' ) ORDER BY sgiliau_peilot.enw_peilot
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > 0 AND enw_awyren IN (SELECT enw_awyren FROM awyrendy WHERE lleoliad LIKE '%F-14%')
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE awyrendy.lleoliad LIKE '%F-14%' AND sgiliau_peilot.oedran > 0
SELECT DISTINCT a.enw_awyren, a.lleoliad FROM awyrendy a WHERE a.enw_awyren LIKE '%Bomber%'
SELECT DISTINCT awyrendy.enw_awyren FROM awyrendy WHERE awyrendy.enw_awyren LIKE '%Bomber%'
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > (SELECT oedran FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub')
SELECT sgiliau_peilot.enw_peilot, awyrendy.lleoliad FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren WHERE sgiliau_peilot.oedran < ( SELECT MIN(oedran) FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' )
SELECT enw FROM dosbarth WHERE arwynebedd_km = (SELECT MAX(arwynebedd_km) FROM dosbarth)
SELECT d.arwynebedd_km, d.gwefan_llywodraeth FROM dosbarth d JOIN dosbarth_llefarydd dl ON d.id_dosbarth = dl.id_dosbarth JOIN llefarydd l ON dl.id_llefarydd = l.id_llefarydd WHERE d.poblogaeth = (SELECT MIN(poblogaeth) FROM dosbarth)
SELECT d.enw, d.poblogaeth FROM dosbarth d WHERE d.arwynebedd_km > (SELECT AVG(arwynebedd_km) FROM dosbarth)
SELECT MAX("arwynebedd_km") AS "Arwynebedd Mwyaf", ROUND(AVG("arwynebedd_km"), 2) AS "Arwynebedd Cyfartalog" FROM "dosbarth"
SELECT SUM(dosbarth.poblogaeth) AS cyfanswm_poblogaeth FROM dosbarth JOIN dosbarth_llefarydd ON dosbarth.id_dosbarth = dosbarth_llefarydd.id_dosbarth JOIN llefarydd ON dosbarth_llefarydd.id_llefarydd = llefarydd.id_llefarydd WHERE dosbarth.arwynebedd_km IN ( SELECT arwynebedd_km FROM dosbarth ORDER BY arwynebedd_km DESC LIMIT 3 )
SELECT d.id_dosbarth, d.enw, d.gwefan_llywodraeth FROM dosbarth d ORDER BY d.poblogaeth
SELECT d.enw FROM dosbarth d WHERE d.gwefan_llywodraeth LIKE '%gov%'
SELECT d.id_dosbarth, d.enw FROM dosbarth d WHERE d.poblogaeth > 4000 OR d.arwynebedd_km > 3000
SELECT l.enw, ll.teitl_araith FROM llefarydd l JOIN dosbarth_llefarydd dl ON l.id_llefarydd = dl.id_llefarydd JOIN dosbarth d ON dl.id_dosbarth = d.id_dosbarth WHERE l.id_llefarydd IN ( SELECT dl.id_llefarydd FROM dosbarth_llefarydd dl GROUP BY dl.id_llefarydd HAVING COUNT(DISTINCT d.id_dosbarth) > 0 )
SELECT AVG(pwyntiau) AS pwyntiau_cyfartalog, AVG(oedran) AS oedrannau_cyfartalog FROM llefarydd WHERE id_llefarydd IN (SELECT id_llefarydd FROM dosbarth_llefarydd WHERE safle = 1)
SELECT l.enw, l.pwyntiau FROM llefarydd l WHERE l.oedran < 40
SELECT l.enw FROM llefarydd l JOIN dosbarth_llefarydd dl ON l.id_llefarydd = dl.id_llefarydd WHERE l.oedran = (SELECT MIN(oedran) FROM llefarydd)
SELECT l.enw, l.oedran, l.teitl_araith, l.safle, l.pwyntiau FROM llefarydd l WHERE l.pwyntiau < ( SELECT AVG(pwyntiau) FROM llefarydd )
SELECT d.enw FROM dosbarth d JOIN dosbarth_llefarydd dl ON d.id_dosbarth = dl.id_dosbarth JOIN llefarydd l ON dl.id_llefarydd = l.id_llefarydd GROUP BY d.id_dosbarth, d.enw HAVING COUNT(l.id_llefarydd) = (SELECT MAX(pwyntiau) FROM llefarydd)
SELECT DISTINCT l.enw FROM llefarydd l JOIN dosbarth_llefarydd dl ON l.id_llefarydd = dl.id_llefarydd WHERE dl.blwyddyn_dechrau < '2004' JOIN dosbarth d ON dl.id_dosbarth = d.id_dosbarth
SELECT d.enw AS enw_dosbarth, COUNT(l.id_llefarydd) AS nifer_llefarydd FROM dosbarth d LEFT JOIN dosbarth_llefarydd dl ON d.id_dosbarth = dl.id_dosbarth LEFT JOIN llefarydd l ON dl.id_llefarydd = l.id_llefarydd GROUP BY d.id_dosbarth, d.enw ORDER BY d.enw
SELECT d.enw FROM dosbarth d JOIN dosbarth_llefarydd dl ON d.id_dosbarth = dl.id_dosbarth JOIN llefarydd l ON dl.id_llefarydd = l.id_llefarydd WHERE l.safle IN (1, 2) GROUP BY d.id_dosbarth, d.enw ORDER BY d.enw
SELECT d.enw FROM dosbarth d JOIN dosbarth_llefarydd dl ON d.id_dosbarth = dl.id_dosbarth JOIN llefarydd l ON l.id_llefarydd = dl.id_llefarydd GROUP BY d.id_dosbarth, d.enw HAVING COUNT(l.id_llefarydd) > 1
SELECT COUNT(*) AS nifer_dosbarthau FROM dosbarth WHERE NOT EXISTS ( SELECT 1 FROM dosbarth_llefarydd dl WHERE dl.id_dosbarth = dosbarth.id_dosbarth )
SELECT l.enw FROM llefarydd l WHERE NOT EXISTS ( SELECT 1 FROM dosbarth_llefarydd dl WHERE dl.id_llefarydd = l.id_llefarydd )
SELECT SUM(d.poblogaeth) AS total_population, (SELECT SUM(d.poblogaeth) FROM "dosbarth" d) AS average_population FROM "dosbarth" d LEFT JOIN "dosbarth_llefarydd" dl ON d.id_dosbarth = dl.id_dosbarth LEFT JOIN "llefarydd" l ON dl.id_llefarydd = l.id_llefarydd
SELECT c.teitl FROM cerfluniau c JOIN artistiaid a ON c.id_cerflunydd = a.id_artist WHERE c.blwyddyn = (SELECT MAX(c.blwyddyn) FROM cerfluniau)
SELECT c.teitl FROM cerfluniau c JOIN artistiaid a ON c.id_cerflunydd = a.id_artist WHERE c.blwyddyn = (SELECT MAX(blwyddyn) FROM cerfluniau)
SELECT teitl, lleoliad FROM paentiadau WHERE blwyddyn = (SELECT MIN(blwyddyn) FROM paentiadau)
SELECT p.teitl, p.lleoliad FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.blwyddyn = (SELECT MIN(pa.blwyddyn) FROM paentiadau pa)
SELECT c.teitl FROM cerfluniau c WHERE c.lleoliad = 'Oriel 226'
SELECT c.enw_cyntaf FROM cerfluniau c JOIN artistiaid a ON c.id_cerflunydd = a.id_artist WHERE c.lleoliad = 'Oriel 226'
SELECT teitl, lleoliad FROM paentiadau
SELECT p.teitl, p.lleoliad FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist
SELECT c.teitl, c.lleoliad FROM cerfluniau c
SELECT c.teitl, c.lleoliad FROM cerfluniau c JOIN artistiaid a ON c.id_cerflunydd = a.id_artist
SELECT cyfrwng, cyfrwng_ar FROM paentiadau WHERE id_paentiad = 80
SELECT cyfrwng FROM paentiadau WHERE id_paentiad = 80
SELECT DISTINCT cyfenw, enw_cyntaf FROM artistiaid WHERE blwyddyn_geni > 1850 ORDER BY enw_cyntaf ASC
SELECT cyfenw, enw_cyntaf FROM artistiaid WHERE blwyddyn_geni > 1850
SELECT a.enw_cyntaf, c.blwyddyn FROM cerfluniau c JOIN artistiaid a ON c.id_cerflunydd = a.id_artist WHERE c.lleoliad != 'Oriel 226'
SELECT c.enw_cyntaf, c.blwyddyn FROM cerfluniau c JOIN artistiaid a ON c.id_cerflunydd = a.id_artist WHERE c.lleoliad != 'Oriel 226' AND c.blwyddyn IS NOT NULL
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.blwyddyn < 1900 ORDER BY a.id_artist
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.blwyddyn < 1900 ORDER BY a.id_artist
SELECT DISTINCT a.blwyddyn_geni FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.blwyddyn > 1920
SELECT a.blwyddyn_geni FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.blwyddyn > 1920
SELECT a.enw_cyntaf, a.cyfenw, a.blwyddyn_geni, a.blwyddyn_marwolaeth FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE a.blwyddyn_marwolaeth - a.blwyddyn_geni = ( SELECT MAX(DATEDIFF('year', b.blwyddyn_geni, b.blwyddyn_marwolaeth)) FROM artistiaid b )
SELECT a.enw_cyntaf, a.cyfenw, CONCAT(a.enw_cyntaf, ' ', a.cyfenw) AS full_name FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE a.blwyddyn_marwolaeth IS NULL OR a.blwyddyn_marwolaeth > p.blwyddyn GROUP BY a.id_artist, a.enw_cyntaf, a.cyfenw ORDER BY a.blwyddyn_geni DESC, a.blwyddyn_marwolaeth ASC LIMIT 1
SELECT a.blwyddyn_geni - p.blwyddyn AS oedran FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.blwyddyn_marwolaeth IS NULL AND a.blwyddyn_marwolaeth IS NOT NULL ORDER BY p.id_paentiad
SELECT AVG(artistiaid.blwyddyn_geni - paentiadau.blwyddyn) AS average_age FROM paentiadau JOIN artistiaid ON artistiaid.id_artist = paentiadau.id_peintiwr WHERE artistiaid.blwyddyn_marwolaeth IS NOT NULL
SELECT a.enw_cyntaf, DATEDIFF(CURRENT_DATE, DATE(a.blwyddyn_geni)) - DATEDIFF(CURRENT_DATE, DATE(a.blwyddyn_marwolaeth)) AS oedran FROM artistiaid a WHERE a.blwyddyn_marwolaeth IS NOT NULL ORDER BY a.blwyddyn_marwolaeth DESC LIMIT 1
SELECT a.enw_cyntaf, DATEDIFF(CURRENT_DATE, DATE(a.blwyddyn_geni)) - DATEDIFF(CURRENT_DATE, DATE(a.blwyddyn_marwolaeth)) AS oedran FROM artistiaid a WHERE a.blwyddyn_marwolaeth IS NOT NULL ORDER BY DATEDIFF(CURRENT_DATE, DATE(a.blwyddyn_geni)) - DATEDIFF(CURRENT_DATE, DATE(a.blwyddyn_marwolaeth)) DESC LIMIT 1
SELECT COUNT(*) FROM paentiadau WHERE lleoliad = 'Oriel 240'
SELECT COUNT(*) FROM paentiadau WHERE lleoliad = 'Oriel 240'
SELECT COUNT(*) AS num_paintings FROM paentiadau WHERE id_peintiwr IN ( SELECT id_artist FROM artistiaid WHERE blwyddyn_marwolaeth IS NOT NULL AND blwyddyn_marwolaeth = ( SELECT MAX(blwyddyn_marwolaeth) FROM artistiaid WHERE blwyddyn_marwolaeth IS NOT NULL ) )
SELECT COUNT(*) AS nifer_paentiadau FROM paentiadau WHERE id_peintiwr IN ( SELECT id_artist FROM artistiaid WHERE blwyddyn_marwolaeth IS NULL OR blwyddyn_marwolaeth > blwyddyn_geni )
SELECT p.teitl, p.blwyddyn FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.enw_cyntaf = 'Mary' AND a.id_artist IN (SELECT MIN(id_artist) FROM artistiaid)
SELECT p.teitl, p.blwyddyn FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.enw_cyntaf = 'Mary' AND a.blwyddyn_geni IS NOT NULL ORDER BY p.id_paentiad
SELECT l.lled_mm FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.blwyddyn_geni < 1850
SELECT SUM(lled_mm) AS llydan_tot FROM paentiadau WHERE id_peintiwr IN ( SELECT id_artist FROM artistiaid WHERE blwyddyn_geni < 1850 )
SELECT p.lleoliad, p.cyfrwng FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.enw_cyntaf = 'Pablo' ORDER BY p.id_paentiad
SELECT p.lleoliad, p.cyfrwng FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.enw_cyntaf = 'Pablo' ORDER BY p.lleoliad, p.cyfrwng
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd ORDER BY a.enw_cyntaf, a.cyfenw
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr UNION SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE a.id_artist IN (SELECT DISTINCT p.id_peintiwr FROM paentiadau p) OR a.id_artist IN (SELECT DISTINCT c.id_cerflunydd FROM cerfluniau c)
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng_ar IN ('olew', 'lithograffig') GROUP BY a.id_artist HAVING COUNT(DISTINCT p.cyfrwng) = 2 AND MIN(p.cyfrwng) = 'olew'
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' AND p.cyfrwng_ar = 'lithograffig'
SELECT a.blwyddyn_geni FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.blwyddyn = 1884 AND p.cyfrwng_ar = 'cynfas'
SELECT a.blwyddyn_geni FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.blwyddyn = 1884
SELECT a.enw_cyntaf FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng_ar = 'olew' AND p.lleoliad = 'Oriel 241' GROUP BY a.id_artist HAVING COUNT(DISTINCT p.id_paentiad) = 1 ORDER BY a.enw_cyntaf
SELECT a.enw_cyntaf FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng_ar = 'olew' AND p.lleoliad = 'Oriel 241' ORDER BY a.id_artist ASC LIMIT 1
SELECT cyfrwng, COUNT(*) AS niferoedd_y_gweithiau FROM paentiadau UNION ALL SELECT cyfrwng, COUNT(*) AS niferoedd_y_gweithiau FROM cerfluniau GROUP BY cyfrwng, cyfrwng_ar
SELECT cyfrwng, COUNT(*) AS weithiau FROM paentiadau UNION ALL SELECT cyfrwng_ar, COUNT(*) AS weithiau FROM paentiadau UNION ALL SELECT cyfrwng, COUNT(*) AS weithiau FROM cerfluniau GROUP BY cyfrwng
SELECT cyfrwng, AVG(uchder_mm) AS uchder_cyfartalog_mm FROM paentiadau GROUP BY cyfrwng
SELECT cyfrwng, AVG(uchder_mm) AS uchder_cyfartalog_mm FROM paentiadau GROUP BY cyfrwng
SELECT p.lleoliad, COUNT(p.id_paentiad) AS niferoedd_paentiadau FROM paentiadau p WHERE p.blwyddyn < 1900 GROUP BY p.lleoliad
SELECT COUNT(DISTINCT "lleoliad") AS "Faint o baentiadau mewn gwahanol leoliadau" FROM "paentiadau" WHERE "blwyddyn" < 1900
SELECT p.teitl FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.cyfrwng = 'olew' AND p.blwyddyn > 1910
SELECT p.teitl, a.enw_cyntaf FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.cyfrwng = 'olew' AND p.blwyddyn > 1910
SELECT a.id_artist FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng_ar = 'olew' AND p.lleoliad = 'Oriel 240'
SELECT DISTINCT p.id_peintiwr FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.cyfrwng = 'olew' AND p.lleoliad = 'Oriel 240'
SELECT p.teitl FROM paentiadau p WHERE p.uchder_mm > ( SELECT AVG(pa.uchder_mm) FROM paentiadau pa WHERE pa.cyfrwng = 'cynfas' )
SELECT DISTINCT p.teitl FROM paentiadau p WHERE p.uchder_mm > ( SELECT MAX(u.uchder_mm) FROM paentiadau u WHERE u.cyfrwng = 'cynfas' )
SELECT DISTINCT p.id_paentiad FROM paentiadau p WHERE p.lleoliad = 'Oriel 240' AND p.blwyddyn > ( SELECT blwyddyn FROM paentiadau WHERE lleoliad = 'Oriel 240' ORDER BY blwyddyn DESC LIMIT 1 )
SELECT DISTINCT p.id_paentiad FROM paentiadau p WHERE p.lleoliad = 'Oriel 240' AND p.blwyddyn < ( SELECT MAX(p2.blwyddyn) FROM paentiadau p2 WHERE p2.lleoliad = 'Oriel 240' )
SELECT DISTINCT p.id_paentiad FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.blwyddyn = (SELECT MIN(pa.blwyddyn) FROM paentiadau pa)
SELECT MIN(id_paentiad) AS id_paentiad FROM paentiadau WHERE blwyddyn = (SELECT MIN(blwyddyn) FROM paentiadau)
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.teitl LIKE '%benyw%'
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.teitl LIKE '%benyw%'
SELECT p.teitl FROM paentiadau p ORDER BY p.cyfrwng_ar
SELECT p.teitl, a.enw_cyntaf FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.cyfrwng_ar LIKE '%%wyddor%%' ORDER BY p.blwyddyn
SELECT p.teitl FROM paentiadau p ORDER BY p.uchder_mm DESC
SELECT teitl, uchder_mm FROM paentiadau ORDER BY id_paentiad, uchder_mm ASC
SELECT p.teitl AS "Paentiad Teitl", c.teitl AS "Cerflun Teitl" FROM paentiadau p LEFT JOIN cerfluniau c ON p.id_peintiwr = c.id_cerflunydd WHERE p.blwyddyn BETWEEN 1900 AND 1950 OR c.blwyddyn BETWEEN 1900 AND 1950 ORDER BY CASE WHEN p.teitl IS NOT NULL THEN 0 ELSE 1 END
SELECT p.teitl AS "teitl_paentiad", c.teitl AS "teitl_cerflun" FROM paentiadau p LEFT JOIN artistiaid a ON p.id_peintiwr = a.id_artist LEFT JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd AND c.blwyddyn BETWEEN 1900 AND 1950 WHERE p.blwyddyn BETWEEN 1900 AND 1950 UNION SELECT c.teitl AS "teitl_cerflun" FROM cerfluniau c WHERE c.blwyddyn BETWEEN 1900 AND 1950 ORDER BY CASE WHEN "teitl_paentiad" IS NOT NULL THEN 0 ELSE 1 END
SELECT "teitl" AS "teitl_paentiad" FROM "paentiadau" UNION SELECT "teitl" AS "teitl_cerflun" FROM "cerfluniau" WHERE "id_peintiwr" = 222 OR "id_cerflunydd" = 222
SELECT DISTINCT p.teitl AS teitl_paentiad FROM paentiadau p WHERE p.id_peintiwr = 222 UNION SELECT DISTINCT c.teitl AS teitl_cerflun FROM cerfluniau c WHERE c.id_cerflunydd = 222
SELECT a.id_artist FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.blwyddyn < 1900 GROUP BY a.id_artist ORDER BY COUNT(p.id_paentiad) DESC LIMIT 1
SELECT a.id_artist FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.blwyddyn < 1900 GROUP BY a.id_artist ORDER BY COUNT(p.id_paentiad) DESC LIMIT 1
SELECT a.enw_cyntaf FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd GROUP BY a.id_artist ORDER BY COUNT(c.id_cerflun) DESC LIMIT 1
SELECT a.enw_cyntaf, COUNT(p.id_paentiad) AS nifer_weithiau FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd LEFT JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.id_artist, a.enw_cyntaf HAVING COUNT(p.id_paentiad) = (SELECT MAX(nifer_weithiau) FROM ( SELECT COUNT(id_paentiad) AS nifer_weithiau FROM paentiadau UNION ALL SELECT COUNT(id_cerflun) FROM cerfluniau ) AS total_counts) ORDER BY nifer_weithiau DESC, a.enw_cyntaf ASC LIMIT 1
SELECT p.teitl, a.enw_cyntaf FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.lled_mm < 600 OR p.uchder_mm > 800
SELECT teitl FROM paentiadau WHERE lled_mm < 600 OR uchder_mm > 800
SELECT DISTINCT p.lleoliad FROM paentiadau p WHERE p.blwyddyn < 1885 OR p.blwyddyn >= 1930
SELECT DISTINCT p.lleoliad FROM paentiadau p WHERE p.blwyddyn < 1885 OR p.blwyddyn >= 1930
SELECT DISTINCT p.id_paentiad FROM paentiadau p WHERE p.uchder_mm > 500 AND p.uchder_mm < 2000
SELECT id_paentiad FROM paentiadau WHERE uchder_mm < 500 AND lled_mm < 2000
SELECT DISTINCT p.lleoliad FROM paentiadau p WHERE p.cyfrwng IN ('panel', 'cynfas')
SELECT DISTINCT p.lleoliad FROM paentiadau p WHERE p.cyfrwng IN ('panel', 'cynfas')
SELECT DISTINCT p.lleoliad FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.blwyddyn < 1885 OR p.blwyddyn > 1930
SELECT DISTINCT p.lleoliad FROM paentiadau p WHERE p.blwyddyn < 1885 OR p.blwyddyn > 1930
SELECT AVG(u"uchder_mm") AS uchder_cyfartalog, AVG(u"lled_mm") AS lled_cyfartalog FROM paentiadau u WHERE u"cyfrwng" = 'olew' AND u"lleoliad" = 'Oriel 241'
SELECT AVG("uchder_mm") AS uchder_cyfartalog, AVG("lled_mm") AS lled_cyfartalog FROM "paentiadau" WHERE "cyfrwng" = 'olew' AND "lleoliad" = 'Oriel 241'
SELECT MAX("uchder_mm") AS uchder_mwyaf, "id_paentiad" FROM "paentiadau" WHERE "blwyddyn" < 1900 GROUP BY "id_paentiad" ORDER BY "uchder_mm" DESC
SELECT "id_paentiad", "uchder_mm" FROM "paentiadau" WHERE "blwyddyn" < 1900 ORDER BY "uchder_mm" DESC LIMIT 1
SELECT MAX("uchder_mm") AS uchder_mwyaf, MAX("lled_mm") AS lled_mwyaf FROM "paentiadau" GROUP BY "blwyddyn"
SELECT p.blwyddyn, MAX(p.uchder_mm) AS uchder_mwyaf, MAX(p.lled_mm) AS lled_mwyaf FROM paentiadau p GROUP BY p.blwyddyn
SELECT a.enw_cyntaf, SUM(p.uchder_mm) AS uchder_tot, SUM(p.lled_mm) AS lled_tot FROM artistiaid a LEFT JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.enw_cyntaf ORDER BY a.enw_cyntaf
SELECT a.enw_cyntaf, SUM(p.uchder_mm) AS uchder_cyfartalog, SUM(p.lled_mm) AS lled_cyfartalog FROM artistiaid a LEFT JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.enw_cyntaf ORDER BY a.enw_cyntaf
SELECT a.enw_cyntaf, COUNT(p.id_paentiad) AS nifer_gweithiau FROM artistiaid a LEFT JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.id_artist, a.enw_cyntaf HAVING COUNT(p.id_paentiad) >= 2 ORDER BY a.enw_cyntaf
SELECT a.enw_cyntaf, COUNT(p.id_paentiad) AS faint_o_weithiau FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.id_artist, a.enw_cyntaf HAVING COUNT(p.id_paentiad) >= 2 ORDER BY a.enw_cyntaf
SELECT a.blwyddyn_marwolaeth FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.id_artist, a.blwyddyn_marwolaeth HAVING COUNT(p.id_paentiad) = 3 ORDER BY a.blwyddyn_marwolaeth DESC
SELECT a.blwyddyn_marwolaeth FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.id_paentiad IN ( SELECT id_paentiad FROM paentiadau GROUP BY id_paentiad HAVING COUNT(*) < 4 ) AND a.blwyddyn_marwolaeth IS NOT NULL
SELECT a.blwyddyn_marwolaeth FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd GROUP BY a.id_artist, a.blwyddyn_marwolaeth HAVING COUNT(c.id_cerflun) = (SELECT MIN(COUNT(1)) FROM cerfluniau)
SELECT a.blwyddyn_marwolaeth, COUNT(c.id_cerflunydd) AS nifer_gerfluniau FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd GROUP BY a.id_artist, a.blwyddyn_marwolaeth ORDER BY nifer_gerfluniau ASC, a.blwyddyn_marwolaeth ASC LIMIT 1
SELECT p.id_paentiad, p.uchder_mm FROM paentiadau p WHERE p.lleoliad = 'Oriel 240' AND (p.lled_mm = (SELECT MAX(lled_mm) FROM paentiadau WHERE lleoliad = 'Oriel 240')) ORDER BY p.id_paentiad
SELECT uchder_mm, id_paentiad FROM paentiadau WHERE lleoliad = 'Oriel 240' ORDER BY uchder_mm DESC LIMIT 1
SELECT DISTINCT p.id_paentiad FROM paentiadau p WHERE p.lleoliad = 'Oriel 240' AND p.blwyddyn < (SELECT MAX(p2.blwyddyn) FROM paentiadau p2 WHERE p2.lleoliad = 'Oriel 240')
SELECT p.id_paentiad FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.lleoliad = 'Oriel 240' AND p.blwyddyn < (SELECT MIN(p2.blwyddyn) FROM paentiadau p2 WHERE p2.lleoliad = 'Oriel 240')
SELECT DISTINCT p.id_paentiad FROM paentiadau p WHERE p.uchder_mm > ( SELECT MAX(p2.uchder_mm) FROM paentiadau p2 WHERE p2.blwyddyn > 1900 ) AND p.id_peintiwr IN ( SELECT id_artist FROM artistiaid WHERE blwyddyn_marwolaeth IS NULL )
SELECT p.id_paentiad FROM paentiadau p WHERE p.id_paentiad < ( SELECT MAX(id_paentiad) FROM paentiadau WHERE p.blwyddyn > 1900 AND p.lled_mm < (SELECT MAX(lled_mm) FROM paentiadau WHERE blwyddyn > 1900) )
SELECT a.id_artist, COUNT(p.id_paentiad) AS nifer_weithiau FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' GROUP BY a.id_artist ORDER BY nifer_weithiau DESC LIMIT 3
SELECT a.id_artist, COUNT(p.id_paentiad) AS nifer_paentiadau FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' GROUP BY a.id_artist ORDER BY nifer_paentiadau DESC LIMIT 1
SELECT p.id_paentiad, p.lleoliad, p.teitl FROM paentiadau p WHERE p.cyfrwng = 'olew' ORDER BY p.blwyddyn
SELECT p.id_paentiad, p.lleoliad, p.teitl FROM paentiadau p WHERE p.cyfrwng = 'olew' AND p.blwyddyn IS NOT NULL ORDER BY p.blwyddyn
SELECT p.teitl, p.blwyddyn, p.lleoliad FROM paentiadau p WHERE p.uchder_mm > 1000 ORDER BY p.teitl
SELECT p.blwyddyn, p.lleoliad, a.enw_cyntaf FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.uchder_mm > 1000 ORDER BY p.cyfrwng
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE a.id_artist NOT IN ( SELECT c.id_cerflunydd FROM cerfluniau c JOIN artistiaid a2 ON c.id_cerflunydd = a2.id_artist )
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE a.id_artist IN ( SELECT p.id_peintiwr FROM paentiadau p WHERE p.id_peintiwr IS NOT NULL ) ORDER BY a.enw_cyntaf ASC, a.cyfenw ASC
SELECT DISTINCT p.lleoliad FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.blwyddyn < 1885 AND p.cyfrwng_ar != 'cynfas'
SELECT p.teitl, a.enw_cyntaf FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.blwyddyn < 1885 AND p.cyfrwng_ar IS NULL AND p.lleoliad != 'cynfas'
SELECT "ffordd", "safle_blaen", "gyrrwr_buddugol" FROM "ras" ORDER BY "adroddiad"
SELECT COUNT(*) FROM "ras"
SELECT r.gyrrwr_buddugol, r.tim_buddugol FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr ORDER BY g.oedran DESC
SELECT g.enw_gyrrwr, r.gyrrwr_buddugol FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr ORDER BY g.enw_gyrrwr
SELECT DISTINCT r.ffordd FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr WHERE r.safle_blaen != 'Junior Strous' AND r.tim_buddugol IS NOT NULL
SELECT g.enw_gyrrwr, r.enw_ras FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr WHERE r.gyrrwr_buddugol IS NOT NULL AND r.gyrrwr_buddugol != 'Junior Strous' AND r.safle_blaen IS NOT NULL
SELECT g.gwneuthurwr, r.adroddiad, g.oedran FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr ORDER BY g.oedran DESC, r.adroddiad
SELECT gwneuthurwr, oedran FROM gyrrwr ORDER BY oedran ASC
SELECT DISTINCT cystadleuydd FROM gyrrwr WHERE oedran >= 20
SELECT DISTINCT cystadleuydd FROM gyrrwr WHERE oedran >= 20
SELECT MAX(oedran) AS oedran_mwyaf, MIN(oedran) AS oedran_leiaf FROM gyrrwr
SELECT MIN(oedran) AS oedran_mwyaf, MAX(oedran) AS oedran_mwyaf FROM gyrrwr
SELECT DISTINCT gwneuthurwr FROM gyrrwr WHERE oedran > 30 OR oedran < 20
SELECT COUNT(DISTINCT ras.peiriant) AS nifer_peiriannau_gwahanol FROM ras JOIN gyrrwr ON ras.id_gyrrwr = gyrrwr.id_gyrrwr WHERE gyrrwr.oedran > 30 OR gyrrwr.oedran <= 20
SELECT enw_gyrrwr FROM gyrrwr ORDER BY oedran DESC
SELECT enw_gyrrwr FROM gyrrwr ORDER BY cystadleuydd
SELECT g.enw_gyrrwr, r.enw_ras FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr
SELECT g.enw_gyrrwr, r.enw_ras FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr
SELECT g.enw_gyrrwr, COUNT(r.ffordd) AS nifer_rasys FROM gyrrwr g LEFT JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.id_gyrrwr, g.enw_gyrrwr ORDER BY nifer_rasys DESC
SELECT g.id_gyrrwr, g.enw_gyrrwr, COUNT(r.ffordd) AS cymeryddion FROM gyrrwr g LEFT JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.id_gyrrwr, g.enw_gyrrwr ORDER BY cymeryddion DESC
SELECT g.oedran, COUNT(r.id_gyrrwr) AS nifer_ras FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.id_gyrrwr, g.oedran HAVING COUNT(r.id_gyrrwr) = ( SELECT MAX(COUNT(r2.id_gyrrwr)) FROM ras r2 GROUP BY r2.id_gyrrwr ) ORDER BY nifer_ras DESC, g.oedran DESC LIMIT 1
SELECT g.oedran, COUNT(r.ffordd) AS nifer_rasys FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.id_gyrrwr, g.oedran HAVING COUNT(r.ffordd) = (SELECT MAX(COUNT(ffordd)) FROM ras r2 JOIN gyrrwr g2 ON r2.id_gyrrwr = g2.id_gyrrwr GROUP BY g2.id_gyrrwr) ORDER BY g.oedran DESC LIMIT 1
SELECT g.enw_gyrrwr, g.oedran FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.id_gyrrwr IN ( SELECT id_gyrrwr FROM ras GROUP BY id_gyrrwr HAVING COUNT(*) >= 2 )
SELECT g.enw_gyrrwr, g.oedran FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.adroddiad IN ( SELECT COUNT(*) FROM ras WHERE id_gyrrwr = g.id_gyrrwr GROUP BY id_gyrrwr HAVING COUNT(*) >= 2 )
SELECT r.enw_ras FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr WHERE g.oedran >= 26
SELECT DISTINCT r.enw_ras FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr WHERE g.oedran >= 26
SELECT enw_gyrrwr FROM gyrrwr WHERE gwneuthurwr != 'Bugatti'
SELECT g.enw_gyrrwr FROM gyrrwr g LEFT JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr AND r.gwneuthurwr = 'Bugatti' WHERE r.id_gyrrwr IS NULL
SELECT gwneuthurwr, COUNT(DISTINCT id_gyrrwr) AS nifer_gyrwyr FROM ras GROUP BY gwneuthurwr ORDER BY nifer_gyrwyr DESC
SELECT g.enw_gyrrwr, g.cystadleuydd, g.gwneuthurwr FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.gwneuthurwr IS NOT NULL GROUP BY g.id_gyrrwr, g.enw_gyrrwr, g.cystadleuydd, g.gwneuthurwr HAVING COUNT(DISTINCT r.gwneuthurwr) = 1
SELECT peiriant, COUNT(*) AS cyfrwag FROM ras GROUP BY peiriant ORDER BY cyfrwag DESC LIMIT 1
SELECT peiriant, COUNT(*) AS cyfrwag FROM "gyrrwr" GROUP BY peiriant ORDER BY cyfrwag DESC LIMIT 1
SELECT DISTINCT peiriant FROM gyrrwr JOIN ras ON gyrrwr.id_gyrrwr = ras.id_gyrrwr WHERE ras.id_gyrrwr IN ( SELECT id_gyrrwr FROM ras GROUP BY id_gyrrwr HAVING COUNT(DISTINCT id_gyrrwr) >= 2 )
SELECT DISTINCT peiriant FROM ras JOIN gyrrwr ON ras.id_gyrrwr = gyrrwr.id_gyrrwr WHERE ras.id_gyrrwr IN ( SELECT id_gyrrwr FROM ras GROUP BY id_gyrrwr HAVING COUNT(*) >= 2 )
SELECT g.enw_gyrrwr FROM gyrrwr g LEFT JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.id_gyrrwr IS NULL
SELECT DISTINCT gwneuthurwr FROM gyrrwr WHERE id_gyrrwr IN (SELECT id_gyrrwr FROM ras)
SELECT DISTINCT gwneuthurwr FROM gyrrwr WHERE oedran < 20 OR oedran > 30 JOIN ras ON gyrrwr.id_gyrrwr = ras.id_gyrrwr GROUP BY gwneuthurwr, oedran HAVING COUNT(DISTINCT CASE WHEN oedran < 20 THEN 1 ELSE NULL END) > 0 AND COUNT(DISTINCT CASE WHEN oedran > 30 THEN 1 ELSE NULL END) > 0
SELECT DISTINCT gwneuthurwr FROM gyrrwr WHERE oedran BETWEEN 21 AND 30 JOIN ras ON gyrrwr.id_gyrrwr = ras.id_gyrrwr WHERE ras.id_gyrrwr IN ( SELECT id_gyrrwr FROM gyrrwr WHERE oedran < 20 UNION SELECT id_gyrrwr FROM gyrrwr WHERE oedran > 30 )
SELECT DISTINCT ras.tim_buddugol FROM ras WHERE ras.id_gyrrwr IN ( SELECT id_gyrrwr FROM ras GROUP BY id_gyrrwr HAVING COUNT(*) > 1 )
SELECT g.id_gyrrwr, COUNT(r.id_gyrrwr) AS ras_count FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.id_gyrrwr HAVING COUNT(r.id_gyrrwr) > 1 ORDER BY ras_count DESC
SELECT DISTINCT g.enw_gyrrwr FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr WHERE r.safle_blaen IN ('James Hinchcliffe', 'Carl Skerlong') ORDER BY r.ffordd DESC
SELECT g.enw_gyrrwr FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.safle_blaen IN ('James Hinchcliffe', 'Carl Skerlong') GROUP BY g.id_gyrrwr, g.enw_gyrrwr ORDER BY g.enw_gyrrwr
SELECT g.enw_gyrrwr FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.safle_blaen = 'James Hinchcliffe' AND r.adroddiad IS NOT NULL
SELECT g.enw_gyrrwr FROM gyrrwr g LEFT JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr AND r.safle_blaen = 'James Hinchcliffe' WHERE r.id_gyrrwr IS NULL
SELECT COUNT(*) FROM ieithoedd
SELECT COUNT(*) FROM ieithoedd
SELECT ieithoedd.enw FROM ieithoedd ORDER BY ieithoedd_swyddogol.id_iaith
SELECT ieithoedd.enw FROM ieithoedd ORDER BY ieithoedd.id
SELECT DISTINCT i.enw FROM ieithoedd i WHERE i.id IN ( SELECT id_iaith FROM ieithoedd_swyddogol WHERE id_gwlad IN ( SELECT id FROM gwledydd WHERE sgor_eg=1 ) )
SELECT i.enw FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith WHERE EXISTS ( SELECT 1 FROM ieithoedd_swyddogol is2 JOIN gwledydd g ON is2.id_gwlad = g.id WHERE g.enw LIKE '%eg%' AND is.id_iaith = is2.id_iaith )
SELECT g.enw FROM gwledydd g ORDER BY g.sgor_gyffredinol DESC
SELECT g.enw FROM gwledydd g ORDER BY g.sgor_gyffredinol DESC
SELECT AVG(sgor_cyfiawnder) AS sgor_cyfiawnder_cyfartalog FROM gwledydd
SELECT AVG(sgor_cyfiawnder) AS cyfartalog_sgor_cyfiawnder FROM gwledydd
SELECT gwledydd.enw, MAX(gwledydd.sgor_iechyd) AS sgor_iechyd_mae, MIN(gwledydd.sgor_iechyd) AS sgor_iechyd_leiaf FROM gwledydd LEFT JOIN ieithoedd_swyddogol ON gwledydd.id = ieithoedd_swyddogol.id_gwlad LEFT JOIN ieithoedd ON ieithoedd_swyddogol.id_iaith = ieithoedd.id WHERE gwledydd.enw != 'Norwy' GROUP BY gwledydd.id, gwledydd.enw HAVING COUNT(DISTINCT ieithoedd_swyddogol.id_iaith) > 0 ORDER BY gwledydd.enw
SELECT gwledydd.enw, MAX(ieithoedd_swyddogol.id_gwlad) AS country_id, MAX(gwledydd.sgor_iechyd) AS max_health_score, MIN(gwledydd.sgor_iechyd) AS min_health_score FROM gwledydd LEFT JOIN ieithoedd_swyddogol ON gwledydd.id != 1 -- Norwy (id=1) GROUP BY gwledydd.id, gwledydd.enw HAVING COUNT(DISTINCT ieithoedd_swyddogol.id_gwlad) > 0 ORDER BY max_health_score DESC, min_health_score ASC
SELECT COUNT(DISTINCT ieithoedd.id) AS Faint_ieithoedd_swyddogol FROM ieithoedd_swyddogol JOIN ieithoedd ON ieithoedd_swyddogol.id_iaith = ieithoedd.id
SELECT COUNT(DISTINCT ieithoedd.id) AS nifer_ieithoedd_swyddogol FROM ieithoedd_swyddogol JOIN ieithoedd ON ieithoedd_swyddogol.id_iaith = ieithoedd.id
SELECT g.enw FROM gwledydd g ORDER BY g.sgor_addysg DESC
SELECT g.enw FROM gwledydd g ORDER BY g.sgor_addysg DESC
SELECT g.enw FROM gwledydd g JOIN ieithoedd_swyddogol i ON g.id = i.id_gwlad WHERE g.sgor_gwleidyddiaeth = (SELECT MAX(sgor_gwleidyddiaeth) FROM gwledydd)
SELECT g.enw FROM gwledydd g JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad WHERE g.sgor_gwleidyddiaeth = (SELECT MAX(sgor_gwleidyddiaeth) FROM gwledydd)
SELECT g.enw AS gwlad, i.enw AS ieithoedd_swyddogol FROM gwledydd g JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad JOIN ieithoedd i ON is.id_iaith = i.id ORDER BY g.enw
SELECT g.enw AS gwlad, i.enw AS ieithoedd_swyddogol FROM gwledydd g JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad JOIN ieithoedd i ON is.id_iaith = i.id ORDER BY g.id
SELECT i.enw AS "iaith", COUNT(g.id) AS "nifer_gwledydd" FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith JOIN gwledydd g ON is.id_gwlad = g.id GROUP BY i.id, i.enw ORDER BY i.enw
SELECT i.enw AS "enw_iaith", COUNT(g.id) AS "nifer_gwledydd" FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith JOIN gwledydd g ON is.id_gwlad = g.id GROUP BY i.id, i.enw ORDER BY i.enw
SELECT i.enw, COUNT(is.id_gwlad) AS nifer_wledydd FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith JOIN gwledydd g ON is.id_gwlad = g.id GROUP BY i.id, i.enw HAVING COUNT(is.id_gwlad) = ( SELECT MAX(nifer_wledydd) FROM ( SELECT COUNT(is.id_gwlad) AS nifer_wledydd FROM ieithoedd_swyddogol is GROUP BY is.id_iaith ) ) ORDER BY nifer_wledydd DESC LIMIT 1
SELECT g.enw, COUNT(is.id_iaith) AS cyfartedd FROM gwledydd g JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad JOIN ieithoedd i ON is.id_iaith = i.id GROUP BY g.id, g.enw HAVING COUNT(is.id_iaith) = ( SELECT MAX(COUNT(*)) FROM ( SELECT COUNT(*) AS count FROM ieithoedd_swyddogol GROUP BY g.id ) AS counts ) ORDER BY cyfartedd DESC LIMIT 1
SELECT i.enw AS "enw_iaith" FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith JOIN gwledydd g ON is.id_gwlad = g.id GROUP BY i.id, i.enw HAVING COUNT(DISTINCT g.id) >= 2
SELECT i.enw FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith JOIN gwledydd g ON is.id_gwlad = g.id GROUP BY i.id, i.enw HAVING COUNT(DISTINCT g.id) >= 2
SELECT AVG(sgor_gyffredinol) AS sgor_gyffredinol_cyfartalog FROM gwledydd WHERE id IN ( SELECT id_gwlad FROM ieithoedd_swyddogol WHERE id_iaith IN (SELECT id FROM ieithoedd WHERE enw = 'Saesneg') )
SELECT AVG(sgor_gyffredinol) AS sgor_gyffredinol_arweddol FROM gwledydd WHERE id IN (SELECT id_gwlad FROM ieithoedd_swyddogol WHERE id_iaith IN (SELECT id FROM ieithoedd WHERE enw = 'Saesneg'))
SELECT i.enw FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith GROUP BY i.id, i.enw HAVING COUNT(is.id_iaith) = ( SELECT COUNT(*) FROM ieithoedd_swyddogol GROUP BY is.id_gwlad ORDER BY COUNT(*) DESC LIMIT 1 ) ORDER BY i.enw
SELECT i.enw FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith JOIN ( SELECT is.id_iaith, COUNT(*) as gwledydd_count FROM ieithoedd_swyddogol is GROUP BY is.id_iaith ORDER BY gwledydd_count DESC LIMIT 3 ) top_iaith ON i.id = top_iaith.id_iaith ORDER BY i.enw
SELECT i.enw AS "enw_iaith" FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith JOIN gwledydd g ON is.id_gwlad = g.id ORDER BY g.sgor_gyffredinol DESC
SELECT i.enw AS "enw_iaith" FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith JOIN gwledydd g ON is.id_gwlad = g.id ORDER BY g.sgor_gyffredinol DESC
SELECT g.enw FROM gwledydd g JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad GROUP BY g.id, g.enw HAVING COUNT(is.id_iaith) = (SELECT MAX(COUNT(*) AS iaith_count) FROM gwledydd g JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad)
SELECT g.enw, COUNT(is.id_iaith) AS nifer_ieithoedd FROM gwledydd g JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad GROUP BY g.id, g.enw ORDER BY nifer_ieithoedd DESC LIMIT 1
SELECT ieithoedd.enw FROM ieithoedd WHERE id NOT IN (SELECT DISTINCT ieithoedd_swyddogol.id_iaith FROM ieithoedd_swyddogol)
SELECT ieithoedd.enw FROM ieithoedd LEFT JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith WHERE ieithoedd.id NOT IN (SELECT DISTINCT ieithoedd_swyddogol.id_iaith FROM ieithoedd_swyddogol)
SELECT g.enw FROM gwledydd g LEFT JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad WHERE is.id_gwlad IS NULL
SELECT g.enw FROM gwledydd g LEFT JOIN ieithoedd_swyddogol is ON g.id = is.id_gwlad LEFT JOIN ieithoedd i ON is.id_iaith = i.id WHERE i.id IS NULL
SELECT DISTINCT i.enw FROM ieithoedd i JOIN ieithoedd_swyddogol is ON i.id = is.id_iaith JOIN gwledydd g ON is.id_gwlad = g.id WHERE g.sgor_gyffredinol > 95 OR g.sgor_gyffredinol < 90
SELECT DISTINCT i.enw FROM ieithoedd i JOIN ieithoedd_swyddogol s ON i.id = s.id_iaith JOIN gwledydd g ON s.id_gwlad = g.id WHERE g.sgor_gyffredinol > 95 OR g.sgor_gyffredinol < 90
SELECT DISTINCT gwlad, tref_dinas FROM cyfeiriadau WHERE tref_dinas IS NOT NULL
SELECT DISTINCT gwlad, tref_dinas FROM cyfeiriadau
SELECT DISTINCT s.sir_talaith_rhanbarth FROM eiddo e JOIN ystafelloedd y ON e.id_eiddo = y.id_eiddo JOIN cyfeiriadau c ON e.id_cyfeiriad_eiddo = c.id_cyfeiriad JOIN cyfeiriadau cy ON c.id_cyfeiriad = cy.id_cyfeiriad WHERE cy.sir_talaith_rhanbarth IS NOT NULL
SELECT DISTINCT s.sir_talaith_rhanbarth FROM eiddo e JOIN cyfeiriadau c ON e.id_cyfeiriad_eiddo = c.id_cyfeiriad JOIN ystafelloedd y ON e.id_eiddo = y.id_eiddo CROSS JOIN eiddo e2 JOIN cyfeiriadau c2 ON e2.id_cyfeiriad_eiddo = c2.id_cyfeiriad WHERE e.id_eiddo = e2.id_eiddo
SELECT d.disgrifiad_nodwedd FROM nodweddion n JOIN nodweddion_eiddo e ON n.id_nodwedd = e.id_nodwedd WHERE n.enw_nodwedd = 'pen to'
SELECT n.disgrifiad_nodwedd FROM nodweddion n WHERE n.enw_nodwedd = 'pen to'
SELECT n.enw_nodwedd, n.disgrifiad_nodwedd FROM nodweddion n JOIN nodweddion_eiddo ne ON n.id_nodwedd = ne.id_nodwedd JOIN eiddo e ON ne.id_eiddo = e.id_eiddo GROUP BY n.id_nodwedd, n.enw_nodwedd, n.disgrifiad_nodwedd HAVING SUM(1) = ( SELECT COUNT(*) FROM nodweddion_eiddo ne2 JOIN eiddo e2 ON ne2.id_eiddo = e2.id_eiddo WHERE ne2.id_nodwedd = n.id_nodwedd ) ORDER BY SUM(1) DESC LIMIT 1
SELECT n.enw_nodwedd, COUNT(n.id_nodwedd) AS nodwedd_count FROM nodweddion n JOIN nodweddion_eiddo ne ON n.id_nodwedd = ne.id_nodwedd GROUP BY n.id_nodwedd, n.enw_nodwedd ORDER BY nodwedd_count DESC LIMIT 1
SELECT MIN(nifer_ystafelloedd) AS nifer_ystafelloedd_leiaf FROM eiddo
SELECT MIN(nifer_ystafelloedd) AS nifer_ystafell_isaf FROM eiddo
SELECT COUNT(DISTINCT e.id_eiddo) AS nifer_eiddo FROM eiddo e WHERE e.mannau_parcio = '1' OR e.garej_ie_na = '1'
SELECT COUNT(DISTINCT e.id_eiddo) AS nifer_eiddo FROM eiddo e WHERE e.mannau_parcio = '1' OR e.garej_ie_na = '1'
SELECT DISTINCT d.cod_categori_oedran FROM defnyddwyr d JOIN manylion_defnyddiwr_eraill m ON CASE WHEN m.manylion_defnyddiwr_eraill LIKE '%Mam%' THEN m.manylion_defnyddiwr_eraill END = d.manylion_defnyddiwr_eraill WHERE d.manylion_defnyddiwr_eraill IS NOT NULL
SELECT DISTINCT d.cod_categori_oedran FROM defnyddwyr d JOIN hanes_eiddo_defnyddr h ON d.id_defnyddiwr = h.id_defnyddiwr JOIN eiddo e ON h.id_eiddo = e.id_eiddo JOIN ystafelloedd y ON e.id_eiddo = y.id_eiddo JOIN mathau_ystafell_cyf m ON y.cod_math_ystafell = m.cod_math_ystafell WHERE y.manylion_ystafell_eraill LIKE '%Mam%'
SELECT d.enw_cyntaf FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog GROUP BY d.id_defnyddiwr, d.enw_cyntaf HAVING COUNT(e.id_eiddo) = ( SELECT MAX(nifer_ystafelloedd) FROM eiddo WHERE id_defnyddiwr_perchennog IN (SELECT id_defnyddiwr FROM defnyddwyr) ) ORDER BY COUNT(e.id_eiddo) DESC LIMIT 1
SELECT enw_cyntaf FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog WHERE e.nifer_ystafelloedd = ( SELECT MAX(nifer_ystafelloedd) FROM eiddo ) LIMIT 1
SELECT COUNT(DISTINCT y.rhif_ystafell) AS nifer_cyfartalog_ystafelloedd FROM ystafelloedd y JOIN eiddo e ON y.id_eiddo = e.id_eiddo WHERE e.garej_ie_na IS NOT NULL
SELECT AVG(n.number_of_rooms) AS avg_rooms FROM eiddo e JOIN ystafelloedd y ON e.id_eiddo = y.id_eiddo JOIN nodweddion_eiddo n ON e.id_eiddo = n.id_eiddo JOIN nodweddion nd ON n.id_nodwedd = nd.id_nodwedd WHERE nd.enw_nodwedd = 'gardd'
SELECT DISTINCT tref_dinas FROM cyfeiriadau WHERE EXISTS ( SELECT 1 FROM eiddo e JOIN ystafelloedd y ON e.id_eiddo = y.id_eiddo WHERE y.cod_math_ystafell = 'pwll nofio' AND e.id_cyfeiriad_eiddo = cyfeiriadau.id_cyfeiriad )
SELECT DISTINCT tref_dinas FROM cyfeiriadau WHERE EXISTS ( SELECT 1 FROM eiddo e JOIN ystafelloedd y ON e.id_eiddo = y.id_eiddo WHERE y.cod_math_ystafell IN ( SELECT "cod_math_ystafell" FROM mathau_ystafell_cyf WHERE "disgrifiad_math_ystafell" LIKE '%nofio%' ) AND e.id_cyfeiriad_eiddo = cyfeiriadau.id_cyfeiriad )
SELECT e.id_eiddo, e.pris_isaf FROM eiddo e WHERE e.pris_isaf = (SELECT MIN(pris_isaf) FROM eiddo)
SELECT e.id_eiddo, e.pris_gofynnol_gwerthwr FROM eiddo e JOIN mathau_eiddo_cyf m ON e.cod_math_eiddo = m.cod_math_eiddo WHERE e.pris_gofynnol_gwerthwr = (SELECT MIN(pris_gofynnol_gwerthwr) FROM eiddo)
SELECT AVG(nifer_ystafelloedd) AS "Faint_ystafelloedd_ar_y_cyfartaledd" FROM eiddo
SELECT SUM(nifer_ystafelloedd) AS nifer_ystafelloedd_cyfartalog FROM eiddo
SELECT DISTINCT "maint_ystafell" AS maint_ystafell FROM "ystafelloedd" WHERE "maint_ystafell" IS NOT NULL
SELECT COUNT(DISTINCT cod_math_ystafell) AS nifer_feintiau_ystafell FROM ystafelloedd
SELECT d.id_defnyddiwr, c.llinyn_chwilio FROM chwiliadau_defnyddiwr c JOIN defnyddwyr d ON c.id_defnyddiwr = d.id_defnyddiwr WHERE c.dilyniant_chwilio IN ( SELECT MAX(d2.dilyniant_chwilio) FROM chwiliadau_defnyddiwr d2 GROUP BY d2.id_defnyddiwr HAVING COUNT(d2.id_defnyddiwr) >= 2 ) GROUP BY d.id_defnyddiwr, c.llinyn_chwilio ORDER BY d.id_defnyddiwr
SELECT d.id_defnyddiwr, c.dilyniant_chwilio FROM defnyddwyr d JOIN chwiliadau_defnyddiwr c ON d.id_defnyddiwr = c.id_defnyddiwr GROUP BY d.id_defnyddiwr, c.dilyniant_chwilio HAVING COUNT(c.dilyniant_chwilio) >= 2
SELECT MAX("dyddiad_ac_amser_chwilio") AS amser_chwiliad_diweddaraf FROM "chwiliadau_defnyddiwr"
SELECT MAX("dyddiad_ac_amser_chwilio") AS amser_chwiliad_mwyaf_diweddar FROM "chwiliadau_defnyddiwr"
SELECT c.dyddiad_ac_amser_chwilio, c.llinyn_chwilio FROM chwiliadau_defnyddiwr c ORDER BY c.llinyn_chwilio DESC
SELECT c.llinyn_chwilio, ch.dyddiad_ac_amser_chwilio AS stamp_dyddiad FROM "chwiliadau_defnyddiwr" ch JOIN "defnyddwyr" d ON ch.id_defnyddiwr = d.id_defnyddiwr ORDER BY c.llinyn_chwilio, ch.dyddiad_ac_amser_chwilio
SELECT DISTINCT e.cod_post_zip FROM eiddo e LEFT JOIN defnyddwyr d ON e.id_defnyddiwr_perchennog = d.id_defnyddiwr WHERE d.id_defnyddiwr IS NULL AND ( SELECT COUNT(*) FROM eiddo e2 WHERE e2.id_defnyddiwr_perchennog = d.id_defnyddiwr ) > 1
SELECT DISTINCT c.cod_post_zip FROM eiddo e JOIN cyfeiriadau c ON e.id_cyfeiriad_eiddo = c.id_cyfeiriad WHERE NOT EXISTS ( SELECT 1 FROM defnyddwyr d WHERE d.id_defnyddiwr_perchennog = e.id_defnyddiwr_perchennog AND ( SELECT COUNT(*) FROM eiddo e2 WHERE e2.id_defnyddiwr_perchennog = d.id_defnyddiwr_perchennog AND e2.id_eiddo != e.id_eiddo ) > 1 )
SELECT d.id_defnyddiwr, c.disgrifiad_categori_defnyddiwr FROM defnyddwyr d JOIN categoriau_defnyddiwr c ON d.cod_categori_defnyddiwr = c.cod_categori_defnyddiwr WHERE ( SELECT COUNT(*) FROM chwiliadau_defnyddiwr cw WHERE cw.id_defnyddiwr = d.id_defnyddiwr ) = 1 ORDER BY d.id_defnyddiwr
SELECT d.id_defnyddiwr, d.cod_categori_defnyddiwr, COUNT(cw.dilyniant_chwilio) AS nifer_chwiliadau FROM defnyddwyr d LEFT JOIN chwiliadau_defnyddiwr cw ON d.id_defnyddiwr = cw.id_defnyddiwr GROUP BY d.id_defnyddiwr, d.cod_categori_defnyddiwr HAVING COUNT(cw.dilyniant_chwilio) = 1 ORDER BY d.id_defnyddiwr
SELECT d.cod_categori_oedran FROM defnyddwyr d JOIN chwiliadau_defnyddiwr c ON d.id_defnyddiwr = c.id_defnyddiwr WHERE c.dilyniant_chwilio = 1 ORDER BY d.id_defnyddiwr
SELECT d.cod_categori_oedran FROM defnyddwyr d JOIN chwiliadau_defnyddiwr c ON d.id_defnyddiwr = c.id_defnyddiwr WHERE c.dilyniant_chwilio = (SELECT MIN(c2.dilyniant_chwilio) FROM chwiliadau_defnyddiwr c2)
SELECT enw_mewngofnodi FROM defnyddwyr WHERE cod_categori_defnyddiwr = 'Dinesydd Hŷn' ORDER BY enw_cyntaf
SELECT enw_mewngofnodi FROM defnyddwyr WHERE dyddiad_cofrestru < (SELECT CURRENT_DATE - INTERVAL '1 year') ORDER BY enw_cyntaf
SELECT COUNT(*) AS total_chwiliadau FROM chwiliadau_defnyddiwr
SELECT COUNT(*) AS nifer_chwiliadau FROM chwiliadau_defnyddiwr WHERE yn_brynwr = 'YES'
SELECT dyddiad_cofrestru FROM defnyddwyr WHERE enw_mewngofnodi = 'ratione'
SELECT dyddiad_cofrestru FROM defnyddwyr WHERE enw_mewngofnodi = (SELECT enw_mewngofnodi FROM defnyddwyr ORDER BY id_defnyddiwr LIMIT 1 OFFSET 1)
SELECT enw_mewngofnodi, enw_cyntaf, enw_canol, cyfenw FROM defnyddwyr WHERE yn_werthwr = '1' AND id_defnyddiwr IN ( SELECT id_defnyddiwr FROM eiddo WHERE pris_gofynnol_gwerthwr = 1 )
SELECT enw_cyntaf, enw_canol, cyfenw, enw_mewngofnodi FROM defnyddwyr WHERE yn_werthwr = '1'
SELECT e.enw_eiddo, cy.llinell_2_rhif_stryd, cy.tref_dinas FROM eiddo e JOIN cyfeiriadau cy ON e.id_cyfeiriad_eiddo = cy.id_cyfeiriad WHERE e.dyddiad_oddi_ar_y_farchnad IS NOT NULL AND e.dyddiad_oddi_ar_y_farchnad <= CURRENT_DATE
SELECT DISTINCT cyfeiriadau.tref_dinas, cyfeiriadau.sir_talaith_rhanbarth, cyfeiriadau.llinell_2_rhif_stryd FROM cyfeiriadau WHERE EXISTS ( SELECT 1 FROM defnyddwyr WHERE defnyddwyr.id_defnyddiwr = cyfeiriadau.id_cyfeiriad_defnyddiwr AND defnyddwyr.dyddiad_cofrestru < CURRENT_DATE )
SELECT COUNT(DISTINCT e.id_eiddo) AS nifer_eiddo FROM eiddo e JOIN nodweddion_eiddo ne ON e.id_eiddo = ne.id_eiddo GROUP BY e.id_eiddo HAVING COUNT(ne.id_nodwedd) >= 2
SELECT COUNT(DISTINCT e.id_eiddo) AS nifer_eiddo FROM eiddo e JOIN nodweddion_eiddo ne ON e.id_eiddo = ne.id_eiddo GROUP BY e.id_eiddo HAVING COUNT(DISTINCT ne.id_nodwedd) >= 2
SELECT e.id_eiddo, COUNT(l.dilyniant_llun) AS nifer_lluniau FROM eiddo e LEFT JOIN lluniau_eiddo l ON e.id_eiddo = l.id_eiddo GROUP BY e.id_eiddo
SELECT e.id_eiddo, COUNT(l.id_eiddo) AS nifer_lluniau FROM eiddo e LEFT JOIN lluniau_eiddo l ON e.id_eiddo = l.id_eiddo GROUP BY e.id_eiddo
SELECT d.id_defnyddiwr, COUNT(l.id_eiddo) AS nifer_lluniau FROM defnyddwyr d LEFT JOIN lluniau_eiddo l ON d.id_defnyddiwr = l.id_eiddo GROUP BY d.id_defnyddiwr ORDER BY nifer_lluniau DESC
SELECT d.id_defnyddiwr, COUNT(l.id_eiddo) AS nifer_lluniau FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog JOIN lluniau_eiddo l ON e.id_eiddo = l.id_eiddo GROUP BY d.id_defnyddiwr
SELECT SUM(pris_uchaf) AS cyfanswm_pris_uchaf FROM eiddo WHERE id_defnyddiwr_perchennog IN ( SELECT id_defnyddiwr FROM defnyddwyr WHERE cod_categori_defnyddiwr IN ('famau sengl', 'fyfyrwyr') )
SELECT SUM(pris_uchaf) AS cyfanswm_pris_uchaf FROM eiddo WHERE id_defnyddiwr_perchennog IN ( SELECT id_defnyddiwr FROM defnyddwyr WHERE cod_categori_defnyddiwr IN ( SELECT cod_categori_defnyddiwr FROM categoriau_defnyddiwr_cyf WHERE disgrifiad_categori_defnyddiwr IN ('famau sengl', 'myfyrwyr') ) )
SELECT h.stamp_dyddiad, e.enw_eiddo FROM hanes_eiddo_defnyddiwr h JOIN eiddo e ON h.id_eiddo = e.id_eiddo ORDER BY h.stamp_dyddiad
SELECT h.stamp_dyddiad, e.enw_eiddo FROM hanes_eiddo_defnyddiwr h JOIN eiddo e ON h.id_eiddo = e.id_eiddo ORDER BY h.stamp_dyddiad
SELECT "cod_math_eiddo", "disgrifiad_math_eiddo" FROM "mathau_eiddo_cyf" ORDER BY "disgrifiad_math_eiddo" ASC LIMIT 1
SELECT "disgrifiad_math_eiddo" FROM "mathau_eiddo_cyf" JOIN ( SELECT "cod_math_eiddo" AS math_count FROM "eiddo" GROUP BY "cod_math_eiddo" ORDER BY math_count DESC LIMIT 1 ) AS math_counts ON "mathau_eiddo_cyf"."cod_math_eiddo" = math_counts.math_count
SELECT disgrifiad_categori_oedran FROM categoriau_oedran_cyf WHERE cod_categori_oedran = 'Dros 60'
SELECT "disgrifiad_categori_oedran" FROM "categoriau_oedran_cyf" WHERE "cod_categori_oedran" = 'Dros 60'
SELECT c.disgrifiad_categori_oedran AS oedran_category, m.disgrifiad_math_ystafell AS room_type, COUNT(DISTINCT y.rhif_ystafell) AS room_count FROM categoriau_oedran_cyf c JOIN mathau_ystafell_cyf m ON c.cod_categori_oedran = m.cod_math_ystafell JOIN ystafelloedd y ON m.cod_math_ystafell = y.cod_math_ystafell GROUP BY c.disgrifiad_categori_oedran, m.disgrifiad_math_ystafell ORDER BY room_count DESC
SELECT y.cod_math_ystafell, COUNT(y.rhif_ystafell) AS nifer_ystafelloedd FROM ystafelloedd y GROUP BY y.cod_math_ystafell, y.rhif_ystafell ORDER BY y.cod_math_ystafell
SELECT gwlad FROM cyfeiriadau JOIN eiddo ON eiddo.id_cyfeiriad_eiddo = cyfeiriadau.id_cyfeiriad JOIN defnyddwyr ON defnyddwyr.id_defnyddiwr_perchennog = eiddo.id_defnyddiwr_perchennog JOIN defnyddwyr AS d ON d.id_defnyddiwr = defnyddwyr.id_defnyddiwr WHERE d.enw_cyntaf = 'Robbie'
SELECT gwlad FROM defnyddwyr JOIN cyfeiriadau ON defnyddwyr.id_cyfeiriad_defnyddiwr = cyfeiriadau.id_cyfeiriad WHERE defnyddwyr.enw_cyntaf = 'Robbie'
SELECT DISTINCT enw_cyntaf, enw_canol, cyfenw FROM defnyddwyr WHERE id_defnyddiwr IN ( SELECT id_defnyddiwr_perchennog FROM eiddo WHERE id_cyfeiriad_eiddo IN ( SELECT id_cyfeiriad FROM cyfeiriadau WHERE gwlad = 'Cymru' -- Assuming "byw yn Cymru" implies residence in Wales ) )
SELECT enw_mewngofnodi, enw_cyntaf, cyfenw, enw_canol FROM defnyddwyr WHERE id_defnyddiwr IN ( SELECT id_defnyddiwr_perchennog FROM eiddo WHERE id_cyfeiriad_eiddo IN ( SELECT id_cyfeiriad FROM cyfeiriadau WHERE tref_dinas IS NOT NULL ) )
SELECT d.enw_mewngofnodi, e.enw_eiddo, c.disgrifiad_categori_defnyddiwr, m.disgrifiad_math_eiddo FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog LEFT JOIN eiddo e2 ON d.id_defnyddiwr = e2.id_defnyddiwr_perchennog AND e.id_eiddo != e2.id_eiddo LEFT JOIN categoriau_defnyddiwr c ON d.cod_categori_defnyddiwr = c.cod_categori_defnyddiwr LEFT JOIN mathau_eiddo_cyf m ON e.cod_math_eiddo = m.cod_math_eiddo WHERE e2.id_eiddo IS NULL GROUP BY d.enw_mewngofnodi, e.enw_eiddo, c.disgrifiad_categori_defnyddiwr, m.disgrifiad_math_eiddo
SELECT l.chwilio, d.dyddiad_ac_amser_chwilio FROM chwiliadau_defnyddiwr l JOIN defnyddwyr d ON l.id_defnyddiwr = d.id_defnyddiwr LEFT JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog WHERE e.id_eiddo IS NULL
SELECT d.id_defnyddiwr, d.enw_mewngofnodi, d.enw_cyntaf, d.enw_canol, d.cyfenw, COUNT(e.id_eiddo) AS nifer_eiddo, MAX(ceh.stamp_dyddiad) AS dyddiad_derfyn_chwilio, SUM(CASE WHEN ch.dilyniant_chwilio = 1 THEN 1 ELSE 0 END) AS nifer_chwilio_dwywaith FROM defnyddwyr d LEFT JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog LEFT JOIN hanes_eiddo_defnyddr ceh ON d.id_defnyddiwr = ceh.id_defnyddiwr LEFT JOIN chwiliadau_defnyddr ch ON d.id_defnyddiwr = ch.id_defnyddiwr GROUP BY d.id_defnyddiwr, d.enw_mewngofnodi, d.enw_cyntaf, d.enw_canol,
SELECT d.id_defnyddiwr, d.cyfenw FROM defnyddwyr d JOIN chwiliadau_defnyddiwr c ON d.id_defnyddiwr = c.id_defnyddiwr GROUP BY d.id_defnyddiwr, d.cyfenw HAVING COUNT(c.dilyniant_chwilio) <= 2 JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog GROUP BY d.id_defnyddiwr, d.cyfenw HAVING COUNT(e.id_eiddo) >= 2
SELECT COUNT(*) FROM beic WHERE pysau < 780
SELECT b.enw_cynnyrch, b.pwysau FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bfb ON b.id = bfb.id_beic JOIN beiciwr bfw ON bfb.id_beiciwr = bfw.id ORDER BY b.pris ASC
SELECT b.enw, b.cenedl, bw.rhagras FROM beiciwr b JOIN beicwyr_yn_berchen_ar_feiciau bw ON b.id = bw.id_beiciwr
SELECT MIN(pwysau) AS pwysau_lleiaf, MAX(pwysau) AS pwysau_mwyaf FROM beic
SELECT AVG(pris) FROM beic WHERE deunydd = 'Carbon CC'
SELECT b.enw, b.canlyniad FROM beiciwr b WHERE cenedl != 'Rwsia'
SELECT DISTINCT b.id, b.enw_cynnyrch FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bfb ON b.id = bfb.id_beic WHERE bfb.blwyddyn_brynu > 2015
SELECT b.id, b.enw_cynnyrch FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bfb ON b.id = bfb.id_beic GROUP BY b.id, b.enw_cynnyrch HAVING COUNT(bfb.id_beiciwr) >= 4
SELECT b.id_beiciwr, b.enw FROM beiciwr b JOIN beicwyr_yn_berchen_ar_feiciau bf ON b.id = bf.id_beiciwr GROUP BY b.id_beiciwr, b.enw HAVING COUNT(bf.id_beic) = (SELECT MAX(COUNT(bf2.id_beic)) FROM beiciwr b2 JOIN beicwyr_yn_berchen_ar_feiciau bf2 ON b2.id = bf2.id_beiciwr)
SELECT DISTINCT b.enw_cynnyrch FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bfb ON b.id = bfb.id_beic JOIN beiciwr bfw ON bfb.id_beiciwr = bfw.id WHERE bfw.cenedl IN ('Rwsia', 'Prydain Fawr')
SELECT DISTINCT c.cenedl, COUNT(DISTINCT b.rhagras) AS lefelau_gwahanol FROM beiciwr b JOIN beicwyr_yn_berchen_ar_feiciau bfb ON b.id = bfb.id_beiciwr JOIN beic be ON bfb.id_beic = be.id GROUP BY c.cenedl
SELECT COUNT(DISTINCT b.id_beiciwr) AS number_of_bikers FROM beiciwr b JOIN beicwyr_yn_berchen_ar_feiciau bf ON b.id = bf.id_beiciwr WHERE bf.blwyddyn_brynu > 2015
SELECT DISTINCT b.enw_cynnyrch FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bfb ON b.id = bfb.id_beic JOIN beiciwr bf ON bfb.id_beiciwr = bf.id WHERE bf.canlyniad > 4.21558 AND bfb.blwyddyn_brynu = (SELECT MIN(bfb.blwyddyn_brynu) FROM beicwyr_yn_berchen_ar_feiciau bfb JOIN beiciwr bf ON bfb.id_beiciwr = bf.id WHERE bf.canlyniad > 4.21558)
SELECT b.deunydd, b.enw_cynnyrch, b.pwysau, b.pris, bw.blwyddyn_brynu FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bw ON b.id = bw.id_beic JOIN beiciwr bc ON bw.id_beiciwr = bc.id WHERE bc.enw IN ('Bradley Wiggins', 'Antonio Tauler') ORDER BY bc.enw
SELECT b.enw, b.cenedl, b.canlyniad FROM beiciwr b WHERE EXISTS ( SELECT 1 FROM beicwyr_yn_berchen_ar_feiciau bfb WHERE bfb.id_beiciwr = b.id AND bfb.blwyddyn_brynu BETWEEN 1900 AND 2023 )
SELECT b.enw_cynnyrch FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bfb ON b.id = bfb.id_beic WHERE b.deunydd = 'ffibr'
SELECT b.id, COUNT(b.id_beic) AS "Nodweddau" FROM beiciwr b LEFT JOIN beicwyr_yn_berchen_ar_feiciau bwb ON b.id = bwb.id_beiciwr GROUP BY b.id ORDER BY b.id
SELECT nwyddau.id, nwyddau.blas FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id WHERE nwyddau.bwyd = 'Cacen' ORDER BY derbynebau.dyddiad DESC LIMIT 1
SELECT nwyddau.id, nwyddau.blas FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id WHERE eitem = 'Cacen' ORDER BY eitemau.trefnol DESC
SELECT nwyddau.id, nwyddau.blas FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id WHERE nwyddau.id IN ( SELECT eitem FROM eitemau WHERE trefnol = ( SELECT MAX(trefnol) FROM eitemau WHERE eitem = ( SELECT id FROM nwyddau WHERE bwyd = 'Cwci' ) ) )
SELECT cwsmeriaid.id, nwyddau.blas FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE eitemau.eitem = 'Cwci'
SELECT nwyddau.id FROM nwyddau WHERE blas = 'Afal'
SELECT id_cwsmer FROM derbynebau WHERE id_cwsmer IN ( SELECT id FROM eitemau WHERE eitem IN ( SELECT id FROM nwyddau WHERE blas = 'Afal' ) )
SELECT nwyddau.id FROM nwyddau WHERE nwyddau.pris < 3.00
SELECT nwyddau.id FROM nwyddau WHERE nwyddau.pris < 3.00
SELECT DISTINCT cwsmeriaid.id FROM derbynebau JOIN eitemau ON derbynebau.derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id WHERE nwyddau.bwyd = 'Cacen' AND nwyddau.blas = 'Lemwn'
SELECT DISTINCT d.derbynneb FROM eitemau e JOIN nwyddau n ON e.eitem = n.id JOIN derbynebau d ON e.derbynneb = d.derbynneb JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE n.bwyd = 'Cacen' AND n.blas = 'Lemwn'
SELECT nwyddau.bwyd, COUNT(DISTINCT d.derbynneb) AS faint_cwsmeriaid FROM nwyddau LEFT JOIN eitemau ON nwyddau.id = eitemau.eitem LEFT JOIN derbynebau d ON eitemau.derbynneb = d.derbynneb GROUP BY nwyddau.bwyd HAVING COUNT(DISTINCT d.derbynneb) > 0
SELECT COUNT(DISTINCT c.id) FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.bwyd IS NOT NULL AND n.bwyd IN ('a', 'b', 'c') -- Adjust bwyd values if needed GROUP BY c.id HAVING COUNT(DISTINCT e.trefnol) = (SELECT COUNT(*) FROM nwyddau WHERE bwyd IS NOT NULL)
SELECT cwsmeriaid.id FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb WHERE eitemau.trefnol IS NOT NULL GROUP BY cwsmeriaid.id HAVING COUNT(derbynebau.rhif_derbynneb) >= 15
SELECT cwsmeriaid.id FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer GROUP BY cwsmeriaid.id HAVING COUNT(derbynebau.rhif_derbynneb) >= 15
SELECT c.cyfenw FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer WHERE d.rhif_derbynneb IN ( SELECT e.derbynneb FROM eitemau e GROUP BY e.derbynneb HAVING COUNT(e.trefnol) > 10 )
SELECT c.cyfenw FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer WHERE d.rhif_derbynneb > 10 GROUP BY c.id, c.cyfenw HAVING COUNT(d.rhif_derbynneb) > 10
SELECT nwyddau.id, COUNT(eitemau.derbynneb) AS cantau FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id WHERE cwsmeriaid.id = (SELECT id FROM derbynebau WHERE rhif_derbynneb = (SELECT MAX(rhif_derbynneb) FROM derbynebau)) GROUP BY nwyddau.id ORDER BY nwyddau.id
SELECT COUNT(DISTINCT nwyddau.id) FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.bwyd = 'Cacen' AND eitemau.trefnol IS NOT NULL
SELECT nwyddau.blas FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE eitem = 'Croissant' AND trefnol IS NOT NULL AND EXISTS (SELECT 1 FROM derbynebau WHERE derbynebau.derbynneb = eitemau.derbynneb)
SELECT nwyddau.blas FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem WHERE eitemau.trefnol IS NOT NULL
SELECT nwyddau.id, nwyddau.blas, nwyddau.bwyd, nwyddau.pris FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb WHERE derbynebau.id_cwsmer = 15
SELECT nwyddau.id, nwyddau.blas, nwyddau.bwyd, nwyddau.pris FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb WHERE derbynebau.id_cwsmer = 15
SELECT nwyddau.bwyd, AVG(nwyddau.pris) AS pris_cyfartalog, MAX(nwyddau.pris) AS pris_uchaf, MIN(nwyddau.pris) AS pris_isaf FROM nwyddau LEFT JOIN eitemau ON nwyddau.id = eitemau.eitem GROUP BY nwyddau.bwyd
SELECT nwyddau.bwyd, AVG(nwyddau.pris) AS pris_cyfartalog, MIN(nwyddau.pris) AS pris_isaf, MAX(nwyddau.pris) AS pris_uchaf FROM nwyddau WHERE nwyddau.bwyd IS NOT NULL
SELECT d.rhif_derbynneb FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE c.enw_cyntaf IN ('Cacen', 'Cwci')
SELECT d.derbynneb FROM derbynebau d JOIN eitemau e ON d.id_cwsmer = c.id JOIN nwyddau n ON e.eitem = n.id WHERE n.bwyd IN ('cacennau', 'cwcis') GROUP BY d.derbynneb
SELECT "derbynneb" FROM "eitemau" WHERE "trefnol" IN ( SELECT "id_cwsmer" FROM "derbynebau" WHERE "dyddiad" IN ( SELECT "derbynneb" FROM "derbynebau" WHERE "id_cwsmer" = ( SELECT "id" FROM "cwsmeriaid" WHERE "cyfenw" = 'LOGAN Croissant' ) ) )
SELECT "derbynneb" FROM "eitemau" WHERE EXISTS ( SELECT 1 FROM "derbynebau" d JOIN "cwsmeriaid" c ON d."id_cwsmer" = c."id" WHERE c."cyfenw" = 'Logan' AND d."derbynneb" IN (SELECT "derbynneb" FROM "eitemau" WHERE "eitem" = 'croissant') )
SELECT "rhif_derbynneb", "dyddiad" FROM "derbynebau" JOIN "eitemau" ON "derbynebau"."id_cwsmer" = "eitemau"."id_cwsmer" JOIN "nwyddau" ON "eitemau"."eitem" = "nwyddau"."id" ORDER BY "derbynneb" ASC LIMIT 1
SELECT "rhif_derbynneb", "dyddiad" FROM "derbynebau" WHERE "derbynneb" IN ( SELECT "trefnol" FROM "eitemau" ORDER BY "eitem" ASC LIMIT 1 )
SELECT nwyddau.id, eitemau.eitem FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb GROUP BY eitemau.eitem, nwyddau.id HAVING COUNT(derbynebau.rhif_derbynneb) = (SELECT MIN(COUNT(derbynebau.rhif_derbynneb)) FROM eitemau JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb GROUP BY eitemau.eitem, nwyddau.id)
SELECT nwyddau.id, COUNT(eitemau.derbynneb) AS cyfrwng_derbyn FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id GROUP BY nwyddau.id ORDER BY cyfrwng_derbyn DESC LIMIT 1
SELECT nwyddau.id, COUNT(eitemau.derbynneb) AS cant_o_nwyddau FROM nwyddau LEFT JOIN eitemau ON nwyddau.id = eitemau.eitem GROUP BY nwyddau.id ORDER BY nwyddau.bwyd
SELECT nwyddau.id, COUNT(eitemau.derbynneb) AS nifer_nwyddau FROM nwyddau LEFT JOIN eitemau ON nwyddau.id = eitemau.eitem GROUP BY nwyddau.id ORDER BY nwyddau.bwyd
SELECT nwyddau.bwyd, AVG(nwyddau.pris) AS pris_cyfartalog FROM nwyddau LEFT JOIN eitemau ON nwyddau.id = eitemau.eitem GROUP BY nwyddau.bwyd
SELECT nwyddau.id, AVG(nwyddau.pris) AS pris_cyfartalog FROM nwyddau JOIN eitemau ON eitemau.eitem = nwyddau.id GROUP BY nwyddau.id
SELECT nwyddau.id FROM nwyddau WHERE nwyddau.blas = 'Bricyllen' AND nwyddau.pris < 5 JOIN eitemau ON eitemau.eitem = nwyddau.id
SELECT nwyddau.id FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem WHERE nwyddau.blas = 'Bricyllen' AND nwyddau.pris < 5
SELECT nwyddau.id, nwyddau.blas FROM nwyddau JOIN eitemau ON eitemau.eitem = nwyddau.id WHERE nwyddau.pris > 10 AND nwyddau.id IN (SELECT eitem FROM eitemau WHERE eitem LIKE '%cacennau%')
SELECT nwyddau.blas FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem WHERE nwyddau.pris > 10 AND nwyddau.id IN ( SELECT eitem FROM eitemau WHERE trefnol IS NOT NULL )
WITH avg_price AS (SELECT AVG(pris) AS avg FROM nwyddau) SELECT n.id, n.pris FROM nwyddau n, eitemau e WHERE n.id IN (SELECT eitem FROM eitemau) AND n.pris < (SELECT avg FROM avg_price)
SELECT n.id, (SELECT SUM(n.pris) FROM nwyddau WHERE n.id IS NOT NULL) / (SELECT COUNT(*) FROM nwyddau) AS avg_price, n.pris FROM nwyddau n WHERE n.pris < (SELECT AVG(pris) FROM nwyddau) ORDER BY n.id
SELECT nwyddau.id FROM nwyddau WHERE nwyddau.id NOT IN ( SELECT eitemau.eitem FROM eitemau WHERE eitemau.trefnol IN ( SELECT id_cwsmer FROM derbynebau WHERE dyddiad = 'Tarten' ) )
SELECT nwyddau.id FROM nwyddau WHERE nwyddau.pris < ( SELECT MIN(pris) FROM nwyddau WHERE id IN ('tarten') )
SELECT DISTINCT "rhif_derbynneb" FROM "derbynebau" JOIN "eitemau" ON "derbynebau"."id_cwsmer" = "eitemau"."derbynneb" JOIN "nwyddau" ON "eitemau"."eitem" = "nwyddau"."id" WHERE "nwyddau"."pris" > 13
SELECT DISTINCT "rhif_derbynneb" FROM "derbynebau" WHERE EXISTS ( SELECT 1 FROM "eitemau" ei JOIN "nwyddau" n ON ei."eitem" = n."id" WHERE n."pris" > 13 AND ei."derbynneb" = "derbynebau"."derbynneb" )
SELECT d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE n.pris > 15
SELECT d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE n.pris > 15
SELECT nwyddau.id FROM nwyddau WHERE nwyddau.id LIKE '%APP%'
SELECT nwyddau.id FROM nwyddau WHERE nwyddau.id LIKE '%APP%'
SELECT nwyddau.pris FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb WHERE derbynebau.id_cwsmer = (SELECT cwsmeriaid.id FROM cwsmeriaid WHERE cwsmeriaid.id = 70)
SELECT nwyddau.id, nwyddau.pris FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem WHERE eitemau.trefnol = 70
SELECT c.cyfenw FROM cwsmeriaid c ORDER BY c.enw_cyntaf
SELECT c.cyfenw FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer WHERE d.derbynneb IN ( SELECT e.derbynneb FROM eitemau e WHERE e.trefnol = (SELECT MAX(trefnol) FROM eitemau) )
SELECT nwyddau.id FROM nwyddau ORDER BY nwyddau.id
SELECT DISTINCT nwyddau.id FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id
SELECT "derbynneb", "dyddiad", "id_cwsmer" FROM "derbynebau" WHERE EXISTS ( SELECT 1 FROM "eitemau" e JOIN "nwyddau" n ON e."eitem" = n."id" WHERE e."trefnol" IN ( SELECT "derbynneb" FROM "eitemau" WHERE n."blas" = 'Afal' AND n."bwyd" = 'Pastai' ) ) OR "id_cwsmer" = 12
SELECT "derbynneb" FROM "eitemau" WHERE "trefnol" IN ( SELECT "id_cwsmer" FROM "derbynebau" WHERE "dyddiad" IN ( SELECT "id" FROM "nwyddau" WHERE "blas" = 'Afal' AND "bwyd" = 'Pastai' ) AND "id_cwsmer" = 12 )
SELECT d.dyddiad, e.eitem FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE d.dyddiad = (SELECT MAX(d.dyddiad) FROM derbynebau d)
SELECT "rhif_derbynneb", "dyddiad" FROM "derbynebau" ORDER BY "dyddiad" DESC LIMIT 1
SELECT "rhif_derbynneb", "dyddiad", "id_cwsmer" FROM "derbynebau" WHERE "dyddiad" = (SELECT MIN("dyddiad") FROM "derbynebau") OR EXISTS ( SELECT 1 FROM "nwyddau" n JOIN "eitemau" e ON n.id = e.eitem WHERE n.pris > 10 AND e.derbynneb = "derbynebau".derbynneb )
SELECT DISTINCT "rhif_derbynneb" FROM "derbynebau" WHERE EXISTS ( SELECT 1 FROM "eitemau" ei JOIN "nwyddau" n ON ei."eitem" = n."id" WHERE n."pris" > 10 AND ei."derbynneb" = "derbynebau"."rhif_derbynneb" ) OR ( SELECT MIN("dyddiad") FROM "derbynebau" WHERE "rhif_derbynneb" = "derbynebau"."rhif_derbynneb" ) = ( SELECT "dyddiad" FROM "derbynebau" WHERE "rhif_derbynneb" = ( SELECT MIN("rhif_derbynneb") FROM "derbynebau" ) )
SELECT cwsmeriaid.id FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.pris BETWEEN 3 AND 7 AND cwsmeriaid.id IN ( SELECT DISTINCT cwsmeriaid.id FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer WHERE derbynebau.dyddiad BETWEEN '2023-11-01' AND '2023-11-30' )
SELECT cwsmeriaid.id FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.pris BETWEEN 3 AND 7
SELECT c.cyfenw, c.enw_cyntaf FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE d.dyddiad = (SELECT MIN(dyddiad) FROM derbynebau)
SELECT c.cyfenw, c.enw_cyntaf FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb ORDER BY d.dyddiad ASC LIMIT 1
SELECT AVG(nwyddau.pris) AS pris_cyfartalog FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem WHERE nwyddau.blas IN ('Mwyaren Ddu', 'Llusen')
SELECT AVG(nwyddau.pris) AS pris_cyfartalog FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem WHERE nwyddau.blas IN ('Mwyaren Ddu', 'Llusen')
SELECT nwyddau.pris FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem WHERE nwyddau.blas = 'Caws'
SELECT nwyddau.id, nwyddau.blas FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE eitemau.trefnol IN ( SELECT trefnol FROM derbynebau JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id WHERE cwsmeriaid.cyfenw = 'Caws' ) ORDER BY nwyddau.id LIMIT 1
SELECT nwyddau.id, MAX(nwyddau.pris) AS pris_uchaf, MIN(nwyddau.pris) AS pris_isaf, AVG(nwyddau.pris) AS pris_cyfartalog FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem JOIN derbynebau ON eitemau.derbynneb = derbynebau.rhif_derbynneb JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id GROUP BY nwyddau.id ORDER BY nwyddau.blas
SELECT nwyddau.id, nwyddau.blas, MAX(nwyddau.pris) AS pris_mwyaf, MIN(nwyddau.pris) AS pris_leiaf, AVG(nwyddau.pris) AS pris_cyfartalog FROM nwyddau GROUP BY nwyddau.id, nwyddau.blas ORDER BY nwyddau.blas
SELECT nwyddau.id, nwyddau.bwyd, nwyddau.pris FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb GROUP BY nwyddau.id, nwyddau.bwyd ORDER BY nwyddau.bwyd HAVING MIN(pris) = MIN(pris) OVER (PARTITION BY nwyddau.bwyd) AND MAX(pris) = MAX(pris) OVER (PARTITION BY nwyddau.bwyd)
SELECT MIN(nwyddau.pris) AS pris_leiaf, MAX(nwyddau.pris) AS pris_mwyaf FROM nwyddau WHERE nwyddau.bwyd IS NOT NULL
SELECT d.dyddiad, COUNT(e.derbynneb) AS nifer_derbynebau FROM derbynebau d JOIN eitemau e ON d.id_cwsmer = cwsmeriaid.id GROUP BY d.dyddiad ORDER BY nifer_derbybau DESC LIMIT 3
SELECT d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb GROUP BY d.dyddiad ORDER BY SUM(1) DESC LIMIT 3
SELECT c.id, COUNT(d.rhif_derbynneb) AS gwaith FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer GROUP BY c.id ORDER BY COUNT(d.rhif_derbynneb) DESC
SELECT cwsmeriaid.id, COUNT(derbynebau.rhif_derbynneb) AS nifer_pryniannau FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer GROUP BY cwsmeriaid.id ORDER BY SUM(CASE WHEN eitemau.trefnol IS NOT NULL THEN 1 ELSE 0 END) DESC LIMIT 1
SELECT d.dyddiad, COUNT(DISTINCT c.id) AS faint_gwsmeriaid FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id GROUP BY d.dyddiad
SELECT c.id AS cwsmer_id, COUNT(d.rhif_derbynneb) AS cynnig_derbyn FROM cwsmeriaid c LEFT JOIN derbynebau d ON c.id = d.id_cwsmer GROUP BY c.id ORDER BY d.dyddiad
SELECT c.cyfenw, c.enw_cyntaf FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.blas = 'Afal' AND n.bwyd = 'Tarten'
SELECT c.cyfenw, c.enw_cyntaf FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.blas = 'Afal'
SELECT cwsmeriaid.id FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.pris < 1 AND eitemau.eitem = 'Croissant'
SELECT cwsmeriaid.id FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer WHERE EXISTS ( SELECT 1 FROM eitemau WHERE trefnol = derbynebau.rhif_derbynneb AND eitem IN (SELECT id FROM nwyddau WHERE bwyd = 'croissant') )
SELECT nwyddau.id, (SELECT AVG(nwyddau.pris) FROM nwyddau) AS avg_price FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb WHERE nwyddau.pris >= (SELECT AVG(nwyddau.pris) FROM nwyddau) GROUP BY nwyddau.id HAVING COUNT(*) > 0
SELECT nwyddau.id FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id WHERE nwyddau.blas LIKE '%Tarten%' GROUP BY nwyddau.id ORDER BY LENGTH(nwyddau.blas) ASC LIMIT 1
SELECT nwyddau.id FROM nwyddau WHERE nwyddau.pris > (SELECT AVG(pris) * 2 FROM nwyddau)
SELECT nwyddau.id FROM nwyddau WHERE nwyddau.blas > (SELECT AVG(CAST(nwyddau.blas AS FLOAT)) * 2) ORDER BY nwyddau.id
SELECT nwyddau.id, nwyddau.blas, nwyddau.bwyd FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem ORDER BY nwyddau.pris
SELECT nwyddau.id, nwyddau.blas, nwyddau.bwyd FROM nwyddau ORDER BY nwyddau.pris
SELECT nwyddau.id, nwyddau.blas FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE eitemau.trefnol IS NOT NULL ORDER BY nwyddau.blas
SELECT nwyddau.id, nwyddau.blas FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE eitem IN ( SELECT eitem FROM eitemau WHERE trefnol = ( SELECT trefnol FROM derbynebau WHERE id_cwsmer = ( SELECT id FROM cwsmeriaid WHERE cyfenw = 'cacennau' ) AND dyddiad = ( SELECT MAX(dyddiad) FROM derbynebau WHERE id_cwsmer = ( SELECT id FROM cwsmeriaid WHERE cyfenw = 'cacennau' ) ) ) )
SELECT nwyddau.id, eitemau.eitem FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.blas = 'Siocled' AND ( SELECT COUNT(*) FROM derbynebau WHERE derbynebau.id_cwsmer = cwsmeriaid.id AND derbynebau.derbynneb = eitemau.derbynneb ) <= 10
SELECT nwyddau.id, eitemau.eitem FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.rhif_derbynneb WHERE nwyddau.blas = 'Siocled' AND ( SELECT COUNT(*) FROM derbynebau WHERE derbynebau.id_cwsmer = cwsmeriaid.id AND derbynebau.dyddiad BETWEEN '2023-11-01' AND '2023-12-31' GROUP BY derbynebau.id_cwsmer HAVING SUM(1) >= 10 ) JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id
SELECT nwyddau.blas FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem JOIN derbynebau ON eitemau.derbynneb = derbynebau.rhif_derbynneb WHERE derbynebau.id_cwsmer = (SELECT id FROM cwsmeriaid WHERE cyfenw = 'Cacen') AND NOT EXISTS ( SELECT 1 FROM derbynebau WHERE id_cwsmer = (SELECT id FROM cwsmeriaid WHERE cyfenw = 'Tarten') AND derbynebau.rhif_derbynneb = eitemau.derbynneb )
SELECT nwyddau.blas FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id LEFT JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb WHERE derbynebau.rhif_derbynneb IS NULL AND nwyddau.id NOT IN (SELECT eitem FROM eitemau WHERE trefnol IS NULL)
SELECT nwyddau.id, nwyddau.bwyd, COUNT(eitemau.derbynneb) AS popoliaeth FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb WHERE derbynebau.id_cwsmer = (SELECT id FROM cwsmeriaid WHERE id = 1) GROUP BY nwyddau.id, nwyddau.bwyd ORDER BY popoliaeth DESC LIMIT 3
SELECT nwyddau.id, nwyddau.bwyd, eitemau.derbynneb FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.derbynneb WHERE derbynebau.id_cwsmer = (SELECT id FROM cwsmeriaid WHERE id = 1) ORDER BY derbynebau.dyddiad DESC LIMIT 3
SELECT c.id FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE SUM(n.pris) > 150
SELECT cwsmeriaid.id FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE SUM(nwyddau.pris) > 150 GROUP BY cwsmeriaid.id
SELECT cwsmeriaid.id FROM cwsmeriaid JOIN eitemau ON cwsmeriaid.id = derbynebau.id_cwsmer JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.blas LIKE '%uwch%5%' GROUP BY cwsmeriaid.id
SELECT cwsmeriaid.id FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE (SELECT SUM(1) FROM derbynebau WHERE cwsmeriaid.id = derbynebau.id_cwsmer) > 5 GROUP BY cwsmeriaid.id HAVING AVG(derbynebau.rhif_derbynneb) > 5
SELECT d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE n.pris > 100 AND d.dyddiad IN ( SELECT dyddiad FROM derbynebau WHERE id_cwsmer = ( SELECT id FROM cwsmeriaid WHERE cyfenw = 'becws' ) )
SELECT d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 100 AND d.id_cwsmer IN (SELECT id FROM cwsmeriaid WHERE cyfenw LIKE '%becws%') GROUP BY d.dyddiad, n.id HAVING SUM(n.pris) > 100
SELECT COUNT(*) FROM gyrrwr
SELECT SUM("lapiau") AS nifer_gyrwyr FROM "gyrrwr"
SELECT COUNT(*) AS nifer_gyrwyr FROM gyrrwr WHERE pwyntiau > '150' GROUP BY gwneuthuriad
SELECT t.tim, COUNT(g.id_gyrrwr) AS cyfrif FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr WHERE g.pwyntiau > '150' GROUP BY t.tim, g.gwneuthuriad HAVING COUNT(g.id_gyrrwr) > 0
SELECT AVG(oedran) AS cyfartalog_oedran FROM gyrrwr WHERE gwneuthuriad IN (SELECT gwneuthuriad FROM gyrrwr WHERE id_gyrrwr IN (SELECT id_gyrrwr FROM gyrrwr_tim))
SELECT g.gwneuthuriad, AVG(g.oedran) AS oedran_cyfartalog FROM gyrrwr g JOIN gyrrwr_tim gt ON g.id_gyrrwr = gt.id_gyrrwr JOIN tim t ON gt.id_tim = t.id_tim GROUP BY g.gwneuthuriad, g.id_gyrrwr
SELECT SUM(lapiau) AS lapiau_cyfartalog FROM gyrrwr WHERE oedran > 20
SELECT SUM(lapiau) AS cyfrifwedd_lapiau FROM gyrrwr WHERE oedran < 20
SELECT t.rheolwr, t.noddwr, g.perchennog_car FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr ORDER BY g.perchennog_car
SELECT t.tim, t.gwneuthuriad, t.rheolwr, t.noddwr FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr WHERE g.car IS NOT NULL ORDER BY g.perchennog_car
SELECT g.gwneuthuriad FROM gyrrwr g JOIN gyrrwr_tim gt ON g.id_gyrrwr = gt.id_gyrrwr GROUP BY g.id_gyrrwr, g.gwneuthuriad HAVING COUNT(gt.id_tim) > 1
SELECT g.gyrrwr, g.gwneuthuriad FROM gyrrwr g JOIN gyrrwr_tim gt ON g.id_gyrrwr = gt.id_gyrrwr GROUP BY g.id_gyrrwr, g.gyrrwr, g.gwneuthuriad HAVING COUNT(gt.id_tim) > 1
SELECT t.gwneuthuriad FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr WHERE g.perchennog_car = 'Buddy Arrington'
SELECT t.tim, g.gwneuthuriad FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr WHERE g.perchennog_car = 'Buddy Arrington'
SELECT MIN(pwyntiau), MAX(pwyntiau) FROM gyrrwr
SELECT MIN(pwyntiau), MAX(pwyntiau) FROM gyrrwr
SELECT g.gyrrwr, g.pwyntiau FROM gyrrwr g WHERE g.pwyntiau < '150'
SELECT COUNT(*) FROM gyrrwr WHERE CAST(pwyntiau AS INTEGER) < 150
SELECT gyrrwr.gyrrwr FROM gyrrwr ORDER BY gyrrwr.oedran
SELECT gyrrwr.gyrrwr FROM gyrrwr ORDER BY gyrrwr.oedran ASC
SELECT gyrrwr.gyrrwr FROM gyrrwr ORDER BY gyrrwr.pwyntiau
SELECT g.gyrrwr, g.pwyntiau FROM gyrrwr g ORDER BY g.pwyntiau DESC
SELECT g.gyrrwr, g.gwlad FROM gyrrwr g
SELECT g.gyrrwr, g.gwlad FROM gyrrwr g
SELECT MAX(pwyntiau) AS bwyntiau_uchaf FROM gwlad JOIN gyrrwr ON gwlad.gwlad = gyrrwr.gwlad WHERE gwlad.prifddinas = 'Dulyn'
SELECT pwyntiau FROM gyrrwr WHERE gwlad IN ( SELECT id_gwlad FROM gwlad WHERE prifddinas = 'Dulyn' )
SELECT AVG(oedran) AS oedran_cyfartalog FROM gwlad JOIN gyrrwr ON gwlad.id_gwlad = gyrrwr.gwlad WHERE gwlad.iaith_frodorol_swyddogol = 'Saesneg'
SELECT AVG(oedran) AS cyfartalog_oedran FROM gwlad JOIN gyrrwr ON gwlad.id_gwlad = gyrrwr.gwlad WHERE gwlad.iaith_frodorol_swyddogol = 'Saesneg'
SELECT gwlad.gwlad FROM gwlad JOIN gyrrwr ON gwlad.id_gwlad = gyrrwr.gwlad WHERE gyrrwr.pwyntiau LIKE '%150%'
SELECT gwlad.gwlad FROM gwlad WHERE EXISTS ( SELECT 1 FROM gyrrwr WHERE gyrrwr.gwlad = gwlad.id_gwlad AND gyrrwr.pwyntiau LIKE '%150%' )
SELECT g.gwlad, g.prifddinas FROM gwlad g JOIN gyrrwr r ON g.id_gwlad = r.gwlad JOIN gyrrwr_tim gt ON r.id_gyrrwr = gt.id_gyrrwr JOIN ( SELECT id_gyrrwr, COUNT(*) as pwynt_count FROM gyrrwr GROUP BY id_gyrrwr ORDER BY pwynt_count DESC LIMIT 1 ) max_pwynts ON r.id_gyrrwr = max_pwynts.id_gyrrwr WHERE r.pwyntiau IS NOT NULL
SELECT "prifddinas" FROM "gwlad" WHERE "gwlad" IN ( SELECT "gwlad" FROM "gyrrwr" WHERE "pwyntiau" = ( SELECT MAX("pwyntiau") FROM "gyrrwr" ) )
SELECT g.gwneuthuriad, COUNT(g.id_gyrrwr) AS nifer_gyrwyr FROM gyrrwr_tim gt JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr GROUP BY g.gwneuthuriad
SELECT t.tim, COUNT(g.id_gyrrwr) AS nifer_gyrwyr FROM tim t LEFT JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim LEFT JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr GROUP BY t.id_tim, t.tim ORDER BY t.tim
SELECT t.gwneuthuriad FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr GROUP BY t.id_tim, t.gwneuthuriad HAVING COUNT(g.id_gyrrwr) = ( SELECT MAX(COUNT(g2.id_gyrrwr)) FROM tim t2 JOIN gyrrwr_tim gt2 ON t2.id_tim = gt2.id_tim JOIN gyrrwr g2 ON gt2.id_gyrrwr = g2.id_gyrrwr ) ORDER BY COUNT(g.id_gyrrwr) DESC
SELECT t.gwneuthuriad FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr GROUP BY t.id_tim, t.gwneuthuriad HAVING COUNT(g.id_gyrrwr) = (SELECT MAX(COUNT(id_gyrrwr)) FROM gyrrwr_tim gt2 JOIN gyrrwr g2 ON gt2.id_gyrrwr = g2.id_gyrrwr)
SELECT t.tim, t.gwneuthuriad FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr GROUP BY t.id_tim, t.tim, t.gwneuthuriad HAVING COUNT(g.id_gyrrwr) >= 3
SELECT t.gwneuthuriad FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim GROUP BY t.id_tim, t.gwneuthuriad HAVING COUNT(gt.id_gyrrwr) >= 3
SELECT t.tim FROM tim t LEFT JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim LEFT JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr WHERE g.id_gyrrwr IS NULL
SELECT g.gwlad, g.gwlad AS gwlad FROM gwlad g LEFT JOIN gyrrwr_tim gt ON g.id_gwlad = gt.id_gyrrwr LEFT JOIN gyrrwr r ON gt.id_gyrrwr = r.id_gyrrwr WHERE r.id_gyrrwr IS NULL
SELECT DISTINCT g.gwlad FROM gwlad g JOIN gyrrwr r ON g.id_gwlad = r.gwlad JOIN gyrrwr_tim gt ON r.id_gyrrwr = gt.id_gyrrwr JOIN tim t ON gt.id_tim = t.id_tim WHERE t.gwneuthuriad IN ('Dodge', 'Chevrolet')
SELECT DISTINCT gwlad.gwlad FROM gwlad JOIN gyrrwr ON gwlad.id_gwlad = gyrrwr.gwlad JOIN gyrrwr_tim ON gyrrwr.id_gyrrwr = gyrrwr_tim.id_gyrrwr JOIN tim ON gyrrwr_tim.id_tim = tim.id_tim WHERE tim.gwneuthuriad IN ('Dodge', 'Chevrolet')
SELECT SUM(pwyntiau::numeric) AS cyfanswm_pwyntiau, AVG(pwyntiau::numeric) AS cyfartaledd_pwyntiau FROM gyrrwr
SELECT SUM(pwyntiau) AS cyfanswm_pwyntiau, AVG(pwyntiau) AS cyfartaledd_pwyntiau FROM "gyrrwr"
SELECT "gwlad".gwlad FROM "gwlad" LEFT JOIN "gyrrwr" ON "gwlad".id_gwlad = "gyrrwr".gwlad WHERE "gyrrwr".id_gyrrwr IS NULL
SELECT gwlad.gwlad FROM gwlad LEFT JOIN gyrrwr ON gwlad.id_gwlad = gyrrwr.gwlad WHERE gyrrwr.id_gyrrwr IS NULL
SELECT t.rheolwr, t.noddwr FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr GROUP BY t.id_tim, t.rheolwr, t.noddwr HAVING COUNT(g.id_gyrrwr) = (SELECT MAX(COUNT(id_gyrrwr)) FROM gyrrwr_tim gt2 JOIN gyrrwr g2 ON gt2.id_gyrrwr = g2.id_gyrrwr)
SELECT t.rheolwr, t.noddwr FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr GROUP BY t.id_tim, t.rheolwr, t.noddwr HAVING COUNT(g.id_gyrrwr) = (SELECT MAX(COUNT(*) FROM gyrrwr_tim gt2 JOIN gyrrwr g2 ON gt2.id_gyrrwr = g2.id_gyrrwr)) ORDER BY COUNT(g.id_gyrrwr) DESC LIMIT 1
SELECT t.rheolwr, t.perchennog_car FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr WHERE g.oedran >= 2
SELECT t.rheolwr, t.perchennog_car FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr WHERE g.id_gyrrwr IN ( SELECT id_gyrrwr FROM gyrrwr GROUP BY id_gyrrwr HAVING COUNT(id_gyrrwr) >= 2 )
SELECT COUNT(*) FROM sefydliad
SELECT COUNT(*) FROM sefydliad
SELECT enw FROM sefydliad ORDER BY gwaddol
SELECT enw FROM sefydliad ORDER BY enw
SELECT enw, sefydlwyd AS flwyddyn_sefydlwyd FROM sefydliad ORDER BY sefydlwyd ASC
SELECT s.enw, EXTRACT(YEAR FROM s.sefydlwyd) AS blynyddoedd_sefydlu FROM sefydliad s ORDER BY EXTRACT(YEAR FROM s.sefydlwyd) ASC
SELECT DISTINCT dinas, talaith FROM sefydliad
SELECT dinas, talaith FROM sefydliad
SELECT MIN(cofrestriad), MAX(cofrestiad) FROM sefydliad
SELECT MIN("cofrestriad"), MAX("cofrestiad") FROM "sefydliad"
SELECT cysylltiad FROM sefydliad WHERE dinas != 'Vancouver'
SELECT cysylltiad FROM sefydliad WHERE dinas != 'Vancouver'
SELECT stadiwm FROM sefydliad ORDER BY capasiti DESC
SELECT stadiwm FROM sefydliad ORDER BY capasiti DESC
SELECT s.stadiwm FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad WHERE s.cofrestriad = (SELECT MAX(cofrestriad) FROM sefydliad)
SELECT s.stadiwm FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad WHERE s.cofrestriad = (SELECT MAX(cofrestriad) FROM sefydliad)
SELECT s.enw, p.llysenw FROM sefydliad s LEFT JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad
SELECT s.enw, p.llysenw FROM sefydliad s LEFT JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad
SELECT l.llysenw FROM pencampwriaeth p JOIN sefydliad s ON p.id_sefydliad = s.id_sefydliad WHERE s.cofrestriad = (SELECT MIN(cofrestriad) FROM sefydliad)
SELECT s.enw FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad WHERE s.cofrestriad = (SELECT MIN(cofrestriad) FROM sefydliad)
SELECT sefydliad.enw, pencampwriaeth.nifer_pencampwriaeth FROM sefydliad JOIN pencampwriaeth ON sefydliad.id_sefydliad = pencampwriaeth.id_sefydliad ORDER BY pencampwriaeth.nifer_pencampwriaeth DESC
SELECT enw, nifer_pencampwriaethau FROM sefydliad, pencampwriaeth WHERE sefydliad.id_sefydliad = pencampwriaeth.id_sefydliad ORDER BY pencampwriaeth.nifer_pencampwriaethau DESC
SELECT s.enw FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad WHERE p.nifer_pencampwriaethau >= 1
SELECT s.enw FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad WHERE p.nifer_pencampwriaethau >= 1 GROUP BY s.id_sefydliad, s.enw HAVING COUNT(p.id_sefydliad) >= 1
SELECT SUM(nifer_pencampwriaethau) AS cyfanswm_pencampwriaethau FROM pencampwriaeth WHERE id_sefydliad IN ( SELECT id_sefydliad FROM sefydliad WHERE cysylltiad = 'Cyhoeddus' )
SELECT SUM(nifer_pencampwriaethau) AS cyfanswm_pencampwriaethau FROM pencampwriaeth WHERE cysylltiad = 'Cyhoeddus'
SELECT DISTINCT cysylltiad, SUM(nifer_pencampwriaethau) AS nifer_cyfatebol FROM sefydliad LEFT JOIN pencampwriaeth ON sefydliad.id_sefydliad = pencampwriaeth.id_sefydliad GROUP BY cysylltiad
SELECT COUNT(*) AS nifer_sefydliadau, cysylltiad FROM sefydliad GROUP BY cysylltiad
SELECT cysylltiad, COUNT(*) AS nifer FROM sefydliad GROUP BY cysylltiad ORDER BY nifer DESC LIMIT 1
SELECT cysylltiad, COUNT(*) AS cyfartedd FROM sefydliad GROUP BY cysylltiad ORDER BY cyfartedd DESC LIMIT 1
SELECT s.talaith, s.id_sefydliad, s.sefydlwyd FROM sefydliad s WHERE s.id_sefydliad IN ( SELECT id_sefydliad FROM pencampwriaeth WHERE nifer_pencampwriaethau > 1 ) GROUP BY s.id_sefydliad, s.talaith HAVING COUNT(DISTINCT s.id_sefydliad) > 1 ORDER BY s.sefydlwyd
SELECT s.talaith, s.sefydlwyd, EXTRACT(YEAR FROM DATE(s.cofrestriad, '1900-01-01')) AS blynyddoedd_sefydlu, COUNT(s.id_sefydliad) AS nifer_sefydliadau FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad GROUP BY s.talaith, s.sefydlwyd HAVING COUNT(s.id_sefydliad) > 1 ORDER BY blynyddoedd_sefydlu DESC
SELECT enw FROM sefydliad ORDER BY capasiti DESC
SELECT llysenw FROM pencampwriaeth JOIN sefydliad ON pencampwriaeth.id_sefydliad = sefydliad.id_sefydliad ORDER BY sefydliad.capasiti
SELECT SUM(cofrestriad) AS cyfanswm_cofrestriad FROM sefydliad WHERE dinas IN ('Vancouver', 'Calgary')
SELECT cofrestriad FROM sefydliad WHERE dinas IN ('Vancouver', 'Calgary')
SELECT DISTINCT t.talaith FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad WHERE s.sefydlwyd < 1920 OR s.sefydlwyd > 1950 GROUP BY s.id_sefydliad, t.talaith ORDER BY t.talaith
SELECT DISTINCT t.talaith FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad WHERE s.sefydlwyd < 1920 OR s.sefydlwyd > 1950 AND NOT EXISTS ( SELECT 1 FROM sefydliad s2 WHERE s2.talaith = t.talaith AND s2.sefydlwyd < 1920 AND s2.sefydlwyd > 1950 AND s2.id_sefydliad != s.id_sefydliad )
SELECT COUNT(DISTINCT talaith) AS number_of_distinct_counties FROM sefydliad
SELECT COUNT(DISTINCT talaith) AS nifer_taleithau FROM sefydliad
SELECT w.cod, w.lleoliad, w.capasiti FROM warysau w
SELECT w.cod, w.lleoliad, w.capasiti FROM warysau w JOIN bocsys b ON w.cod = b.warws
SELECT cynnwys FROM bocsys WHERE warws IN (SELECT cod FROM warysau WHERE lleoliad = 'Efrog Newydd')
SELECT b.cynnwys FROM bocsys b WHERE b.warws IS NULL OR b.warws NOT IN ( SELECT w.cod FROM warysau w WHERE w.lleoliad = 'Efrog Newydd' )
SELECT b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.gwerth > 150
SELECT b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.gwerth > 150
SELECT b.cod, b.gwerth, (b.gwerth * b.warws) / b.warws AS cyfartalog_gwerth FROM bocsys b JOIN warysau w ON b.warws = w.cod GROUP BY b.cod
SELECT b.gwerth, ws.capasiti FROM bocsys b JOIN warysau ws ON b.warws = ws.cod GROUP BY b.cod, ws.cod CROSS JOIN (SELECT 1) AS dummy HAVING COUNT(DISTINCT b.cod) = 1 SELECT AVG(b.gwerth) AS gwerth_cyfartalog FROM bocsys b JOIN warysau ws ON b.warws = ws.cod GROUP BY ws.cod
SELECT SUM(gwerth) AS cyfanswm_gwerth, AVG(gwerth) AS cyfartalog_gwerth FROM bocsys
SELECT AVG(gwerth) AS cyfartalog_gwerth, SUM(gwerth) AS cyfanswm_gwerth FROM bocsys
SELECT SUM("capasiti") AS cyfanswm_capasiti, AVG("capasiti") AS cyfartalog_capasiti FROM "warysau"
SELECT AVG(warysau.capasiti) AS "capasiti_cyfartalog", SUM(warysau.capasiti) AS "cyfanswm_capasiti" FROM warysau
SELECT b.cynnwys, ROUND(AVG(b.gwerth), 2) AS gwerth_cyfartalog, MAX(b.gwerth) AS gwerth_uchaf FROM bocsys b GROUP BY b.cynnwys
SELECT b.cod, b.cynnwys, ROUND(AVG(b.gwerth), 2) AS "Gwerth Cyfartalog", MAX(b.gwerth) AS "Gwerth Uchaf" FROM bocsys b GROUP BY b.cod, b.cynnwys ORDER BY b.cod
SELECT b.cynnwys FROM bocsys b JOIN ( SELECT cod, SUM(gwerth) AS cyfanswm_gwerth FROM bocsys GROUP BY cod ORDER BY cyfanswm_gwerth DESC LIMIT 1 ) cyfanswm ON b.cod = cyfanswm.cod
SELECT b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.gwerth = (SELECT MAX(gwerth) FROM bocsys)
SELECT AVG(gwerth) FROM bocsys
SELECT AVG(gwerth) FROM bocsys
SELECT DISTINCT b.cynnwys FROM bocsys b LEFT JOIN warysau w ON b.warws = w.cod
SELECT DISTINCT b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod
SELECT SUM(gwerth) AS total_cynnwys FROM bocsys
SELECT DISTINCT b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod
SELECT "lleoliad" FROM "warysau"
SELECT DISTINCT "lleoliad" FROM "warysau"
SELECT b.cod, b.cynnwys, b.gwerth, b.warws FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'New York')
SELECT b.cod FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'Efrog Newydd')
SELECT SUM(b.gwerth) AS total_value FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'New York')
SELECT SUM(gwerth) AS cyfanswm_gwerth FROM bocsys WHERE cod IN ( SELECT cod FROM bocsys WHERE lleoliad IN ('Chicago', 'New York') )
SELECT b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'New York')
SELECT b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'Efrog Newydd') ORDER BY b.cod
SELECT b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad = 'Efrog Newydd' AND NOT EXISTS (SELECT 1 FROM warysau w2 WHERE w2.cod = b.warws)
SELECT "cynnwys" FROM "bocsys" WHERE EXISTS (SELECT 1 FROM "warysau" WHERE "warysau"."cod" = "bocsys"."warws")
SELECT b.cod, b.cynnwys, w.lleoliad FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cynnwys IN ('Cerrig', 'Siswrn') AND b.cynnwys != 'Siswrn'
SELECT b.cod, b.cynnwys, w.lleoliad FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cynnwys LIKE '%Cerrig%' AND b.cynnwys NOT LIKE '%Siswrn%'
SELECT b.cod, b.cynnwys, w.lleoliad, w.capaciti FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cynnwys IN ('Cerrig', 'Siswrn')
SELECT DISTINCT b.cod, b.cynnwys, w.lleoliad, w.capasiti FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cynnwys IN ('Cerrig', 'Siswrn')
SELECT w.lleoliad FROM warysau w JOIN bocsys b ON w.cod = b.warws WHERE EXISTS ( SELECT 1 FROM bocsys b2 WHERE b2.cynnwys IN ('Cerrig', 'Siswrn') AND b2.warws = b.warws )
SELECT b.cynnwys, b.gwerth, b.warws, w.lleoliad FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cynnwys IN ('Cerrig', 'Siswrn')
SELECT b.cod, b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod ORDER BY b.gwerth
SELECT b.cod, b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod ORDER BY b.gwerth
SELECT b.cod, b.cynnwys, b.gwerth FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.gwerth = (SELECT MIN(gwerth) FROM bocsys)
SELECT b.cod, b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.gwerth = (SELECT MIN(gwerth) FROM bocsys)
SELECT b.cynnwys FROM bocsys b JOIN ( SELECT AVG(g.warws) AS avg_warws FROM bocsys g ) avg ON 1=1 WHERE b.gwerth > (SELECT AVG(g.warth) FROM bocsys g)
SELECT b.cynnwys FROM bocsys b JOIN ( SELECT AVG(gwerth) AS avg_worth FROM bocsys ) avg ON 1=1 WHERE b.gwerth > (SELECT AVG(gwerth) FROM bocsys) ORDER BY b.cynnwys
SELECT b.cynnwys, b.gwerth FROM bocsys b GROUP BY b.cynnwys, b.gwerth ORDER BY b.cynnwys
SELECT DISTINCT b.cynnwys FROM bocsys b ORDER BY b.cod
SELECT b.cod, b.cynnwys, b.gwerth FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cynnwys LIKE '%Cerrig%' GROUP BY b.cod, b.cynnwys, b.gwerth HAVING MAX(b.gwerth) > ( SELECT MAX(b2.gwerth) FROM bocsys b2 WHERE b2.cynnwys LIKE '%Cerrig%' AND b2.cod != b.cod )
SELECT b.cod FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cynnwys LIKE '%Cerrig%' AND b.gwerth > ( SELECT MAX(gwerth) FROM bocsys WHERE cynnwys LIKE '%Cerrig%' )
SELECT b.cod, b.cynnwys, b.gwerth FROM bocsys b WHERE b.gwerth > ( SELECT AVG(g.gwerth) FROM bocsys g WHERE g.cynnwys = 'Siswrn' )
SELECT b.cod FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cynnwys LIKE '%Siswrn%' AND b.gwerth > (SELECT AVG(gwerth) FROM bocsys WHERE cynnwys LIKE '%Siswrn%')
SELECT SUM(b.gwerth) AS total_value FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.capasiti = (SELECT MAX(w2.capasiti) FROM warysau w2)
SELECT SUM(b.gwerth) AS cyfanswm_gwerth FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.capasiti = (SELECT MAX(capasiti) FROM warysau)
SELECT b.cod, b.gwerth, (b.gwerth * b.warws) / b.warws AS cyfartalog_gwerth FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE (SELECT SUM(gwerth) FROM bocsys WHERE warws = b.warws) / (SELECT COUNT(*) FROM bocsys WHERE warws = b.warws) > 150 GROUP BY b.cod, b.gwerth
SELECT b.gwerth, b.cod, w.cod AS warws_cod FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.gwerth > 150 GROUP BY b.cod, w.cod HAVING AVG(b.gwerth) > 150
SELECT b.cod, b.cynnwys, SUM(b.gwerth) AS gwerth_cyfanswm, SUM(b.warws) AS nifer_bocsys FROM bocsys b GROUP BY b.cod, b.cynnwys
SELECT b.cod, b.cynnwys, SUM(b.gwerth) AS cyfanswm_gwerth, SUM(b.warws) AS nifer_bocsys FROM bocsys b GROUP BY b.cod, b.cynnwys
SELECT b.cod AS bocsys_cod, SUM(w.capasiti) AS cyfanswm_capasiti, AVG(w.capasiti) AS capasiti_cyfartalog, MAX(w.capasiti) AS capasiti_uchaf FROM bocsys b LEFT JOIN warysau w ON b.warws = w.cod GROUP BY b.cod ORDER BY b.cod
SELECT b.cod AS bocsys_cod, b.cynnwys AS bocsys_cynnwys, SUM(w.capasiti) AS cyfanswm_capasiti, AVG(w.capasiti) AS capasiti_cyfartalog, MAX(w.capasiti) AS capasiti_uchaf FROM bocsys b LEFT JOIN warysau w ON b.warws = w.cod GROUP BY b.cod, b.cynnwys
SELECT SUM(warysau.capasiti) AS total_capacity FROM warysau
SELECT SUM(capasiti) FROM warysau
SELECT b.gwerth FROM bocsys b JOIN warysau w ON b.warws = w.cod ORDER BY b.gwerth DESC LIMIT 1
SELECT b.cod, b.cynnwys, b.gwerth, w.lleoliad FROM bocsys b JOIN warysau w ON b.warws = w.cod ORDER BY b.gwerth DESC LIMIT 1
SELECT w.cod, w.lleoliad, b.cod AS bocsys_cod, b.cynnwys, b.gwerth, b.warws, COUNT(b.cod) AS nifer_bocsys FROM warysau w LEFT JOIN bocsys b ON w.cod = b.warws GROUP BY w.cod, w.lleoliad, b.cod, b.cynnwys, b.gwerth, b.warws ORDER BY w.cod
SELECT b.cod, b.cynnwys, b.gwerth, b.warws, w.capasiti FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.warws IN (SELECT cod FROM warysau)
SELECT COUNT(DISTINCT b.cod) FROM bocsys b WHERE b.cynnwys LIKE '%Cerrig%'
SELECT COUNT(DISTINCT b.cod) AS number_of_sauces FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cynnwys LIKE '%Cerrig%'
SELECT b.cod, b.cynnwys, w.lleoliad FROM bocsys b JOIN warysau w ON b.warws = w.cod
SELECT b.cod, b.cynnwys, w.lleoliad FROM bocsys b JOIN warysau w ON b.warws = w.cod
SELECT b.cod, b.cynnwys, b.gwerth, b.warws FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad = 'Chicago'
SELECT b.cod FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad = 'Chicago'
SELECT SUM(warws) AS total_bocsys_per_storage FROM bocsys
SELECT b.cod, b.cynnwys, b.gwerth, b.warws, w.capasiti FROM bocsys b JOIN warysau w ON b.warws = w.cod GROUP BY b.cod, b.cynnwys, b.gwerth, b.warws, w.capasiti HAVING COUNT(DISTINCT b.cod) = COUNT(DISTINCT w.cod)
SELECT COUNT(DISTINCT b.cod), b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod GROUP BY b.cod, b.cynnwys ORDER BY COUNT(DISTINCT b.cod) DESC
SELECT b.cynnwys, COUNT(DISTINCT b.cod) AS fathau FROM bocsys b JOIN warysau w ON b.warws = w.cod GROUP BY b.cod HAVING COUNT(DISTINCT b.cod) > 1 ORDER BY COUNT(DISTINCT b.cod) DESC
SELECT b.cod, b.cynnwys, b.gwerth, b.warws, w.capasiti FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.warws > w.capasiti
SELECT b.cod FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cod IN ( SELECT b2.cod FROM bocsys b2 JOIN warysau w2 ON b2.warws = w2.cod GROUP BY b2.cod HAVING SUM(b2.warws) > (SELECT capasiti FROM warysau WHERE cod = w2.cod) )
SELECT SUM(b.gwerth) AS total_value FROM bocsys b LEFT JOIN warysau w ON b.warws = w.cod WHERE w.cod IS NULL AND EXISTS ( SELECT 1 FROM bocsys b2 WHERE b2.cod IN ( SELECT cod FROM bocsys WHERE cynnwys LIKE '%Chicago%' ) )
SELECT SUM(gwerth) FROM bocsys WHERE cod NOT IN (SELECT cod FROM bocsys WHERE lleoliad = 'Chicago')
SELECT enw_prifysgol, dinas, talaith FROM prifysgol ORDER BY enw_prifysgol
SELECT enw_prifysgol, dinas, talaith FROM prifysgol ORDER BY enw_prifysgol
SELECT "enw_prifysgol", "talaith" FROM "prifysgol" WHERE "talaith" IN ('Illinois', 'Ohio')
SELECT SUM(s.cyfanswm) AS cyfanswm_nifer_prifysgol FROM safle_cyffredinol s JOIN prifysgol p ON s.id_prifysgol = p.id_prifysgol WHERE p.talaith IN ('Illinois', 'Ohio')
SELECT p.cofrestriad, p.id_prifysgol FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE s.cyfanswm IS NOT NULL ORDER BY p.cofrestriad DESC LIMIT 1
SELECT MAX(cofrestriad) AS "cofrestriad_uchaf", AVG(cofrestriad) AS "cofrestiad_cyfartalog", MIN(cofrestriad) AS "cofrestiad_isaf" FROM prifysgol
SELECT p.enw_tim FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE p.cofrestriad > ( SELECT AVG(cofrestriad) FROM prifysgol ) ORDER BY p.id_prifysgol
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE s.cyfanswm > ( SELECT AVG(s2.cyfanswm) FROM safle_cyffredinol s2 WHERE s2.id_prifysgol = p.id_prifysgol ) GROUP BY p.id_prifysgol, p.enw_prifysgol
SELECT "cynhadledd_gartref" FROM "prifysgol"
SELECT DISTINCT "cynhadledd_gartref" FROM "prifysgol"
SELECT p.enw_prifysgol, pc.cynhadledd_gartref, COUNT(pc.safle) AS nifer_cynhadledd FROM prifysgol p LEFT JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol LEFT JOIN safle_cyffredinol sc ON spb.id_prifysgol = sc.id_prifysgol GROUP BY p.id_prifysgol, pc.cynhadledd_gartref ORDER BY p.enw_prifysgol
SELECT p.enw_prifysgol, sc.cyfanswm FROM prifysgol p JOIN safle_cyffredinol sc ON p.id_prifysgol = sc.id_prifysgol WHERE p.cynhadledd_gartref IS NOT NULL GROUP BY p.id_prifysgol, p.enw_prifysgol, sc.cyfanswm
SELECT t.talaith, COUNT(p.id_prifysgol) AS nifer_prifysgol FROM prifysgol p JOIN safle_prif_bwnc s ON p.id_prifysgol = s.id_prifysgol JOIN prif_bwnc pb ON s.id_prif_bwnc = pb.id_prif_bwnc GROUP BY t.talaith HAVING COUNT(p.id_prifysgol) = (SELECT MAX(COUNT(p.id_prifysgol)) FROM prifysgol p JOIN safle_prif_bwnc s ON p.id_prifysgol = s.id_prifysgol GROUP BY p.talaith)
SELECT t.talaith, COUNT(p.id_prifysgol) AS nifer_prifysgol FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol GROUP BY t.talaith ORDER BY nifer_prifysgol DESC LIMIT 1
SELECT p.enw_prifysgol, p.dinas, p.talaith, p.cynhadledd_gartref FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE p.cofrestriad > 2000 GROUP BY p.id_prifysgol, p.enw_prifysgol, p.dinas, p.talaith, p.cynhadledd_gartref
SELECT "cynhadledd_gartref" FROM "prifysgol" WHERE "cofrestriad" > 2000
SELECT p.enw_prifysgol, p.cynhadledd_gartref, p.cofrestriad FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE p.cofrestriad = (SELECT MIN(cofrestriad) FROM prifysgol) ORDER BY p.cofrestiad ASC, p.enw_prifysgol ASC
SELECT p.cynhadledd_gartref, COUNT(s.safle) AS nifer_cofrestred FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol GROUP BY p.id_prifysgol, p.cynhadledd_gartref HAVING COUNT(s.safle) = (SELECT MIN(cyfanswm) FROM safle_cyffredinol)
SELECT p.enw_prif_bwnc, pb.cod_prif_bwnc FROM prif_bwnc p JOIN safle_prif_bwnc s ON p.id_prif_bwnc = s.id_prif_bwnc JOIN prifysgol g ON s.id_prifysgol = g.id_prifysgol ORDER BY pb.cod_prif_bwnc
SELECT p.enw_prif_bwnc, pb.cod_prif_bwnc FROM prif_bwnc pb JOIN safle_prif_bwnc spb ON pb.id_prif_bwnc = spb.id_prif_bwnc JOIN prifysgol p ON spb.id_prifysgol = p.id_prifysgol ORDER BY pb.cod_prif_bwnc
SELECT p.enw_prifysgol, sb.id_prif_bwnc, pb.enw_prif_bwnc, sb.safle AS safle_prif_bwnc FROM prifysgol p JOIN safle_prif_bwnc sb ON p.id_prifysgol = sb.id_prifysgol JOIN prif_bwnc pb ON sb.id_prif_bwnc = pb.id_prif_bwnc WHERE p.enw_prifysgol = 'Augustana College'
SELECT p.enw_prifysgol, s.safle, pb.enw_prif_bwnc FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol JOIN safle_cyffredinol sc ON spb.safle = sc.safle JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE p.talaith = 'Augustana College' OR p.enw_prifysgol LIKE '%Augustana College%' OR p.dinas LIKE '%Augustana College%'
SELECT "enw_prifysgol", "dinas", "talaith" FROM "prifysgol" WHERE EXISTS ( SELECT 1 FROM "safle_prif_bwnc" WHERE "safle" = 1 AND "id_prifysgol" = "id_prifysgol" )
SELECT "enw_prifysgol", "dinas", "talaith" FROM "prifysgol" WHERE EXISTS ( SELECT 1 FROM "safle_prif_bwnc" WHERE "id_prif_bwnc" = ( SELECT "cod_prif_bwnc" FROM "prif_bwnc" WHERE "enw_prif_bwnc" = 'Cyfrifeg' ) AND "safle" = 1 )
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc s ON p.id_prifysgol = s.id_prifysgol JOIN prif_bwnc b ON s.id_prif_bwnc = b.id_prif_bwnc WHERE s.safle = 1 GROUP BY p.id_prifysgol, p.enw_prifysgol HAVING COUNT(DISTINCT s.id_prif_bwnc) = (SELECT MAX(cod_prif_bwnc) FROM prif_bwnc)
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc s ON p.id_prifysgol = s.id_prifysgol JOIN prif_bwnc b ON s.id_prif_bwnc = b.id_prif_bwnc WHERE s.safle = 1 GROUP BY p.id_prifysgol, p.enw_prifysgol HAVING COUNT(DISTINCT s.id_prif_bwnc) = (SELECT MAX(DISTINCT COUNT(DISTINCT id_prif_bwnc)) FROM safle_prif_bwnc s2 WHERE s2.safle = 1)
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc s ON p.id_prifysgol = s.id_prifysgol WHERE s.safle = 1 AND NOT EXISTS ( SELECT 1 FROM safle_cyffredinol sc WHERE sc.id_prifysgol = p.id_prifysgol AND sc.safle = 1 )
SELECT p.enw_prifysgol FROM prifysgol p LEFT JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol LEFT JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE spb.id_prif_bwnc IS NULL AND p.id_prifysgol IN ( SELECT id_prifysgol FROM safle_cyffredinol WHERE safle = 1 )
SELECT p.enw_prifysgol, pb.enw_prif_bwnc FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.cod_prif_bwnc IN (1, 2)
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.cod_prif_bwnc IN (1, 2) ORDER BY p.enw_prifysgol
SELECT p.enw_prifysgol, sc.safle FROM prifysgol p JOIN safle_cyffredinol sc ON p.id_prifysgol = sc.id_prifysgol WHERE p.talaith = 'Wisconsin'
SELECT p.enw_prifysgol, s.safle FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE p.talaith = 'Wisconsin'
SELECT enw_prifysgol FROM prifysgol JOIN safle_cyffredinol ON prifysgol.id_prifysgol = safle_cyffredinol.id_prifysgol WHERE safle_cyffredinol.pwynt_ymchwil = (SELECT MAX(pwynt_ymchwil) FROM safle_cyffredinol)
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol WHERE s.pwynt_ymchwil = (SELECT MAX(pwynt_ymchwil) FROM safle_cyffredinol)
SELECT enw_prifysgol, pwynt_enw_da FROM prifysgol, safle_cyffredinol WHERE safle_cyffredinol.id_prifysgol = prifysgol.id_prifysgol ORDER BY pwynt_enw_da DESC
SELECT enw_prifysgol FROM prifysgol JOIN safle_cyffredinol ON prifysgol.id_prifysgol = safle_cyffredinol.id_prifysgol WHERE safle_cyffredinol.pwynt_enw_da > 0 ORDER BY safle_cyffredinol.pwynt_enw_da DESC
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc s ON p.id_prifysgol = s.id_prifysgol JOIN prif_bwnc pb ON s.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.cod_prif_bwnc = 3 AND s.safle >= 3
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc s ON p.id_prifysgol = s.id_prifysgol JOIN prif_bwnc pb ON s.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.cod_prif_bwnc = 3 OR pb.cod_prif_bwnc > 3 AND s.safle >= 3
SELECT p.cofrestriad, pc.cyfanswm FROM prifysgol p JOIN safle_cyffredinol sc ON p.id_prifysgol = sc.id_prifysgol WHERE sc.safle <= 5 GROUP BY p.id_prifysgol, p.cofrestriad, pc.cyfanswm
SELECT SUM("cyfanswm") AS total_students FROM "safle_cyffredinol" WHERE "safle" <= 5
SELECT p.enw_prifysgol, sc.pwynt_dyfynnu FROM prifysgol p JOIN safle_cyffredinol sc ON p.id_prifysgol = sc.id_prifysgol JOIN ( SELECT id_prifysgol, pwynt_enw_da FROM safle_cyffredinol ORDER BY pwynt_enw_da DESC LIMIT 3 ) ranked ON p.id_prifysgol = ranked.id_prifysgol ORDER BY sc.pwynt_enw_da DESC
SELECT p.enw_prifysgol, sc.pwynt_dyfynnu FROM prifysgol p JOIN safle_cyffredinol sc ON p.id_prifysgol = sc.id_prifysgol JOIN ( SELECT id_prifysgol, pwynt_enw_da FROM safle_cyffredinol ORDER BY pwynt_enw_da DESC LIMIT 3 ) top_enws ON p.id_prifysgol = top_enws.id_prifysgol ORDER BY sc.pwynt_dyfynnu DESC
SELECT t.talaith FROM prifysgol p JOIN safle_prif_bwnc s ON p.id_prifysgol = s.id_prifysgol JOIN prif_bwnc pb ON s.id_prif_bwnc = pb.id_prif_bwnc GROUP BY p.id_prifysgol, p.talaith HAVING COUNT(DISTINCT p.id_prifysgol) > 1 AND p.cofrestriad < 3000
SELECT DISTINCT t.talaith FROM prifysgol p JOIN safle_prif_bwnc spb ON p.id_prifysgol = spb.id_prifysgol JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE p.cofrestriad < 3000 GROUP BY p.id_prifysgol, p.talaith HAVING COUNT(DISTINCT spb.id_prifysgol) > 1
SELECT COUNT(*) AS hyd_deitlau FROM ffilmiau WHERE cod NOT IN (SELECT cod FROM sinemau)
SELECT enw FROM sinemau WHERE ffilm NOT IN (SELECT cod FROM ffilmiau)
SELECT enw FROM sinemau WHERE ffilm IN (SELECT cod FROM ffilmiau WHERE gradd = 'G')
SELECT enw FROM sinemau WHERE ffilm IN (SELECT cod FROM ffilmiau WHERE gradd = 'G')
SELECT teitl FROM ffilmiau WHERE cod IN (SELECT ffilm FROM sinemau WHERE enw LIKE '%Odeon%')
SELECT teitl FROM ffilmiau WHERE cod IN (SELECT ffilm FROM sinemau WHERE enw LIKE '%Odeon%')
SELECT s.enw, f.teitl FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod
SELECT s.enw, f.teitl FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod
SELECT COUNT(*) FROM ffilmiau WHERE gradd = 'G'
SELECT ffilmiau.cod, ffilmiau.teitl FROM ffilmiau JOIN sinemau ON ffilmiau.cod = sinemau.ffilm WHERE ffilmiau.gradd = 'G'
SELECT ffilmiau.cod, ffilmiau.teitl FROM ffilmiau JOIN sinemau ON ffilmiau.cod = sinemau.ffilm WHERE sinemau.ffilm IN (SELECT cod FROM sinemau GROUP BY cod HAVING COUNT(cod) > 1)
SELECT ffilmiau.cod, ffilmiau.teitl FROM ffilmiau JOIN sinemau ON ffilmiau.cod = sinemau.ffilm WHERE sinemau.cod IS NOT NULL
SELECT ffilmiau.teitl FROM ffilmiau WHERE ffilmiau.cod NOT IN (SELECT DISTINCT sinemau.ffilm FROM sinemau)
SELECT ffilmiau.cod, ffilmiau.teitl FROM ffilmiau LEFT JOIN sinemau ON ffilmiau.cod = sinemau.ffilm GROUP BY ffilmiau.cod, ffilmiau.teitl HAVING COUNT(sinemau.cod) > 1
SELECT s.enw FROM sinemau s WHERE s.ffilm IN ( SELECT f.cod FROM ffilmiau f GROUP BY f.cod HAVING COUNT(DISTINCT s.cod) > 1 )
SELECT s.enw FROM sinemau s WHERE s.ffilm IN ( SELECT f.cod FROM ffilmiau f WHERE f.gradd IS NOT NULL )
SELECT ffilmiau.gradd FROM ffilmiau JOIN sinemau ON ffilmiau.cod = sinemau.ffilm WHERE ffilmiau.teitl LIKE '%Dinesydd%'
SELECT ffilmiau.gradd FROM sinemau JOIN ffilmiau ON sinemau.ffilm = ffilmiau.cod WHERE sinemau.enw LIKE '%Dinesydd%'
SELECT enw FROM sinemau WHERE ffilm IN (SELECT cod FROM ffilmiau WHERE gradd IN ('G', 'PG'))
SELECT enw FROM sinemau WHERE ffilm IN (SELECT cod FROM ffilmiau WHERE gradd IN ('G', 'PG'))
SELECT s.enw FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod WHERE s.enw IN ( SELECT enw FROM sinemau WHERE ffilm IN (SELECT cod FROM ffilmiau WHERE teitl IN ('Odeon', 'Imperial')) )
SELECT ffilmiau.teitl FROM ffilmiau JOIN sinemau ON ffilmiau.cod = sinemau.ffilm WHERE sinemau.enw IN ('Odeon', 'Imperial')
SELECT s.enw FROM sinemau s WHERE s.ffilm IN ( SELECT cod FROM ffilmiau WHERE teitl IN ( SELECT teitl FROM ffilmiau ORDER BY cod DESC LIMIT 2 ) )
SELECT ffilmiau.cod, ffilmiau.teitl FROM ffilmiau JOIN sinemau ON ffilmiau.cod = sinemau.ffilm WHERE sinemau.enw IN ('Odeon', 'Imperial') GROUP BY ffilmiau.cod, ffilmiau.teitl HAVING COUNT(DISTINCT sinemau.cod) = 2
SELECT enw FROM sinemau WHERE ffilm IN (SELECT cod FROM ffilmiau)
SELECT enw FROM sinemau WHERE ffilm IN (SELECT cod FROM ffilmiau)
SELECT teitl FROM ffilmiau ORDER BY gradd
SELECT teitl FROM ffilmiau ORDER BY gradd
SELECT teitl, gradd FROM ffilmiau ORDER BY gradd
SELECT enw, gradd FROM sinemau ORDER BY ffilm, gradd
SELECT s.enw, COUNT(s.ffilm) AS ffilm_count FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod GROUP BY s.cod, s.enw ORDER BY ffilm_count DESC LIMIT 1
SELECT s.enw, COUNT(s.ffilm) AS ffilm_count FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod GROUP BY s.cod, s.enw ORDER BY ffilm_count DESC LIMIT 1
SELECT s.enw, COUNT(*) AS nifer_sinemau FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod GROUP BY s.enw, s.ffilm HAVING COUNT(*) = (SELECT MAX(nifer_sinemau) FROM ( SELECT COUNT(*) AS nifer_sinemau FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod GROUP BY s.ffilm )) ORDER BY nifer_sinemau DESC LIMIT 1
SELECT s.enw, COUNT(*) AS nifer_sinemau FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod GROUP BY s.enw, s.cod HAVING COUNT(*) = (SELECT MAX(nifer) FROM (SELECT COUNT(*) AS nifer FROM sinemau)) ORDER BY nifer_sinemau DESC LIMIT 1
SELECT COUNT(*) AS nifer_ffilmiau FROM ffilmiau
SELECT ffilmiau.cod, ffilmiau.teitl, ffilmiau.gradd FROM ffilmiau WHERE ffilmiau.gradd IN (SELECT DISTINCT gradd FROM ffilmiau)
SELECT COUNT(*) FROM ffilmiau WHERE gradd IS NOT NULL
SELECT ffilmiau.cod, ffilmiau.teitl, ffilmiau.gradd FROM ffilmiau LEFT JOIN sinemau ON ffilmiau.cod = sinemau.ffilm WHERE ffilmiau.gradd IS NOT NULL AND sinemau.cod IS NULL
SELECT enw FROM sinemau WHERE ffilm IN (SELECT cod FROM ffilmiau)
SELECT enw FROM sinemau WHERE ffilm IN (SELECT cod FROM ffilmiau)
SELECT enw FROM sinemau WHERE ffilm IN (SELECT cod FROM ffilmiau)
SELECT enw FROM sinemau WHERE ffilm IS NULL
SELECT enw FROM sinemau WHERE ffilm IN (SELECT cod FROM ffilmiau WHERE gradd = 'G')
SELECT enw FROM sinemau WHERE ffilm IN (SELECT cod FROM ffilmiau WHERE gradd = 'G')
SELECT teitl FROM ffilmiau
SELECT enw FROM sinemau
SELECT DISTINCT gradd FROM ffilmiau
SELECT DISTINCT gradd FROM ffilmiau
SELECT cod, teitl FROM ffilmiau
SELECT cod, teitl FROM ffilmiau WHERE gradd IS NULL
SELECT ffilmiau.cod, ffilmiau.teitl, ffilmiau.gradd FROM ffilmiau WHERE NOT EXISTS ( SELECT 1 FROM sinemau WHERE sinemau.ffilm = ffilmiau.cod )
SELECT "enw" FROM "sinemau" WHERE "ffilm" NOT IN (SELECT "cod" FROM "ffilmiau")
SELECT c.enw AS cleient_enw FROM cleient c JOIN pecyn p ON c.rhif_cyfrif = p.derbynnydd WHERE p.llwyth IN ( SELECT ll.id_llwyth FROM llwyth ll WHERE ll.dyddiad = ( SELECT MAX(ll.dyddiad) FROM llwyth ll WHERE ll.planed = ( SELECT a_chliriad.planed FROM a_chliriad a_chliriad WHERE a_chliriad.lefel = ( SELECT cyfesurynnau FROM planed WHERE enw = 'trymaf' ) ) ) )
SELECT c.enw FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN a_chliriad ac ON l.rheolwr = ac.gweithiwr JOIN planed pl ON l.planed = pl.id_planed JOIN cleient c ON p.derbynnydd = c.rhif_cyfrif WHERE p.rhif_pecyn = (SELECT MIN(rhif_pecyn) FROM pecyn WHERE p.derbynnydd = c.rhif_cyfrif AND p.anfonwr = l.rheolwr)
SELECT SUM(pwysau) AS cyfanswm_pwysau FROM pecyn WHERE anfonwr IN (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong')
SELECT SUM(pwysau) AS cyfanswm_pwysau FROM pecyn WHERE anfonwr IN (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Leo Wong')
SELECT "swydd" FROM "gweithiwr" WHERE "enw" = 'Amy Wong'
SELECT swydd FROM gweithiwr WHERE enw = 'Amy Wong'
SELECT cyflog, swydd FROM gweithiwr WHERE enw = 'Turanga Leela'
SELECT "cyflog", "swydd" FROM "gweithiwr" WHERE "enw" = 'Turanga Leela'
SELECT AVG(cyflog) FROM gweithiwr WHERE swydd = 'intern'
SELECT AVG(cyflog) FROM gweithiwr WHERE swydd = 'intern'
SELECT lefel FROM a_chliriad WHERE gweithiwr IN (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Meddyg')
SELECT lefel FROM a_chliriad WHERE gweithiwr IN (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Meddyg')
SELECT "rhif_pecyn" FROM "pecyn" WHERE "anfonwr" IN (SELECT "id_gweithiwr" FROM "gweithiwr" WHERE "enw" = 'Leo Wong')
SELECT COUNT(*) AS rhif_pecynnau FROM pecyn WHERE anfonwr IN (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Leo Wong')
SELECT DISTINCT p.rhif_pecyn FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN a_chliriad ac ON l.rheolwr = ac.gweithiwr JOIN gweithiwr gw ON ac.gweithiwr = gw.id_gweithiwr WHERE gw.enw = 'Leo Wong' AND p.derbynnydd IS NOT NULL
SELECT DISTINCT p.rhif_pecyn FROM pecyn p JOIN cleient c ON p.derbynnydd = c.rhif_cyfrif WHERE c.enw = 'Leo Wong'
SELECT c.enw, p.rhif_pecyn, p.cynnwys, p.pwysau FROM pecyn p JOIN cleient c ON p.derbynnydd = c.rhif_cyfrif OR p.anfonwr = c.rhif_cyfrif JOIN gweithiwr gw ON p.derbynnydd = gw.id_gweithiwr OR p.anfonwr = gw.id_gweithiwr WHERE gw.enw = 'Leo Wong'
SELECT DISTINCT p.rhif_pecyn FROM pecyn p WHERE p.anfonwr IN ( SELECT c.rhif_cyfrif FROM cleient c WHERE c.enw = 'Leo Wong' ) OR p.derbynnydd IN ( SELECT c.rhif_cyfrif FROM cleient c WHERE c.enw = 'Leo Wong' )
SELECT COUNT(*) AS nifer_pecynnau FROM pecyn WHERE anfonwr IN (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Ogden Wernstrom') AND derbynnydd IN (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong')
SELECT COUNT(*) AS "Becynnau_Count" FROM pecyn WHERE anfonwr IN (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Ogden Wernstrom') AND derbynnydd IN (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong')
SELECT cynnwys FROM pecyn JOIN llwyth ON pecyn.llwyth = llwyth.id_llwyth JOIN a_chliriad ON llwyth.rheolwr = a_chliriad.gweithiwr JOIN planed ON a_chliriad.planed = planed.id_planed JOIN gweithiwr ON a_chliriad.gweithiwr = gweithiwr.id_gweithiwr JOIN cleient ON gweithiwr.id_gweithiwr = cleient.rhif_cyfrif WHERE cleient.enw = 'John Zoidfarb'
SELECT c.cynnwys FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN a_chliriad ac ON l.rheolwr = ac.gweithiwr JOIN planed pl ON l.planed = pl.id_planed JOIN gweithiwr gw ON ac.gweithiwr = gw.id_gweithiwr JOIN cleient c ON gw.enw = 'John Zoidfarb' AND c.rhif_cyfrif = gw.id_gweithiwr JOIN pecyn p2 ON p2.anfonwr = c.rhif_cyfrif
SELECT p.rhif_pecyn, p.pwysau FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN a_chliriad ac ON l.rheolwr = ac.gweithiwr JOIN gweithiwr gw ON ac.gweithiwr = gw.id_gweithiwr JOIN cleient c ON gw.enw = 'John' JOIN llwyth l2 ON l2.rheolwr = ac.gweithiwr AND l2.planed = ac.planed JOIN pecyn p2 ON p2.llwyth = l2.id_llwyth AND p2.anfonwr = c.rhif_cyfrif WHERE p.derbynnydd = c.rhif_cyfrif AND p.rhif_pecyn = p2.rhif_pecyn
SELECT p.rhif_pecyn, p.pwysau FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN a_chliriad ac ON l.rheolwr = ac.gweithiwr JOIN gweithiwr gw ON ac.gweithiwr = gw.id_gweithiwr JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE c.enw LIKE '%John%' ORDER BY l.dyddiad DESC, p.rhif_pecyn
SELECT "rhif_pecyn", "pwysau" FROM "pecyn" WHERE "pwysau" IN ( SELECT "pwysau" FROM "pecyn" ORDER BY "pwysau" ASC LIMIT 3 ) ORDER BY "rhif_pecyn" ASC
SELECT p.rhif_pecyn, p.pwysau FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth ORDER BY p.pwysau ASC LIMIT 3
SELECT c.enw, SUM(p.pwysau) AS nifer_pecynnau FROM cleient c JOIN pecyn p ON c.rhif_cyfrif = p.anfonwr GROUP BY c.rhif_cyfrif, c.enw HAVING SUM(p.pwysau) = (SELECT MAX(SUM(p.pwysau)) FROM pecyn p JOIN cleient c ON c.rhif_cyfrif = p.anfonwr)
SELECT c.enw FROM cleient c JOIN pecyn p ON c.rhif_cyfrif = p.anfonwr GROUP BY c.rhif_cyfrif, c.enw HAVING COUNT(p.rhif_pecyn) = (SELECT MAX(COUNT(r.rhif_pecyn)) FROM cleient r JOIN pecyn p2 ON r.rhif_cyfrif = p2.anfonwr GROUP BY r.rhif_cyfrif)
SELECT c.enw, SUM(p.pwysau) AS nifer_pecynnau FROM cleient c JOIN pecyn p ON c.rhif_cyfrif = p.derbynnydd GROUP BY c.rhif_cyfrif, c.enw HAVING SUM(p.pwysau) = (SELECT MIN(SUM(p.pwysau)) FROM pecyn p JOIN cleient c ON p.derbynnydd = c.rhif_cyfrif)
SELECT COUNT(*) AS nifer_leiaf_pecynnau FROM pecyn WHERE derbynnydd IN ( SELECT rhif_cyfrif FROM cleient WHERE enw = 'bwy' ) AND anfonwr NOT IN ( SELECT rhif_cyfrif FROM cleient WHERE enw = 'bwy' )
SELECT c.enw FROM cleient c JOIN pecyn p ON c.rhif_cyfrif = p.anfonwr GROUP BY c.rhif_cyfrif, c.enw HAVING COUNT(p.rhif_pecyn) > 1
SELECT c.enw FROM cleient c JOIN pecyn p ON c.rhif_cyfrif = p.anfonwr GROUP BY c.rhif_cyfrif, c.enw HAVING COUNT(p.rhif_pecyn) > 1
SELECT cyfesurynnau FROM planed WHERE enw = 'Mars'
SELECT "cyfesurynnau" FROM "planed" WHERE "enw" = 'Mars'
SELECT p.enw, p.cyfesurynnau FROM planed p ORDER BY p.enw
SELECT p.enw, p.cyfesurynnau FROM planed p ORDER BY p.enw
SELECT DISTINCT p.id_llwyth FROM llwyth l JOIN gweithiwr g ON l.rheolwr = g.id_gweithiwr WHERE g.enw = 'Phillip J. Fry'
SELECT p.id_llwyth FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN a_chliriad ac ON l.rheolwr = ac.gweithiwr JOIN gweithiwr gw ON ac.gweithiwr = gw.id_gweithiwr WHERE gw.enw = 'Phillip J Fry' AND p.anfonwr IN (SELECT rhif_cyfrif FROM cleient)
SELECT DISTINCT llwyth.dyddiad FROM llwyth
SELECT DISTINCT "dyddiad" FROM "llwyth"
SELECT DISTINCT p.id_planed FROM llwyth l JOIN a_chliriad a ON l.planed = a.planed JOIN planed p ON a.planed = p.id_planed WHERE p.enw = 'Mars'
SELECT MAX("id_llwyth") FROM "pecyn" WHERE "cynnwys" LIKE '%Mars%'
SELECT DISTINCT p.id_llwyth FROM llwyth l JOIN a_chliriad a ON l.planed = a.planed JOIN planed p ON a.planed = p.id_planed JOIN gweithiwr g ON l.rheolwr = g.id_gweithiwr WHERE p.enw = 'Mars' AND g.enw = 'Turanga Leela'
SELECT DISTINCT p.id_planed FROM llwyth l JOIN a_chliriad a ON l.id_llwyth = a.llwyth JOIN planed p ON a.planed = p.id_planed JOIN gweithiwr g ON l.rheolwr = g.id_gweithiwr WHERE g.enw = 'Turanga Leela' AND l.dyddiad > '1999-01-01'
SELECT DISTINCT p.id_llwyth FROM llwyth l JOIN a_chliriad a ON l.planed = a.planed JOIN planed p ON a.planed = p.id_planed WHERE l.rheolwr IN (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Turanga Leela') OR EXISTS ( SELECT 1 FROM llwyth l2 JOIN a_chliriad a2 ON l2.planed = a2.planed JOIN planed p2 ON a2.planed = p2.id_planed WHERE l2.dyddiad <= (SELECT MAX(dyddiad) FROM llwyth) AND l2.rheolwr IN (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Turanga Leela') AND l.id_llwyth != l2.id_llwyth )
SELECT DISTINCT p.llwyth AS id_llwyth FROM a_chliriad a JOIN planed p ON a.planed = p.id_planed JOIN llwyth ll ON p.id_planed = ll.planed JOIN gweithiwr w ON ll.rheolwr = w.id_gweithiwr WHERE w.enw = 'Turanga Leela' AND ll.dyddiad LIKE '%Mars%'
SELECT p.enw, SUM(pe.pwysau) AS cyfanswm_llwythi FROM planed p LEFT JOIN llwyth l ON p.id_planed = l.planed LEFT JOIN pecyn pe ON l.id_llwyth = pe.llwyth GROUP BY p.enw
SELECT p.enw, COUNT(l.id_llwyth) AS "brosiects" FROM planed p LEFT JOIN llwyth l ON p.id_planed = l.planed GROUP BY p.enw
SELECT p.enw FROM planed p JOIN a_chliriad ac ON p.id_planed = ac.planed JOIN llwyth l ON ac.gweithiwr = l.rheolwr AND ac.planed = l.planed GROUP BY p.enw, p.id_planed HAVING COUNT(l.id_llwyth) = (SELECT MAX(COUNT(l2.id_llwyth)) FROM planed p2 JOIN llwyth l2 ON ac2.planed = l2.planed AND ac2.gweithiwr = l2.rheolwr)
SELECT p.enw FROM planed p JOIN llwyth l ON p.id_planed = l.planed JOIN a_chliriad ac ON p.id_planed = ac.planed GROUP BY p.id_planed, p.enw HAVING SUM(ac.lefel) = (SELECT MAX(SUM(ac.lefel)) FROM a_chliriad ac JOIN llwyth l ON ac.planed = l.planed)
SELECT g.enw, COUNT(l.id_llwyth) AS nifer_llwythi FROM gweithiwr g JOIN llwyth l ON g.id_gweithiwr = l.rheolwr GROUP BY g.id_gweithiwr, g.enw ORDER BY COUNT(l.id_llwyth) DESC
SELECT COUNT(DISTINCT ll.id_llwyth) AS nifer_llwythi, g.enw FROM gweithiwr g JOIN llwyth ll ON g.id_gweithiwr = ll.rheolwr GROUP BY g.id_gweithiwr, g.enw ORDER BY g.enw
SELECT SUM(pwysau) AS cyfanswm_pwysau FROM pecyn WHERE llwyth IN ( SELECT id_llwyth FROM llwyth WHERE rheolwr = ( SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Mars' ) )
SELECT SUM(pwysau) AS cyfanswm_pwysau FROM pecyn WHERE anfonwr IN (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Mars')
SELECT p.enw, SUM(p.pwysau) AS cyfanswm_pwysau FROM planed p LEFT JOIN pecyn pe ON p.id_planed = pe.llwyth GROUP BY p.id_planed, p.enw ORDER BY p.enw
SELECT p.enw, SUM(p.pwysau) AS cyfanswm_pwysau FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN planed pl ON l.planed = pl.id_planed GROUP BY p.enw
SELECT p.enw FROM planed p JOIN llwyth l ON p.id_planed = l.planed JOIN pecyn pe ON l.id_llwyth = pe.llwyth WHERE SUM(pe.pwysau) > 30 GROUP BY p.id_planed, p.enw HAVING SUM(pe.pwysau) > 30
SELECT p.enw FROM planed p JOIN llwyth l ON p.id_planed = l.planed JOIN pecyn pe ON l.id_llwyth = pe.llwyth WHERE SUM(pe.pwysau) > 30 GROUP BY p.id_planed, p.enw HAVING COUNT(DISTINCT pe.llwyth) > 0
SELECT p.rhif_pecyn FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN planed pl ON l.planed = pl.id_planed JOIN a_chliriad ac ON pl.id_planed = ac.planed JOIN gweithiwr gw ON ac.gweithiwr = gw.id_gweithiwr WHERE l.dyddiad BETWEEN DATE('now', '-1 month') AND DATE('now') AND gw.enw = 'Zapp Brannigan' AND pl.enw = 'Omicron Persei 8'
SELECT COUNT("rhif_pecyn") AS rhif_pecynnau FROM "pecyn" WHERE "anfonwr" = (SELECT "id_gweithiwr" FROM "gweithiwr" WHERE "enw" = 'Zapp Brannigan') AND "llwyth" = (SELECT "id_llwyth" FROM "llwyth" WHERE "dyddiad" = '2023-12-08')
SELECT DISTINCT p.rhif_pecyn FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN planed pl ON l.planed = pl.id_planed JOIN a_chliriad ac ON pl.id_planed = ac.planed JOIN gweithiwr gw ON ac.gweithiwr = gw.id_gweithiwr WHERE pl.enw = 'Omicron Persei 8' OR gw.enw = 'Zapp Brannigan'
SELECT COUNT(*) AS rhif_pecynnau FROM pecyn WHERE llwyth IN ( SELECT id_llwyth FROM llwyth WHERE planed = ( SELECT id_planed FROM planed WHERE enw = 'Omicron Persei 8' ) ) OR anfonwr IN ( SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Zapp Brannigan' )
SELECT "rhif_pecyn", "pwysau" FROM "pecyn" WHERE "pwysau" BETWEEN 10 AND 30
SELECT rhif_pecyn, pysau FROM pecyn WHERE llwyth IN ( SELECT id_llwyth FROM llwyth WHERE rheolwr IN (SELECT id_gweithiwr FROM gweithiwr WHERE cyflog BETWEEN 10 AND 30) ) AND rhif_pecyn BETWEEN 10 AND 30
SELECT g.enw FROM gweithiwr g LEFT JOIN a_chliriad a ON g.id_gweithiwr = a.gweithiwr WHERE a.gweithiwr IS NULL
SELECT g.enw FROM gweithiwr g LEFT JOIN a_chliriad a ON g.id_gweithiwr = a.gweithiwr WHERE a.gweithiwr IS NULL
SELECT g.enw FROM gweithiwr g JOIN a_chliriad a ON g.id_gweithiwr = a.gweithiwr WHERE a.planed IN ( SELECT p.id_planed FROM planed p JOIN llwyth l ON p.id_planed = l.planed WHERE l.id_llwyth IN ( SELECT llwyth.id_llwyth FROM llwyth WHERE llwyth.dyddiad BETWEEN '2023-11-01' AND '2023-11-30' -- Omega III (mawrth 2024) ) )
SELECT g.enw FROM gweithiwr g JOIN a_chliriad a ON g.id_gweithiwr = a.gweithiwr WHERE a.planed IN ( SELECT p.id_planed FROM planed p WHERE p.enw = 'Omega III' )
SELECT p.enw FROM planed p JOIN a_chliriad ac ON p.id_planed = ac.planed JOIN gweithiwr gw ON ac.gweithiwr = gw.id_gweithiwr WHERE gw.id_gweithiwr IN ( SELECT DISTINCT a_chliriad.gweithiwr FROM a_chliriad GROUP BY a_chliriad.gweithiwr HAVING COUNT(DISTINCT a_chliriad.planed) = 1 )
SELECT p.enw FROM planed p JOIN a_chliriad ac ON p.id_planed = ac.planed JOIN gweithiwr gw ON ac.gweithiwr = gw.id_gweithiwr JOIN llwyth l ON gw.id_gweithiwr = l.rheolwr JOIN pecyn pe ON l.id_llwyth = pe.llwyth GROUP BY p.enw HAVING COUNT(DISTINCT ac.gweithiwr) = 1
SELECT g.enw FROM gweithiwr g WHERE g.cyflog BETWEEN 5000 AND 10000
SELECT g.enw FROM gweithiwr g WHERE g.cyflog BETWEEN 5000 AND 10000
SELECT g.enw FROM gweithiwr g WHERE g.cyflog > ( SELECT AVG(cyflog) FROM gweithiwr ) AND g.cyflog > 5000
SELECT g.enw FROM gweithiwr g WHERE g.cyflog > (SELECT AVG(cyflog) FROM gweithiwr) OR g.cyflog > 5000
SELECT COUNT(*) FROM gweithiwr WHERE id_gweithiwr NOT IN (SELECT gweithiwr FROM a_chliriad)
SELECT COUNT(*) FROM gweithiwr WHERE id_gweithiwr NOT IN (SELECT gweithiwr FROM a_chliriad)
SELECT COUNT(*) FROM gem
SELECT COUNT(*) FROM gem
SELECT g.teitl, g.datblygwyr FROM gem g JOIN (SELECT id_gem, MAX(unedau_a_werthwyd_mewn_miliynau) as max_value FROM gem GROUP BY id_gem) ranked ON g.id_gem = ranked.id_gem WHERE g.unedau_a_werthwyd_mewn_miliynau = ranked.max_value ORDER BY g.unedau_a_werthwyd_mewn_miliynau DESC
SELECT g.teitl, g.datblygwyr FROM gem g ORDER BY g.unedau_a_werthwyd_mewn_miliynau DESC
SELECT AVG("unedau_a_werthwyd_mewn_miliynau") AS cyfartaledd_unedau FROM "gem" WHERE "masnachfraint" LIKE '%Nintendo%' AND "dyddiad_rhyddhau" IS NULL
SELECT AVG("unedau_a_werthwyd_mewn_miliynau") AS cyfartalog_unedau FROM "gem" WHERE "masnachfraint" LIKE '%Nintendo%'
SELECT "enw_platfform", "ardal_farchnad" FROM "platfform"
SELECT p.enw_platfform, p.ardal_farchnad FROM platfform p JOIN gem g ON p.id_platfform = g.id_platfform WHERE g.unedau_a_werthwyd_mewn_miliynau > 0
SELECT p.id_platfform, p.enw_platfform FROM platfform p WHERE p.safle_lawrlwytho = 1
SELECT id_platfform, enw_platfform FROM platfform WHERE safle_lawrlwytho = 1
SELECT MAX(safle_lawrlwytho) AS gwerth_uchaf, MIN(safle_lawrlwytho) AS gwerth_isaf FROM platfform
SELECT MAX(c.chwaraewr.safler_flwyddyn) AS uchaf, MIN(c.chwaraewr.safler_flwyddyn) AS isaf FROM chwaraewr_gem c JOIN chwaraewr ON c.id_chwaraewr = chwaraewr.id_chwaraewr GROUP BY c.id_chwaraewr
SELECT COUNT(DISTINCT c.id_chwaraewr) AS "Faint o chwaraewr" FROM chwaraewr c WHERE c.safler_flwyddyn < 3
SELECT COUNT(*) AS nifer_chwaraewyr FROM chwaraewr WHERE safler_flwyddyn > 3
SELECT c.enw_chwaraewr FROM chwaraewr c JOIN chwaraewr_gem cg ON c.id_chwaraewr = cg.id_chwaraewr JOIN gem g ON cg.id_gem = g.id_gem ORDER BY g.dyddiad_rhyddhau
SELECT DISTINCT c.enw_chwaraewr FROM chwaraewr c JOIN chwaraewr_gem cg ON c.id_chwaraewr = cg.id_chwaraewr JOIN gem g ON cg.id_gem = g.id_gem ORDER BY g.ardal_farchnad
SELECT c.enw_chwaraewr, c.coleg FROM chwaraewr c JOIN chwaraewr_gem cg ON c.id_chwaraewr = cg.id_chwaraewr JOIN gem g ON cg.id_gem = g.id_gem JOIN platfform p ON g.id_platfform = p.id_platfform WHERE c.safler_flwyddyn = c.safle ORDER BY c.safle
SELECT c.enw_chwaraewr, c.coleg FROM chwaraewr c JOIN chwaraewr_gem cg ON c.id_chwaraewr = cg.id_chwaraewr JOIN gem g ON cg.id_gem = g.id_gem JOIN platfform p ON g.id_platfform = p.id_platfform ORDER BY c.safler_flwyddyn, c.safle
SELECT c.enw_chwaraewr, c.safle FROM chwaraewr_gem g JOIN gem g ON g.id_gem = g.id_gem JOIN chwaraewr c ON g.id_chwaraewr = c.id_chwaraewr WHERE g.masnachfraint = 'Byd Super Mario'
SELECT c.enw_chwaraewr, c.safle FROM chwaraewr_gem g JOIN gem gem ON g.id_gem = gem.id_gem JOIN chwaraewr c ON g.id_chwaraewr = c.id_chwaraewr WHERE gem.teitl = 'Byd Super Mario'
SELECT DISTINCT datblygwyr FROM gem JOIN chwaraewr_gem ON gem.id_gem = chwaraewr_gem.id_gem JOIN chwaraewr ON chwaraewr_gem.id_chwaraewr = chwaraewr.id_chwaraewr WHERE chwaraewr.coleg = 'Auburn'
SELECT DISTINCT g.datblygwyr FROM gem g JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.coleg = 'Auburn'
SELECT SUM("unedau_a_werthwyd_mewn_miliynau") AS cyfartalog_unedau FROM "gem" JOIN "chwaraewr_gem" ON "gem"."id_gem" = "chwaraewr_gem"."id_gem" JOIN "chwaraewr" ON "chwaraewr_gem"."id_chwaraewr" = "chwaraewr"."id_chwaraewr" WHERE "chwaraewr"."safle" = 'Gard'
SELECT AVG("unedau_a_werthwyd_mewn_miliynau") AS cyfartalog_unedau FROM "gem" JOIN "chwaraewr_gem" ON "gem"."id_gem" = "chwaraewr_gem"."id_gem" JOIN "chwaraewr" ON "chwaraewr_gem"."id_chwaraewr" = "chwaraewr"."id_chwaraewr" WHERE "chwaraewr"."safle" = 'Gard'
SELECT g.teitl, p.enw_platfform FROM gem g JOIN platfform p ON g.id_platfform = p.id_platfform
SELECT g.teitl, p.enw_platfform FROM gem g JOIN platfform p ON g.id_platfform = p.id_platfform
SELECT g.teitl FROM gem g JOIN platfform p ON g.id_platfform = p.id_platfform WHERE p.ardal_farchnad IN ('Asia', 'UDA')
SELECT g.teitl FROM gem g JOIN platfform p ON g.id_platfform = p.id_platfform WHERE p.ardal_farchnad IN ('Asia', 'UDA') ORDER BY g.teitl
SELECT g.masnachfraint, SUM(g.unedau_a_werthwyd_mewn_miliynau) AS nifer_gemau FROM gem g GROUP BY g.masnachfraint
SELECT COUNT(*) AS num_gems_per_copyright FROM gem GROUP BY masnachfraint ORDER BY num_gems_per_copyright DESC
SELECT g.masnachfraint FROM gem g JOIN (SELECT id_gem, COUNT(*) as gem_count FROM gem GROUP BY id_gem ORDER BY gem_count DESC LIMIT 1) top_gems ON g.id_gem = top_gems.id_gem
SELECT g.masnachfraint FROM gem g JOIN ( SELECT id_gem, COUNT(*) as gem_count FROM chwaraewr_gem GROUP BY id_gem ) c ON g.id_gem = c.id_gem WHERE c.gem_count = (SELECT MAX(gem_count) FROM ( SELECT COUNT(*) as gem_count FROM chwaraewr_gem GROUP BY id_gem ))
SELECT DISTINCT g.masnachfraint FROM gem g JOIN (SELECT id_gem FROM gem GROUP BY id_gem HAVING COUNT(*) >= 2) g_counts ON g.id_gem = g_counts.id_gem
SELECT DISTINCT g.masnachfraint FROM gem g JOIN ( SELECT id_gem FROM gem GROUP BY id_gem HAVING COUNT(*) > 1 ) g_counts ON g.id_gem = g_counts.id_gem
SELECT DISTINCT c.enw_chwaraewr FROM chwaraewr c LEFT JOIN chwaraewr_gem cg ON c.id_chwaraewr = cg.id_chwaraewr WHERE cg.id_chwaraewr IS NULL
SELECT DISTINCT c.enw_chwaraewr FROM chwaraewr c LEFT JOIN chwaraewr_gem cg ON c.id_chwaraewr = cg.id_chwaraewr WHERE cg.id_chwaraewr IS NULL
SELECT g.teitl FROM gem g JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.coleg IN ('Oklahoma', 'Auburn')
SELECT g.teitl FROM gem g JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.coleg IN ('Oklahoma', 'Auburn') GROUP BY g.id_gem, g.teitl
SELECT DISTINCT masnachfraint FROM gem
SELECT DISTINCT masnachfraint FROM gem
SELECT g.teitl FROM gem g LEFT JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem LEFT JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.safle = 'Gard' AND cg.a_ywn_weithredol IS NULL
SELECT g.teitl FROM gem g LEFT JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem LEFT JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr LEFT JOIN platfform p ON c.safle = p.ardal_farchnad AND p.id_platfform = c.id_chwaraewr WHERE cg.a_ywn_weithredol IS NULL AND p.ardal_farchnad = 'Gard'
SELECT g.enw FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg WHERE l.elw_blynyddol_biliwn > 0 ORDER BY g.enw ASC
SELECT g.enw FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg WHERE l.id_gwasg IN ( SELECT id_gwasg FROM llyfr GROUP BY id_gwasg HAVING SUM(CASE WHEN swm_gwerthiant LIKE '%blynyddol%' THEN 1 ELSE 0 END) > 0 ) ORDER BY g.elw_blynyddol_biliwn DESC
SELECT DISTINCT g.enw FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg WHERE g.elw_misol_biliwn IS NULL OR g.elw_blynyddol_biliwn > 15 OR (g.elw_misol_biliwn IS NULL AND g.elw_blynyddol_biliwn > 1)
SELECT g.enw FROM gwasg g WHERE g.elw_blynyddol_biliwn > 15000000 OR g.elw_misol_biliwn > 1000000
SELECT MAX("elw_blynyddol_biliwn") AS elw_uchaf_blwyddyn FROM gwasg
SELECT g.id_gwasg, ROUND(AVG(g.elw_blynyddol_biliwn), 2) AS elw_blynyddol_cyfartalog, MAX(g.elw_blynyddol_biliwn) AS elw_blynyddol_uchaf FROM gwasg g GROUP BY g.id_gwasg ORDER BY elw_blynyddol_uchaf DESC
SELECT awdur.enw FROM awdur JOIN llyfr ON awdur.id_awdur = llyfr.id_awdur WHERE llyfr.id_gwasg IN ( SELECT id_gwasg FROM gwasg WHERE elw_misol_biliwn = (SELECT MAX(elw_misol_biliwn) FROM gwasg) ) LIMIT 1
SELECT enw FROM gwasg WHERE elw_misol_biliwn = (SELECT MAX(elw_misol_biliwn) FROM gwasg)
SELECT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur WHERE l.id_gwasg IN ( SELECT id_gwasg FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1 UNION ALL SELECT id_gwasg FROM gwasg ORDER BY elw_misol_biliwn ASC LIMIT 1 )
SELECT g.enw FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg WHERE l.id_gwasg IN ( SELECT id_gwasg FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1 UNION ALL SELECT id_gwasg FROM gwasg ORDER BY elw_misol_biliwn ASC LIMIT 1 )
SELECT a.id_awdur, a.enw, a.oedran FROM awdur a WHERE a.oedran < 30
SELECT COUNT(*) FROM awdur WHERE oedran < 30
SELECT AVG(awdur.oedran) AS cyfartalog_oedran FROM awdur
SELECT a.rhyw, AVG(a.oedran) AS cyfartalog_oedran FROM awdur a GROUP BY a.rhyw, a.oedran ORDER BY a.rhyw
SELECT COUNT(DISTINCT a.id_awdur) AS nifer_awduron FROM awdur a WHERE a.oedran > 30
SELECT a.enw FROM awdur a WHERE a.oedran > 30
SELECT teitl, dyddiad_rhyddhau FROM llyfr ORDER BY CAST(dyddiad_rhyddhau AS INTEGER) DESC
SELECT teitl FROM llyfr ORDER BY dyddiad_rhyddhau
SELECT COUNT(*) AS nifer_llyfrau, cyfres_lyfrau FROM llyfr GROUP BY cyfres_lyfrau
SELECT l.cyfres_lyfrau, COUNT(l.id_llyfr) AS cyfrifon FROM llyfr l GROUP BY l.cyfres_lyfrau ORDER BY cyfrifon DESC
SELECT l.teitl, l.dyddiad_rhyddhau FROM llyfr l JOIN gwasg g ON l.id_gwasg = g.id_gwasg WHERE l.swm_gwerthiant = 'gwerthiant gorau' ORDER BY l.id_llyfr LIMIT 5
SELECT l.teitl, l.dyddiad_rhyddhau FROM llyfr l JOIN gwasg g ON l.id_gwasg = g.id_gwasg ORDER BY l.swm_gwerthiant ASC LIMIT 5
SELECT l.teitl, l.cyfres_lyfrau FROM llyfr l WHERE l.swm_gwerthiant LIKE '%1000%' AND l.swm_gwerthiant LIKE '%500%' AND ( (l.swm_gwerthiant LIKE '%1000%' AND l.swm_gwerthiant NOT LIKE '%500%') OR (l.swm_gwerthiant NOT LIKE '%1000%' AND l.swm_gwerthiant LIKE '%500%') )
SELECT l.teitl, l.cyfres_lyfrau, l.swm_gwerthiant FROM llyfr l WHERE l.swm_gwerthiant NOT IN ( SELECT l2.swm_gwerthiant FROM llyfr l2 WHERE l2.swm_gwerthiant <= 500 ) AND l.swm_gwerthiant > 1000
SELECT a.enw FROM awdur a WHERE a.id_awdur IN ( SELECT l.id_awdur FROM llyfr l WHERE l.cyfres_lyfrau IN ('MM', 'LT') )
SELECT awdur.enw FROM awdur JOIN llyfr ON awdur.id_awdur = llyfr.id_awdur WHERE llyfr.cyfres_lyfrau IN ('MM', 'LT')
SELECT a.enw, a.oedran FROM awdur a WHERE NOT EXISTS ( SELECT 1 FROM llyfr l WHERE l.id_awdur = a.id_awdur )
SELECT awdur.enw FROM awdur WHERE NOT EXISTS ( SELECT 1 FROM llyfr WHERE llyfr.id_awdur = awdur.id_awdur )
SELECT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur GROUP BY a.id_awdur, a.enw HAVING COUNT(l.id_llyfr) > 1
SELECT DISTINCT awdur.enw FROM awdur JOIN llyfr ON awdur.id_awdur = llyfr.id_awdur WHERE awdur.id_awdur IN ( SELECT id_awdur FROM llyfr GROUP BY id_awdur HAVING COUNT(*) > 1 )
SELECT l.teitl, a.enw AS enw_awdur, g.enw AS enw_cyhoeddwr FROM llyfr l JOIN awdur a ON l.id_awdur = a.id_awdur JOIN gwasg g ON l.id_gwasg = g.id_gwasg ORDER BY l.swm_gwerthiant ASC LIMIT 3
SELECT l.teitl, a.enw AS awdur_enw, g.enw AS gwasg_enw FROM llyfr l JOIN awdur a ON l.id_awdur = a.id_awdur JOIN gwasg g ON l.id_gwasg = g.id_gwasg ORDER BY l.swm_gwerthiant ASC LIMIT 3
SELECT g.enw, SUM(l.swm_gwerthiant) AS cyfanswm_swm_gwerthiant FROM gwasg g LEFT JOIN llyfr l ON g.id_gwasg = l.id_gwasg GROUP BY g.id_gwasg, g.enw ORDER BY g.enw
SELECT g.enw, SUM(l.swm_gwerthiant) AS swm_cyfanswm FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg GROUP BY g.id_gwasg, g.enw ORDER BY g.enw
SELECT g.enw AS enw_gyda_gwasg, COUNT(l.id_llyfr) AS nifer_llyfrau FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg WHERE l.swm_gwerthiant LIKE '%1000%' GROUP BY g.id_gwasg, g.enw HAVING COUNT(l.id_llyfr) > 1000
SELECT g.enw AS gwasg_name, COUNT(l.id_llyfr) AS nifer_llyfrau FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg WHERE l.swm_gwerthiant > '1000' GROUP BY g.id_gwasg, g.enw
SELECT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur WHERE l.swm_gwerthiant = 'gwerthu orau'
SELECT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur WHERE l.swm_gwerthiant = ( SELECT MAX(swm_gwerthiant) FROM llyfr WHERE swm_gwerthiant IS NOT NULL )
SELECT a.enw, a.rhyw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur GROUP BY a.id_awdur, a.enw, a.rhyw HAVING COUNT(l.id_llyfr) = ( SELECT MAX(COUNT(l2.id_llyfr)) FROM llyfr l2 JOIN awdur a2 ON l2.id_awdur = a2.id_awdur )
SELECT a.enw, a.rhyw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur WHERE l.cyfres_lyfrau IN ( SELECT DISTINCT cyfres_lyfrau FROM llyfr GROUP BY cyfres_lyfrau ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT a.enw FROM awdur a LEFT JOIN llyfr l ON a.id_awdur = l.id_awdur LEFT JOIN gwasg g ON l.id_gwasg = g.id_gwasg WHERE g.enw = 'Accor' AND l.id_llyfr IS NULL
SELECT awdur.enw FROM awdur JOIN llyfr ON awdur.id_awdur = llyfr.id_awdur WHERE llyfr.id_gwasg IN ( SELECT id_gwasg FROM gwasg WHERE enw = 'Accor' )
SELECT g.enw, g.elw_blynyddol_biliwn FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg GROUP BY g.id_gwasg, g.enw HAVING COUNT(l.id_llyfr) > 2
SELECT g.enw, l.swm_gwerthiant FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg WHERE l.cyfres_lyfrau LIKE '%2%' GROUP BY g.id_gwasg, g.enw HAVING COUNT(l.id_llyfr) > 2 ORDER BY g.elw_blynyddol_biliwn DESC
SELECT awduron.enw_awdur FROM awduron JOIN staff_mewn_prosesau ON staff_mewn_prosesau.id_dogfen = staff_mewn_prosesau.id_dogfen WHERE staff_mewn_prosesau.id_staff IS NOT NULL
SELECT enw_awdur AS enwau_awduron FROM awduron
SELECT awduron.enw_awdur, awduron.manylion_eraill FROM awduron
SELECT manylion_eraill FROM awduron WHERE enw_awdur = 'Addison Denesik'
SELECT COUNT(*) AS nifer_dogfennau FROM dogfennau
SELECT awduron.enw_awdur FROM dogfennau JOIN awduron ON dogfennau.enw_awdur = awduron.enw_awdur WHERE dogfennau.id_dogfen = 4
SELECT awduron.enw_awdur FROM awduron JOIN dogfennau ON dogfennau.enw_awdur = awduron.enw_awdur WHERE dogfennau.enw_dogfen = 'Teithio i Frasil'
SELECT enw_dogfen FROM dogfennau WHERE enw_awdur = 'Era Kerluke'
SELECT enw_dogfen, disgrifiad_dogfen FROM dogfennau
SELECT id_dogfen, enw_dogfen FROM dogfennau WHERE enw_awdur = 'Bianka Cummings'
SELECT awduron.enw_awdur, awduron.manylion_eraill FROM dogfennau JOIN awduron ON dogfennau.enw_awdur = awduron.enw_awdur WHERE dogfennau.enw_dogfen = 'Teithio i Tsieina'
SELECT awduron.enw_awdur, COUNT(dogfennau.id_dogfen) AS nifer_dogfennau FROM awduron LEFT JOIN dogfennau ON awduron.enw_awdur = dogfennau.enw_awdur GROUP BY awduron.enw_awdur
SELECT awduron.enw_awdur FROM awduron JOIN dogfennau ON awduron.enw_awdur = dogfennau.enw_awdur GROUP BY awduron.enw_awdur HAVING COUNT(dogfennau.id_dogfen) = (SELECT MAX(COUNT(id_dogfen)) FROM dogfennau GROUP BY awduron.enw_awdur)
SELECT awduron.enw_awdur FROM awduron JOIN dogfennau ON awduron.enw_awdur = dogfennau.enw_awdur GROUP BY awduron.enw_awdur HAVING COUNT(dogfennau.id_dogfen) >= 2
SELECT "enw_proses", "disgrifiad_proses" FROM "prosesau_busnes"
SELECT id_proses_nesaf, enw_proses, disgrifiad_proses FROM prosesau_busnes WHERE id_proses = 9
SELECT enw_proses FROM prosesau_busnes WHERE id_proses_nesaf = ( SELECT id_proses FROM prosesau_busnes WHERE id_proses = 9 LIMIT 1 )
SELECT COUNT(*) AS nifer_canlyniadau FROM canlyniadau_proses
SELECT cod_canlyniad_proses, disgrifiad_canlyniad_proses FROM canlyniadau_proses
SELECT disgrifiad_canlyniad_proses FROM canlyniadau_proses WHERE cod_canlyniad_proses = 'gweithio'
SELECT COUNT(DISTINCT "cod_statws_proses") AS nifer_statws_proses FROM "statws_proses"
SELECT cod_statws_proses, disgrifiad_statws_proses FROM statws_proses
SELECT disgrifiad_statws_proses FROM statws_proses WHERE cod_statws_proses = 'ct'
SELECT s.id_staff, s.manylion_staff FROM staff s JOIN staff_mewn_prosesau sm ON s.id_staff = sm.id_staff WHERE sm.dyddiad_o IS NOT NULL
SELECT id_staff, manylion_staff FROM staff
SELECT s.manylion_staff, a.manylion_eraill, p.enw_proses, pd.disgrifiad_proses, ps.cod_statws_proses, st.disgrifiad_statws_proses, r.cod_rol_staff, rc.disgrifiad_rol_staff FROM staff s JOIN staff_mewn_prosesau sm ON s.id_staff = sm.id_staff JOIN awduron a ON sm.id_dogfen = pd.id_dogfen JOIN dogfennau pd ON pd.enw_awdur = a.enw_awdur JOIN procesau_busnes p ON sm.id_proses = p.id_proses JOIN procesau_dogfennau pdog ON pdog.id_dogfen = sm.id_dogfen JOIN statws_proses ps ON pdog.cod_statws_proses = ps.cod_statws_proses JOIN canlyniadau_proses cp ON pdog.cod_canlyniad_proses = cp.cod_can
SELECT COUNT(DISTINCT cod_rol_staff) AS nifer_rolau_staff FROM rolau_staff_cyfeirio
SELECT cod_rol_staff, disgrifiad_rol_staff FROM rolau_staff_cyfeirio
SELECT disgrifiad_rol_staff FROM rolau_staff_cyfeirio WHERE cod_rol_staff = 'HR'
SELECT enw_dogfen FROM dogfennau WHERE id_proses IS NOT NULL
SELECT DISTINCT p.id_proses FROM prosesau_dogfennau pd JOIN prosesau_busnes p ON pd.id_proses = p.id_proses
SELECT id_dogfen FROM dogfennau WHERE id_proses IS NULL
SELECT id_proses FROM prosesau_busnes WHERE id_proses_nesaf IS NULL
SELECT d.disgrifiad_dogfen, ppr.cod_canlyniad_proses, ppr.cod_statws_proses, cpr.disgrifiad_canlyniad_proses, spr.disgrifiad_statws_proses FROM dogfennau d JOIN procesau_dogfennau ppr ON d.id_dogfen = ppr.id_dogfen JOIN canlyniadau_proses cpr ON ppr.cod_canlyniad_proses = cpr.cod_canlyniad_proses JOIN statws_proses spr ON ppr.cod_statws_proses = spr.cod_statws_proses WHERE d.id_dogfen = 0
SELECT enw_proses FROM procesau_busnes WHERE EXISTS ( SELECT 1 FROM procesau_dogfennau pd JOIN dogfennau d ON pd.id_dogfen = d.id_dogfen WHERE d.enw_dogfen = 'Teithio i Frasil' AND pd.id_proses = procesau_busnes.id_proses )
SELECT p.id_proses, COUNT(pd.id_dogfen) AS nifer_dogfennau FROM prosesau_busnes p LEFT JOIN prosesau_dogfennau pd ON p.id_proses = pd.id_proses GROUP BY p.id_proses ORDER BY p.id_proses
SELECT s.id_staff, rs.cod_rol_staff, s.manylion_staff FROM staff s JOIN staff_mewn_prosesau sm ON s.id_staff = sm.id_staff JOIN procesau_dogfennau pd ON sm.id_dogfen = pd.id_dogfen JOIN procesau_busnes pb ON pd.id_proses = pb.id_proses WHERE pd.id_dogfen = 0 AND pb.id_proses = 9
SELECT s.id_staff, COUNT(pd.id_dogfen) AS nifer_prosesau_dogfennau FROM staff s LEFT JOIN staff_mewn_prosesau sm ON s.id_staff = sm.id_staff LEFT JOIN procesau_dogfennau pd ON sm.id_dogfen = pd.id_dogfen GROUP BY s.id_staff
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
SELECT a.id_asiantaeth, COUNT(c.id_cleient) AS cleientiaid_count FROM asiantaethau a LEFT JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth GROUP BY a.id_asiantaeth
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth GROUP BY a.id_asiantaeth, a.manylion_asiantaeth HAVING COUNT(c.id_cleient) = (SELECT MAX(COUNT(id_cleient)) FROM cleientiaid)
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth GROUP BY a.id_asiantaeth, a.manylion_asiantaeth HAVING COUNT(c.id_cleient) = (SELECT MAX(COUNT(id_cleient)) FROM cleientiaid)
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth GROUP BY a.id_asiantaeth, a.manylion_asiantaeth HAVING COUNT(c.id_cleient) >= 2
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth GROUP BY a.id_asiantaeth HAVING COUNT(c.id_cleient) >= 2
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth WHERE EXISTS (SELECT 1 FROM cleientiaid c2 WHERE c2.manylion_cleient = 'Mac' AND c2.id_asiantaeth = a.id_asiantaeth)
SELECT a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth WHERE c.manylion_cleient LIKE '%Mac%'
SELECT c.id_cleient, c.manylion_cleient, a.manylion_asiantaeth FROM cleientiaid c JOIN asiantaethau a ON c.id_asiantaeth = a.id_asiantaeth
SELECT c.manylion_cleient, a.manylion_asiantaeth FROM cleientiaid c JOIN asiantaethau a ON c.id_asiantaeth = a.id_asiantaeth
SELECT cod_sic, COUNT(*) AS nifer_cleientiaid FROM cleientiaid GROUP BY cod_sic
SELECT COUNT(DISTINCT c.id_cleient), c.cod_sic FROM cleientiaid c GROUP BY c.cod_sic
SELECT c.id_cleient, c.manylion_cleient FROM cleientiaid c WHERE c.cod_sic = 'Gwael'
SELECT c.id_cleient, c.manylion_cleient FROM cleientiaid c WHERE c.cod_sic = 'Gwael'
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth WHERE c.id_asiantaeth IS NOT NULL
SELECT a.id_asiantaeth FROM asiantaethau a LEFT JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth WHERE c.id_cleient IS NULL
SELECT a.id_asiantaeth FROM asiantaethau a LEFT JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth WHERE c.id_cleient IS NULL
SELECT COUNT("id_anfoneb") AS "Number_of_calls" FROM "anfonebau"
SELECT COUNT(*) FROM anfonebau
SELECT a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb FROM anfonebau a
SELECT a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb FROM anfonebau a
SELECT c.id_cleient, COUNT(a.id_anfoneb) AS nifer_anfonebau FROM cleientiaid c LEFT JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient
SELECT COUNT("id_anfoneb") AS num_anfonebau_per_cleient, "id_cleient" FROM "anfonebau" GROUP BY "id_cleient"
SELECT c.id_cleient, c.manylion_cleient FROM cleientiaid c JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient, c.manylion_cleient HAVING COUNT(a.id_cleient) = ( SELECT MAX(COUNT(*) FROM cleientiaid c2 JOIN anfonebau a2 ON c2.id_cleient = a2.id_cleient ) ORDER BY COUNT(a.id_cleient) DESC LIMIT 1
SELECT c.id_cleient, c.manylion_cleient FROM cleientiaid c JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient, c.manylion_cleient HAVING COUNT(a.id_cleient) = (SELECT MAX(COUNT(*) AS max_anfonebau) FROM cleientiaid c JOIN anfonebau a ON c.id_cleient = a.id_cleient)
SELECT DISTINCT c.id_cleient FROM cleientiaid c JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient HAVING COUNT(a.id_cleient) >= 2
SELECT DISTINCT c.id_cleient FROM cleientiaid c JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient HAVING COUNT(a.id_cleient) >= 2
SELECT a.statws_anfoneb, COUNT(a.id_anfoneb) AS nifer_anfonebau FROM anfonebau a GROUP BY a.statws_anfoneb ORDER BY a.statws_anfoneb
SELECT COUNT("id_anfoneb") AS "anfonebau_cod_statws" FROM "anfonebau" GROUP BY "statws_anfoneb"
SELECT a.statws_anfoneb FROM anfonebau a GROUP BY a.statws_anfoneb ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.statws_anfoneb FROM anfonebau a JOIN ( SELECT id_anfoneb, COUNT(*) as count FROM anfonebau GROUP BY id_anfoneb ORDER BY count DESC LIMIT 1 ) b ON a.id_anfoneb = b.id_anfoneb
SELECT a.id_asiantaeth, a.manylion_asiantaeth, c.id_cleient, c.manylion_cleient, ab.statws_anfoneb, ab.manylion_anfoneb FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth JOIN anfonebau ab ON c.id_cleient = ab.id_cleient ORDER BY ab.id_anfoneb
SELECT a.manylion_asiantaeth, c.manylion_cleient, a.id_asiantaeth, b.statws_anfoneb, b.manylion_anfoneb, c.id_cleient FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth JOIN anfonebau b ON c.id_cleient = b.id_cleient WHERE b.statws_anfoneb IS NOT NULL ORDER BY a.id_asiantaeth, c.id_cleient
SELECT DISTINCT c.math_cyfarfod, c.canlyniad_cyfarfod FROM cyfarfodydd c ORDER BY c.math_cyfarfod
SELECT DISTINCT "math_cyfarfod", "manylion_eraill" FROM "cyfarfodydd"
SELECT "canlyniad_cyfarfod", "pwrpas_cyfarfod" FROM "cyfarfodydd"
SELECT "canlyniad_cyfarfod", "pwrpas_cyfarfod" FROM "cyfarfodydd"
SELECT t.id_taliad, t.manylion_taliad FROM taliadau t JOIN anfonebau a ON t.id_anfoneb = a.id_anfoneb WHERE a.statws_anfoneb = 'Gweithio'
SELECT t.id_taliad, t.manylion_taliad FROM taliadau t JOIN anfonebau a ON t.id_anfoneb = a.id_anfoneb WHERE a.statws_anfoneb = 'Gweithio'
SELECT a.id_anfoneb, a.statws_anfoneb FROM anfonebau a LEFT JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb WHERE t.id_anfoneb IS NULL
SELECT a.id_anfoneb, a.statws_anfoneb FROM anfonebau a LEFT JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb WHERE t.id_anfoneb IS NULL
SELECT COUNT(*) FROM taliadau
SELECT COUNT(*) FROM taliadau
SELECT t.id_taliad, an.id_anfoneb, t.manylion_taliad FROM taliadau t JOIN anfonebau an ON t.id_anfoneb = an.id_anfoneb ORDER BY t.id_taliad
SELECT t.id_taliad, an.id_anfoneb, t.manylion_taliad FROM taliadau t JOIN anfonebau an ON t.id_anfoneb = an.id_anfoneb ORDER BY t.id_taliad
SELECT DISTINCT a.id_anfoneb, a.statws_anfoneb FROM anfonebau a JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb
SELECT DISTINCT a.id_anfoneb, a.statws_anfoneb FROM taliadau t JOIN anfonebau a ON t.id_anfoneb = a.id_anfoneb
SELECT a.id_anfoneb, COUNT(t.id_taliad) AS nifer_taliadau FROM anfonebau a LEFT JOIN taliadau t ON a.id_cleient = t.id_anfoneb GROUP BY a.id_anfoneb
SELECT COUNT(*) AS num_taliadau_per_anfonwb FROM taliadau JOIN anfonebau ON taliadau.id_anfoneb = anfonebau.id_anfoneb
SELECT a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb, t.id_taliad FROM anfonebau a JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb GROUP BY a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb HAVING COUNT(t.id_taliad) = ( SELECT MAX(COUNT(t2.id_taliad)) FROM taliadau t2 JOIN anfonebau a2 ON t2.id_anfoneb = a2.id_anfoneb )
SELECT a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb FROM anfonebau a JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb GROUP BY a.id_anfoneb HAVING COUNT(t.id_anfoneb) = (SELECT MAX(COUNT(t.id_anfoneb)) FROM taliadau t)
SELECT COUNT(*) AS staff_count FROM staff
SELECT COUNT(*) FROM staff
SELECT a.id_asiantaeth, COUNT(s.id_staff) AS nifer_staff FROM asiantaethau a LEFT JOIN staff s ON a.id_asiantaeth = s.id_asiantaeth GROUP BY a.id_asiantaeth
SELECT a.id_asiantaeth, COUNT(s.id_staff) AS nifer_staff FROM asiantaethau a LEFT JOIN staff s ON a.id_asiantaeth = s.id_asiantaeth GROUP BY a.id_asiantaeth
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN staff s ON a.id_asiantaeth = s.id_asiantaeth GROUP BY a.id_asiantaeth, a.manylion_asiantaeth HAVING COUNT(s.id_staff) = (SELECT MAX(COUNT(s2.id_staff)) FROM asiantaethau a2 JOIN staff s2 ON a2.id_asiantaeth = s2.id_asiantaeth)
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN staff s ON a.id_asiantaeth = s.id_asiantaeth GROUP BY a.id_asiantaeth, a.manylion_asiantaeth HAVING COUNT(s.id_staff) = (SELECT MAX(COUNT(s2.id_staff)) FROM asiantaethau a2 JOIN staff s2 ON a2.id_asiantaeth = s2.id_asiantaeth)
SELECT cyfarfodydd.canlyniad_cyfarfod, COUNT(cyfarfodydd.id_cyfarfod) AS nifer_cyfarfodydd FROM cyfarfodydd GROUP BY cyfarfodydd.canlyniad_cyfarfod ORDER BY nifer_cyfarfodydd DESC
SELECT c.canlyniad_cyfarfod, COUNT(c.id_cyfarfod) AS cyfarfodydd_canlyniad FROM cyfarfodydd c GROUP BY c.canlyniad_cyfarfod ORDER BY c.canlyniad_cyfarfod
SELECT c.id_cleient, COUNT(cy.id_cyfarfod) AS nifer_cyfarfodydd FROM cleientiaid c LEFT JOIN cyfarfodydd cy ON c.id_cleient = cy.id_cleient GROUP BY c.id_cleient
SELECT COUNT("id_cyfarfod") AS cyfarfodydd_cleient, "id_cleient" FROM "cyfarfodydd" GROUP BY "id_cleient"
SELECT c.manylion_cleient, COUNT(cy.id_cyfarfod) AS nifer_cyfarfodydd, GROUP_CONCAT(DISTINCT cy.math_cyfarfod) AS mathau_cyfarfodydd FROM cleientiaid c LEFT JOIN cyfarfodydd cy ON c.id_cleient = cy.id_cleient GROUP BY c.id_cleient, c.manylion_cleient ORDER BY c.manylion_cleient
SELECT math_cyfarfod, COUNT(id_cyfarfod) AS cyfartedd FROM cyfarfodydd GROUP BY math_cyfarfod ORDER BY cyfartedd DESC
SELECT c.id_cyfarfod, c.canlyniad_cyfarfod, c.math_cyfarfod, cl.manylion_cleient FROM cyfarfodydd c JOIN cleientiaid cl ON c.id_cleient = cl.id_cleient
SELECT c.id_cyfarfod, c.canlyniad_cyfarfod, c.math_cyfarfod, cl.manylion_cleient FROM cyfarfodydd c JOIN cleientiaid cl ON c.id_cleient = cl.id_cleient
SELECT c.id_cyfarfod, (SELECT COUNT(*) FROM staff_mewn_cyfarfodydd WHERE id_cyfarfod = c.id_cyfarfod) AS nifer_staff FROM cyfarfodydd c
SELECT COUNT(DISTINCT s.id_staff) AS nifer_staff FROM staff_mewn_cyfarfodydd smc JOIN cyfarfodydd c ON smc.id_cyfarfod = c.id_cyfarfod GROUP BY c.id_cyfarfod
SELECT s.id_staff, COUNT(c.id_cyfarfod) AS nifer_cyfarfodydd FROM staff_mewn_cyfarfodydd smc JOIN staff s ON smc.id_staff = s.id_staff JOIN cyfarfodydd c ON smc.id_cyfarfod = c.id_cyfarfod GROUP BY s.id_staff HAVING COUNT(c.id_cyfarfod) = ( SELECT COUNT(*) FROM cyfarfodydd WHERE id_cleient = ( SELECT id_cleient FROM staff JOIN staff_mewn_cyfarfodydd ON staff.id_staff = staff_mewn_cyfarfodydd.id_staff GROUP BY id_cleient HAVING MAX(c.id_cyfarfod) = ( SELECT MIN(c.id_cyfarfod) FROM cyfarfodydd c2 JOIN staff_mewn_cyfarfodydd sm2 ON c2.id_cyfarfod = sm2.id_cyfarfod WHERE sm2.id_staff = s.id_staff
SELECT s.id_staff FROM staff_mewn_cyfarfodydd smc JOIN staff s ON smc.id_staff = s.id_staff JOIN cyfarfodydd c ON smc.id_cyfarfod = c.id_cyfarfod GROUP BY s.id_staff HAVING COUNT(DISTINCT c.id_cyfarfod) > 1 ORDER BY COUNT(DISTINCT c.id_cyfarfod) ASC LIMIT 1
SELECT COUNT(DISTINCT s.id_staff) AS staff_count FROM staff_mewn_cyfarfodydd smc JOIN staff s ON smc.id_staff = s.id_staff
SELECT COUNT(DISTINCT s.id_staff) AS nifer_staff FROM staff_mewn_cyfarfodydd smc JOIN staff s ON smc.id_staff = s.id_staff GROUP BY s.id_staff
SELECT COUNT(DISTINCT s.id_staff) AS staff_count FROM staff s JOIN staff_mewn_cyfarfodydd sm ON s.id_staff = sm.id_staff JOIN cyfarfodydd c ON sm.id_cyfarfod = c.id_cyfarfod
SELECT COUNT(DISTINCT s.id_staff) FROM staff s JOIN staff_mewn_cyfarfodydd sm ON s.id_staff = sm.id_staff
SELECT c.id_cleient, c.manylion_cleient FROM cleientiaid c LEFT JOIN anfonebau a ON c.id_cleient = a.id_cleient LEFT JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb UNION SELECT c.id_cleient, c.manylion_cleient FROM cleientiaid c LEFT JOIN cyfarfodydd cf ON c.id_cleient = cf.id_cleient
SELECT c.id_cleient, c.manylion_cleient FROM cleientiaid c LEFT JOIN anfonebau a ON c.id_cleient = a.id_cleient LEFT JOIN cyfarfodydd f ON c.id_cleient = f.id_cleient WHERE a.id_cleient IS NOT NULL OR f.id_cleient IS NOT NULL
SELECT s.id_staff, s.manylion_staff FROM staff s JOIN staff_mewn_cyfarfodydd smc ON s.id_staff = smc.id_staff JOIN cyfarfodydd cf ON smc.id_cyfarfod = cf.id_cyfarfod WHERE s.manylion_staff LIKE '%s%' GROUP BY s.id_staff, s.manylion_staff HAVING COUNT(DISTINCT cf.id_cyfarfod) >= 1
SELECT s.id_staff, s.manylion_staff FROM staff s JOIN staff_mewn_cyfarfodydd sm ON s.id_staff = sm.id_staff JOIN cyfarfodydd c ON sm.id_cyfarfod = c.id_cyfarfod WHERE s.manylion_staff LIKE '%s%' GROUP BY s.id_staff, s.manylion_staff HAVING COUNT(DISTINCT c.id_cyfarfod) >= 1
SELECT c.id_cleient, c.cod_sic, a.id_asiantaeth FROM cleientiaid c JOIN anfonebau aon ON c.id_cleient = aon.id_cleient JOIN cyfarfodydd cf ON c.id_cleient = cf.id_cleient WHERE EXISTS ( SELECT 1 FROM cyfarfodydd cf2 WHERE cf2.id_cleient = c.id_cleient AND cf2.id_cyfarfod = cf.id_cyfarfod )
SELECT c.id_cleient, c.cod_sic, a.id_asiantaeth FROM cleientiaid c JOIN anfonebau a ON c.id_cleient = a.id_cleient JOIN cyfarfodydd cf ON c.id_cleient = cf.id_cleient JOIN asiantaethau a ON c.id_asiantaeth = a.id_asiantaeth WHERE cf.id_cyfarfod IN ( SELECT DISTINCT id_cyfarfod FROM cyfarfodydd WHERE id_cleient = c.id_cleient ) AND a.id_asiantaeth = c.id_asiantaeth
SELECT c.manylion_cleient, s.manylion_staff, cy.dyddiad_ac_amser_dechrau, cy.dyddiad_ac_amser_gorffen FROM cyfarfodydd cy JOIN cleientiaid c ON cy.id_cleient = c.id_cleient LEFT JOIN staff s ON cy.id_cyfarfod IN ( SELECT id_cyfarfod FROM staff_mewn_cyfarfodydd WHERE id_staff = s.id_staff )
SELECT c.manylion_cleient, s.manylion_staff, cyf.dyddiad_ac_amser_dechrau, cyf.dyddiad_ac_amser_gorffen FROM cyfarfodydd cyf JOIN cleientiaid c ON cyf.id_cleient = c.id_cleient LEFT JOIN staff_mewn_cyfarfodydd smc ON cyf.id_cyfarfod = smc.id_cyfarfod LEFT JOIN staff s ON smc.id_staff = s.id_staff ORDER BY cyf.id_cyfarfod
