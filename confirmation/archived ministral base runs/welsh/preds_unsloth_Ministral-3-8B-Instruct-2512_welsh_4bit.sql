SELECT COUNT(*) FROM clwb
SELECT COUNT(*) AS nifer_clwb FROM clwb
SELECT "enw" FROM "clwb" ORDER BY "enw" ASC
SELECT "enw" FROM "clwb" ORDER BY "enw" ASC
SELECT clwb.enw AS clwb_enw, clwb.rheolwr, clwb.capten FROM clwb
SELECT clwb.enw, clwb.rheolwr, clwb.capten FROM clwb
SELECT "enw" FROM "clwb" WHERE "gwneuthurwr" != 'Nike'
SELECT "enw" FROM "clwb" WHERE "gwneuthurwr" IS NULL OR "gwneuthurwr" != 'Nike'
SELECT "enw" FROM "chwaraewr" ORDER BY "nifer_buddugoliaethau" DESC
SELECT "enw" FROM "chwaraewr" ORDER BY "nifer_buddugoliaethau" DESC
SELECT "enw" FROM "chwaraewr" ORDER BY "enillion" DESC LIMIT 1
SELECT "enw" FROM "chwaraewr" ORDER BY "enillion" DESC LIMIT 1
SELECT DISTINCT gwlad FROM chwaraewr WHERE enillion > 1200000
SELECT DISTINCT gwlad FROM chwaraewr WHERE enillion > 1200000
SELECT gwlad FROM chwaraewr WHERE nifer_buddugoliaethau > 2 ORDER BY enillion DESC LIMIT 1
SELECT gwlad FROM chwaraewr WHERE nifer_buddugoliaethau > 2 ORDER BY enillion DESC LIMIT 1
SELECT c.enw AS enw_clwb, ch.enw AS enw_chwaraewr FROM chwaraewr ch JOIN clwb c ON ch.id_clwb = c.id_clwb
SELECT c.enw AS enw_clwb, ch.enw AS enw_chwaraewr FROM chwaraewr ch JOIN clwb c ON ch.id_clwb = c.id_clwb
SELECT clwb.enw FROM clwb JOIN chwaraewr ON clwb.id_clwb = chwaraewr.id_clwb GROUP BY clwb.id_clwb HAVING COUNT(chwaraewr.nifer_buddugoliaethau) > 2
SELECT DISTINCT c.enw FROM clwb c WHERE EXISTS ( SELECT 1 FROM chwaraewr w WHERE w.id_clwb = c.id_clwb AND w.enillion > 2 )
SELECT c.enw AS enw_chwaraewr FROM chwaraewr JOIN clwb ON chwaraewr.id_clwb = clwb.id_clwb WHERE clwb.rheolwr = 'Sam Allardyce'
SELECT c.enw AS enw_clwb, ch.enw AS enw_chwaraewr FROM chwaraewr ch JOIN clwb c ON ch.id_clwb = c.id_clwb WHERE c.rheolwr = 'Sam Allardyce'
SELECT clwb.enw AS enw_clwb, AVG(chwaraewr.enillion) AS enillion_gyfartalog FROM clwb LEFT JOIN chwaraewr ON clwb.id_clwb = chwaraewr.id_clwb GROUP BY clwb.id_clwb, clwb.enw ORDER BY enillion_gyfartalog ASC
SELECT clwb.enw AS enw_clwb, AVG(chwaraewr.enillion) AS enillion_gyfartalog FROM clwb JOIN chwaraewr ON clwb.id_clwb = chwaraewr.id_clwb GROUP BY clwb.id_clwb, clwb.enw ORDER BY enillion_gyfartalog ASC
SELECT "gwneuthurwr", COUNT(DISTINCT "id_clwb") AS nifer_clwb FROM "clwb" GROUP BY "gwneuthurwr" ORDER BY "gwneuthurwr"
SELECT COUNT(DISTINCT "id_clwb") AS nifer_clwb FROM "clwb" GROUP BY "gwneuthurwr"
SELECT "gwneuthurwr", COUNT(*) AS cyfres FROM "clwb" GROUP BY "gwneuthurwr" ORDER BY cyfres DESC LIMIT 1
SELECT "gwneuthurwr", COUNT(*) AS cyfres FROM "clwb" GROUP BY "gwneuthurwr" ORDER BY cyfres DESC LIMIT 1
SELECT "gwneuthurwr" FROM "clwb" GROUP BY "gwneuthurwr" HAVING COUNT(DISTINCT "id_clwb") > 1
SELECT "gwneuthurwr" FROM "clwb" GROUP BY "gwneuthurwr" HAVING COUNT(DISTINCT "id_clwb") > 1
SELECT DISTINCT gwlad FROM chwaraewr GROUP BY gwlad HAVING COUNT(id_chwaraewr) > 1
SELECT DISTINCT gwlad FROM chwaraewr GROUP BY gwlad HAVING COUNT(id_chwaraewr) > 1
SELECT c.enw FROM clwb c WHERE NOT EXISTS ( SELECT 1 FROM chwaraewr ch WHERE ch.id_clwb = c.id_clwb )
SELECT c.enw FROM clwb c WHERE NOT EXISTS (SELECT 1 FROM chwaraewr WHERE chwaraewr.id_clwb = c.id_clwb)
SELECT c.gwlad, c.enw FROM chwaraewr c WHERE c.enillion > 1400000 OR c.enillion < 1100000
SELECT DISTINCT c.gwlad FROM chwaraewr c WHERE c.enillion > 1400000 OR c.enillion < 1100000 GROUP BY c.gwlad HAVING COUNT(c.id_chwaraewr) > 1
SELECT COUNT(DISTINCT "gwlad") FROM "chwaraewr"
SELECT COUNT(DISTINCT "gwlad") FROM "chwaraewr"
SELECT chwaraewr.enillion FROM chwaraewr WHERE gwlad IN ('Awstralia', 'Zimbabwe')
SELECT SUM(enillion) FROM chwaraewr WHERE gwlad IN ('Awstralia', 'Zimbabwe')
SELECT c.id_cwsmer, c.enw_cyntaf_cwsmer, c.cyfenw_cwsmer FROM cwsmeriaid c WHERE c.id_cwsmer IN ( SELECT a.id_cwsmer FROM archebion a GROUP BY a.id_cwsmer HAVING COUNT(a.id_archeb) > 2 ) AND c.id_cwsmer IN ( SELECT e.id_cwsmer FROM eitemau_archeb e JOIN archebion a ON e.id_archeb = a.id_archeb GROUP BY e.id_cwsmer HAVING COUNT(e.id_eitem_archeb) >= 3 )
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cyntaf_cwsmer, cwsmeriaid.cyfenw_cwsmer FROM cwsmeriaid WHERE id_cwsmer IN ( SELECT DISTINCT id_cwsmer FROM archebion WHERE id_archeb IN ( SELECT id_archeb FROM eitemau_archeb GROUP BY id_archeb HAVING COUNT(id_cynnyrch) >= 3 ) ) AND id_cwsmer IN ( SELECT id_cwsmer FROM archebion GROUP BY id_cwsmer HAVING COUNT(id_archeb) > 2 )
SELECT a.id_archeb, a.cod_statws_archeb, COUNT(e.id_eitem_archeb) AS nifer_cynhyrchion FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb GROUP BY a.id_archeb, a.cod_statws_archeb ORDER BY a.id_archeb
SELECT a.id_archeb, a.id_cwsmer, a.cod_statws_archeb, COUNT(e.id_eitem_archeb) AS nifer_cynhyrchion FROM archebion a LEFT JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb GROUP BY a.id_archeb, a.id_cwsmer, a.cod_statws_archeb ORDER BY a.id_archeb
SELECT DISTINCT a.dyddiad_gosod_archeb FROM archebion a WHERE a.dyddiad_gosod_archeb = ( SELECT MIN(dyddiad_gosod_archeb) FROM archebion ) OR EXISTS ( SELECT 1 FROM eitemau_archeb e WHERE e.id_archeb = a.id_archeb GROUP BY e.id_archeb HAVING COUNT(*) > 1 )
SELECT MIN(a.dyddiad_gosod_archeb) AS dyddiad_archeb_gynharaf, GROUP_CONCAT(DISTINCT a.dyddiad_gosod_archeb, ', ') AS dyddiadau_archebion_mwy_na_un_eitem FROM archebion a LEFT JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb GROUP BY CASE WHEN COUNT(e.id_eitem_archeb) > 1 THEN 1 ELSE NULL END WHERE COUNT(e.id_eitem_archeb) > 1 OR CASE WHEN COUNT(e.id_eitem_archeb) > 1 THEN 1 ELSE NULL END IS NOT NULL
SELECT "enw_cyntaf_cwsmer", "llythyren_ganol_cwsmer", "cyfenw_cwsmer" FROM "cwsmeriaid" WHERE "id_cwsmer" NOT IN ( SELECT DISTINCT "id_cwsmer" FROM "archebion" )
SELECT cwsmeriaid.enw_cyntaf_cwsmer, cwsmeriaid.llythyren_ganol_cwsmer, cwsmeriaid.cyfenw_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN ( SELECT DISTINCT id_cwsmer FROM archebion )
SELECT c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch, c.lliw_cynnyrch FROM cynhyrchion c WHERE c.id_cynnyrch NOT IN ( SELECT DISTINCT e.id_cynnyrch FROM eitemau_archeb e JOIN archebion a ON e.id_archeb = a.id_archeb GROUP BY e.id_cynnyrch HAVING COUNT(e.id_cynnyrch) < 2 )
SELECT c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch, c.lliw_cynnyrch FROM cynhyrchion c WHERE c.id_cynnyrch IN ( SELECT e.id_cynnyrch FROM eitemau_archeb e JOIN archebion a ON e.id_archeb = a.id_archeb GROUP BY e.id_cynnyrch HAVING COUNT(e.id_archeb) < 2 )
SELECT a.id_archeb, a.dyddiad_gosod_archeb FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb GROUP BY a.id_archeb, a.dyddiad_gosod_archeb HAVING COUNT(e.id_eitem_archeb) >= 2
SELECT a.id_archeb, a.dyddiad_gosod_archeb FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb GROUP BY a.id_archeb, a.dyddiad_gosod_archeb HAVING COUNT(DISTINCT e.id_cynnyrch) >= 2
SELECT cynhyrchion.id_cynnyrch, enw_cynnyrch, pris_cynnyrch FROM cynhyrchion JOIN eitemau_archeb ON cynhyrchion.id_cynnyrch = eitemau_archeb.id_cynnyrch JOIN archebion ON eitemau_archeb.id_archeb = archebion.id_archeb GROUP BY cynhyrchion.id_cynnyrch ORDER BY COUNT(*) DESC LIMIT 1
SELECT c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb GROUP BY c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch ORDER BY COUNT(ea.id_eitem_archeb) DESC LIMIT 10
SELECT a.id_archeb, SUM(c.pris_cynnyrch) AS swm_pris FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch GROUP BY a.id_archeb ORDER BY swm_pris ASC LIMIT 1
SELECT a.id_archeb, SUM(c.pris_cynnyrch) AS cyfanswm_cost FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch GROUP BY a.id_archeb ORDER BY cyfanswm_cost ASC LIMIT 1
SELECT cod_dull_talu FROM dulliau_talu_cwsmer GROUP BY cod_dull_talu ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_dull_talu FROM dulliau_talu_cwsmer GROUP BY cod_dull_talu ORDER BY COUNT(*) DESC LIMIT 1
SELECT d.cod_rhyw AS "Rhyw Gwsmer", COUNT(DISTINCT e.id_eitem_archeb) AS "Nifer o Gynhyrchion" FROM cwsmeriaid c JOIN dulliau_talu_cwsmer d ON c.id_cwsmer = d.id_cwsmer JOIN archebion a ON c.id_cwsmer = a.id_cwsmer JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb JOIN cynhyrchion cy ON e.id_cynnyrch = cy.id_cynnyrch GROUP BY d.cod_rhyw ORDER BY d.cod_rhyw
SELECT cod_rhyw, COUNT(DISTINCT id_cynnyrch) AS nifer_cynhyrch FROM cynhyrchion JOIN eitemau_archeb ON cynhyrchion.id_cynnyrch = eitemau_archeb.id_cynnyrch JOIN archebion ON eitemau_archeb.id_archeb = archebion.id_archeb JOIN cwsmeriaid ON archebion.id_cwsmer = cwsmeriaid.id_cwsmer GROUP BY cod_rhyw
SELECT COUNT(DISTINCT "id_cwsmer") AS nifer_archebion FROM "archebion"
SELECT COUNT(DISTINCT "id_cwsmer") AS nifer_archebion FROM "archebion" JOIN "dulliau_talu_cwsmer" ON "archebion"."id_cwsmer" = "dulliau_talu_cwsmer"."id_cwsmer"
SELECT cwsmeriaid.enw_cyntaf_cwsmer, cwsmeriaid.llythyren_ganol_cwsmer, cwsmeriaid.cyfenw_cwsmer, dulliau_talu_cwsmer.cod_dull_talu FROM cwsmeriaid JOIN dulliau_talu_cwsmer ON cwsmeriaid.id_cwsmer = dulliau_talu_cwsmer.id_cwsmer
SELECT cwsmeriaid.enw_cyntaf_cwsmer, cwsmeriaid.llythyren_ganol_cwsmer, cwsmeriaid.cyfenw_cwsmer, dulliau_talu_cwsmer.cod_dull_talu FROM cwsmeriaid JOIN dulliau_talu_cwsmer ON cwsmeriaid.id_cwsmer = dulliau_talu_cwsmer.id_cwsmer
SELECT a.rhif_anfoneb, a.cod_statws_anfoneb AS statws_anfoneb, a.dyddiad_anfoneb AS dyddiad_anfoneb, l.dyddiad_llwyth AS dyddiad_llwyth FROM anfonebau a LEFT JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb
SELECT a.rhif_anfoneb, a.cod_statws_anfoneb AS statws_anfoneb, a.dyddiad_anfoneb AS dyddiad_anfoneb, COALESCE( (SELECT MAX(l.dyddiad_llwyth) FROM llwythi l JOIN eitemau_llwyth ll ON l.id_llwyth = ll.id_llwyth JOIN eitemau_archeb ea ON ll.id_eitem_archeb = ea.id_eitem_archeb JOIN archebion ar ON ea.id_archeb = ar.id_archeb WHERE l.rhif_anfoneb = a.rhif_anfoneb), NULL ) AS dyddiad_llwyth FROM anfonebau a
SELECT c.enw_cynnyrch, l.dyddiad_llwyth FROM eitemau_archeb ea JOIN eitemau_llwyth el ON ea.id_eitem_archeb = el.id_eitem_archeb JOIN llwythi l ON el.id_llwyth = l.id_llwyth JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch WHERE l.id_llwyth IN (SELECT id_llwyth FROM llwythi)
SELECT c.enw_cynnyrch, ll.dyddiad_llwyth FROM eitemau_llwyth ll JOIN eitemau_archeb ea ON ll.id_eitem_archeb = ea.id_eitem_archeb JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch JOIN llwythi l ON ll.id_llwyth = l.id_llwyth
SELECT e."cod_statws_eitem_archeb", l."rhif_olrhain_llwyth" FROM "eitemau_archeb" e JOIN "llwythi" l ON e."id_archeb" = l."id_archeb" JOIN "eitemau_llwyth" ll ON l."id_llwyth" = ll."id_llwyth" WHERE ll."id_eitem_archeb" = e."id_eitem_archeb"
SELECT e."id_eitem_archeb", e."id_cynnyrch", c."enw_cynnyrch", c."pris_cynnyrch", e."cod_statws_eitem_archeb", l."rhif_olrhain_llwyth" FROM "eitemau_archeb" e JOIN "cynhyrchion" c ON e."id_cynnyrch" = c."id_cynnyrch" JOIN "archebion" a ON e."id_archeb" = a."id_archeb" JOIN "llwythi" l ON a."id_archeb" = l."id_archeb" WHERE l."id_llwyth" IN ( SELECT "id_llwyth" FROM "eitemau_llwyth" )
SELECT DISTINCT c.enw_cynnyrch, c.lliw_cynnyrch FROM eitemau_archeb ea JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb WHERE ea.cod_statws_eitem_archeb = 'cludo' OR ea.cod_statws_eitem_archeb = 'cludwyd'
SELECT DISTINCT c.enw_cynnyrch, c.lliw_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch JOIN llwythi l ON e.id_eitem_archeb IN ( SELECT id_eitem_archeb FROM eitemau_llwyth JOIN llwythi l2 ON eitemau_llwyth.id_llwyth = l2.id_llwyth )
SELECT DISTINCT c.enw_cynnyrch, c.pris_cynnyrch, c.disgrifiad_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch JOIN archebion a ON e.id_archeb = a.id_archeb JOIN cwsmeriaid cs ON a.id_cwsmer = cs.id_cwsmer WHERE cs.enw_cyntaf_cwsmer = 'Benyw'
SELECT c.enw_cynnyrch, c.pris_cynnyrch, c.disgrifiad_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch JOIN archebion a ON e.id_archeb = a.id_archeb JOIN cwsmeriaid cs ON a.id_cwsmer = cs.id_cwsmer WHERE cs.enw_cyntaf_cwsmer = 'Benyw'
SELECT a.id_archeb, a.cod_statws_archeb, a.dyddiad_gosod_archeb, cwsmeriaid.enw_cyntaf_cwsmer, cwsmeriaid.llythyren_ganol_cwsmer, cwsmeriaid.cyfenw_cwsmer FROM archebion a JOIN cwsmeriaid ON a.id_cwsmer = cwsmeriaid.id_cwsmer WHERE a.id_archeb NOT IN ( SELECT DISTINCT llwythi.id_archeb FROM llwythi JOIN eitemau_llwyth ON llwythi.id_llwyth = eitemau_llwyth.id_llwyth )
SELECT a.cod_statws_archeb FROM archebion a JOIN llwythi l ON a.id_archeb = l.id_archeb WHERE l.id_llwyth IS NULL
SELECT a.id_archeb, a.dyddiad_gosod_archeb, SUM(c.pris_cynnyrch) AS cyfanswm_gost FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch GROUP BY a.id_archeb, a.dyddiad_gosod_archeb ORDER BY a.id_archeb
SELECT a.id_archeb, a.dyddiad_gosod_archeb, SUM(e.pais_cynnyrch) AS cyfanswm_swm FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch GROUP BY a.id_archeb, a.dyddiad_gosod_archeb
SELECT COUNT(DISTINCT "id_cwsmer") FROM "archebion"
SELECT COUNT(DISTINCT "cwsmeriaid"."id_cwsmer") FROM "cwsmeriaid" WHERE EXISTS ( SELECT 1 FROM "archebion" WHERE "archebion"."id_cwsmer" = "cwsmeriaid"."id_cwsmer" )
SELECT COUNT(DISTINCT "id_eitem_archeb") AS cyflyrau_eitem_archeb FROM "eitemau_archeb"
SELECT COUNT(DISTINCT "cod_statws_eitem_archeb") AS nifer_godau_statws FROM "eitemau_archeb"
SELECT COUNT(DISTINCT "cod_dull_talu") AS nifer_dulliau_talu FROM "dulliau_talu_cwsmer"
SELECT COUNT(DISTINCT cod_dull_talu) AS nifer_dulliau_talu FROM dulliau_talu_cwsmer
SELECT enw_mewngofnodi, cyfrinair_mewngofnodi FROM cwsmeriaid WHERE rhif_ffon LIKE '+12%'
SELECT "enw_cyntaf_cwsmer", "cyfrinair_mewngofnodi" FROM "cwsmeriaid" WHERE "rhif_ffon" LIKE '+12%'
SELECT maint_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE '%Dell%'
SELECT maint_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE '%Dell%'
SELECT enw_cynnyrch, pris_cynnyrch, maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion)
SELECT enw_cynnyrch, pris_cynnyrch, maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion)
SELECT COUNT(DISTINCT "maint_cynnyrch") AS nifer_mathau_cynhyrch FROM "cynhyrchion" WHERE "id_cynnyrch" NOT IN ( SELECT DISTINCT "id_cynnyrch" FROM "eitemau_archeb" JOIN "archebion" ON "eitemau_archeb"."id_archeb" = "archebion"."id_archeb" WHERE "archebion"."cod_statws_archeb" = 'gwerthwyd' -- Assumption: 'gwerthwyd' is the status for sold orders )
SELECT COUNT(c.id_cynnyrch) FROM cynhyrchion c LEFT JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch WHERE ea.id_eitem_archeb IS NULL
SELECT COUNT(c.id_cwsmer) AS nifer_cwsmeriaid FROM cwsmeriaid c LEFT JOIN dulliau_talu_cwsmer dt ON c.id_cwsmer = dt.id_cwsmer WHERE dt.id_cwsmer IS NULL
SELECT COUNT(c.id_cwsmer) AS nifer_cwsmeriaid FROM cwsmeriaid c LEFT JOIN dulliau_talu_cwsmer dt ON c.id_cwsmer = dt.id_cwsmer WHERE dt.id_cwsmer IS NULL
SELECT DISTINCT a.cod_statws_archeb, a.dyddiad_gosod_archeb FROM archebion a
SELECT a.id_archeb, a.cod_statws_archeb, a.dyddiad_gosod_archeb FROM archebion a
SELECT cyfeiriad_e_bost, tref_dinas, sir FROM cwsmeriaid WHERE gwlad = 'UDA'
SELECT cyfeiriad_e_bost, tref_dinas, sir FROM cwsmeriaid WHERE gwlad = 'Unol Daleithiau'
SELECT DISTINCT cwsmeriaid.enw_cyntaf_cwsmer, cynhyrchion.enw_cynnyrch FROM cwsmeriaid JOIN eitemau_archeb ON cwsmeriaid.id_cwsmer = (SELECT id_cwsmer FROM archebion WHERE id_archeb = (SELECT id_archeb FROM eitemau_archeb WHERE id_cynnyrch = cynhyrchion.id_cynnyrch)) JOIN cynhyrchion ON eitemau_archeb.id_cynnyrch = cynhyrchion.id_cynnyrch
SELECT cwsmeriaid.enw_cyntaf_cwsmer, cynhyrchion.enw_cynnyrch FROM eitemau_archeb JOIN cynhyrchion ON eitemau_archeb.id_cynnyrch = cynhyrchion.id_cynnyrch JOIN archebion ON eitemau_archeb.id_archeb = archebion.id_archeb JOIN cwsmeriaid ON archebion.id_cwsmer = cwsmeriaid.id_cwsmer WHERE eitemau_archeb.cod_statws_eitem_archeb = 'cynhyrch_brwydwyd' GROUP BY cwsmeriaid.id_cwsmer, cynhyrchion.id_cynnyrch ORDER BY cwsmeriaid.enw_cyntaf_cwsmer, cynhyrchion.enw_cynnyrch
SELECT COUNT(DISTINCT "id_eitem_archeb") AS nifer_eitemau_cludo FROM "eitemau_llwyth"
SELECT COUNT(DISTINCT eitemau_archeb.id_cynnyrch) FROM eitemau_archeb JOIN llwythi ON eitemau_archeb.id_archeb = llwythi.id_archeb JOIN eitemau_llwyth ON llwythi.id_llwyth = eitemau_llwyth.id_llwyth
SELECT AVG(pris_cynnyrch) AS pris_cyfartalog FROM cynhyrchion WHERE pris_cynnyrch IS NOT NULL
SELECT AVG(pris_cynnyrch) AS cyfartal_gostyngynhyrch FROM cynhyrchion
SELECT AVG(c.pris_cynnyrch) FROM eitemau_archeb ea JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch WHERE ea.cod_statws_eitem_archeb = 'archebu'
SELECT AVG(c.cynhyrchion.pris_cynnyrch) FROM eitemau_archeb ea JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch WHERE ea.cod_statws_eitem_archeb = 'archebu'
SELECT c.cyfeiriad_e_bost, c.tref_dinas, c.sir FROM cwsmeriaid c WHERE c.id_cwsmer IN ( SELECT id_cwsmer FROM cwsmeriaid GROUP BY id_cwsmer ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT c.cyfeiriad_e_bost, c.tref_dinas, c.sir FROM cwsmeriaid c WHERE c.id_cwsmer IN ( SELECT a.id_cwsmer FROM archebion a GROUP BY a.id_cwsmer HAVING COUNT(*) < ALL ( SELECT COUNT(*) FROM archebion GROUP BY id_cwsmer ) )
SELECT a.dyddiad_gosod_archeb FROM archebion a JOIN dulliau_talu_cwsmer dt ON a.id_cwsmer = dt.id_cwsmer GROUP BY a.id_cwsmer, a.dyddiad_gosod_archeb HAVING COUNT(dt.cod_dull_talu) >= 2
SELECT DISTINCT a.dyddiad_gosod_archeb FROM archebion a JOIN dulliau_talu_cwsmer dt ON a.id_cwsmer = dt.id_cwsmer GROUP BY a.id_cwsmer HAVING COUNT(dt.cod_dull_talu) >= 2
SELECT "cod_statws_archeb", COUNT(*) AS cyfres FROM "archebion" GROUP BY "cod_statws_archeb" ORDER BY COUNT(*) ASC LIMIT 1
SELECT cod_statws_archeb, COUNT(*) AS cyfres FROM archebion GROUP BY cod_statws_archeb ORDER BY cyfres ASC LIMIT 1
SELECT c.id_cynnyrch, c.disgrifiad_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch JOIN archebion a ON e.id_archeb = a.id_archeb GROUP BY c.id_cynnyrch, c.disgrifiad_cynnyrch HAVING COUNT(e.id_eitem_archeb) > 3
SELECT id_cynnyrch, enw_cynnyrch, disgrifiad_cynnyrch FROM cynhyrchion WHERE id_cynnyrch IN ( SELECT id_cynnyrch FROM eitemau_archeb GROUP BY id_cynnyrch HAVING COUNT(*) > 3 )
SELECT a.rhif_anfoneb, a.dyddiad_anfoneb FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb GROUP BY a.rhif_anfoneb, a.dyddiad_anfoneb HAVING COUNT(l.id_llwyth) >= 2
SELECT a.rhif_anfoneb, a.dyddiad_anfoneb FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb GROUP BY a.rhif_anfoneb, a.dyddiad_anfoneb HAVING COUNT(l.id_llwyth) >= 2
SELECT llwythi.rhif_olrhain_llwyth, llwythi.dyddiad_llwyth FROM llwythi
SELECT llwythi.rhif_olrhain_llwyth, llwythi.dyddiad_llwyth FROM llwythi
SELECT lliw_cynnyrch, disgrifiad_cynnych, maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch < (SELECT MAX(pris_cynnyrch) FROM cynhyrchion)
SELECT lliw_cynnyrch, disgrifiad_cynnyrch, maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch < (SELECT MAX(pris_cynnyrch) FROM cynhyrchion)
SELECT c.enw FROM cyfarwyddwr c WHERE c.oedran > (SELECT AVG(oedran) FROM cyfarwyddwr)
SELECT c.enw AS cyfarwyddwr_hynaf FROM cyfarwyddwr c ORDER BY c.oedran ASC LIMIT 1
SELECT COUNT(DISTINCT s.id_sianel) FROM sianel s WHERE s.rhyngrwyd LIKE '%bbc%'
SELECT COUNT(DISTINCT "sianel_ddaearol_ddigidol") AS nifer_sianeli_ddaearol_ddigidol FROM "sianel" WHERE "sianel_ddaearol_ddigidol" IS NOT NULL AND "sianel_ddaearol_ddigidol" != ''
SELECT teitl FROM rhaglen ORDER BY blwyddyn_dechrau DESC
SELECT cyfarwyddwr.id_cyfarwyddwr, cyfarwyddwr.enw, COUNT(rhaglen.id_rhaglen) AS nifer_raglenni FROM cyfarwyddwr JOIN rhaglen ON cyfarwyddwr.id_cyfarwyddwr = rhaglen.id_cyfarwyddwr GROUP BY cyfarwyddwr.id_cyfarwyddwr, cyfarwyddwr.enw ORDER BY nifer_raglenni DESC LIMIT 1
SELECT c.enw, c.oedran FROM cyfarwyddwr c JOIN rhaglen r ON c.id_cyfarwyddwr = r.id_cyfarwyddwr GROUP BY c.id_cyfarwyddwr ORDER BY COUNT(r.id_rhaglen) DESC LIMIT 1
SELECT teitl FROM rhaglen ORDER BY blwyddyn_dechrau DESC LIMIT 1
SELECT s."enw", s."rhyngrwyd" FROM "sianel" s JOIN "rhaglen" r ON s."id_sianel" = r."id_sianel" GROUP BY s."id_sianel", s."enw", s."rhyngrwyd" HAVING COUNT(r."id_rhaglen") > 1
SELECT s."enw" AS sianel, COUNT(r."id_rhaglen") AS nifer_rhaglenni FROM "sianel" s LEFT JOIN "rhaglen" r ON s."id_sianel" = r."id_sianel" GROUP BY s."id_sianel", s."enw" ORDER BY s."enw"
SELECT s.id_sianel, s.enw FROM sianel s LEFT JOIN rhaglen r ON s.id_sianel = r.id_sianel WHERE r.id_rhaglen IS NULL
SELECT c.enw FROM cyfarwyddwr c JOIN rhaglen r ON c.id_cyfarwyddwr = r.id_cyfarwyddwr WHERE r.teitl = 'Dracula'
SELECT s."enw", s."rhyngrwyd" FROM "sianel" s JOIN "gweinyddiaeth_cyfarwyddwr" gc ON s."id_sianel" = gc."id_sianel" GROUP BY s."id_sianel" ORDER BY COUNT(gc."id_cyfarwyddwr") DESC LIMIT 1
SELECT "cyfarwyddwr"."enw" FROM "cyfarwyddwr" WHERE "cyfarwyddwr"."oedran" BETWEEN 30 AND 60
SELECT s."enw" AS "enw_sianel" FROM "sianel" s JOIN "rhaglen" r ON s."id_sianel" = r."id_sianel" JOIN "cyfarwyddwr" c ON r."id_cyfarwyddwr" = c."id_cyfarwyddwr" WHERE c."oedran" < 40 OR c."oedran" > 60 GROUP BY s."id_sianel" HAVING COUNT(DISTINCT c."id_cyfarwyddwr") >= 1
SELECT s.id_sianel, s.enw FROM sianel s WHERE NOT EXISTS ( SELECT 1 FROM gweinyddiaeth_cyfarwyddwr gc WHERE gc.id_sianel = s.id_sianel AND gc.id_cyfarwyddwr IN ( SELECT id_cyfarwyddwr FROM cyfarwyddwr WHERE enw = 'Hank Baskett' ) )
SELECT COUNT(DISTINCT "id_radio") AS nifer_radios FROM "radio"
SELECT trosglwyddydd FROM radio ORDER BY CAST(erp_kw AS REAL) DESC
SELECT sioe_deledu.enw_sioe_deledu, sioe_deledu.dyddiad_darlledu_gwreiddiol FROM sioe_deledu_sianel_dinas sdd JOIN sioe_deledu ON sdd.id_sioe_deledu = sioe_deledu.id_sioe_deledu JOIN sianel_dinas ON sdd.id_sianel_dinas = sianel_dinas.id
SELECT "enw_gorsaf" FROM "sianel_dinas" WHERE "cysylltiad" != 'ABC'
SELECT r.trosglwyddydd FROM radio r WHERE r.erp_kw > '150' OR r.erp_kw < '30'
SELECT radio.trosglwyddydd FROM radio ORDER BY radio.erp_kw DESC LIMIT 1
SELECT AVG(erp_kw) AS erp_cyfartalog FROM radio WHERE erp_kw IS NOT NULL
SELECT cysylltiad, COUNT(*) AS nifer_sianeli_dinas FROM sianel_dinas GROUP BY cysylltiad ORDER BY cysylltiad
SELECT "cysylltiad", COUNT(*) AS cyfres FROM "sianel_dinas" GROUP BY "cysylltiad" ORDER BY cyfres DESC LIMIT 1
SELECT s.dinas, COUNT(r.id_sianel_dinas) AS nifer_sianelau FROM sianel_dinas s JOIN radio_sianel_dinas r ON s.id = r.id_sianel_dinas GROUP BY s.id, s.dinas HAVING COUNT(r.id_sianel_dinas) > 3
SELECT dinas, enw_gorsaf FROM sianel_dinas ORDER BY enw_gorsaf COLLATE NOCASE
SELECT r.trosglwyddydd, s.dinas FROM radio r JOIN radio_sianel_dinas rsd ON r.id_radio = rsd.id_radio JOIN sianel_dinas s ON rsd.id_sianel_dinas = s.id
SELECT r.trosglwyddydd, sd.enw_gorsaf FROM radio_sianel_dinas rsd JOIN radio r ON rsd.id_radio = r.id_radio JOIN sianel_dinas sd ON rsd.id_sianel_dinas = sd.id ORDER BY r.erp_kw DESC
SELECT r.trosglwyddydd, COUNT(sd.id) AS nifer_sianeli_dinas FROM radio r JOIN radio_sianel_dinas rsd ON r.id_radio = rsd.id_radio JOIN sianel_dinas sd ON rsd.id_sianel_dinas = sd.id GROUP BY r.trosglwyddydd
SELECT DISTINCT r.trosglwyddydd FROM radio r LEFT JOIN radio_sianel_dinas rsd ON r.id_radio = rsd.id_radio WHERE rsd.id_sianel_dinas IS NULL
SELECT "model" FROM "cerbyd" WHERE "cyflymder_brig" = (SELECT MAX("cyflymder_brig") FROM "cerbyd" WHERE "pwer" > 6000)
SELECT "model" FROM "cerbyd" WHERE "pwer" > 6000 ORDER BY "cyflymder_brig" DESC LIMIT 1
SELECT g.enw FROM gyrrwr g WHERE g.dinasyddiaeth = 'Yr Unol Daleithiau'
SELECT g.enw FROM gyrrwr g WHERE g.dinasyddiaeth = 'Yr Unol Daleithiau'
SELECT g.enw, COUNT(c.id_cerbyd) AS nifer_cerbydau FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr GROUP BY g.id_gyrrwr, g.enw ORDER BY nifer_cerbydau DESC LIMIT 1
SELECT g.id_gyrrwr, COUNT(c.id_cerbyd) AS nifer_gerbydau FROM gyrrwr_cerbyd gc JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr GROUP BY g.id_gyrrwr ORDER BY nifer_gerbydau DESC LIMIT 1
SELECT MAX(pwer) AS pŵer_mwyaf, AVG(pwer) AS pŵer_cyfartalog FROM cerbyd WHERE adeiladwr = 'Zhuzhou'
SELECT MAX("pwer") AS pŵer_mwyaf, AVG("pwer") AS pŵer_cyfartalog FROM "cerbyd" WHERE "adeiladwr" = 'Zhuzhou'
SELECT id_cerbyd FROM gyrrwr_cerbyd GROUP BY id_cerbyd ORDER BY COUNT(*) ASC LIMIT 1
SELECT c.id_cerbyd FROM cerbyd c LEFT JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd GROUP BY c.id_cerbyd ORDER BY COUNT(gc.id_gyrrwr) ASC LIMIT 1
SELECT c."cyflymder_brig", c."pwer" FROM "cerbyd" c WHERE c."blwyddyn_adeiladu" = '1996'
SELECT "cyflymder_brig", "pwer" FROM "cerbyd" WHERE "blwyddyn_adeiladu" = '1996'
SELECT cerbyd.id_cerbyd, cerbyd.blwyddyn_adeiladu, cerbyd.model, cerbyd.adeiladwr FROM cerbyd
SELECT cerbyd.blwyddyn_adeiladu, cerbyd.model, cerbyd.adeiladwr FROM cerbyd
SELECT COUNT(DISTINCT g.id_gyrrwr) FROM gyrrwr_cerbyd gc JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd WHERE c.blwyddyn_adeiladu = '2012'
SELECT COUNT(DISTINCT g.id_gyrrwr) FROM gyrrwr_cerbyd gc JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd WHERE c.blwyddyn_adeiladu = '2012'
SELECT COUNT(DISTINCT g.id_gyrrwr) FROM gyrrwr g WHERE g.cyfres_rasio = 'NASCAR'
SELECT COUNT(DISTINCT g.id_gyrrwr) FROM gyrrwr_cerbyd gc JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE gc.id_cerbyd IN ( SELECT id_cerbyd FROM cerbyd WHERE model LIKE '%NASCAR%' )
SELECT AVG("cyflymder_brig") AS cyflymder_brig_cyfartalog FROM "cerbyd"
SELECT AVG("cyflymder_brig") FROM "cerbyd"
SELECT DISTINCT g.enw FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd WHERE c.pwer > 5000
SELECT g.enw FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd WHERE c.pwer > 5000
SELECT "model" FROM "cerbyd" WHERE "cyfanswm_cynhyrchu" > '100' OR "cyflymder_brig" > 150
SELECT DISTINCT "cerbyd"."model" FROM "cerbyd" WHERE "cerbyd"."cyfanswm_cynhyrchu" > 100 OR "cerbyd"."cyflymder_brig" > 150
SELECT c."model", c."blwyddyn_adeiladu" FROM "cerbyd" c WHERE c."model" LIKE '%DJ%'
SELECT DISTINCT "cerbyd"."model", "cerbyd"."blwyddyn_adeiladu" FROM "cerbyd" WHERE "model" LIKE '%DJ%'
SELECT "model" FROM "cerbyd" WHERE "id_cerbyd" NOT IN ( SELECT "id_cerbyd" FROM "gyrrwr_cerbyd" )
SELECT "model" FROM "cerbyd" WHERE "id_cerbyd" NOT IN ( SELECT "id_cerbyd" FROM "gyrrwr_cerbyd" )
SELECT c.id_cerbyd, c.model FROM cerbyd c WHERE c.id_cerbyd IN ( SELECT id_cerbyd FROM gyrrwr_cerbyd WHERE id_gyrrwr IN ( SELECT id_gyrrwr FROM gyrrwr_cerbyd GROUP BY id_gyrrwr HAVING COUNT(id_cerbyd) >= 2 ) ) OR c.adeiladwr = 'Ziyang'
SELECT DISTINCT c.id_cerbyd, c.model FROM cerbyd c WHERE c.id_cerbyd IN ( SELECT g.id_cerbyd FROM gyrrwr_cerbyd gc JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr GROUP BY gc.id_cerbyd HAVING COUNT(g.id_gyrrwr) = 2 ) OR c.adeiladwr = 'Ziyang'
SELECT DISTINCT c.id_cerbyd, c.model FROM cerbyd c WHERE c.id_cerbyd IN ( SELECT g.id_cerbyd FROM gyrrwr_cerbyd gc JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE gc.id_cerbyd IN ( SELECT id_cerbyd FROM gyrrwr_cerbyd GROUP BY id_cerbyd HAVING COUNT(DISTINCT id_gyrrwr) > 2 ) OR g.enw = 'Jeff Gordon' )
SELECT DISTINCT c.id_cerbyd, c.model FROM cerbyd c WHERE EXISTS ( SELECT 1 FROM gyrrwr_cerbyd gc WHERE gc.id_cerbyd = c.id_cerbyd GROUP BY gc.id_cerbyd HAVING COUNT(DISTINCT gc.id_gyrrwr) > 2 ) OR EXISTS ( SELECT 1 FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr WHERE g.enw = 'Jeff Gordon' AND gc.id_cerbyd = c.id_cerbyd )
SELECT id_cerbyd, cyflymder_brig FROM cerbyd ORDER BY cyflymder_brig DESC LIMIT 1
SELECT COUNT(*) AS nifer_cerbydau FROM cerbyd WHERE cyflymder_brig = (SELECT MAX(cyflymder_brig) FROM cerbyd)
SELECT g.enw FROM gyrrwr g ORDER BY g.enw COLLATE NOCASE
SELECT g.enw FROM gyrrwr g ORDER BY g.enw ASC
SELECT COUNT(DISTINCT g.id_gyrrwr) AS nifer_yrwyr, g.cyfres_rasio FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr GROUP BY g.cyfres_rasio
SELECT g.cyfres_rasio, COUNT(*) AS nifer_gyrwyr FROM gyrrwr g GROUP BY g.cyfres_rasio ORDER BY g.cyfres_rasio
SELECT g.enw, g.dinasyddiaeth FROM gyrrwr_cerbyd gc JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd WHERE c.model = 'DJ1'
SELECT g.enw, g.dinasyddiaeth FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr JOIN cerbyd c ON gc.id_cerbyd = c.id_cerbyd WHERE c.model = 'DJ1'
SELECT COUNT(g.id_gyrrwr) AS nifer_gyrrwr_heb_geir FROM gyrrwr g LEFT JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr WHERE gc.id_cerbyd IS NULL
SELECT COUNT(g.id_gyrrwr) AS nifer_gyrwyr_hepgorffwys FROM gyrrwr g LEFT JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr WHERE gc.id_cerbyd IS NULL
SELECT COUNT(DISTINCT "id_arholiad") AS nifer_arholiadau FROM "arholiadau"
SELECT COUNT(DISTINCT "id_arholiad") AS nifer_arholiadau FROM "arholiadau"
SELECT DISTINCT cod_pwnc FROM arholiadau ORDER BY cod_pwnc ASC
SELECT DISTINCT "cod_pwnc" FROM "arholiadau" ORDER BY "cod_pwnc"
SELECT a.enw_arholiad, a.dyddiad_arholiad FROM arholiadau a WHERE a.cod_pwnc != 'Cronfa Ddata'
SELECT a.id_arholiad, a.dyddiad_arholiad, a.enw_arholiad FROM arholiadau a WHERE a.cod_pwnc != 'Cronfa Ddata'
SELECT "dyddiad_arholiad" FROM "arholiadau" WHERE "cod_pwnc" LIKE '%data%' ORDER BY "dyddiad_arholiad" DESC
SELECT "dyddiad_arholiad" FROM "arholiadau" WHERE "cod_pwnc" LIKE '%data%' ORDER BY "dyddiad_arholiad" ASC
SELECT cw.cod_math_cwestiwn, COUNT(*) AS cyfrif FROM cwestiynau cw GROUP BY cw.cod_math_cwestiwn
SELECT cw.cod_math_cwestiwn, COUNT(DISTINCT am.id_arholiad) AS nifer_achosion FROM cwestiynau cw JOIN cwestiynau_mewn_arholiadau cma ON cw.id_cwestiwn = cma.id_cwestiwn GROUP BY cw.cod_math_cwestiwn
SELECT DISTINCT a."testun_ateb_myfyriwr" FROM "atebion_myfyriwr" a WHERE a."sylwadau" = 'Arferol'
SELECT DISTINCT a."testun_ateb_myfyriwr" FROM "atebion_myfyriwr" a WHERE a."sylwadau" = 'Arferol'
SELECT COUNT(DISTINCT "sylwadau") AS nifer_sylwadau_wahanol FROM "atebion_myfyriwr" WHERE "sylwadau" IS NOT NULL AND "sylwadau" != ''
SELECT COUNT(DISTINCT "sylwadau") AS nifer_sylwadau_wahanol FROM "atebion_myfyriwr" WHERE "sylwadau" IS NOT NULL
SELECT id_myfyriwr, testun_ateb_myfyriwr FROM atebion_myfyriwr ORDER BY id_myfyriwr
SELECT id_myfyriwr, testun_ateb_myfyriwr FROM atebion_myfyriwr GROUP BY id_myfyriwr, testun_ateb_myfyriwr ORDER BY COUNT(*) DESC
SELECT m."enw_cyntaf", a."dyddiad_ateb" FROM "myfyrwyr" m JOIN "atebion_myfyriwr" a ON m."id_myfyriwr" = a."id_myfyriwr"
SELECT m."enw_cyntaf", am."dyddiad_ateb" FROM "atebion_myfyriwr" am JOIN "myfyrwyr" m ON am."id_myfyriwr" = m."id_myfyriwr"
SELECT m.cyfeiriad_e_bost, a.dyddiad_ateb FROM myfyrwyr m JOIN atebion_myfyriwr am ON m.id_myfyriwr = am.id_myfyriwr ORDER BY a.dyddiad_ateb DESC
SELECT m."cyfeiriad_e_bost", a."dyddiad_ateb" FROM "atebion_myfyriwr" a JOIN "myfyrwyr" m ON a."id_myfyriwr" = m."id_myfyriwr" ORDER BY a."dyddiad_ateb" DESC
SELECT asesiad, COUNT(*) AS cyfres FROM asesiadau_myfyriwr GROUP BY asesiad ORDER BY cyfres ASC LIMIT 1
SELECT asesiad, COUNT(*) AS cyfrif_amlder FROM asesiadau_myfyriwr GROUP BY asesiad ORDER BY cyfrif_amlder ASC LIMIT 1
SELECT DISTINCT "enw_cyntaf" FROM "myfyrwyr" WHERE "id_myfyriwr" IN ( SELECT "id_myfyriwr" FROM "atebion_myfyriwr" GROUP BY "id_myfyriwr" HAVING COUNT(*) >= 2 )
SELECT DISTINCT "enw_cyntaf" FROM "myfyrwyr" WHERE "id_myfyriwr" IN ( SELECT "id_myfyriwr" FROM "atebion_myfyriwr" GROUP BY "id_myfyriwr" HAVING COUNT(*) >= 2 )
SELECT testun_ateb_dilys, COUNT(*) AS cyfradd FROM atebion_dilys GROUP BY testun_ateb_dilys ORDER BY cyfradd DESC LIMIT 1
SELECT testun_ateb_dilys, COUNT(*) AS count FROM atebion_dilys JOIN cwestiynau_mewn_arholiadau ON atebion_dilys.id_cwestiwn = cwestiynau_mewn_arholiadau.id_cwestiwn GROUP BY testun_ateb_dilys ORDER BY count DESC LIMIT 1
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu != 'M'
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu != 'M'
SELECT "rhywedd_mfu", COUNT(*) AS "nifer_myfyrwyr" FROM "myfyrwyr" GROUP BY "rhywedd_mfu"
SELECT "rhywedd_mfu", COUNT(*) AS "nifer_myfyrwyr" FROM "myfyrwyr" GROUP BY "rhywedd_mfu" ORDER BY "rhywedd_mfu"
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu IN ('F', 'M')
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu IN ('F', 'M')
SELECT DISTINCT "myfyrwyr"."enw_cyntaf" FROM "myfyrwyr" WHERE "id_myfyriwr" NOT IN ( SELECT DISTINCT "id_myfyriwr" FROM "atebion_myfyriwr" )
SELECT DISTINCT m."enw_cyntaf" FROM "myfyrwyr" m WHERE NOT EXISTS ( SELECT 1 FROM "atebion_myfyriwr" a WHERE a."id_myfyriwr" = m."id_myfyriwr" )
SELECT m."id_myfyriwr", m."enw_cyntaf", m."enw_canol", m."cyfenw", am."testun_ateb_myfyriwr", am."sylwadau" FROM "myfyrwyr" m JOIN "atebion_myfyriwr" am ON m."id_myfyriwr" = am."id_myfyriwr" WHERE am."sylwadau" IN ('Arferol', 'Absennol')
SELECT am.id_myfyriwr, am.testun_ateb_myfyriwr, am.sylwadau FROM atebion_myfyriwr am WHERE am.sylwadau LIKE '%Arferol%' AND am.sylwadau LIKE '%Absennol%'
SELECT c.cod_math_cwestiwn FROM cwestiynau c WHERE c.id_cwestiwn IN ( SELECT id_cwestiwn FROM cwestiynau_mewn_arholiadau GROUP BY id_cwestiwn HAVING COUNT(*) >= 3 )
SELECT DISTINCT cod_math_cwestiwn FROM cwestiynau_mewn_arholiadau JOIN cwestiynau ON cwestiynau_mewn_arholiadau.id_cwestiwn = cwestiynau.id_cwestiwn GROUP BY cod_math_cwestiwn HAVING COUNT(DISTINCT cwestiynau_mewn_arholiadau.id_arholiad) >= 3
SELECT * FROM myfyrwyr
SELECT m.id_myfyriwr, m.enw_cyntaf, m.enw_canol, m.cyfenw, m.rhywedd_mfu, m.cyfeiriad_myfyriwr, m.cyfeiriad_e_bost, m.ffon_symudol, m.ffon_cartref, COALESCE( (SELECT GROUP_CONCAT(a.enw_arholiad) FROM arholiadau a JOIN cwestiynau_mewn_arholiadau c ON a.id_arholiad = c.id_arholiad JOIN atebion_myfyriwr b ON c.id_arholiad = b.id_arholiad AND c.id_cwestiwn = b.id_cwestiwn WHERE b.id_myfyriwr = m.id_myfyriwr), 'Nid oes unrhyw arholiadau ar gyfer y myfyriwr hwn' ) AS arholiadau, COALESCE( (SELECT GROUP_CONCAT(c.testun_cwestiwn) FROM arholiadau a
SELECT COUNT(DISTINCT "id_cyfeiriad") AS cyfeiriadau FROM "cyfeiriadau"
SELECT COUNT(*) AS cyfeiriadau FROM cyfeiriadau
SELECT "id_cyfeiriad", "manylion_cyfeiriad" FROM "cyfeiriadau"
SELECT id_cyfeiriad, manylion_cyfeiriad FROM cyfeiriadau
SELECT COUNT(DISTINCT id_cynnyrch) AS nifer_cynhyrch FROM cynhyrchion
SELECT COUNT(*) AS cyfraddynhyrchion FROM cynhyrchion
SELECT id_cynnyrch, cod_math_cynnyrch, enw_cynnyrch FROM cynhyrchion
SELECT id_cynnyrch AS id, cod_math_cynnyrch AS codau_math, enw_cynnyrch AS enwau FROM cynhyrchion
SELECT pris_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch = 'Monitor'
SELECT id_cynnyrch, cod_math_cynnyrch, enw_cynnyrch, pris_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE '%Monitor%'
SELECT enw_cynnyrch, MIN(pris_cynnyrch) AS pris_lleiaf, AVG(pris_cynnyrch) AS cyfartalog, MAX(pris_cynnyrch) AS pris_mwyaf FROM ( SELECT DISTINCT e.id_cynnyrch, c.pris_cynnyrch, c.enw_cynnyrch FROM eitemau_archeb e JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch ) AS combined GROUP BY enw_cynnyrch
SELECT MIN(pris_cynnyrch) AS pris_lleiaf, AVG(pris_cynnyrch) AS pris_cyfartalog, MAX(pris_cynnyrch) AS pris_mwyaf FROM cynhyrchion
SELECT AVG(c.cynhyrchion.pris_cynnyrch) FROM cynhyrchion c JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch JOIN archebion_cwsmeriaid a ON e.id_archeb = a.id_archeb WHERE c.cod_math_cynnyrch = 'Dillad'
SELECT AVG(pris_cynnyrch) AS bris_cyfartalog FROM cynhyrchion WHERE cod_math_cynnyrch = 'Dillad'
SELECT COUNT(*) AS nifer_cynhyrchion FROM cynhyrchion WHERE enw_cynnyrch = 'Caledwedd'
SELECT COUNT(DISTINCT "cynhyrchion"."id_cynnyrch") FROM "cynhyrchion" WHERE "cod_math_cynnyrch" = 'Caledwedd'
SELECT "enw_cynnyrch" FROM "cynhyrchion" WHERE "pris_cynnyrch" > (SELECT AVG("pris_cynnyrch") FROM "cynhyrchion")
SELECT "enw_cynnyrch" FROM "cynhyrchion" WHERE "pris_cynnyrch" > ( SELECT AVG("pris_cynnyrch") FROM "cynhyrchion" )
SELECT c.enw_cynnyrch FROM cynhyrchion c WHERE c.cod_math_cynnyrch = 'Caledwedd' AND c.pris_cynnyrch > ( SELECT AVG(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' )
SELECT "enw_cynnyrch" FROM "cynhyrchion" WHERE "pris_cynnyrch" > ( SELECT AVG("pris_cynnyrch") FROM "cynhyrchion" WHERE "cod_math_cynnyrch" = 'Caledwedd' ) AND "cod_math_cynnyrch" = 'Caledwedd'
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Dillad' ORDER BY pris_cynnyrch DESC LIMIT 1
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch = (SELECT MAX(pris_cynnyrch) FROM cynhyrchion)
SELECT "cynhyrchion"."id_cynnyrch", "cynhyrchion"."enw_cynnyrch" FROM "cynhyrchion" WHERE "cod_math_cynnyrch" = 'Caledwedd' ORDER BY "pris_cynnyrch" DESC LIMIT 1
SELECT id_cynnyrch, enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch DESC LIMIT 1
SELECT "enw_cynnyrch" FROM "cynhyrchion" ORDER BY "pris_cynnyrch" ASC
SELECT "enw_cynnyrch" FROM "cynhyrchion" ORDER BY "pris_cynnyrch" ASC
SELECT "enw_cynnyrch", "pris_cynnyrch" FROM "cynhyrchion" WHERE "cod_math_cynnyrch" = 'Caledwedd' ORDER BY "pris_cynnyrch" DESC
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch ASC
SELECT "cod_math_cynnyrch", COUNT(*) AS "nifer_cynhyrchion" FROM "cynhyrchion" GROUP BY "cod_math_cynnyrch" ORDER BY "cod_math_cynnyrch"
SELECT "cod_math_cynnyrch", COUNT(*) AS "nifer_cynhyrchion" FROM "cynhyrchion" GROUP BY "cod_math_cynnyrch"
SELECT cod_math_cynnyrch, AVG(pris_cynnyrch) AS pris_cyfartalog FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT AVG(pris_cynnyrch) AS pris_cyfartalog_cynnyrch FROM cynhyrchion
SELECT "cod_math_cynnyrch" FROM "cynhyrchion" GROUP BY "cod_math_cynnyrch" HAVING COUNT(*) >= 2
SELECT DISTINCT c.cod_math_cynnyrch FROM eitemau_archeb ea JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch GROUP BY c.cod_math_cynnyrch HAVING COUNT(DISTINCT c.cod_math_cynnyrch) >= 2
SELECT "cod_math_cynnyrch" FROM "cynhyrchion" GROUP BY "cod_math_cynnyrch" ORDER BY COUNT(*) DESC LIMIT 1
SELECT "cod_math_cynnyrch" FROM "cynhyrchion" GROUP BY "cod_math_cynnyrch" ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(*) AS nifer_cwsmeriaid FROM cwsmeriaid
SELECT COUNT(*) AS cyfradd_cwsmeriaid FROM cwsmeriaid
SELECT id_cwsmer, enw_cwsmer FROM cwsmeriaid
SELECT id_cwsmer, enw_cwsmer FROM cwsmeriaid
SELECT cwsmeriaid.cyfeiriad_cwsmer, cwsmeriaid.ffon_cwsmer, cwsmeriaid.e_bost_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = 'Jeromy'
SELECT cyfeiriad_cwsmer, ffon_cwsmer, e_bost_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = 'Jeromy'
SELECT cod_dull_talu, COUNT(*) AS nifer_cwsmeriaid FROM cwsmeriaid GROUP BY cod_dull_talu
SELECT COUNT(DISTINCT id_cwsmer) AS nifer_gwsmeriaid FROM cwsmeriaid WHERE cod_dull_talu IS NOT NULL
SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY COUNT(*) DESC LIMIT 1
SELECT cwsmeriaid.enw_cwsmer FROM cwsmeriaid GROUP BY cwsmeriaid.enw_cwsmer HAVING COUNT(DISTINCT cwsmeriaid.cod_dull_talu) = (SELECT MIN(count) FROM (SELECT cod_dull_talu, COUNT(*) as count FROM cwsmeriaid GROUP BY cod_dull_talu))
SELECT cwsmeriaid.enw_cwsmer FROM cwsmeriaid GROUP BY cwsmeriaid.enw_cwsmer ORDER BY COUNT(DISTINCT cwsmeriaid.cod_dull_talu) ASC LIMIT 1
SELECT cwsmeriaid.cod_dull_talu, cwsmeriaid.rhif_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = 'Jeromy'
SELECT "cod_dull_talu", "rhif_cwsmer" FROM "cwsmeriaid" WHERE "enw_cwsmer" = 'Jeromy'
SELECT DISTINCT "cod_dull_talu" FROM "cwsmeriaid"
SELECT DISTINCT "cod_dull_talu" FROM "cwsmeriaid"
SELECT id_cynnyrch, cod_math_cynnyrch, enw_cynnyrch FROM cynhyrchion ORDER BY enw_cynnyrch
SELECT c.id_cynnyrch, c.enw_cynnyrch, STRING_AGG(DISTINCT e.maint_archeb, ', ') AS mathau_cynnyrch FROM cynhyrchion c LEFT JOIN eitemau_archeb e ON c.id_cynnyrch = e.id_cynnyrch GROUP BY c.id_cynnyrch, c.enw_cynnyrch ORDER BY c.enw_cynnyrch COLLATE NOCASE
SELECT "enw_cynnyrch" FROM "cynhyrchion" WHERE "id_cynnyrch" IN ( SELECT "id_cynnyrch" FROM "eitemau_archeb" GROUP BY "id_cynnyrch" HAVING COUNT(*) = (SELECT MIN(count) FROM (SELECT COUNT(*) AS count FROM "eitemau_archeb" GROUP BY "id_cynnyrch") AS subquery) )
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY COUNT(*) ASC LIMIT 1
SELECT COUNT(*) AS nifer_archebion FROM archebion_cwsmeriaid
SELECT COUNT(*) AS nifer_archebion FROM archebion_cwsmeriaid
SELECT a.id_archeb, a.dyddiad_archeb, a.cod_statws_archeb FROM archebion_cwsmeriaid a JOIN cwsmeriaid c ON a.id_cwsmer = c.id_cwsmer WHERE c.enw_cwsmer = 'Jeromy'
SELECT a.id_archeb, a.dyddiad_archeb, a.cod_statws_archeb FROM archebion_cwsmeriaid a JOIN cwsmeriaid c ON a.id_cwsmer = c.id_cwsmer WHERE c.enw_cwsmer = 'Jeromy'
SELECT cwsmeriaid.id_cwsmer, enw_cwsmer, COUNT(archebion_cwsmeriaid.id_archeb) AS nifer_archebion FROM cwsmeriaid LEFT JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer GROUP BY cwsmeriaid.id_cwsmer, enw_cwsmer
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cwsmer, COUNT(archebion_cwsmeriaid.id_archeb) AS nifer_archebion FROM cwsmeriaid LEFT JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer GROUP BY cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cwsmer ORDER BY cwsmeriaid.id_cwsmer
SELECT cwsmeriaid.id_cwsmer, enw_cwsmer, ffon_cwsmer, e_bost_cwsmer FROM cwsmeriaid JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer GROUP BY cwsmeriaid.id_cwsmer ORDER BY COUNT(archebion_cwsmeriaid.id_archeb) DESC LIMIT 1
SELECT cwsmeriaid.id_cwsmer, enw_cwsmer, ffon_cwsmer, e_bost_cwsmer FROM cwsmeriaid JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer WHERE archebion_cwsmeriaid.id_cwsmer IN ( SELECT id_cwsmer FROM archebion_cwsmeriaid GROUP BY id_cwsmer ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT cod_statws_archeb, COUNT(id_archeb) AS nifer_archebion FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY cod_statws_archeb
SELECT COUNT(DISTINCT id_archeb) AS nifer_archebion FROM archebion_cwsmeriaid WHERE cod_statws_archeb IN ( SELECT cod_statws_archeb FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb HAVING COUNT(DISTINCT cod_statws_archeb) = ( SELECT COUNT(DISTINCT cod_statws_archeb) FROM archebion_cwsmeriaid ) )
SELECT cod_statws_archeb FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_statws_archeb FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY COUNT(*) DESC LIMIT 1
SELECT cwsmeriaid.id_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN ( SELECT DISTINCT id_cwsmer FROM archebion_cwsmeriaid )
SELECT COUNT(cwsmeriaid.id_cwsmer) FROM cwsmeriaid LEFT JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer WHERE archebion_cwsmeriaid.id_archeb IS NULL
SELECT enw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN ( SELECT DISTINCT id_cynnyrch FROM eitemau_archeb JOIN archebion_cwsmeriaid ON eitemau_archeb.id_archeb = archebion_cwsmeriaid.id_archeb )
SELECT enw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN ( SELECT DISTINCT id_cynnyrch FROM eitemau_archeb JOIN archebion_cwsmeriaid ON eitemau_archeb.id_archeb = archebion_cwsmeriaid.id_archeb )
SELECT SUM(c.pris_cynnyrch) AS total_pris FROM eitemau_archeb ea JOIN cynhyrchion c ON ea.id_cynnyrch = c.id_cynnyrch WHERE c.enw_cynnyrch = 'Monitor'
SELECT COUNT(DISTINCT e."id_cynnyrch") FROM "eitemau_archeb" e JOIN "cynhyrchion" c ON e."id_cynnyrch" = c."id_cynnyrch" WHERE c."enw_cynnyrch" LIKE '%Monitor%'
SELECT COUNT(DISTINCT a.id_cwsmer) FROM archebion_cwsmeriaid a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch WHERE c.enw_cynnyrch = 'Monitor'
SELECT COUNT(DISTINCT cwsmeriaid.id_cwsmer) FROM eitemau_archeb JOIN archebion_cwsmeriaid ON eitemau_archeb.id_archeb = archebion_cwsmeriaid.id_archeb JOIN cynhyrchion ON eitemau_archeb.id_cynnyrch = cynhyrchion.id_cynnyrch WHERE cynhyrchion.enw_cynnyrch = 'Monitor'
SELECT COUNT(DISTINCT cwsmeriaid.id_cwsmer) AS nifer_gwsmeriaid_ag_archeb FROM cwsmeriaid WHERE id_cwsmer IN ( SELECT id_cwsmer FROM archebion_cwsmeriaid )
SELECT COUNT(DISTINCT id_cwsmer) FROM archebion_cwsmeriaid
SELECT cwsmeriaid.id_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN ( SELECT DISTINCT id_cwsmer FROM archebion_cwsmeriaid )
SELECT cwsmeriaid.id_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN ( SELECT DISTINCT id_cwsmer FROM archebion_cwsmeriaid )
SELECT DISTINCT a.id_archeb, a.dyddiad_archeb FROM archebion_cwsmeriaid a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch WHERE (c.pris_cynnyrch > 6) OR (SELECT COUNT(DISTINCT e2.id_cynnyrch) FROM eitemau_archeb e2 WHERE e2.id_archeb = a.id_archeb) > 3
SELECT a.id_archeb, a.dyddiad_archeb FROM archebion_cwsmeriaid a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb GROUP BY a.id_archeb, a.dyddiad_archeb HAVING COUNT(e.id_eitem_archeb) > 3 OR (SELECT COUNT(*) FROM eitemau_archeb e2 WHERE e2.id_archeb = a.id_archeb AND e2.maint_archeb LIKE '%6%') > 0
SELECT COUNT(*) AS nifer_adeiladau FROM adeilad
SELECT COUNT(*) AS cyfradd_adeiladau FROM adeilad
SELECT "enw" FROM "adeilad" ORDER BY "nifer_lloriau" DESC
SELECT "enw" FROM "adeilad" ORDER BY "nifer_lloriau" DESC
SELECT "cyfeiriad", "blwyddyn_cwblhau" FROM "adeilad" ORDER BY "blwyddyn_cwblhau" ASC
SELECT "cyfeiriad", "blwyddyn_cwblhau" FROM "adeilad" ORDER BY "blwyddyn_cwblhau" ASC
SELECT "enw", "nifer_lloriau" FROM "adeilad" WHERE "blwyddyn_cwblhau" = 1980 ORDER BY "nifer_lloriau" DESC LIMIT 1
SELECT enw, nifer_lloriau FROM adeilad WHERE blwyddyn_cwblhau = 1980 ORDER BY nifer_lloriau DESC LIMIT 1
SELECT AVG(poblogaeth) AS boblogaeth_gyfartalog FROM "rhanbarth"
SELECT AVG(poblogaeth) AS poblogaeth_gyfartalog FROM "rhanbarth"
SELECT "enw" FROM "rhanbarth" ORDER BY "enw" ASC
SELECT "enw" FROM "rhanbarth" ORDER BY "enw" ASC
SELECT rhanbarth.prifddinas FROM rhanbarth WHERE rhanbarth.arwynebedd > 10000
SELECT rhanbarth.prifddinas FROM rhanbarth WHERE arwynebedd > 10000
SELECT rhanbarth.prifddinas FROM rhanbarth ORDER BY rhanbarth.poblogaeth DESC LIMIT 1
SELECT "prifddinas" FROM "rhanbarth" ORDER BY "poblogaeth" DESC LIMIT 1
SELECT "rhanbarth"."enw" FROM "rhanbarth" ORDER BY "arwynebedd" DESC LIMIT 5
SELECT "rhanbarth"."enw" FROM "rhanbarth" ORDER BY "arwynebedd" DESC LIMIT 5
SELECT adeilad.enw AS enw_adeilad, rhanbarth.enw AS enw_rhanbarth FROM adeilad JOIN rhanbarth ON adeilad.id_rhanbarth = rhanbarth.id_rhanbarth ORDER BY adeilad.enw
SELECT a.enw AS enw_adeilad, r.enw AS enw_rhanbarth FROM adeilad a JOIN rhanbarth r ON a.id_rhanbarth = r.id_rhanbarth
SELECT r.enw AS enw_rhanbarth FROM rhanbarth r WHERE r.id_rhanbarth IN ( SELECT DISTINCT id_rhanbarth FROM adeilad GROUP BY id_rhanbarth HAVING COUNT(id_adeilad) > 1 )
SELECT r.enw FROM rhanbarth r WHERE r.id_rhanbarth IN ( SELECT DISTINCT id_rhanbarth FROM adeilad GROUP BY id_rhanbarth HAVING COUNT(id_adeilad) > 1 )
SELECT r.prifddinas FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth GROUP BY r.id_rhanbarth ORDER BY COUNT(a.id_adeilad) DESC LIMIT 1
SELECT r.enw, r.prifddinas FROM rhanbarth r JOIN adeilad a ON r.id_rhanbarth = a.id_rhanbarth GROUP BY r.id_rhanbarth ORDER BY COUNT(a.id_adeilad) DESC LIMIT 1
SELECT adeilad.cyfeiriad, rhanbarth.prifddinas FROM adeilad JOIN rhanbarth ON adeilad.id_rhanbarth = rhanbarth.id_rhanbarth
SELECT adeilad.cyfeiriad, rhanbarth.enw AS enw_rhanbarth FROM adeilad JOIN rhanbarth ON adeilad.id_rhanbarth = rhanbarth.id_rhanbarth ORDER BY adeilad.id_adeilad
SELECT SUM(adeilad.nifer_lloriau) FROM adeilad JOIN rhanbarth ON adeilad.id_rhanbarth = rhanbarth.id_rhanbarth WHERE rhanbarth.enw = 'Abruzzo'
SELECT adeilad.nifer_lloriau FROM adeilad JOIN rhanbarth ON adeilad.id_rhanbarth = rhanbarth.id_rhanbarth WHERE rhanbarth.enw = 'Abruzzo'
SELECT "blwyddyn_cwblhau", COUNT(*) AS "nifer_adeiladau" FROM "adeilad" GROUP BY "blwyddyn_cwblhau" ORDER BY "blwyddyn_cwblhau"
SELECT "blwyddyn_cwblhau", COUNT(*) AS "nifer_adeiladau" FROM "adeilad" GROUP BY "blwyddyn_cwblhau" ORDER BY "blwyddyn_cwblhau"
SELECT "blwyddyn_cwblhau" FROM "adeilad" GROUP BY "blwyddyn_cwblhau" ORDER BY COUNT(*) DESC LIMIT 1
SELECT "blwyddyn_cwblhau" FROM "adeilad" GROUP BY "blwyddyn_cwblhau" ORDER BY COUNT(*) DESC LIMIT 1
SELECT r.enw FROM "rhanbarth" r WHERE r.id_rhanbarth NOT IN ( SELECT DISTINCT "id_rhanbarth" FROM "adeilad" )
SELECT r.enw AS enw_rhanbarth FROM rhanbarth r WHERE NOT EXISTS ( SELECT 1 FROM adeilad a WHERE a.id_rhanbarth = r.id_rhanbarth )
SELECT DISTINCT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau > 20 OR nifer_lloriau < 15
SELECT DISTINCT "blwyddyn_cwblhau" FROM "adeilad" WHERE "nifer_lloriau" > 20 OR "nifer_lloriau" < 15
SELECT DISTINCT cyfeiriad FROM adeilad
SELECT DISTINCT cyfeiriad FROM adeilad
SELECT "blwyddyn_cwblhau" FROM "adeilad" ORDER BY "nifer_lloriau" DESC
SELECT "enw", "blwyddyn_cwblhau" FROM "adeilad" ORDER BY "nifer_lloriau" DESC
SELECT "manylion_sianel" FROM "sianeli" ORDER BY "manylion_sianel"
SELECT DISTINCT "manylion_sianel" FROM "sianeli" ORDER BY "manylion_sianel"
SELECT COUNT(DISTINCT "id_gwasanaeth") AS nifer_gwasanaethau FROM "gwasanaethau"
SELECT COUNT(DISTINCT "id_gwasanaeth") AS nifer_gwasanaethau FROM "gwasanaethau"
SELECT cod_math_haen_ddadansoddol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_math_haen_ddadansoddol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol ORDER BY COUNT(*) DESC LIMIT 1
SELECT g.id_gwasanaeth, g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau cga ON g.id_gwasanaeth = cga.id_gwasanaeth JOIN cwsmeriaid c ON cga.id_cwsmer = c.id_cwsmer WHERE c.manylion_cwsmer LIKE '%Hardy Kutch%'
SELECT g.id_gwasanaeth, g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau cga ON g.id_gwasanaeth = cga.id_gwasanaeth JOIN cwsmeriaid c ON cga.id_cwsmer = c.id_cwsmer WHERE c.manylion_cwsmer LIKE '%Hardy Kutch%'
SELECT g.id_gwasanaeth, g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau cga ON g.id_gwasanaeth = cga.id_gwasanaeth GROUP BY g.id_gwasanaeth HAVING COUNT(cga.id_cwsmeriaid_a_gwasanaethau) > 3
SELECT g.id_gwasanaeth, g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau cga ON g.id_gwasanaeth = cga.id_gwasanaeth GROUP BY g.id_gwasanaeth HAVING COUNT(cga.id_cwsmeriaid_a_gwasanaethau) > 3
SELECT c.id_cwsmer, c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer GROUP BY c.id_cwsmer, c.manylion_cwsmer ORDER BY COUNT(ca.id_cwsmeriaid_a_gwasanaethau) DESC LIMIT 1
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.manylion_cwsmer FROM cwsmeriaid JOIN cwsmeriaid_a_gwasanaethau ON cwsmeriaid.id_cwsmer = cwsmeriaid_a_gwasanaethau.id_cwsmer GROUP BY cwsmeriaid.id_cwsmer ORDER BY COUNT(cwsmeriaid_a_gwasanaethau.id_gwasanaeth) DESC LIMIT 1
SELECT c.id_cwsmer, c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer GROUP BY c.id_cwsmer, c.manylion_cwsmer ORDER BY COUNT(DISTINCT ca.id_gwasanaeth) DESC LIMIT 1
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.manylion_cwsmer FROM cwsmeriaid JOIN cwsmeriaid_a_gwasanaethau ON cwsmeriaid.id_cwsmer = cwsmeriaid_a_gwasanaethau.id_cwsmer GROUP BY cwsmeriaid.id_cwsmer, cwsmeriaid.manylion_cwsmer ORDER BY COUNT(DISTINCT cwsmeriaid_a_gwasanaethau.id_gwasanaeth) DESC LIMIT 1
SELECT c.id_cwsmer, c.manylion_cwsmer FROM cwsmeriaid c WHERE NOT EXISTS ( SELECT 1 FROM cwsmeriaid_a_gwasanaethau cag WHERE cag.id_cwsmer = c.id_cwsmer )
SELECT DISTINCT cwsmeriaid.manylion_cwsmer FROM cwsmeriaid WHERE id_cwsmer IN ( SELECT DISTINCT id_cwsmer FROM cwsmeriaid_a_gwasanaethau UNION SELECT DISTINCT id_cwsmer FROM rhyngweithiadau_cwsmer )
SELECT c.id_cwsmer, c.manylion_cwsmer FROM cwsmeriaid c WHERE c.id_cwsmer IN ( SELECT cwsmer.id_cwsmer FROM cwsmeriaid_a_gwasanaethau cwsmer JOIN gwasanaethau g ON cwsmer.id_gwasanaeth = g.id_gwasanaeth GROUP BY cwsmer.id_cwsmer HAVING COUNT(DISTINCT g.id_gwasanaeth) = 1 )
SELECT cwsmeriaid.manylion_cwsmer FROM cwsmeriaid_a_gwasanaethau JOIN cwsmeriaid ON cwsmeriaid_a_gwasanaethau.id_cwsmer = cwsmeriaid.id_cwsmer WHERE id_gwasanaeth IN ( SELECT id_gwasanaeth FROM cwsmeriaid_a_gwasanaethau GROUP BY id_gwasanaeth ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT COUNT(DISTINCT id_cwsmeriaid_a_gwasanaethau) AS nifer_fanylion_cwsmeriaid_a_gwasanaethau FROM cwsmeriaid_a_gwasanaethau
SELECT COUNT(DISTINCT "id_cwsmeriaid_a_gwasanaethau") AS cyfanswm_manylion FROM "cwsmeriaid_a_gwasanaethau"
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.manylion_cwsmer FROM cwsmeriaid WHERE cwsmeriaid.manylion_cwsmer LIKE '%Kutch%'
SELECT cwsmeriaid.manylion_cwsmer FROM cwsmeriaid WHERE cwsmeriaid.manylion_cwsmer LIKE '%Kutch%'
SELECT DISTINCT g.id_gwasanaeth, g.manylion_gwasanaeth FROM gwasanaethau g WHERE EXISTS ( SELECT 1 FROM cwsmeriaid_a_gwasanaethau cga JOIN cwsmeriaid c ON c.id_cwsmer = cga.id_cwsmer WHERE cga.id_gwasanaeth = g.id_gwasanaeth AND (c.manylion_cwsmer LIKE '%Hardy Kutch%') ) OR EXISTS ( SELECT 1 FROM rhyngweithiadau_cwsmer rc JOIN cwsmeriaid c ON c.id_cwsmer = rc.id_cwsmer WHERE rc.id_gwasanaeth = g.id_gwasanaeth AND rc.cod_statws = 'da' )
SELECT g.id_gwasanaeth, g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau cga ON g.id_gwasanaeth = cga.id_gwasanaeth JOIN rhyngweithiadau_cwsmer rc ON cga.id_cwsmer = rc.id_cwsmer WHERE rc.id_cwsmer IN ( SELECT id_cwsmer FROM cwsmeriaid WHERE manylion_cwsmer LIKE '%Hardy Kutch%' ) OR rc.cod_statws = 'da'
SELECT g.id_gwasanaeth, g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau cga ON g.id_gwasanaeth = cga.id_gwasanaeth JOIN cwsmeriaid c ON cga.id_cwsmer = c.id_cwsmer JOIN rhyngweithiadau_cwsmer rc ON c.id_cwsmer = rc.id_cwsmer WHERE c.manylion_cwsmer LIKE '%Hardy Kutch%' AND rc.cod_statws = 'gwael'
SELECT g.id_gwasanaeth, g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau cg ON g.id_gwasanaeth = cg.id_gwasanaeth JOIN cwsmeriaid c ON cg.id_cwsmer = c.id_cwsmer JOIN rhyngweithiadau_cwsmer rc ON c.id_cwsmer = rc.id_cwsmer WHERE c.manylion_cwsmer LIKE '%Hardy Kutch%' AND rc.cod_statws = 'gwael'
SELECT g.id_gwasanaeth, g.manylion_gwasanaeth FROM gwasanaethau g JOIN rhyngweithiadau_cwsmer r ON g.id_gwasanaeth = r.id_gwasanaeth JOIN sianeli s ON r.id_sianel = s.id_sianel WHERE s.manylion_sianel LIKE '%15 ij%'
SELECT g.id_gwasanaeth, g.manylion_gwasanaeth FROM gwasanaethau g JOIN rhyngweithiadau_cwsmer rc ON g.id_gwasanaeth = rc.id_gwasanaeth WHERE rc.id_sianel = ( SELECT s.id_sianel FROM sianeli s WHERE s.manylion_sianel LIKE '%15 ij%' )
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.manylion_cwsmer FROM cwsmeriaid JOIN rhyngweithiadau_cwsmer ON cwsmeriaid.id_cwsmer = rhyngweithiadau_cwsmer.id_cwsmer WHERE rhyngweithiadau_cwsmer.cod_statws = 'Sownd' AND rhyngweithiadau_cwsmer.manylion_gwasanaethau_a_sianeli LIKE '%gwael%'
SELECT cwsmeriaid.manylion_cwsmer FROM cwsmeriaid JOIN rhyngweithiadau_cwsmer ON cwsmeriaid.id_cwsmer = rhyngweithiadau_cwsmer.id_cwsmer WHERE rhyngweithiadau_cwsmer.cod_statws = 'Sownd' AND rhyngweithiadau_cwsmer.manylion_gwasanaethau_a_sianeli LIKE '%gwael%'
SELECT COUNT(*) AS nifer_platfformau_llwyddiannus FROM "platfform_integreiddio" WHERE "manylion_platfform_integreiddio" LIKE '%llwyddiannus%'
SELECT COUNT(*) AS nifer_platfformau_llwyddiannus FROM "platfform_integreiddio" WHERE "manylion_platfform_integreiddio" LIKE '%Llwyddiant%'
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.manylion_cwsmer FROM cwsmeriaid JOIN cwsmeriaid_a_gwasanaethau ON cwsmeriaid.id_cwsmer = cwsmeriaid_a_gwasanaethau.id_cwsmer JOIN rhyngweithiadau_cwsmer ON cwsmeriaid_a_gwasanaethau.id_gwasanaeth = rhyngweithiadau_cwsmer.id_gwasanaeth JOIN platfform_integreiddio ON rhyngweithiadau_cwsmer.id_rhyngweithiad_cwsmer = platfform_integreiddio.id_rhyngweithiad_cwsmer WHERE platfform_integreiddio.manylion_platfform_integreiddio LIKE '%aflwyddiannus%'
SELECT cwsmeriaid.manylion_cwsmer FROM cwsmeriaid JOIN rhyngweithiadau_cwsmer ON cwsmeriaid.id_cwsmer = rhyngweithiadau_cwsmer.id_cwsmer JOIN platfform_integreiddio ON rhyngweithiadau_cwsmer.id_rhyngweithiad_cwsmer = platfform_integreiddio.id_rhyngweithiad_cwsmer WHERE platfform_integreiddio.manylion_platfform_integreiddio LIKE '%Methu%'
SELECT g.id_gwasanaeth, g.manylion_gwasanaeth FROM gwasanaethau g WHERE NOT EXISTS ( SELECT 1 FROM cwsmeriaid_a_gwasanaethau ca WHERE ca.id_gwasanaeth = g.id_gwasanaeth )
SELECT g.id_gwasanaeth, g.manylion_gwasanaeth FROM gwasanaethau g WHERE NOT EXISTS ( SELECT 1 FROM cwsmeriaid_a_gwasanaethau ca WHERE ca.id_gwasanaeth = g.id_gwasanaeth )
SELECT "cod_math_haen_ddadansoddol", COUNT(*) AS "cyfrif_defnydd" FROM "haen_ddadansoddol" GROUP BY "cod_math_haen_ddadansoddol" ORDER BY "cyfrif_defnydd" DESC
SELECT "cod_math_haen_ddadansoddol", COUNT(*) AS "nifer_defnyddiadau" FROM "haen_ddadansoddol" GROUP BY "cod_math_haen_ddadansoddol" ORDER BY "cod_math_haen_ddadansoddol"
SELECT g.id_gwasanaeth, g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau cga ON g.id_gwasanaeth = cga.id_gwasanaeth WHERE cga.manylion_cwsmeriaid_a_gwasanaethau LIKE '%anfodlon%'
SELECT g.id_gwasanaeth, g.manylion_gwasanaeth FROM gwasanaethau g JOIN cwsmeriaid_a_gwasanaethau cg ON g.id_gwasanaeth = cg.id_gwasanaeth JOIN haen_ddadansoddol h ON cg.id_cwsmeriaid_a_gwasanaethau = h.id_dadansoddol WHERE h.adnabod_patrymau LIKE '%anfodlon%'
SELECT COUNT(*) AS nifer_cerbydau FROM cerbydau
SELECT COUNT(*) AS nifer_cerbydau FROM cerbydau
SELECT "enw", "blwyddyn_model" FROM "cerbydau" ORDER BY "blwyddyn_model" DESC
SELECT "enw", "blwyddyn_model" FROM "cerbydau" ORDER BY "blwyddyn_model" ASC
SELECT DISTINCT "math_o_system_yriant" FROM "cerbydau"
SELECT DISTINCT "math_o_system_yriant" FROM "cerbydau"
SELECT c.enw, c.math_o_system_yriant, c.cost_flynyddol_tanwydd FROM cerbydau c WHERE c.blwyddyn_model IN (2013, 2014)
SELECT c.enw, c.math_o_system_yriant, c.cost_flynyddol_tanwydd FROM cerbydau c WHERE c.blwyddyn_model IN (2013, 2014)
SELECT DISTINCT "math_o_system_yriant" FROM "cerbydau" WHERE "blwyddyn_model" IN (2013, 2014)
SELECT DISTINCT "math_o_system_yriant" FROM "cerbydau" WHERE "blwyddyn_model" IN (2013, 2014)
SELECT "math_o_system_yriant", COUNT(*) AS "nifer_y_cerbydau" FROM "cerbydau" GROUP BY "math_o_system_yriant" ORDER BY "math_o_system_yriant"
SELECT COUNT(DISTINCT "math_o_system_yriant") AS nifer_mathau_system_yriant FROM "cerbydau"
SELECT "math_o_system_yriant", COUNT(*) AS nifer_gerbydau FROM "cerbydau" GROUP BY "math_o_system_yriant" ORDER BY nifer_gerbydau DESC LIMIT 1
SELECT "math_o_system_yriant", COUNT(*) AS cyfradd FROM "cerbydau" GROUP BY "math_o_system_yriant" ORDER BY cyfradd DESC LIMIT 1
SELECT MIN(cost_flynyddol_tanwydd) AS isafswm, MAX(cost_flynyddol_tanwydd) AS uchafswm, AVG(cost_flynyddol_tanwydd) AS cyfartaledd FROM cerbydau
SELECT MIN("cost_flynyddol_tanwydd") AS isafswm, MAX("cost_flynyddol_tanwydd") AS uchafswm, AVG("cost_flynyddol_tanwydd") AS cyfartaledd FROM "cerbydau"
SELECT cerbydau.enw, cerbydau.blwyddyn_model FROM cerbydau WHERE cerbydau.cyfradd_economi_tanwydd_dinas <= cerbydau.cyfradd_economi_tanwydd_priffordd
SELECT cerbydau.enw, cerbydau.blwyddyn_model FROM cerbydau WHERE cerbydau.cyfradd_economi_tanwydd_dinas <= cerbydau.cyfradd_economi_tanwydd_priffordd
SELECT "math_o_system_yriant", AVG("cost_flynyddol_tanwydd") AS cyfartaledd_gost_flynyddol FROM cerbydau WHERE "id" IN ( SELECT "id_cerbydau" FROM "hanes_rhentu" GROUP BY "id_cerbydau" HAVING COUNT(*) >= 2 ) GROUP BY "math_o_system_yriant" ORDER BY "math_o_system_yriant"
SELECT "math_o_system_yriant", AVG("cost_flynyddol_tanwydd") AS "cost_flynyddol_tanwydd_gyfartalog" FROM "cerbydau" WHERE "id" IN ( SELECT "id_cerbydau" FROM "hanes_rhentu" GROUP BY "id_cerbydau" HAVING COUNT(*) >= 2 ) GROUP BY "math_o_system_yriant" ORDER BY "math_o_system_yriant"
SELECT cwsmeriaid.enw, cwsmeriaid.oedran, cwsmeriaid.credyd_aelodaeth FROM cwsmeriaid
SELECT cwsmeriaid.enw, cwsmeriaid.oedran, cwsmeriaid.credyd_aelodaeth FROM cwsmeriaid
SELECT cwsmeriaid.enw, cwsmeriaid.oedran FROM cwsmeriaid ORDER BY cwsmeriaid.credyd_aelodaeth DESC LIMIT 1
SELECT cwsmeriaid.enw, cwsmeriaid.oedran FROM cwsmeriaid ORDER BY cwsmeriaid.credyd_aelodaeth DESC LIMIT 1
SELECT AVG("oedran") FROM "cwsmeriaid" WHERE "credyd_aelodaeth" > (SELECT AVG("credyd_aelodaeth") FROM "cwsmeriaid")
SELECT AVG("oedran") AS oedran_cyfartalog FROM "cwsmeriaid" WHERE "credyd_aelodaeth" > (SELECT AVG("credyd_aelodaeth") FROM "cwsmeriaid")
SELECT g.* FROM "gostyngiad" g
SELECT * FROM gostyngiad
SELECT c.enw AS enw_cerbyd, SUM(h.cyfanswm_oriau) AS cyfanswm_oriau FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau GROUP BY c.enw
SELECT cerbydau.enw, SUM(hanes_rhentu.cyfanswm_oriau) AS cyfanswm_oriau FROM cerbydau JOIN hanes_rhentu ON cerbydau.id = hanes_rhentu.id_cerbydau GROUP BY cerbydau.enw
SELECT cerbydau.enw FROM cerbydau WHERE id NOT IN ( SELECT id_cerbydau FROM hanes_rhentu )
SELECT cerbydau.enw FROM cerbydau WHERE id NOT IN ( SELECT id_cerbydau FROM hanes_rhentu )
SELECT cwsmeriaid.enw FROM cwsmeriaid WHERE cwsmeriaid.id IN ( SELECT DISTINCT id_cwsmer FROM hanes_rhentu GROUP BY id_cwsmer HAVING COUNT(*) >= 2 )
SELECT cwsmeriaid.enw FROM cwsmeriaid WHERE id IN ( SELECT id_cwsmer FROM hanes_rhentu GROUP BY id_cwsmer HAVING COUNT(*) >= 2 )
SELECT cerbydau.enw, cerbydau.blwyddyn_model FROM cerbydau JOIN hanes_rhentu ON cerbydau.id = hanes_rhentu.id_cerbydau GROUP BY cerbydau.id, cerbydau.enw, cerbydau.blwyddyn_model ORDER BY COUNT(hanes_rhentu.id) DESC LIMIT 1
SELECT cerbydau.enw, cerbydau.blwyddyn_model FROM cerbydau JOIN hanes_rhentu ON cerbydau.id = hanes_rhentu.id_cerbydau GROUP BY cerbydau.id ORDER BY COUNT(*) DESC LIMIT 1
SELECT cerbydau.enw, SUM(hanes_rhentu.cyfanswm_oriau) AS cyfanswm_oriau FROM cerbydau LEFT JOIN hanes_rhentu ON cerbydau.id = hanes_rhentu.id_cerbydau GROUP BY cerbydau.enw ORDER BY cyfanswm_oriau DESC
SELECT cerbydau.enw FROM hanes_rhentu JOIN cerbydau ON hanes_rhentu.id_cerbydau = cerbydau.id ORDER BY hanes_rhentu.cyfanswm_oriau ASC
SELECT g.enw FROM gostyngiad g JOIN hanes_rhentu hr ON g.id = hr.id_gostyngiad GROUP BY g.id, g.enw ORDER BY COUNT(hr.id) DESC LIMIT 1
SELECT g.enw FROM gostyngiad g JOIN hanes_rhentu hr ON g.id = hr.id_gostyngiad GROUP BY g.id, g.enw ORDER BY COUNT(hr.id) DESC LIMIT 1
SELECT cwsmeriaid.enw, cerbydau.math_o_system_yriant FROM hanes_rhentu JOIN cerbydau ON hanes_rhentu.id_cerbydau = cerbydau.id JOIN cwsmeriaid ON hanes_rhentu.id_cwsmer = cwsmeriaid.id WHERE hanes_rhentu.cyfanswm_oriau > 30
SELECT cerbydau.enw, cerbydau.math_o_system_yriant FROM cerbydau JOIN hanes_rhentu ON cerbydau.id = hanes_rhentu.id_cerbydau WHERE hanes_rhentu.cyfanswm_oriau > 30
SELECT "math_o_system_yriant", AVG("cyfradd_economi_tanwydd_dinas") AS cyfradd_dinas, AVG("cyfradd_economi_tanwydd_priffordd") AS cyfradd_priffordd FROM "cerbydau" GROUP BY "math_o_system_yriant"
SELECT "math_o_system_yriant", AVG("cyfradd_economi_tanwydd_dinas") AS "gyfradd_economi_tanwydd_dinas_gyfartalog", AVG("cyfradd_economi_tanwydd_priffordd") AS "gyfradd_economi_tanwydd_priffordd_gyfartalog" FROM "cerbydau" GROUP BY "math_o_system_yriant"
SELECT AVG("swm_benthyciad") AS swm_cyfartalog_benthyciad FROM "benthyciadau_myfyriwr"
SELECT AVG("swm_benthyciad") AS cyfartalog_benthyciad FROM "benthyciadau_myfyriwr" WHERE "swm_benthyciad" IS NOT NULL
SELECT m."id_myfyriwr", m."data_bywgraffyddol" FROM "myfyrwyr" m WHERE m."id_myfyriwr" IN ( SELECT "id_myfyriwr" FROM "dosbarthiadau" GROUP BY "id_myfyriwr" HAVING COUNT(*) >= 2 ) OR m."id_myfyriwr" IN ( SELECT "id_myfyriwr" FROM "cadwn_ol" GROUP BY "id_myfyriwr" HAVING COUNT(*) < 2 )
SELECT m."id_myfyriwr", m."data_bywgraffyddol" FROM "myfyrwyr" m WHERE EXISTS ( SELECT 1 FROM "dosbarthiadau" d WHERE d."id_myfyriwr" = m."id_myfyriwr" AND (SELECT COUNT(*) FROM "dosbarthiadau" WHERE "id_myfyriwr" = m."id_myfyriwr") >= 2 ) OR EXISTS ( SELECT 1 FROM "cadwn_ol" c WHERE c."id_myfyriwr" = m."id_myfyriwr" AND (SELECT COUNT(*) FROM "cadwn_ol" WHERE "id_myfyriwr" = m."id_myfyriwr") < 2 )
SELECT a.id_athro, a.manylion_athro FROM athrawon a WHERE EXISTS ( SELECT 1 FROM dosbarthiadau d WHERE d.id_athro = a.id_athro AND d.manylion_dosbarth LIKE '%data%' ) AND NOT EXISTS ( SELECT 1 FROM dosbarthiadau d WHERE d.id_athro = a.id_athro AND d.manylion_dosbarth LIKE '%rhwyd%' )
SELECT DISTINCT a."id_athro", a."manylion_athro" FROM "athrawon" a WHERE EXISTS ( SELECT 1 FROM "dosbarthiadau" d WHERE d."id_athro" = a."id_athro" AND d."manylion_dosbarth" LIKE '%data%' ) AND NOT EXISTS ( SELECT 1 FROM "dosbarthiadau" d WHERE d."id_athro" = a."id_athro" AND d."manylion_dosbarth" LIKE '%rhwyd%' )
SELECT m."data_bywgraffyddol" FROM "myfyrwyr" m WHERE NOT EXISTS ( SELECT 1 FROM "cadwn_ol" co WHERE co."id_myfyriwr" = m."id_myfyriwr" ) AND NOT EXISTS ( SELECT 1 FROM "benthyciadau_myfyriwr" b WHERE b."id_myfyriwr" = m."id_myfyriwr" )
SELECT m."data_bywgraffyddol" FROM "myfyrwyr" m WHERE NOT EXISTS ( SELECT 1 FROM "benthyciadau_myfyriwr" b WHERE b."id_myfyriwr" = m."id_myfyriwr" ) AND NOT EXISTS ( SELECT 1 FROM "cadwn_ol" c WHERE c."id_myfyriwr" = m."id_myfyriwr" )
SELECT b."id_benthyciad_myfyriwr", b."swm_benthyciad", b."dyddiad_benthyciad" FROM "benthyciadau_myfyriwr" b WHERE b."id_myfyriwr" IN ( SELECT "id_myfyriwr" FROM "cyflawniadau" GROUP BY "id_myfyriwr" HAVING COUNT(*) >= 2 )
SELECT b."id_benthyciad_myfyriwr", b."dyddiad_benthyciad", b."swm_benthyciad" FROM "benthyciadau_myfyriwr" b WHERE b."id_myfyriwr" IN ( SELECT "id_myfyriwr" FROM "cyflawniadau" GROUP BY "id_myfyriwr" HAVING COUNT(*) >= 2 )
SELECT a.id_athro, a.manylion_athro, COUNT(d.id_dosbarth) AS nifer_cyrsiau FROM athrawon a JOIN dosbarthiadau d ON a.id_athro = d.id_athro GROUP BY a.id_athro, a.manylion_athro ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT a.id_athro, a.manylion_athro, COUNT(d.id_dosbarth) AS nifer_cyrsiau FROM athrawon a JOIN dosbarthiadau d ON a.id_athro = d.id_athro GROUP BY a.id_athro, a.manylion_athro ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT DISTINCT mcc.disgrifiad_math_cadwn_ol FROM cadwn_ol co JOIN math_cadwn_ol_cyfeirio mcc ON co.cod_math_cadwn_ol = mcc.cod_math_cadwn_ol
SELECT mcc.disgrifiad_math_cadwn_ol FROM cadwn_ol co JOIN math_cadwn_ol_cyfeirio mcc ON co.cod_math_cadwn_ol = mcc.cod_math_cadwn_ol
SELECT m."id_myfyriwr", m."data_bywgraffyddol", m."manylion_myfyriwr", c."manylion_cyfeiriad", t."disgrifiad_math_cyfeiriad" FROM "myfyrwyr" m JOIN "cyfeiriadau_myfyrwyr" cm ON m."id_myfyriwr" = cm."id_myfyriwr" JOIN "cyfeiriadau" c ON cm."id_cyfeiriad" = c."id_cyfeiriad" JOIN "mathau_cyfeiriad_cyfeirio" t ON cm."cod_math_cyfeiriad" = t."cod_math_cyfeiriad"
SELECT m."id_myfyriwr", m."data_bywgraffyddol", c."manylion_cyfeiriad" AS "manylion_cyfeiriad", mcc."disgrifiad_math_cyfeiriad" FROM "myfyrwyr" m JOIN "cyfeiriadau_myfyrwyr" cm ON m."id_myfyriwr" = cm."id_myfyriwr" JOIN "cyfeiriadau" c ON cm."id_cyfeiriad" = c."id_cyfeiriad" JOIN "mathau_cyfeiriad_cyfeirio" mcc ON cm."cod_math_cyfeiriad" = mcc."cod_math_cyfeiriad" WHERE cm."id_myfyriwr" = m."id_myfyriwr"
SELECT m."id_myfyriwr", m."data_bywgraffyddol", c."manylion_cyfeiriad" FROM "myfyrwyr" m JOIN "cyfeiriadau_myfyrwyr" cm ON m."id_myfyriwr" = cm."id_myfyriwr" JOIN "cyfeiriadau" c ON cm."id_cyfeiriad" = c."id_cyfeiriad"
SELECT m."manylion_myfyriwr", m."data_bywgraffyddol", c."manylion_cyfeiriad" FROM "myfyrwyr" m JOIN "cyfeiriadau_myfyrwyr" cm ON m."id_myfyriwr" = cm."id_myfyriwr" JOIN "cyfeiriadau" c ON cm."id_cyfeiriad" = c."id_cyfeiriad"
SELECT myfyrwyr.id_myfyriwr, myfyrwyr."data_bywgraffyddol", trawsgrifiadau."dyddiad_trawsgrifiad" FROM myfyrwyr LEFT JOIN trawsgrifiadau ON myfyrwyr.id_myfyriwr = trawsgrifiadau.id_myfyriwr ORDER BY myfyrwyr.id_myfyriwr
SELECT m."id_myfyriwr", m."data_bywgraffyddol", t."dyddiad_trawsgrifiad" FROM "myfyrwyr" m LEFT JOIN "trawsgrifiadau" t ON m."id_myfyriwr" = t."id_myfyriwr"
SELECT m.id_myfyriwr, COUNT(*) AS cyfradd, mm.manylion_monitro_ymddygiad FROM monitro_ymddygiad mm JOIN myfyrwyr m ON mm.id_myfyriwr = m.id_myfyriwr GROUP BY mm.id_myfyriwr, mm.manylion_monitro_ymddygiad ORDER BY cyfradd DESC LIMIT 1
SELECT id_monitro_ymddygiad, manylion_monitro_ymddygiad FROM ( SELECT manylion_monitro_ymddygiad, COUNT(*) as cyfrif FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad ORDER BY cyfrif DESC LIMIT 1 ) AS canlyniad_mwyaf_cyffredin
SELECT m."data_bywgraffyddol", m."manylion_myfyriwr" FROM "myfyrwyr" m WHERE m."id_myfyriwr" IN ( SELECT "id_myfyriwr" FROM "cyflawniadau" c WHERE c."cod_math_cyflawniad" IN ( SELECT "cod_math_cyflawniad" FROM "cyflawniadau" GROUP BY "cod_math_cyflawniad" HAVING COUNT(*) = ( SELECT MAX(count) FROM ( SELECT COUNT(*) as count FROM "cyflawniadau" GROUP BY "cod_math_cyflawniad" ) as max_counts ) ) AND m."id_myfyriwr" IN ( SELECT "id_myfyriwr" FROM "monitro_ymddygiad" WHERE "id_myfyriwr" IN ( SELECT "id_myfyriwr" FROM "cyflawniadau" WHERE "cod_math_cyflawniad" IN ( SELECT "cod_math_c
SELECT m."data_bywgraffyddol", m."manylion_myfyriwr" FROM "myfyrwyr" m WHERE m."id_myfyriwr" IN ( SELECT "id_myfyriwr" FROM "cyflawniadau" c WHERE c."cod_math_cyflawniad" IN ( SELECT "cod_math_cyflawniad" FROM "cyflawniadau" GROUP BY "cod_math_cyflawniad" HAVING COUNT(*) = (SELECT MAX(count) FROM (SELECT COUNT(*) AS count FROM "cyflawniadau" GROUP BY "cod_math_cyflawniad") AS max_counts) ) AND m."id_myfyriwr" IN ( SELECT "id_myfyriwr" FROM "monitro_ymddygiad" GROUP BY "id_myfyriwr" HAVING COUNT(*) = 3 ) )
SELECT m."data_bywgraffyddol" FROM "myfyrwyr" m WHERE m."id_myfyriwr" IN ( SELECT "id_myfyriwr" FROM "monitro_ymddygiad" GROUP BY "id_myfyriwr" HAVING COUNT(DISTINCT "manylion_monitro_ymddygiad") = 1 ) AND m."id_myfyriwr" IN ( SELECT "id_myfyriwr" FROM "monitro_ymddygiad" GROUP BY "manylion_monitro_ymddygiad" ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT m."data_bywgraffyddol" FROM "myfyrwyr" m JOIN ( SELECT "id_myfyriwr", COUNT(*) AS cyfradd FROM "monitro_ymddygiad" GROUP BY "id_myfyriwr" ORDER BY cyfradd DESC LIMIT 1 ) AS most_common ON m."id_myfyriwr" = most_common."id_myfyriwr"
SELECT m."data_bywgraffyddol", d."dyddiad_digwyddiad" FROM "myfyrwyr" m JOIN "digwyddiadau_myfyriwr" d ON m."id_myfyriwr" = d."id_myfyriwr"
SELECT m."data_bywgraffyddol", d."dyddiad_digwyddiad" FROM "myfyrwyr" m JOIN "digwyddiadau_myfyriwr" d ON m."id_myfyriwr" = d."id_myfyriwr" WHERE d."id_digwyddiad" IN ( SELECT "id_digwyddiad" FROM "digwyddiadau_myfyriwr" GROUP BY "id_myfyriwr" HAVING COUNT(*) > 0 )
SELECT m.cod_math_digwyddiad, mdc.disgrifiad_math_digwyddiad, COUNT(*) AS nifer_fyfyrwyr FROM digwyddiadau_myfyriwr dm JOIN mathau_digwyddiad_cyfeirio mdc ON dm.cod_math_digwyddiad = mdc.cod_math_digwyddiad GROUP BY dm.cod_math_digwyddiad, mdc.disgrifiad_math_digwyddiad ORDER BY nifer_fyfyrwyr DESC LIMIT 1
SELECT m.cod_math_digwyddiad, mdc.disgrifiad_math_digwyddiad, COUNT(DISTINCT d.id_myfyriwr) AS nifer_myfyrwyr FROM digwyddiadau_myfyriwr d JOIN mathau_digwyddiad_cyfeirio mdc ON d.cod_math_digwyddiad = mdc.cod_math_digwyddiad GROUP BY d.cod_math_digwyddiad, mdc.disgrifiad_math_digwyddiad ORDER BY nifer_myfyrwyr DESC LIMIT 1
SELECT c.id_cyflawniad, mcc.disgrifiad_math_cyflawniad AS "disgrifiad_math", cy.manylion_cyflawniad AS "manylion_cyflawniad", cy.dyddiad_cyflawniad AS "dyddiad_cyflawniad" FROM cyflawniadau cy JOIN math_cyflawniad_cyfeirio mcc ON cy.cod_math_cyflawniad = mcc.cod_math_cyflawniad ORDER BY cy.id_cyflawniad
SELECT c.id_cyflawniad, cy.cod_math_cyflawniad, cy.disgrifiad_math_cyflawniad, c.manylion_cyflawniad, c.manylion_eraill FROM cyflawniadau c JOIN math_cyflawniad_cyfeirio cy ON c.cod_math_cyflawniad = cy.cod_math_cyflawniad
SELECT COUNT(DISTINCT a.id_athro) AS nifer_athrawon FROM athrawon a JOIN dosbarthiadau d ON a.id_athro = d.id_athro WHERE d.id_myfyriwr IN ( SELECT id_myfyriwr FROM myfyrwyr WHERE id_myfyriwr NOT IN ( SELECT DISTINCT id_myfyriwr FROM cyflawniadau ) )
SELECT COUNT(DISTINCT a.id_athro) AS nifer_athrawon FROM athrawon a WHERE NOT EXISTS ( SELECT 1 FROM dosbarthiadau d JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr JOIN cyflawniadau c ON m.id_myfyriwr = c.id_myfyriwr WHERE d.id_athro = a.id_athro )
SELECT "dyddiad_trawsgrifiad", "manylion_trawsgrifiad" FROM "trawsgrifiadau" ORDER BY "dyddiad_trawsgrifiad"
SELECT "id_trawsgrifiad", "dyddiad_trawsgrifiad", "manylion_trawsgrifiad" FROM "trawsgrifiadau"
SELECT mcc.disgrifiad_math_cyflawniad AS "god math y cyflawniad", c.manylion_cyflawniad AS "manylion y cyflawniad", c.dyddiad_cyflawniad AS "dyddiad y cyflawniad" FROM cyflawniadau c JOIN math_cyflawniad_cyfeirio mcc ON c.cod_math_cyflawniad = mcc.cod_math_cyflawniad ORDER BY c.dyddiad_cyflawniad
SELECT mcc.cod_math_cyflawniad AS "cod_math", cyflawniad.manylion_cyflawniad AS "manylion", cyflawniad.dyddiad_cyflawniad AS "dyddiad" FROM cyflawniad JOIN math_cyflawniad_cyfeirio mcc ON cyflawniad.cod_math_cyflawniad = mcc.cod_math_cyflawniad
SELECT dyddiad_ac_amser_dechrau_cadwn_ol AS amser_dechrau, dyddiad_ac_amser_gorffen_cadwn_ol AS amser_gorffen FROM cadwn_ol ORDER BY id_cadwn_ol
SELECT "dyddiad_ac_amser_dechrau_cadwn_ol" AS "Amser Dechrau", "dyddiad_ac_amser_gorffen_cadwn_ol" AS "Amser Gorffen" FROM "cadwn_ol"
SELECT "data_bywgraffyddol" FROM "myfyrwyr" WHERE "data_bywgraffyddol" LIKE '%Suite%'
SELECT "myfyrwyr"."data_bywgraffyddol" FROM "myfyrwyr" WHERE "manylion_myfyriwr" LIKE '%Suite%'
SELECT a."manylion_athro" AS athro, m."manylion_myfyriwr" AS myfyriwr FROM "dosbarthiadau" d JOIN "athrawon" a ON d."id_athro" = a."id_athro" JOIN "myfyrwyr" m ON d."id_myfyriwr" = m."id_myfyriwr" WHERE d."id_dosbarth" IN ( SELECT "id_dosbarth" FROM "dosbarthiadau" GROUP BY "id_dosbarth" HAVING COUNT(DISTINCT "id_athro") = 1 AND COUNT(DISTINCT "id_myfyriwr") > 1 )
SELECT d.id_athro, a.manylion_athro, d.id_myfyriwr, m.manylion_myfyriwr FROM dosbarthiadau d JOIN athrawon a ON d.id_athro = a.id_athro JOIN myfyrwyr m ON d.id_myfyriwr = m.id_myfyriwr
SELECT id_athro, COUNT(*) AS nifer_dosbarthiau FROM dosbarthiadau GROUP BY id_athro ORDER BY nifer_dosbarthiau DESC LIMIT 1
SELECT a.id_athro, COUNT(d.id_dosbarth) AS nifer_cyrsiau FROM athrawon a JOIN dosbarthiadau d ON a.id_athro = d.id_athro GROUP BY a.id_athro ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT id_myfyriwr, COUNT(*) AS nifer_cyrsiau FROM dosbarthiadau GROUP BY id_myfyriwr ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT m.id_myfyriwr, COUNT(d.id_dosbarth) AS nifer_cyrsiau FROM myfyrwyr m JOIN dosbarthiadau d ON m.id_myfyriwr = d.id_myfyriwr GROUP BY m.id_myfyriwr ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT m.id_myfyriwr, m.manylion_myfyriwr FROM myfyrwyr m JOIN dosbarthiadau d ON m.id_myfyriwr = d.id_myfyriwr GROUP BY m.id_myfyriwr HAVING COUNT(d.id_dosbarth) = 2
SELECT m.id_myfyriwr, m.data_bywgraffyddol, m.manylion_myfyriwr FROM myfyrwyr m JOIN dosbarthiadau d ON m.id_myfyriwr = d.id_myfyriwr WHERE d.id_dosbarth IN ( SELECT id_dosbarth FROM dosbarthiadau GROUP BY id_dosbarth HAVING COUNT(*) = 2 )
SELECT mcc.cod_math_cadwn_ol, mcc.disgrifiad_math_cadwn_ol, COUNT(co.id_cadwn_ol) AS cyfrifiad FROM math_cadwn_ol_cyfeirio mcc JOIN cadwn_ol co ON mcc.cod_math_cadwn_ol = co.cod_math_cadwn_ol GROUP BY mcc.cod_math_cadwn_ol, mcc.disgrifiad_math_cadwn_ol ORDER BY cyfrifiad ASC LIMIT 1
SELECT mcc.cod_math_cadwn_ol, mcc.disgrifiad_math_cadwn_ol, COUNT(co.id_cadwn_ol) AS cyfradd FROM math_cadwn_ol_cyfeirio mcc JOIN cadwn_ol co ON mcc.cod_math_cadwn_ol = co.cod_math_cadwn_ol GROUP BY mcc.cod_math_cadwn_ol, mcc.disgrifiad_math_cadwn_ol ORDER BY cyfradd DESC LIMIT 1
SELECT m."data_bywgraffyddol", m."manylion_myfyriwr" FROM "myfyrwyr" m WHERE EXISTS ( SELECT 1 FROM "benthyciadau_myfyriwr" b WHERE b."id_myfyriwr" = m."id_myfyriwr" AND b."swm_benthyciad" > ( SELECT AVG("swm_benthyciad") FROM "benthyciadau_myfyriwr" ) )
SELECT m."id_myfyriwr", m."data_bywgraffyddol", m."manylion_myfyriwr" FROM "myfyrwyr" m WHERE m."id_myfyriwr" IN ( SELECT b."id_myfyriwr" FROM "benthyciadau_myfyriwr" b WHERE b."swm_benthyciad" > ( SELECT AVG("swm_benthyciad") FROM "benthyciadau_myfyriwr" ) )
SELECT MIN(dyddiad_benthyciad) AS dyddiad_cynharaf_benthyciad FROM benthyciadau_myfyriwr
SELECT MIN(dyddiad_benthyciad) AS ddyddiad_cynharaf_benthyciad FROM benthyciadau_myfyriwr
SELECT "myfyrwyr"."data_bywgraffyddol" FROM "myfyrwyr" JOIN "benthyciadau_myfyriwr" ON "myfyrwyr"."id_myfyriwr" = "benthyciadau_myfyriwr"."id_myfyriwr" WHERE "benthyciadau_myfyriwr"."swm_benthyciad" = (SELECT MIN("swm_benthyciad") FROM "benthyciadau_myfyriwr")
SELECT m."data_bywgraffyddol" FROM "myfyrwyr" m INNER JOIN "benthyciadau_myfyriwr" b ON m."id_myfyriwr" = b."id_myfyriwr" WHERE b."swm_benthyciad" = (SELECT MIN("swm_benthyciad") FROM "benthyciadau_myfyriwr")
SELECT t.dyddiad_trawsgrifiad FROM trawsgrifiadau t JOIN benthyciadau_myfyriwr b ON t.id_myfyriwr = b.id_myfyriwr WHERE b.swm_benthyciad = (SELECT MAX(swm_benthyciad) FROM benthyciadau_myfyriwr)
SELECT t.dyddiad_trawsgrifiad FROM trawsgrifiadau t JOIN benthyciadau_myfyriwr b ON t.id_myfyriwr = b.id_myfyriwr WHERE b.id_myfyriwr IN ( SELECT id_myfyriwr FROM benthyciadau_myfyriwr GROUP BY id_myfyriwr ORDER BY SUM(swm_benthyciad) DESC LIMIT 1 )
SELECT a.manylion_athro FROM athrawon a JOIN dosbarthiadau d ON a.id_athro = d.id_athro WHERE d.id_myfyriwr IN ( SELECT m.id_myfyriwr FROM myfyrwyr m JOIN trawsgrifiadau t ON m.id_myfyriwr = t.id_myfyriwr ORDER BY t.dyddiad_trawsgrifiad ASC LIMIT 1 )
SELECT a."manylion_athro" FROM "athrawon" a JOIN "dosbarthiadau" d ON a."id_athro" = d."id_athro" WHERE d."id_myfyriwr" IN ( SELECT "id_myfyriwr" FROM "trawsgrifiadau" ORDER BY "dyddiad_trawsgrifiad" LIMIT 1 )
SELECT id_myfyriwr, SUM(swm_benthyciad) AS cyfanswm_benthyciad FROM benthyciadau_myfyriwr GROUP BY id_myfyriwr ORDER BY id_myfyriwr
SELECT m.id_myfyriwr, SUM(b.swm_benthyciad) AS cyfanswm_benthyciad FROM myfyrwyr m LEFT JOIN benthyciadau_myfyriwr b ON m.id_myfyriwr = b.id_myfyriwr GROUP BY m.id_myfyriwr ORDER BY m.id_myfyriwr
SELECT m.id_myfyriwr, m.data_bywgraffyddol, COUNT(d.id_dosbarth) AS cyfrif_cyrsiau FROM myfyrwyr m LEFT JOIN dosbarthiadau d ON m.id_myfyriwr = d.id_myfyriwr GROUP BY m.id_myfyriwr, m.data_bywgraffyddol ORDER BY m.id_myfyriwr
SELECT m.id_myfyriwr, m.data_bywgraffyddol, COUNT(d.id_dosbarth) AS nifer_cyrsiau FROM myfyrwyr m LEFT JOIN dosbarthiadau d ON m.id_myfyriwr = d.id_myfyriwr GROUP BY m.id_myfyriwr, m.data_bywgraffyddol
SELECT COUNT(DISTINCT "id_myfyriwr") FROM "cadwn_ol"
SELECT COUNT(DISTINCT "id_myfyriwr") AS nifer_myfyrwyr_cadwn_ol FROM "cadwn_ol"
SELECT mcc.cod_math_cyfeiriad, mcc.disgrifiad_math_cyfeiriad FROM mathau_cyfeiriad_cyfeirio mcc JOIN cyfeiriadau_myfyrwyr cm ON mcc.cod_math_cyfeiriad = cm.cod_math_cyfeiriad GROUP BY mcc.cod_math_cyfeiriad, mcc.disgrifiad_math_cyfeiriad ORDER BY COUNT(*) DESC LIMIT 1
SELECT mcc.cod_math_cyfeiriad, mcc.disgrifiad_math_cyfeiriad, COUNT(*) AS cyfradd FROM cyfeiriadau_myfyriwr cm JOIN mathau_cyfeiriad_cyfeirio mcc ON cm.cod_math_cyfeiriad = mcc.cod_math_cyfeiriad GROUP BY mcc.cod_math_cyfeiriad, mcc.disgrifiad_math_cyfeiriad ORDER BY cyfradd DESC LIMIT 1
SELECT m."data_bywgraffyddol" FROM "myfyrwyr" m WHERE NOT EXISTS ( SELECT 1 FROM "benthyciadau_myfyriwr" b WHERE b."id_myfyriwr" = m."id_myfyriwr" ) AND EXISTS ( SELECT 1 FROM "digwyddiadau_myfyriwr" d WHERE d."id_myfyriwr" = m."id_myfyriwr" )
SELECT m."data_bywgraffyddol" FROM "myfyrwyr" m WHERE NOT EXISTS ( SELECT 1 FROM "benthyciadau_myfyriwr" b WHERE b."id_myfyriwr" = m."id_myfyriwr" ) AND EXISTS ( SELECT 1 FROM "digwyddiadau_myfyriwr" d WHERE d."id_myfyriwr" = m."id_myfyriwr" )
SELECT m.id_myfyriwr, cyfeiriad_myfyrwyr.dyddiad_o AS amser_dechrau, cyfeiriad_myfyrwyr.dyddiad_tan AS amser_gorffen FROM myfyrwyr m JOIN cyfeiriad_myfyrwyr cm ON m.id_myfyriwr = cm.id_myfyriwr JOIN (SELECT id_myfyriwr FROM trawsgrifiadau GROUP BY id_myfyriwr HAVING COUNT(id_trawsgrifiad) = 2) t ON m.id_myfyriwr = t.id_myfyriwr
SELECT c.id_cyfeiriad_myfyriwr, cyfeiriadau.manylion_cyfeiriad, mathau_cyfeiriad_cyfeirio.disgrifiad_math_cyfeiriad, cyfeiriadau_myfyrwyr.dyddiad_o, cyfeiriadau_myfyrwyr.dyddiad_tan FROM cyfeiriadau_myfyrwyr JOIN cyfeiriadau ON cyfeiriadau_myfyrwyr.id_cyfeiriad = cyfeiriadau.id_cyfeiriad JOIN mathau_cyfeiriad_cyfeirio ON cyfeiriadau_myfyrwyr.cod_math_cyfeiriad = mathau_cyfeiriad_cyfeirio.cod_math_cyfeiriad WHERE cyfeiriadau_myfyrwyr.id_myfyriwr IN ( SELECT DISTINCT id_myfyriwr FROM trawsgriifiadau GROUP BY id_myfyriwr HAVING COUNT(id_trawsgrifiad)
SELECT MIN(dyddiad_ac_amser_dechrau_cadwn_ol) AS dyddiad_dechreuad_cynhar FROM cadwn_ol
SELECT MIN("dyddiad_ac_amser_dechrau_cadwn_ol") AS "dyddiad_dechrau_cadwn_ol" FROM "cadwn_ol"
SELECT DISTINCT awdur.enw FROM awdur
SELECT DISTINCT awdur.enw FROM awdur
SELECT cleient.enw, cleient.cyfeiriad FROM cleient
SELECT cleient.enw, cleient.cyfeiriad FROM cleient
SELECT llyfr.teitl, llyfr.isbn, llyfr.pris_gwerthu FROM llyfr
SELECT llyfr.isbn, llyfr.teitl, llyfr.pris_gwerthu FROM llyfr
SELECT COUNT(DISTINCT l.isbn) AS cyfwerth_llyfrau FROM "llyfr" l
SELECT COUNT(DISTINCT "isbn") AS cyfradd_llyfrau FROM "llyfr"
SELECT COUNT(DISTINCT awdur.id_awdur) AS faint_awduron FROM awdur
SELECT COUNT(DISTINCT awdur) FROM awdur
SELECT COUNT(DISTINCT "id_cleient") AS cleientiaid FROM "cleient"
SELECT COUNT(DISTINCT "id_cleient") FROM "cleient"
SELECT "enw", "cyfeiriad" FROM "cleient" ORDER BY "enw" COLLATE NOCASE
SELECT cleient.enw, cleient.cyfeiriad FROM cleient ORDER BY cleient.enw COLLATE NOCASE
SELECT DISTINCT l.teitl, a.enw FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur
SELECT l.teitl AS enw_lyfr, a.enw AS enw_awdur FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur
SELECT a.id_archeb, c.enw AS enw_cleient FROM archebion a JOIN cleient c ON a.id_cleient = c.id_cleient
SELECT a.id_archeb, c.enw AS cleient_enw FROM archebion a JOIN cleient c ON a.id_cleient = c.id_cleient
SELECT awdur.enw, COUNT(llyfr_awdur.isbn) AS nifer_lyfrau FROM awdur JOIN llyfr_awdur ON awdur.id_awdur = llyfr_awdur.awdur GROUP BY awdur.enw
SELECT awdur.enw AS enw_awdur, COUNT(llyfr_awdur.isbn) AS nifer_lyfrau FROM awdur LEFT JOIN llyfr_awdur ON awdur.id_awdur = llyfr_awdur.awdur GROUP BY awdur.id_awdur, awdur.enw
SELECT l.isbn, COUNT(a.id_archeb) AS nifer_archebion FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn GROUP BY l.isbn
SELECT l.isbn, COUNT(a.id_archeb) AS nifer_archebau FROM llyfr l LEFT JOIN archeb_lyfrau a ON l.isbn = a.isbn GROUP BY l.isbn
SELECT l.isbn, SUM(a.swm) AS cyfanswm_swm FROM llyfr l JOIN archeb_lyfrau a ON l.isbn = a.isbn GROUP BY l.isbn
SELECT l.isbn, SUM(a.swm) AS cyfanswm_swm FROM llyfr l JOIN archeb_lyfrau a ON l.isbn = a.isbn GROUP BY l.isbn
SELECT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb GROUP BY l.isbn, l.teitl ORDER BY COUNT(DISTINCT a.id_archeb) DESC LIMIT 1
SELECT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn GROUP BY l.isbn, l.teitl ORDER BY SUM(al.swm) DESC LIMIT 1
SELECT l.teitl, l.pris_prynu FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn WHERE al.swm = (SELECT MAX(swm) FROM archeb_lyfrau)
SELECT l.teitl, l.pris_prynu FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb GROUP BY l.isbn ORDER BY SUM(al.swm) DESC LIMIT 1
SELECT DISTINCT l.teitl, l.pris_prynu, l.pris_gwerthu FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb WHERE a.dyddiad_archeb IS NOT NULL
SELECT DISTINCT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb WHERE a.dyddiad_archeb < datetime('now') AND a.dyddiad_dod_i_ben IS NOT NULL
SELECT DISTINCT cleient.enw FROM cleient JOIN archebion ON cleient.id_cleient = archebion.id_cleient GROUP BY cleient.id_cleient HAVING COUNT(archebion.id_archeb) >= 1
SELECT DISTINCT cleient.enw FROM cleient JOIN archebion ON cleient.id_cleient = archebion.id_cleient
SELECT cleient.enw, COUNT(archebion.id_archeb) AS nifer_archebion FROM cleient LEFT JOIN archebion ON cleient.id_cleient = archebion.id_cleient GROUP BY cleient.enw
SELECT cleient.enw, COUNT(archebion.id_archeb) AS nifer_archebau FROM cleient LEFT JOIN archebion ON cleient.id_cleient = archebion.id_cleient GROUP BY cleient.enw
SELECT cleient.enw FROM cleient JOIN archebion ON cleient.id_cleient = archebion.id_cleient GROUP BY cleient.id_cleient, cleient.enw ORDER BY COUNT(*) DESC LIMIT 1
SELECT cleient.enw FROM cleient JOIN archebion ON cleient.id_cleient = archebion.id_cleient GROUP BY cleient.id_cleient, cleient.enw ORDER BY COUNT(archebion.id_archeb) DESC LIMIT 1
SELECT cleient.enw, COALESCE(SUM(archeb_lyfrau.swm), 0) AS cyfanswm_lyfrau FROM cleient LEFT JOIN archebion ON cleient.id_cleient = archebion.id_cleient LEFT JOIN archeb_lyfrau ON archebion.id_archeb = archeb_lyfrau.id_archeb GROUP BY cleient.id_cleient, cleient.enw ORDER BY cleient.enw
SELECT cleient.enw AS enw_cleient, COALESCE(SUM(archeb_lyfrau.swm), 0) AS cyfanswm_lyfrau FROM cleient LEFT JOIN archebion ON cleient.id_cleient = archebion.id_cleient LEFT JOIN archeb_lyfrau ON archebion.id_archeb = archeb_lyfrau.id_archeb GROUP BY cleient.id_cleient, cleient.enw ORDER BY cleient.enw
SELECT cleient.enw FROM cleient JOIN archebion ON cleient.id_cleient = archebion.id_cleient JOIN archeb_lyfrau ON archebion.id_archeb = archeb_lyfrau.id_archeb GROUP BY cleient.id_cleient, cleient.enw ORDER BY SUM(archeb_lyfrau.swm) DESC LIMIT 1
SELECT cleient.enw FROM cleient JOIN archebion ON cleient.id_cleient = archebion.id_cleient JOIN archeb_lyfrau ON archebion.id_archeb = archeb_lyfrau.id_archeb GROUP BY cleient.id_cleient, cleient.enw ORDER BY SUM(archeb_lyfrau.swm) DESC LIMIT 1
SELECT l.isbn, l.teitl, l.awdur, l.pris_prynu, l.pris_gwerthu FROM llyfr l LEFT JOIN archeb_lyfrau al ON l.isbn = al.isbn WHERE al.isbn IS NULL
SELECT l.teitl FROM llyfr l WHERE NOT EXISTS ( SELECT 1 FROM archeb_lyfrau al JOIN archebion a ON al.id_archeb = a.id_archeb WHERE al.isbn = l.isbn )
SELECT c."enw" FROM "cleient" c WHERE NOT EXISTS ( SELECT 1 FROM "archebion" a WHERE a."id_cleient" = c."id_cleient" )
SELECT c."enw" FROM "cleient" c WHERE NOT EXISTS ( SELECT 1 FROM "archebion" a WHERE a."id_cleient" = c."id_cleient" )
SELECT MIN("pris_gwerthu") AS pris_gwerthu_isaf, MAX("pris_gwerthu") AS pris_gwerthu_uchaf FROM "llyfr"
SELECT MIN(pris_gwerthu) AS gwerthu_isaf, MAX(pris_gwerthu) AS gwerthu_uchaf FROM llyfr
SELECT AVG("pris_prynu") AS pris_prynu_cyfartalog, AVG("pris_gwerthu") AS pris_gwerthu_cyfartalog FROM "llyfr"
SELECT AVG("pris_prynu") AS pris_prynu_cyfartalog, AVG("pris_gwerthu") AS pris_gwerthu_cyfartalog FROM "llyfr"
SELECT MAX(pris_gwerthu - pris_prynu) AS gwahaniaeth_mwyaf FROM llyfr
SELECT MAX(pris_gwerthu - pris_prynu) AS gwahaniaeth_mwyaf FROM llyfr
SELECT l.teitl, l.pris_gwerthu FROM llyfr l WHERE l.pris_gwerthu > (SELECT AVG(pris_gwerthu) FROM llyfr)
SELECT l.teitl FROM llyfr l WHERE l.pris_gwerthu > ( SELECT AVG(pris_gwerthu) FROM llyfr )
SELECT llyfr.isbn, llyfr.teitl, llyfr.pris_gwerthu FROM llyfr ORDER BY llyfr.pris_gwerthu ASC LIMIT 1
SELECT DISTINCT l.teitl FROM llyfr l WHERE l.pris_gwerthu = (SELECT MIN(pris_gwerthu) FROM llyfr)
SELECT l.teitl, l.pris_prynu FROM llyfr l ORDER BY l.pris_prynu DESC
SELECT teitl FROM llyfr ORDER BY pris_prynu DESC LIMIT 1
SELECT AVG(llyfr.pris_gwerthu) FROM llyfr JOIN llyfr_awdur ON llyfr.isbn = llyfr_awdur.isbn JOIN awdur ON llyfr_awdur.awdur = awdur.id_awdur WHERE awdur.enw = 'George Orwell'
SELECT AVG(llyfr.pris_gwerthu) AS gwerthu_cyfartalog FROM llyfr JOIN llyfr_awdur ON llyfr.isbn = llyfr_awdur.isbn JOIN awdur ON llyfr_awdur.awdur = awdur.id_awdur WHERE awdur.enw = 'George Orwell'
SELECT l.pris_gwerthu FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE a.enw = 'Plato'
SELECT l.pris_gwerthu FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE a.enw = 'Plato'
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE a.enw = 'George Orwell' AND l.pris_gwerthu = (SELECT MIN(pris_gwerthu) FROM llyfr WHERE awdur = 'George Orwell')
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE a.enw = 'George Orwell' AND l.pris_gwerthu = (SELECT MIN(pris_gwerthu) FROM llyfr WHERE awdur = 'George Orwell')
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE a.enw = 'Plato' AND l.pris_prynu < ( SELECT AVG(l2.pris_gwerthu) FROM llyfr l2 )
SELECT llyfr.isbn, llyfr.teitl FROM llyfr JOIN llyfr_awdur ON llyfr.isbn = llyfr_awdur.isbn JOIN awdur ON llyfr_awdur.awdur = awdur.id_awdur WHERE awdur.enw = 'Plato' AND llyfr.pris_gwerthu < ( SELECT AVG(llyfr.pris_gwerthu) FROM llyfr )
SELECT l.teitl, a.enw FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE l.teitl = 'Balchder a Rhagfarn'
SELECT awdur.enw FROM llyfr JOIN llyfr_awdur ON llyfr.isbn = llyfr_awdur.isbn JOIN awdur ON llyfr_awdur.awdur = awdur.id_awdur WHERE llyfr.teitl = 'Balchder a Rhagfarn'
SELECT DISTINCT l.teitl, l.pris_prynu, l.pris_gwerthu FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE a.enw LIKE '%Plato%'
SELECT DISTINCT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE a.enw LIKE '%Plato%'
SELECT l.teitl, a.dyddiad_archeb, a.dyddiad_dod_i_ben FROM archeb_lyfrau al JOIN llyfr l ON al.isbn = l.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur aw ON la.awdur = aw.id_awdur WHERE aw.enw = 'Balchder a Rhagfarn'
SELECT COUNT(DISTINCT a.id_archeb) FROM archebion a JOIN cleient c ON a.id_cleient = c.id_cleient WHERE c.enw = 'Balchder a Rhagfarn'
SELECT DISTINCT a.id_archeb FROM archeb_lyfrau al JOIN llyfr l ON al.isbn = l.isbn WHERE l.teitl IN ('Balchder a Rhagfarn', 'Y Tywysog Bach') GROUP BY a.id_archeb HAVING COUNT(DISTINCT l.teitl) = 2
SELECT a.id_archeb FROM archeb_lyfrau al1 JOIN archeb_lyfrau al2 ON al1.id_archeb = al2.id_archeb JOIN llyfr l1 ON al1.isbn = l1.isbn AND l1.teitl = 'Balchder a Rhagfarn a Y Tywysog Bach' JOIN llyfr l2 ON al2.isbn = l2.isbn AND l2.teitl = 'Balchder a Rhagfarn a Y Tywysog Bach' WHERE al1.isbn != al2.isbn
SELECT DISTINCT l.isbn FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE c.enw IN ('Peter Doe', 'James Smith')
SELECT l.isbn FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE c.enw IN ('Peter Doe', 'James Smith') GROUP BY l.isbn HAVING COUNT(DISTINCT c.enw) = 2
SELECT DISTINCT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient WHERE c.enw = 'Peter Doe' AND NOT EXISTS ( SELECT 1 FROM cleient c2 JOIN archebion a2 ON c2.id_cleient = a2.id_cleient JOIN archeb_lyfrau al2 ON a2.id_archeb = al2.id_archeb JOIN llyfr l2 ON al2.isbn = l2.isbn WHERE c2.enw = 'James Smith' AND l.isbn = l2.isbn )
SELECT l.teitl FROM llyfr l WHERE l.isbn IN ( SELECT a.isbn FROM archeb_lyfrau a JOIN archebion ar ON a.id_archeb = ar.id_archeb JOIN cleient c ON ar.id_cleient = c.id_cleient WHERE c.enw = 'Peter Doe' ) AND l.isbn NOT IN ( SELECT a.isbn FROM archeb_lyfrau a JOIN archebion ar ON a.id_archeb = ar.id_archeb JOIN cleient c ON ar.id_cleient = c.id_cleient WHERE c.enw = 'James Smith' )
SELECT DISTINCT cleient.enw FROM cleient JOIN archebion ON cleient.id_cleient = archebion.id_cleient JOIN archeb_lyfrau ON archebion.id_archeb = archeb_lyfrau.id_archeb JOIN llyfr ON archeb_lyfrau.isbn = llyfr.isbn WHERE llyfr.awdur = 'Balchder a Rhagfarn'
SELECT DISTINCT cleient.enw FROM cleient JOIN archebion ON cleient.id_cleient = archebion.id_cleient JOIN archeb_lyfrau ON archebion.id_archeb = archeb_lyfrau.id_archeb JOIN llyfr ON archeb_lyfrau.isbn = llyfr.isbn WHERE llyfr.teitl LIKE '%Balchder%' AND llyfr.teitl LIKE '%Rhagfarn%'
SELECT COUNT(*) AS cyfwerth_llyfrau FROM llyfr
SELECT "teitl" FROM "llyfr" ORDER BY "teitl" ASC
SELECT "teitl", "tudalennau" FROM "llyfr" ORDER BY "tudalennau" DESC
SELECT llyfr.math, llyfr.rhyddhau FROM llyfr
SELECT id_llyfr, MAX(penodau) AS nifer_fwyaf, MIN(penodau) AS nifer_leiaf FROM llyfr GROUP BY id_llyfr
SELECT "teitl" FROM "llyfr" WHERE "teitl" != 'Bardd'
SELECT AVG("sgor") FROM "adolygiad"
SELECT llyfr.teitl, adolygiad.sgor FROM llyfr JOIN adolygiad ON llyfr.id_llyfr = adolygiad.id_llyfr
SELECT llyfr.sain, adolygiad.sgor FROM llyfr JOIN adolygiad ON llyfr.id_llyfr = adolygiad.id_llyfr WHERE llyfr.penodau = (SELECT MAX(penodau) FROM llyfr) LIMIT 1
SELECT llyfr.id_llyfr, llyfr.teitl, llyfr.tudalennau, adolygiad.safle FROM llyfr JOIN adolygiad ON llyfr.id_llyfr = adolygiad.id_llyfr WHERE llyfr.tudalennau = (SELECT MIN(tudalennau) FROM llyfr) ORDER BY adolygiad.safle LIMIT 1
SELECT llyfr.teitl FROM llyfr JOIN adolygiad ON llyfr.id_llyfr = adolygiad.id_llyfr WHERE adolygiad.safle = (SELECT MIN(safle) FROM adolygiad)
SELECT AVG("darllenwyr_mewn_miliynau") FROM "adolygiad" JOIN "llyfr" ON "adolygiad"."id_llyfr" = "llyfr"."id_llyfr" WHERE "llyfr"."math" = 'Nofel'
SELECT "math", COUNT(*) AS "nifer_llyfrau" FROM "llyfr" GROUP BY "math" ORDER BY "math"
SELECT "math" FROM "llyfr" ORDER BY COUNT("math") DESC LIMIT 1
SELECT DISTINCT math FROM llyfr WHERE id_llyfr IN ( SELECT id_llyfr FROM llyfr GROUP BY id_llyfr HAVING COUNT(*) >= 3 )
SELECT llyfr.teitl FROM llyfr JOIN adolygiad ON llyfr.id_llyfr = adolygiad.id_llyfr ORDER BY adolygiad.sgor DESC
SELECT llyfr.teitl, llyfr.sain FROM llyfr JOIN adolygiad ON llyfr.id_llyfr = adolygiad.id_llyfr ORDER BY adolygiad.darllenwyr_mewn_miliynau DESC
SELECT COUNT("id_llyfr") AS nifer_lyfrau_heb_adolygiad FROM "llyfr" WHERE "id_llyfr" NOT IN ( SELECT "id_llyfr" FROM "adolygiad" )
SELECT DISTINCT math FROM llyfr WHERE penodau > 75 OR penodau < 50
SELECT COUNT(DISTINCT "math") AS "faint_o_fathau_gwahanol_o_lyfr" FROM "llyfr"
SELECT llyfr.teitl, llyfr.math FROM llyfr WHERE llyfr.id_llyfr NOT IN ( SELECT adolygiad.id_llyfr FROM adolygiad WHERE adolygiad.sgor > 0 )
SELECT COUNT(DISTINCT "id_cwsmer") AS "faint_o_gwsmeriaid" FROM "cwsmer"
SELECT COUNT(*) AS cyfradd_cwsmeriaid FROM cwsmer
SELECT "enw" FROM ( SELECT "cwsmer"."enw" AS "enw", "cwsmer"."lefel_aelodaeth" AS "lefel" FROM "archeb_cwsmer" JOIN "cwsmer" ON "archeb_cwsmer"."id_cwsmer" = "cwsmer"."id_cwsmer" ORDER BY "lefel" DESC ) ORDER BY "enw"
SELECT "enw" FROM ( SELECT "cwsmer"."enw" AS "enw", "cwsmer"."lefel_aelodaeth" AS "lefel" FROM "cwsmer" ORDER BY "lefel_aelodaeth" DESC ) ORDER BY "lefel" DESC
SELECT cwsmer.enw, cwsmer.cenedligrwydd, cwsmer.credyd_cerdyn FROM cwsmer
SELECT cwsmer.id_cwsmer, cwsmer.cenedligrwydd, cwsmer.credyd_cerdyn FROM cwsmer
SELECT "enw" FROM "cwsmer" WHERE "cenedligrwydd" IN ('Lloegr', 'Awstralia')
SELECT cwsmer.enw AS enw_saig FROM cwsmer WHERE cwsmer.cenedligrwydd IN ('Lloegr', 'Awstralia')
SELECT AVG("credyd_cerdyn") FROM "cwsmer" WHERE "lefel_aelodaeth" > 1
SELECT AVG("credyd_cerdyn") FROM "cwsmer" WHERE "lefel_aelodaeth" > 1
SELECT MAX("credyd_cerdyn") AS credyd_cerdyn_uchaf FROM "cwsmer"
SELECT credyd_cerdyn FROM cwsmer ORDER BY lefel_aelodaeth DESC LIMIT 1
SELECT "cenedligrwydd", COUNT(*) AS "nifer_y_cwsmeriaid" FROM "cwsmer" GROUP BY "cenedligrwydd" ORDER BY "cenedligrwydd"
SELECT cwsmer.cenedligrwydd, COUNT(*) AS nifer_cwsmeriaid FROM cwsmer GROUP BY cwsmer.cenedligrwydd ORDER BY cwsmer.cenedligrwydd
SELECT cenedligrwydd, COUNT(*) AS cyfradd FROM cwsmer GROUP BY cenedligrwydd ORDER BY cyfradd DESC LIMIT 1
SELECT "cenedligrwydd" FROM "cwsmer" GROUP BY "cenedligrwydd" ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT cwsmer.cenedligrwydd FROM cwsmer WHERE cwsmer.credyd_cerdyn < 50 OR cwsmer.credyd_cerdyn > 75
SELECT DISTINCT c."lleoliad_y_swyddfa" AS "genhedloedd" FROM "archeb_cwsmer" a JOIN "cwsmer" c ON a."id_cwsmer" = c."id_cwsmer" WHERE c."credyd_cerdyn" > 50 AND c."credyd_cerdyn" < 75
SELECT cwsmer.enw, archeb_cwsmer.enw_saig FROM cwsmer JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer
SELECT cwsmer.enw, archeb_cwsmer.enw_saig FROM cwsmer JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer
SELECT cwsmer.enw, archeb_cwsmer.enw_saig FROM cwsmer JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer ORDER BY archeb_cwsmer.maint DESC
SELECT cwsmer.enw AS enw_cwsmer, archeb_cwsmer.enw_saig, archeb_cwsmer.maint FROM archeb_cwsmer JOIN cwsmer ON archeb_cwsmer.id_cwsmer = cwsmer.id_cwsmer ORDER BY archeb_cwsmer.maint DESC
SELECT cwsmer.enw, COALESCE(SUM(archeb_cwsmer.maint), 0) AS cyfanswm_meintiau FROM cwsmer LEFT JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer GROUP BY cwsmer.id_cwsmer, cwsmer.enw ORDER BY cwsmer.enw
SELECT cwsmer.enw AS enw_cwsmer, COALESCE(SUM(archeb_cwsmer.maint), 0) AS cyfanswm_meintiau FROM cwsmer LEFT JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer GROUP BY cwsmer.id_cwsmer, cwsmer.enw ORDER BY cwsmer.enw
SELECT cwsmer.id_cwsmer, cwsmer.enw, SUM(archeb_cwsmer.maint) FROM cwsmer JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer GROUP BY cwsmer.id_cwsmer HAVING SUM(archeb_cwsmer.maint) > 1
SELECT cwsmer.enw AS enw_saig FROM cwsmer JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer GROUP BY cwsmer.id_cwsmer HAVING SUM(archeb_cwsmer.maint) > 1
SELECT DISTINCT rheolwr FROM cangen
SELECT DISTINCT c.rheolwr FROM cangen c
SELECT cwsmer.enw FROM cwsmer WHERE id_cwsmer NOT IN (SELECT DISTINCT id_cwsmer FROM archeb_cwsmer)
SELECT cwsmer.enw AS enw_saig FROM cwsmer WHERE id_cwsmer NOT IN ( SELECT DISTINCT id_cwsmer FROM archeb_cwsmer )
SELECT COUNT(*) AS nifer_aelodau FROM aelod
SELECT "enw" FROM "aelod" ORDER BY "oedran" DESC
SELECT enw, cenedligrwydd FROM aelod
SELECT "enw" FROM "aelod" WHERE "cenedligrwydd" != 'Lloegr'
SELECT a.enw FROM aelod a WHERE a.oedran IN (19, 20)
SELECT enw FROM aelod ORDER BY oedran ASC LIMIT 1
SELECT "cenedligrwydd", COUNT(*) AS "nifer_aelodau" FROM "aelod" GROUP BY "cenedligrwydd" ORDER BY "cenedligrwydd"
SELECT "cenedligrwydd", COUNT(*) AS cyfradd FROM "aelod" GROUP BY "cenedligrwydd" ORDER BY cyfradd DESC LIMIT 1
SELECT cenedligrwydd FROM aelod GROUP BY cenedligrwydd HAVING COUNT(*) >= 2
SELECT c.enw_clwb, a.enw AS arweinydd_tim FROM clwb c JOIN arweinydd_clwb ac ON c.id_clwb = ac.id_clwb JOIN aelod a ON ac.id_aelod = a.id_aelod WHERE a.enw = c.arweinydd_tim
SELECT c.arweinydd_tim FROM clwb c WHERE c.safle_cyffredinol > 100
SELECT c.arweinydd_tim FROM clwb c JOIN arweinydd_clwb ac ON c.id_clwb = ac.id_clwb WHERE ac.blwyddyn_ymuno < '2018'
SELECT c.arweinydd_tim FROM clwb c WHERE enw_clwb = 'Houston'
SELECT a.enw FROM aelod a WHERE a.id_aelod NOT IN ( SELECT ar.id_aelod FROM arweinydd_clwb ar JOIN clwb c ON ar.id_clwb = c.id_clwb )
SELECT DISTINCT cenedligrwydd FROM aelod WHERE oedran > 22 OR oedran < 19
SELECT AVG(a.oedran) FROM arweinydd_clwb ac JOIN aelod a ON ac.id_aelod = a.id_aelod WHERE ac.id_clwb IN (SELECT id_clwb FROM clwb)
SELECT enw_clwb FROM clwb WHERE safle_cyffredinol LIKE '%state%'
SELECT DISTINCT "enw_is_set_casgliad" FROM "is_setiau_casgliad" WHERE "id_is_set_casgliad" IN ( SELECT "id_is_set_casgliad" FROM "aelodau_is_set_casgliad" WHERE "id_casgliad_cysylltiedig" IN ( SELECT "id_casgliad" FROM "casgliadau" ) )
SELECT DISTINCT "enw_is_set_casgliad" FROM "is_setiau_casgliad"
SELECT manylion_is_set_casgliad FROM is_setiau_casgliad WHERE enw_is_set_casgliad = 'Prif casgliad'
SELECT c.enw_casgliad, c.disgrifiad_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad JOIN is_setiau_casgliad s ON a.id_is_set_casgliad = s.id_is_set_casgliad WHERE s.enw_is_set_casgliad = 'Prif casgliad'
SELECT DISTINCT is_setiau_dogfen.enw_is_set_dogfen FROM aelodau_is_set_dogfen JOIN gwrthrychau_dogfen ON aelodau_is_set_dogfen.id_gwrthrych_dogfen = gwrthrychau_dogfen.id_gwrthrych_dogfen JOIN is_setiau_dogfen ON aelodau_is_set_dogfen.id_is_set_dogfen = is_setiau_dogfen.id_is_set_dogfen
SELECT "enw_is_set_dogfen" FROM "is_setiau_dogfen"
SELECT "manylion_is_set_dogfen" FROM "is_setiau_dogfen" WHERE "enw_is_set_dogfen" = 'Gorau ar gyfer 2000'
SELECT "manylion_is_set_dogfen" FROM "is_setiau_dogfen" WHERE "enw_is_set_dogfen" = 'Gorau ar gyfer 2000'
SELECT "id_gwrthrych_dogfen" FROM "gwrthrychau_dogfen"
SELECT "id_gwrthrych_dogfen" FROM "gwrthrychau_dogfen"
SELECT gwrthrychau_dogfen.id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin' AND id_gwrthrych_dogfen_rhiant IS NOT NULL
SELECT "id_gwrthrych_dogfen" FROM "gwrthrychau_dogfen" WHERE "perchennog" = 'Marlin'
SELECT gwrthrychau_dogfen.perchennog FROM gwrthrychau_dogfen JOIN dogfennau_mewn_casgliadau ON gwrthrychau_dogfen.id_gwrthrych_dogfen = dogfennau_mewn_casgliadau.id_gwrthrych_dogfen JOIN casgliadau ON dogfennau_mewn_casgliadau.id_casgliad = casgliadau.id_casgliad WHERE casgliadau.enw_casgliad = 'Casgliad Braeden'
SELECT gwrthrychau_dogfen.perchennog FROM gwrthrychau_dogfen JOIN dogfennau_mewn_casgliadau ON gwrthrychau_dogfen.id_gwrthrych_dogfen = dogfennau_mewn_casgliadau.id_gwrthrych_dogfen JOIN casgliadau ON dogfennau_mewn_casgliadau.id_casgliad = casgliadau.id_casgliad WHERE casgliadau.enw_casgliad = 'Casgliad Braeden'
SELECT gwrthrychau_dogfen.perchennog FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen_cysylltiedig FROM aelodau_is_set_dogfen WHERE id_is_set_dogfen IN ( SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Marlin' ) )
SELECT gwrthrychau_dogfen.perchennog FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin' )
SELECT DISTINCT gwrthrychau_dogfen.disgrifiad FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NOT NULL )
SELECT DISTINCT gwrthrychau_dogfen.disgrifiad FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NOT NULL )
SELECT COUNT(*) AS nifer_dogfennau FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT COUNT(*) AS nifer_dogfennau FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT gwrthrychau_dogfen.id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen NOT IN ( SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NOT NULL )
SELECT gwrthrychau_dogfen.id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen NOT IN ( SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NOT NULL )
SELECT gd.id_gwrthrych_dogfen AS id_dogfen_riant, COUNT(ad.id_gwrthrych_dogfen) AS nifer_ddogfennau_plentyn FROM gwrthrychau_dogfen gd LEFT JOIN aelodau_is_set_dogfen ad ON gd.id_gwrthrych_dogfen = ad.id_gwrthrych_dogfen_cysylltiedig GROUP BY gd.id_gwrthrych_dogfen HAVING COUNT(ad.id_gwrthrych_dogfen) > 0 ORDER BY gd.id_gwrthrych_dogfen
SELECT gd.id_gwrthrych_dogfen AS id_dogfen_riant, COUNT(ad.id_gwrthrych_dogfen) AS nifer_dogfennau_plentyn FROM gwrthrychau_dogfen gd LEFT JOIN aelodau_is_set_dogfen ad ON gd.id_gwrthrych_dogfen = ad.id_gwrthrych_dogfen_cysylltiedig GROUP BY gd.id_gwrthrych_dogfen
SELECT "enw_casgliad" FROM "casgliadau"
SELECT DISTINCT "enw_casgliad" FROM "casgliadau"
SELECT disgrifiad_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau'
SELECT c.disgrifiad_casgliad FROM casgliadau c WHERE c.enw_casgliad = 'Gorau'
SELECT c.enw_casgliad AS enw_casgliad_rhiant FROM casgliadau c JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig JOIN is_setiau_casgliad s ON a.id_is_set_casgliad = s.id_is_set_casgliad WHERE c.enw_casgliad = 'Braf' AND c.id_casgliad = a.id_casgliad_rhiant
SELECT c.enw_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig JOIN is_setiau_casgliad s ON a.id_is_set_casgliad = s.id_is_set_casgliad WHERE c.id_casgliad IN ( SELECT id_casgliad FROM casgliadau JOIN dogfennau_mewn_casgliad dm ON casgliadau.id_casgliad = dm.id_casgliad JOIN aelodau_is_set_casgliad a2 ON dm.id_casgliad = a2.id_casgliad_cysylltiedig JOIN is_setiau_casgliad s2 ON a2.id_is_set_casgliad = s2.id_is_set_casgliad WHERE s2.enw_is_set_casgliad = 'Braf' )
SELECT c.enw_casgliad FROM casgliadau c WHERE c.id_casgliad NOT IN ( SELECT id_casgliad_rhiant FROM casgliadau WHERE id_casgliad_rhiant IS NOT NULL )
SELECT c.enw_casgliad FROM casgliadau c WHERE c.id_casgliad NOT IN ( SELECT id_casgliad_rhiant FROM casgliadau WHERE id_casgliad_rhiant IS NOT NULL )
SELECT gwrthrychau_dogfen.id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE gwrthrychau_dogfen.id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen GROUP BY id_gwrthrych_dogfen HAVING COUNT(*) > 1 )
SELECT gwrthrychau_dogfen.id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE gwrthrychau_dogfen.id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen_cysylltiedig FROM aelodau_is_set_dogfen GROUP BY id_gwrthrych_dogfen_cysylltiedig HAVING COUNT(*) > 1 )
SELECT COUNT(*) AS nifer_casgliadau_plentyn FROM casgliadau WHERE enw_casgliad = 'Gorau' AND EXISTS ( SELECT 1 FROM aelodau_is_set_casgliad WHERE id_casgliad_cysylltiedig = casgliadau.id_casgliad AND id_is_set_casgliad IN ( SELECT id_is_set_casgliad FROM is_setiau_casgliad WHERE enw_is_set_casgliad = 'Plentyn' ) )
SELECT COUNT(DISTINCT a.id_casgliad_cysylltiedig) AS nifer_casgliadau_plentyn FROM aelodau_is_set_casgliad a JOIN casgliadau c ON a.id_casgliad = c.id_casgliad WHERE c.enw_casgliad = 'Gorau'
SELECT gwrthrychau_dogfen.id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE gwrthrychau_dogfen.perchennog = 'Ransom' AND EXISTS ( SELECT 1 FROM aelodau_is_set_dogfen WHERE aelodau_is_set_dogfen.id_gwrthrych_dogfen_cysylltiedig = gwrthrychau_dogfen.id_gwrthrych_dogfen )
SELECT gwrthrychau_dogfen.id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE perchennog = 'Ransom' AND EXISTS ( SELECT 1 FROM aelodau_is_set_dogfen WHERE aelodau_is_set_dogfen.id_gwrthrych_dogfen_cysylltiedig = gwrthrychau_dogfen.id_gwrthrych_dogfen )
SELECT id_is_set_casgliad, enw_is_set_casgliad, COUNT(DISTINCT id_casgliad) AS nifer_casgliadau FROM aelodau_is_set_casgliad JOIN casgliadau ON aelodau_is_set_casgliad.id_casgliad_cysylltiedig = casgliadau.id_casgliad WHERE aelodau_is_set_casgliad.id_casgliad = aelodau_is_set_casgliad.id_casgliad GROUP BY id_is_set_casgliad, enw_is_set_casgliad ORDER BY id_is_set_casgliad
SELECT is_setiau_casgliad.id_is_set_casgliad, is_setiau_casgliad.enw_is_set_casgliad, COUNT(casgliadau.id_casgliad) AS nifer_casgliadau FROM is_setiau_casgliad LEFT JOIN aelodau_is_set_casgliad ON is_setiau_casgliad.id_is_set_casgliad = aelodau_is_set_casgliad.id_is_set_casgliad LEFT JOIN casgliadau ON aelodau_is_set_casgliad.id_casgliad = casgliadau.id_casgliad GROUP BY is_setiau_casgliad.id_is_set_casgliad, is_setiau_casgliad.enw_is_set_casgliad ORDER BY is_setiau_casgliad.id_is_set_casgliad
SELECT gwrthrychau_dogfen.id_gwrthrych_dogfen, COUNT(aelodau_is_set_dogfen.id_gwrthrych_dogfen_cysylltiedig) AS nifer_plant FROM gwrthrychau_dogfen LEFT JOIN aelodau_is_set_dogfen ON gwrthrychau_dogfen.id_gwrthrych_dogfen = aelodau_is_set_dogfen.id_gwrthrych_dogfen_cysylltiedig GROUP BY gwrthrychau_dogfen.id_gwrthrych_dogfen ORDER BY nifer_plant DESC LIMIT 1
SELECT gwrthrychau_dogfen.id_gwrthrych_dogfen, COUNT(aelodau_is_set_dogfen.id_gwrthrych_dogfen_cysylltiedig) AS faint_blant FROM gwrthrychau_dogfen LEFT JOIN aelodau_is_set_dogfen ON gwrthrychau_dogfen.id_gwrthrych_dogfen = aelodau_is_set_dogfen.id_gwrthrych_dogfen_cysylltiedig GROUP BY gwrthrychau_dogfen.id_gwrthrych_dogfen
SELECT gwrthrychau_dogfen.id_gwrthrych_dogfen, COUNT(aelodau_is_set_dogfen.id_gwrthrych_dogfen_cysylltiedig) AS nifer_dogfennau_cysylltiedig FROM gwrthrychau_dogfen LEFT JOIN aelodau_is_set_dogfen ON gwrthrychau_dogfen.id_gwrthrych_dogfen = aelodau_is_set_dogfen.id_gwrthrych_dogfen_cysylltiedig GROUP BY gwrthrychau_dogfen.id_gwrthrych_dogfen HAVING COUNT(aelodau_is_set_dogfen.id_gwrthrych_dogfen_cysylltiedig) = (SELECT MIN(n) FROM (SELECT COUNT(*) AS n FROM aelodau_is_set_dogfen GROUP BY id_gwrthrych_dogfen_cysylltiedig))
SELECT gwrthrychau_dogfen.id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE gwrthrychau_dogfen.id_gwrthrych_dogfen NOT IN ( SELECT DISTINCT id_gwrthrych_dogfen_cysylltiedig FROM aelodau_is_set_dogfen ) ORDER BY ( SELECT COUNT(*) FROM dogfennau_mewn_casgliadau WHERE dogfennau_mewn_casgliadau.id_gwrthrych_dogfen = gwrthrychau_dogfen.id_gwrthrych_dogfen ) ASC LIMIT 1
SELECT g.id_gwrthrych_dogfen, COUNT(DISTINCT a.id_gwrthrych_dogfen_cysylltiedig) AS nifer_dogfennau_cysylltiedig FROM gwrthrychau_dogfen g JOIN aelodau_is_set_dogfen a ON g.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen GROUP BY g.id_gwrthrych_dogfen HAVING COUNT(DISTINCT a.id_gwrthrych_dogfen_cysylltiedig) BETWEEN 2 AND 4
SELECT gd.id_gwrthrych_dogfen, COUNT(DISTINCT aisd.id_gwrthrych_dogfen_cysylltiedig) AS nifer_eitemau_cysylltiedig FROM gwrthrychau_dogfen gd JOIN aelodau_is_set_dogfen aisd ON gd.id_gwrthrych_dogfen = aisd.id_gwrthrych_dogfen GROUP BY gd.id_gwrthrych_dogfen HAVING COUNT(DISTINCT aisd.id_gwrthrych_dogfen_cysylltiedig) BETWEEN 2 AND 4
SELECT DISTINCT gwrthrychau_dogfen.perchennog FROM gwrthrychau_dogfen JOIN aelodau_is_set_dogfen ON gwrthrychau_dogfen.id_gwrthrych_dogfen = aelodau_is_set_dogfen.id_gwrthrych_dogfen_cysylltiedig JOIN is_setiau_dogfen ON aelodau_is_set_dogfen.id_is_set_dogfen = is_setiau_dogfen.id_is_set_dogfen WHERE is_setiau_dogfen.enw_is_set_dogfen = 'Braeden'
SELECT DISTINCT gwrthrychau_dogfen.perchennog FROM gwrthrychau_dogfen JOIN aelodau_is_set_dogfen ON gwrthrychau_dogfen.id_gwrthrych_dogfen = aelodau_is_set_dogfen.id_gwrthrych_dogfen_cysylltiedig JOIN is_setiau_dogfen ON aelodau_is_set_dogfen.id_is_set_dogfen = is_setiau_dogfen.id_is_set_dogfen WHERE is_setiau_dogfen.enw_is_set_dogfen = 'Braeden'
SELECT DISTINCT i.enw_is_set_dogfen FROM aelodau_is_set_dogfen a JOIN gwrthrychau_dogfen g ON a.id_gwrthrych_dogfen = g.id_gwrthrych_dogfen JOIN is_setiau_dogfen i ON a.id_is_set_dogfen = i.id_is_set_dogfen WHERE g.perchennog = 'Braeden'
SELECT DISTINCT is_setiau_dogfen.enw_is_set_dogfen FROM aelodau_is_set_dogfen JOIN gwrthrychau_dogfen ON aelodau_is_set_dogfen.id_gwrthrych_dogfen = gwrthrychau_dogfen.id_gwrthrych_dogfen JOIN is_setiau_dogfen ON aelodau_is_set_dogfen.id_is_set_dogfen = is_setiau_dogfen.id_is_set_dogfen WHERE gwrthrychau_dogfen.perchennog = 'Braeden'
SELECT id_is_set_dogfen, enw_is_set_dogfen, COUNT(DISTINCT id_gwrthrych_dogfen) AS nifer_dogfennau FROM is_setiau_dogfen LEFT JOIN aelodau_is_set_dogfen ON is_setiau_dogfen.id_is_set_dogfen = aelodau_is_set_dogfen.id_is_set_dogfen GROUP BY id_is_set_dogfen, enw_is_set_dogfen ORDER BY id_is_set_dogfen
SELECT id_is_set_dogfen, enw_is_set_dogfen, (SELECT COUNT(DISTINCT id_gwrthrych_dogfen) FROM aelodau_is_set_dogfen WHERE id_is_set_dogfen = is_set.id_is_set_dogfen) AS nifer_dogfennau FROM is_setiau_dogfen is_set
SELECT id_is_set_dogfen, enw_is_set_dogfen, COUNT(DISTINCT id_gwrthrych_dogfen) AS nifer_dogfennau FROM aelodau_is_set_dogfen JOIN is_setiau_dogfen ON aelodau_is_set_dogfen.id_is_set_dogfen = is_setiau_dogfen.id_is_set_dogfen GROUP BY id_is_set_dogfen, enw_is_set_dogfen ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT id_is_set_dogfen, enw_is_set_dogfen, COUNT(DISTINCT gwrthrychau_dogfen.id_gwrthrych_dogfen) AS nifer_dogfennau FROM is_setiau_dogfen LEFT JOIN aelodau_is_set_dogfen ON is_setiau_dogfen.id_is_set_dogfen = aelodau_is_set_dogfen.id_is_set_dogfen LEFT JOIN gwrthrychau_dogfen ON aelodau_is_set_dogfen.id_gwrthrych_dogfen = gwrthrychau_dogfen.id_gwrthrych_dogfen GROUP BY is_setiau_dogfen.id_is_set_dogfen, is_setiau_dogfen.enw_is_set_dogfen ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT gwrthrychau_dogfen.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen JOIN is_setiau_dogfen ON aelodau_is_set_dogfen.id_is_set_dogfen = is_setiau_dogfen.id_is_set_dogfen WHERE is_setiau_dogfen.enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT gwrthrychau_dogfen.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen JOIN gwrthrychau_dogfen ON aelodau_is_set_dogfen.id_gwrthrych_dogfen = gwrthrychau_dogfen.id_gwrthrych_dogfen WHERE aelodau_is_set_dogfen.id_is_set_dogfen = ( SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000' )
SELECT id_is_set_dogfen, enw_is_set_dogfen FROM is_setiau_dogfen WHERE id_is_set_dogfen IN ( SELECT DISTINCT id_is_set_dogfen FROM aelodau_is_set_dogfen JOIN gwrthrychau_dogfen ON aelodau_is_set_dogfen.id_gwrthrych_dogfen = gwrthrychau_dogfen.id_gwrthrych_dogfen )
SELECT id_is_set_dogfen, enw_is_set_dogfen, id_gwrthrych_dogfen AS id_dogfen_wirioneddol FROM aelodau_is_set_dogfen JOIN is_setiau_dogfen ON aelodau_is_set_dogfen.id_is_set_dogfen = is_setiau_dogfen.id_is_set_dogfen JOIN gwrthrychau_dogfen ON aelodau_is_set_dogfen.id_gwrthrych_dogfen = gwrthrychau_dogfen.id_gwrthrych_dogfen WHERE id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen GROUP BY id_gwrthrych_dogfen_cysylltiedig HAVING COUNT(*) > 1 ) ORDER BY id_gwrthrych_dogfen
SELECT c.enw_casgliad FROM dogfennau_mewn_casgliad dm JOIN casgliadau c ON dm.id_casgliad = c.id_casgliad JOIN gwrthrychau_dogfen gd ON dm.id_gwrthrych_dogfen = gd.id_gwrthrych_dogfen WHERE gd.perchennog = 'Ransom'
SELECT c.enw_casgliad FROM casgliadau c JOIN dogfennau_mewn_casgliad dm ON c.id_casgliad = dm.id_casgliad JOIN gwrthrychau_dogfen gd ON dm.id_gwrthrych_dogfen = gd.id_gwrthrych_dogfen WHERE gd.perchennog = 'Ransom'
SELECT d.id_gwrthrych_dogfen, d.id_gwrthrych_dogfen_rhiant, c.id_casgliad FROM dogfennau_mewn_casgliad dm JOIN gwrthrychau_dogfen d ON dm.id_gwrthrych_dogfen = d.id_gwrthrych_dogfen JOIN casgliadau c ON dm.id_casgliad = c.id_casgliad WHERE NOT EXISTS ( SELECT 1 FROM dogfennau_mewn_casgliad dm2 JOIN casgliadau c2 ON dm2.id_casgliad = c2.id_casgliad WHERE dm2.id_gwrthrych_dogfen = dm.id_gwrthrych_dogfen AND dm2.id_casgliad != dm.id_casgliad )
SELECT gwrthrychau_dogfen.id_gwrthrych_dogfen, COUNT(DISTINCT dogfennau_mewn_casgliadau.id_casgliad) AS faint_casgliadau FROM gwrthrychau_dogfen LEFT JOIN dogfennau_mewn_casgliadau ON gwrthrychau_dogfen.id_gwrthrych_dogfen = dogfennau_mewn_casgliadau.id_gwrthrych_dogfen GROUP BY gwrthrychau_dogfen.id_gwrthrych_dogfen
SELECT COUNT(*) AS nifer_dogfennau FROM dogfennau_mewn_casgliadau JOIN casgliadau ON dogfennau_mewn_casgliadau.id_casgliad = casgliadau.id_casgliad WHERE casgliadau.enw_casgliad = 'Gorau'
SELECT COUNT(*) AS nifer_dogfennau FROM dogfennau_mewn_casgliadau JOIN casgliadau ON dogfennau_mewn_casgliadau.id_casgliad = casgliadau.id_casgliad WHERE casgliadau.enw_casgliad = 'Gorau'
SELECT gd.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliad dm JOIN casgliadau c ON dm.id_casgliad = c.id_casgliad JOIN gwrthrychau_dogfen gd ON dm.id_gwrthrych_dogfen = gd.id_gwrthrych_dogfen WHERE c.enw_casgliad = 'Gorau'
SELECT COUNT(*) AS nifer_ids FROM dogfennau_mewn_casgliad JOIN casgliadau ON dogfennau_mewn_casgliad.id_casgliad = casgliadau.id_casgliad WHERE casgliadau.enw_casgliad = 'Gorau'
SELECT casgliadau.enw_casgliad, casgliadau.id_casgliad, COUNT(dogfennau_mewn_casgliad.id_gwrthrych_dogfen) AS nifer_dogfennau FROM casgliadau LEFT JOIN dogfennau_mewn_casgliad ON casgliadau.id_casgliad = dogfennau_mewn_casgliad.id_casgliad GROUP BY casgliadau.id_casgliad, casgliadau.enw_casgliad ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT c.enw_casgliad, c.id_casgliad, COUNT(d.id_gwrthrych_dogfen) AS nifer_ddogfennau FROM casgliadau c JOIN dogfennau_mewn_casgliad dm ON c.id_casgliad = dm.id_casgliad WHERE c.enw_casgliad = 'Gorau' GROUP BY c.id_casgliad, c.enw_casgliad ORDER BY nifer_ddogfennau DESC LIMIT 1
SELECT gd.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen ais JOIN is_setiau_dogfen isd ON ais.id_is_set_dogfen = isd.id_is_set_dogfen JOIN dogfennau_mewn_casgliad dmc ON gd.id_gwrthrych_dogfen = dmc.id_gwrthrych_dogfen JOIN casgliadau c ON dmc.id_casgliad = c.id_casgliad JOIN gwrthrychau_dogfen gd ON ais.id_gwrthrych_dogfen = gd.id_gwrthrych_dogfen WHERE isd.enw_is_set_dogfen = 'Gorau for 2000' AND c.enw_casgliad = 'Gorau'
SELECT gwrthrychau_dogfen.id_gwrthrych_dogfen FROM gwrthrychau_dogfen JOIN dogfennau_mewn_casgliad ON gwrthrychau_dogfen.id_gwrthrych_dogfen = dogfennau_mewn_casgliad.id_gwrthrych_dogfen JOIN casgliadau ON dogfennau_mewn_casgliad.id_casgliad = casgliadau.id_casgliad JOIN aelodau_is_set_dogfen ON gwrthrychau_dogfen.id_gwrthrych_dogfen = aelodau_is_set_dogfen.id_gwrthrych_dogfen JOIN is_setiau_dogfen ON aelodau_is_set_dogfen.id_is_set_dogfen = is_setiau_dogfen.id_is_set_dogfen WHERE is_setiau_dogfen.enw_is_set_dogfen = 'Gorau for 2000' AND casgliadau.enw_casgliad = 'Gorau'
SELECT gd.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliad dm JOIN casgliadau c ON dm.id_casgliad = c.id_casgliad JOIN gwrthrychau_dogfen gd ON dm.id_gwrthrych_dogfen = gd.id_gwrthrych_dogfen WHERE c.enw_casgliad = 'Gorau' AND NOT EXISTS ( SELECT 1 FROM aelodau_is_set_dogfen ais JOIN is_setiau_dogfen ids ON ais.id_is_set_dogfen = ids.id_is_set_dogfen WHERE ais.id_gwrthrych_dogfen = gd.id_gwrthrych_dogfen AND ids.enw_is_set_dogfen = 'Gorau for 2000' )
SELECT gwrthrychau_dogfen.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau JOIN casgliadau ON dogfennau_mewn_casgliadau.id_casgliad = casgliadau.id_casgliad JOIN gwrthrychau_dogfen ON dogfennau_mewn_casgliadau.id_gwrthrych_dogfen = gwrthrychau_dogfen.id_gwrthrych_dogfen WHERE casgliadau.enw_casgliad = 'Gorau' AND NOT EXISTS ( SELECT 1 FROM aelodau_is_set_casgliad JOIN casgliadau AS c ON aelodau_is_set_casgliad.id_casgliad_cysylltiedig = c.id_casgliad WHERE aelodau_is_set_casgliad.id_casgliad = dogfennau_mewn_casgliadau.id_casgliad AND aelodau_is_set_casgliad.id_is_set_casgliad IN ( SELECT id_is_set_casgliad
SELECT DISTINCT gd.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliad dm JOIN casgliadau c ON dm.id_casgliad = c.id_casgliad JOIN aelodau_is_set_dogfen ais ON gd.id_gwrthrych_dogfen = ais.id_gwrthrych_dogfen JOIN is_setiau_dogfen ids ON ais.id_is_set_dogfen = ids.id_is_set_dogfen WHERE (ids.enw_is_set_dogfen = 'Gorau for 2000' OR c.enw_casgliad = 'Gorau') AND gd.id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen FROM dogfennau_mewn_casgliad WHERE id_casgliad IN ( SELECT id_casgliad FROM aelodau_is_set_casgliad WHERE id_is_set_casgliad IN ( SELECT id_is_set_casgliad FROM is_setiau_casgliad WHERE enw_is_set_casgliad = 'Gorau' ) ) )
SELECT DISTINCT gwrthrychau_dogfen.id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen_cysylltiedig FROM aelodau_is_set_dogfen JOIN is_setiau_dogfen ON aelodau_is_set_dogfen.id_is_set_dogfen = is_setiau_dogfen.id_is_set_dogfen WHERE is_setiau_dogfen.enw_is_set_dogfen = 'Gorau for 2000' ) OR id_gwrthrych_dogfen IN ( SELECT gwrthrychau_dogfen.id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau JOIN casgliadau ON dogfennau_mewn_casgliadau.id_casgliad = casgliadau.id_casgliad JOIN aelodau_is_set_casgliad ON casgliadau.id_casgliad = aelodau_is_set_casgliad.id_casgliad_cysyllt
SELECT DISTINCT c.enw_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig JOIN is_setiau_casgliad s ON a.id_is_set_casgliad = s.id_is_set_casgliad WHERE a.id_casgliad IN ( SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau' )
SELECT c.enw_casgliad FROM casgliadau c JOIN aelodau_is_set_casgliad a ON c.id_casgliad = a.id_casgliad_cysylltiedig JOIN is_setiau_casgliad s ON a.id_is_set_casgliad = s.id_is_set_casgliad WHERE c.enw_casgliad = 'Gorau'
SELECT COUNT(DISTINCT a.id_casgliad_cysylltiedig) AS nifer_casgliadau FROM aelodau_is_set_casgliad a JOIN casgliadau c ON a.id_casgliad_cysylltiedig = c.id_casgliad WHERE c.enw_casgliad = 'Gorau'
SELECT COUNT(DISTINCT a.id_casgliad_cysylltiedig) AS nifer_casgliadau FROM aelodau_is_set_casgliad a JOIN casgliadau c ON a.id_casgliad = c.id_casgliad WHERE a.id_is_set_casgliad IN ( SELECT id_is_set_casgliad FROM is_setiau_casgliad WHERE enw_is_set_casgliad = 'Gorau' )
SELECT "enw_is_set_casgliad" FROM "is_setiau_casgliad" WHERE "id_is_set_casgliad" IN ( SELECT "id_is_set_casgliad" FROM "aelodau_is_set_casgliad" WHERE "id_casgliad_cysylltiedig" IN ( SELECT "id_casgliad" FROM "casgliadau" WHERE "enw_casgliad" = 'Gorau' ) )
SELECT i.id_is_set_casgliad, i.enw_is_set_casgliad, i.manylion_is_set_casgliad FROM aelodau_is_set_casgliad a JOIN is_setiau_casgliad i ON a.id_is_set_casgliad = i.id_is_set_casgliad JOIN casgliadau c ON a.id_casgliad_cysylltiedig = c.id_casgliad WHERE c.enw_casgliad = 'Gorau'
SELECT COUNT(*) FROM "caneuon" WHERE "enw" LIKE '%Cariad%'
SELECT "enw" FROM "caneuon" ORDER BY "enw" ASC
SELECT c.enw, c.iaith FROM caneuon c
SELECT MIN(ansawdd_sain_llais) AS sgôr_isaf, MAX(ansawdd_sain_llais) AS sgôr_uchaf FROM sgor_perfformiad
SELECT ansawdd_sain_llais, tempo_rhythm, presenoldeb_llwyfan FROM sgor_perfformiad JOIN cyfranogwyr ON sgor_perfformiad.id_cyfranogwr = cyfranogwyr.id WHERE cyfranogwyr.enw = 'Freeway'
SELECT c.id, c.iaith, c.artist_gwreiddiol FROM caneuon c WHERE c.enw != 'Love'
SELECT c.enw, c.artist_gwreiddiol FROM caneuon c WHERE c.cyfieithiad_saesneg = 'All the streets of love'
SELECT c.enw, sg.presenoldeb_llwyfan FROM sgor_perfformiad sg JOIN caneuon c ON sg.id_caneuon = c.id WHERE c.iaith = 'Saesneg'
SELECT cyfranogwyr.id, cyfranogwyr.enw FROM cyfranogwyr WHERE cyfranogwyr.id IN ( SELECT sgor_perfformiad.id_cyfranogwr FROM sgor_perfformiad GROUP BY sgor_perfformiad.id_cyfranogwr HAVING COUNT(sgor_perfformiad.id_caneuon) >= 2 )
SELECT cyfranogwyr.id, cyfranogwyr.enw, cyfranogwyr.poblogrwydd, COUNT(sgor_perfformiad.id_caneuon) AS nifer_caneuon FROM cyfranogwyr LEFT JOIN sgor_perfformiad ON cyfranogwyr.id = sgor_perfformiad.id_cyfranogwr GROUP BY cyfranogwyr.id, cyfranogwyr.enw, cyfranogwyr.poblogrwydd ORDER BY nifer_caneuon DESC
SELECT cyfranogwyr.id, cyfranogwyr.enw FROM cyfranogwyr JOIN sgor_perfformiad ON cyfranogwyr.id = sgor_perfformiad.id_cyfranogwr WHERE (ansawdd_sain_llais = 5 OR tempo_rhythm = 5)
SELECT ansawdd_sain_llais FROM sgor_perfformiad JOIN caneuon ON sgor_perfformiad.id_caneuon = caneuon.id WHERE caneuon.enw = 'Merched y Balcanau' AND caneuon.iaith = 'Saesneg'
SELECT c.id, c.enw FROM caneuon c JOIN sgor_perfformiad sp ON c.id = sp.id_caneuon GROUP BY c.id, c.enw ORDER BY COUNT(sp.id_cyfranogwr) DESC LIMIT 1
SELECT COUNT(*) AS nifer_perfformiadau FROM sgor_perfformiad WHERE presenoldeb_llwyfan < 7 OR presenoldeb_llwyfan > 9
SELECT COUNT(c.id) AS nifer_caneuon_heb_perfformio FROM caneuon c LEFT JOIN sgor_perfformiad sp ON c.id = sp.id_caneuon WHERE sp.id_caneuon IS NULL
SELECT iaith, AVG(tempo_rhythm) AS cyfartalog_tempo_rhythm FROM sgor_perfformiad JOIN caneuon ON sgor_perfformiad.id_caneuon = caneuon.id GROUP BY iaith
SELECT DISTINCT cyfranogwyr.enw FROM cyfranogwyr JOIN sgor_perfformiad ON cyfranogwyr.id = sgor_perfformiad.id_cyfranogwr JOIN caneuon ON sgor_perfformiad.id_caneuon = caneuon.id WHERE caneuon.iaith = 'Saesneg'
SELECT cyfranogwyr.enw, cyfranogwyr.poblogrwydd FROM cyfranogwyr JOIN sgor_perfformiad ON cyfranogwyr.id = sgor_perfformiad.id_cyfranogwr WHERE sgor_perfformiad.id_caneuon IN ( SELECT id FROM caneuon WHERE iaith = 'Croateg' ) AND sgor_perfformiad.id_caneuon IN ( SELECT id FROM caneuon WHERE iaith = 'Saesneg' )
SELECT "caneuon"."enw" FROM "caneuon" WHERE "enw" LIKE '%Yw%'
SELECT c.artist_gwreiddiol, sg.ansawdd_sain_llais FROM sgor_perfformiad sg JOIN caneuon c ON sg.id_caneuon = c.id WHERE sg.tempo_rhythm > 5 ORDER BY sg.ansawdd_sain_llais DESC
SELECT COUNT(DISTINCT cod_dinas) AS nifer_dinasoedd FROM dinas
SELECT COUNT(DISTINCT "cod_dinas") FROM "dinas"
SELECT DISTINCT talaith FROM dinas
SELECT DISTINCT talaith FROM dinas
SELECT DISTINCT gwlad FROM dinas
SELECT COUNT(DISTINCT gwlad) FROM dinas
SELECT dinas.cod_dinas, dinas.enw_dinas, dinas.talaith, dinas.gwlad FROM dinas
SELECT dinas.cod_dinas, dinas.enw_dinas, dinas.talaith, dinas.gwlad FROM dinas
SELECT lledred, hydred FROM dinas WHERE enw_dinas = 'Baltimore'
SELECT lledred, hydred FROM dinas WHERE enw_dinas = 'Baltimore'
SELECT dinas.enw_dinas FROM dinas WHERE talaith = 'PA'
SELECT "enw_dinas" FROM "dinas" WHERE "gwlad" = 'PA'
SELECT COUNT(DISTINCT "dinas"."cod_dinas") AS nifer_dinasoedd FROM "dinas" WHERE "gwlad" = 'Canada'
SELECT COUNT(*) FROM dinas WHERE gwlad = 'Canada'
SELECT "enw_dinas" FROM "dinas" WHERE "gwlad" = 'UDA' ORDER BY "lledred"
SELECT "enw_dinas" FROM "dinas" WHERE "gwlad" = 'UDA' ORDER BY "lledred"
SELECT talaith, COUNT(*) AS nifer_dinasoedd FROM dinas GROUP BY talaith
SELECT talaith, COUNT(DISTINCT cod_dinas) AS nifer_ddinasoedd FROM dinas GROUP BY talaith
SELECT gwlad, COUNT(*) AS nifer_dinasoedd FROM dinas GROUP BY gwlad ORDER BY gwlad
SELECT gwlad, COUNT(DISTINCT cod_dinas) AS nifer_dinasoedd FROM dinas GROUP BY gwlad
SELECT DISTINCT talaith FROM dinas GROUP BY talaith HAVING COUNT(*) >= 2
SELECT talaith FROM dinas GROUP BY talaith HAVING COUNT(*) >= 2
SELECT dinas.talaith FROM dinas GROUP BY dinas.talaith ORDER BY COUNT(*) DESC LIMIT 1
SELECT talaith FROM dinas GROUP BY talaith ORDER BY COUNT(*) DESC LIMIT 1
SELECT gwlad FROM dinas GROUP BY gwlad ORDER BY COUNT(*) ASC LIMIT 1
SELECT gwlad FROM dinas GROUP BY gwlad ORDER BY COUNT(*) ASC LIMIT 1
SELECT "enw_cyntaf", "cyfenw" FROM "myfyriwr" WHERE "cod_dinas" IN ( SELECT "cod_dinas" FROM "dinas" WHERE "talaith" = 'MD' )
SELECT cyfenw || ' ' || enw_cyntaf AS enw_lawn FROM myfyriwr WHERE cod_dinas = 'MD'
SELECT COUNT(*) AS cyfwerth_fyfyrwyr FROM myfyriwr WHERE cod_dinas IN ( SELECT cod_dinas FROM dinas WHERE gwlad = 'Tsieina' )
SELECT COUNT(*) FROM myfyriwr WHERE cod_dinas IN (SELECT cod_dinas FROM dinas WHERE gwlad = 'Tsieina')
SELECT "enw_cyntaf", "prif_bwnc" FROM "myfyriwr" WHERE "cod_dinas" = 'Baltimore'
SELECT "enw_cyntaf", "prif_bwnc" FROM "myfyriwr" WHERE "cod_dinas" = 'Baltimore'
SELECT gwlad, COUNT(*) AS nifer_myfyrwyr FROM myfyriwr JOIN dinas ON myfyriwr.cod_dinas = dinas.cod_dinas GROUP BY gwlad
SELECT gwlad, COUNT(*) AS nifer_fyfyrwyr FROM myfyriwr JOIN dinas ON myfyriwr.cod_dinas = dinas.cod_dinas GROUP BY gwlad
SELECT dinas.cod_dinas, COUNT(myfyriwr.id_myfyriwr) AS nifer_myfyrwyr FROM dinas LEFT JOIN myfyriwr ON dinas.cod_dinas = myfyriwr.cod_dinas GROUP BY dinas.cod_dinas ORDER BY dinas.cod_dinas
SELECT dinas.cod_dinas, COUNT(myfyriwr.id_myfyriwr) AS nifer_fyfyrwyr FROM dinas LEFT JOIN myfyriwr ON dinas.cod_dinas = myfyriwr.cod_dinas GROUP BY dinas.cod_dinas ORDER BY dinas.cod_dinas
SELECT dinas.talaith FROM dinas JOIN myfyriwr ON dinas.cod_dinas = myfyriwr.cod_dinas GROUP BY dinas.talaith ORDER BY COUNT(myfyriwr.id_myfyriwr) DESC LIMIT 1
SELECT talaith FROM dinas d JOIN myfyriwr m ON d.cod_dinas = (SELECT cod_dinas FROM pellter_uniongyrchol WHERE cod_dinas1 = d.cod_dinas OR cod_dinas2 = d.cod_dinas) GROUP BY talaith ORDER BY COUNT(DISTINCT m.id_myfyriwr) DESC LIMIT 1
SELECT d.gwlad FROM dinas d WHERE NOT EXISTS ( SELECT 1 FROM myfyriwr mf JOIN dinas d2 ON mf.cod_dinas = d2.cod_dinas WHERE d2.gwlad = d.gwlad ) OR ( SELECT COUNT(*) FROM myfyriwr mf JOIN dinas d2 ON mf.cod_dinas = d2.cod_dinas WHERE d2.gwlad = d.gwlad ) = ( SELECT MIN(COUNT(*)) FROM myfyriwr mf JOIN dinas d2 ON mf.cod_dinas = d2.cod_dinas GROUP BY d2.gwlad )
SELECT d.gwlad FROM dinas d WHERE d.cod_dinas IN ( SELECT cod_dinas FROM myfyriwr GROUP BY cod_dinas ) GROUP BY d.gwlad ORDER BY COUNT(*) ASC LIMIT 1
SELECT dinas.enw_dinas FROM dinas JOIN myfyriwr ON dinas.cod_dinas = myfyriwr.cod_dinas GROUP BY dinas.enw_dinas HAVING COUNT(myfyriwr.id_myfyriwr) >= 3
SELECT dinas.enw_dinas FROM dinas JOIN myfyriwr ON dinas.cod_dinas = myfyriwr.cod_dinas GROUP BY dinas.enw_dinas HAVING COUNT(myfyriwr.id_myfyriwr) >= 3
SELECT talaith FROM dinas WHERE cod_dinas IN ( SELECT cod_dinas FROM myfyriwr GROUP BY cod_dinas HAVING COUNT(*) > 5 )
SELECT talaith FROM dinas WHERE cod_dinas IN ( SELECT cod_dinas FROM myfyriwr GROUP BY cod_dinas HAVING COUNT(*) > 5 )
SELECT id_myfyriwr FROM myfyriwr WHERE cod_dinas NOT IN (SELECT cod_dinas FROM dinas WHERE gwlad = 'UDA')
SELECT id_myfyriwr FROM myfyriwr WHERE cod_dinas NOT IN (SELECT cod_dinas FROM dinas WHERE gwlad = 'UDA')
SELECT "id_myfyriwr" FROM "myfyriwr" WHERE "rhyw" = 'F' AND "cod_dinas" IN ( SELECT "cod_dinas" FROM "dinas" WHERE "talaith" = 'PA' )
SELECT m.id_myfyriwr FROM myfyriwr m JOIN dinas d ON m.cod_dinas = d.cod_dinas WHERE m.rhyw = 'benywaidd' AND d.talaith = 'PA'
SELECT id_myfyriwr FROM myfyriwr WHERE rhyw = 'gwrywaidd' AND cod_dinas NOT IN ( SELECT cod_dinas FROM dinas WHERE gwlad = 'UDA' )
SELECT id_myfyriwr FROM myfyriwr WHERE rhyw = 'Gwrywaidd' AND gwlad != 'UDA'
SELECT pellter FROM pellter_uniongyrchol WHERE (cod_dinas1 = 'BAL' AND cod_dinas2 = 'CHI') OR (cod_dinas1 = 'CHI' AND cod_dinas2 = 'BAL')
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = 'BAL' AND cod_dinas2 = 'CHI' OR cod_dinas1 = 'CHI' AND cod_dinas2 = 'BAL'
SELECT pellter FROM pellter_uniongyrchol WHERE (cod_dinas1 = 'Boston' AND cod_dinas2 = 'Newark') OR (cod_dinas1 = 'Newark' AND cod_dinas2 = 'Boston')
SELECT pellter FROM pellter_uniongyrchol WHERE (cod_dinas1 = 'Boston' AND cod_dinas2 = 'Newark') OR (cod_dinas1 = 'Newark' AND cod_dinas2 = 'Boston')
SELECT MIN(pellter) AS pellter_lleiaf, MAX(pellter) AS pellter_mwyaf, AVG(pellter) AS pellter_cyfartalog FROM pellter_uniongyrchol
SELECT AVG(pellter) AS pellteroedd_cyfartalog, MIN(pellter) AS pellteroedd_lleiaf, MAX(pellter) AS pellteroedd_mwyaf FROM pellter_uniongyrchol
SELECT dinas1.cod_dinas AS dinas1, dinas2.cod_dinas AS dinas2, pellter_uniongyrchol.pellter FROM pellter_uniongyrchol JOIN dinas AS dinas1 ON pellter_uniongyrchol.cod_dinas1 = dinas1.cod_dinas JOIN dinas AS dinas2 ON pellter_uniongyrchol.cod_dinas2 = dinas2.cod_dinas ORDER BY pellter DESC LIMIT 1
SELECT cod_dinas FROM dinas WHERE pellter = (SELECT MAX(pellter) FROM pellter_uniongyrchol)
SELECT d1.cod_dinas AS dinas1, d2.cod_dinas AS dinas2, d1.enw_dinas AS enw_dinas1, d2.enw_dinas AS enw_dinas2, pu.pellter FROM pellter_uniongyrchol pu JOIN dinas d1 ON pu.cod_dinas1 = d1.cod_dinas JOIN dinas d2 ON pu.cod_dinas2 = d2.cod_dinas WHERE pu.pellter > (SELECT AVG(pellter) FROM pellter_uniongyrchol)
SELECT d.cod_dinas FROM dinas d WHERE d.lledred > (SELECT AVG(pellter) FROM pellter_uniongyrchol)
SELECT d1.cod_dinas AS dinas1, d1.enw_dinas AS enw_dinas1, d1.talaith AS talaith1, d1.gwlad AS gwlad1, d2.cod_dinas AS dinas2, d2.enw_dinas AS enw_dinas2, d2.talaith AS talaith2, d2.gwlad AS gwlad2 FROM dinas d1 JOIN pellter_uniongyrchol pu ON d1.cod_dinas = pu.cod_dinas1 JOIN dinas d2 ON pu.cod_dinas2 = d2.cod_dinas WHERE pu.pellter < 1000 ORDER BY pu.pellter
SELECT dinas.cod_dinas FROM dinas WHERE EXISTS ( SELECT 1 FROM pellter_uniongyrchol WHERE dinas.cod_dinas = pellter_uniongyrchol.cod_dinas1 AND pellter_uniongyrchol.pellter < 1000 ) OR EXISTS ( SELECT 1 FROM pellter_uniongyrchol WHERE dinas.cod_dinas = pellter_uniongyrchol.cod_dinas2 AND pellter_uniongyrchol.pellter < 1000 )
SELECT SUM(pellter_uniongyrchol.pellter) FROM pellter_uniongyrchol WHERE pellter_uniongyrchol.cod_dinas1 = (SELECT cod_dinas FROM dinas WHERE enw_dinas = 'BAL') OR pellter_uniongyrchol.cod_dinas2 = (SELECT cod_dinas FROM dinas WHERE enw_dinas = 'BAL')
SELECT SUM(pellter_uniongyrchol.pellter) FROM pellter_uniongyrchol WHERE pellter_uniongyrchol.cod_dinas1 = 'BAL' OR pellter_uniongyrchol.cod_dinas2 = 'BAL'
SELECT AVG(pellter_uniongyrchol.pellter) AS pellter_cyfartalog FROM pellter_uniongyrchol WHERE pellter_uniongyrchol.cod_dinas1 = (SELECT cod_dinas FROM dinas WHERE enw_dinas = 'Boston') OR pellter_uniongyrchol.cod_dinas2 = (SELECT cod_dinas FROM dinas WHERE enw_dinas = 'Boston')
SELECT AVG(pellter_uniongyrchol.pellter) FROM pellter_uniongyrchol WHERE pellter_uniongyrchol.cod_dinas1 = 'BOS' OR pellter_uniongyrchol.cod_dinas2 = 'BOS'
SELECT dinas.enw_dinas FROM dinas WHERE cod_dinas IN ( SELECT cod_dinas2 FROM pellter_uniongyrchol WHERE cod_dinas1 = 'CHI' -- Presuming 'CHI' is the code for Chicago ORDER BY pellter ASC LIMIT 1 )
SELECT dinas.enw_dinas FROM dinas WHERE cod_dinas IN ( SELECT cod_dinas1 FROM pellter_uniongyrchol WHERE cod_dinas2 = 'CHI' -- Presuming 'CHI' is the code for Chicago ORDER BY pellter ASC LIMIT 1 ) OR cod_dinas IN ( SELECT cod_dinas2 FROM pellter_uniongyrchol WHERE cod_dinas1 = 'CHI' ORDER BY pellter ASC LIMIT 1 )
SELECT dinas.enw_dinas FROM dinas WHERE cod_dinas IN ( SELECT cod_dinas2 FROM pellter_uniongyrchol WHERE cod_dinas1 = (SELECT cod_dinas FROM dinas WHERE enw_dinas = 'Boston') ORDER BY pellter DESC LIMIT 1 )
SELECT dinas.enw_dinas FROM dinas WHERE cod_dinas IN ( SELECT cod_dinas2 FROM pellter_uniongyrchol WHERE cod_dinas1 = 'BOS' ) ORDER BY pellter DESC LIMIT 1
SELECT d1.cod_dinas AS cod_dinas_1, d2.cod_dinas AS cod_dinas_2, COALESCE(SUM(p.pellter), 0) AS cyfanswm_pellter FROM dinas d1 CROSS JOIN dinas d2 LEFT JOIN pellter_uniongyrchol p ON (d1.cod_dinas = p.cod_dinas1 AND d2.cod_dinas = p.cod_dinas2) GROUP BY d1.cod_dinas, d2.cod_dinas ORDER BY d1.cod_dinas, d2.cod_dinas
SELECT d.cod_dinas, COALESCE(SUM(p.pellter), 0) AS swm_pellteroedd FROM dinas d LEFT JOIN pellter_uniongyrchol p ON d.cod_dinas = p.cod_dinas1 GROUP BY d.cod_dinas ORDER BY d.cod_dinas
SELECT d1.enw_dinas AS enw_dinas1, d2.enw_dinas AS enw_dinas2, AVG(pu.pellter) AS pellter_gyfartalog FROM dinas d1 JOIN pellter_uniongyrchol pu ON d1.cod_dinas = pu.cod_dinas1 JOIN dinas d2 ON pu.cod_dinas2 = d2.cod_dinas GROUP BY d1.enw_dinas, d2.enw_dinas ORDER BY d1.enw_dinas, d2.enw_dinas
SELECT dinas.enw_dinas, AVG(pellter_uniongyrchol.pellter) AS pellter_gyfartalog FROM dinas LEFT JOIN pellter_uniongyrchol ON dinas.cod_dinas = pellter_uniongyrchol.cod_dinas1 GROUP BY dinas.enw_dinas
SELECT pellter FROM pellter_uniongyrchol WHERE (cod_dinas1 IN ( SELECT cod_dinas FROM myfyriwr WHERE enw_cyntaf = 'Linda' AND cyfenw = 'Smith' ) AND cod_dinas2 IN ( SELECT cod_dinas FROM myfyriwr WHERE enw_cyntaf = 'Tracy' AND cyfenw = 'Kim' )) OR (cod_dinas1 IN ( SELECT cod_dinas FROM myfyriwr WHERE enw_cyntaf = 'Tracy' AND cyfenw = 'Kim' ) AND cod_dinas2 IN ( SELECT cod_dinas FROM myfyriwr WHERE enw_cyntaf = 'Linda' AND cyfenw = 'Smith' ))
SELECT pellter_uniongyrchol.pellter FROM pellter_uniongyrchol JOIN myfyriwr ON (pellter_uniongyrchol.cod_dinas1 = myfyriwr.cod_dinas OR pellter_uniongyrchol.cod_dinas2 = myfyriwr.cod_dinas) WHERE (myfyriwr.enw_cyntaf = 'Linda' AND myfyriwr.cyfenw = 'Smith') OR (myfyriwr.enw_cyntaf = 'Tracy' AND myfyriwr.cyfenw = 'Kim')
SELECT m.enw_cyntaf, m.cyfenw FROM myfyriwr m JOIN dinas d1 ON m.cod_dinas = d1.cod_dinas JOIN pellter_uniongyrchol p ON d1.cod_dinas = p.cod_dinas1 JOIN dinas d2 ON p.cod_dinas2 = d2.cod_dinas WHERE m.id_myfyriwr = ( SELECT m2.id_myfyriwr FROM myfyriwr m2 JOIN dinas d3 ON m2.cod_dinas = d3.cod_dinas JOIN pellter_uniongyrchol p2 ON d3.cod_dinas = p2.cod_dinas1 JOIN dinas d4 ON p2.cod_dinas2 = d4.cod_dinas JOIN myfyriwr m3 ON d4.cod_dinas = m3.cod_dinas WHERE m3.enw_cyntaf = 'Linda' AND m3.cyfenw = 'Smith' ) AND p.pellter = ( SELECT MAX(p2.pellter) FROM pellter_union
SELECT m.enw_cyntaf || ' ' || m.cyfenw AS enw_lawn FROM myfyriwr m JOIN pellter_uniongyrchol p ON m.cod_dinas = p.cod_dinas1 WHERE p.cod_dinas2 IN ( SELECT cod_dinas FROM myfyriwr WHERE cyfenw = 'Smith' AND enw_cyntaf = 'Linda' ) ORDER BY p.pellter DESC LIMIT 1
SELECT talaith FROM dinas WHERE cod_dinas IN ( SELECT cod_dinas FROM myfyriwr WHERE enw_cyntaf = 'Linda' )
SELECT talaith FROM dinas WHERE cod_dinas = (SELECT cod_dinas FROM myfyriwr WHERE enw_cyntaf = 'Linda')
SELECT "id_morwr", "enw", "sgor", "oedran" FROM "morwyr" WHERE "oedran" > 30
SELECT m.id_morwr, m.enw, m.sgor, m.oedran FROM morwyr m WHERE m.oedran > 30
SELECT "enw", "oedran" FROM "morwyr" WHERE "oedran" < 30
SELECT "enw", "oedran" FROM "morwyr" WHERE "oedran" < 30
SELECT c.* FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch WHERE a.id_morwr = 1
SELECT DISTINCT c.id_cwch FROM archebion a JOIN cychod c ON a.id_cwch = c.id_cwch WHERE a.id_morwr = 1
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.id_cwch = 102
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.id_cwch = 102
SELECT DISTINCT id_cwch FROM archebion
SELECT DISTINCT id_cwch FROM archebion
SELECT "enw" FROM "morwyr" WHERE "enw" LIKE '%e%'
SELECT "enw" FROM "morwyr" WHERE "enw" LIKE '%e%'
SELECT id_morwr FROM morwyr WHERE oedran > (SELECT MAX(oedran) FROM morwyr WHERE id_morwr != morwyr.id_morwr)
SELECT id_morwr FROM morwyr WHERE oedran > (SELECT MIN(oedran) FROM morwyr WHERE id_morwr != (SELECT MIN(id_morwr) FROM morwyr))
SELECT DISTINCT m.enw FROM morwyr m WHERE m.oedran > (SELECT MAX(m2.sgor) FROM morwyr m2 WHERE m2.sgor > 7)
SELECT DISTINCT m1."enw" AS "enw_morwr_hynaf" FROM "morwyr" m1 WHERE m1."oedran" > ( SELECT m2."oedran" FROM "morwyr" m2 JOIN "archebion" a ON m2."id_morwr" = a."id_morwr" JOIN "cychod" c ON a."id_cwch" = c."id_cwch" WHERE m2."sgor" > 7 GROUP BY m2."id_morwr" HAVING COUNT(DISTINCT c."id_cwch") > 0 LIMIT 1 )
SELECT "morwyr"."id_morwr", "morwyr"."enw" FROM "morwyr" WHERE "id_morwr" IN ( SELECT DISTINCT "id_morwr" FROM "archebion" GROUP BY "id_morwr" HAVING COUNT(*) >= 1 )
SELECT m.id_morwr, m.enw FROM morwyr m WHERE EXISTS ( SELECT 1 FROM archebion a WHERE a.id_morwr = m.id_morwr GROUP BY a.id_morwr HAVING COUNT(DISTINCT a.id_cwch) >= 1 )
SELECT m.id_morwr, m.enw FROM morwyr m WHERE m.id_morwr IN ( SELECT morwr.id_morwr FROM archebion JOIN cychod ON archebion.id_cwch = cychod.id_cwch GROUP BY morwr.id_morwr HAVING COUNT(DISTINCT archebion.id_cwch) > 1 )
SELECT DISTINCT m.enw FROM morwyr m WHERE m.id_morwr IN ( SELECT morwr.id_morwr FROM archebion JOIN cychod ON archebion.id_cwch = cychod.id_cwch GROUP BY morwr.id_morwr HAVING COUNT(DISTINCT archebion.id_cwch) >= 2 )
SELECT DISTINCT m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT DISTINCT m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT m.id_morwr, m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT m.id_morwr, m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT DISTINCT m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.enw IN ('coch', 'glas')
SELECT DISTINCT m.id_morwr FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.enw IN ('coch', 'glas')
SELECT m.id_morwr, m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.enw IN ('coch', 'glas')
SELECT m.id_morwr, m.enw FROM morwyr m WHERE EXISTS ( SELECT 1 FROM archebion a JOIN cychod c ON a.id_cwch = c.id_cwch WHERE a.id_morwr = m.id_morwr AND c.enw IN ('coch', 'glas') )
SELECT "id_morwr" FROM "morwyr" WHERE "id_morwr" NOT IN (SELECT DISTINCT "id_morwr" FROM "archebion")
SELECT "id_morwr" FROM "morwyr" WHERE "id_morwr" NOT IN (SELECT DISTINCT "id_morwr" FROM "archebion")
SELECT m.id_morwr, m.enw FROM morwyr m WHERE NOT EXISTS ( SELECT 1 FROM archebion a WHERE a.id_morwr = m.id_morwr )
SELECT "id_morwr", "enw" FROM "morwyr" WHERE "id_morwr" NOT IN (SELECT DISTINCT "id_morwr" FROM "archebion")
SELECT "id_morwr" FROM "morwyr" WHERE "id_morwr" NOT IN ( SELECT DISTINCT "id_morwr" FROM "archebion" )
SELECT "id_morwr" FROM "morwyr" WHERE "id_morwr" NOT IN (SELECT DISTINCT "id_morwr" FROM "archebion")
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE a.id_cwch = 103
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.id_cwch = 103
SELECT m.enw FROM morwyr m WHERE m.sgor > (SELECT sgor FROM morwyr WHERE enw = 'Luis') AND m.enw != 'Luis'
SELECT m.enw AS enw_morwr FROM morwyr m WHERE m.sgor > (SELECT sgor FROM morwyr WHERE enw = 'Luis') AND m.enw != 'Luis'
SELECT m.enw FROM morwyr m WHERE m.sgor > (SELECT sgor FROM morwyr WHERE enw = 'Luis')
SELECT m.enw FROM morwyr m WHERE m.sgor > (SELECT sgor FROM morwyr WHERE enw = 'Luis')
SELECT m.id_morwr, m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE m.sgor > 2
SELECT m.id_morwr, m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr WHERE m.sgor >= 3
SELECT enw, oedran FROM morwyr ORDER BY oedran ASC LIMIT 1
SELECT "enw", "oedran" FROM "morwyr" ORDER BY "oedran" DESC LIMIT 1
SELECT COUNT(*) FROM morwyr
SELECT COUNT(*) AS cyfwerth_morwyr FROM morwyr
SELECT AVG(morwyr.oedran) FROM morwyr WHERE morwyr.sgor = 7
SELECT AVG(morwyr.oedran) FROM morwyr JOIN archebion ON morwyr.id_morwr = archebion.id_morwr WHERE morwyr.sgor = 7
SELECT COUNT(*) FROM morwyr WHERE enw LIKE 'D%'
SELECT COUNT(*) FROM morwyr WHERE enw LIKE 'D%'
SELECT AVG("sgor") AS sgor_gyfartalog, MAX("oedran") AS oedran_mwyaf FROM "morwyr"
SELECT AVG("sgor") AS sgor_gyfartalog, MAX("oedran") AS oedran_mwyaf FROM "morwyr"
SELECT id_cwch, COUNT(*) AS nifer_archebion FROM archebion GROUP BY id_cwch
SELECT COUNT(*) AS nifer_archebion, c.id_cwch, c.enw FROM cychod c LEFT JOIN archebion a ON c.id_cwch = a.id_cwch GROUP BY c.id_cwch, c.enw
SELECT c.id_cwch, COUNT(a.id_morwr) AS nifer_archebion FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch WHERE c.id_cwch IN ( SELECT id_cwch FROM archebion GROUP BY id_cwch HAVING COUNT(id_morwr) > 50 ) GROUP BY c.id_cwch
SELECT COUNT(*) AS nifer_archebion, c.id_cwch FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch WHERE c.id_cwch > 50 GROUP BY c.id_cwch
SELECT c.id_cwch, COUNT(a.id_morwr) AS nifer_archebion FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch GROUP BY c.id_cwch HAVING COUNT(a.id_morwr) > 1
SELECT c.id_cwch, COUNT(a.id_morwr) AS nifer_archebion FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch GROUP BY c.id_cwch HAVING COUNT(a.id_morwr) > 1
SELECT c.id_cwch, COUNT(a.id_morwr) AS nifer_archebion FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch WHERE a.id_morwr IN ( SELECT id_morwr FROM morwyr WHERE id_morwr > 1 ) GROUP BY c.id_cwch
SELECT c.id_cwch, COUNT(a.id_morwr) AS nifer_archebion FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch WHERE a.id_morwr IN (SELECT id_morwr FROM morwyr WHERE oedran > 1) GROUP BY c.id_cwch
SELECT morwyr.sgor, AVG(morwyr.oedran) AS oedran_gyfartalog FROM morwyr JOIN archebion ON morwyr.id_morwr = archebion.id_morwr JOIN cychod ON archebion.id_cwch = cychod.id_cwch WHERE cychod.enw = 'coch' GROUP BY morwyr.sgor ORDER BY morwyr.sgor
SELECT AVG(m.sgor) AS sgor_gyfartalog, AVG(m.oedran) AS oedran_gyfartalog FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'coch'
SELECT m.enw, m.sgor, m.oedran FROM morwyr m ORDER BY m.sgor DESC, m.oedran DESC
SELECT morwyr.id_morwr, morwyr.enw, morwyr.sgor, morwyr.oedran FROM morwyr ORDER BY morwyr.sgor DESC, morwyr.oedran DESC
SELECT COUNT(DISTINCT id_cwch) AS cyfanswm_cychod FROM cychod
SELECT COUNT(DISTINCT id_cwch) AS nifer_cychod FROM cychod
SELECT COUNT(*) FROM cychod WHERE lliw = 'coch'
SELECT COUNT(*) FROM cychod WHERE lliw = 'coch'
SELECT DISTINCT c.enw FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch JOIN morwyr m ON a.id_morwr = m.id_morwr WHERE m.oedran BETWEEN 20 AND 30
SELECT DISTINCT c.enw FROM cychod c JOIN archebion a ON c.id_cwch = a.id_cwch JOIN morwyr m ON a.id_morwr = m.id_morwr WHERE m.oedran BETWEEN 20 AND 30
SELECT m.enw FROM morwyr m WHERE m.sgor > ( SELECT MAX(m2.sgor) FROM morwyr m2 JOIN archebion a ON m2.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.enw = 'coch' )
SELECT m.enw FROM morwyr m WHERE m.sgor > ( SELECT MAX(m2.sgor) FROM morwyr m2 JOIN archebion a ON m2.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.enw = 'coch' )
SELECT MAX("sgor") FROM "morwyr"
SELECT MAX("sgor") FROM "morwyr"
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.enw = 'Melon'
SELECT m.enw FROM morwyr m JOIN archebion a ON m.id_morwr = a.id_morwr JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.enw = 'Melon'
SELECT m.enw, m.oedran FROM morwyr m ORDER BY m.sgor DESC
SELECT m.enw, m.oedran FROM morwyr m WHERE m.id_morwr IN ( SELECT DISTINCT morwr.id_morwr FROM archebion JOIN cychod ON archebion.id_cwch = cychod.id_cwch ORDER BY morwyr.sgor DESC )
SELECT "model", "dosbarth", "id_clustffon" FROM "clustffon" ORDER BY "pris" ASC LIMIT 1
SELECT "model", "pris" FROM "clustffon" ORDER BY "pris" DESC LIMIT 1
SELECT DISTINCT "model" FROM "clustffon" ORDER BY "model"
SELECT DISTINCT "clustffon"."model" FROM "clustffon" ORDER BY "clustffon"."model"
SELECT "dosbarth" FROM "clustffon" GROUP BY "dosbarth" ORDER BY COUNT(*) DESC LIMIT 1
SELECT "dosbarth", COUNT(*) AS nifer_clustffon FROM "clustffon" GROUP BY "dosbarth" ORDER BY nifer_clustffon DESC LIMIT 1
SELECT "dosbarth" FROM "clustffon" GROUP BY "dosbarth" HAVING COUNT(*) > 2
SELECT "dosbarth" FROM "clustffon" GROUP BY "dosbarth" HAVING COUNT(*) <= 2
SELECT c."dosbarth", COUNT(c."id_clustffon") AS nifer_clustffon FROM "clustffon" c WHERE c."pris" > 200 GROUP BY c."dosbarth"
SELECT dosbarth, COUNT(*) AS nifer_clustffon FROM clustffon WHERE pris > 200 GROUP BY dosbarth
SELECT COUNT(DISTINCT "model") AS nifer_badau_clust_ddibynnol FROM "clustffon"
SELECT COUNT(DISTINCT "model") AS nifer_gwahanol_badiau_clust FROM "clustffon"
SELECT c1."model", c1."dosbarth", SUM(s."nifer") AS "cyfartaledd_defnydd" FROM "clustffon" c1 JOIN "stoc" s ON c1."id_clustffon" = s."id_clustffon" GROUP BY c1."model", c1."dosbarth" ORDER BY "cyfartaledd_defnydd" DESC LIMIT 2
SELECT c."model", SUM(s."nifer") AS "total_nifer" FROM "clustffon" c JOIN "stoc" s ON c."id_clustffon" = s."id_clustffon" GROUP BY c."model" ORDER BY "total_nifer" DESC LIMIT 2
SELECT clustffon.model, clustffon.dosbarth, clustffon.gwneuthuriad FROM clustffon ORDER BY clustffon.db_gyrrwr_gyfatebol DESC LIMIT 1
SELECT clustffon.model, clustffon.dosbarth, clustffon.gwneuthuriad, clustffon.pris FROM clustffon ORDER BY clustffon.pris ASC LIMIT 1
SELECT gwneuthuriad, AVG(pris) AS pris_cyfartalog FROM clustffon GROUP BY gwneuthuriad
SELECT AVG("pris") AS cyfartal_gostio FROM "clustffon" GROUP BY "gwneuthuriad"
SELECT DISTINCT c."dosbarth" FROM "clustffon" c WHERE c."id_clustffon" IN ( SELECT "id_clustffon" FROM "stoc" WHERE "id_siop" IN ( SELECT "id_siop" FROM "siop" WHERE "enw" LIKE '%Powlenni%' ) ) OR c."id_clustffon" IN ( SELECT "id_clustffon" FROM "stoc" WHERE "id_siop" IN ( SELECT "id_siop" FROM "siop" WHERE "enw" LIKE '%Padiau Cysur%' ) )
SELECT DISTINCT c."dosbarth" FROM "clustffon" c WHERE c."padiau_clust" IN ('Powlenni', 'Padiau Cysur')
SELECT c.id_clustffon, c.model, c.dosbarth, c.db_gyrrwr_gyfatebol, c.gwneuthuriad, c.padiau_clust, c.pris FROM clustffon c WHERE c.gwneuthuriad != 'Plastig'
SELECT c.id_clustffon, c.model, c.dosbarth, c.db_gyrrwr_gyfatebol, c.gwneuthuriad, c.padiau_clust, c.pris FROM clustffon c WHERE c.gwneuthuriad != 'Plastig'
SELECT c.id_clustffon, c.model, c.pris FROM clustffon c WHERE c.pris < (SELECT AVG(pris) FROM clustffon)
SELECT c."model" FROM "clustffon" c WHERE c."pris" < (SELECT AVG("pris") FROM "clustffon")
SELECT "enw", "dyddiad_agor" FROM "siop" ORDER BY "dyddiad_agor"
SELECT "enw" FROM "siop" ORDER BY "dyddiad_agor"
SELECT s.enw, s.parcio FROM siop s WHERE s.cymdogaeth = 'Tarzana'
SELECT s.enw, s.parcio FROM siop s WHERE s.cymdogaeth = 'Tarzana'
SELECT COUNT(DISTINCT "cymdogaeth") AS nifer_cymdogaethau FROM "siop"
SELECT COUNT(DISTINCT "cymdogaeth") FROM "siop"
SELECT cymdogaeth, COUNT(DISTINCT s.id_siop) AS nifer_siopau FROM siop s GROUP BY cymdogaeth
SELECT cymdogaeth, COUNT(DISTINCT id_siop) AS nifer_siopau FROM siop GROUP BY cymdogaeth
SELECT s.enw, MAX(stoc.nifer) AS nifer_fwyaf FROM siop s JOIN stoc ON s.id_siop = stoc.id_siop GROUP BY s.enw ORDER BY nifer_fwyaf DESC LIMIT 1
SELECT s.enw, SUM(st.nifer) AS cyfanswm_nifer FROM siop s JOIN stoc st ON s.id_siop = st.id_siop GROUP BY s.enw
SELECT s.enw FROM siop s WHERE NOT EXISTS ( SELECT 1 FROM stoc st WHERE st.id_siop = s.id_siop AND EXISTS ( SELECT 1 FROM stoc st2 WHERE st2.id_siop = s.id_siop AND st2.id_clustffon != st.id_clustffon ) )
SELECT s.enw FROM siop s WHERE s.id_siop NOT IN ( SELECT DISTINCT id_siop FROM stoc )
SELECT c.id_clustffon, c.model FROM clustffon c WHERE c.id_clustffon NOT IN ( SELECT DISTINCT id_clustffon FROM stoc )
SELECT c.id_clustffon, c.model FROM clustffon c WHERE c.id_clustffon NOT IN ( SELECT DISTINCT id_clustffon FROM stoc )
SELECT c."model" FROM "clustffon" c JOIN "stoc" s ON c."id_clustffon" = s."id_clustffon" GROUP BY c."model" ORDER BY SUM(s."nifer") DESC LIMIT 1
SELECT c."model" FROM "clustffon" c JOIN "stoc" s ON c."id_clustffon" = s."id_clustffon" GROUP BY c."model" ORDER BY SUM(s."nifer") DESC LIMIT 1
SELECT SUM(s.nifer) FROM stoc s JOIN siop si ON s.id_siop = si.id_siop WHERE si.enw = 'Woodman'
SELECT SUM(s.nifer) FROM stoc s JOIN siop siop ON s.id_siop = siop.id_siop WHERE siop.enw = 'Woodman'
SELECT s.cymdogaeth FROM siop s WHERE NOT EXISTS ( SELECT 1 FROM stoc st JOIN clustffon cf ON st.id_clustffon = cf.id_clustffon WHERE st.id_siop = s.id_siop )
SELECT s.enw FROM siop s WHERE NOT EXISTS ( SELECT 1 FROM stoc st WHERE st.id_siop = s.id_siop )
SELECT COUNT(*) AS nifer_cynhadleddau FROM "cynhadledd"
SELECT COUNT(*) AS cyfanswm_cynhadledd FROM cynhadledd
SELECT DISTINCT "enw_cynhadledd" FROM "cynhadledd"
SELECT DISTINCT "enw_cynhadledd" FROM "cynhadledd"
SELECT "enw_cynhadledd", "blwyddyn", "lleoliad" FROM "cynhadledd"
SELECT "enw_cynhadledd", "blwyddyn", "lleoliad" FROM "cynhadledd"
SELECT "cynhadledd"."enw_cynhadledd", COUNT("cyfranogiad_cynhadledd"."id_staff") AS nifer_y_gweithiau FROM "cynhadledd" LEFT JOIN "cyfranogiad_cynhadledd" ON "cynhadledd"."id_cynhadledd" = "cyfranogiad_cynhadledd"."id_cynhadledd" GROUP BY "cynhadledd"."id_cynhadledd", "cynhadledd"."enw_cynhadledd" ORDER BY "cynhadledd"."enw_cynhadledd"
SELECT "enw_cynhadledd", COUNT(*) AS "nifer_weithiau" FROM "cynhadledd" GROUP BY "enw_cynhadledd"
SELECT blwyddyn, COUNT(id_cynhadledd) AS nifer_cynhadleddau FROM cynhadledd GROUP BY blwyddyn ORDER BY blwyddyn
SELECT COUNT(DISTINCT "blwyddyn") AS nifer_cynhadleddau_bob_blwyddyn FROM "cynhadledd"
SELECT "blwyddyn", COUNT(*) AS nifer_cynhadleddau FROM "cynhadledd" GROUP BY "blwyddyn" ORDER BY nifer_cynhadleddau ASC LIMIT 1
SELECT "blwyddyn", COUNT(*) AS nifer_cynhadleddau FROM "cynhadledd" GROUP BY "blwyddyn" ORDER BY nifer_cynhadleddau ASC LIMIT 1
SELECT lleoliad FROM cynhadledd GROUP BY lleoliad HAVING COUNT(id_cynhadledd) >= 2
SELECT lleoliad FROM cynhadledd GROUP BY lleoliad HAVING COUNT(id_cynhadledd) >= 2
SELECT s.enw_sefydliad, s.lleoliad, s.sefydlwyd FROM sefydliad s
SELECT "enw_sefydliad", "lleoliad", "sefydlwyd" FROM "sefydliad"
SELECT COUNT(*) AS nifer_sefydliadau FROM sefydliad WHERE sefydlwyd BETWEEN 1850 AND 1900
SELECT COUNT(*) AS nifer_sefydliadau FROM sefydliad WHERE sefydlwyd BETWEEN 1850 AND 1900
SELECT "enw_sefydliad", "lleoliad" FROM "sefydliad" ORDER BY "sefydlwyd" DESC LIMIT 1
SELECT "enw_sefydliad", "lleoliad" FROM "sefydliad" ORDER BY "sefydlwyd" DESC LIMIT 1
SELECT s.enw_sefydliad, COUNT(st.id_staff) AS nifer_staff FROM sefydliad s JOIN staff st ON s.id_sefydliad = st.id_sefydliad WHERE s.sefydlwyd > 1800 GROUP BY s.enw_sefydliad, s.id_sefydliad
SELECT s.id_sefydliad, s.enw_sefydliad, COUNT(st.id_staff) AS nifer_aelodau FROM sefydliad s JOIN staff st ON s.id_sefydliad = st.id_sefydliad WHERE s.sefydlwyd > 1800 GROUP BY s.id_sefydliad, s.enw_sefydliad ORDER BY s.id_sefydliad
SELECT s.enw_sefydliad FROM sefydliad s WHERE s.id_sefydliad NOT IN ( SELECT DISTINCT id_sefydliad FROM staff )
SELECT s.enw_sefydliad FROM sefydliad s WHERE s.id_sefydliad NOT IN ( SELECT DISTINCT id_sefydliad FROM staff )
SELECT s.enw FROM staff s WHERE s.oedran > (SELECT AVG(oedran) FROM staff)
SELECT s.enw FROM staff s WHERE s.oedran > (SELECT AVG(oedran) FROM staff)
SELECT MIN("oedran") AS oedran_lleiaf, MAX("oedran") AS oedran_mwyaf FROM "staff" WHERE "cenedligrwydd" = 'Unol Daleithiau'
SELECT MIN("oedran") AS oedran_lleiaf, MAX("oedran") AS oedran_mwyaf FROM "staff"
SELECT DISTINCT c.enw_cynhadledd FROM cyfranogiad_cynhadledd cc JOIN staff s ON cc.id_staff = s.id_staff JOIN cynhadledd c ON cc.id_cynhadledd = c.id_cynhadledd WHERE s.cenedligrwydd = 'Canada'
SELECT DISTINCT "cynhadledd"."enw_cynhadledd" FROM "cynhadledd" JOIN "cyfranogiad_cynhadledd" ON "cynhadledd"."id_cynhadledd" = "cyfranogiad_cynhadledd"."id_cynhadledd" JOIN "staff" ON "cyfranogiad_cynhadledd"."id_staff" = "staff"."id_staff" WHERE "staff"."cenedligrwydd" = 'Canada'
SELECT s.enw FROM staff s JOIN cyfranogiad_cynhadledd cc ON s.id_staff = cc.id_staff WHERE cc.rol IN ('Siaradwr', 'Noddwr')
SELECT s.enw FROM staff s JOIN cyfranogiad_cynhadledd cc ON s.id_staff = cc.id_staff WHERE cc.rol IN ('Siaradwr', 'Noddwr')
SELECT DISTINCT s.enw FROM staff s JOIN cyfranogiad_cynhadledd cc ON s.id_staff = cc.id_staff WHERE cc.rol = 'ACL' OR cc.rol = 'Naccl'
SELECT s.enw FROM staff s JOIN cyfranogiad_cynhadledd cc ON s.id_staff = cc.id_staff WHERE cc.id_cynhadledd IN ( SELECT id_cynhadledd FROM cynhadledd WHERE enw_cynhadledd IN ('ACL', 'NACCL') )
SELECT DISTINCT s.enw FROM staff s JOIN cyfranogiad_cynhadledd cc ON s.id_staff = cc.id_staff JOIN cynhadledd c ON cc.id_cynhadledd = c.id_cynhadledd WHERE c.blwyddyn IN (2003, 2004)
SELECT DISTINCT s.enw FROM staff s JOIN cyfranogiad_cynhadledd cc ON s.id_staff = cc.id_staff JOIN cynhadledd c ON cc.id_cynhadledd = c.id_cynhadledd WHERE c.blwyddyn IN (2003, 2004)
SELECT c.enw_cynhadledd, c.blwyddyn, COUNT(DISTINCT cy.id_staff) AS nifer_cyfranogwyr FROM cynhadledd c LEFT JOIN cyfranogiad_cynhadledd cy ON c.id_cynhadledd = cy.id_cynhadledd GROUP BY c.id_cynhadledd, c.enw_cynhadledd, c.blwyddyn ORDER BY c.blwyddyn, c.enw_cynhadledd
SELECT c.id_cynhadledd, c.enw_cynhadledd, c.blwyddyn, COUNT(DISTINCT cy.id_staff) AS nifer_cyfranogwyr FROM cynhadledd c LEFT JOIN cyfranogiad_cynhadledd cy ON c.id_cynhadledd = cy.id_cynhadledd GROUP BY c.id_cynhadledd, c.enw_cynhadledd, c.blwyddyn ORDER BY c.id_cynhadledd
SELECT "cynhadledd"."enw_cynhadledd" FROM "cynhadledd" JOIN "cyfranogiad_cynhadledd" ON "cynhadledd"."id_cynhadledd" = "cyfranogiad_cynhadledd"."id_cynhadledd" GROUP BY "cynhadledd"."id_cynhadledd", "cynhadledd"."enw_cynhadledd" ORDER BY COUNT(*) DESC LIMIT 2
SELECT "cynhadledd"."enw_cynhadledd" FROM "cynhadledd" JOIN "cyfranogiad_cynhadledd" ON "cynhadledd"."id_cynhadledd" = "cyfranogiad_cynhadledd"."id_cynhadledd" GROUP BY "cynhadledd"."id_cynhadledd", "cynhadledd"."enw_cynhadledd" ORDER BY COUNT(*) DESC LIMIT 2
SELECT s.enw, s.cenedligrwydd FROM staff s WHERE NOT EXISTS ( SELECT 1 FROM cyfranogiad_cynhadledd cc WHERE cc.id_staff = s.id_staff AND EXISTS ( SELECT 1 FROM cynhadledd c WHERE c.id_cynhadledd = cc.id_cynhadledd AND c.enw_cynhadledd LIKE '%ACL%' ) )
SELECT s.enw, s.cenedligrwydd FROM staff s WHERE EXISTS ( SELECT 1 FROM cyfranogiad_cynhadledd cc WHERE cc.id_staff = s.id_staff AND cc.id_cynhadledd IN ( SELECT id_cynhadledd FROM cynhadledd WHERE enw_cynhadledd LIKE '%ACL%' ) )
SELECT s.enw_sefydliad, s.lleoliad FROM sefydliad s WHERE s.id_sefydliad NOT IN ( SELECT DISTINCT id_sefydliad FROM cyfranogiad_cynhadledd JOIN staff ON cyfranogiad_cynhadledd.id_staff = staff.id_staff WHERE cyfranogiad_cynhadledd.id_cynhadledd IN ( SELECT id_cynhadledd FROM cynhadledd WHERE blwyddyn = 2004 ) )
SELECT s.enw_sefydliad, s.lleoliad FROM sefydliad s WHERE s.id_sefydliad NOT IN ( SELECT DISTINCT id_sefydliad FROM cyfranogiad_cynhadledd JOIN staff ON cyfranogiad_cynhadledd.id_staff = staff.id_staff WHERE cyfranogiad_cynhadledd.id_cynhadledd IN ( SELECT id_cynhadledd FROM cynhadledd WHERE blwyddyn = 2004 ) )
SELECT "enw_peilot" FROM "sgiliau_peilot" ORDER BY "oedran" ASC LIMIT 1
SELECT "enw_peilot" FROM "sgiliau_peilot" ORDER BY "oedran" ASC LIMIT 1
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "oedran" < (SELECT AVG("oedran") FROM "sgiliau_peilot") ORDER BY "oedran"
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "oedran" > (SELECT AVG("oedran") FROM "sgiliau_peilot") ORDER BY "oedran" ASC
SELECT "enw_peilot", "enw_awyren", "oedran" FROM "sgiliau_peilot" WHERE "oedran" < 30
SELECT "enw_peilot", "enw_awyren", "oedran" FROM "sgiliau_peilot" WHERE "oedran" < 30
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "enw_awyren" = 'Piper Cub' AND "oedran" < 35
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "oedran" > 35 AND "enw_awyren" = 'Piper Cub'
SELECT lleoliad FROM awyrendy WHERE enw_awyren = 'F-14 Fighter'
SELECT lleoliad FROM awyrendy WHERE enw_awyren = 'F-14 Fighter'
SELECT DISTINCT "awyrendy"."enw_awyren" FROM "sgiliau_peilot" JOIN "awyrendy" ON "sgiliau_peilot"."enw_awyren" = "awyrendy"."enw_awyren"
SELECT COUNT(DISTINCT "lleoliad") FROM "awyrendy"
SELECT a.enw_awyren, a.lleoliad FROM awyrendy a JOIN sgiliau_peilot s ON a.enw_awyren = s.enw_awyren WHERE s.enw_peilot = 'Jones' AND s.oedran = 32
SELECT a.enw_awyren FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren WHERE s.enw_peilot = 'Jones' AND s.oedran = 32
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "oedran" > 40
SELECT COUNT(*) FROM sgiliau_peilot WHERE oedran > 40
SELECT a.enw_awyren, a.lleoliad FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE p.oedran < 35 AND a.enw_awyren = 'B-52 Bomber'
SELECT COUNT(*) FROM sgiliau_peilot WHERE "oedran" < 35 AND "enw_awyren" IN ( SELECT "enw_awyren" FROM awyrendy WHERE "lleoliad" LIKE '%B-52%' )
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "enw_awyren" = 'Piper Cub' ORDER BY "oedran" ASC LIMIT 1
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "enw_awyren" = 'Piper Cub' ORDER BY "oedran" LIMIT 1
SELECT a.enw_awyren FROM awyrendy a JOIN sgiliau_peilot s ON a.enw_awyren = s.enw_awyren GROUP BY a.enw_awyren ORDER BY COUNT(s.enw_peilot) DESC LIMIT 1
SELECT a.enw_awyren FROM awyrendy a JOIN sgiliau_peilot s ON a.enw_awyren = s.enw_awyren GROUP BY a.enw_awyren ORDER BY COUNT(s.enw_peilot) DESC LIMIT 1
SELECT "awyrendy"."enw_awyren" FROM "awyrendy" JOIN "sgiliau_peilot" ON "awyrendy"."enw_awyren" = "sgiliau_peilot"."enw_awyren" GROUP BY "awyrendy"."enw_awyren" ORDER BY COUNT(*) ASC LIMIT 1
SELECT a.enw_awyren FROM awyrendy a JOIN sgiliau_peilot s ON a.enw_awyren = s.enw_awyren GROUP BY a.enw_awyren ORDER BY COUNT(DISTINCT s.enw_peilot) ASC LIMIT 1
SELECT "sgiliau_peilot"."enw_peilot" FROM "sgiliau_peilot" JOIN "awyrendy" ON "sgiliau_peilot"."enw_awyren" = "awyrendy"."enw_awyren" WHERE "awyrendy"."lleoliad" = 'Chicago'
SELECT COUNT(DISTINCT "sgiliau_peilot"."enw_peilot") FROM "sgiliau_peilot" JOIN "awyrendy" ON "sgiliau_peilot"."enw_awyren" = "awyrendy"."enw_awyren" WHERE "awyrendy"."lleoliad" = 'Chicago'
SELECT a.enw_awyren, a.lleoliad FROM awyrendy a JOIN sgiliau_peilot s ON a.enw_awyren = s.enw_awyren WHERE s.enw_peilot = 'Smith' AND s.oedran = 41
SELECT DISTINCT a.enw_awyren FROM sgiliau_peilot p JOIN awyrendy a ON p.enw_awyren = a.enw_awyren WHERE p.enw_peilot = 'Smith' AND p.oedran = 41
SELECT DISTINCT a.enw_awyren FROM awyrendy a WHERE a.enw_awyren IN ( SELECT DISTINCT enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren HAVING COUNT(*) > 1 )
SELECT COUNT(DISTINCT "enw_awyren") FROM "sgiliau_peilot" WHERE "enw_awyren" IS NOT NULL
SELECT a.enw_awyren, a.lleoliad FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE p.enw_peilot = 'Smith'
SELECT COUNT(DISTINCT "awyrendy"."enw_awyren") FROM "sgiliau_peilot" JOIN "awyrendy" ON "sgiliau_peilot"."enw_awyren" = "awyrendy"."enw_awyren" WHERE "sgiliau_peilot"."enw_peilot" = 'Smith'
SELECT DISTINCT a.enw_awyren FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE p.oedran > 40
SELECT COUNT(DISTINCT "awyrendy"."enw_awyren") FROM "sgiliau_peilot" JOIN "awyrendy" ON "sgiliau_peilot"."enw_awyren" = "awyrendy"."enw_awyren" WHERE "sgiliau_peilot"."oedran" > 40
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "oedran" BETWEEN 30 AND 40 ORDER BY "oedran" ASC
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "oedran" BETWEEN 30 AND 40 ORDER BY "oedran" ASC
SELECT "enw_peilot" FROM "sgiliau_peilot" ORDER BY "oedran" ASC
SELECT "enw_peilot" FROM "sgiliau_peilot" ORDER BY "oedran" ASC
SELECT "awyrendy"."lleoliad", "awyrendy"."enw_awyren" FROM "awyrendy" ORDER BY "awyrendy"."enw_awyren"
SELECT a.enw_awyren, a.lleoliad FROM awyrendy a ORDER BY a.enw_awyren
SELECT DISTINCT a."enw_awyren" FROM "awyrendy" a JOIN "sgiliau_peilot" p ON a."enw_awyren" = p."enw_awyren" ORDER BY a."enw_awyren"
SELECT DISTINCT "awyrendy"."enw_awyren" FROM "awyrendy" ORDER BY "awyrendy"."enw_awyren"
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "oedran" > 40 OR "oedran" < 30
SELECT COUNT(*) FROM sgiliau_peilot WHERE "oedran" > 40 OR "oedran" < 30
SELECT "sgiliau_peilot"."enw_peilot", "sgiliau_peilot"."oedran" FROM "sgiliau_peilot" WHERE ("sgiliau_peilot"."enw_awyren" = 'Piper Cub' AND "sgiliau_peilot"."oedran" > 35) OR ("sgiliau_peilot"."enw_awyren" = 'F-14 Fighter' AND "sgiliau_peilot"."oedran" < 30)
SELECT "enw_peilot", "oedran" FROM "sgiliau_peilot" WHERE ("enw_awyren" = 'Piper Cub' AND "oedran" > 35) OR ("enw_awyren" = 'F-14 Fighter' AND "oedran" < 30)
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "enw_awyren" = 'Piper Cub' AND "enw_awyren" != 'B-52 Bomber'
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "enw_awyren" = 'Piper Cub' AND "enw_awyren" NOT IN ( SELECT "enw_awyren" FROM "awyrendy" WHERE "enw_awyren" = 'B-52 Bomber' )
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "enw_awyren" IN ('Piper Cub', 'B-52 Bomber')
SELECT "sgiliau_peilot"."enw_peilot" FROM "sgiliau_peilot" WHERE "enw_awyren" IN ('Piper Cub', 'B-52 Bomber')
SELECT MIN("oedran") AS oedrannau_cyfartalog_a_lleiaf FROM "sgiliau_peilot"
SELECT MIN("oedran") AS oedran_gyfartalog_lleiaf FROM "sgiliau_peilot"
SELECT "sgiliau_peilot"."enw_peilot" FROM "sgiliau_peilot" JOIN "awyrendy" ON "sgiliau_peilot"."enw_awyren" = "awyrendy"."enw_awyren" WHERE "awyrendy"."lleoliad" IN ('Austin', 'Boston')
SELECT "sgiliau_peilot"."enw_peilot" FROM "sgiliau_peilot" JOIN "awyrendy" ON "sgiliau_peilot"."enw_awyren" = "awyrendy"."enw_awyren" WHERE "awyrendy"."lleoliad" IN ('Austin', 'Boston')
SELECT "enw_peilot", "enw_awyren", "oedran" FROM "sgiliau_peilot" WHERE "enw_awyren" IN ('Piper Cub', 'F-14 Fighter')
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "enw_awyren" IN ('Piper Cub', 'F-14 Fighter')
SELECT aw.enw_awyren, AVG(sp.oedran) AS oedran_cyfartalog FROM sgiliau_peilot sp JOIN awyrendy aw ON sp.enw_awyren = aw.enw_awyren GROUP BY aw.enw_awyren
SELECT awyrendy.enw_awyren, AVG(sgiliau_peilot.oedran) AS oedran_cyfartalog FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren GROUP BY awyrendy.enw_awyren
SELECT COUNT(DISTINCT "awyrendy"."enw_awyren") AS nifer_awyrennau FROM "awyrendy"
SELECT COUNT(*) AS cyfradd_cofnodion, "enw_awyren" FROM "awyrendy" GROUP BY "enw_awyren"
SELECT a.enw_awyren, MIN(s.oedran) AS oedran_hynaf, s.enw_peilot FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren GROUP BY a.enw_awyren ORDER BY a.enw_awyren
SELECT awyrendy.enw_awyren, GROUP_CONCAT(DISTINCT sgiliau_peilot.enw_peilot ORDER BY sgiliau_peilot.oedran ASC) AS enwau_peilot_hynaf FROM awyrendy LEFT JOIN sgiliau_peilot ON awyrendy.enw_awyren = sgiliau_peilot.enw_awyren GROUP BY awyrendy.enw_awyren ORDER BY awyrendy.enw_awyren
SELECT sgiliau_peilot.enw_peilot FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot.enw_awyren = awyrendy.enw_awyren GROUP BY sgiliau_peilot.enw_awyren HAVING MIN(sgiliau_peilot.oedran) = (SELECT MIN(oedran) FROM sgiliau_peilot) ORDER BY sgiliau_peilot.enw_awyren
SELECT DISTINCT a.enw_awyren, MIN(s.enw_peilot) AS enw_peilot_hynaf FROM awyrendy a JOIN sgiliau_peilot s ON a.enw_awyren = s.enw_awyren GROUP BY a.enw_awyren
SELECT "enw_awyren", MAX("oedran") AS "oedran_mwyaf" FROM "sgiliau_peilot" GROUP BY "enw_awyren"
SELECT "awyrendy"."enw_awyren", GROUP_CONCAT(DISTINCT "sgiliau_peilot"."enw_peilot") AS "enwau_peilotiaid", MAX("sgiliau_peilot"."oedran") AS "oedran_mwyaf" FROM "awyrendy" LEFT JOIN "sgiliau_peilot" ON "awyrendy"."enw_awyren" = "sgiliau_peilot"."enw_awyren" GROUP BY "awyrendy"."enw_awyren"
SELECT a.enw_awyren, COUNT(s.enw_peilot) AS nifer_peilot, AVG(s.oedran) AS oedran_gyfartalog FROM awyrendy a JOIN sgiliau_peilot s ON a.enw_awyren = s.enw_awyren GROUP BY a.enw_awyren
SELECT a."enw_awyren", a."lleoliad", COUNT(s."enw_peilot") AS "nifer_peilotiaid", ROUND(AVG(s."oedran"), 2) AS "oedran_cyfartalog" FROM "awyrendy" a LEFT JOIN "sgiliau_peilot" s ON a."enw_awyren" = s."enw_awyren" GROUP BY a."enw_awyren", a."lleoliad" ORDER BY a."lleoliad"
SELECT COUNT(DISTINCT "enw_peilot") AS nifer_peilotiaid FROM "sgiliau_peilot" WHERE "oedran" < 35
SELECT a.enw_awyren, COUNT(DISTINCT p.enw_peilot) AS nifer_peilotiaid FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE p.oedran < 35 GROUP BY a.enw_awyren HAVING COUNT(DISTINCT p.enw_peilot) > 0 ORDER BY a.enw_awyren
SELECT a."lleoliad" FROM "awyrendy" a JOIN "sgiliau_peilot" p ON a."enw_awyren" = p."enw_awyren" WHERE p."oedran" = (SELECT MIN("oedran") FROM "sgiliau_peilot")
SELECT lleoliad FROM awyrendy WHERE enw_awyren = (SELECT enw_awyren FROM sgiliau_peilot ORDER BY oedran ASC LIMIT 1)
SELECT "sgiliau_peilot"."enw_peilot", "sgiliau_peilot"."oedran" FROM "sgiliau_peilot" JOIN "awyrendy" ON "sgiliau_peilot"."enw_awyren" = "awyrendy"."enw_awyren" WHERE "awyrendy"."lleoliad" = 'Austin'
SELECT "sgiliau_peilot"."enw_peilot", "sgiliau_peilot"."oedran" FROM "sgiliau_peilot" JOIN "awyrendy" ON "sgiliau_peilot"."enw_awyren" = "awyrendy"."enw_awyren" WHERE "awyrendy"."lleoliad" = 'Austin'
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "oedran" > ( SELECT MIN("oedran") FROM "sgiliau_peilot" JOIN "awyrendy" ON "sgiliau_peilot"."enw_awyren" = "awyrendy"."enw_awyren" WHERE "awyrendy"."enw_awyren" = 'Piper Cub' ) ORDER BY "enw_peilot"
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "oedran" > (SELECT MAX("oedran") FROM "sgiliau_peilot" WHERE "enw_awyren" = 'Piper Cub') ORDER BY "enw_peilot"
SELECT COUNT(*) AS nifer_peilotiaid FROM sgiliau_peilot WHERE "enw_awyren" IN ( SELECT "enw_awyren" FROM awyrendy WHERE "lleoliad" = 'F-14 Fighter' )
SELECT a.enw_awyren, a.lleoliad FROM awyrendy a WHERE a.enw_awyren = 'F-14 Fighter'
SELECT DISTINCT a.enw_awyren FROM awyrendy a JOIN sgiliau_peilot p ON a.enw_awyren = p.enw_awyren WHERE a.enw_awyren LIKE '%Bomber%'
SELECT DISTINCT a.enw_awyren FROM sgiliau_peilot s JOIN awyrendy a ON s.enw_awyren = a.enw_awyren WHERE a.enw_awyren LIKE '%Bomber%'
SELECT COUNT(*) AS nifer_peilotiaid FROM sgiliau_peilot WHERE "oedran" > ( SELECT "oedran" FROM sgiliau_peilot JOIN awyrendy ON sgiliau_peilot."enw_awyren" = awyrendy."enw_awyren" WHERE awyrendy."enw_awyren" = 'Piper Cub' LIMIT 1 )
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "oedran" > (SELECT MIN("oedran") FROM "sgiliau_peilot" WHERE "enw_awyren" = 'Piper Cub')
SELECT "enw" FROM "dosbarth" ORDER BY "arwynebedd_km" DESC LIMIT 1
SELECT "dosbarth"."arwynebedd_km", "dosbarth"."gwefan_llywodraeth" FROM "dosbarth" ORDER BY "poblogaeth" ASC LIMIT 1
SELECT "dosbarth"."enw", "dosbarth"."poblogaeth" FROM "dosbarth" WHERE "arwynebedd_km" > ( SELECT AVG("arwynebedd_km") FROM "dosbarth" )
SELECT MAX("arwynebedd_km") AS arwynebedd_mwyaf, AVG("arwynebedd_km") AS arwynebedd_cyfartalog FROM "dosbarth"
SELECT SUM(poblogaeth) FROM dosbarth WHERE arwynebedd_km IN ( SELECT arwynebedd_km FROM dosbarth ORDER BY arwynebedd_km DESC LIMIT 3 )
SELECT d.id_dosbarth, d.enw, d.gwefan_llywodraeth FROM dosbarth d ORDER BY d.poblogaeth DESC
SELECT "enw" FROM "dosbarth" WHERE "gwefan_llywodraeth" LIKE '%gov%'
SELECT id_dosbarth, enw FROM dosbarth WHERE poblogaeth > 4000 OR arwynebedd_km > 3000
SELECT llefarydd.enw, llefarydd.teitl_araith FROM llefarydd
SELECT AVG(pwyntiau) AS cyfartalog_pwyntiau, AVG(oedran) AS cyfartalog_oedran FROM llefarydd WHERE safle = 1
SELECT llefarydd.enw, llefarydd.pwyntiau FROM llefarydd WHERE llefarydd.oedran < 40
SELECT l.enw FROM llefarydd l ORDER BY l.oedran ASC LIMIT 1
SELECT l.enw FROM llefarydd l WHERE l.pwyntiau < (SELECT AVG(pwyntiau) FROM llefarydd)
SELECT "enw" FROM "dosbarth" WHERE "id_dosbarth" IN ( SELECT "id_dosbarth" FROM "dosbarth_llefarydd" GROUP BY "id_dosbarth" ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT DISTINCT l.enw FROM llefarydd l JOIN dosbarth_llefarydd dl ON l.id_llefarydd = dl.id_llefarydd WHERE dl.blwyddyn_dechrau < '2004'
SELECT dosbarth.enw AS enw_dosbarth, COUNT(llefarydd.id_llefarydd) AS nifer_llefarwyr FROM dosbarth LEFT JOIN dosbarth_llefarydd ON dosbarth.id_dosbarth = dosbarth_llefarydd.id_dosbarth LEFT JOIN llefarydd ON dosbarth_llefarydd.id_llefarydd = llefarydd.id_llefarydd GROUP BY dosbarth.enw
SELECT DISTINCT d.enw FROM dosbarth d JOIN dosbarth_llefarydd dl ON d.id_dosbarth = dl.id_dosbarth JOIN lefarydd l ON dl.id_llefarydd = l.id_llefarydd WHERE l.safle IN (1, 2)
SELECT d.enw FROM dosbarth d WHERE EXISTS ( SELECT 1 FROM dosbarth_llefarydd dl WHERE dl.id_dosbarth = d.id_dosbarth GROUP BY dl.id_dosbarth HAVING COUNT(*) > 1 )
SELECT COUNT("id_dosbarth") FROM "dosbarth" WHERE "id_dosbarth" NOT IN ( SELECT DISTINCT "id_dosbarth" FROM "dosbarth_llefarydd" )
SELECT l.enw FROM llefarydd l WHERE NOT EXISTS ( SELECT 1 FROM dosbarth_llefarydd dl WHERE dl.id_llefarydd = l.id_llefarydd )
SELECT SUM(poblogaeth) AS cyfanswm_poblogaeth, AVG(poblogaeth) AS poblogaeth_gyfartalog FROM dosbarth WHERE id_dosbarth IN ( SELECT DISTINCT id_dosbarth FROM dosbarth_llefarydd )
SELECT teitl FROM cerfluniau ORDER BY blwyddyn DESC LIMIT 1
SELECT teitl FROM cerfluniau ORDER BY blwyddyn DESC LIMIT 1
SELECT paentiadau.teitl, paentiadau.lleoliad FROM paentiadau ORDER BY paentiadau.blwyddyn ASC LIMIT 1
SELECT paentiadau.teitl, paentiadau.lleoliad FROM paentiadau ORDER BY paentiadau.blwyddyn ASC LIMIT 1
SELECT a.enw_cyntaf FROM cerfluniau c JOIN artistiaid a ON c.id_cerflunydd = a.id_artist WHERE c.lleoliad = 'Oriel 226'
SELECT a.enw_cyntaf FROM cerfluniau c JOIN artistiaid a ON c.id_cerflunydd = a.id_artist WHERE c.lleoliad = 'Oriel 226'
SELECT paentiadau.teitl, paentiadau.lleoliad FROM paentiadau
SELECT paentiadau.teitl, paentiadau.lleoliad FROM paentiadau
SELECT cerfluniau.teitl, cerfluniau.lleoliad FROM cerfluniau
SELECT c.teitl, c.lleoliad FROM cerfluniau c JOIN artistiaid a ON c.id_cerflunydd = a.id_artist
SELECT cyfrwng, cyfrwng_ar FROM paentiadau WHERE id_paentiad = 80
SELECT cyfrwng FROM paentiadau WHERE id_paentiad = 80
SELECT DISTINCT "cyfenw", "enw_cyntaf" FROM "artistiaid" WHERE "blwyddyn_geni" > 1850
SELECT "enw_cyntaf" || ' ' || "cyfenw" AS "enw_llawn" FROM "artistiaid" WHERE "blwyddyn_geni" > 1850
SELECT a.enw_cyntaf, a.blwyddyn_geni FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.lleoliad != 'Oriel 226'
SELECT a.enw_cyntaf, c.teitl, c.blwyddyn FROM cerfluniau c JOIN artistiaid a ON c.id_cerflunydd = a.id_artist WHERE c.lleoliad != 'Oriel 226'
SELECT DISTINCT a.cyfenw, a.enw_cyntaf FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.blwyddyn < 1900
SELECT DISTINCT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.blwyddyn < 1900
SELECT DISTINCT "blwyddyn_geni" FROM "artistiaid" WHERE "id_artist" IN ( SELECT DISTINCT "id_cerflunydd" FROM "cerfluniau" WHERE "blwyddyn" > 1920 )
SELECT DISTINCT artistiaid.cyfenw, artistiaid.enw_cyntaf, artistiaid.blwyddyn_geni FROM artistiaid JOIN cerfluniau ON artistiaid.id_artist = cerfluniau.id_cerflunydd WHERE cerfluniau.blwyddyn > 1920
SELECT cyfenw, enw_cyntaf FROM artistiaid ORDER BY (blwyddyn_marwolaeth - blwyddyn_geni) DESC LIMIT 1
SELECT "enw_cyntaf" || ' ' || "cyfenw" AS enw_llawen FROM artistiaid WHERE "blwyddyn_geni" IS NOT NULL AND ("blwyddyn_marwolaeth" IS NULL OR "blwyddyn_marwolaeth" > "blwyddyn_geni") ORDER BY ("blwyddyn_marwolaeth" - "blwyddyn_geni") DESC LIMIT 1
SELECT MIN(blwyddyn_geni) - MAX(blwyddyn_marwolaeth) AS oedran_byrraf FROM artistiaid WHERE blwyddyn_marwolaeth IS NOT NULL
SELECT MIN(blwyddyn_marwolaeth - blwyddyn_geni) AS oedran_byrraf FROM artistiaid WHERE blwyddyn_marwolaeth IS NOT NULL
SELECT artistiaid.enw_cyntaf, (blwyddyn_marwolaeth - blwyddyn_geni) AS oedran FROM artistiaid ORDER BY blwyddyn_marwolaeth - blwyddyn_geni DESC LIMIT 1
SELECT artistiaid.enw_cyntaf, (blwyddyn_marwolaeth - blwyddyn_geni) AS oedran FROM artistiaid ORDER BY blwyddyn_marwolaeth - blwyddyn_geni DESC LIMIT 1
SELECT COUNT(*) AS cyfanswm_paentiadau FROM paentiadau WHERE lleoliad = 'Oriel 240'
SELECT COUNT(*) AS cyfanswm_paentiadau FROM paentiadau WHERE lleoliad = 'Oriel 240'
SELECT artistiaid.cyfenw, COUNT(paentiadau.id_paentiad) AS nifer_baentiadau FROM artistiaid LEFT JOIN paentiadau ON artistiaid.id_artist = paentiadau.id_peintiwr WHERE artistiaid.blwyddyn_marwolaeth IS NULL OR artistiaid.blwyddyn_marwolaeth = 9999 GROUP BY artistiaid.cyfenw ORDER BY COUNT(paentiadau.id_paentiad) DESC LIMIT 1
SELECT artistiaid.id_artist, enw_cyntaf, blwyddyn_geni, blwyddyn_marwolaeth, (blwyddyn_marwolaeth - blwyddyn_geni) AS bywyd_hiraf, COUNT(paentiadau.id_paentiad) AS nifer_paentiadau FROM artistiaid LEFT JOIN paentiadau ON artistiaid.id_artist = paentiadau.id_peintiwr GROUP BY artistiaid.id_artist HAVING COUNT(paentiadau.id_paentiad) > 0 ORDER BY bywyd_hiraf DESC LIMIT 1
SELECT "enw_cyntaf", "blwyddyn" FROM "artistiaid" JOIN "paentiadau" ON "artistiaid"."id_artist" = "paentiadau"."id_peintiwr" WHERE "enw_cyntaf" = 'Mary'
SELECT paentiadau.teitl, paentiadau.blwyddyn FROM paentiadau JOIN artistiaid ON paentiadau.id_peintiwr = artistiaid.id_artist WHERE artistiaid.enw_cyntaf = 'Mary'
SELECT p.lled_mm FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.blwyddyn_geni < 1850
SELECT AVG(uchder_mm * lled_mm) AS llydandd FROM paentiadau JOIN artistiaid ON paentiadau.id_peintiwr = artistiaid.id_artist WHERE artistiaid.blwyddyn_geni < 1850
SELECT paentiadau.lleoliad, paentiadau.cyfrwng FROM paentiadau JOIN artistiaid ON paentiadau.id_peintiwr = artistiaid.id_artist WHERE artistiaid.enw_cyntaf = 'Pablo'
SELECT lleoliad, cyfrwng FROM paentiadau JOIN artistiaid ON paentiadau.id_peintiwr = artistiaid.id_artist WHERE artistiaid.enw_cyntaf = 'Pablo'
SELECT DISTINCT a.cyfenw, a.enw_cyntaf FROM artistiaid a WHERE EXISTS ( SELECT 1 FROM paentiadau p WHERE p.id_peintiwr = a.id_artist ) AND EXISTS ( SELECT 1 FROM cerfluniau c WHERE c.id_cerflunydd = a.id_artist )
SELECT DISTINCT a.enw_cyntaf FROM artistiaid a WHERE EXISTS ( SELECT 1 FROM paentiadau p WHERE p.id_peintiwr = a.id_artist ) AND EXISTS ( SELECT 1 FROM cerfluniau c WHERE c.id_cerflunydd = a.id_artist )
SELECT DISTINCT a.enw_cyntaf, a.cyfenw FROM artistiaid a WHERE EXISTS ( SELECT 1 FROM paentiadau p1 WHERE p1.id_peintiwr = a.id_artist AND p1.cyfrwng = 'olew' ) AND EXISTS ( SELECT 1 FROM paentiadau p2 WHERE p2.id_peintiwr = a.id_artist AND p2.cyfrwng = 'lithograffig' )
SELECT DISTINCT a.cyfenw, a.enw_cyntaf FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' AND p.cyfrwng_ar = 'lithograffig'
SELECT "blwyddyn_geni" FROM "artistiaid" WHERE "id_artist" IN ( SELECT "id_peintiwr" FROM "paentiadau" WHERE "blwyddyn" = 1884 AND "lleoliad" = 'cynfas' )
SELECT DISTINCT a.blwyddyn_geni FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.blwyddyn = 1884
SELECT DISTINCT a.enw_cyntaf FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' AND p.lleoliad = 'Oriel 241'
SELECT DISTINCT a.enw_cyntaf FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' AND p.lleoliad = 'Oriel 241'
SELECT cyfrwng AS 'cyfrwng', COUNT(CASE WHEN teitl IN (SELECT teitl FROM paentiadau) THEN 1 END) AS 'niferoedd_paentiadau', COUNT(CASE WHEN teitl IN (SELECT teitl FROM cerfluniau) THEN 1 END) AS 'niferoedd_cerfluniau' FROM (SELECT DISTINCT cyfrwng FROM paentiadau UNION SELECT DISTINCT cyfrwng FROM cerfluniau) AS cyfrwngau
SELECT cyfrwng, COUNT(*) AS nifer_weithiau FROM ( SELECT cyfrwng FROM paentiadau UNION ALL SELECT cyfrwng FROM cerfluniau ) AS cyfartal GROUP BY cyfrwng
SELECT cyfrwng, AVG(uchder_mm) AS uchder_gyfartalog FROM paentiadau GROUP BY cyfrwng
SELECT cyfrwng, AVG(uchder_mm) AS uchder_cyfartalog FROM paentiadau GROUP BY cyfrwng
SELECT lleoliad, COUNT(*) AS niferoedd_paentiadau FROM paentiadau WHERE blwyddyn < 1900 GROUP BY lleoliad
SELECT COUNT(DISTINCT lleoliad) AS nifer_leoliadau FROM paentiadau WHERE blwyddyn < 1900
SELECT teitl FROM paentiadau WHERE blwyddyn > 1910 AND cyfrwng = 'olew'
SELECT paentiadau.teitl FROM paentiadau WHERE cyfrwng = 'olew' AND blwyddyn > 1910
SELECT DISTINCT a.id_artist FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' AND p.lleoliad = 'Oriel 240'
SELECT DISTINCT a.id_artist FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' AND p.lleoliad = 'Oriel 240'
SELECT DISTINCT p."teitl" FROM "paentiadau" p WHERE p."uchder_mm" > ( SELECT MAX("uchder_mm") FROM "paentiadau" WHERE "lleoliad" = 'cynfas' )
SELECT DISTINCT p."teitl" FROM "paentiadau" p WHERE p."uchder_mm" > ( SELECT MAX("uchder_mm") FROM "paentiadau" WHERE "lleoliad" = 'cynfas' )
SELECT DISTINCT p.id_paentiad FROM paentiadau p WHERE p.lleoliad = 'Oriel 240' AND p.blwyddyn < ( SELECT MIN(blwyddyn) FROM paentiadau WHERE lleoliad = 'Oriel 240' )
SELECT DISTINCT p.id_paentiad FROM paentiadau p WHERE p.lleoliad = 'Oriel 240' AND p.blwyddyn < (SELECT MIN(blwyddyn) FROM paentiadau WHERE lleoliad = 'Oriel 240')
SELECT id_paentiad FROM paentiadau ORDER BY blwyddyn ASC LIMIT 1
SELECT id_paentiad, teitl, blwyddyn FROM paentiadau ORDER BY blwyddyn ASC LIMIT 1
SELECT DISTINCT a.enw_cyntaf, a.cyfenw FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.teitl LIKE '%benyw%' LIMIT 1
SELECT a.enw_cyntaf FROM artistiaid a JOIN cerfluniau c ON a.id_artist = c.id_cerflunydd WHERE c.teitl LIKE '%benyw%'
SELECT DISTINCT teitl FROM paentiadau ORDER BY teitl COLLATE NOCASE
SELECT DISTINCT paentiadau.teitl FROM paentiadau ORDER BY paentiadau.teitl COLLATE NOCASE
SELECT DISTINCT paentiadau.teitl FROM paentiadau ORDER BY paentiadau.lled_mm DESC
SELECT teitl FROM paentiadau ORDER BY LENGTH(teitl) ASC
SELECT p.teitl AS paentiad, c.teitl AS cerflun FROM paentiadau p WHERE p.blwyddyn BETWEEN 1900 AND 1950 UNION SELECT NULL AS paentiad, c.teitl AS cerflun FROM cerfluniau c WHERE c.blwyddyn BETWEEN 1900 AND 1950 ORDER BY paentiad, cerflun
SELECT paentiadau.teitl AS enw_paentiad, cerfluniau.teitl AS enw_cerflun FROM paentiadau JOIN artistiaid ON paentiadau.id_peintiwr = artistiaid.id_artist LEFT JOIN cerfluniau ON cerfluniau.id_cerflunydd = artistiaid.id_artist WHERE (paentiadau.blwyddyn BETWEEN 1900 AND 1950 OR cerfluniau.blwyddyn BETWEEN 1900 AND 1950) AND (paentiadau.id_peintiwr = cerfluniau.id_cerflunydd OR paentiadau.id_peintiwr IS NULL OR cerfluniau.id_cerflunydd IS NULL)
SELECT teitl FROM paentiadau WHERE id_peintiwr = 222 UNION SELECT teitl FROM cerfluniau WHERE id_cerflunydd = 222
SELECT teitl FROM paentiadau WHERE id_peintiwr = 222 UNION SELECT teitl FROM cerfluniau WHERE id_cerflunydd = 222
SELECT "artistiaid"."id_artist" FROM "artistiaid" JOIN "paentiadau" ON "artistiaid"."id_artist" = "paentiadau"."id_peintiwr" WHERE "paentiadau"."blwyddyn" < 1900 GROUP BY "artistiaid"."id_artist" ORDER BY COUNT(*) DESC LIMIT 1
SELECT "artistiaid"."id_artist" FROM "artistiaid" JOIN "paentiadau" ON "artistiaid"."id_artist" = "paentiadau"."id_peintiwr" WHERE "paentiadau"."blwyddyn" < 1900 GROUP BY "artistiaid"."id_artist" ORDER BY COUNT(*) DESC LIMIT 1
SELECT "enw_cyntaf" FROM artistiaid WHERE "id_artist" IN ( SELECT "id_cerflunydd" FROM cerfluniau GROUP BY "id_cerflunydd" ORDER BY COUNT(*) DESC LIMIT 1 ) LIMIT 1
SELECT MIN(enw_cyntaf) AS enw_cyntaf FROM artistiaid WHERE id_artist IN ( SELECT id_cerflunydd FROM cerfluniau GROUP BY id_cerflunydd ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT paentiadau.teitl FROM paentiadau WHERE lled_mm < 600 OR uchder_mm > 800
SELECT teitl FROM paentiadau WHERE lled_mm < 600 OR uchder_mm > 800
SELECT lleoliad FROM paentiadau WHERE blwyddyn < 1885 OR blwyddyn > 1930 GROUP BY lleoliad
SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn < 1885 OR blwyddyn > 1930 UNION SELECT DISTINCT lleoliad FROM cerfluniau WHERE blwyddyn < 1885 OR blwyddyn > 1930
SELECT "id_paentiad" FROM "paentiadau" WHERE "uchder_mm" > 500 AND "uchder_mm" < 2000
SELECT "id_paentiad" FROM "paentiadau" WHERE "uchder_mm" < 500 AND "lled_mm" < 2000
SELECT lleoliad FROM paentiadau WHERE cyfrwng IN ('panel', 'cynfas')
SELECT lleoliad FROM paentiadau WHERE cyfrwng IN ('panel', 'cynfas')
SELECT lleoliad FROM paentiadau WHERE blwyddyn < 1885 OR blwyddyn > 1930
SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn < 1885 AND EXISTS ( SELECT 1 FROM paentiadau p2 WHERE p2.lleoliad = paentiadau.lleoliad AND p2.blwyddyn > 1930 ) UNION SELECT DISTINCT lleoliad FROM cerfluniau WHERE blwyddyn < 1885 AND EXISTS ( SELECT 1 FROM cerfluniau c2 WHERE c2.lleoliad = cerfluniau.lleoliad AND c2.blwyddyn > 1930 )
SELECT AVG(paentiadau.uchder_mm), AVG(paentiadau.lled_mm) FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = 'Oriel 241'
SELECT AVG(paentiadau.uchder_mm), AVG(paentiadau.lled_mm) FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = 'Oriel 241'
SELECT MAX(paentiadau.uchder_mm) AS uchder_mwyaf, paentiadau.id_paentiad FROM paentiadau WHERE paentiadau.blwyddyn < 1900
SELECT paentiadau.uchder_mm, paentiadau.id_paentiad FROM paentiadau WHERE blwyddyn < 1900 ORDER BY uchder_mm DESC LIMIT 1
SELECT blwyddyn, MAX(uchder_mm) AS uchder_mwyaf, MAX(lled_mm) AS lled_mwyaf FROM paentiadau GROUP BY blwyddyn
SELECT blwyddyn, MAX(uchder_mm) AS uchder_mwyaf_mm, MAX(lled_mm) AS lled_mwyaf_mm FROM paentiadau GROUP BY blwyddyn
SELECT a.enw_cyntaf, AVG(p.uchder_mm) AS uchder_gyfartalog_mm, AVG(p.lled_mm) AS lled_gyfartalog_mm FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.enw_cyntaf ORDER BY a.enw_cyntaf
SELECT a.enw_cyntaf, AVG(p.uchder_mm) AS uchder_gyfartalog_mm, AVG(p.lled_mm) AS lled_gyfartalog_mm FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.enw_cyntaf ORDER BY a.enw_cyntaf
SELECT a.enw_cyntaf, COUNT(p.id_paentiad) AS nifer_gweithiau FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.enw_cyntaf HAVING COUNT(p.id_paentiad) >= 2 ORDER BY a.enw_cyntaf
SELECT a.enw_cyntaf, COUNT(p.id_paentiad) AS nifer_weithiau FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr GROUP BY a.enw_cyntaf HAVING COUNT(p.id_paentiad) >= 2 ORDER BY a.enw_cyntaf
SELECT a."blwyddyn_marwolaeth" FROM "artistiaid" a WHERE a."id_artist" IN ( SELECT "id_peintiwr" FROM "paentiadau" GROUP BY "id_peintiwr" HAVING COUNT(*) >= 3 )
SELECT a.id_artist, a.enw_cyntaf, a.blwyddyn_geni, a.blwyddyn_marwolaeth FROM artistiaid a WHERE a.id_artist IN ( SELECT DISTINCT id_peintiwr FROM paentiadau GROUP BY id_peintiwr HAVING COUNT(*) < 4 ) AND a.blwyddyn_marwolaeth IS NOT NULL
SELECT artistiaid.blwyddyn_marwolaeth FROM artistiaid WHERE artistiaid.id_artist IN ( SELECT artistiaid.id_artist FROM cerfluniau GROUP BY artistiaid.id_artist ORDER BY COUNT(cerfluniau.id_cerflun) ASC LIMIT 1 )
SELECT artistiaid.cyfenw, artistiaid.blwyddyn_marwolaeth FROM artistiaid WHERE artistiaid.id_artist IN ( SELECT artistiaid.id_artist FROM cerfluniau JOIN artistiaid ON cerfluniau.id_cerflunydd = artistiaid.id_artist GROUP BY artistiaid.id_artist ORDER BY COUNT(cerfluniau.id_cerflun) ASC LIMIT 1 )
SELECT id_paentiad, uchder_mm FROM paentiadau WHERE lleoliad = 'Oriel 240' AND lled_mm = (SELECT MAX(ledd_mm) FROM paentiadau WHERE lleoliad = 'Oriel 240')
SELECT paentiadau.id_paentiad, paentiadau.uchder_mm FROM paentiadau WHERE lleoliad = 'Oriel 240' AND uchder_mm = (SELECT MIN(uchder_mm) FROM paentiadau WHERE lleoliad = 'Oriel 240')
SELECT p1.id_paentiad FROM paentiadau p1 WHERE p1.lleoliad = 'Oriel 240' AND NOT EXISTS ( SELECT 1 FROM paentiadau p2 WHERE p2.lleoliad = 'Oriel 240' AND p2.blwyddyn < p1.blwyddyn )
SELECT p.id_paentiad FROM paentiadau p WHERE p.lleoliad = 'Oriel 240' AND p.blwyddyn < (SELECT MIN(blwyddyn) FROM paentiadau WHERE lleoliad = 'Oriel 240')
SELECT id_paentiad FROM paentiadau WHERE uchder_mm > (SELECT MAX(uchder_mm) FROM paentiadau WHERE blwyddyn > 1900)
SELECT id_paentiad FROM paentiadau WHERE uchder_mm * lled_mm < ALL ( SELECT uchder_mm * lled_mm FROM paentiadau WHERE blwyddyn > 1900 )
SELECT a.id_artist, a.cyfenw, a.enw_cyntaf, COUNT(p.id_paentiad) AS nifer_weithiau FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' GROUP BY a.id_artist, a.cyfenw, a.enw_cyntaf ORDER BY nifer_weithiau DESC LIMIT 3
SELECT a.id_artist, a.cyfenw, a.enw_cyntaf, COUNT(p.id_paentiad) AS nifer_baentiadau FROM artistiaid a JOIN paentiadau p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' GROUP BY a.id_artist, a.cyfenw, a.enw_cyntaf ORDER BY nifer_baentiadau DESC LIMIT 1
SELECT paentiadau.id_paentiad, paentiadau.lleoliad, paentiadau.teitl FROM paentiadau WHERE cyfrwng = 'olew' ORDER BY paentiadau.blwyddyn
SELECT id_paentiad, lleoliad, teitl FROM paentiadau WHERE cyfrwng = 'olew' ORDER BY blwyddyn
SELECT paentiadau.blwyddyn, paentiadau.lleoliad, paentiadau.teitl FROM paentiadau WHERE paentiadau.uchder_mm > 1000 ORDER BY paentiadau.teitl
SELECT paentiadau.blwyddyn, paentiadau.lleoliad, artistiaid.enw_cyntaf FROM paentiadau JOIN artistiaid ON paentiadau.id_peintiwr = artistiaid.id_artist WHERE paentiadau.uchder_mm * paentiadau.lled_mm > 1000 ORDER BY paentiadau.blwyddyn
SELECT a.enw_cyntaf, a.cyfenw FROM artistiaid a WHERE a.id_artist IN ( SELECT DISTINCT id_peintiwr FROM paentiadau ) AND a.id_artist NOT IN ( SELECT DISTINCT id_cerflunydd FROM cerfluniau )
SELECT DISTINCT a.cyfenw, a.enw_cyntaf FROM artistiaid a WHERE a.id_artist NOT IN ( SELECT DISTINCT id_cerflunydd FROM cerfluniau ) AND EXISTS ( SELECT 1 FROM paentiadau p WHERE p.id_peintiwr = a.id_artist )
SELECT lleoliad FROM paentiadau WHERE blwyddyn < 1885 AND cyfrwng != 'cynfas'
SELECT p.id_paentiad, p.teitl, p.blwyddyn, p.uchder_mm, p.lled_mm, p.cyfrwng, p.cyfrwng_ar, p.lleoliad FROM paentiadau p WHERE p.blwyddyn < 1885 AND p.lleoliad != 'cynfas'
SELECT COUNT(*) AS cyfwerth_rasys FROM "ras"
SELECT COUNT(*) AS cyfradd_rasys FROM ras
SELECT "gyrrwr_buddugol", "tim_buddugol" FROM "ras" ORDER BY "tim_buddugol" ASC
SELECT g.enw_gyrrwr, r.gyrrwr_buddugol, r.tim_buddugol FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr ORDER BY r.tim_buddugol COLLATE NOCASE
SELECT g.enw_gyrrwr FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.safle_blaen != 'Junior Strous' AND r.gyrrwr_buddugol = g.enw_gyrrwr
SELECT r.gyrrwr_buddugol FROM ras r WHERE r.safle_blaen != 'Junior Strous'
SELECT "gwneuthurwr", "oedran" FROM "gyrrwr" ORDER BY "oedran" DESC
SELECT DISTINCT "gwneuthurwr", "oedran" FROM "gyrrwr" ORDER BY "oedran" ASC
SELECT DISTINCT "cystadleuydd" FROM "gyrrwr" WHERE "oedran" >= 20
SELECT DISTINCT "cystadleuydd" FROM "gyrrwr" WHERE "oedran" >= 20
SELECT MIN("oedran") AS oedran_lleiaf, MAX("oedran") AS oedran_mwyaf FROM "gyrrwr"
SELECT MIN(oedran) AS oedran_lleiaf, MAX(oedran) AS oedran_mwyaf FROM gyrrwr
SELECT COUNT(DISTINCT "peiriant") AS nifer_peiriannau FROM "gyrrwr" WHERE "oedran" > 30 OR "oedran" < 20
SELECT COUNT(DISTINCT "peiriant") AS nifer_peiriannau FROM "gyrrwr" WHERE "oedran" > 30 OR "oedran" < 20
SELECT "enw_gyrrwr" FROM "gyrrwr" ORDER BY "enw_gyrrwr" COLLATE NOCASE ASC
SELECT "enw_gyrrwr" FROM "gyrrwr" ORDER BY "enw_gyrrwr" ASC
SELECT g.enw_gyrrwr, r.enw_ras FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr
SELECT g.enw_gyrrwr, r.enw_ras FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr
SELECT gyrrwr.enw_gyrrwr, COUNT(ras.ffordd) AS nifer_rasys FROM gyrrwr LEFT JOIN ras ON gyrrwr.id_gyrrwr = ras.id_gyrrwr GROUP BY gyrrwr.id_gyrrwr, gyrrwr.enw_gyrrwr HAVING COUNT(ras.ffordd) > 0 ORDER BY gyrrwr.enw_gyrrwr
SELECT COUNT(DISTINCT r.ffordd) AS nifer_rasys FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr
SELECT gyrrwr.oedran FROM gyrrwr JOIN ras ON gyrrwr.id_gyrrwr = ras.id_gyrrwr GROUP BY gyrrwr.id_gyrrwr ORDER BY COUNT(ras.ffordd) DESC LIMIT 1
SELECT gyrrwr.oedran FROM gyrrwr JOIN ras ON gyrrwr.id_gyrrwr = ras.id_gyrrwr GROUP BY gyrrwr.id_gyrrwr ORDER BY COUNT(ras.ffordd) DESC LIMIT 1
SELECT gyrrwr.enw_gyrrwr, gyrrwr.oedran FROM gyrrwr WHERE gyrrwr.id_gyrrwr IN ( SELECT DISTINCT ras.id_gyrrwr FROM ras GROUP BY ras.id_gyrrwr HAVING COUNT(*) >= 2 )
SELECT gyrrwr.enw_gyrrwr, gyrrwr.oedran FROM gyrrwr WHERE id_gyrrwr IN ( SELECT id_gyrrwr FROM ras GROUP BY id_gyrrwr HAVING COUNT(*) >= 2 )
SELECT DISTINCT r.enw_ras FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr WHERE g.oedran >= 26
SELECT DISTINCT r.enw_ras FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr WHERE g.oedran >= 26
SELECT "enw_gyrrwr" FROM "gyrrwr" WHERE "gwneuthurwr" != 'Bugatti'
SELECT "enw_gyrrwr" FROM "gyrrwr" WHERE "gwneuthurwr" != 'Bugatti'
SELECT "gwneuthurwr", COUNT(*) AS "nifer_gyrwyr" FROM "gyrrwr" GROUP BY "gwneuthurwr" ORDER BY "gwneuthurwr"
SELECT "gwneuthurwr", COUNT(DISTINCT "id_gyrrwr") AS "nifer_gyrrwr" FROM "gyrrwr" GROUP BY "gwneuthurwr" ORDER BY "nifer_gyrrwr" DESC
SELECT "peiriant", COUNT(*) AS cyfradd FROM "gyrrwr" GROUP BY "peiriant" ORDER BY cyfradd DESC LIMIT 1
SELECT "peiriant", COUNT(*) AS cyfrifiad FROM "gyrrwr" GROUP BY "peiriant" ORDER BY cyfrifiad DESC LIMIT 1
SELECT DISTINCT g.peiriant FROM gyrrwr g JOIN ras r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.peiriant HAVING COUNT(DISTINCT r.id_gyrrwr) >= 2
SELECT DISTINCT g.peiriant FROM gyrrwr g WHERE g.id_gyrrwr IN ( SELECT r.id_gyrrwr FROM ras r GROUP BY r.id_gyrrwr HAVING COUNT(r.id_gyrrwr) >= 2 )
SELECT gyrrwr.enw_gyrrwr FROM gyrrwr WHERE id_gyrrwr NOT IN ( SELECT DISTINCT id_gyrrwr FROM ras )
SELECT DISTINCT gyrrwr.enw_gyrrwr FROM gyrrwr JOIN ras ON gyrrwr.id_gyrrwr = ras.id_gyrrwr
SELECT DISTINCT gwneuthurwr FROM gyrrwr WHERE oedran < 20 OR oedran > 30
SELECT DISTINCT g."gwneuthurwr" FROM "gyrrwr" g JOIN "ras" r ON g."id_gyrrwr" = r."id_gyrrwr" WHERE g."oedran" > 20 AND g."oedran" < 30
SELECT r.ffordd, r.enw_ras, r.safle_blaen, r.lap_gyflymaf, r.gyrrwr_buddugol, r.tim_buddugol, r.adroddiad FROM ras r GROUP BY r.ffordd, r.enw_ras, r.safle_blaen, r.lap_gyflymaf, r.gyrrwr_buddugol, r.tim_buddugol, r.adroddiad HAVING COUNT(r.ffordd) > 1
SELECT g.enw_gyrrwr FROM gyrrwr g WHERE g.id_gyrrwr IN ( SELECT id_gyrrwr FROM ras GROUP BY id_gyrrwr HAVING COUNT(*) > 1 )
SELECT g.enw_gyrrwr FROM gyrrwr g WHERE g.id_gyrrwr IN ( SELECT r.id_gyrrwr FROM ras r WHERE r.safle_blaen = 'James Hinchcliffe' UNION SELECT r.id_gyrrwr FROM ras r WHERE r.safle_blaen = 'Carl Skerlong' ) ORDER BY g.enw_gyrrwr
SELECT g.enw_gyrrwr FROM gyrrwr g WHERE g.id_gyrrwr IN ( SELECT r.id_gyrrwr FROM ras r WHERE r.safle_blaen = 'James Hinchcliffe' OR r.safle_blaen = 'Carl Skerlong' )
SELECT gyrrwr.enw_gyrrwr FROM gyrrwr JOIN ras ON gyrrwr.id_gyrrwr = ras.id_gyrrwr WHERE ras.safle_blaen = 'James Hinchcliffe'
SELECT "enw_gyrrwr" FROM "gyrrwr" WHERE "id_gyrrwr" NOT IN ( SELECT "id_gyrrwr" FROM "ras" WHERE "safle_blaen" = 'James Hinchcliffe' )
SELECT COUNT(*) FROM ieithoedd
SELECT COUNT(*) AS cyfradd_ieithoedd FROM ieithoedd
SELECT enw FROM ieithoedd ORDER BY enw ASC
SELECT ieithoedd.enw FROM ieithoedd ORDER BY ieithoedd.enw COLLATE NOCASE
SELECT "enw" FROM "ieithoedd" WHERE "enw" LIKE '%eg%'
SELECT "enw" FROM "ieithoedd" WHERE "enw" LIKE '%eg'
SELECT gwledydd.enw FROM gwledydd ORDER BY gwledydd.sgor_gyffredinol ASC
SELECT gwledydd.enw FROM gwledydd ORDER BY gwledydd.sgor_gyffredinol DESC
SELECT AVG("sgor_cyfiawnder") AS cyfartalog_sgor_cyfiawnder FROM "gwledydd"
SELECT AVG("sgor_cyfiawnder") AS cyfartalog_sgor_cyfiawnder FROM "gwledydd"
SELECT MIN(gwledydd.sgor_iechyd) AS sgor_iechyd_lleiaf, MAX(gwledydd.sgor_iechyd) AS sgor_iechyd_mwyaf FROM gwledydd WHERE gwledydd.enw != 'Norwy'
SELECT MIN("sgor_iechyd") AS sgor_iechyd_lleiaf, MAX("sgor_iechyd") AS sgor_iechyd_mwyaf FROM "gwledydd" WHERE "enw" != 'Norwy'
SELECT COUNT(DISTINCT id_iaith) FROM ieithoedd_swyddogol
SELECT COUNT(DISTINCT id_iaith) AS nifer_ieithoedd_swyddogol FROM ieithoedd_swyddogol
SELECT gwledydd.enw FROM gwledydd ORDER BY gwledydd.sgor_addysg ASC
SELECT gwledydd.enw FROM gwledydd ORDER BY gwledydd.sgor_addysg ASC
SELECT gwledydd.enw FROM gwledydd ORDER BY gwledydd.sgor_gwleidyddiaeth DESC LIMIT 1
SELECT gwledydd.enw FROM gwledydd ORDER BY gwledydd.sgor_gwleidyddiaeth DESC LIMIT 1
SELECT gwledydd.enw AS enw_gwlad, ieithoedd.enw AS enw_iaith FROM gwledydd JOIN ieithoedd_swyddogol ON gwledydd.id = ieithoedd_swyddogol.id_gwlad JOIN ieithoedd ON ieithoedd_swyddogol.id_iaith = ieithoedd.id
SELECT gwledydd.enw AS enw_gwlad, ieithoedd.enw AS enw_iaith FROM gwledydd JOIN ieithoedd_swyddogol ON gwledydd.id = ieithoedd_swyddogol.id_gwlad JOIN ieithoedd ON ieithoedd_swyddogol.id_iaith = ieithoedd.id
SELECT ieithoedd.enw, COUNT(gwledydd.id) AS nifer_gwledydd FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith JOIN gwledydd ON ieithoedd_swyddogol.id_gwlad = gwledydd.id GROUP BY ieithoedd.enw ORDER BY nifer_gwledydd DESC
SELECT ie.enw AS enw_iaith, COUNT(gw.id) AS nifer_gwledydd FROM ieithoedd ie JOIN ieithoedd_swyddogol isw ON ie.id = isw.id_iaith JOIN gwledydd gw ON isw.id_gwlad = gw.id GROUP BY ie.id, ie.enw ORDER BY ie.enw
SELECT ieithoedd.enw FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith GROUP BY ieithoedd.id, ieithoedd.enw ORDER BY COUNT(*) DESC LIMIT 1
SELECT ieithoedd.enw FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith JOIN gwledydd ON ieithoedd_swyddogol.id_gwlad = gwledydd.id GROUP BY ieithoedd.id ORDER BY COUNT(*) DESC LIMIT 1
SELECT ieithoedd.enw FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith GROUP BY ieithoedd.id, ieithoedd.enw HAVING COUNT(DISTINCT ieithoedd_swyddogol.id_gwlad) >= 2
SELECT ieithoedd.enw FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith GROUP BY ieithoedd.id, ieithoedd.enw HAVING COUNT(DISTINCT ieithoedd_swyddogol.id_gwlad) >= 2
SELECT AVG(gwledydd.sgor_gyffredinol) FROM gwledydd JOIN ieithoedd_swyddogol ON gwledydd.id = ieithoedd_swyddogol.id_gwlad JOIN ieithoedd ON ieithoedd_swyddogol.id_iaith = ieithoedd.id WHERE ieithoedd.enw = 'Saesneg'
SELECT AVG(gwledydd.sgor_gyffredinol) FROM gwledydd JOIN ieithoedd_swyddogol ON gwledydd.id = ieithoedd_swyddogol.id_gwlad JOIN ieithoedd ON ieithoedd_swyddogol.id_iaith = ieithoedd.id WHERE ieithoedd.enw = 'Saesneg'
SELECT ie.enw FROM ieithoedd_swyddogol iss JOIN ieithoedd ie ON iss.id_iaith = ie.id GROUP BY ie.id, ie.enw ORDER BY COUNT(*) DESC LIMIT 3
SELECT ieithoedd.enw FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith GROUP BY ieithoedd.id, ieithoedd.enw ORDER BY COUNT(DISTINCT ieithoedd_swyddogol.id_gwlad) DESC LIMIT 3
SELECT ieithoedd.enw FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith JOIN gwledydd ON ieithoedd_swyddogol.id_gwlad = gwledydd.id GROUP BY ieithoedd.id, ieithoedd.enw HAVING ieithoedd.id IN ( SELECT id_iaith FROM ieithoedd_swyddogol GROUP BY id_iaith ORDER BY AVG(gwledydd.sgor_gyffredinol) DESC ) ORDER BY AVG(gwledydd.sgor_gyffredinol) DESC
SELECT ieithoedd.enw FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith JOIN gwledydd ON ieithoedd_swyddogol.id_gwlad = gwledydd.id GROUP BY ieithoedd.id, ieithoedd.enw ORDER BY AVG(gwledydd.sgor_gyffredinol) DESC
SELECT gwledydd.enw FROM gwledydd JOIN ieithoedd_swyddogol ON gwledydd.id = ieithoedd_swyddogol.id_gwlad GROUP BY gwledydd.id, gwledydd.enw ORDER BY COUNT(ieithoedd_swyddogol.id_iaith) DESC LIMIT 1
SELECT gwledydd.enw FROM gwledydd JOIN ieithoedd_swyddogol ON gwledydd.id = ieithoedd_swyddogol.id_gwlad GROUP BY gwledydd.id, gwledydd.enw ORDER BY COUNT(ieithoedd_swyddogol.id_iaith) DESC LIMIT 1
SELECT ieithoedd.enw FROM ieithoedd WHERE id NOT IN ( SELECT DISTINCT ieithoedd_swyddogol.id_iaith FROM ieithoedd_swyddogol )
SELECT ieithoedd.enw FROM ieithoedd WHERE id NOT IN ( SELECT DISTINCT id_iaith FROM ieithoedd_swyddogol )
SELECT gwledydd.enw FROM gwledydd LEFT JOIN ieithoedd_swyddogol ON gwledydd.id = ieithoedd_swyddogol.id_gwlad WHERE ieithoedd_swyddogol.id_gwlad IS NULL
SELECT g.enw FROM gwledydd g WHERE NOT EXISTS ( SELECT 1 FROM ieithoedd_swyddogol isw WHERE isw.id_gwlad = g.id )
SELECT DISTINCT ieithoedd.enw FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith JOIN gwledydd ON ieithoedd_swyddogol.id_gwlad = gwledydd.id WHERE gwledydd.sgor_gyffredinol > 95 OR gwledydd.sgor_gyffredinol < 90
SELECT DISTINCT ieithoedd.enw FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith JOIN gwledydd ON ieithoedd_swyddogol.id_gwlad = gwledydd.id WHERE gwledydd.sgor_gyffredinol > 95 OR gwledydd.sgor_gyffredinol < 90
SELECT DISTINCT gwlad, tref_dinas FROM cyfeiriadau WHERE tref_dinas IS NOT NULL
SELECT DISTINCT gwlad, tref_dinas FROM cyfeiriadau
SELECT DISTINCT s.sir_talaith_rhanbarth FROM cyfeiriadau s JOIN eiddo e ON s.id_cyfeiriad = e.id_cyfeiriad_eiddo WHERE e.id_eiddo IN ( SELECT id_eiddo FROM eiddo )
SELECT DISTINCT c.sir_talaith_rhanbarth FROM eiddo e JOIN cyfeiriadau c ON e.id_cyfeiriad_eiddo = c.id_cyfeiriad ORDER BY c.sir_talaith_rhanbarth
SELECT n.disgrifiad_nodwedd FROM nodweddion n WHERE n.enw_nodwedd = 'pen to'
SELECT disgrifiad_nodwedd FROM nodweddion WHERE enw_nodwedd = 'pen to'
SELECT nodweddion.enw_nodwedd, nodweddion.disgrifiad_nodwedd FROM nodweddion JOIN nodweddion_eiddo ON nodweddion.id_nodwedd = nodweddion_eiddo.id_nodwedd GROUP BY nodweddion.id_nodwedd ORDER BY COUNT(nodweddion_eiddo.id_eiddo) DESC LIMIT 1
SELECT nodweddion.enw_nodwedd, nodweddion.disgrifiad_nodwedd FROM nodweddion JOIN nodweddion_eiddo ON nodweddion.id_nodwedd = nodweddion_eiddo.id_nodwedd GROUP BY nodweddion.id_nodwedd ORDER BY COUNT(nodweddion_eiddo.id_eiddo) DESC LIMIT 1
SELECT MIN(nifer_ystafelloedd) AS nifer_lleiaf_ystafelloedd FROM eiddo WHERE nifer_ystafelloedd IS NOT NULL
SELECT MIN(nifer_ystafelloedd) AS nifer_isaf_ystafelloedd FROM eiddo WHERE nifer_ystafelloedd IS NOT NULL
SELECT COUNT(DISTINCT e.id_eiddo) FROM eiddo e WHERE e.mannau_parcio = '1' OR e.garej_ie_na = '1'
SELECT COUNT(*) AS nifer_eiddo FROM eiddo WHERE "mannau_parcio" = '1' OR "garej_ie_na" = '1'
SELECT DISTINCT d.cod_categori_oedran, c.disgrifiad_categori_oedran FROM defnyddwyr d JOIN categoriau_oedran_cyf c ON d.cod_categori_oedran = c.cod_categori_oedran WHERE d.enw_mewngofnodi LIKE '%Mam%' OR d.enw_cyntaf LIKE '%Mam%' OR d.enw_canol LIKE '%Mam%' OR d.cyfenw LIKE '%Mam%'
SELECT "cod_categori_oedran", "disgrifiad_categori_oedran" FROM "categoriau_oedran_cyf" WHERE "disgrifiad_categori_oedran" LIKE '%Mam%'
SELECT d.enw_cyntaf FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog GROUP BY d.id_defnyddiwr, d.enw_cyntaf ORDER BY COUNT(e.id_eiddo) DESC LIMIT 1
SELECT defnyddwyr.enw_cyntaf FROM defnyddwyr JOIN eiddo ON defnyddwyr.id_defnyddiwr = eiddo.id_defnyddiwr_perchennog GROUP BY defnyddwyr.id_defnyddiwr ORDER BY COUNT(eiddo.id_eiddo) DESC LIMIT 1
SELECT AVG(nifer_ystafelloedd) AS cyfartalog_ystafelloedd FROM eiddo WHERE garej_ie_na = 'gerddi'
SELECT AVG(COUNT(ystafelloedd.id_ystafell)) AS cyfartaledd_ystafelloedd FROM eiddo JOIN nodweddion_eiddo ON eiddo.id_eiddo = nodweddion_eiddo.id_eiddo JOIN nodweddion ON nodweddion_eiddo.id_nodwedd = nodweddion.id_nodwedd LEFT JOIN ystafelloedd ON eiddo.id_eiddo = ystafelloedd.id_eiddo WHERE nodweddion.enw_nodwedd = 'gardd'
SELECT DISTINCT tref_dinas FROM cyfeiriadau WHERE EXISTS ( SELECT 1 FROM ystafelloedd y JOIN eiddo e ON y.id_eiddo = e.id_eiddo JOIN cyfeiriadau c ON e.id_cyfeiriad_eiddo = c.id_cyfeiriad WHERE y.cod_math_ystafell = 'pwll_nofio' AND c.id_cyfeiriad = e.id_cyfeiriad_eiddo )
SELECT DISTINCT tref_dinas FROM cyfeiriadau WHERE EXISTS ( SELECT 1 FROM eiddo JOIN ystafelloedd ON eiddo.id_eiddo = ystafelloedd.id_eiddo WHERE cyfeiriadau.id_cyfeiriad = eiddo.id_cyfeiriad_eiddo AND ystafelloedd.cod_math_ystafell = 'pool' -- Assuming 'pool' is the code for swimming pools )
SELECT id_eiddo, pris_isaf FROM eiddo WHERE pris_isaf = (SELECT MIN(pris_isaf) FROM eiddo)
SELECT id_eiddo, pris_isaf FROM eiddo WHERE pris_isaf = (SELECT MIN(pris_isaf) FROM eiddo)
SELECT AVG(nifer_ystafelloedd) AS cyfartaledd_ystafelloedd FROM eiddo WHERE nifer_ystafelloedd IS NOT NULL
SELECT AVG(nifer_ystafelloedd) AS nifer_cyfartalog_ystafelloedd FROM eiddo WHERE nifer_ystafelloedd IS NOT NULL
SELECT COUNT(DISTINCT "cod_math_ystafell") AS nifer_feintiau_ystafell FROM "ystafelloedd" JOIN "mathau_ystafell_cyf" ON "ystafelloedd"."cod_math_ystafell" = "mathau_ystafell_cyf"."cod_math_ystafell"
SELECT COUNT(DISTINCT "cod_math_ystafell") AS nifer_feintiau_ystafell FROM "ystafelloedd" JOIN "mathau_ystafell_cyf" ON "ystafelloedd"."cod_math_ystafell" = "mathau_ystafell_cyf"."cod_math_ystafell"
SELECT d.id_defnyddiwr, cw.llinyn_chwilio, COUNT(cw.dilyniant_chwilio) AS nifer_chwiliadau FROM chwiliadau_defnyddiwr cw JOIN defnyddwyr d ON cw.id_defnyddiwr = d.id_defnyddiwr GROUP BY d.id_defnyddiwr, cw.llinyn_chwilio HAVING COUNT(cw.dilyniant_chwilio) >= 2 ORDER BY d.id_defnyddiwr, nifer_chwiliadau DESC
SELECT d.id_defnyddiwr, c.dilyniant_chwilio FROM chwiliadau_defnyddiwr c JOIN defnyddwyr d ON c.id_defnyddiwr = d.id_defnyddiwr GROUP BY d.id_defnyddiwr HAVING COUNT(c.dilyniant_chwilio) >= 2
SELECT dyddiad_ac_amser_chwilio FROM chwiliadau_defnyddiwr WHERE id_defnyddiwr IN ( SELECT id_defnyddiwr FROM chwiliadau_defnyddiwr ORDER BY dyddiad_ac_amser_chwilio DESC LIMIT 1 )
SELECT MAX("dyddiad_ac_amser_chwilio") AS amser_chwiliad_diweddar FROM "chwiliadau_defnyddiwr"
SELECT c."dyddiad_ac_amser_chwilio" AS amser_chwilio, c."llinyn_chwilio" AS cynnwys_chwilio, d."enw_cyntaf" || ' ' || d."enw_canol" || ' ' || d."cyfenw" AS enw_defnyddiwr FROM "chwiliadau_defnyddiwr" c JOIN "defnyddwyr" d ON c."id_defnyddiwr" = d."id_defnyddiwr" ORDER BY c."llinyn_chwilio" ASC
SELECT ll.dilyniant_chwilio AS "Llinynn chwilio", cdc.dyddiad_ac_amser_chwilio AS "Stamp amser" FROM chwiliadau_defnyddiwr ll JOIN hanes_eiddo_defnyddiwr h ON ll.id_defnyddiwr = h.id_defnyddiwr ORDER BY ll.llinyn_chwilio
SELECT DISTINCT c."cod_post_zip" FROM "eiddo" e JOIN "defnyddwyr" d ON e."id_defnyddiwr_perchennog" = d."id_defnyddiwr" JOIN "cyfeiriadau" c ON e."id_cyfeiriad_eiddo" = c."id_cyfeiriad" WHERE d."id_defnyddiwr" NOT IN ( SELECT "id_defnyddiwr_perchennog" FROM "eiddo" GROUP BY "id_defnyddiwr_perchennog" HAVING COUNT(*) > 2 )
SELECT DISTINCT cyfeiriadau.cod_post_zip FROM eiddo JOIN cyfeiriadau ON eiddo.id_cyfeiriad_eiddo = cyfeiriadau.id_cyfeiriad WHERE eiddo.id_eiddo NOT IN ( SELECT id_eiddo FROM hanes_eiddo_defnyddiwr GROUP BY id_defnyddiwr HAVING COUNT(id_eiddo) >= 2 )
SELECT d.cod_categori_oedran, d.cod_categori_defnyddiwr, d.id_defnyddiwr, d.enw_cyntaf, d.enw_canol, d.cyfenw FROM defnyddwyr d WHERE d.id_defnyddiwr IN ( SELECT id_defnyddiwr FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING COUNT(*) = 1 )
SELECT d.id_defnyddiwr, d.cod_categori_oedran, d.cod_categori_defnyddiwr FROM defnyddwyr d WHERE d.id_defnyddiwr IN ( SELECT id_defnyddiwr FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING COUNT(dilyniant_chwilio) = 1 )
SELECT d.cod_categori_oedran, co.disgrifiad_categori_oedran FROM defnyddwyr d JOIN cyfeiriadau c ON d.id_cyfeiriad_defnyddiwr = c.id_cyfeiriad JOIN categoriau_oedran_cyf co ON d.cod_categori_oedran = co.cod_categori_oedran JOIN ( SELECT id_defnyddiwr, MIN(dyddiad_ac_amser_chwilio) AS cyntaf FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr ) cd ON d.id_defnyddiwr = cd.id_defnyddiwr WHERE cd.dyddiad_ac_amser_chwilio = ( SELECT MIN(dyddiad_ac_amser_chwilio) FROM chwiliadau_defnyddiwr )
SELECT d.cod_categori_oedran FROM defnyddwyr d JOIN chwiliadau_defnyddiwr cd ON d.id_defnyddiwr = cd.id_defnyddiwr WHERE cd.dilyniant_chwilio = (SELECT MIN(dilyniant_chwilio) FROM chwiliadau_defnyddiwr)
SELECT d.enw_mewngofnodi, d.enw_cyntaf FROM defnyddwyr d JOIN categoriau_oedran_cyf c ON d.cod_categori_oedran = c.cod_categori_oedran WHERE c.disgrifiad_categori_oedran = 'Dinesydd Hŷn' ORDER BY d.enw_cyntaf
SELECT enw_mewngofnodi FROM defnyddwyr WHERE cod_categori_oedran IN ( SELECT cod_categori_oedran FROM categoriau_oedran_cyf WHERE disgrifiad_categori_oedran LIKE '%hŷn%' ) ORDER BY enw_cyntaf ASC
SELECT COUNT(*) AS cyfanswm_chwiliadau FROM chwiliadau_defnyddiwr WHERE id_defnyddiwr IN ( SELECT id_defnyddiwr FROM defnyddwyr WHERE yn_brynwr = 'Y' )
SELECT COUNT(*) AS nifer_chwiliadau_brynwyr FROM chwiliadau_defnyddiwr JOIN defnyddwyr ON chwiliadau_defnyddiwr.id_defnyddiwr = defnyddwyr.id_defnyddiwr WHERE defnyddwyr."yn_brynwr" = 'Y'
SELECT dyddiad_cofrestru FROM defnyddwyr WHERE enw_mewngofnodi = 'ratione'
SELECT dyddiad_cofrestru FROM defnyddwyr WHERE enw_mewngofnodi = 'ratione'
SELECT d.enw_cyntaf, d.enw_canol, d.cyfenw, d.enw_mewngofnodi FROM defnyddwyr d WHERE d."yn_werthwr" = '1'
SELECT d.enw_cyntaf, d.enw_canol, d.cyfenw, d.enw_mewngofnodi FROM defnyddwyr d WHERE d."yn_werthwr" = 'Y'
SELECT c.linell_1_rhif_adeilad, c.linell_2_rhif_stryd, c.tref_dinas FROM defnyddwyr d JOIN cyfeiriadau c ON d.id_cyfeiriad_defnyddiwr = c.id_cyfeiriad WHERE d.cod_categori_oedran IN ( SELECT cod_categori_oedran FROM categoriau_oedran_cyf WHERE disgrifiad_categori_oedran LIKE '%hŷn%' )
SELECT c.tref_dinas, cy.llinell_1_rhif_adeilad, cy.llinell_2_rhif_stryd FROM cyfeiriadau cy JOIN defnyddwyr d ON cy.id_cyfeiriad = d.id_cyfeiriad_defnyddiwr JOIN categoriau_oedran_cyf co ON d.cod_categori_oedran = co.cod_categori_oedran WHERE co.disgrifiad_categori_oedran LIKE '%hŷn%'
SELECT COUNT(DISTINCT e.id_eiddo) AS count FROM eiddo e JOIN nodweddion_eiddo ne ON e.id_eiddo = ne.id_eiddo GROUP BY e.id_eiddo HAVING COUNT(ne.id_nodwedd) >= 2
SELECT COUNT(DISTINCT e.id_eiddo) AS nifer_eiddo FROM eiddo e JOIN nodweddion_eiddo ne ON e.id_eiddo = ne.id_eiddo GROUP BY e.id_eiddo HAVING COUNT(ne.id_nodwedd) >= 2
SELECT id_eiddo, COUNT(dilyniant_llun) AS nifer_luniau FROM lluniau_eiddo GROUP BY id_eiddo
SELECT id_eiddo, COUNT(*) AS nifer_lluniau FROM lluniau_eiddo GROUP BY id_eiddo ORDER BY id_eiddo
SELECT d.id_defnyddiwr, d.enw_cyntaf || ' ' || d.enw_canol || ' ' || d.cyfenw AS enw_perchennog, COUNT(l.id_eiddo) AS nifer_lluniau FROM defnyddwyr d LEFT JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog LEFT JOIN lluniau_eiddo l ON e.id_eiddo = l.id_eiddo GROUP BY d.id_defnyddiwr, d.enw_cyntaf, d.enw_canol, d.cyfenw ORDER BY nifer_lluniau DESC
SELECT d.id_defnyddiwr, COUNT(l.id_eiddo) AS nifer_eiddo_gyda_llun FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog LEFT JOIN lluniau_eiddo l ON e.id_eiddo = l.id_eiddo WHERE l.id_eiddo IS NOT NULL GROUP BY d.id_defnyddiwr
SELECT SUM(pris_uchaf) FROM eiddo WHERE id_defnyddiwr_perchennog IN ( SELECT id_defnyddiwr FROM defnyddwyr WHERE cod_categori_oedran IN ( SELECT cod_categori_oedran FROM categoriau_oedran_cyf WHERE disgrifiad_categori_oedran IN ('Famau Sengl', 'Fyfyrwyr') ) )
SELECT SUM(pris_uchaf) FROM eiddo WHERE id_defnyddiwr_perchennog IN ( SELECT id_defnyddiwr FROM defnyddwyr WHERE cod_categori_oedran IN ( SELECT cod_categori_oedran FROM categoriau_oedran_cyf WHERE disgrifiad_categori_oedran IN ('Fam Sengl', 'Fyfyrwyr') ) )
SELECT h.id_eiddo, e.enw_eiddo, h.stamp_dyddiad FROM hanes_eiddo_defnyddiwr h JOIN eiddo e ON h.id_eiddo = e.id_eiddo ORDER BY h.stamp_dyddiad
SELECT hanes_eiddo_defnyddiwr.stamp_dyddiad AS stamp_dyddiad, eiddo.enw_eiddo AS enw_eiddo FROM hanes_eiddo_defnyddiwr JOIN eiddo ON hanes_eiddo_defnyddiwr.id_eiddo = eiddo.id_eiddo ORDER BY hanes_eiddo_defnyddiwr.stamp_dyddiad
SELECT mathau_eiddo_cyf.cod_math_eiddo, mathau_eiddo_cyf.disgrifiad_math_eiddo FROM mathau_eiddo_cyf JOIN eiddo ON mathau_eiddo_cyf.cod_math_eiddo = eiddo.cod_math_eiddo GROUP BY mathau_eiddo_cyf.cod_math_eiddo ORDER BY COUNT(eiddo.id_eiddo) DESC LIMIT 1
SELECT mathau_eiddo_cyf.cod_math_eiddo, mathau_eiddo_cyf.disgrifiad_math_eiddo FROM mathau_eiddo_cyf JOIN eiddo ON mathau_eiddo_cyf.cod_math_eiddo = eiddo.cod_math_eiddo GROUP BY mathau_eiddo_cyf.cod_math_eiddo ORDER BY COUNT(*) DESC LIMIT 1
SELECT "disgrifiad_categori_oedran" FROM "categoriau_oedran_cyf" WHERE "cod_categori_oedran" = 'Dros 60'
SELECT "disgrifiad_categori_oedran" FROM "categoriau_oedran_cyf" WHERE "cod_categori_oedran" = 'Dros 60'
SELECT ystafelloedd.rhif_ystafell, ystafelloedd.maint_ystafell, mathau_ystafell_cyf.disgrifiad_math_ystafell FROM ystafelloedd JOIN mathau_ystafell_cyf ON ystafelloedd.cod_math_ystafell = mathau_ystafell_cyf.cod_math_ystafell GROUP BY ystafelloedd.id_eiddo, ystafelloedd.rhif_ystafell, ystafelloedd.maint_ystafell, mathau_ystafell_cyf.disgrifiad_math_ystafell
SELECT ystafelloedd.rhif_ystafell, mathau_ystafell_cyf.disgrifiad_math_ystafell AS maint_ystafell, COUNT(ystafelloedd.id_eiddo) AS nifer_ystafelloedd FROM ystafelloedd JOIN mathau_ystafell_cyf ON ystafelloedd.cod_math_ystafell = mathau_ystafell_cyf.cod_math_ystafell GROUP BY ystafelloedd.rhif_ystafell, mathau_ystafell_cyf.disgrifiad_math_ystafell ORDER BY mathau_ystafell_cyf.disgrifiad_math_ystafell
SELECT gwlad FROM cyfeiriadau WHERE id_cyfeiriad IN (SELECT id_cyfeiriad_defnyddiwr FROM defnyddwyr WHERE enw_cyntaf = 'Robbie')
SELECT gwlad FROM cyfeiriadau WHERE id_cyfeiriad IN (SELECT id_cyfeiriad_defnyddiwr FROM defnyddwyr WHERE enw_cyntaf = 'Robbie')
SELECT d.enw_cyntaf, d.enw_canol, d.cyfenw FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog JOIN cyfeiriadau c ON e.id_cyfeiriad_eiddo = c.id_cyfeiriad WHERE d.id_defnyddiwr = e.id_defnyddiwr_perchennog AND c.id_cyfeiriad = e.id_cyfeiriad_eiddo
SELECT d.enw_cyntaf || ' ' || d.enw_canol || ' ' || d.cyfenw AS enw_llawen_defnyddiwr, e.enw_eiddo AS enw_eiddo_perchennaeth FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog WHERE d.id_defnyddiwr = e.id_defnyddiwr_perchennog
SELECT d.id_defnyddiwr, d.enw_cyntaf || ' ' || d.enw_canol || ' ' || d.cyfenw AS enw_defnyddiwr, COUNT(DISTINCT e.id_eiddo) AS nifer_eiddo_perchen FROM defnyddwyr d LEFT JOIN hanes_eiddo_defnyddiwr h ON d.id_defnyddiwr = h.id_defnyddiwr LEFT JOIN eiddo e ON h.id_eiddo = e.id_eiddo GROUP BY d.id_defnyddiwr, d.enw_cyntaf, d.enw_canol, d.cyfenw HAVING COUNT(DISTINCT e.id_eiddo) = 0
SELECT c.linyn_chwilio FROM chwiliadau_defnyddiwr c JOIN defnyddwyr d ON c.id_defnyddiwr = d.id_defnyddiwr WHERE d.id_defnyddiwr NOT IN ( SELECT DISTINCT id_defnyddiwr_perchennog FROM eiddo )
SELECT d.id_defnyddiwr, d.cyfenw FROM defnyddwyr d WHERE d.id_defnyddiwr IN ( SELECT id_defnyddiwr FROM hanes_eiddo_defnyddiwr GROUP BY id_defnyddiwr HAVING COUNT(id_eiddo) >= 2 ) AND d.id_defnyddiwr IN ( SELECT id_defnyddiwr FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING COUNT(dilyniant_chwilio) >= 2 )
SELECT d.id_defnyddiwr, d.cyfenw FROM defnyddwyr d WHERE d.id_defnyddiwr IN ( SELECT id_defnyddiwr FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING COUNT(*) >= 2 ) AND d.id_defnyddiwr IN ( SELECT id_defnyddiwr_perchennog FROM eiddo GROUP BY id_defnyddiwr_perchennog HAVING COUNT(*) >= 2 )
SELECT COUNT(*) FROM beic WHERE pwysau < 780
SELECT "enw_cynnyrch", "pwysau" FROM "beic" ORDER BY "pris" DESC
SELECT b.rhagras, b.enw, b.cenedl FROM beiciwr b
SELECT MIN("pwysau") AS pwysau_lleiaf, MAX("pwysau") AS pwysau_mwyaf FROM "beic"
SELECT AVG("pris") FROM "beic" WHERE "deunydd" = 'Carbon CC'
SELECT b.enw, b.canlyniad FROM beiciwr b WHERE b.cenedl != 'Rwsia'
SELECT DISTINCT b.id, b.enw_cynnyrch FROM beic b JOIN beicwyr_yn_perchen_ar_feiciau bp ON b.id = bp.id_beic WHERE bp.blwyddyn_brynu > 2015
SELECT b.id, b.enw_cynnyrch FROM beic b WHERE b.id IN ( SELECT id_beic FROM beiciwr_yn_perchen_ar_feiciau GROUP BY id_beic HAVING COUNT(*) >= 4 )
SELECT beiciwr.id, beiciwr.enw FROM beiciwr JOIN beicwyr_yn_perchen_ar_feiciau ON beiciwr.id = beicwyr_yn_perchen_ar_feiciau.id_beiciwr GROUP BY beiciwr.id, beiciwr.enw ORDER BY COUNT(beicwyr_yn_perchen_ar_feiciau.id_beic) DESC LIMIT 1
SELECT DISTINCT b.enw_cynnyrch FROM beic b JOIN beicwyr_yn_perchen_ar_feiciau bp ON b.id = bp.id_beic JOIN beiciwr w ON bp.id_beiciwr = w.id WHERE w.cenedl IN ('Rwsia', 'Prydain Fawr')
SELECT COUNT(DISTINCT "rhagras") AS nifer_lefelau_rhagras FROM "beiciwr"
SELECT COUNT(DISTINCT b.id) AS nifer_feicwyr FROM beiciwr b JOIN beicwyr_yn_perchen_ar_feiciau bp ON b.id = bp.id_beiciwr WHERE bp.blwyddyn_brynu > 2015
SELECT DISTINCT b.enw_cynnyrch FROM beic b JOIN beicwyr_yn_perchen_ar_feiciau bp ON b.id = bp.id_beic WHERE bp.id_beiciwr IN ( SELECT id FROM beiciwr WHERE canlyniad < '4:21.558' )
SELECT b.enw_cynnyrch, b.pris FROM beic b JOIN beicwyr_yn_perchen_ar_feiciau bt ON b.id = bt.id_beic WHERE bt.id_beiciwr IN ( SELECT id FROM beiciwr WHERE enw = 'Bradley Wiggins' ) OR bt.id_beiciwr IN ( SELECT id FROM beiciwr WHERE enw = 'Antonio Tauler' )
SELECT b.enw, b.cenedl, b.canlyniad FROM beiciwr b WHERE b.id IN ( SELECT id_beiciwr FROM beicwyr_yn_perchen_ar_feiciau WHERE id_beic IN ( SELECT id FROM beic WHERE enw_cynnyrch LIKE '%rasio%' ) )
SELECT "enw_cynnyrch" FROM "beic" WHERE "deunydd" LIKE '%ffibr%'
SELECT b.id AS beiciwr_id, COUNT(bb.id_beic) AS nifer_feiciau FROM beiciwr b LEFT JOIN beicwyr_yn_perchen_ar_feiciau bb ON b.id = bb.id_beiciwr GROUP BY b.id ORDER BY b.id
SELECT nwyddau.id, nwyddau.blas FROM nwyddau WHERE nwyddau.eitem IN ( SELECT eitem FROM eitemau WHERE eitemau.derbynneb IN ( SELECT derbynebau.rhif_derbynneb FROM derbynebau JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id WHERE cwsmeriaid.enw_cyntaf = 'Cacen' ) ) ORDER BY nwyddau.pris DESC LIMIT 1
SELECT nwyddau.id, nwyddau.blas FROM nwyddau WHERE eitem = 'Cacen' AND pris = (SELECT MAX(pris) FROM nwyddau WHERE eitem = 'Cacen')
SELECT nwyddau.eitem, nwyddau.blas FROM nwyddau WHERE nwyddau.eitem IN ( SELECT eitem FROM eitemau WHERE eitem IN ( SELECT nwyddau.id FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem JOIN derbynebau ON derbynebau.rhif_derbynneb IN ( SELECT derbynneb FROM eitemau ) WHERE nwyddau.eitem LIKE '%Cwci%' ) AND nwyddau.blas = ( SELECT MAX(pris) FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem JOIN derbynebau ON derbynebau.rhif_derbynneb IN ( SELECT derbynneb FROM eitemau WHERE eitemau.eitem IN ( SELECT id FROM nwyddau WHERE eitem LIKE '%Cwci%' ) ) WHERE nwyddau.eitem LIKE '%Cwci%' ) )
SELECT nwyddau.id, nwyddau.blas FROM nwyddau WHERE nwyddau.eitem IN ( SELECT eitem FROM eitemau WHERE eitem = 'Cwci' ) AND nwyddau.pris = ( SELECT MAX(pris) FROM nwyddau WHERE eitem IN ( SELECT eitem FROM eitemau WHERE eitem = 'Cwci' ) )
SELECT "id" FROM "nwyddau" WHERE "blas" = 'Afal'
SELECT "id" FROM "nwyddau" WHERE "blas" = 'Afal'
SELECT "nwyddau"."id" FROM "nwyddau" WHERE "pris" < 3
SELECT "id" FROM "nwyddau" WHERE "pris" < 3
SELECT DISTINCT cwsmeriaid.id FROM derbynebau JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.eitem = 'Cacen' AND nwyddau.blas = 'Lemwn' AND derbynebau.id_cwsmer IN ( SELECT id FROM cwsmeriaid )
SELECT DISTINCT cwsmeriaid.id FROM derbynebau JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.eitem = 'Cacen' AND nwyddau.blas = 'Lemwn' AND derbynebau.id_cwsmer IN ( SELECT id FROM cwsmeriaid )
SELECT nwyddau.bwyd, COUNT(DISTINCT derbynebau.id_cwsmer) AS nifer_cwsmeriaid FROM nwyddau LEFT JOIN eitemau ON nwyddau.id = eitemau.eitem LEFT JOIN derbynebau ON eitemau.derbynneb = derbynebau.rhif_derbynneb GROUP BY nwyddau.bwyd
SELECT COUNT(DISTINCT d.id_cwsmer) AS nifer_cwsmeriaid FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.bwyd = 'pob bwyd'
SELECT cwsmeriaid.id FROM derbynebau JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb GROUP BY cwsmeriaid.id HAVING COUNT(eitemau.derbynneb) >= 15
SELECT DISTINCT id_cwsmer FROM derbynebau GROUP BY id_cwsmer HAVING COUNT(*) >= 15
SELECT cwsmeriaid.cyfenw FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer GROUP BY cwsmeriaid.cyfenw HAVING COUNT(derbynebau.rhif_derbynneb) > 10
SELECT DISTINCT cwsmeriaid.id, cwsmeriaid.cyfenw, cwsmeriaid.enw_cyntaf FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer GROUP BY cwsmeriaid.id HAVING COUNT(derbynebau.rhif_derbynneb) > 10 ORDER BY cwsmeriaid.cyfenw
SELECT COUNT(DISTINCT nwyddau.blas) FROM nwyddau WHERE nwyddau.id IN ( SELECT eitem FROM eitemau WHERE derbynneb IN ( SELECT rhif_derbynneb FROM derbynebau WHERE id_cwsmer = ( SELECT id FROM cwsmeriaid WHERE cyfenw = 'Cacen' AND enw_cyntaf = 'Y BECWS' ) ) )
SELECT COUNT(DISTINCT nwyddau.id) FROM nwyddau WHERE nwyddau.eitem IN ( SELECT eitem FROM eitemau WHERE eitem IN ( SELECT id FROM nwyddau WHERE bwyd = 'Cacen' ) )
SELECT DISTINCT nwyddau.blas FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem JOIN derbynebau ON derbynebau.rhif_derbynneb = eitemau.derbynneb WHERE nwyddau.bwyd = 'Croissant'
SELECT DISTINCT nwyddau.blas FROM nwyddau WHERE nwyddau.eitem IN ( SELECT eitem FROM eitemau WHERE eitemau.eitem IN ( SELECT id FROM nwyddau WHERE bwyd = 'croissant' ) )
SELECT DISTINCT nwyddau.eitem, nwyddau.blas, nwyddau.bwyd, nwyddau.pris FROM eitemau JOIN derbynebau ON eitemau.derbynneb = derbynebau.rhif_derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE derbynebau.id_cwsmer = 15
SELECT DISTINCT nwyddau.eitem FROM eitemau JOIN derbynebau ON eitemau.derbynneb = derbynebau.rhif_derbynneb JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id WHERE cwsmeriaid.id = 15
SELECT bwyd, AVG(pris) AS pris_gyfartalog, MAX(pris) AS pris_uchaf, MIN(pris) AS pris_isaf FROM nwyddau GROUP BY bwyd
SELECT bwyd, AVG(pris) AS prisiau_cyfartalog, MIN(pris) AS prisiau_isaf, MAX(pris) AS prisiau_uchaf FROM nwyddau GROUP BY bwyd
SELECT d.derbynneb FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.eitem IN ( SELECT id FROM nwyddau WHERE enw_cyntaf LIKE '%Cacen%' OR enw_cyntaf LIKE '%Cwci%' ) GROUP BY d.derbynneb HAVING COUNT(DISTINCT n.eitem) = 2 AND SUM(CASE WHEN n.eitem IN ( SELECT id FROM nwyddau WHERE enw_cyntaf LIKE '%Cacen%' ) THEN 1 ELSE 0 END) = 1 AND SUM(CASE WHEN n.eitem IN ( SELECT id FROM nwyddau WHERE enw_cyntaf LIKE '%Cwci%' ) THEN 1 ELSE 0 END) = 1
SELECT d.derbynneb FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.eitem LIKE '%cacennau%' AND n.eitem LIKE '%chwcis%'
SELECT "derbynebau"."rhif_derbynneb" FROM "derbynebau" JOIN "cwsmeriaid" ON "derbynebau"."id_cwsmer" = "cwsmeriaid"."id" WHERE "cwsmeriaid"."cyfenw" = 'LOGAN Croissant'
SELECT d.derbynneb FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE c.cyfenw = 'Logan' AND n.eitem = 'croissant'
SELECT derbynebau.rhif_derbynneb, derbynebau.dyddiad FROM derbynebau JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.pris = (SELECT MAX(pris) FROM nwyddau)
SELECT d.derbynneb, d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.pris = (SELECT MAX(pris) FROM nwyddau)
SELECT nwyddau.id, nwyddau.eitem, COUNT(eitemau.derbynneb) AS count FROM nwyddau LEFT JOIN eitemau ON nwyddau.id = eitemau.eitem GROUP BY nwyddau.id, nwyddau.eitem ORDER BY count ASC LIMIT 1
SELECT nwyddau.id, nwyddau.eitem, COUNT(eitemau.derbynneb) AS count FROM nwyddau LEFT JOIN eitemau ON nwyddau.id = eitemau.eitem LEFT JOIN derbynebau ON eitemau.derbynneb = derbynebau.rhif_derbynneb GROUP BY nwyddau.id, nwyddau.eitem ORDER BY count ASC LIMIT 1
SELECT nwyddau.bwyd, COUNT(*) AS nwyddau_ar_gael FROM nwyddau GROUP BY nwyddau.bwyd
SELECT "bwyd", COUNT(DISTINCT "eitem") AS nifer_nwyddau FROM "nwyddau" GROUP BY "bwyd" ORDER BY "bwyd"
SELECT "bwyd", AVG("pris") AS pris_cyfartalog FROM "nwyddau" GROUP BY "bwyd"
SELECT "bwyd", AVG("pris") AS pris_cyfartalog FROM "nwyddau" GROUP BY "bwyd"
SELECT "nwyddau"."id" FROM "nwyddau" WHERE "blas" = 'Bricyllen' AND "pris" > 5
SELECT "id" FROM "nwyddau" WHERE "blas" = 'Bricyllen' AND "pris" < 5
SELECT nwyddau.blas FROM nwyddau WHERE nwyddau.pris > 10
SELECT nwyddau.blas FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem JOIN derbynebau ON derbynebau.rhif_derbynneb = eitemau.derbynneb WHERE nwyddau.pris > 10
SELECT nwyddau.id, nwyddau.pris FROM nwyddau WHERE nwyddau.pris < (SELECT AVG(pris) FROM nwyddau)
SELECT nwyddau.id, nwyddau.pris FROM nwyddau WHERE pris < (SELECT AVG(pris) FROM nwyddau)
SELECT DISTINCT nwyddau.id FROM nwyddau WHERE pris > (SELECT pris FROM nwyddau WHERE eitem = 'Tarten')
SELECT DISTINCT nwyddau.id FROM nwyddau WHERE pris < (SELECT MIN(pris) FROM nwyddau WHERE bwyd = 'Tarten')
SELECT DISTINCT d.derbynneb FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 13
SELECT DISTINCT d.derbynneb FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 13 AND d.id_cwsmer IN ( SELECT id_cwsmer FROM derbynebau JOIN eitemau ON derbynebau.rhif_derbynneb = eitem.derbynneb JOIN nwyddau ON eitem.eitem = nwyddau.id WHERE nwyddau.pris > 13 GROUP BY id_cwsmer HAVING COUNT(DISTINCT nwyddau.id) > 0 )
SELECT d.derbynneb, d.dyddiad, c.enw_cyntaf FROM derbynebau d JOIN eitemau e ON d.derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE n.pris > 15
SELECT d.ddiadid FROM derbynebau d JOIN eitemau e ON d.derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 15
SELECT "id" FROM "nwyddau" WHERE "id" LIKE '%APP%'
SELECT "id" FROM "nwyddau" WHERE "id" LIKE '%APP%'
SELECT nwyddau.id, nwyddau.blas, nwyddau.bwyd, nwyddau.pris FROM nwyddau WHERE nwyddau.id = '70'
SELECT nwyddau.id, nwyddau.pris FROM nwyddau WHERE nwyddau.id = '70'
SELECT cyfenw FROM cwsmeriaid ORDER BY cyfenw
SELECT cyfenw FROM cwsmeriaid ORDER BY enw_cyntaf
SELECT "id" FROM "nwyddau" ORDER BY "id"
SELECT DISTINCT "nwyddau"."id" FROM "nwyddau" ORDER BY "nwyddau"."id"
SELECT d.* FROM derbynebau d JOIN eitemau e ON d.derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.eitem = 'Pastai' AND n.blas = 'Afal' OR d.id_cwsmer = 12
SELECT d.derbynneb FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.eitem = 'Pastai' AND n.blas = 'Afal' OR d.id_cwsmer = 12
SELECT d.rhif_derbynneb, d.dyddiad FROM derbynebau d WHERE d.dyddiad = (SELECT MAX(dyddiad) FROM derbynebau)
SELECT rhif_derbynneb, dyddiad FROM derbynebau ORDER BY dyddiad DESC LIMIT 1
SELECT d.* FROM derbynebau d WHERE d.dyddiad = (SELECT MIN(dyddiad) FROM derbynebau) OR EXISTS ( SELECT 1 FROM eitemau e JOIN nwyddau n ON e.eitem = n.id JOIN derbynebau db ON d.rhif_derbynneb = db.rhif_derbynneb WHERE n.pris > 10 )
SELECT "derbynebau"."rhif_derbynneb" FROM "derbynebau" WHERE "derbynebau"."id_cwsmer" IN ( SELECT "cwsmeriaid"."id" FROM "cwsmeriaid" JOIN "derbynebau" ON "cwsmeriaid"."id" = "derbynebau"."id_cwsmer" JOIN "eitemau" ON "derbynebau"."rhif_derbynneb" = "eitemau"."derbynneb" JOIN "nwyddau" ON "eitemau"."eitem" = "nwyddau"."id" WHERE "nwyddau"."pris" > 10 ) OR "derbynebau"."dyddiad" = ( SELECT MIN("dyddiad") FROM "derbynebau" )
SELECT c.id FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.bwyd = 'Cwci a Cacen' AND n.pris BETWEEN 3 AND 7
SELECT nwyddau.id FROM nwyddau WHERE pris BETWEEN 3 AND 7
SELECT cwsmeriaid.enw_cyntaf, cwsmeriaid.cyfenw FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer ORDER BY derbynebau.dyddiad ASC LIMIT 1
SELECT cwsmeriaid.enw_cyntaf, cwsmeriaid.cyfenw FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer WHERE derbynebau.dyddiad = (SELECT MIN(dyddiad) FROM derbynebau)
SELECT AVG(nwyddau.pris) FROM nwyddau WHERE blas IN ('Mwyaren Ddu', 'Llusen')
SELECT AVG(nwyddau.pris) FROM nwyddau WHERE blas IN ('Mwyaren Ddu', 'Llusen')
SELECT MAX(nwyddau.pris) AS pris_rhataf FROM nwyddau WHERE blas = 'Caws'
SELECT nwyddau.id, nwyddau.eitem, nwyddau.pris FROM nwyddau WHERE blas = 'Caws' ORDER BY pris DESC LIMIT 1
SELECT "blas", MAX("pris") AS pris_uchaf, MIN("pris") AS pris_isaf, AVG("pris") AS pris_cyfartalog FROM "nwyddau" GROUP BY "blas" ORDER BY "blas"
SELECT "blas", MAX("pris") AS pris_mwyaf, MIN("pris") AS pris_lleiaf, AVG("pris") AS pris_cyfartalog FROM "nwyddau" GROUP BY "blas" ORDER BY "blas"
SELECT bwyd, MIN(pris) AS bris_isaf, MAX(pris) AS bris_uchaf FROM nwyddau GROUP BY bwyd ORDER BY bwyd
SELECT MIN(pris) AS pris_lleiaf, MAX(pris) AS pris_mwyaf FROM nwyddau ORDER BY bwyd
SELECT dyddiad, COUNT(*) AS nifer_derbynebau FROM derbynebau GROUP BY dyddiad ORDER BY nifer_derbynebau DESC LIMIT 3
SELECT "dyddiad", COUNT(*) AS "nifer_derbynebau" FROM "derbynebau" GROUP BY "dyddiad" ORDER BY "nifer_derbynebau" DESC LIMIT 3
SELECT c.id, c.cyfenw, COUNT(d.rhif_derbynneb) AS nifer_derbynebau FROM cwsmeriaid c JOIN derbynebau d ON c.id = d.id_cwsmer GROUP BY c.id, c.cyfenw ORDER BY nifer_derbynebau DESC LIMIT 1
SELECT cwsmeriaid.id, COUNT(eitemau.derbynneb) AS nifer_pryniannau FROM derbynebau JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id GROUP BY cwsmeriaid.id ORDER BY nifer_pryniannau DESC LIMIT 1
SELECT d.derbynebau.dyddiad, COUNT(DISTINCT d.id_cwsmer) AS nifer_cwsmeriaid FROM derbynebau d GROUP BY d.derbynebau.dyddiad ORDER BY d.derbynebau.dyddiad
SELECT COUNT(DISTINCT d.id_cwsmer) AS nifer_cwsmeriaid, d.dyddiad FROM derbynebau d GROUP BY d.dyddiad ORDER BY d.dyddiad
SELECT cwsmeriaid.enw_cyntaf, cwsmeriaid.cyfenw FROM derbynebau JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.eitem = 'Tarten' AND nwyddau.blas = 'Afal' AND derbynebau.id_cwsmer IN ( SELECT derbynneb FROM eitemau WHERE eitemau.eitem = 'Tarten' AND nwyddau.blas = 'Afal' )
SELECT DISTINCT cwsmeriaid.enw_cyntaf FROM derbynebau JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.blas = 'Afal' AND derbynebau.id_cwsmer IN ( SELECT derbynneb FROM eitemau WHERE eitem IN ( SELECT id FROM nwyddau WHERE blas = 'Afal' ) ) AND cwsmeriaid.id = derbynebau.id_cwsmer
SELECT c.id FROM cwsmeriaid c WHERE c.id IN ( SELECT d.id_cwsmer FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.bwyd = 'Croissant' AND n.pris > ( SELECT MAX(pris) FROM nwyddau WHERE bwyd != 'Croissant' ) )
SELECT cwsmeriaid.id FROM cwsmeriaid WHERE id IN ( SELECT derbynebau.id_cwsmer FROM derbynebau WHERE rhif_derbynneb IN ( SELECT eitemau.derbynneb FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.bwyd = 'croissant' ) ) AND id NOT IN ( SELECT derbynebau.id_cwsmer FROM derbynebau WHERE rhif_derbynneb IN ( SELECT eitemau.derbynneb FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.bwyd = 'croissant' ) GROUP BY derbynebau.id_cwsmer HAVING COUNT(*) <= 1 )
SELECT cwsmeriaid.id FROM cwsmeriaid WHERE id IN ( SELECT derbynneb.id_cwsmer FROM derbynneb JOIN eitemau ON derbynneb.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.pris >= ( SELECT AVG(nwyddau.pris) FROM nwyddau WHERE nwyddau.id IN ( SELECT DISTINCT eitemau.eitem FROM eitemau JOIN derbynneb ON eitemau.derbynneb = derbynneb.rhif_derbynneb WHERE derbynneb.id_cwsmer IN ( SELECT cwsmeriaid.id FROM cwsmeriaid ) ) ) )
SELECT c.id FROM cwsmeriaid c WHERE c.id IN ( SELECT d.id_cwsmer FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.bwyd = 'Tarten' GROUP BY d.id_cwsmer HAVING AVG(n.pris) >= ALL ( SELECT AVG(n2.pris) FROM nwyddau n2 JOIN eitemau e2 ON n2.id = e2.eitem JOIN derbynebau d2 ON e2.derbynneb = d2.rhif_derbynneb WHERE d2.id_cwsmer = d.id_cwsmer AND n2.bwyd = 'Tarten' ) )
SELECT "nwyddau"."id" FROM "nwyddau" WHERE "pris" > (SELECT AVG("pris") * 2 FROM "nwyddau")
SELECT nwyddau.id FROM nwyddau WHERE pris > (SELECT AVG(pris) FROM nwyddau) * 2
SELECT nwyddau.id, nwyddau.blas, nwyddau.bwyd FROM nwyddau ORDER BY nwyddau.pris
SELECT nwyddau.id, nwyddau.blas, nwyddau.bwyd FROM nwyddau ORDER BY nwyddau.pris
SELECT nwyddau.id, nwyddau.blas FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem WHERE nwyddau.bwyd = 'cacennau' ORDER BY nwyddau.blas
SELECT nwyddau.id, nwyddau.blas FROM nwyddau ORDER BY nwyddau.blas
SELECT nwyddau.id, nwyddau.eitem, nwyddau.blas, nwyddau.bwyd, nwyddau.pris FROM nwyddau WHERE blas = 'Siocled' AND nwyddau.id NOT IN ( SELECT eitem FROM eitemau JOIN derbynebau ON derbynneb = derbynebau.rhif_derbynneb GROUP BY eitem HAVING COUNT(*) > 10 )
SELECT nwyddau.id, nwyddau.eitem, COUNT(eitemau.derbynneb) AS count FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem JOIN derbynebau ON eitemau.derbynneb = derbynebau.rhif_derbynneb WHERE nwyddau.blas = 'Siocled' GROUP BY nwyddau.id, nwyddau.eitem HAVING COUNT(eitemau.derbynneb) = (SELECT MAX(count) FROM (SELECT COUNT(eitemau.derbynneb) AS count FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem JOIN derbynebau ON eitemau.derbynneb = derbynebau.rhif_derbynneb WHERE nwyddau.blas = 'Siocled' GROUP BY nwyddau.id, nwyddau.eitem) AS subquery)
SELECT nwyddau.blas FROM nwyddau WHERE nwyddau.id IN ( SELECT eitem FROM eitemau WHERE eitem IN ( SELECT id FROM nwyddau WHERE bwyd = 'Cacen' ) ) AND nwyddau.id NOT IN ( SELECT eitem FROM eitemau WHERE eitem IN ( SELECT id FROM nwyddau WHERE bwyd = 'Tarten' ) )
SELECT nwyddau.blas FROM nwyddau WHERE nwyddau.id NOT IN ( SELECT eitem FROM eitemau WHERE derbynneb IN ( SELECT derbynneb FROM derbynebau WHERE dyddiad = 'Tarten' ) )
SELECT nwyddau.id, nwyddau.eitem, COUNT(eitemau.derbynneb) AS cyfrif FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.rhif_derbynneb GROUP BY nwyddau.id ORDER BY cyfrif DESC LIMIT 3
SELECT nwyddau.eitem, COUNT(eitemau.derbynneb) AS cyfrif FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id JOIN derbynebau ON eitemau.derbynneb = derbynebau.rhif_derbynneb WHERE derbynebau.rhif_derbynneb = (SELECT MAX(derbynebau.rhif_derbynneb) FROM derbynebau) GROUP BY nwyddau.eitem ORDER BY cyfrif DESC LIMIT 3
SELECT cwsmeriaid.id FROM cwsmeriaid WHERE id IN ( SELECT derbynebau.id_cwsmer FROM derbynebau JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id GROUP BY derbynebau.id_cwsmer HAVING SUM(nwyddau.pris) > 150 )
SELECT cwsmeriaid.id FROM cwsmeriaid WHERE id IN ( SELECT derbynebau.id_cwsmer FROM derbynebau JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.pris > 150 )
SELECT cwsmeriaid.id FROM cwsmeriaid WHERE id IN ( SELECT derbynebau.id_cwsmer FROM derbynebau JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id GROUP BY derbynebau.id_cwsmer HAVING AVG(nwyddau.pris) > 5 )
SELECT cwsmeriaid.id FROM derbynebau JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE derbynebau.id_cwsmer IN ( SELECT cwsmeriaid.id FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id GROUP BY cwsmeriaid.id HAVING AVG(nwyddau.pris) > 5 ) GROUP BY cwsmeriaid.id HAVING AVG(nwyddau.pris) > 5
SELECT d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE d.rhif_derbynneb IN ( SELECT derbynneb FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id GROUP BY derbynneb HAVING SUM(nwyddau.pris) > 100 ) GROUP BY d.dyddiad HAVING SUM(nwyddau.pris) > 100
SELECT d.rhif_derbynneb, d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE d.rhif_derbynneb IN ( SELECT derbynneb FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id GROUP BY derbynneb HAVING SUM(nwyddau.pris) > 100 )
SELECT COUNT(*) AS nifer_gyrrwr FROM gyrrwr
SELECT COUNT(*) AS cyfanswm_gyrwyr FROM gyrrwr
SELECT gwneuthuriad, COUNT(*) AS nifer_gyrwyr FROM gyrrwr_tim JOIN gyrrwr ON gyrrwr_tim.id_gyrrwr = gyrrwr.id_gyrrwr JOIN tim ON gyrrwr_tim.id_tim = tim.id_tim WHERE gyrrwr.pwyntiau > '150' GROUP BY gwneuthuriad
SELECT gwneuthuriad, COUNT(*) AS cyfrif FROM gyrrwr_tim JOIN gyrrwr ON gyrrwr_tim.id_gyrrwr = gyrrwr.id_gyrrwr JOIN tim ON gyrrwr_tim.id_tim = tim.id_tim WHERE gyrrwr.pwyntiau > '150' GROUP BY gwneuthuriad
SELECT gwneuthuriad, AVG(oedran) AS oedran_cyfartalog FROM gyrrwr JOIN gyrrwr_tim ON gyrrwr.id_gyrrwr = gyrrwr_tim.id_gyrrwr JOIN tim ON gyrrwr_tim.id_tim = tim.id_tim GROUP BY gwneuthuriad
SELECT gwneuthuriad, AVG(oedran) AS oedran_cyfartalog FROM gyrrwr JOIN gyrrwr_tim ON gyrrwr.id_gyrrwr = gyrrwr_tim.id_gyrrwr JOIN tim ON gyrrwr_tim.id_tim = tim.id_tim GROUP BY gwneuthuriad
SELECT AVG(lapiau) FROM gyrrwr WHERE oedran < 20
SELECT AVG(lapiau) FROM gyrrwr WHERE oedran < 20
SELECT t.rheolwr, t.noddwr, t.perchennog_car FROM tim t ORDER BY t.perchennog_car
SELECT t.rheolwr, t.noddwr, t.perchennog_car FROM tim t ORDER BY t.perchennog_car
SELECT gwneuthuriad FROM tim GROUP BY gwneuthuriad HAVING COUNT(*) > 1
SELECT "tim"."gwneuthuriad" FROM "tim" GROUP BY "tim"."gwneuthuriad" HAVING COUNT(DISTINCT "gyrrwr_tim"."id_tim") > 1
SELECT DISTINCT t.gwneuthuriad FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim WHERE t.perchennog_car = 'Buddy Arrington'
SELECT gwneuthuriad FROM tim WHERE perchennog_car = 'Buddy Arrington'
SELECT MIN("pwyntiau") AS pwyntiau_isaf, MAX("pwyntiau") AS pwyntiau_uchaf FROM "gyrrwr"
SELECT MIN("pwyntiau") AS pwyntiau_isaf, MAX("pwyntiau") AS pwyntiau_uchaf FROM "gyrrwr"
SELECT COUNT(*) AS cyfrif_gyrrwr FROM gyrrwr WHERE pwyntiau < '150'
SELECT COUNT(*) FROM gyrrwr WHERE pwyntiau < '150'
SELECT gyrrwr FROM gyrrwr ORDER BY oedran DESC
SELECT gyrrwr FROM gyrrwr ORDER BY oedran DESC
SELECT gyrrwr FROM gyrrwr ORDER BY pwyntiau DESC
SELECT gyrrwr, pwyntiau FROM gyrrwr ORDER BY pwyntiau DESC
SELECT g.gyrrwr, gw.gwlad FROM gyrrwr g JOIN gwlad gw ON g.gwlad = gw.id_gwlad
SELECT g.gyrrwr, gw.gwlad FROM gyrrwr g JOIN gwlad gw ON g.gwlad = gw.id_gwlad
SELECT gyrrwr.pwyntiau, gyrrwr.gyrrwr FROM gyrrwr JOIN gwlad ON gyrrwr.gwlad = gwlad.id_gwlad WHERE gwlad.prifddinas = 'Dulyn' ORDER BY gyrrwr.pwyntiau DESC LIMIT 1
SELECT MAX(gyrrwr.pwyntiau) FROM gyrrwr JOIN gwlad ON gyrrwr.gwlad = gwlad.id_gwlad WHERE gwlad.prifddinas = 'Dulyn'
SELECT AVG("oedran") AS oedran_cyfartalog FROM "gyrrwr" JOIN "gwlad" ON "gyrrwr"."gwlad" = "gwlad"."id_gwlad" WHERE "gwlad"."iaith_frodorol_swyddogol" = 'Saesneg'
SELECT AVG("gyrrwr"."oedran") AS oedran_cyfartalog FROM "gyrrwr" JOIN "gwlad" ON "gyrrwr"."gwlad" = "gwlad"."id_gwlad" WHERE "gwlad"."iaith_frodorol_swyddogol" = 'Saesneg'
SELECT gwlad.gwlad FROM gwlad JOIN gyrrwr ON gwlad.id_gwlad = gyrrwr.gwlad WHERE gyrrwr.pwyntiau > '150'
SELECT gwlad.gwlad FROM gwlad WHERE EXISTS ( SELECT 1 FROM gyrrwr_tim JOIN gyrrwr ON gyrrwr_tim.id_gyrrwr = gyrrwr.id_gyrrwr WHERE gyrrwr_tim.id_gwlad = gwlad.id_gwlad AND gyrrwr.pwyntiau > '150' )
SELECT gwlad.prifddinas FROM gwlad JOIN gyrrwr ON gwlad.id_gwlad = gyrrwr.gwlad WHERE gyrrwr.pwyntiau = (SELECT MAX(pwyntiau) FROM gyrrwr) LIMIT 1
SELECT gwlad.prifddinas FROM gwlad JOIN gyrrwr ON gwlad.id_gwlad = gyrrwr.gwlad WHERE gyrrwr.pwyntiau = (SELECT MAX(pwyntiau) FROM gyrrwr)
SELECT t.gwneuthuriad, COUNT(g.id_gyrrwr) AS nifer_gyrwyr FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr GROUP BY t.gwneuthuriad
SELECT t.gwneuthuriad, COUNT(g.id_gyrrwr) AS nifer_gyrwyr FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr GROUP BY t.gwneuthuriad ORDER BY t.gwneuthuriad
SELECT "tim"."gwneuthuriad" FROM "gyrrwr_tim" JOIN "tim" ON "gyrrwr_tim"."id_tim" = "tim"."id_tim" GROUP BY "tim"."gwneuthuriad" ORDER BY COUNT(DISTINCT "gyrrwr_tim"."id_gyrrwr") DESC LIMIT 1
SELECT "tim"."gwneuthuriad" FROM "gyrrwr_tim" JOIN "tim" ON "gyrrwr_tim"."id_tim" = "tim"."id_tim" GROUP BY "tim"."gwneuthuriad" ORDER BY COUNT(DISTINCT "gyrrwr_tim"."id_gyrrwr") DESC LIMIT 1
SELECT DISTINCT g.gwneuthuriad FROM gyrrwr g JOIN gyrrwr_tim gt ON g.id_gyrrwr = gt.id_gyrrwr GROUP BY g.gwneuthuriad HAVING COUNT(DISTINCT gt.id_tim) >= 3
SELECT t.gwneuthuriad FROM tim t WHERE t.id_tim IN ( SELECT gt.id_tim FROM gyrrwr_tim gt GROUP BY gt.id_tim HAVING COUNT(gt.id_gyrrwr) >= 3 )
SELECT t.tim FROM tim t LEFT JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim WHERE gt.id_gyrrwr IS NULL
SELECT t.id_tim, t.tim FROM tim t WHERE NOT EXISTS ( SELECT 1 FROM gyrrwr_tim gt WHERE gt.id_tim = t.id_tim )
SELECT gwlad.id_gwlad, gwlad.gwlad FROM gwlad WHERE gwlad.id_gwlad IN ( SELECT DISTINCT gwlad.id_gwlad FROM gyrrwr JOIN gyrrwr_tim ON gyrrwr.id_gyrrwr = gyrrwr_tim.id_gyrrwr WHERE gyrrwr.gwneuthuriad = 'Dodge' ) AND gwlad.id_gwlad IN ( SELECT DISTINCT gwlad.id_gwlad FROM gyrrwr JOIN gyrrwr_tim ON gyrrwr.id_gyrrwr = gyrrwr_tim.id_gyrrwr WHERE gyrrwr.gwneuthuriad = 'Chevrolet' )
SELECT DISTINCT gwlad.gwlad FROM gwlad WHERE EXISTS ( SELECT 1 FROM gyrrwr JOIN gyrrwr_tim ON gyrrwr.id_gyrrwr = gyrrwr_tim.id_gyrrwr WHERE gwlad.id_gwlad = gyrrwr.gwlad AND gyrrwr.gwneuthuriad = 'Dodge' ) AND EXISTS ( SELECT 1 FROM gyrrwr JOIN gyrrwr_tim ON gyrrwr.id_gyrrwr = gyrrwr_tim.id_gyrrwr WHERE gwlad.id_gwlad = gyrrwr.gwlad AND gyrrwr.gwneuthuriad = 'Chevrolet' )
SELECT (SELECT SUM(pwyntiau) FROM gyrrwr) AS cyfanswm_pwyntiau, (SELECT AVG(pwyntiau) FROM gyrrwr) AS cyfartaledd_pwyntiau
SELECT (SELECT SUM(pwyntiau) FROM gyrrwr) AS cyfanswm_pwyntiau, (SELECT AVG(pwyntiau) FROM gyrrwr) AS cyfartaledd_pwyntiau
SELECT gwlad FROM gwlad WHERE id_gwlad NOT IN ( SELECT DISTINCT gwlad FROM gyrrwr )
SELECT gwlad.gwlad FROM gwlad WHERE id_gwlad NOT IN ( SELECT DISTINCT gwlad FROM gyrrwr )
SELECT t.rheolwr, t.noddwr FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim GROUP BY t.id_tim ORDER BY COUNT(gt.id_gyrrwr) DESC LIMIT 1
SELECT t.rheolwr, t.noddwr FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim GROUP BY t.id_tim ORDER BY COUNT(gt.id_gyrrwr) DESC LIMIT 1
SELECT t.rheolwr, t.perchennog_car FROM tim t WHERE EXISTS ( SELECT 1 FROM gyrrwr_tim gt JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr WHERE gt.id_tim = t.id_tim GROUP BY gt.id_tim HAVING COUNT(g.id_gyrrwr) >= 2 )
SELECT t.rheolwr, t.perchennog_car FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim GROUP BY t.id_tim HAVING COUNT(gt.id_gyrrwr) >= 2
SELECT COUNT(*) AS nifer_sefydliadau FROM sefydliad
SELECT COUNT(*) AS cyfradd_sefydliadau FROM sefydliad
SELECT "enw" FROM "sefydliad" ORDER BY "enw" ASC
SELECT "enw" FROM "sefydliad" ORDER BY "enw" ASC
SELECT "enw", "sefydlwyd" FROM "sefydliad" ORDER BY "sefydlwyd" ASC
SELECT "enw", "sefydlwyd" FROM "sefydliad" ORDER BY "sefydlwyd"
SELECT dinas, talaith FROM sefydliad
SELECT dinas, talaith FROM sefydliad
SELECT MIN("cofrestriad") AS cofrestriad_isaf, MAX("cofrestriad") AS cofrestriad_uchaf FROM "sefydliad"
SELECT MIN("cofrestriad") AS cofrestriad_isf, MAX("cofrestriad") AS cofrestriad_uchaf FROM "sefydliad"
SELECT sefydliad.cysylltiad FROM sefydliad WHERE dinas != 'Vancouver'
SELECT "cysylltiad" FROM "sefydliad" WHERE "dinas" != 'Vancouver'
SELECT "sefydliad"."enw", "sefydliad"."stadiwm", "sefydliad"."capasiti" FROM "sefydliad" ORDER BY "capasiti" ASC
SELECT "stadiwm", "capasiti" FROM "sefydliad" ORDER BY "capasiti" ASC
SELECT sefydliad.enw, sefydliad.stadiwm FROM sefydliad WHERE sefydliad.cofrestriad = (SELECT MAX(cofrestriad) FROM sefydliad)
SELECT sefydliad.stadiwm FROM sefydliad WHERE sefydliad.cofrestriad = (SELECT MAX(cofrestriad) FROM sefydliad)
SELECT sefydliad.enw, pencampwriaeth.llysenw FROM sefydliad JOIN pencampwriaeth ON sefydliad.id_sefydliad = pencampwriaeth.id_sefydliad
SELECT sefydliad.enw, pencampwriaeth.llysenw FROM sefydliad JOIN pencampwriaeth ON sefydliad.id_sefydliad = pencampwriaeth.id_sefydliad
SELECT "sefydliad"."enw", "pencampwriaeth"."llysenw" FROM "sefydliad" JOIN "pencampwriaeth" ON "sefydliad"."id_sefydliad" = "pencampwriaeth"."id_sefydliad" WHERE "sefydliad"."cofrestriad" = (SELECT MIN("cofrestriad") FROM "sefydliad") LIMIT 1
SELECT "sefydliad"."enw", "pencampwriaeth"."llysenw" FROM "sefydliad" JOIN "pencampwriaeth" ON "sefydliad"."id_sefydliad" = "pencampwriaeth"."id_sefydliad" WHERE "sefydliad"."cofrestriad" = (SELECT MIN("cofrestriad") FROM "sefydliad") LIMIT 1
SELECT sefydliad.enw FROM sefydliad JOIN pencampwriaeth ON sefydliad.id_sefydliad = pencampwriaeth.id_sefydliad ORDER BY pencampwriaeth.nifer_pencampwriaethau DESC
SELECT "enw" FROM "sefydliad" ORDER BY ( SELECT COALESCE("nifer_pencampwriaethau", 0) FROM "pencampwriaeth" WHERE "pencampwriaeth"."id_sefydliad" = "sefydliad"."id_sefydliad" ) DESC
SELECT sefydliad.enw FROM sefydliad JOIN pencampwriaeth ON sefydliad.id_sefydliad = pencampwriaeth.id_sefydliad WHERE pencampwriaeth.nifer_pencampwriaethau >= 1
SELECT "sefydliad"."enw" FROM "sefydliad" JOIN "pencampwriaeth" ON "sefydliad"."id_sefydliad" = "pencampwriaeth"."id_sefydliad" WHERE "pencampwriaeth"."nifer_pencampwriaethau" >= 1
SELECT SUM(pencampwriaeth.nifer_pencampwriaethau) FROM pencampwriaeth JOIN sefydliad ON pencampwriaeth.id_sefydliad = sefydliad.id_sefydliad WHERE sefydliad.cysylltiad = 'Cyhoeddus'
SELECT SUM(pencampwriaeth.nifer_pencampwriaethau) FROM pencampwriaeth JOIN sefydliad ON pencampwriaeth.id_sefydliad = sefydliad.id_sefydliad WHERE sefydliad.cysylltiad = 'Cyhoeddus'
SELECT "cysylltiad", COUNT(*) AS "nifer_sefydliadau" FROM "sefydliad" GROUP BY "cysylltiad" ORDER BY "nifer_sefydliadau" DESC
SELECT "cysylltiad", COUNT(*) AS "nifer_sefydliadau" FROM "sefydliad" GROUP BY "cysylltiad" ORDER BY "cysylltiad"
SELECT "cysylltiad", COUNT(*) AS cyfres FROM "sefydliad" GROUP BY "cysylltiad" ORDER BY cyfres DESC LIMIT 1
SELECT "cysylltiad", COUNT(*) AS cyfres FROM "sefydliad" GROUP BY "cysylltiad" ORDER BY cyfres DESC LIMIT 1
SELECT DISTINCT EXTRACT(YEAR FROM DATE('now')) - EXTRACT(YEAR FROM DATE(sefydlwyd)) AS flynyddoedd_sefydlwyd FROM sefydliad GROUP BY EXTRACT(YEAR FROM DATE('now')) - EXTRACT(YEAR FROM DATE(sefydlwyd)) HAVING COUNT(*) > 1 ORDER BY flynyddoedd_sefydlwyd
SELECT sefydliad.sefydlwyd AS "blynyddoedd_sefydlu", COUNT(sefydliad.id_sefydliad) AS "nifer_sefydliadau" FROM sefydliad GROUP BY sefydliad.sefydlwyd HAVING COUNT(sefydliad.id_sefydliad) > 1 ORDER BY sefydliad.sefydlwyd
SELECT "enw", "capasiti" FROM "sefydliad" ORDER BY "capasiti" DESC
SELECT s.enw, p.llysenw FROM sefydliad s JOIN pencampwriaeth p ON s.id_sefydliad = p.id_sefydliad ORDER BY s.capasiti ASC
SELECT SUM("cofrestriad") FROM "sefydliad" WHERE "dinas" = 'Vancouver' OR "dinas" = 'Calgary'
SELECT sefydliad.* FROM sefydliad WHERE dinas = 'Vancouver' OR dinas = 'Calgary'
SELECT DISTINCT talaith FROM sefydliad WHERE sefydlwyd < 1920 OR sefydlwyd > 1950
SELECT DISTINCT talaith FROM sefydliad WHERE sefydlwyd < 1920 OR sefydlwyd > 1950
SELECT COUNT(DISTINCT "talaith") FROM "sefydliad"
SELECT COUNT(DISTINCT "talaith") FROM "sefydliad"
SELECT * FROM "warysau"
SELECT "cod", "lleoliad" AS "lleoliad", "capasiti" AS "capasiti" FROM "warysau"
SELECT DISTINCT b."cynnwys" FROM "bocsys" b JOIN "warysau" w ON b."warws" = w."cod" WHERE w."lleoliad" = 'Efrog Newydd'
SELECT DISTINCT b."cynnwys" FROM "bocsys" b JOIN "warysau" w ON b."warws" = w."cod" WHERE w."lleoliad" = 'Efrog Newydd'
SELECT "cynnwys" FROM "bocsys" WHERE "gwerth" > 150
SELECT "cynnwys" FROM "bocsys" WHERE "gwerth" > 150
SELECT "warysau"."cod", AVG("bocsys"."gwerth") AS "gwerth_cyfartalog" FROM "warysau" LEFT JOIN "bocsys" ON "warysau"."cod" = "bocsys"."warws" GROUP BY "warysau"."cod" HAVING COUNT("bocsys"."cod") > 0 ORDER BY "warysau"."cod"
SELECT AVG(b.gwerth) AS gwerth_cyfartalog, w.cod AS cod_warys FROM bocsys b JOIN warysau w ON b.warws = w.cod GROUP BY w.cod
SELECT AVG("gwerth") AS cyfartalog, SUM("gwerth") AS cyfanswm FROM "bocsys"
SELECT AVG("gwerth") AS cyfartalog, SUM("gwerth") AS cyfanswm FROM "bocsys"
SELECT AVG(capasiti) AS capasiti_cyfartalog, SUM(capasiti) AS cyfanswm_capasiti FROM warysau
SELECT AVG("capasiti") AS capasiti_cyfartalog, SUM("capasiti") AS capasiti_cyfanswm FROM "warysau"
SELECT b."cynnwys", AVG(b."gwerth") AS gwerth_gyfartalog, MAX(b."gwerth") AS gwerth_uchaf FROM "bocsys" b GROUP BY b."cynnwys"
SELECT "cynnwys", AVG("gwerth") AS gwerthoedd_cyfartalog, MAX("gwerth") AS gwerthoedd_uchaf FROM "bocsys" GROUP BY "cynnwys"
SELECT "cynnwys" FROM "bocsys" ORDER BY "gwerth" DESC LIMIT 1
SELECT "cynnwys" FROM "bocsys" WHERE "gwerth" = (SELECT MAX("gwerth") FROM "bocsys")
SELECT AVG("gwerth") FROM "bocsys"
SELECT AVG(b.gwerth) AS gwerth_cyfartalog FROM bocsys b
SELECT DISTINCT "cynnwys" FROM "bocsys"
SELECT DISTINCT "cynnwys" FROM "bocsys"
SELECT COUNT(DISTINCT "cynnwys") FROM "bocsys"
SELECT COUNT(DISTINCT "cynnwys") AS nifer_cynnwys_gwahanol FROM "bocsys"
SELECT DISTINCT "lleoliad" FROM "warysau"
SELECT DISTINCT "lleoliad" FROM "warysau"
SELECT b.cod, b.cynnwys, b.gwerth, b.warws FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'Efrog Newydd')
SELECT DISTINCT b."cod" FROM "bocsys" b JOIN "warysau" w ON b."warws" = w."cod" WHERE w."lleoliad" IN ('Chicago', 'Efrog Newydd')
SELECT SUM(b.gwerth) FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'Efrog Newydd')
SELECT SUM(b.gwerth) FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'Efrog Newydd')
SELECT DISTINCT b."cynnwys" FROM "bocsys" b JOIN "warysau" w ON b."warws" = w."cod" WHERE w."lleoliad" IN ('Chicago', 'Efrog Newydd')
SELECT b.cynnwys FROM bocsys b WHERE b.warws IN ( SELECT w.cod FROM warysau w WHERE w.lleoliad IN ('Chicago', 'Efrog Newydd') )
SELECT DISTINCT b."cynnwys" FROM "bocsys" b WHERE b."warws" NOT IN ( SELECT "cod" FROM "warysau" WHERE "lleoliad" = 'Efrog Newydd' )
SELECT DISTINCT b."cynnwys" FROM "bocsys" b JOIN "warysau" w ON b."warws" = w."cod" WHERE w."lleoliad" LIKE '%Efrog Newydd%'
SELECT "warysau"."lleoliad" FROM "warysau" WHERE "cod" IN ( SELECT "warws" FROM "bocsys" WHERE "cynnwys" = 'Cerrig' ) AND "cod" NOT IN ( SELECT "warws" FROM "bocsys" WHERE "cynnwys" = 'Siswrn' )
SELECT DISTINCT w."lleoliad" FROM "warysau" w WHERE EXISTS ( SELECT 1 FROM "bocsys" b WHERE b."warws" = w."cod" AND b."cynnwys" LIKE '%Cerrig%' AND NOT EXISTS ( SELECT 1 FROM "bocsys" b2 WHERE b2."warws" = w."cod" AND b2."cynnwys" LIKE '%Siswrn%' ) )
SELECT "warysau"."cod", "warysau"."lleoliad", "warysau"."capasiti" FROM "warysau" WHERE "cod" IN ( SELECT "warws" FROM "bocsys" WHERE "cynnwys" = 'Cerrig' OR "cynnwys" = 'Siswrn' )
SELECT DISTINCT w."cod", w."lleoliad", w."capasiti" FROM "warysau" w JOIN "bocsys" b ON w."cod" = b."warws" WHERE b."cynnwys" = 'Cerrig' OR b."cynnwys" = 'Siswrn'
SELECT w."lleoliad" FROM "warysau" w WHERE w."cod" IN ( SELECT DISTINCT "warws" FROM "bocsys" WHERE "cynnwys" IN ('Cerrig', 'Siswrn') )
SELECT DISTINCT w."lleoliad" FROM "warysau" w WHERE EXISTS ( SELECT 1 FROM "bocsys" b WHERE b."warws" = w."cod" AND b."cynnwys" IN ('Cerrig', 'Siswrn') )
SELECT b.cod, b.cynnwys FROM bocsys b ORDER BY b.gwerth
SELECT b.cod, b.cynnwys FROM bocsys b ORDER BY b.gwerth
SELECT b.cod, b.cynnwys FROM bocsys b ORDER BY b.gwerth ASC LIMIT 1
SELECT b.cod, b.cynnwys FROM bocsys b ORDER BY b.gwerth ASC LIMIT 1
SELECT b.cod, b.cynnwys, b.gwerth FROM bocsys b WHERE b.gwerth > (SELECT AVG(gwerth) FROM bocsys)
SELECT DISTINCT b."cynnwys" FROM "bocsys" b WHERE b."gwerth" > ( SELECT AVG("gwerth") FROM "bocsys" )
SELECT DISTINCT "cynnwys" FROM "bocsys" ORDER BY "cynnwys"
SELECT DISTINCT "cynnwys" FROM "bocsys" ORDER BY "cynnwys" COLLATE NOCASE
SELECT b.cod, b.cynnwys, b.gwerth FROM bocsys b WHERE b.gwerth > (SELECT MAX(b2.gwerth) FROM bocsys b2 WHERE b2.cynnwys = 'Cerrig')
SELECT DISTINCT b."cod" FROM "bocsys" b WHERE b."gwerth" > (SELECT MAX("gwerth") FROM "bocsys" WHERE "cynnwys" LIKE '%Cerrig%')
SELECT b.cod, b.cynnwys, b.gwerth FROM bocsys b WHERE b.gwerth > (SELECT MAX(b2.gwerth) FROM bocsys b2 WHERE b2.cynnwys = 'Siswrn')
SELECT b.cod, b.cynnwys FROM bocsys b WHERE b.gwerth > ( SELECT MAX(b2.gwerth) FROM bocsys b2 WHERE b2.cynnwys LIKE '%Siswrn%' )
SELECT SUM(b.gwerth) FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.capasiti = (SELECT MAX(capasiti) FROM warysau)
SELECT SUM(b.gwerth) FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.capasiti = (SELECT MAX(capasiti) FROM warysau)
SELECT w.cod, AVG(b.gwerth) AS cyfartalog FROM warysau w JOIN bocsys b ON w.cod = b.warws GROUP BY w.cod HAVING AVG(b.gwerth) > 150
SELECT AVG(b.gwerth) AS gwerthoedd_cyfartalog FROM bocsys b JOIN warysau w ON b.warws = w.cod GROUP BY b.warws HAVING AVG(b.gwerth) > 150
SELECT bocsys.cynnwys, SUM(bocsys.gwerth) AS cyfanswm_gwerth, COUNT(bocsys.cod) AS nifer_bocsys FROM bocsys GROUP BY bocsys.cynnwys ORDER BY bocsys.cynnwys
SELECT b.cynnwys, SUM(b.gwerth) AS cyfanswm_gwerth, COUNT(b.cod) AS nifer_bocsys FROM bocsys b GROUP BY b.cynnwys
WITH capasiti_lleoliad AS ( SELECT w."lleoliad", SUM(w."capasiti") AS cyfanswm_capasiti, AVG(w."capasiti") AS capasiti_cyfartalog, MAX(w."capasiti") AS capasiti_uchaf FROM warysau w GROUP BY w."lleoliad" ) SELECT "lleoliad", "cyfanswm_capasiti", "capasiti_cyfartalog", "capasiti_uchaf" FROM capasiti_lleoliad ORDER BY "lleoliad"
WITH capasiti_per_lleoliad AS ( SELECT w."lleoliad", w."capasiti", ROW_NUMBER() OVER (PARTITION BY w."lleoliad" ORDER BY w."capasiti" DESC) AS rank FROM warysau w JOIN bocsys b ON w."cod" = b."warws" GROUP BY w."cod", w."lleoliad", w."capasiti" ), cyfanswm_capasiti AS ( SELECT "lleoliad", SUM("capasiti") AS cyfanswm_capasiti FROM capasiti_per_lleoliad GROUP BY "lleoliad" ), capasiti_uchaf AS ( SELECT "lleoliad", MAX("capasiti") AS capasiti_uchaf FROM capasiti_per_lleoliad GROUP BY "lleoliad" ), capasiti_cyfartalog AS ( SELECT "lleoliad", AVG("capasiti") AS capasiti_c
SELECT SUM(capasiti) FROM warysau
SELECT SUM("capasiti") FROM "warysau"
SELECT b.cod, b.gwerth FROM bocsys b WHERE b.warws IN (SELECT cod FROM warysau) GROUP BY b.warws ORDER BY MAX(b.gwerth) DESC LIMIT 1
SELECT w.lleoliad, MAX(b.gwerth) AS gwerth_drutaf FROM warysau w JOIN bocsys b ON w.cod = b.warws GROUP BY w.lleoliad
SELECT w.cod, COUNT(b.cod) AS nifer_bocsys FROM warysau w LEFT JOIN bocsys b ON w.cod = b.warws GROUP BY w.cod
SELECT COUNT(DISTINCT "bocsys"."cod") AS focsys_gyda_chwarter FROM "bocsys" WHERE "warws" IN (SELECT "cod" FROM "warysau" WHERE "capasiti" >= 4)
SELECT DISTINCT "lleoliad" FROM "warysau" WHERE "cod" IN (SELECT "warws" FROM "bocsys" WHERE "cynnwys" = 'Cerrig')
SELECT COUNT(DISTINCT "warysau"."cod") FROM "warysau" WHERE EXISTS ( SELECT 1 FROM "bocsys" WHERE "bocsys"."warws" = "warysau"."cod" AND "bocsys"."cynnwys" = 'Cerrig' )
SELECT b.cod, b.cynnwys, w.lleoliad AS enw_ddinas FROM bocsys b JOIN warysau w ON b.warws = w.cod
SELECT b.cod AS "cod_bocsys", b.warws AS "cod_warys", w.lleoliad AS "lleoliad_warys" FROM bocsys b JOIN warysau w ON b.warws = w.cod
SELECT b.cod, b.cynnwys, b.gwerth FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad = 'Chicago'
SELECT "bocsys"."cod" FROM "bocsys" JOIN "warysau" ON "bocsys"."warws" = "warysau"."cod" WHERE "warysau"."lleoliad" = 'Chicago'
SELECT COUNT("cod") AS nifer_bocsys FROM "bocsys" GROUP BY "warws" ORDER BY "warws"
SELECT SUM(b.gwerth) AS total_focsys FROM bocsys b JOIN warysau w ON b.warws = w.cod GROUP BY w.cod
SELECT "warws", COUNT(DISTINCT "cynnwys") AS nifer_mathau_gwahanol FROM "bocsys" GROUP BY "warws" ORDER BY "warws"
SELECT COUNT(DISTINCT "cynnwys") AS fathau_gwahanol FROM "bocsys" WHERE "warws" IN (SELECT "cod" FROM "warysau")
SELECT w.cod, w.lleoliad, w.capasiti FROM warysau w JOIN bocsys b ON w.cod = b.warws WHERE b.gwerth > w.capasiti
SELECT "warysau"."cod" FROM "warysau" WHERE "capasiti" < ( SELECT COUNT(*) FROM "bocsys" WHERE "warws" = "warysau"."cod" )
SELECT SUM(b.gwerth) FROM bocsys b WHERE b.warws NOT IN (SELECT cod FROM warysau WHERE lleoliad = 'Chicago')
SELECT SUM(b.gwerth) FROM bocsys b WHERE b.warws NOT IN ( SELECT cod FROM warysau WHERE lleoliad = 'Chicago' )
SELECT "enw_prifysgol", "dinas", "talaith" FROM "prifysgol" ORDER BY "enw_prifysgol" ASC
SELECT "enw_prifysgol", "dinas", "talaith" FROM "prifysgol" ORDER BY "enw_prifysgol" ASC
SELECT COUNT(DISTINCT p.id_prifysgol) AS nifer_brifysgol FROM prifysgol p WHERE p.talaith IN ('Illinois', 'Ohio')
SELECT COUNT(DISTINCT p."id_prifysgol") FROM "prifysgol" p WHERE p."talaith" IN ('Illinois', 'Ohio')
SELECT MIN(cofrestriad) AS cofrestriad_isaf, AVG(cofrestriad) AS cofrestriad_cyfartalog, MAX(cofrestriad) AS cofrestriad_uchaf FROM prifysgol
SELECT MIN(cofrestriad) AS cofrestriad_isaf, AVG(cofrestriad) AS cofrestriad_cyfartalog, MAX(cofrestriad) AS cofrestriad_uchaf FROM prifysgol
SELECT p.enw_prifysgol, p.enw_tim FROM prifysgol p WHERE p.cofrestriad > (SELECT AVG(cofrestriad) FROM prifysgol)
SELECT "enw_prifysgol" FROM "prifysgol" WHERE "cofrestriad" > ( SELECT AVG("cofrestriad") FROM "prifysgol" )
SELECT DISTINCT "cynhadledd_gartref" FROM "prifysgol"
SELECT DISTINCT "cynhadledd_gartref" FROM "prifysgol"
SELECT p.cynhadledd_gartref, COUNT(DISTINCT p.id_prifysgol) AS nifer_prifysgolion FROM prifysgol p GROUP BY p.cynhadledd_gartref
SELECT COUNT(DISTINCT p.id_prifysgol) AS nifer_prifysgolion FROM prifysgol p WHERE p.cynhadledd_gartref = 'cynhadledd_gartref'
SELECT talaith, COUNT(*) AS nifer_prifysgol FROM prifysgol GROUP BY talaith ORDER BY nifer_prifysgol DESC LIMIT 1
SELECT talaith, COUNT(*) AS nifer_prifysgol FROM prifysgol GROUP BY talaith ORDER BY nifer_prifysgol DESC LIMIT 1
SELECT p.enw_prifysgol, p.cynhadledd_gartref FROM prifysgol p WHERE p.cofrestriad > 2000
SELECT "cynhadledd_gartref" FROM "prifysgol" WHERE "cofrestriad" > 2000
SELECT p.enw_prifysgol, p.cynhadledd_gartref, p.cofrestriad FROM prifysgol p ORDER BY p.cofrestriad ASC LIMIT 1
SELECT "cynhadledd_gartref" FROM "prifysgol" ORDER BY "cofrestriad" ASC LIMIT 1
SELECT "enw_prif_bwnc", "cod_prif_bwnc" FROM "prif_bwnc" ORDER BY "cod_prif_bwnc"
SELECT "enw_prif_bwnc", "cod_prif_bwnc" FROM "prif_bwnc" ORDER BY "cod_prif_bwnc"
SELECT pb.enw_prif_bwnc, spb.safle FROM prif_bwnc pb JOIN safle_prif_bwnc spb ON pb.id_prif_bwnc = spb.id_prif_bwnc JOIN prifysgol p ON spb.id_prifysgol = p.id_prifysgol WHERE p.enw_prifysgol = 'Augustana College'
SELECT p.enw_prif_bwnc, pb.enw_prif_bwnc FROM safle_prif_bwnc spb JOIN prif_bwnc pb ON spb.id_prif_bwnc = pb.id_prif_bwnc JOIN prifysgol p ON spb.id_prifysgol = p.id_prifysgol WHERE p.enw_prifysgol = 'Augustana College'
SELECT p.enw_prifysgol, p.dinas, p.talaith FROM prifysgol p JOIN safle_prif_bwnc sp ON p.id_prifysgol = sp.id_prifysgol JOIN prif_bwnc pb ON sp.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.enw_prif_bwnc = 'Cyfrifeg' AND sp.safle = 1
SELECT p.enw_prifysgol, p.dinas, p.talaith FROM prifysgol p JOIN safle_prif_bwnc sp ON p.id_prifysgol = sp.id_prifysgol JOIN prif_bwnc pb ON sp.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.enw_prif_bwnc = 'Cyfrifeg' AND sp.safle = 1
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc sp ON p.id_prifysgol = sp.id_prifysgol WHERE sp.safle = 1 GROUP BY p.id_prifysgol ORDER BY COUNT(sp.safle) DESC LIMIT 1
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc sp ON p.id_prifysgol = sp.id_prifysgol WHERE sp.safle = 1 GROUP BY p.id_prifysgol ORDER BY COUNT(sp.safle) DESC LIMIT 1
SELECT p.enw_prifysgol FROM prifysgol p LEFT JOIN safle_prif_bwnc sp ON p.id_prifysgol = sp.id_prifysgol WHERE sp.safle IS NULL OR sp.safle != 1
SELECT p.enw_prifysgol FROM prifysgol p LEFT JOIN safle_prif_bwnc sp ON p.id_prifysgol = sp.id_prifysgol WHERE sp.safle IS NULL OR sp.safle != 1
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc sp ON p.id_prifysgol = sp.id_prifysgol JOIN prif_bwnc pb ON sp.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.enw_prif_bwnc IN ('Cyfrifeg', 'Addysg Drefol')
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc sp ON p.id_prifysgol = sp.id_prifysgol JOIN prif_bwnc pb ON sp.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.enw_prif_bwnc IN ('Cyfrifeg', 'Addysg Drefol') GROUP BY p.id_prifysgol HAVING COUNT(DISTINCT pb.enw_prif_bwnc) = 2
SELECT p.enw_prifysgol, sc.safle FROM prifysgol p JOIN safle_cyffredinol sc ON p.id_prifysgol = sc.id_prifysgol WHERE p.talaith = 'Wisconsin'
SELECT p.enw_prifysgol, sc.pwynt_enw_da, sc.pwynt_ymchwil, sc.pwynt_dyfynnu, sc.cyfanswm FROM prifysgol p JOIN safle_cyffredinol sc ON p.id_prifysgol = sc.id_prifysgol WHERE p.dinas LIKE '%Wisconsin%'
SELECT "enw_prifysgol" FROM "prifysgol" JOIN "safle_cyffredinol" ON "prifysgol"."id_prifysgol" = "safle_cyffredinol"."id_prifysgol" WHERE "pwynt_ymchwil" = (SELECT MAX("pwynt_ymchwil") FROM "safle_cyffredinol")
SELECT "enw_prifysgol" FROM "prifysgol" JOIN "safle_cyffredinol" ON "prifysgol"."id_prifysgol" = "safle_cyffredinol"."id_prifysgol" WHERE "pwynt_ymchwil" = (SELECT MAX("pwynt_ymchwil") FROM "safle_cyffredinol")
SELECT "enw_prifysgol" FROM "prifysgol" ORDER BY ( SELECT "pwynt_enw_da" FROM "safle_cyffredinol" WHERE "safle_cyffredinol"."id_prifysgol" = "prifysgol"."id_prifysgol" ) DESC
SELECT "enw_prifysgol" FROM "prifysgol" ORDER BY ( SELECT SUM("pwynt_enw_da") FROM "safle_cyffredinol" WHERE "safle_cyffredinol"."id_prifysgol" = "prifysgol"."id_prifysgol" ) DESC
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc sp ON p.id_prifysgol = sp.id_prifysgol JOIN prif_bwnc pb ON sp.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.enw_prif_bwnc = 'Cyfrifeg' AND sp.safle >= 3
SELECT p.enw_prifysgol FROM prifysgol p JOIN safle_prif_bwnc sp ON p.id_prifysgol = sp.id_prifysgol JOIN prif_bwnc pb ON sp.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.enw_prif_bwnc = 'Cyfrifeg' AND sp.safle >= 3
SELECT p.enw_prifysgol, p.cofrestriad FROM prifysgol p JOIN safle_cyffredinol sc ON p.id_prifysgol = sc.id_prifysgol WHERE sc.cyfanswm >= 5
SELECT SUM("cofrestriad") FROM "prifysgol" WHERE "id_prifysgol" IN (SELECT "id_prifysgol" FROM "safle_cyffredinol" WHERE "cyfanswm" >= 5)
SELECT p.enw_prifysgol, s.pwynt_dyfynnu FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol ORDER BY s.pwynt_enw_da DESC LIMIT 3
SELECT p.enw_prifysgol, s.pwynt_dyfynnu FROM prifysgol p JOIN safle_cyffredinol s ON p.id_prifysgol = s.id_prifysgol ORDER BY s.pwynt_enw_da DESC LIMIT 3
SELECT DISTINCT talaith FROM prifysgol WHERE cofrestriad < 300 GROUP BY talaith HAVING COUNT(id_prifysgol) > 2
SELECT DISTINCT talaith FROM prifysgol WHERE cofrestriad < 3000 GROUP BY talaith HAVING COUNT(id_prifysgol) > 2
SELECT f.cod, f.teitl FROM ffilmiau f WHERE f.cod NOT IN (SELECT DISTINCT ffilm FROM sinemau)
SELECT f.cod, f.teitl FROM ffilmiau f WHERE NOT EXISTS ( SELECT 1 FROM sinemau s WHERE s.ffilm = f.cod )
SELECT "teitl" FROM "ffilmiau" WHERE "gradd" = 'G'
SELECT "teitl" FROM "ffilmiau" WHERE "gradd" = 'G'
SELECT f.teitl FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm WHERE s.enw = 'Odeon'
SELECT f.teitl FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm WHERE s.enw = 'Odeon'
SELECT f.teitl, s.enw FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm
SELECT f.teitl, s.enw FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm
SELECT COUNT(*) AS nifer_ffilmiau_gradd_G FROM ffilmiau WHERE gradd = 'G'
SELECT ffilmiau.cod, ffilmiau.teitl FROM ffilmiau WHERE ffilmiau.gradd = 'G'
SELECT DISTINCT f.cod, f.teitl, f.gradd FROM ffilmiau f WHERE NOT EXISTS ( SELECT 1 FROM sinemau s WHERE s.ffilm = f.cod )
SELECT f.cod, f.teitl, f.gradd FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm
SELECT DISTINCT f.cod, f.teitl, f.gradd FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm GROUP BY f.cod HAVING COUNT(s.cod) > 1
SELECT COUNT(DISTINCT "ffilmiau"."cod") AS nifer_ffilmiau_gwahanol FROM "sinemau" JOIN "ffilmiau" ON "sinemau"."ffilm" = "ffilmiau"."cod"
SELECT DISTINCT s.enw FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod GROUP BY s.enw
SELECT DISTINCT s.enw FROM sinemau s JOIN ffilmiau f ON s.ffilm = f.cod GROUP BY s.enw
SELECT f.gradd FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm WHERE f.teitl LIKE '%Dinesydd%'
SELECT f.gradd FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm WHERE s.enw LIKE '%Dinesydd%'
SELECT DISTINCT sinemau.enw FROM sinemau JOIN ffilmiau ON sinemau.ffilm = ffilmiau.cod WHERE ffilmiau.gradd IN ('G', 'PG')
SELECT DISTINCT sinemau.enw FROM sinemau JOIN ffilmiau ON sinemau.ffilm = ffilmiau.cod WHERE ffilmiau.gradd IN ('G', 'PG')
SELECT f.teitl FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm WHERE s.enw IN ('Odeon', 'Imperial')
SELECT f.teitl FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm WHERE s.enw IN ('Odeon', 'Imperial')
SELECT f.teitl FROM ffilmiau f WHERE f.cod IN ( SELECT s.ffilm FROM sinemau s WHERE s.enw IN ('Odeon', 'Imperial') GROUP BY s.ffilm HAVING COUNT(DISTINCT s.enw) = 2 )
SELECT f.cod, f.teitl FROM ffilmiau f WHERE f.cod IN ( SELECT s.ffilm FROM sinemau s WHERE s.enw IN ('Odeon', 'Imperial') )
SELECT f.teitl FROM ffilmiau f WHERE NOT EXISTS ( SELECT 1 FROM sinemau s WHERE s.ffilm = f.cod AND s.enw = 'Odeon' )
SELECT f.teitl FROM ffilmiau f WHERE f.cod NOT IN ( SELECT s.ffilm FROM sinemau s WHERE s.enw = 'Odeon' )
SELECT f.teitl FROM ffilmiau f ORDER BY f.teitl
SELECT f.teitl FROM ffilmiau f ORDER BY f.teitl
SELECT f.cod, f.teitl, f.gradd FROM ffilmiau f ORDER BY f.gradd
SELECT "teitl" FROM "ffilmiau" ORDER BY "gradd"
SELECT sinemau.enw FROM sinemau GROUP BY sinemau.enw ORDER BY COUNT(DISTINCT sinemau.ffilm) DESC LIMIT 1
SELECT sinemau.enw FROM sinemau GROUP BY sinemau.enw ORDER BY COUNT(DISTINCT sinemau.ffilm) DESC LIMIT 1
SELECT f.teitl FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm GROUP BY f.teitl ORDER BY COUNT(s.cod) DESC LIMIT 1
SELECT f.teitl FROM ffilmiau f JOIN sinemau s ON f.cod = s.ffilm GROUP BY f.cod, f.teitl ORDER BY COUNT(s.cod) DESC LIMIT 1
SELECT gradd, COUNT(*) AS nifer_ffilmiau FROM ffilmiau GROUP BY gradd ORDER BY gradd
SELECT f.cod, f.teitl, f.gradd FROM ffilmiau f WHERE NOT EXISTS ( SELECT 1 FROM sinemau s WHERE s.ffilm = f.cod )
SELECT COUNT("cod") AS nifer_ffilmiau FROM "ffilmiau" WHERE "gradd" IS NOT NULL
SELECT "ffilmiau"."cod", "ffilmiau"."teitl", "ffilmiau"."gradd" FROM "ffilmiau" WHERE "gradd" IS NOT NULL
SELECT DISTINCT sinemau.enw FROM sinemau WHERE sinemau.cod IN ( SELECT sinemau.cod FROM sinemau GROUP BY sinemau.cod HAVING COUNT(ffilm) >= 1 )
SELECT DISTINCT sinemau.enw FROM sinemau JOIN ffilmiau ON sinemau.ffilm = ffilmiau.cod GROUP BY sinemau.enw HAVING COUNT(ffilmiau.cod) >= 1
SELECT s.enw FROM sinemau s LEFT JOIN ffilmiau f ON s.ffilm = f.cod WHERE f.cod IS NULL
SELECT s.enw FROM sinemau s LEFT JOIN ffilmiau f ON s.ffilm = f.cod WHERE f.cod IS NULL
SELECT DISTINCT sinemau.enw FROM sinemau JOIN ffilmiau ON sinemau.ffilm = ffilmiau.cod WHERE ffilmiau.gradd = 'G'
SELECT DISTINCT sinemau.enw FROM sinemau JOIN ffilmiau ON sinemau.ffilm = ffilmiau.cod WHERE ffilmiau.gradd = 'G'
SELECT "teitl" FROM "ffilmiau"
SELECT DISTINCT "teitl" FROM "ffilmiau"
SELECT DISTINCT "gradd" FROM "ffilmiau"
SELECT DISTINCT "gradd" FROM "ffilmiau"
SELECT f.cod, f.teitl FROM ffilmiau f WHERE f.gradd IS NULL
SELECT f.cod, f.teitl FROM ffilmiau f LEFT JOIN sinemau s ON f.cod = s.ffilm WHERE f.gradd IS NULL
SELECT f.cod, f.teitl FROM ffilmiau f WHERE NOT EXISTS ( SELECT 1 FROM sinemau s WHERE s.ffilm = f.cod )
SELECT f.cod, f.teitl FROM ffilmiau f WHERE NOT EXISTS ( SELECT 1 FROM sinemau s WHERE s.ffilm = f.cod )
SELECT cleient.enw FROM pecyn JOIN cleient ON pecyn.derbynnydd = cleient.rhif_cyfrif WHERE pecyn.pwysau = (SELECT MAX(pwysau) FROM pecyn)
SELECT cleient.enw FROM cleient JOIN pecyn ON cleient.rhif_cyfrif = pecyn.derbynnydd WHERE pecyn.pwysau = (SELECT MAX(pwysau) FROM pecyn)
SELECT SUM(pwysau) FROM pecyn WHERE anfonwr = ( SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong' )
SELECT SUM(pwysau) FROM pecyn WHERE anfonwr IN ( SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong' )
SELECT "swydd" FROM "gweithiwr" WHERE "enw" = 'Amy Wong'
SELECT "swydd" FROM "gweithiwr" WHERE "enw" = 'Amy Wong'
SELECT gweithiwr.cyflog, gweithiwr.swydd FROM gweithiwr WHERE gweithiwr.enw = 'Turanga Leela'
SELECT gweithiwr.cyflog, gweithiwr.swydd FROM gweithiwr WHERE gweithiwr.enw = 'Turanga Leela'
SELECT AVG("cyflog") FROM "gweithiwr" WHERE "swydd" = 'intern'
SELECT AVG("cyflog") FROM "gweithiwr" WHERE "swydd" = 'intern'
SELECT "lefel" FROM "a_chliriad" WHERE "gweithiwr" IN (SELECT "id_gweithiwr" FROM "gweithiwr" WHERE "swydd" = 'Meddyg')
SELECT "lefel" FROM "a_chliriad" JOIN "gweithiwr" ON "a_chliriad"."gweithiwr" = "gweithiwr"."id_gweithiwr" WHERE "gweithiwr"."swydd" = 'Meddyg'
SELECT pecyn.rhif_pecyn FROM pecyn JOIN cleient ON pecyn.anfonwr = cleient.rhif_cyfrif WHERE cleient.enw = 'Leo Wong'
SELECT COUNT(p.rhif_pecyn) FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE c.enw = 'Leo Wong'
SELECT DISTINCT p.rhif_pecyn FROM pecyn p JOIN cleient c ON p.derbynnydd = c.rhif_cyfrif WHERE c.enw = 'Leo Wong'
SELECT DISTINCT p.rhif_pecyn FROM pecyn p JOIN cleient c ON p.derbynnydd = c.rhif_cyfrif WHERE c.enw = 'Leo Wong'
SELECT p.* FROM pecyn p JOIN cleient c_anfonwr ON p.anfonwr = c_anfonwr.rhif_cyfrif JOIN cleient c_derbynnydd ON p.derbynnydd = c_derbynnydd.rhif_cyfrif JOIN gweithiwr gw ON p.llwyth = (SELECT llwyth.rheolwr FROM llwyth WHERE llwyth.id_llwyth = p.llwyth) WHERE gw.enw = 'Leo Wong'
SELECT DISTINCT p.rhif_pecyn FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif OR p.derbynnydd = c.rhif_cyfrif JOIN gweithiwr gw ON gw.id_gweithiwr = (SELECT rheolwr FROM llwyth WHERE id_llwyth = p.llwyth) WHERE gw.enw = 'Leo Wong'
SELECT COUNT(pecyn.rhif_pecyn) FROM pecyn JOIN cleient AS anfonwr ON pecyn.anfonwr = anfonwr.rhif_cyfrif JOIN cleient AS derbynnydd ON pecyn.derbynnydd = derbynnydd.rhif_cyfrif WHERE anfonwr.enw = 'Ogden Wernstrom' AND derbynnydd.enw = 'Leo Wong'
SELECT COUNT("pecyn"."llwyth") AS nifer_pecynnau FROM "pecyn" JOIN "cleient" AS anfonwr ON "pecyn"."anfonwr" = anfonwr."rhif_cyfrif" JOIN "cleient" AS derbynnydd ON "pecyn"."derbynnydd" = derbynnydd."rhif_cyfrif" WHERE anfonwr."enw" = 'Ogden Wernstrom' AND derbynnydd."enw" = 'Leo Wong'
SELECT p.cynnwys FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE c.enw = 'John Zoidfarb'
SELECT p.cynnwys FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif WHERE c.enw = 'John Zoidfarb'
SELECT pecyn.rhif_pecyn, pecyn.pwysau FROM pecyn JOIN cleient ON pecyn.anfonwr = cleient.rhif_cyfrif WHERE cleient.enw LIKE '%John%' ORDER BY pecyn.pwysau DESC LIMIT 1
SELECT pecyn.rhif_pecyn, pecyn.pwysau FROM pecyn JOIN cleient ON pecyn.anfonwr = cleient.rhif_cyfrif WHERE cleient.enw LIKE 'John%' ORDER BY pecyn.pwysau DESC LIMIT 1
SELECT pecyn.rhif_pecyn, pecyn.pwysau FROM pecyn ORDER BY pecyn.pwysau DESC LIMIT 3
SELECT pecyn.rhif_pecyn, pecyn.pwysau FROM pecyn ORDER BY pecyn.pwysau DESC LIMIT 3
SELECT cleient.enw, COUNT(pecyn.rhif_pecyn) AS nifer_pecynnau FROM cleient JOIN pecyn ON cleient.rhif_cyfrif = pecyn.anfonwr GROUP BY cleient.enw ORDER BY nifer_pecynnau DESC LIMIT 1
SELECT cleient.enw, COUNT(pecyn.rhif_pecyn) AS nifer_pecynnau FROM cleient JOIN pecyn ON cleient.rhif_cyfrif = pecyn.anfonwr GROUP BY cleient.enw ORDER BY nifer_pecynnau DESC LIMIT 1
SELECT cleient.enw, COUNT(pecyn.rhif_pecyn) AS nifer_pecynnau FROM cleient LEFT JOIN pecyn ON cleient.rhif_cyfrif = pecyn.derbynnydd GROUP BY cleient.enw ORDER BY nifer_pecynnau ASC LIMIT 1
SELECT derbynnydd, COUNT(*) AS nifer_pecynnau FROM pecyn GROUP BY derbynnydd ORDER BY nifer_pecynnau ASC LIMIT 1
SELECT DISTINCT c.enw FROM cleient c JOIN pecyn p ON c.rhif_cyfrif = p.anfonwr GROUP BY c.enw HAVING COUNT(p.llwyth) > 1
SELECT c.enw FROM cleient c WHERE c.rhif_cyfrif IN ( SELECT DISTINCT anfonwr FROM pecyn GROUP BY anfonwr HAVING COUNT(*) > 1 )
SELECT p.cyfesurynnau FROM planed p WHERE p.enw = 'Mars'
SELECT cyfesurynnau FROM planed WHERE enw = 'Mars'
SELECT enw, cyfesurynnau FROM planed ORDER BY enw COLLATE NOCASE
SELECT enw, cyfesurynnau FROM planed ORDER BY enw
SELECT "id_llwyth" FROM "llwyth" WHERE "rheolwr" IN ( SELECT "id_gweithiwr" FROM "gweithiwr" WHERE "enw" = 'Phillip J. Fry' )
SELECT llwyth.id_llwyth FROM llwyth JOIN gweithiwr ON llwyth.rheolwr = gweithiwr.id_gweithiwr WHERE gweithiwr.enw = 'Phillip J Fry'
SELECT DISTINCT dyddiad FROM llwyth ORDER BY dyddiad
SELECT "dyddiad" FROM "llwyth"
SELECT "id_llwyth" FROM "llwyth" WHERE "planed" = ( SELECT "id_planed" FROM "planed" WHERE "enw" = 'Mars' )
SELECT id_llwyth FROM llwyth WHERE planed = (SELECT id_planed FROM planed WHERE enw = 'Mars')
SELECT "id_llwyth" FROM "llwyth" WHERE "planed" IN ( SELECT "id_planed" FROM "planed" WHERE "enw" = 'Mars' ) AND "rheolwr" IN ( SELECT "id_gweithiwr" FROM "gweithiwr" WHERE "enw" = 'Turanga Leela' )
SELECT llwyth.id_llwyth FROM llwyth JOIN gweithiwr ON llwyth.rheolwr = gweithiwr.id_gweithiwr WHERE gweithiwr.enw = 'Turanga Leela' AND planed.enw = 'Mars'
SELECT "id_llwyth" FROM "llwyth" WHERE "planed" IN ( SELECT "id_planed" FROM "planed" WHERE "enw" = 'Mars' ) OR "rheolwr" IN ( SELECT "id_gweithiwr" FROM "gweithiwr" WHERE "enw" = 'Turanga Leela' )
SELECT llwyth.id_llwyth FROM llwyth JOIN gweithiwr ON llwyth.rheolwr = gweithiwr.id_gweithiwr WHERE gweithiwr.enw = 'Turanga Leela' AND llwyth.planed IN ( SELECT id_planed FROM planed WHERE enw = 'Mars' )
SELECT p.enw AS enw_planed, COUNT(l.id_llwyth) AS cyfanswm_llwythi FROM planed p JOIN llwyth l ON p.id_planed = l.planed GROUP BY p.id_planed, p.enw ORDER BY p.enw
SELECT planed, COUNT(*) AS nifer_lwythi FROM llwyth GROUP BY planed
SELECT planed.enw FROM planed JOIN llwyth ON planed.id_planed = llwyth.planed GROUP BY planed.id_planed, planed.enw ORDER BY COUNT(llwyth.id_llwyth) DESC LIMIT 1
SELECT planed.enw FROM planed JOIN llwyth ON planed.id_planed = llwyth.planed GROUP BY planed.id_planed ORDER BY COUNT(*) DESC LIMIT 1
SELECT gweithiwr.enw AS rheolwr_enw, COUNT(llwyth.id_llwyth) AS nifer_llwythi FROM gweithiwr LEFT JOIN llwyth ON gweithiwr.id_gweithiwr = llwyth.rheolwr GROUP BY gweithiwr.id_gweithiwr, gweithiwr.enw ORDER BY gweithiwr.enw
SELECT COUNT(*) AS nifer_llwythi, gweithiwr.enw AS enw_rheolwr FROM llwyth JOIN gweithiwr ON llwyth.rheolwr = gweithiwr.id_gweithiwr GROUP BY gweithiwr.enw
SELECT SUM(pwysau) FROM pecyn JOIN llwyth ON pecyn.llwyth = llwyth.id_llwyth WHERE llwyth.dyddiad = '2023-03-20 00:00:00'
SELECT SUM(p.pwysau) FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth WHERE l.dyddiad = '2023-03-20 00:00:00' AND l.planed = ( SELECT id_planed FROM planed WHERE enw = 'Mars' )
SELECT p.enw AS enw_planed, COALESCE(SUM(pecyn.pwysau), 0) AS cyfanswm_pwysau FROM planed p LEFT JOIN llwyth l ON p.id_planed = l.planed LEFT JOIN pecyn ON l.id_llwyth = pecyn.llwyth GROUP BY p.enw
SELECT p.enw AS enw_planed, COALESCE(SUM(pecyn.pwysau), 0) AS cyfanswm_pwysau FROM planed p LEFT JOIN llwyth l ON p.id_planed = l.planed LEFT JOIN pecyn ON l.id_llwyth = pecyn.llwyth GROUP BY p.enw
SELECT p.enw FROM planed p JOIN llwyth l ON p.id_planed = l.planed JOIN pecyn pe ON l.id_llwyth = pe.llwyth WHERE p.id_planed IN ( SELECT planed FROM llwyth JOIN pecyn ON llwyth.id_llwyth = pecyn.llwyth GROUP BY planed HAVING SUM(pwysau) > 30 )
SELECT p.enw FROM planed p WHERE p.id_planed IN ( SELECT llwyth.planed FROM llwyth JOIN pecyn ON llwyth.id_llwyth = pecyn.llwyth GROUP BY llwyth.planed HAVING SUM(pecyn.pwysau) > 30 )
SELECT pecyn.rhif_pecyn FROM pecyn JOIN llwyth ON pecyn.llwyth = llwyth.id_llwyth JOIN planed ON llwyth.planed = planed.id_planed JOIN gweithiwr ON llwyth.rheolwr = gweithiwr.id_gweithiwr WHERE planed.enw = 'Omicron Persei 8' AND gweithiwr.enw = 'Zapp Brannigan'
SELECT COUNT("pecyn"."llwyth") AS rhif_pecynnau FROM "pecyn" JOIN "llwyth" ON "pecyn"."llwyth" = "llwyth"."id_llwyth" JOIN "planed" ON "llwyth"."planed" = "planed"."id_planed" WHERE "anfonwr" = ( SELECT "rhif_cyfrif" FROM "cleient" WHERE "enw" = 'Zapp Brannigan' ) AND "planed"."enw" = 'Omicron Persei 8'
SELECT DISTINCT p."rhif_pecyn" FROM "pecyn" p JOIN "llwyth" l ON p."llwyth" = l."id_llwyth" JOIN "planed" pl ON l."planed" = pl."id_planed" WHERE pl."enw" = 'Omicron Persei 8' OR p."anfonwr" IN ( SELECT "rhif_cyfrif" FROM "cleient" WHERE "enw" = 'Zapp Brannigan' )
SELECT COUNT(DISTINCT p."llwyth") AS rhif_pecynnau FROM "pecyn" p JOIN "llwyth" l ON p."llwyth" = l."id_llwyth" JOIN "planed" pl ON l."planed" = pl."id_planed" WHERE pl."enw" = 'Omicron Persei 8' OR p."anfonwr" IN ( SELECT "rhif_cyfrif" FROM "cleient" WHERE "enw" = 'Zapp Brannigan' )
SELECT pecyn.rhif_pecyn, pecyn.pwysau FROM pecyn WHERE pecyn.pwysau BETWEEN 10 AND 30
SELECT pecyn.rhif_pecyn, pecyn.pwysau FROM pecyn WHERE pecyn.rhif_pecyn BETWEEN 10 AND 30
SELECT gweithiwr.enw FROM gweithiwr WHERE id_gweithiwr NOT IN ( SELECT DISTINCT gweithiwr FROM a_chliriad WHERE planed IN ( SELECT id_planed FROM planed WHERE enw = 'Mars' ) )
SELECT gweithiwr.enw FROM gweithiwr WHERE id_gweithiwr NOT IN ( SELECT DISTINCT gweithiwr FROM a_chliriad WHERE planed IN ( SELECT id_planed FROM planed WHERE enw = 'Mars' ) )
SELECT gweithiwr.enw FROM a_chliriad JOIN planed ON a_chliriad.planed = planed.id_planed WHERE planed.enw = 'Omega III'
SELECT gweithiwr.enw FROM a_chliriad JOIN planed ON a_chliriad.planed = planed.id_planed JOIN gweithiwr ON a_chliriad.gweithiwr = gweithiwr.id_gweithiwr WHERE planed.enw = 'Omega III'
SELECT DISTINCT p.enw FROM planed p JOIN a_chliriad c ON p.id_planed = c.planed WHERE c.planed IN ( SELECT planed FROM a_chliriad GROUP BY planed HAVING COUNT(gweithiwr) = 1 )
SELECT DISTINCT p.enw FROM planed p JOIN a_chliriad c ON p.id_planed = c.planed WHERE c.gweithiwr IN ( SELECT gweithiwr FROM a_chliriad GROUP BY gweithiwr HAVING COUNT(*) = 1 )
SELECT "enw" FROM "gweithiwr" WHERE "cyflog" BETWEEN 5000 AND 10000
SELECT "enw" FROM "gweithiwr" WHERE "cyflog" BETWEEN 5000 AND 10000
SELECT "gweithiwr"."enw" FROM "gweithiwr" WHERE "cyflog" > (SELECT AVG("cyflog") FROM "gweithiwr") OR "cyflog" > 5000
SELECT "enw" FROM "gweithiwr" WHERE "cyflog" > (SELECT AVG("cyflog") FROM "gweithiwr") OR "cyflog" > 5000
SELECT COUNT(gweithiwr.id_gweithiwr) AS nifer_gweithwyr FROM gweithiwr WHERE id_gweithiwr NOT IN ( SELECT DISTINCT gweithiwr FROM a_chliriad WHERE planed IN ( SELECT id_planed FROM planed WHERE enw = 'Mars' ) )
SELECT COUNT(gweithiwr.id_gweithiwr) AS nifer_gweithwyr FROM gweithiwr WHERE id_gweithiwr NOT IN ( SELECT DISTINCT gweithiwr FROM a_chliriad WHERE planed IN ( SELECT id_planed FROM planed WHERE enw = 'Mars' ) )
SELECT COUNT(*) AS nifer_gemau FROM "gem"
SELECT COUNT(*) AS cyfradd_gemau FROM "gem"
SELECT teitl, datblygwyr FROM gem ORDER BY unedau_a_werthwyd_mewn_miliynau DESC
SELECT g.teitl, g.datblygwyr, g.unedau_a_werthwyd_mewn_miliynau FROM gem g ORDER BY g.unedau_a_werthwyd_mewn_miliynau DESC
SELECT AVG("unedau_a_werthwyd_mewn_miliynau") FROM "gem" WHERE "masnachfraint" != 'Nintendo'
SELECT AVG("unedau_a_werthwyd_mewn_miliynau") FROM "gem" WHERE "masnachfraint" = 'Nintendo'
SELECT "enw_platfform", "ardal_farchnad" FROM "platfform"
SELECT "enw_platfform", "ardal_farchnad" FROM "platfform"
SELECT "enw_platfform", "id_platfform" FROM "platfform" WHERE "safle_lawrlwytho" = 1
SELECT "enw_platfform", "id_platfform" FROM "platfform" WHERE "safle_lawrlwytho" = 1
SELECT MIN("safle_lawrlwytho") AS gwerth_isaf, MAX("safle_lawrlwytho") AS gwerth_uchaf FROM "platfform"
SELECT MIN("safle_flwyddyn") AS safle_isaf, MAX("safle_flwyddyn") AS safle_uchaf FROM "chwaraewr"
SELECT COUNT(*) AS nifer_chwaraewyr FROM chwaraewr WHERE safler_flwyddyn < 3
SELECT COUNT(*) AS nifer_chwaraewyr FROM chwaraewr WHERE safler_flwyddyn = 3
SELECT "enw_chwaraewr" FROM "chwaraewr" ORDER BY "enw_chwaraewr" ASC
SELECT DISTINCT c.enw_chwaraewr FROM chwaraewr c ORDER BY c.enw_chwaraewr
SELECT c.enw_chwaraewr, c.coleg FROM chwaraewr c ORDER BY c.safle_flwyddyn DESC
SELECT c.enw_chwaraewr, c.coleg FROM chwaraewr c ORDER BY c.safler_flwyddyn ASC
SELECT c.enw_chwaraewr, c.safle FROM chwaraewr_gem cg JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr JOIN gem g ON cg.id_gem = g.id_gem WHERE g.teitl = 'Byd Super Mario'
SELECT c.enw_chwaraewr, c.safle FROM chwaraewr_gem cg JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr JOIN gem g ON cg.id_gem = g.id_gem WHERE g.teitl = 'Byd Super Mario'
SELECT DISTINCT g.datblygwyr FROM gem g JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.coleg = 'Auburn'
SELECT DISTINCT g.datblygwyr FROM gem g JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.coleg = 'Auburn'
SELECT AVG("unedau_a_werthwyd_mewn_miliynau") FROM "gem" WHERE "id_gem" IN ( SELECT "id_gem" FROM "chwaraewr_gem" WHERE "id_chwaraewr" IN ( SELECT "id_chwaraewr" FROM "chwaraewr" WHERE "safle" = 'Gard' ) )
SELECT AVG("unedau_a_werthwyd_mewn_miliynau") FROM "gem" WHERE "id_gem" IN ( SELECT "id_gem" FROM "chwaraewr_gem" WHERE "id_chwaraewr" IN ( SELECT "id_chwaraewr" FROM "chwaraewr" WHERE "safle" = 'Gard' ) )
SELECT g.teitl, p.enw_platfform FROM gem g JOIN platfform p ON g.id_platfform = p.id_platfform
SELECT g.teitl, p.enw_platfform FROM gem g JOIN platfform p ON g.id_platfform = p.id_platfform
SELECT DISTINCT g.teitl FROM gem g JOIN platfform p ON g.id_platfform = p.id_platfform WHERE p.ardal_farchnad IN ('Asia', 'UDA')
SELECT DISTINCT g.teitl FROM gem g JOIN platfform p ON g.id_platfform = p.id_platfform WHERE p.ardal_farchnad IN ('Asia', 'UDA')
SELECT masnachfraint, COUNT(*) AS nifer_gemau FROM gem GROUP BY masnachfraint
SELECT "masnachfraint", COUNT(*) AS "nifer_gemau" FROM "gem" GROUP BY "masnachfraint"
SELECT masnachfraint FROM gem GROUP BY masnachfraint ORDER BY COUNT(*) DESC LIMIT 1
SELECT masnachfraint, COUNT(*) AS nifer_gemau FROM gem GROUP BY masnachfraint ORDER BY nifer_gemau DESC LIMIT 1
SELECT DISTINCT masnachfraint FROM gem GROUP BY masnachfraint HAVING COUNT(*) >= 2
SELECT DISTINCT masnachfraint FROM gem GROUP BY masnachfraint HAVING COUNT(*) >= 2
SELECT c.enw_chwaraewr FROM chwaraewr c WHERE c.id_chwaraewr NOT IN ( SELECT id_chwaraewr FROM chwaraewr_gem )
SELECT c.enw_chwaraewr FROM chwaraewr c WHERE c.id_chwaraewr NOT IN ( SELECT id_chwaraewr FROM chwaraewr_gem )
SELECT DISTINCT g.teitl FROM gem g JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.coleg IN ('Oklahoma', 'Auburn')
SELECT DISTINCT g.teitl FROM gem g JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.coleg IN ('Oklahoma', 'Auburn')
SELECT DISTINCT masnachfraint FROM gem
SELECT DISTINCT masnachfraint FROM gem
SELECT g.teitl FROM gem g WHERE g.id_gem NOT IN ( SELECT cg.id_gem FROM chwaraewr_gem cg JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.safle = 'Gard' )
SELECT g.teitl FROM gem g WHERE g.id_gem NOT IN ( SELECT cg.id_gem FROM chwaraewr_gem cg JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.safle = 'Gard' )
SELECT "enw" FROM "gwasg" ORDER BY "elw_blynyddol_biliwn" DESC
SELECT "enw" FROM "gwasg" ORDER BY "elw_blynyddol_biliwn" DESC
SELECT g.enw FROM gwasg g WHERE g.elw_blynyddol_biliwn > 15 OR g.elw_misol_biliwn > 1
SELECT "gwasg"."enw" FROM "gwasg" WHERE "elw_blynyddol_biliwn" > 15 OR "elw_misol_biliwn" > 1
SELECT AVG(g.elw_blynyddol_biliwn) AS elw_gyfartalog, MAX(g.elw_blynyddol_biliwn) AS elw_uchaf FROM gwasg g
SELECT g.id_gwasg, g.enw, AVG(l.swm_gwerthiant) AS elw_blynyddol_gyfartalog, MAX(l.swm_gwerthiant) AS elw_blynyddol_uchaf FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg GROUP BY g.id_gwasg, g.enw ORDER BY g.id_gwasg
SELECT gwasg.enw FROM gwasg ORDER BY gwasg.elw_misol_biliwn DESC LIMIT 1
SELECT "enw" FROM "gwasg" ORDER BY "elw_misol_biliwn" DESC LIMIT 1
SELECT gwasg.enw FROM gwasg WHERE elw_misol_biliwn = (SELECT MAX(elw_misol_biliwn) FROM gwasg) OR elw_misol_biliwn = (SELECT MIN(elw_misol_biliwn) FROM gwasg)
SELECT gwasg.enw FROM gwasg WHERE elw_misol_biliwn = (SELECT MAX(elw_misol_biliwn) FROM gwasg) OR elw_misol_biliwn = (SELECT MIN(elw_misol_biliwn) FROM gwasg)
SELECT "enw", "oedran" FROM "awdur" WHERE "oedran" < 30
SELECT COUNT(*) FROM awdur WHERE oedran < 30
SELECT AVG("oedran") AS oedran_cyfartalog FROM "awdur" GROUP BY "rhyw"
SELECT "rhyw", AVG("oedran") AS "oedran_cyfartalog" FROM "awdur" GROUP BY "rhyw"
SELECT COUNT(DISTINCT a.id_awdur) AS nifer_awduron FROM awdur a WHERE a.oedran > 30
SELECT awdur.enw, awdur.oedran, awdur.rhyw FROM awdur WHERE awdur.oedran > 30
SELECT "teitl", "dyddiad_rhyddhau" FROM "llyfr" ORDER BY "dyddiad_rhyddhau" DESC
SELECT teitl FROM llyfr ORDER BY dyddiad_rhyddhau DESC
SELECT cyfres_lyfrau, COUNT(*) AS nifer_lyfrau FROM llyfr GROUP BY cyfres_lyfrau ORDER BY cyfres_lyfrau
SELECT cyfres_lyfrau, COUNT(*) AS faint_lyfrau FROM llyfr GROUP BY cyfres_lyfrau
SELECT l.teitl, l.dyddiad_rhyddhau FROM llyfr l ORDER BY l.swm_gwerthiant DESC LIMIT 5
SELECT l.teitl, l.dyddiad_rhyddhau FROM llyfr l ORDER BY l.swm_gwerthiant DESC LIMIT 5
SELECT DISTINCT l.cyfres_lyfrau FROM llyfr l JOIN (SELECT id_llyfr FROM llyfr WHERE swm_gwerthiant = '>1000') a ON l.id_llyfr = a.id_llyfr JOIN (SELECT id_llyfr FROM llyfr WHERE swm_gwerthiant = '<500') b ON l.id_llyfr = b.id_llyfr
SELECT DISTINCT cyfres_lyfrau FROM llyfr WHERE swm_gwerthiant = '>1000' OR swm_gwerthiant = '<500' GROUP BY cyfres_lyfrau HAVING COUNT(*) > 1
SELECT DISTINCT a.enw FROM awdur a JOIN llyfr l ON a.id_awdur = l.id_awdur WHERE l.cyfres_lyfrau IN ('MM', 'LT')
SELECT DISTINCT a.enw FROM llyfr l JOIN awdur a ON l.id_awdur = a.id_awdur WHERE l.cyfres_lyfrau IN ('MM', 'LT')
SELECT a.id_awdur, a.enw, a.oedran FROM awdur a WHERE a.id_awdur NOT IN ( SELECT DISTINCT id_awdur FROM llyfr )
SELECT awdur.enw FROM awdur WHERE id_awdur NOT IN ( SELECT DISTINCT id_awdur FROM llyfr )
SELECT "awdur"."enw" FROM "awdur" WHERE "id_awdur" IN ( SELECT "id_awdur" FROM "llyfr" GROUP BY "id_awdur" HAVING COUNT(*) > 1 )
SELECT DISTINCT a."enw" FROM "awdur" a WHERE a."id_awdur" IN ( SELECT "id_awdur" FROM "llyfr" GROUP BY "id_awdur" HAVING COUNT(*) > 1 )
SELECT l.teitl, a.enw, g.enw FROM llyfr l JOIN awdur a ON l.id_awdur = a.id_awdur JOIN gwasg g ON l.id_gwasg = g.id_gwasg ORDER BY l.swm_gwerthiant DESC LIMIT 3
SELECT l.teitl, a.enw AS enw_awdur, g.enw AS enw_gwasg FROM llyfr l JOIN awdur a ON l.id_awdur = a.id_awdur JOIN gwasg g ON l.id_gwasg = g.id_gwasg ORDER BY l.swm_gwerthiant DESC LIMIT 3
SELECT gwasg.enw, COALESCE(SUM(llyfr.swm_gwerthiant), 0) AS cyfanswm_swm_gwerthiant FROM gwasg LEFT JOIN llyfr ON gwasg.id_gwasg = llyfr.id_gwasg GROUP BY gwasg.enw ORDER BY gwasg.enw
SELECT gwasg.enw, COALESCE(SUM(llyfr.swm_gwerthiant), 0) AS cyfanswm_swm_gwerthiant FROM gwasg LEFT JOIN llyfr ON gwasg.id_gwasg = llyfr.id_gwasg GROUP BY gwasg.enw
SELECT g.enw, COUNT(l.id_llyfr) AS nifer_lyfrau, SUM(CASE WHEN l.swm_gwerthiant > 1000 THEN 1 ELSE 0 END) AS nifer_gwerthiant_mwy_na_1000 FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg GROUP BY g.enw HAVING SUM(CASE WHEN l.swm_gwerthiant > 1000 THEN 1 ELSE 0 END) > 0
SELECT g.enw, COUNT(l.id_llyfr) AS nifer_lyfrau FROM gwasg g LEFT JOIN llyfr l ON g.id_gwasg = l.id_gwasg WHERE l.swm_gwerthiant > '1000' GROUP BY g.id_gwasg, g.enw HAVING COUNT(l.id_llyfr) > 0
SELECT awdur.enw FROM llyfr JOIN awdur ON llyfr.id_awdur = awdur.id_awdur WHERE llyfr.swm_gwerthiant = (SELECT MAX(swm_gwerthiant) FROM llyfr)
SELECT awdur.enw FROM llyfr JOIN awdur ON llyfr.id_awdur = awdur.id_awdur WHERE llyfr.swm_gwerthiant = (SELECT MAX(swm_gwerthiant) FROM llyfr)
SELECT awdur.enw, awdur.rhyw FROM awdur JOIN llyfr ON awdur.id_awdur = llyfr.id_awdur GROUP BY awdur.id_awdur, awdur.enw, awdur.rhyw ORDER BY COUNT(llyfr.id_llyfr) DESC LIMIT 1
SELECT awdur.enw, awdur.rhyw FROM awdur JOIN llyfr ON awdur.id_awdur = llyfr.id_awdur GROUP BY awdur.id_awdur, awdur.enw, awdur.rhyw ORDER BY COUNT(llyfr.id_llyfr) DESC LIMIT 1
SELECT a.enw FROM awdur a WHERE NOT EXISTS ( SELECT 1 FROM llyfr l JOIN gwasg g ON l.id_gwasg = g.id_gwasg WHERE l.id_awdur = a.id_awdur AND g.enw = 'Accor' )
SELECT a.enw FROM awdur a WHERE NOT EXISTS ( SELECT 1 FROM llyfr l JOIN gwasg g ON l.id_gwasg = g.id_gwasg WHERE l.id_awdur = a.id_awdur AND g.enw = 'Accor' )
SELECT g.enw, g.elw_blynyddol_biliwn FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg GROUP BY g.id_gwasg HAVING COUNT(l.id_llyfr) > 1
SELECT g.enw, g.elw_blynyddol_biliwn FROM gwasg g WHERE g.id_gwasg IN ( SELECT id_gwasg FROM llyfr GROUP BY id_gwasg HAVING COUNT(id_llyfr) > 1 )
SELECT COUNT(DISTINCT enw_awdur) AS faint_awduron FROM awduron
SELECT DISTINCT enw_awdur FROM awduron
SELECT enw_awdur, manylion_eraill FROM awduron
SELECT manylion_eraill FROM awduron WHERE enw_awdur = 'Addison Denesik'
SELECT COUNT(*) AS nifer_dogfennau FROM dogfennau
SELECT a.enw_awdur FROM dogfennau a WHERE a.id_dogfen = 4
SELECT a.enw_awdur FROM dogfennau d JOIN awduron a ON d.enw_awdur = a.enw_awdur WHERE d.enw_dogfen = 'Teithio i Frasil'
SELECT COUNT(*) AS nifer_ddogfennau FROM dogfennau WHERE enw_awdur = 'Era Kerluke'
SELECT d.enw_dogfen, d.disgrifiad_dogfen FROM dogfennau d
SELECT id_dogfen, enw_dogfen FROM dogfennau WHERE enw_awdur = 'Bianka Cummings'
SELECT awduron.enw_awdur, awduron.manylion_eraill FROM dogfennau JOIN awduron ON dogfennau.enw_awdur = awduron.enw_awdur WHERE dogfennau.enw_dogfen = 'Teithio i Tsieina'
SELECT awduron.enw_awdur, COUNT(dogfennau.id_dogfen) AS nifer_dogfennau FROM awduron LEFT JOIN dogfennau ON awduron.enw_awdur = dogfennau.enw_awdur GROUP BY awduron.enw_awdur
SELECT awdur.enw_awdur FROM dogfennau JOIN awduron ON dogfennau.enw_awdur = awduron.enw_awdur GROUP BY awdur.enw_awdur ORDER BY COUNT(dogfennau.id_dogfen) DESC LIMIT 1
SELECT DISTINCT awduron.enw_awdur FROM dogfennau JOIN awduron ON dogfennau.enw_awdur = awduron.enw_awdur GROUP BY awduron.enw_awdur HAVING COUNT(dogfennau.id_dogfen) >= 2
SELECT COUNT(*) AS nifer_prosesau_busnes FROM prosesau_busnes
SELECT p.id_proses_nesaf, p.enw_proses, p.disgrifiad_proses FROM prosesau_busnes p WHERE p.id_proses = 9
SELECT enw_proses FROM prosesau_busnes WHERE id_proses = (SELECT id_proses_nesaf FROM prosesau_busnes WHERE id_proses = 9)
SELECT COUNT(DISTINCT "cod_canlyniad_proses") AS nifer_canlyniadau_proses FROM "prosesau_dogfennau"
SELECT "cod_canlyniad_proses", "disgrifiad_canlyniad_proses" FROM "canlyniadau_proses" ORDER BY "cod_canlyniad_proses"
SELECT disgrifiad_canlyniad_proses FROM canlyniadau_proses WHERE cod_canlyniad_proses = 'gweithio'
SELECT COUNT(DISTINCT cod_statws_proses) AS nifer_statysau_proses FROM statws_proses
SELECT cod_statws_proses, disgrifiad_statws_proses FROM statws_proses
SELECT disgrifiad_statws_proses FROM statws_proses WHERE cod_statws_proses = 'ct'
SELECT COUNT(*) AS "nifer_staff" FROM staff
SELECT id_staff, manylion_staff FROM staff
SELECT s.manylion_staff FROM staff WHERE id_staff = 100
SELECT COUNT(DISTINCT "cod_rol_staff") AS nifer_rolau_staff FROM "rolau_staff_cyfeirio"
SELECT "cod_rol_staff", "disgrifiad_rol_staff" FROM "rolau_staff_cyfeirio"
SELECT disgrifiad_rol_staff FROM rolau_staff_cyfeirio WHERE cod_rol_staff = 'HR'
SELECT COUNT("id_dogfen") AS faint_ddogfennau FROM "prosesau_dogfennau" pd JOIN "prosesau_busnes" p ON pd."id_proses" = p."id_proses"
SELECT DISTINCT p.id_proses FROM prosesau_busnes p JOIN prosesau_dogfennau pd ON p.id_proses = pd.id_proses
SELECT id_dogfen FROM dogfennau WHERE id_dogfen NOT IN ( SELECT id_dogfen FROM prosesau_dogfennau )
SELECT id_proses FROM prosesau_busnes WHERE id_proses NOT IN (SELECT DISTINCT id_proses FROM prosesau_dogfennau)
SELECT c.disgrifiad_canlyniad_proses AS disgrifiad_canlyniad, s.disgrifiad_statws_proses AS disgrifiad_statws FROM prosesau_dogfennau pd JOIN canlyniadau_proses c ON pd.cod_canlyniad_proses = c.cod_canlyniad_proses JOIN statws_proses s ON pd.cod_statws_proses = s.cod_statws_proses WHERE pd.id_dogfen = 0
SELECT p.enw_proses FROM prosesau_busnes p JOIN prosesau_dogfennau pd ON p.id_proses = pd.id_proses JOIN dogfennau d ON pd.id_dogfen = d.id_dogfen WHERE d.enw_dogfen = 'Teithio i Frasil'
SELECT p.id_proses AS id_proses, COUNT(d.id_dogfen) AS nifer_dogfennau FROM prosesau_busnes p LEFT JOIN prosesau_dogfennau pd ON p.id_proses = pd.id_proses GROUP BY p.id_proses ORDER BY p.id_proses
SELECT s.id_staff, s.manylion_staff FROM staff_mewn_prosesau smp JOIN staff s ON smp.id_staff = s.id_staff WHERE smp.id_dogfen = 0 AND smp.id_proses = 9
SELECT s.id_staff, COUNT(pd.id_dogfen) AS nifer_prosesau_dogfennau FROM staff s LEFT JOIN prosesau_dogfennau pd ON s.id_staff IN ( SELECT id_staff FROM staff_mewn_prosesau WHERE id_dogfen = pd.id_dogfen ) GROUP BY s.id_staff
SELECT rs.cod_rol_staff, rs.disgrifiad_rol_staff, COUNT(DISTINCT pd.id_dogfen) AS nifer_prosesau_dogfennau FROM rolau_staff_cyfeirio rs LEFT JOIN staff_mewn_prosesau smp ON rs.cod_rol_staff = smp.cod_rol_staff LEFT JOIN prosesau_dogfennau pd ON smp.id_dogfen = pd.id_dogfen AND smp.id_proses = pd.id_proses GROUP BY rs.cod_rol_staff, rs.disgrifiad_rol_staff ORDER BY rs.cod_rol_staff
SELECT DISTINCT rsc.cod_rol_staff, rsc.disgrifiad_rol_staff FROM staff_mewn_prosesau smp JOIN rolau_staff_cyfeirio rsc ON smp.cod_rol_staff = rsc.cod_rol_staff WHERE smp.id_staff = 3
SELECT COUNT(DISTINCT "id_asiantaeth") AS nifer_asiantaethau FROM "asiantaethau"
SELECT COUNT(*) AS nifer_asiantaethau FROM asiantaethau
SELECT id_asiantaeth, manylion_asiantaeth FROM asiantaethau
SELECT id_asiantaeth, manylion_asiantaeth FROM asiantaethau
SELECT COUNT(DISTINCT "id_cleient") AS nifer_cleientiaid FROM "cleientiaid"
SELECT COUNT(DISTINCT "id_cleient") AS nifer_cleientiaid FROM "cleientiaid"
SELECT "id_cleient", "manylion_cleient" FROM "cleientiaid"
SELECT "id_cleient", "manylion_cleient" FROM "cleientiaid"
SELECT a.id_asiantaeth, COUNT(c.id_cleient) AS nifer_cleientiaid FROM asiantaethau a LEFT JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth GROUP BY a.id_asiantaeth
SELECT id_asiantaeth, COUNT(DISTINCT id_cleient) AS nifer_cleientiaid FROM cleientiaid GROUP BY id_asiantaeth ORDER BY id_asiantaeth
SELECT "id_asiantaeth", "manylion_asiantaeth" FROM "asiantaethau" WHERE "id_asiantaeth" IN ( SELECT "id_asiantaeth" FROM "cleientiaid" GROUP BY "id_asiantaeth" ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT "id_asiantaeth", "manylion_asiantaeth" FROM "asiantaethau" ORDER BY (SELECT COUNT(*) FROM "cleientiaid" WHERE "cleientiaid"."id_asiantaeth" = "asiantaethau"."id_asiantaeth") DESC LIMIT 1
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a WHERE a.id_asiantaeth IN ( SELECT DISTINCT c.id_asiantaeth FROM cleientiaid c GROUP BY c.id_asiantaeth HAVING COUNT(c.id_cleient) >= 2 )
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a WHERE a.id_asiantaeth IN ( SELECT DISTINCT c.id_asiantaeth FROM cleientiaid c GROUP BY c.id_asiantaeth HAVING COUNT(c.id_cleient) >= 2 )
SELECT a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth WHERE c.manylion_cleient LIKE '%Mac%'
SELECT a.manylion_asiantaeth FROM asiantaethau a JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth WHERE c.manylion_cleient LIKE '%Mac%'
SELECT c.id_cleient, c.manylion_cleient, a.manylion_asiantaeth FROM cleientiaid c JOIN asiantaethau a ON c.id_asiantaeth = a.id_asiantaeth
SELECT c."manylion_cleient", a."manylion_asiantaeth" FROM "cleientiaid" c JOIN "asiantaethau" a ON c."id_asiantaeth" = a."id_asiantaeth"
SELECT cod_sic, COUNT(*) AS nifer_cleientiaid FROM cleientiaid GROUP BY cod_sic
SELECT cod_sic, COUNT(*) AS nifer_cleientiaid FROM cleientiaid GROUP BY cod_sic
SELECT id_cleient, manylion_cleient FROM cleientiaid WHERE cod_sic = 'Gwael'
SELECT id_cleient, manylion_cleient FROM cleientiaid WHERE cod_sic = 'Gwael'
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a WHERE EXISTS ( SELECT 1 FROM cleientiaid c WHERE c.id_asiantaeth = a.id_asiantaeth )
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a WHERE EXISTS ( SELECT 1 FROM cleientiaid c WHERE c.id_asiantaeth = a.id_asiantaeth )
SELECT a.id_asiantaeth FROM asiantaethau a WHERE NOT EXISTS ( SELECT 1 FROM cleientiaid c WHERE c.id_asiantaeth = a.id_asiantaeth )
SELECT a.id_asiantaeth FROM asiantaethau a LEFT JOIN cleientiaid c ON a.id_asiantaeth = c.id_asiantaeth WHERE c.id_cleient IS NULL
SELECT COUNT(*) AS nifer_anfonebau FROM anfonebau
SELECT COUNT(*) AS nifer_anfonebau FROM anfonebau
SELECT a.id_anfoneb, c.cod_sic, a.statws_anfoneb, a.manylion_anfoneb FROM anfonebau a JOIN cleientiaid c ON a.id_cleient = c.id_cleient
SELECT a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb FROM anfonebau a
SELECT cleientiaid.id_cleient, COUNT(anfonebau.id_anfoneb) AS nifer_anfonebau FROM cleientiaid LEFT JOIN anfonebau ON cleientiaid.id_cleient = anfonebau.id_cleient GROUP BY cleientiaid.id_cleient
SELECT id_cleient, COUNT(id_anfoneb) AS nifer_anfonebau FROM cleientiaid LEFT JOIN anfonebau ON cleientiaid.id_cleient = anfonebau.id_cleient GROUP BY id_cleient
SELECT id_cleient, manylion_cleient FROM cleientiaid ORDER BY (SELECT COUNT(*) FROM anfonebau WHERE cleientiaid.id_cleient = anfonebau.id_cleient) DESC LIMIT 1
SELECT id_cleient, manylion_cleient FROM cleientiaid WHERE id_cleient IN ( SELECT id_cleient FROM anfonebau GROUP BY id_cleient ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT DISTINCT "cleientiaid"."id_cleient" FROM "cleientiaid" JOIN "anfonebau" ON "cleientiaid"."id_cleient" = "anfonebau"."id_cleient" GROUP BY "cleientiaid"."id_cleient" HAVING COUNT("anfonebau"."id_anfoneb") >= 2
SELECT DISTINCT "id_cleient" FROM "anfonebau" GROUP BY "id_cleient" HAVING COUNT(*) >= 2
SELECT statws_anfoneb, COUNT(*) AS nifer_anfonebau FROM anfonebau GROUP BY statws_anfoneb
SELECT statws_anfoneb, COUNT(*) AS nifer_anfonebau FROM anfonebau GROUP BY statws_anfoneb
SELECT statws_anfoneb, COUNT(*) AS nifer_anfonebau FROM anfonebau GROUP BY statws_anfoneb ORDER BY nifer_anfonebau DESC LIMIT 1
SELECT statws_anfoneb FROM anfonebau GROUP BY statws_anfoneb ORDER BY COUNT(*) DESC LIMIT 1
SELECT a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb, c.id_cleient, c.manylion_cleient, ca.id_asiantaeth, ca.manylion_asiantaeth FROM anfonebau a JOIN cleientiaid c ON a.id_cleient = c.id_cleient JOIN asiantaethau ca ON c.id_asiantaeth = ca.id_asiantaeth
SELECT a.statws_anfoneb, a.manylion_anfoneb, c.id_cleient AS id_cleient, c.manylion_cleient AS manylion_cleient, ca.id_asiantaeth AS id_asiantaeth, ca.manylion_asiantaeth AS manylion_asiantaeth FROM anfonebau a JOIN cleientiaid c ON a.id_cleient = c.id_cleient JOIN asiantaethau ca ON c.id_asiantaeth = ca.id_asiantaeth
SELECT DISTINCT math_cyfarfod, manylion_eraill FROM cyfarfodydd
SELECT DISTINCT "math_cyfarfod", "manylion_eraill" FROM "cyfarfodydd"
SELECT "canlyniad_cyfarfod", "pwrpas_cyfarfod" FROM "cyfarfodydd"
SELECT DISTINCT "canlyniad_cyfarfod", "pwrpas_cyfarfod" FROM "cyfarfodydd"
SELECT taliadau.id_taliad, taliadau.manylion_taliad FROM taliadau JOIN anfonebau ON taliadau.id_anfoneb = anfonebau.id_anfoneb WHERE anfonebau.statws_anfoneb = 'Gweithio'
SELECT taliadau.id_taliad, taliadau.manylion_taliad FROM taliadau JOIN anfonebau ON taliadau.id_anfoneb = anfonebau.id_anfoneb WHERE anfonebau.statws_anfoneb = 'Gweithio'
SELECT id_anfoneb, statws_anfoneb FROM anfonebau WHERE id_anfoneb NOT IN (SELECT id_anfoneb FROM taliadau)
SELECT a.id_anfoneb, a.statws_anfoneb FROM anfonebau a LEFT JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb WHERE t.id_taliad IS NULL
SELECT COUNT(*) AS nifer_taliadau FROM taliadau
SELECT COUNT(*) AS nifer_taliadau FROM taliadau
SELECT taliadau.id_taliad, taliadau.id_anfoneb, taliadau.manylion_taliad FROM taliadau JOIN anfonebau ON taliadau.id_anfoneb = anfonebau.id_anfoneb
SELECT t.id_taliad, a.id_anfoneb, t.manylion_taliad FROM taliadau t JOIN anfonebau a ON t.id_anfoneb = a.id_anfoneb
SELECT DISTINCT a.id_anfoneb, a.statws_anfoneb FROM anfonebau a JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb
SELECT DISTINCT a.id_anfoneb, a.statws_anfoneb FROM anfonebau a JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb
SELECT a.id_anfoneb, COUNT(t.id_taliad) AS nifer_taliadau FROM anfonebau a LEFT JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb GROUP BY a.id_anfoneb
SELECT COUNT("id_taliad") AS nifer_taliadau FROM "taliadau" GROUP BY "id_anfoneb" ORDER BY "id_anfoneb"
SELECT a.id_anfoneb, a.statws_anfoneb AS cod_statws, a.manylion_anfoneb FROM anfonebau a JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb GROUP BY a.id_anfoneb ORDER BY COUNT(t.id_taliad) DESC LIMIT 1
SELECT a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb FROM anfonebau a JOIN taliadau t ON a.id_anfoneb = t.id_anfoneb GROUP BY a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb ORDER BY COUNT(t.id_taliad) DESC LIMIT 1
SELECT COUNT(DISTINCT "id_staff") AS nifer_staff FROM "staff"
SELECT COUNT(DISTINCT "id_staff") FROM "staff"
SELECT a.id_asiantaeth, COUNT(s.id_staff) AS nifer_staff FROM asiantaethau a LEFT JOIN staff s ON a.id_asiantaeth = s.id_asiantaeth GROUP BY a.id_asiantaeth
SELECT a.id_asiantaeth, COUNT(s.id_staff) AS nifer_staff FROM asiantaethau a LEFT JOIN staff s ON a.id_asiantaeth = s.id_asiantaeth GROUP BY a.id_asiantaeth
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM asiantaethau a JOIN staff s ON a.id_asiantaeth = s.id_asiantaeth GROUP BY a.id_asiantaeth, a.manylion_asiantaeth ORDER BY COUNT(s.id_staff) DESC LIMIT 1
SELECT "id_asiantaeth", "manylion_asiantaeth" FROM "asiantaethau" WHERE "id_asiantaeth" IN ( SELECT "id_asiantaeth" FROM "staff" GROUP BY "id_asiantaeth" ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT "canlyniad_cyfarfod", COUNT(*) AS "nifer_cyfarfodydd" FROM "cyfarfodydd" GROUP BY "canlyniad_cyfarfod" ORDER BY "canlyniad_cyfarfod"
SELECT "canlyniad_cyfarfod", COUNT(*) AS "nifer_gyfarfodydd" FROM "cyfarfodydd" GROUP BY "canlyniad_cyfarfod" ORDER BY "nifer_gyfarfodydd" DESC
SELECT cleientiaid.id_cleient, COUNT(cyfarfodydd.id_cyfarfod) AS nifer_cyfarfodydd FROM cleientiaid LEFT JOIN cyfarfodydd ON cleientiaid.id_cleient = cyfarfodydd.id_cleient GROUP BY cleientiaid.id_cleient ORDER BY cleientiaid.id_cleient
SELECT id_cleient, COUNT(id_cyfarfod) AS nifer_gyfarfodydd FROM cleientiaid LEFT JOIN cyfarfodydd ON cleientiaid.id_cleient = cyfarfodydd.id_cleient GROUP BY id_cleient
SELECT c.id_cleient, cy.math_cyfarfod AS math_cyfarfod, COUNT(cy.id_cyfarfod) AS nifer_cyfarfodydd FROM cleientiaid c JOIN cyfarfodydd cy ON c.id_cleient = cy.id_cleient GROUP BY c.id_cleient, cy.math_cyfarfod ORDER BY c.id_cleient, cy.math_cyfarfod
SELECT math_cyfarfod, COUNT(*) AS nifer_gyfarfodydd FROM cyfarfodydd GROUP BY math_cyfarfod
SELECT cyfarfodydd.id_cyfarfod, cyfarfodydd.canlyniad_cyfarfod, cyfarfodydd.math_cyfarfod, cleientiaid.manylion_cleient FROM cyfarfodydd JOIN cleientiaid ON cyfarfodydd.id_cleient = cleientiaid.id_cleient
SELECT c.id_cyfarfod AS ids_y_cyfarfodydd, c.canlyniad_cyfarfod AS canlyniadau, c.math_cyfarfod AS mathau, cl.manylion_cleient AS manylion_y_cleientiaid FROM cyfarfodydd c JOIN cleientiaid cl ON c.id_cleient = cl.id_cleient
SELECT cyfarfodydd.id_cyfarfod, COUNT(staff_mewn_cyfarfodydd.id_staff) AS nifer_staff FROM cyfarfodydd LEFT JOIN staff_mewn_cyfarfodydd ON cyfarfodydd.id_cyfarfod = staff_mewn_cyfarfodydd.id_cyfarfod GROUP BY cyfarfodydd.id_cyfarfod ORDER BY cyfarfodydd.id_cyfarfod
SELECT id_cyfarfod, COUNT(id_staff) AS nifer_staff FROM staff_mewn_cyfarfodydd GROUP BY id_cyfarfod ORDER BY id_cyfarfod
SELECT s.id_staff, COUNT(c.id_cyfarfod) AS nifer_cyfarfodydd FROM staff s JOIN staff_mewn_cyfarfodydd smc ON s.id_staff = smc.id_staff JOIN cyfarfodydd c ON smc.id_cyfarfod = c.id_cyfarfod GROUP BY s.id_staff HAVING COUNT(c.id_cyfarfod) = (SELECT MIN(nifer_cyfarfodydd) FROM (SELECT id_staff, COUNT(id_cyfarfod) AS nifer_cyfarfodydd FROM staff_mewn_cyfarfodydd JOIN cyfarfodydd ON id_cyfarfod = cyfarfodydd.id_cyfarfod GROUP BY id_staff) AS subquery) ORDER BY s.id_staff
SELECT s.id_staff FROM staff s WHERE (SELECT COUNT(*) FROM cyfarfodydd c WHERE c.id_cyfarfod IN (SELECT id_cyfarfod FROM staff_mewn_cyfarfodydd WHERE id_staff = s.id_staff)) = (SELECT MIN(COUNT(*)) FROM cyfarfodydd c JOIN staff_mewn_cyfarfodydd smc ON c.id_cyfarfod = smc.id_cyfarfod GROUP BY smc.id_staff) AND EXISTS ( SELECT 1 FROM cyfarfodydd c JOIN staff_mewn_cyfarfodydd smc ON c.id_cyfarfod = smc.id_cyfarfod WHERE smc.id_staff = s.id_staff )
SELECT COUNT(DISTINCT s.id_staff) FROM staff_mewn_cyfarfodydd smc JOIN staff s ON smc.id_staff = s.id_staff
SELECT COUNT(DISTINCT s.id_staff) FROM staff_mewn_cyfarfodydd smc JOIN staff s ON smc.id_staff = s.id_staff
SELECT COUNT(DISTINCT s.id_staff) FROM staff s JOIN staff_mewn_cyfarfodydd smc ON s.id_staff = smc.id_staff JOIN cyfarfodydd c ON smc.id_cyfarfod = c.id_cyfarfod
SELECT COUNT(DISTINCT s.id_staff) FROM staff s WHERE EXISTS ( SELECT 1 FROM cyfarfodydd c JOIN staff_mewn_cyfarfodydd smc ON c.id_cyfarfod = smc.id_cyfarfod WHERE smc.id_staff = s.id_staff )
SELECT DISTINCT c.id_cleient, c.manylion_cleient FROM cleientiaid c WHERE EXISTS ( SELECT 1 FROM cyfarfodydd cf WHERE cf.id_cleient = c.id_cleient ) OR EXISTS ( SELECT 1 FROM anfonebau a WHERE a.id_cleient = c.id_cleient )
SELECT DISTINCT c.id_cleient, c.manylion_cleient FROM cleientiaid c WHERE c.id_cleient IN ( SELECT id_cleient FROM cyfarfodydd UNION SELECT id_cleient FROM anfonebau )
SELECT s.id_staff, s.manylion_staff FROM staff s WHERE EXISTS ( SELECT 1 FROM staff_mewn_cyfarfodydd smc JOIN cyfarfodydd c ON smc.id_cyfarfod = c.id_cyfarfod WHERE smc.id_staff = s.id_staff AND s.manylion_staff LIKE '%s%' )
SELECT s.id_staff, s.manylion_staff FROM staff s WHERE s.id_staff IN ( SELECT staff_mewn_cyfarfodydd.id_staff FROM staff_mewn_cyfarfodydd JOIN cyfarfodydd c ON staff_mewn_cyfarfodydd.id_cyfarfod = c.id_cyfarfod GROUP BY staff_mewn_cyfarfodydd.id_staff HAVING COUNT(c.id_cyfarfod) >= 1 ) AND s.manylion_staff LIKE '%s%'
SELECT c.id_cleient, c.cod_sic, c.id_asiantaeth FROM cleientiaid c WHERE c.id_cleient IN ( SELECT id_cleient FROM cyfarfodydd GROUP BY id_cleient HAVING COUNT(id_cyfarfod) = 1 ) AND c.id_cleient IN ( SELECT id_cleient FROM anfonebau )
SELECT c.id_cleient, c.cod_sic, c.id_asiantaeth FROM cleientiaid c WHERE c.id_cleient IN ( SELECT id_cleient FROM cyfarfodydd ) AND c.id_cleient IN ( SELECT id_cleient FROM anfonebau ) AND ( SELECT COUNT(*) FROM cyfarfodydd cf WHERE cf.id_cleient = c.id_cleient ) = 1
SELECT c.dyddiad_ac_amser_dechrau, c.dyddiad_ac_amser_gorffen, cl.manylion_cleient, s.manylion_staff FROM cyfarfodydd c JOIN cleientiaid cl ON c.id_cleient = cl.id_cleient JOIN staff_mewn_cyfarfodydd smc ON c.id_cyfarfod = smc.id_cyfarfod JOIN staff s ON smc.id_staff = s.id_staff
SELECT c.id_cyfarfod, c.dyddiad_ac_amser_dechrau, c.dyddiad_ac_amser_gorffen, cl.manylion_cleient, s.manylion_staff FROM cyfarfodydd c JOIN cleientiaid cl ON c.id_cleient = cl.id_cleient JOIN staff_mewn_cyfarfodydd smc ON c.id_cyfarfod = smc.id_cyfarfod JOIN staff s ON smc.id_staff = s.id_staff
