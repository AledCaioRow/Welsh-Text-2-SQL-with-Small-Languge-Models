SELECT COUNT(*) FROM "clwb"
SELECT COUNT(*) FROM "clwb"
SELECT enw FROM "clwb" ORDER BY enw
SELECT enw FROM "clwb" ORDER BY enw
SELECT "rheolwr", "capten" FROM "clwb"
SELECT "rheolwr", "capten" FROM "clwb"
SELECT enw FROM "clwb" WHERE "noddwr" != 'Nike'
SELECT enw FROM clwb WHERE id_clwb NOT IN (SELECT DISTINCT id_clwb FROM chwaraewr WHERE gwneuthurwr = 'Nike')
SELECT "enw" FROM "chwaraewr" ORDER BY "nifer_buddugoliaethau" DESC
SELECT "enw" FROM "chwaraewr" ORDER BY "nifer_buddugoliaethau" DESC
SELECT enw FROM chwaraewr ORDER BY enillion DESC LIMIT 1
SELECT c.enw FROM "chwaraewr" c JOIN "clwb" cl ON c.id_clwb = cl.id_clwb ORDER BY cl.noddwr DESC LIMIT 1
SELECT DISTINCT "gwlad" FROM "chwaraewr" WHERE "enillion" > 1200000
SELECT DISTINCT "gwlad" FROM "chwaraewr" WHERE "nifer_digwyddiadau" > 1200000
SELECT "chwaraewr"."gwlad" FROM "chwaraewr" WHERE "nifer_buddugoliaethau" > 2 ORDER BY "enillion" DESC LIMIT 1
SELECT c.gwlad FROM "chwaraewr" c WHERE c.nifer_buddugoliaethau > 2 ORDER BY c.nifer_buddugoliaethu DESC LIMIT 1
SELECT c.enw AS chwaraewr, clwb.enw AS clybiau FROM "chwaraewr" c JOIN "clwb" clwb ON c.id_clwb = clwb.id_clwb
SELECT c.enw AS chwaraewr, clwb.enw AS clybiau FROM "chwaraewr" c JOIN "clwb" clwb ON c.id_clwb = clwb.id_clwb
SELECT DISTINCT c.enw FROM "clwb" c JOIN "chwaraewr" ch ON c.id_clwb = ch.id_clwb WHERE ch.nifer_buddugoliaethau > 2
SELECT DISTINCT c.enw FROM "clwb" c JOIN "chwaraewr" ch ON c.id_clwb = ch.id_clwb WHERE ch.nifer_buddugoliaethau > 2
SELECT "chwaraewr"."enw" FROM "chwaraewr" JOIN "clwb" ON "chwaraewr"."id_clwb" = "clwb"."id_clwb" WHERE "clwb"."rheolwr" = 'Sam Allardyce'
SELECT "chwaraewr"."enw" FROM "chwaraewr" JOIN "clwb" ON "chwaraewr"."id_clwb" = "clwb"."id_clwb" WHERE "clwb"."rheolwr" = 'Sam Allardyce'
SELECT c."enw" FROM "clwb" c JOIN "chwaraewr" ch ON c."id_clwb" = ch."id_clwb" GROUP BY c."id_clwb" ORDER BY AVG(ch."enillion") ASC
SELECT "clwb"."enw", AVG("chwaraewr"."enillion") AS cyfartalog_enillion FROM "clwb" JOIN "chwaraewr" ON "clwb"."id_clwb" = "chwaraewr"."id_clwb" GROUP BY "clwb"."id_clwb" ORDER BY cyfartalog_enillion ASC
SELECT "gwneuthurwr", COUNT(*) AS nifer_clybiau FROM "clwb" GROUP BY "gwneuthurwr"
SELECT "gwneuthurwr", COUNT(*) FROM "chwaraewr" GROUP BY "gwneuthurwr" HAVING COUNT(*) = (SELECT COUNT(DISTINCT "gwneuthurwr") FROM "chwaraewr")
SELECT rheolwr, COUNT(*) AS nifer FROM "clwb" GROUP BY rheolwr ORDER BY nifer DESC LIMIT 1
SELECT rheolwr, COUNT(*) AS cyfrif FROM "clwb" GROUP BY rheolwr ORDER BY cyfrif DESC LIMIT 1
SELECT DISTINCT rheolwr FROM "clwb" WHERE "id_clwb" IN ( SELECT "id_clwb" FROM "chwaraewr" GROUP BY "id_clwb" HAVING COUNT(*) > 1 )
SELECT DISTINCT c.gwneuthurwr FROM "chwaraewr" c JOIN "clwb" cl ON c.id_clwb = cl.id_clwb GROUP BY c.gwneuthurwr HAVING COUNT(DISTINCT cl.id_clwb) > 1
SELECT DISTINCT gwlad FROM chwaraewr GROUP BY gwlad HAVING COUNT(id_chwaraewr) > 1
SELECT DISTINCT gwlad FROM chwaraewr GROUP BY gwlad HAVING COUNT(id_chwaraewr) > 1
SELECT "enw" FROM "clwb" WHERE "id_clwb" NOT IN (SELECT DISTINCT "id_clwb" FROM "chwaraewr")
SELECT enw FROM clwb WHERE id_clwb NOT IN (SELECT DISTINCT id_clwb FROM chwaraewr)
SELECT gwlad FROM "chwaraewr" WHERE "enillion" > 1400000 OR "enillion" < 1100000
SELECT DISTINCT gwlad FROM chwaraewr WHERE enillion > 1400000 OR enillion < 1100000
SELECT COUNT(DISTINCT c.gwlad) AS nifer_gwledydd FROM "chwaraewr" c
SELECT COUNT(DISTINCT c.gwlad) FROM "chwaraewr" c
SELECT enw, enillion FROM chwaraewr WHERE gwlad IN ('Awstralia', 'Zimbabwe')
SELECT enw, enillion FROM chwaraewr WHERE gwlad IN ('Awstralia', 'Zimbabwe')
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cyntaf_cwsmer, cwsmeriaid.cyfenw_cwsmer FROM cwsmeriaid JOIN archebion ON cwsmeriaid.id_cwsmer = archebion.id_cwsmer JOIN eitemau_archeb ON archebion.id_archeb = eitemau_archeb.id_archeb GROUP BY cwsmeriaid.id_cwsmer HAVING COUNT(archebion.id_archeb) > 2 AND COUNT(eitemau_archeb.id_eitem_archeb) >= 3
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cyntaf_cwsmer, cwsmeriaid.cyfenw_cwsmer FROM cwsmeriaid JOIN eitemau_archeb ON cwsmeriaid.id_cwsmer = eitemau_archeb.id_cwsmer JOIN archebion ON eitemau_archeb.id_archeb = archebion.id_cwsmer JOIN llwythi ON archebion.id_archeb = llwythi.id_archeb JOIN anfonebau ON llwythi.rhif_anfoneb = anfonebau.rhif_anfoneb GROUP BY cwsmeriaid.id_cwsmer HAVING COUNT(*) > 2 AND SUM(eitemau_archeb.id_eitem_archeb) >= 3
SELECT a.id_archeb, a.cod_statws_archeb, COUNT(e.id_eitem_archeb) AS nifer_cynhyrchion FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb GROUP BY a.id_archeb, a.cod_statws_archeb
SELECT a.id_archeb, COUNT(e.id_eitem_archeb) AS nifer_cynhyrchion, GROUP_CONCAT(DISTINCT e.cod_statws_eitem_archeb) AS statysau, GROUP_CONCAT(DISTINCT e.id_cynnyrch) AS ids_cynhyrchion FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb GROUP BY a.id_archeb
SELECT dyddiad_gosod_archeb FROM archebion WHERE id_cwsmer IN ( SELECT id_cwsmer FROM eitemau_archeb GROUP BY id_cwsmer HAVING COUNT(*) > 1 ) ORDER BY dyddiad_gosod_archeb ASC LIMIT 1
SELECT dyddiad_gosod_archeb FROM archebion WHERE id_cwsmer IN ( SELECT id_cwsmer FROM eitemau_archeb GROUP BY id_cwsmer HAVING COUNT(*) > 1 ) ORDER BY dyddiad_gosod_archeb LIMIT 1
SELECT cwsmeriaid.enw_cyntaf_cwsmer, cwsmeriaid.llythyren_ganol_cwsmer, cwsmeriaid.cyfeiriad_e_bost FROM cwsmeriaid WHERE cwsmeriaid.id_cwsmer NOT IN (SELECT DISTINCT archebion.id_cwsmer FROM archebion) ORDER BY cwsmeriaid.id_cwsmer
SELECT enw_cyntaf_cwsmer, cyfenw_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT DISTINCT id_cwsmer FROM archebion)
SELECT c.id_cynnyrch, c.enw_cynnyrch, c.pris_cynnyrch, c.lliw_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb GROUP BY c.id_cynnyrch HAVING COUNT(*) >= 2
SELECT e.enw_cynnyrch, e.pris_cynnyrch, e.lliw_cynnyrch FROM cynhyrchion e JOIN eitemau_archeb ea ON e.id_cynhyrch = ea.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN llwythi l ON a.id_archeb = l.id_archeb GROUP BY e.id_cynhyrch HAVING COUNT(l.id_llwyth) < 2
SELECT a.id_archeb, a.dyddiad_gosod_archeb FROM archebion a JOIN eitemau_archeb ea ON a.id_archeb = ea.id_archeb GROUP BY a.id_archeb HAVING COUNT(ea.id_cynnyrch) >= 2
SELECT a.id_archeb, a.dyddiad_gosod_archeb FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb GROUP BY a.id_archeb HAVING COUNT(e.id_eitem_archeb) >= 2
SELECT "cynhyrchion"."id_cynnyrch", "cynhyrchion"."enw_cynnyrch", "cynhyrchion"."pris_cynnyrch" FROM "cynhyrchion" JOIN "eitemau_archeb" ON "cynhyrchion"."id_cynnyrch" = "eitemau_archeb"."id_cynnyrch" GROUP BY "cynhyrchion"."id_cynnyrch" ORDER BY COUNT(*) DESC LIMIT 1
SELECT e.enw_cynnyrch, e.pris_cynnyrch, COUNT(*) AS nifer FROM eitemau_archeb e GROUP BY e.id_cynnyrch ORDER BY nifer DESC LIMIT 1
SELECT a.id_archeb, SUM(e.pris_cynnyrch) AS swm FROM eitemau_archeb e JOIN archebion a ON e.id_archeb = a.id_archeb GROUP BY a.id_archeb ORDER BY swm ASC LIMIT 1
SELECT a.enw_cynnyrch, SUM(a.pris_cynnyrch * e.cod_statws_eitem_archeb) AS cyfanswm_cost FROM cynhyrchion a JOIN eitemau_archeb e ON a.id_cynnyrch = e.id_cynnyrch JOIN archebion ar ON e.id_archeb = ar.id_archeb GROUP BY a.id_cynnyrch ORDER BY cyfanswm_cost ASC LIMIT 1
SELECT cod_dull_talu, COUNT(*) AS cyfrif FROM dulliau_talu_cwsmer GROUP BY cod_dull_talu ORDER BY cyfrif DESC LIMIT 1
SELECT cod_dull_talu, COUNT(*) AS rhif_cwsmeriaid FROM dulliau_talu_cwsmer GROUP BY cod_dull_talu ORDER BY rhif_cwsmeriaid DESC LIMIT 1
SELECT cwsmeriaid.cod_rhyw, COUNT(eitemau_archeb.id_eitem_archeb) AS nifer FROM cwsmeriaid JOIN archebion ON cwsmeriaid.id_cwsmer = archebion.id_cwsmer JOIN eitemau_archeb ON archebion.id_archeb = eitemau_archeb.id_archeb GROUP BY cwsmeriaid.cod_rhyw ORDER BY nifer DESC
SELECT COUNT(DISTINCT cwsmeriaid.cod_rhyw) AS nifer_cynhyrchion FROM cynhyrchion JOIN eitemau_archeb ON cynhyrchion.id_cynnyrch = eitemau_archeb.id_cynnyrch JOIN archebion ON eitemau_archeb.id_archeb = archebion.id_archeb JOIN cwsmeriaid ON archebion.id_cwsmer = cwsmeriaid.id_cwsmer GROUP BY cwsmeriaid.cod_rhyw HAVING COUNT(DISTINCT cynhyrchion.id_cynnyrch) = (SELECT COUNT(*) FROM cynhyrchion)
SELECT COUNT(*) AS rhif_archebion FROM cwsmeriaid JOIN archebion ON cwsmeriaid.id_cwsmer = archebion.id_cwsmer GROUP BY cod_rhyw HAVING COUNT(*) > 0
SELECT COUNT(*) AS rhif_archebion FROM archebion JOIN cwsmeriaid ON archebion.id_cwsmer = cwsmeriaid.id_cwsmer WHERE cwsmeriaid.cod_rhyw IS NOT NULL GROUP BY cwsmeriaid.cod_rhyw HAVING COUNT(*) = COUNT(DISTINCT cwsmeriaid.cod_rhyw)
SELECT enw_cyntaf_cwsmer, llythyren_ganol_cwsmer, cyfeiriad_e_bost, cod_dull_talu FROM cwsmeriaid INNER JOIN dulliau_talu_cwsmer ON cwsmeriaid.id_cwsmer = dulliau_talu_cwsmer.id_cwsmer
SELECT enw_cyntaf_cwsmer, llythyren_ganol_cwsmer, cyfeiriad_e_bost, cod_dull_talu FROM cwsmeriaid JOIN dulliau_talu_cwsmer ON cwsmeriaid.id_cwsmer = dulliau_talu_cwsmer.id_cwsmer
SELECT a.cod_statws_anfoneb, a.dyddiad_anfoneb, l.dyddiad_llwyth FROM "anfonebau" a JOIN "llwythi" l ON a.rhif_anfoneb = l.rhif_anfoneb
SELECT a.cod_statws_anfoneb AS statys, a.dyddiad_anfoneb AS dyddiad_anfoneb, l.dyddiad_llwyth AS dyddiad_llwyth FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb
SELECT e.enw_cynnyrch, l.dyddiad_llwyth FROM "eitemau_llwyth" l JOIN "eitemau_archeb" earch ON l.id_eitem_archeb = earch.id_eitem_archeb JOIN "archebion" arch ON earch.id_archeb = arch.id_archeb JOIN "cynhyrchion" e ON earch.id_cynnyrch = e.id_cynnyrch
SELECT e.enw_cynnyrch, l.dyddiad_llwyth FROM "eitemau_llwyth" l JOIN "eitemau_archeb" e ON l.id_eitem_archeb = e.id_eitem_archeb JOIN "cynhyrchion" c ON e.id_cynnyrch = c.id_cynnyrch GROUP BY e.enw_cynnyrch, l.dyddiad_llwyth
SELECT e.cod_statws_eitem_archeb, l.rhif_olrhain_llwyth FROM eitemau_llwyth e JOIN llwythi l ON e.id_llwyth = l.id_llwyth
SELECT e.cod_statws_eitem_archeb AS cod_statws, l.rhif_olrhain_llwyth AS rhif_olrhain_llwyth FROM eitemau_llwyth e JOIN llwythi l ON e.id_llwyth = l.id_llwyth JOIN archebion a ON l.id_archeb = a.id_archeb JOIN eitemau_archeb ea ON e.id_eitem_archeb = ea.id_eitem_archeb WHERE a.id_archeb IS NOT NULL AND l.id_llwyth IS NOT NULL
SELECT DISTINCT c.enw_cynnyrch, c.lliw_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynhyrch = ea.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN llwythi l ON a.id_archeb = l.id_archeb WHERE l.id_llwyth IS NOT NULL
SELECT DISTINCT c.enw_cynnyrch, c.lliw_cynnyrch FROM "cynhyrchion" c JOIN "eitemau_archeb" ea ON c.id_cynhyrch = ea.id_cynnyrch JOIN "archebion" a ON ea.id_archeb = a.id_archeb JOIN "llwythi" l ON a.id_archeb = l.id_llwyth
SELECT DISTINCT c.enw_cynnyrch, c.pris_cynnyrch, c.disgrifiad_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN llwythi l ON a.id_archeb = l.id_archeb JOIN anfonebau an ON l.rhif_anfoneb = an.rhif_anfoneb JOIN cwsmeriaid cws ON a.id_cwsmer = cws.id_cwsmer WHERE cws.tref_dinas = 'Benyw'
SELECT c.enw_cynnyrch, c.pris_cynnyrch, c.disgrifiad_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN llwythi l ON a.id_archeb = l.id_archeb JOIN cwsmeriaid cw ON a.id_cwsmer = cw.id_cwsmer WHERE cw.enw_cyntaf_cwsmer = 'Benyw'
SELECT a.cod_statws_anfoneb FROM anfonebau a WHERE NOT EXISTS ( SELECT 1 FROM llwythi l WHERE l.rhif_anfoneb = a.rhif_anfoneb )
SELECT a.cod_statws_anfoneb FROM anfonebau a JOIN llwythi l ON a.rhif_anfoneb = l.rhif_anfoneb JOIN archebion ar ON l.id_archeb = ar.id_cwsmer WHERE l.id_llwyth IS NULL
SELECT a.id_archeb, a.dyddiad_gosod_archeb, SUM(e.pris_cynnyrch * e.cod_statws_eitem_archeb) AS cyfansom_cost FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch GROUP BY a.id_archeb, a.dyddiad_gosod_archeb
SELECT a.id_archeb, a.dyddiad_gosod_archeb, SUM(e.pris_cynnyrch * e.cod_statws_eitem_archeb) AS cyfanswm_talu FROM archebion a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb GROUP BY a.id_archeb, a.dyddiad_gosod_archeb
SELECT COUNT(*) AS rhif_cwsmeriaid FROM cwsmeriaid WHERE id_cwsmer IN (SELECT DISTINCT id_cwsmer FROM archebion)
SELECT COUNT(DISTINCT cwsmeriaid.id_cwsmer) FROM cwsmeriaid JOIN archebion ON cwsmeriaid.id_cwsmer = archebion.id_cwsmer JOIN eitemau_archeb ON archebion.id_archeb = eitemau_archeb.id_archeb WHERE eitemau_archeb.id_cynnyrch IS NOT NULL
SELECT COUNT(*) AS faint_o_gyflyrau_eitem FROM eitemau_archeb
SELECT COUNT(DISTINCT cod_statws_eitem_archeb) AS nifer_godau_statws_eitem FROM eitemau_archeb
SELECT COUNT(DISTINCT cod_dull_talu) FROM dulliau_talu_cwsmer
SELECT COUNT(DISTINCT cod_dull_talu) AS nifer_dulliau_talu FROM dulliau_talu_cwsmer
SELECT enw_mewngofnodi, cyfrinair_mewngofnodi FROM cwsmeriaid WHERE rhif_ffon LIKE '+12%'
SELECT cwsmeriaid.enw_mewngofnodi, cwsmeriaid.cyfrinair_mewngofnodi FROM cwsmeriaid WHERE cwsmeriaid.rhif_ffon LIKE '+12%'
SELECT maint_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE '%Dell%'
SELECT maint_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE '%Dell%'
SELECT enw_cynnyrch, maint_cynnyrch, pris_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion)
SELECT enw_cynnyrch, maint_cynnyrch, pris_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion)
SELECT COUNT(DISTINCT c.id_cynnyrch) AS rhif_fathau FROM cynhyrchion c LEFT JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch LEFT JOIN archebion a ON ea.id_archeb = a.id_archeb WHERE a.id_archeb IS NULL
SELECT COUNT(*) AS nifer_cynhyrchion FROM cynhyrchion WHERE id_cynnyrch NOT IN ( SELECT DISTINCT e.id_cynnyrch FROM eitemau_archeb e )
SELECT COUNT(*) AS rhif_cwsmeriaid FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM dulliau_talu_cwsmer)
SELECT COUNT(*) AS rhif_cwsmeriaid FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM dulliau_talu_cwsmer)
SELECT cod_statws_archeb, dyddiad_gosod_archeb FROM archebion
SELECT cod_statws_archeb, dyddiad_gosod_archeb FROM archebion
SELECT cyfeiriad_e_bost, tref_dinas, sir FROM cwsmeriaid WHERE gwlad = 'UDA'
SELECT cyfeiriad_e_bost, tref_dinas, sir FROM cwsmeriaid WHERE gwlad = 'Unol Daleithiau'
SELECT DISTINCT cwsmeriaid.enw_cyntaf_cwsmer, cynhyrchion.enw_cynnyrch FROM cwsmeriaid JOIN eitemau_archeb ON cwsmeriaid.id_cwsmer = eitemau_archeb.id_cwsmer JOIN archebion ON eitemau_archeb.id_archeb = archebion.id_archeb JOIN llwythi ON archebion.id_archeb = llwythi.id_archeb JOIN eitemau_llwyth ON llwythi.id_llwyth = eitemau_llwyth.id_llwyth JOIN eitemau_archeb ON eitemau_llwyth.id_eitem_archeb = eitemau_archeb.id_eitem_archeb JOIN cynhyrchion ON eitemau_archeb.id_cynnyrch = cynhyrchion.id_cynnyrch
SELECT cwsmer.enw_cyntaf_cwsmer, cynhyrchion.enw_cynnyrch FROM cynhyrchion JOIN eitemau_archeb ON cynhyrchion.id_cynnyrch = eitemau_archeb.id_cynnyrch JOIN archebion ON eitemau_archeb.id_archeb = archebion.id_cwsmer JOIN cwsmeriaid ON archebion.id_cwsmer = cwsmeriaid.id_cwsmer ORDER BY cwsmeriaid.enw_cyntaf_cwsmer, cynhyrchion.enw_cynnyrch
SELECT COUNT(*) AS rhif_eitemau FROM eitemau_llwyth
SELECT COUNT(DISTINCT e.id_cynnyrch) FROM eitemau_archeb e JOIN archebion a ON e.id_archeb = a.id_archeb JOIN llwythi l ON a.id_archeb = l.id_archeb
SELECT AVG(pris_cynnyrch) FROM cynhyrchion
SELECT AVG(pris_cynnyrch) FROM cynhyrchion
SELECT AVG(pris_cynnyrch) FROM cynhyrchion JOIN eitemau_archeb ON cynhyrchion.id_cynnyrch = eitemau_archeb.id_cynnyrch
SELECT AVG(pris_cynnyrch) FROM cynhyrchion JOIN eitemau_archeb ON cynhyrchion.id_cynnyrch = eitemau_archeb.id_cynnyrch
SELECT cyfeiriad_e_bost, tref_dinas, sir FROM cwsmeriaid WHERE cod_rhyw = ( SELECT cod_rhyw FROM cwsmeriaid GROUP BY cod_rhyw ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT cwsmer.cyfeiriad_e_bost, cwsmer.tref_dinas, cwsmer.sir FROM cwsmeriaid cwsmer JOIN dulliau_talu_cwsmer dtc ON cwsmer.id_cwsmer = dtc.id_cwsmer GROUP BY cwsmer.id_cwsmer HAVING COUNT(*) < (SELECT COUNT(*) FROM cwsmeriaid cwsmer2 JOIN dulliau_talu_cwsmer dtc2 ON cwsmer2.id_cwsmer = dtc2.id_cwsmer GROUP BY cwsmer2.id_cwsmer)
SELECT archebion.dyddiad_gosod_archeb FROM archebion JOIN dulliau_talu_cwsmer ON archebion.id_cwsmer = dulliau_talu_cwsmer.id_cwsmer WHERE dulliau_talu_cwsmer.cod_dull_talu IS NOT NULL GROUP BY archebion.id_cwsmer HAVING COUNT(dulliau_talu_cwsmer.cod_dull_talu) >= 2
SELECT archebion.dyddiad_gosod_archeb FROM archebion JOIN dulliau_talu_cwsmer ON archebion.id_cwsmer = dulliau_talu_cwsmer.id_cwsmer GROUP BY archebion.id_cwsmer HAVING COUNT(dulliau_talu_cwsmer.cod_dull_talu) >= 2
SELECT cod_statws_archeb FROM archebion WHERE id_cwsmer IN ( SELECT id_cwsmer FROM cwsmeriaid WHERE gwlad = 'Cymru' ) ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_statws_archeb FROM archebion WHERE cod_statws_archeb = ( SELECT MIN(cod_statws_archeb) FROM archebion )
SELECT c.enw_cynnyrch, c.disgrifiad_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynnyrch = ea.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN llwythi l ON a.id_archeb = l.id_archeb GROUP BY c.id_cynnyrch HAVING COUNT(l.id_llwyth) > 3 ORDER BY c.id_cynnyrch
SELECT c.enw_cynnyrch AS id_cynnyrch, c.disgrifiad_cynnyrch FROM cynhyrchion c JOIN eitemau_archeb ea ON c.id_cynhyrch = ea.id_cynnyrch JOIN archebion a ON ea.id_archeb = a.id_archeb JOIN llwythi l ON a.id_archeb = l.id_llwyth GROUP BY c.id_cynnyrch HAVING COUNT(l.id_llwyth) > 3
SELECT a.dyddiad_anfoneb, a.rhif_anfoneb FROM "anfonebau" a JOIN "llwythi" l ON a.rhif_anfoneb = l.rhif_anfoneb GROUP BY a.rhif_anfoneb HAVING COUNT(l.id_llwyth) >= 2
SELECT a.dyddiad_anfoneb, a.rhif_anfoneb FROM "anfonebau" a JOIN "llwythi" l ON a.rhif_anfoneb = l.rhif_anfoneb GROUP BY a.rhif_anfoneb HAVING COUNT(l.id_llwyth) >= 2
SELECT "rhif_olrhain_llwyth", "dyddiad_llwyth" FROM "llwythi"
SELECT rhif_olrhain_llwyth, dyddiad_llwyth FROM llwythi
SELECT enw_cynnyrch, lliw_cynnyrch, maint_cynnyrch, pris_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch < (SELECT MAX(pris_cynnyrch) FROM cynhyrchion)
SELECT "lliw_cynnyrch", "disgrifiad_cynnyrch", "maint_cynnyrch" FROM "cynhyrchion" WHERE "pris_cynnyrch" < (SELECT MAX("pris_cynnyrch") FROM "cynhyrchion")
SELECT c.enw FROM "cyfarwyddwr" c JOIN "rhaglen" r ON c.id_cyfarwyddwr = r.id_cyfarwyddwr WHERE c.oedran < (SELECT AVG(r2.oedran) FROM "cyfarwyddwr" r2)
SELECT enw FROM cyfarwyddwr ORDER BY oedran ASC LIMIT 1
SELECT COUNT(*) FROM "sianel" WHERE "rhyngrwyd" LIKE '%bbc%'
SELECT COUNT(DISTINCT sianel_ddaearol_ddigidol) FROM "sianel"
SELECT teitl, blwyddyn_dechrau FROM "rhaglen" ORDER BY blwyddyn_dechrau DESC
SELECT cyfarwyddwr.enw FROM cyfarwyddwr JOIN rhaglen ON cyfarwyddwr.id_cyfarwyddwr = rhaglen.id_cyfarwyddwr GROUP BY cyfarwyddwr.id_cyfarwyddwr ORDER BY COUNT(rhaglen.id_rhaglen) DESC LIMIT 1
SELECT enw, oedran FROM cyfarwyddwr WHERE id_cyfarwyddwr = ( SELECT id_cyfarwyddwr FROM rhaglen GROUP BY id_cyfarwyddwr ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT r.teitl FROM "rhaglen" r JOIN "sianel" s ON r.id_sianel = s.id_sianel JOIN "cyfarwyddwr" c ON r.id_cyfarwyddwr = c.id_cyfarwyddwr ORDER BY r.blwyddyn_dechrau DESC LIMIT 1
SELECT s.enw, s.rhyngrwyd FROM "sianel" s JOIN "rhaglen" r ON s.id_sianel = r.id_sianel GROUP BY s.id_sianel HAVING COUNT(r.id_rhaglen) > 1
SELECT s.enw AS enw_sianel, COUNT(r.id_rhaglen) AS nifer_rhaglenni FROM "sianel" s LEFT JOIN "rhaglen" r ON s.id_sianel = r.id_sianel GROUP BY s.id_sianel
SELECT COUNT(*) FROM "sianel" s WHERE s.id_sianel NOT IN (SELECT DISTINCT id_sianel FROM "rhaglen")
SELECT c.enw FROM "cyfarwyddwr" c JOIN "rhaglen" r ON c.id_cyfarwyddwr = r.id_cyfarwyddwr WHERE r.teitl = 'Dracula'
SELECT s.enw, s.rhyngrwyd FROM "sianel" s JOIN "rhaglen" r ON s.id_sianel = r.id_sianel JOIN "cyfarwyddwr" c ON r.id_cyfarwyddwr = c.id_cyfarwyddwr GROUP BY s.id_sianel ORDER BY COUNT(c.id_cyfarwyddwr) DESC LIMIT 1
SELECT enw FROM cyfarwyddwr WHERE oedran >= 30 AND oedran <= 60
SELECT s.enw FROM "sianel" s JOIN "rhaglen" r ON s.id_sianel = r.id_sianel JOIN "cyfarwyddwr" c ON r.id_cyfarwyddwr = c.id_cyfarwyddwr WHERE c.oedran > 40 AND c.oedran < 60
SELECT s.id_sianel, s.enw FROM "sianel" s LEFT JOIN "rhaglen" r ON s.id_sianel = r.id_sianel LEFT JOIN "cyfarwyddwr" c ON r.id_cyfarwyddwr = c.id_cyfarwyddwr WHERE c.enw = 'Hank Baskett' GROUP BY s.id_sianel HAVING COUNT(r.id_rhaglen) = 0
SELECT COUNT(*) FROM radio
SELECT trosglwyddydd, erp_kw FROM radio ORDER BY erp_kw ASC
SELECT s.enw_sioe_deledu, s.dyddiad_darlledu_gwreiddiol FROM "sioe_deledu" s
SELECT "dinas"."enw_gorsaf" FROM "sianel_dinas" AS "dinas" WHERE "dinas"."cysylltiad" != 'ABC'
SELECT trosglwyddydd FROM radio WHERE CAST(erp_kw AS REAL) > 150 OR CAST(erp_kw AS REAL) < 30
SELECT trosglwyddydd FROM radio WHERE erp_kw = (SELECT MAX(erp_kw) FROM radio)
SELECT AVG(CAST(erp_kw AS REAL)) FROM radio
SELECT "cysylltiad", COUNT(*) AS nifer FROM "sianel_dinas" GROUP BY "cysylltiad"
SELECT cysylltiad, COUNT(*) AS cyfrif FROM "sianel_dinas" GROUP BY cysylltiad ORDER BY cyfrif DESC LIMIT 1
SELECT cysylltiad FROM "sianel_dinas" WHERE yn_eiddo_ers > 3
SELECT d.dinas, d.enw_gorsaf FROM "sianel_dinas" d ORDER BY d.enw_gorsaf
SELECT r.trosglwyddydd, s.dinas FROM "radio" r JOIN "radio_sianel_dinas" rsd ON r.id_radio = rsd.id_radio JOIN "sianel_dinas" s ON rsd.id_sianel_dinas = s.id
SELECT r.trosglwyddydd, s.dinas FROM "radio" r JOIN "radio_sianel_dinas" rsd ON r.id_radio = rsd.id_radio JOIN "sianel_dinas" s ON rsd.id_sianel_dinas = s.id ORDER BY r.erp_kw DESC
SELECT r.trosglwyddydd, COUNT(rs.id_sianel_dinas) AS nifer_sianeli FROM radio r JOIN radio_sianel_dinas rs ON r.id_radio = rs.id_radio GROUP BY r.trosglwyddydd
SELECT DISTINCT r.trosglwyddydd FROM "radio" r WHERE NOT EXISTS ( SELECT 1 FROM "radio_sianel_dinas" rsd WHERE rsd.id_radio = r.id_radio )
SELECT model FROM cerbyd WHERE cyflymder_brig = (SELECT MAX(cyflymder_brig) FROM cerbyd WHERE cyfanswm_cynhyrchu > 6000)
SELECT model FROM cerbyd WHERE cyflymder_brig > 6000 ORDER BY cyflymder_brig DESC LIMIT 1
SELECT enw FROM gyrrwr WHERE dinasyddiaeth = 'Yr Unol Daleithiau'
SELECT enw FROM gyrrwr WHERE dinasyddiaeth = 'Yr Unol Daleithiau'
SELECT COUNT(*) AS faint_o_gerbydau, g.id_gyrrwr AS id_gyrrwr FROM gyrrwr_cerbyd g GROUP BY g.id_gyrrwr ORDER BY COUNT(*) DESC LIMIT 1
SELECT g.id_gyrrwr, COUNT(gc.id_cerbyd) AS nifer_cerbydau FROM gyrrwr g JOIN gyrrwr_cerbyd gc ON g.id_gyrrwr = gc.id_gyrrwr GROUP BY g.id_gyrrwr ORDER BY nifer_cerbydau DESC LIMIT 1
SELECT MAX(pwer) AS pwer_mwyaf, AVG(pwer) AS pwer_cyfartalog FROM cerbyd WHERE adeiladwr = 'Zhuzhou'
SELECT MAX(pwer) AS pwer_mwyaf, AVG(pwer) AS pwer_cyfartalog FROM cerbyd WHERE adeiladwr = 'Zhuzhou'
SELECT c.id_cerbyd FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd GROUP BY c.id_cerbyd ORDER BY COUNT(*) ASC LIMIT 1
SELECT c.id_cerbyd FROM cerbyd c JOIN gyrrwr_cerbyd g ON c.id_cerbyd = g.id_cerbyd GROUP BY c.id_cerbyd ORDER BY COUNT(g.id_gyrrwr) ASC LIMIT 1
SELECT cyflymder_brig, pwer FROM cerbyd WHERE blwyddyn_adeiladu = '1996'
SELECT cyflymder_brig, pwer FROM cerbyd WHERE blwyddyn_adeiladu = '1996'
SELECT "blwyddyn_adeiladu", "model", "adeiladwr" FROM "cerbyd"
SELECT "blwyddyn_adeiladu", "model", "adeiladwr" FROM "cerbyd"
SELECT COUNT(DISTINCT g.id_gyrrwr) FROM gyrrwr_cerbyd g JOIN cerbyd c ON g.id_cerbyd = c.id_cerbyd WHERE c.blwyddyn_adeiladu = '2012'
SELECT COUNT(DISTINCT g.id_gyrrwr) FROM "gyrrwr" g JOIN "gyrrwr_cerbyd" gc ON g.id_gyrrwr = gc.id_gyrrwr JOIN "cerbyd" c ON gc.id_cerbyd = c.id_cerbyd WHERE c.blwyddyn_adeiladu = '2012'
SELECT COUNT(*) AS faint FROM gyrrwr WHERE cyfres_rasio = 'NASCAR'
SELECT COUNT(*) AS nifer_gyrwyr FROM gyrrwr JOIN gyrrwr_cerbyd ON gyrrwr.id_gyrrwr = gyrrwr_cerbyd.id_gyrrwr JOIN cerbyd ON gyrrwr_cerbyd.id_cerbyd = cerbyd.id_cerbyd WHERE gyrrwr.cyfres_rasio = 'NASCAR'
SELECT AVG(cyflymder_brig) FROM "cerbyd"
SELECT AVG(cyflymder_brig) FROM "cerbyd"
SELECT DISTINCT g.enw FROM "gyrrwr" g JOIN "gyrrwr_cerbyd" gc ON g.id_gyrrwr = gc.id_gyrrwr JOIN "cerbyd" c ON gc.id_cerbyd = c.id_cerbyd WHERE c.pwer > 5000
SELECT g.enw FROM "gyrrwr" g JOIN "gyrrwr_cerbyd" gc ON g.id_gyrrwr = gc.id_gyrrwr JOIN "cerbyd" c ON gc.id_cerbyd = c.id_cerbyd WHERE c.pwer > 5000
SELECT model FROM cerbyd WHERE cyfanswm_cynhyrchu > 100 OR cyflymder_brig > 150
SELECT model FROM cerbyd WHERE cyfanswm_cynhyrchu > 100 OR cyflymder_brig > 150
SELECT model, blwyddyn_adeiladu FROM cerbyd WHERE model LIKE '%DJ%'
SELECT model, blwyddyn_adeiladu FROM cerbyd WHERE model LIKE '%DJ%'
SELECT DISTINCT c.model FROM cerbyd c LEFT JOIN gyrrwr_cerbyd gcerbyd ON c.id_cerbyd = gcerbyd.id_cerbyd LEFT JOIN gyrrwr gyrrwr ON gcerbyd.id_gyrrwr = gyrrwr.id_gyrrwr WHERE gyrrwr.id_gyrrwr IS NULL
SELECT DISTINCT c.model FROM cerbyd c INNER JOIN gyrrwr_cerbyd g ON c.id_cerbyd = g.id_cerbyd WHERE g.id_gyrrwr NOT IN (SELECT id_gyrrwr FROM gyrrwr_cerbyd)
SELECT c.id_cerbyd, c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE g.dinasyddiaeth = 'Ziyang' GROUP BY c.id_cerbyd HAVING COUNT(g.id_gyrrwr) >= 2
SELECT c.id_cerbyd, c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE c.adeiladwr = 'Ziyang' GROUP BY c.id_cerbyd HAVING COUNT(g.id_gyrrwr) = 2
SELECT c.id_cerbyd, c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE g.enw = 'Jeff Gordon' UNION SELECT c.id_cerbyd, c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE g.enw = 'Jeff Gordon' AND g.id_gyrrwr != (SELECT id_gyrrwr FROM gyrrwr WHERE enw = 'Jeff Gordon')
SELECT DISTINCT c.id_cerbyd, c.model FROM cerbyd c JOIN gyrrwr_cerbyd gc ON c.id_cerbyd = gc.id_cerbyd JOIN gyrrwr g ON gc.id_gyrrwr = g.id_gyrrwr WHERE (g.enw = 'Jeff Gordon' OR g.enw != 'Jeff Gordon') GROUP BY c.id_cerbyd HAVING COUNT(DISTINCT g.id_gyrrwr) > 2
SELECT COUNT(*) AS faint FROM cerbyd WHERE cyflymder_brig = (SELECT MAX(cyflymder_brig) FROM cerbyd)
SELECT COUNT(*) FROM cerbyd WHERE cyflymder_brig = (SELECT MAX(cyflymder_brig) FROM cerbyd)
SELECT enw FROM gyrrwr ORDER BY enw
SELECT enw FROM gyrrwr ORDER BY enw
SELECT COUNT(DISTINCT g.id_gyrrwr) FROM "gyrrwr" g JOIN "gyrrwr_cerbyd" gc ON g.id_gyrrwr = gc.id_gyrrwr WHERE g.cyfres_rasio IS NOT NULL
SELECT COUNT(*) AS nifer FROM gyrrwr GROUP BY cyfres_rasio
SELECT g.enw, g.dinasyddiaeth FROM "gyrrwr" g JOIN "gyrrwr_cerbyd" gc ON g.id_gyrrwr = gc.id_gyrrwr JOIN "cerbyd" c ON gc.id_cerbyd = c.id_cerbyd WHERE c.model = 'DJ1'
SELECT g.enw, g.dinasyddiaeth FROM "gyrrwr" g JOIN "gyrrwr_cerbyd" gc ON g.id_gyrrwr = gc.id_gyrrwr JOIN "cerbyd" c ON gc.id_cerbyd = c.id_cerbyd WHERE c.model = 'DJ1'
SELECT COUNT(*) AS faint_o_yrwyr FROM gyrrwr WHERE cyfres_rasio IS NULL
SELECT COUNT(*) AS nifer FROM gyrrwr WHERE id_gyrrwr NOT IN (SELECT DISTINCT id_gyrrwr FROM gyrrwr_cerbyd)
SELECT COUNT(*) AS "Faint o arholiadau sydd" FROM "arholiadau"
SELECT COUNT(*) FROM arholiadau
SELECT DISTINCT cod_pwnc FROM arholiadau ORDER BY cod_pwnc
SELECT arholiadau.cod_pwnc, arholiadau.dyddiad_arholiad, arholiadau.enw_arholiad FROM arholiadau ORDER BY arholiadau.cod_pwnc
SELECT "enw_arholiad", "dyddiad_arholiad" FROM "arholiadau" WHERE "cod_pwnc" != 'Cronfa Ddata'
SELECT "dyddiad_arholiad", "enw_arholiad" FROM "arholiadau" WHERE "cod_pwnc" != 'Cronfa Ddata'
SELECT "dyddiad_arholiad" FROM "arholiadau" WHERE "cod_pwnc" LIKE '%data%' ORDER BY "dyddiad_arholiad"
SELECT "dyddiad_arholiad" FROM "arholiadau" WHERE "cod_pwnc" LIKE '%data%' ORDER BY "dyddiad_arholiad" DESC
SELECT "cod_math_cwestiwn", COUNT(*) FROM "cwestiynau" GROUP BY "cod_math_cwestiwn"
SELECT "cod_math_cwestiwn", COUNT(*) AS nifer FROM "cwestiynau" GROUP BY "cod_math_cwestiwn"
SELECT testun_ateb_myfyriwr FROM "atebion_myfyriwr" WHERE "sylwadau" = 'Arferol' GROUP BY "id_ateb_myfyriwr"
SELECT DISTINCT testun_ateb_myfyriwr FROM "atebion_myfyriwr" WHERE "sylwadau" = 'Arferol'
SELECT COUNT(DISTINCT sylwadau) AS nifer_sylwadau FROM "atebion_myfyriwr"
SELECT COUNT(DISTINCT sylwadau) FROM "atebion_myfyriwr"
SELECT testun_ateb_myfyriwr FROM "atebion_myfyriwr" ORDER BY "id_ateb_myfyriwr" DESC
SELECT testun_ateb_myfyriwr FROM "atebion_myfyriwr" ORDER BY "dyddiad_ateb" DESC
SELECT m.enw_cyntaf, a.dyddiad_ateb FROM "myfyrwyr" m JOIN "atebion_myfyriwr" a ON m.id_myfyriwr = a.id_myfyriwr
SELECT m.enw_cyntaf, am.dyddiad_ateb FROM "atebion_myfyriwr" am JOIN "myfyrwyr" m ON am.id_myfyriwr = m.id_myfyriwr GROUP BY am.id_ateb_myfyriwr
SELECT cyfeiriad_e_bost, dyddiad_ateb FROM "atebion_myfyriwr" ORDER BY dyddiad_ateb DESC
SELECT cyfeiriad_e_bost, dyddiad_ateb FROM "atebion_myfyriwr" ORDER BY dyddiad_ateb DESC
SELECT asesiad FROM asesiadau_myfyriwr GROUP BY asesiad ORDER BY COUNT(*) ASC LIMIT 1
SELECT asesiad FROM asesiadau_myfyriwr WHERE boddhaol_yn = 'amlder' ORDER BY boddhaol_yn ASC LIMIT 1
SELECT DISTINCT m.enw_cyntaf FROM "myfyrwyr" m JOIN "atebion_myfyriwr" a ON m.id_myfyriwr = a.id_myfyriwr GROUP BY m.id_myfyriwr HAVING COUNT(a.id_cwestiwn) >= 2
SELECT DISTINCT m.enw_cyntaf FROM "myfyrwyr" m JOIN "atebion_myfyriwr" a ON m.id_myfyriwr = a.id_myfyriwr GROUP BY m.id_myfyriwr HAVING COUNT(*) >= 2
SELECT testun_ateb_dilys FROM atebion_dilys GROUP BY testun_ateb_dilys ORDER BY COUNT(*) DESC LIMIT 1
SELECT testun_ateb_dilys FROM atebion_dilys GROUP BY testun_ateb_dilys ORDER BY COUNT(*) DESC LIMIT 1
SELECT cyfenw FROM "myfyrwyr" WHERE rhywedd_mfu != 'M'
SELECT cyfenw FROM "myfyrwyr" WHERE rhywedd_mfu != 'M'
SELECT "rhywedd_mfu", COUNT(*) FROM "myfyrwyr" GROUP BY "rhywedd_mfu"
SELECT rhywedd_mfu, COUNT(*) AS nifer FROM "myfyrwyr" GROUP BY rhywedd_mfu
SELECT cyfenw FROM "myfyrwyr" WHERE rhywedd_mfu IN ('F', 'M')
SELECT cyfenw FROM "myfyrwyr" WHERE rhywedd_mfu = 'F' OR rhywedd_mfu = 'M'
SELECT DISTINCT "enw_cyntaf" FROM "myfyrwyr" WHERE "id_myfyriwr" NOT IN ( SELECT DISTINCT "id_myfyriwr" FROM "atebion_myfyriwr" )
SELECT "enw_cyntaf" FROM "myfyrwyr" WHERE "id_myfyriwr" NOT IN ( SELECT DISTINCT "id_myfyriwr" FROM "atebion_myfyriwr" )
SELECT a.testun_ateb_myfyriwr FROM "atebion_myfyriwr" a JOIN "cwestiynau_mewn_arholiadau" cm ON a.id_arholiad = cm.id_arholiad JOIN "arholiadau" ar ON cm.id_arholiad = ar.id_arholiad WHERE ar.enw_arholiad IN ('Arferol', 'Absennol')
SELECT DISTINCT a.testun_ateb_myfyriwr FROM "atebion_myfyriwr" a JOIN "cwestiynau_mewn_arholiadau" c ON a.id_arholiad = c.id_arholiad JOIN "cwestiynau" q ON c.id_cwestiwn = q.id_cwestiwn WHERE a.sylwadau LIKE '%Arferol%' AND a.sylwadau LIKE '%Absennol%'
SELECT cod_math_cwestiwn, COUNT(*) AS nifer_cwestiynau FROM cwestiynau GROUP BY cod_math_cwestiwn HAVING COUNT(*) >= 3
SELECT cod_math_cwestiwn FROM cwestiynau WHERE id_cwestiwn IN ( SELECT id_cwestiwn FROM cwestiynau_mewn_arholiadau GROUP BY id_cwestiwn HAVING COUNT(*) >= 3 )
SELECT * FROM "myfyrwyr"
SELECT * FROM "myfyrwyr"
SELECT COUNT(*) AS faint_cyfeiriadau FROM cyfeiriadau
SELECT COUNT(*) FROM cyfeiriadau
SELECT id_cyfeiriad, manylion_cyfeiriad FROM cyfeiriadau
SELECT id_cyfeiriad, manylion_cyfeiriad FROM cyfeiriadau
SELECT COUNT(*) AS faint_o_gynhyrchion FROM cynhyrchion
SELECT COUNT(*) FROM "cynhyrchion"
SELECT "id_cynhyrch", "cod_math_cynnyrch", "enw_cynnyrch" FROM "cynhyrchion"
SELECT "id_cynnyrch", "cod_math_cynnyrch", "enw_cynnyrch" FROM "cynhyrchion"
SELECT pris_cynnyrch FROM "cynhyrchion" WHERE enw_cynnyrch = 'Monitor'
SELECT "pris_cynnyrch" FROM "cynhyrchion" WHERE "enw_cynnyrch" = 'Monitor'
SELECT enw_cynnyrch, MIN(pris_cynnyrch) AS pris_leiaf, AVG(pris_cynnyrch) AS cyfartalog, MAX(pris_cynnyrch) AS pris_mwyaf FROM cynhyrchion GROUP BY enw_cynnyrch
SELECT "enw_cynnyrch", MIN("pris_cynnyrch") AS prisiau_leiaf, AVG("pris_cynnyrch") AS cyfartalog, MAX("pris_cynnyrch") AS prisiau_mwyaf FROM "cynhyrchion" GROUP BY "enw_cynnyrch"
SELECT AVG(pris_cynnyrch) AS pris_cyfartalog FROM "cynhyrchion" WHERE enw_cynnyrch = 'Dillad'
SELECT AVG(pris_cynnyrch) AS bris_cyfartalog FROM cynhyrchion WHERE enw_cynnyrch = 'Dillad'
SELECT COUNT(*) AS faint FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd'
SELECT COUNT(*) FROM cynhyrchion WHERE enw_cynnyrch = 'Caledwedd'
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion)
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion)
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' AND pris_cynnyrch > ( SELECT AVG(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' )
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT AVG(pris_cynnyrch) FROM cynhyrchion) AND enw_cynnyrch LIKE '%Caledwedd%'
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Dillad' ORDER BY pris_cynnyrch ASC LIMIT 1
SELECT enw_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch = 'Dillad' ORDER BY pris_cynnyrch ASC LIMIT 1
SELECT "cynhyrchion"."id_cynnyrch", "cynhyrchion"."enw_cynnyrch" FROM "cynhyrchion" WHERE "cynhyrchion"."cod_math_cynnyrch" = 'Caledwedd' ORDER BY "cynhyrchion"."pris_cynnyrch" ASC LIMIT 1
SELECT "id_cynnyrch", "enw_cynnyrch" FROM "cynhyrchion" WHERE "enw_cynnyrch" = 'Caledwedd' ORDER BY "pris_cynnyrch" ASC LIMIT 1
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch ASC
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch ASC
SELECT * FROM "cynhyrchion" WHERE "cod_math_cynnyrch" = 'Caledwedd' ORDER BY "pris_cynnyrch" ASC
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' ORDER BY pris_cynnyrch
SELECT "cod_math_cynnyrch", COUNT(*) AS nifer FROM "cynhyrchion" GROUP BY "cod_math_cynnyrch"
SELECT "cod_math_cynnyrch", COUNT(*) AS faint FROM "cynhyrchion" GROUP BY "cod_math_cynnyrch"
SELECT "cod_math_cynnyrch", AVG("pris_cynnyrch") AS "pris_cyfartalog" FROM "cynhyrchion" GROUP BY "cod_math_cynnyrch"
SELECT "cod_math_cynnyrch", AVG("pris_cynnyrch") AS "pris_cyfartalog" FROM "cynhyrchion" GROUP BY "cod_math_cynnyrch"
SELECT DISTINCT "cod_math_cynnyrch" FROM "cynhyrchion" GROUP BY "cod_math_cynnyrch" HAVING COUNT(*) >= 2
SELECT "enw_cynnyrch", COUNT(*) AS "rhif_cynhyrchion" FROM "cynhyrchion" JOIN "eitemau_archeb" ON "cynhyrchion"."id_cynnyrch" = "eitemau_archeb"."id_cynnyrch" GROUP BY "cynhyrchion"."id_cynnyrch" HAVING COUNT(*) >= 2
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY COUNT(*) DESC LIMIT 1
SELECT "cod_math_cynnyrch" FROM "cynhyrchion" GROUP BY "cod_math_cynnyrch" ORDER BY COUNT(*) DESC LIMIT 1
SELECT COUNT(*) AS faint_o_gwsmeriaid FROM cwsmeriaid
SELECT COUNT(*) FROM cwsmeriaid
SELECT id_cwsmer, enw_cwsmer FROM cwsmeriaid
SELECT id_cwsmer, enw_cwsmer FROM cwsmeriaid
SELECT cyfeiriad_cwsmer, ffon_cwsmer, e_bost_cwsmer FROM cwsmeriaid WHERE cyfeiriad_cwsmer = (SELECT manylion_cyfeiriad FROM cyfeiriadau WHERE manylion_cyfeiriad = 'Jeromy')
SELECT cyfeiriad_cwsmer, ffon_cwsmer, e_bost_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = 'Jeromy'
SELECT cod_dull_talu, COUNT(*) AS nifer_cwsmeriaid FROM cwsmeriaid GROUP BY cod_dull_talu
SELECT COUNT(*) AS faint FROM cwsmeriaid WHERE cod_dull_talu IS NOT NULL GROUP BY cod_dull_talu HAVING COUNT(*) = (SELECT COUNT(*) FROM cwsmeriaid WHERE cod_dull_talu IS NOT NULL)
SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_dull_talu, COUNT(*) AS rhif FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY rhif DESC LIMIT 1
SELECT DISTINCT enw_cwsmer FROM cwsmeriaid ORDER BY COUNT(*) ASC LIMIT 1
SELECT enw_cwsmer FROM cwsmeriaid WHERE cod_dull_talu = (SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY COUNT(*) ASC LIMIT 1)
SELECT "cod_dull_talu", "rhif_cwsmer" FROM "cwsmeriaid" WHERE "enw_cwsmer" = 'Jeromy'
SELECT "cod_dull_talu", "rhif_cwsmer" FROM "cwsmeriaid" WHERE "enw_cwsmer" = 'Jeromy'
SELECT DISTINCT cod_dull_talu FROM cwsmeriaid
SELECT DISTINCT cod_dull_talu FROM cwsmeriaid
SELECT "id_cynhyrch", "cod_math_cynnyrch" FROM "cynhyrchion" ORDER BY "enw_cynnyrch"
SELECT id_cynnyrch, cod_math_cynnyrch, enw_cynnyrch FROM "cynhyrchion" ORDER BY enw_cynnyrch
SELECT cod_math_cynnyrch FROM cynhyrchion WHERE id_cynnyrch IN ( SELECT id_cynnyrch FROM eitemau_archeb GROUP BY id_cynnyrch ORDER BY COUNT(*) ASC LIMIT 1 )
SELECT cod_math_cynnyrch FROM cynhyrchion ORDER BY COUNT(*) ASC LIMIT 1
SELECT COUNT(*) AS faint FROM archebion_cwsmeriaid
SELECT COUNT(*) FROM archebion_cwsmeriaid
SELECT a.id_archeb, a.dyddiad_archeb, a.cod_statws_archeb FROM archebion_cwsmeriaid a JOIN cwsmeriaid c ON a.id_cwsmer = c.id_cwsmer JOIN cyfeiriadau cy ON c.cyfeiriad_cwsmer = cy.manylion_cyfeiriad WHERE cy.manylion_cyfeiriad = 'Jeromy'
SELECT e.enw_cynnyrch AS id, a.dyddiad_archeb, a.cod_statws_archeb FROM archebion_cwsmeriaid a JOIN eitemau_archeb e ON a.id_archeb = e.id_archeb JOIN cwsmeriaid c ON a.id_cwsmer = c.id_cwsmer JOIN cyfeiriadau cy ON c.cyfeiriad_cwsmer = cy.manylion_cyfeiriad WHERE cy.manylion_cyfeiriad = 'Jeromy'
SELECT cwsmer.enw_cwsmer, cwsmer.id_cwsmer, COUNT(archeb.id_archeb) AS nifer_archebion FROM cwsmeriaid cwsmer LEFT JOIN archebion_cwsmeriaid archeb ON cwsmer.id_cwsmer = archeb.id_cwsmer GROUP BY cwsmer.id_cwsmer, cwsmer.enw_cwsmer
SELECT cwsmer.enw_cwsmer, cwsmer.cyfeiriad_cwsmer, COUNT(archebion_cwsmeriaid.id_archeb) AS nifer_archebion FROM cwsmeriaid cwsmer JOIN archebion_cwsmeriaid ON cwsmer.id_cwsmer = archebion_cwsmeriaid.id_cwsmer GROUP BY cwsmer.id_cwsmer, cwsmer.enw_cwsmer, cwsmer.cyfeiriad_cwsmer
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cwsmer, cwsmeriaid.ffon_cwsmer, cwsmeriaid.e_bost_cwsmer FROM cwsmeriaid JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer GROUP BY cwsmeriaid.id_cwsmer ORDER BY COUNT(archebion_cwsmeriaid.id_archeb) DESC LIMIT 1
SELECT cwsmeriaid.id_cwsmer, cwsmeriaid.enw_cwsmer, cwsmeriaid.ffon_cwsmer, cwsmeriaid.e_bost_cwsmer FROM cwsmeriaid JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer GROUP BY cwsmeriaid.id_cwsmer ORDER BY COUNT(archebion_cwsmeriaid.id_archeb) DESC LIMIT 1
SELECT cod_statws_archeb AS statws, COUNT(*) AS nifer_archebion FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb
SELECT COUNT(*) AS faint FROM archebion_cwsmeriaid WHERE cod_statws_archeb IS NOT NULL GROUP BY cod_statws_archeb HAVING COUNT(*) = COUNT(DISTINCT cod_statws_archeb)
SELECT cod_statws_archeb FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_statws_archeb, COUNT(*) AS cyfrif FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY cyfrif DESC LIMIT 1
SELECT COUNT(*) AS faint FROM cwsmeriaid cws WHERE cws.id_cyfeiriad NOT IN ( SELECT DISTINCT a.id_cwsmer FROM archebion_cwsmeriaid a )
SELECT COUNT(*) AS nifer_cwsmeriaid FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT DISTINCT id_cwsmer FROM archebion_cwsmeriaid)
SELECT DISTINCT "enw_cynnyrch" FROM "cynhyrchion" WHERE "id_cynnyrch" NOT IN ( SELECT DISTINCT "id_cynnyrch" FROM "eitemau_archeb" )
SELECT DISTINCT enw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT DISTINCT id_cynnyrch FROM eitemau_archeb)
SELECT COUNT(DISTINCT "cynhyrchion"."id_cynnyrch") AS "nifer_cynhyrchion" FROM "cynhyrchion" JOIN "eitemau_archeb" ON "cynhyrchion"."id_cynnyrch" = "eitemau_archeb"."id_cynnyrch" JOIN "archebion_cwsmeriaid" ON "eitemau_archeb"."id_archeb" = "archebion_cwsmeriaid"."id_archeb" WHERE "cynhyrchion"."enw_cynnyrch" = 'Monitor'
SELECT COUNT(DISTINCT e.id_cynnyrch) FROM eitemau_archeb e JOIN cynhyrchion c ON e.id_cynnyrch = c.id_cynnyrch JOIN archebion_cwsmeriaid a ON e.id_archeb = a.id_archeb JOIN cwsmeriaid cw ON a.id_cwsmer = cw.id_cwsmer WHERE c.enw_cynnyrch = 'Monitor'
SELECT COUNT(*) AS faint FROM cwsmeriaid cws JOIN archebion_cwsmeriaid arch ON cws.id_cwsmer = arch.id_cwsmer JOIN eitemau_archeb eitem ON arch.id_archeb = eitem.id_archeb JOIN cynhyrchion cyn ON eitem.id_cynnyrch = cyn.id_cynnyrch WHERE cyn.enw_cynnyrch = 'Monitor'
SELECT COUNT(DISTINCT cwsmeriaid.id_cwsmer) FROM cwsmeriaid JOIN eitemau_archeb ON cwsmeriaid.id_cwsmer = eitemau_archeb.id_cwsmer JOIN cynhyrchion ON eitemau_archeb.id_cynnyrch = cynhyrchion.id_cynnyrch WHERE cynhyrchion.enw_cynnyrch = 'Monitor'
SELECT COUNT(*) AS faint FROM cwsmeriaid WHERE id_cwsmer IN (SELECT id_cwsmer FROM archebion_cwsmeriaid)
SELECT COUNT(DISTINCT id_cwsmer) FROM cwsmeriaid
SELECT cwsmeriaid.id_cwsmer FROM cwsmeriaid LEFT JOIN archebion_cwsmeriaid ON cwsmeriaid.id_cwsmer = archebion_cwsmeriaid.id_cwsmer WHERE archebion_cwsmeriaid.id_archeb IS NULL
SELECT id_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT DISTINCT id_cwsmer FROM archebion_cwsmeriaid)
SELECT dyddiad_archeb, id_archeb FROM archebion_cwsmeriaid WHERE id_archeb IN ( SELECT id_archeb FROM eitemau_archeb WHERE maint_archeb > 6 ) UNION SELECT dyddiad_archeb, id_archeb FROM archebion_cwsmeriaid WHERE id_archeb IN ( SELECT id_archeb FROM eitemau_archeb GROUP BY id_archeb HAVING COUNT(id_cynnyrch) > 3 )
SELECT id_archeb, dyddiad_archeb FROM archebion_cwsmeriaid WHERE id_archeb IN ( SELECT id_archeb FROM eitemau_archeb WHERE maint_archeb > 6 ) UNION SELECT id_archeb, dyddiad_archeb FROM archebion_cwsmeriaid WHERE id_archeb IN ( SELECT id_archeb FROM eitemau_archeb WHERE id_cynnyrch IN ( SELECT id_cynnyrch FROM eitemau_archeb GROUP BY id_cynnyrch HAVING COUNT(*) > 3 ) )
SELECT COUNT(*) FROM "adeilad"
SELECT COUNT(*) FROM "adeilad"
SELECT enw, nifer_lloriau FROM "adeilad" ORDER BY nifer_lloriau ASC
SELECT "enw", "nifer_lloriau" FROM "adeilad" ORDER BY "nifer_lloriau" ASC
SELECT cyfeiriad, blwyddyn_cwblhau FROM adeilad ORDER BY blwyddyn_cwblhau DESC
SELECT cyfeiriad FROM adeilad ORDER BY blwyddyn_cwblhau DESC
SELECT MAX(nifer_lloriau) AS nifer_fwyaf_loriau FROM "adeilad" WHERE blwyddyn_cwblhau = 1980
SELECT MAX(nifer_lloriau) AS nifer_fwyaf_loriau FROM "adeilad" WHERE blwyddyn_cwblhau = 1980
SELECT "rhanbarth"."enw", AVG("adeilad"."poblogaeth") AS boblogaeth_cyfartalog FROM "adeilad" JOIN "rhanbarth" ON "adeilad"."id_rhanbarth" = "rhanbarth"."id_rhanbarth" GROUP BY "rhanbarth"."enw"
SELECT AVG(poblogaeth) FROM rhanbarth
SELECT enw FROM rhanbarth WHERE enw LIKE '%esgynnol%'
SELECT enw FROM rhanbarth ORDER BY enw
SELECT r.enw AS prifddinas FROM "rhanbarth" r WHERE r.arwynebedd > 10000
SELECT "rhanbarth"."prifddinas" FROM "rhanbarth" WHERE "rhanbarth"."arwynebedd" > 10000
SELECT r.enw AS prifddinas FROM rhanbarth r JOIN "adeilad" a ON r.id_rhanbarth = a.id_rhanbarth ORDER BY a.nifer_lloriau DESC LIMIT 1
SELECT r.enw, r.prifddinas FROM rhanbarth r ORDER BY r.poblogaeth DESC LIMIT 1
SELECT r.enw FROM "rhanbarth" r ORDER BY r.arwynebedd DESC LIMIT 5
SELECT enw FROM rhanbarth ORDER BY arwynebedd DESC LIMIT 5
SELECT a."enw" AS adeilad_enw, r."enw" AS rhanbarth_enw FROM "adeilad" a JOIN "rhanbarth" r ON a."id_rhanbarth" = r."id_rhanbarth"
SELECT a."enw" AS adeilad_enw, r."enw" AS rhanbarth_enw FROM "adeilad" a JOIN "rhanbarth" r ON a."id_rhanbarth" = r."id_rhanbarth"
SELECT r.enw FROM "rhanbarth" r JOIN "adeilad" a ON r.id_rhanbarth = a.id_rhanbarth GROUP BY r.id_rhanbarth HAVING COUNT(a.id_adeilad) > 1
SELECT r.enw FROM "rhanbarth" r JOIN "adeilad" a ON r.id_rhanbarth = a.id_rhanbarth GROUP BY r.id_rhanbarth HAVING COUNT(a.id_adeilad) > 1
SELECT r.enw AS prifddinas FROM rhanbarth r JOIN "adeilad" a ON r.id_rhanbarth = a.id_rhanbarth GROUP BY r.id_rhanbarth ORDER BY SUM(a.nifer_lloriau) DESC LIMIT 1
SELECT r.enw AS prifddinas FROM "adeilad" a JOIN "rhanbarth" r ON a."id_rhanbarth" = r."id_rhanbarth" GROUP BY r."id_rhanbarth" ORDER BY COUNT(a."id_adeilad") DESC LIMIT 1
SELECT a.cyfeiriad, r.prifddinas FROM "adeilad" a JOIN "rhanbarth" r ON a.id_rhanbarth = r.id_rhanbarth
SELECT a.cyfeiriad, r.enw FROM "adeilad" a JOIN "rhanbarth" r ON a.id_rhanbarth = r.id_rhanbarth
SELECT SUM(a.nifer_lloriau) FROM "adeilad" a JOIN "rhanbarth" r ON a.id_rhanbarth = r.id_rhanbarth WHERE r.enw = 'Abruzzo'
SELECT "adeilad"."nifer_lloriau" FROM "adeilad" JOIN "rhanbarth" ON "adeilad"."id_rhanbarth" = "rhanbarth"."id_rhanbarth" WHERE "rhanbarth"."enw" = 'Abruzzo'
SELECT "blwyddyn_cwblhau", COUNT(*) AS nifer_adeiladau FROM "adeilad" GROUP BY "blwyddyn_cwblhau"
SELECT "blwyddyn_cwblhau", COUNT(*) AS nifer_adeiladau FROM "adeilad" GROUP BY "blwyddyn_cwblhau"
SELECT blwyddyn_cwblhau FROM "adeilad" GROUP BY blwyddyn_cwblhau ORDER BY COUNT("id_adeilad") DESC LIMIT 1
SELECT blwyddyn_cwblhau FROM "adeilad" GROUP BY blwyddyn_cwblhau ORDER BY COUNT("id_adeilad") DESC LIMIT 1
SELECT r.enw FROM "rhanbarth" r WHERE r.id_rhanbarth NOT IN (SELECT id_rhanbarth FROM "adeilad")
SELECT r.enw FROM rhanbarth r WHERE r.id_rhanbarth NOT IN (SELECT id_rhanbarth FROM "adeilad")
SELECT "blwyddyn_cwblhau" FROM "adeilad" WHERE "nifer_lloriau" > 20 OR "nifer_lloriau" < 15
SELECT DISTINCT "blwyddyn_cwblhau" FROM "adeilad" WHERE "nifer_lloriau" > 20 OR "nifer_lloriau" < 15
SELECT DISTINCT cyfeiriad FROM "adeilad"
SELECT cyfeiriad FROM "adeilad"
SELECT "blwyddyn_cwblhau" FROM "adeilad" ORDER BY "nifer_lloriau" DESC
SELECT "adeilad"."blwyddyn_cwblhau" FROM "adeilad" ORDER BY "adeilad"."nifer_lloriau" DESC
SELECT s.manylion_sianel, s.id_sianel FROM "sianeli" s ORDER BY s.id_sianel
SELECT manylion_sianel FROM sianeli ORDER BY manylion_sianel
SELECT COUNT(*) AS faint_o_wasanaethau FROM gwasanaethau
SELECT COUNT(*) FROM "gwasanaethau"
SELECT cod_math_haen_ddadansoddol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol ORDER BY COUNT(*) DESC LIMIT 1
SELECT cod_math_haen_ddadansoddol, COUNT(*) AS cyfrif FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol ORDER BY cyfrif DESC LIMIT 1
SELECT gwasanaethau.manylion_gwasanaeth FROM cwsmeriaid_a_gwasanaethau JOIN cwsmeriaid ON cwsmeriaid_a_gwasanaethau.id_cwsmer = cwsmeriaid.id_cwsmer JOIN gwasanaethau ON cwsmeriaid_a_gwasanaethau.id_gwasanaeth = gwasanaethau.id_gwasanaeth WHERE cwsmeriaid.manylion_cwsmer = 'Hardy Kutch'
SELECT gwasanaethau.manylion_gwasanaeth FROM cwsmeriaid_a_gwasanaethau JOIN gwasanaethau ON cwsmeriaid_a_gwasanaethau.id_gwasanaeth = gwasanaethau.id_gwasanaeth JOIN cwsmeriaid ON cwsmeriaid_a_gwasanaethau.id_cwsmer = cwsmeriaid.id_cwsmer WHERE cwsmeriaid.manylion_cwsmer = 'Hardy Kutch'
SELECT gwasanaethau.manylion_gwasanaeth FROM gwasanaethau JOIN cwsmeriaid_a_gwasanaethau ON gwasanaethau.id_gwasanaeth = cwsmeriaid_a_gwasanaethau.id_gwasanaeth GROUP BY gwasanaethau.id_gwasanaeth HAVING COUNT(*) > 3
SELECT gwasanaethau.manylion_gwasanaeth FROM gwasanaethau JOIN cwsmeriaid_a_gwasanaethau ON gwasanaethau.id_gwasanaeth = cwsmeriaid_a_gwasanaethau.id_gwasanaeth GROUP BY gwasanaethau.id_gwasanaeth HAVING COUNT(cwsmeriaid_a_gwasanaethau.id_cwsmer) > 3
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer JOIN gwasanaethau g ON ca.id_gwasanaeth = g.id_gwasanaeth GROUP BY c.id_cwsmer, c.manylion_cwsmer ORDER BY COUNT(g.id_gwasanaeth) DESC LIMIT 1
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer JOIN gwasanaethau g ON ca.id_gwasanaeth = g.id_gwasanaeth GROUP BY c.id_cwsmer ORDER BY COUNT(g.id_gwasanaeth) DESC LIMIT 1
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau cwa ON c.id_cwsmer = cwa.id_cwsmer GROUP BY c.id_cwsmer ORDER BY COUNT(cwa.id_gwasanaeth) DESC LIMIT 1
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer JOIN gwasanaethau g ON ca.id_gwasanaeth = g.id_gwasanaeth GROUP BY c.id_cwsmer ORDER BY COUNT(g.id_gwasanaeth) DESC LIMIT 1
SELECT c.manylion_cwsmer FROM "cwsmeriaid" c LEFT JOIN "cwsmeriaid_a_gwasanaethau" ca ON c.id_cwsmer = ca.id_cwsmer LEFT JOIN "gwasanaethau" g ON ca.id_gwasanaeth = g.id_gwasanaeth WHERE g.id_gwasanaeth IS NULL
SELECT c.manylion_cwsmer FROM "cwsmeriaid" c WHERE c.id_cwsmer NOT IN ( SELECT DISTINCT r.id_cwsmer FROM "rhyngweithiadau_cwsmer" r )
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN cwsmeriaid_a_gwasanaethau ca ON c.id_cwsmer = ca.id_cwsmer JOIN gwasanaethau g ON ca.id_gwasanaeth = g.id_gwasanaeth GROUP BY c.id_cwsmer ORDER BY COUNT(g.id_gwasanaeth) ASC LIMIT 1
SELECT cwsmer.manylion_cwsmer FROM cwsmeriaid AS cwsmer JOIN cwsmeriaid_a_gwasanaethau AS cwsmeriaid_a_gwasanaethau ON cwsmer.id_cwsmer = cwsmeriaid_a_gwasanaethau.id_cwsmer JOIN gwasanaethau AS gwasanaethau ON cwsmeriaid_a_gwasanaethau.id_gwasanaeth = gwasanaethau.id_gwasanaeth GROUP BY cwsmer.id_cwsmer ORDER BY COUNT(gwasanaethau.id_gwasanaeth) ASC LIMIT 1
SELECT COUNT(*) FROM "cwsmeriaid_a_gwasanaethau" WHERE "id_cwsmer" != "id_gwasanaeth"
SELECT COUNT(*) FROM "cwsmeriaid"
SELECT * FROM "cwsmeriaid" WHERE "manylion_cwsmer" LIKE '%Kutch%'
SELECT manylion_cwsmeriaid_a_gwasanaethau FROM cwsmeriaid_a_gwasanaethau WHERE manylion_cwsmeriaid_a_gwasanaethau LIKE '%Kutch%'
SELECT DISTINCT g.manylion_gwasanaeth FROM "gwasanaethau" g INNER JOIN "rhyngweithiadau_cwsmer" rc ON g.id_gwasanaeth = rc.id_gwasanaeth INNER JOIN "cwsmeriaid" c ON rc.id_cwsmer = c.id_cwsmer WHERE (c.manylion_cwsmer = 'Hardy Kutch' OR g.manylion_gwasanaeth = 'da')
SELECT gwasanaethau.manylion_gwasanaeth FROM gwasanaethau JOIN rhyngweithiadau_cwsmer ON gwasanaethau.id_gwasanaeth = rhyngweithiadau_cwsmer.id_gwasanaeth JOIN cwsmeriaid ON rhyngweithiadau_cwsmer.id_cwsmer = cwsmeriaid.id_cwsmer WHERE cwsmeriaid.manylion_cwsmer = 'Hardy Kutch' OR rhyngweithiadau_cwsmer.cod_statws = 'da'
SELECT gwasanaethau.manylion_gwasanaeth FROM gwasanaethau JOIN cwsmeriaid_a_gwasanaethau ON gwasanaethau.id_gwasanaeth = cwsmeriaid_a_gwasanaethau.id_gwasanaeth JOIN rhyngweithiadau_cwsmer ON cwsmeriaid_a_gwasanaethau.id_cwsmer = rhyngweithiadau_cwsmer.id_cwsmer JOIN cwsmeriaid ON rhyngweithiadau_cwsmer.id_cwsmer = cwsmeriaid.id_cwsmer WHERE cwsmeriaid.manylion_cwsmer = 'Hardy Kutch' AND cwsmeriaid_a_gwasanaethau.manylion_cwsmeriaid_a_gwasanaethau = 'gwael'
SELECT gwasanaethau.manylion_gwasanaeth FROM gwasanaethau JOIN cwsmeriaid_a_gwasanaethau ON gwasanaethau.id_gwasanaeth = cwsmeriaid_a_gwasanaethau.id_gwasanaeth JOIN rhyngweithiadau_cwsmer ON cwsmeriaid_a_gwasanaethau.id_cwsmer = rhyngweithiadau_cwsmer.id_cwsmer JOIN cwsmeriaid ON rhyngweithiadau_cwsmer.id_cwsmer = cwsmeriaid.id_cwsmer WHERE cwsmeriaid.manylion_cwsmer = 'Hardy Kutch' AND rhyngweithiadau_cwsmer.cod_statws = 'gwael'
SELECT gwasanaethau.manylion_gwasanaeth FROM gwasanaethau JOIN rhyngweithiadau_cwsmer ON gwasanaethau.id_gwasanaeth = rhyngweithiadau_cwsmer.id_gwasanaeth JOIN sianeli ON rhyngweithiadau_cwsmer.id_sianel = sianeli.id_sianel WHERE sianeli.manylion_sianel = '15 ij'
SELECT gwasanaethau.manylion_gwasanaeth FROM gwasanaethau JOIN rhyngweithiadau_cwsmer ON gwasanaethau.id_gwasanaeth = rhyngweithiadau_cwsmer.id_gwasanaeth JOIN sianeli ON rhyngweithiadau_cwsmer.id_sianel = sianeli.id_sianel WHERE sianeli.manylion_sianel = '15 ij'
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN rhyngweithiadau_cwsmer rc ON c.id_cwsmer = rc.id_cwsmer WHERE rc.cod_statws = 'Sownd' AND rc.manylion_gwasanaethau_a_sianeli = 'gwael'
SELECT c.manylion_cwsmer FROM cwsmeriaid c JOIN rhyngweithiadau_cwsmer rc ON c.id_cwsmer = rc.id_cwsmer WHERE rc.cod_statws = 'Sownd' AND rc.manylion_gwasanaethau_a_sianeli = 'gwael'
SELECT COUNT(*) AS faint FROM platfform_integreiddio WHERE cod_statws = 'llwyddiannus'
SELECT COUNT(*) AS nifer_platfformau FROM "platfform_integreiddio" WHERE "manylion_platfform_integreiddio" = 'Llwyddiant'
SELECT cwsmer.manylion_cwsmer FROM cwsmeriaid AS cwsmer JOIN cwsmeriaid_a_gwasanaethau AS cwsmeriaid_a_gwasanaethau ON cwsmer.id_cwsmer = cwsmeriaid_a_gwasanaethau.id_cwsmer JOIN rhyngweithiadau_cwsmer AS rhyngweithiadau_cwsmer ON cwsmeriaid_a_gwasanaethau.id_cwsmer = rhyngweithiadau_cwsmer.id_cwsmer JOIN platfform_integreiddio AS platfform_integreiddio ON rhyngweithiadau_cwsmer.id_rhyngweithiad_cwsmer = platfform_integreiddio.id_rhyngweithiad_cwsmer WHERE platfform_integreiddio.manylion_platfform_integreiddio = 'aflwyddiannus'
SELECT c.manylion_cwsmer FROM "cwsmeriaid" AS c JOIN "cwsmeriaid_a_gwasanaethau" AS cwa ON c.id_cwsmer = cwa.id_cwsmer JOIN "rhyngweithiadau_cwsmer" AS r ON cwa.id_gwasanaeth = r.id_gwasanaeth JOIN "platfform_integreiddio" AS p ON r.id_rhyngweithiad_cwsmer = p.id_rhyngweithiad_cwsmer WHERE p.manylion_platfform_integreiddio = 'Methu'
SELECT g.manylion_gwasanaeth FROM "gwasanaethau" g WHERE g.id_gwasanaeth NOT IN ( SELECT DISTINCT g2.id_gwasanaeth FROM "rhyngweithiadau_cwsmer" g2 )
SELECT g.manylion_gwasanaeth FROM "gwasanaethau" g WHERE g.id_gwasanaeth NOT IN ( SELECT DISTINCT g2.id_gwasanaeth FROM "rhyngweithiadau_cwsmer" g2 )
SELECT "cod_math_haen_ddadansoddol", COUNT(*) AS "cyfrif_defnydd" FROM "haen_ddadansoddol" GROUP BY "cod_math_haen_ddadansoddol"
SELECT "cod_math_haen_ddadansoddol", COUNT(*) AS "nifer" FROM "haen_ddadansoddol" GROUP BY "cod_math_haen_ddadansoddol"
SELECT gwasanaethau.manylion_gwasanaeth FROM gwasanaethau JOIN cwsmeriaid_a_gwasanaethau ON gwasanaethau.id_gwasanaeth = cwsmeriaid_a_gwasanaethau.id_gwasanaeth WHERE gwasanaethau.manylion_gwasanaeth = 'anfodlon'
SELECT g.manylion_gwasanaeth FROM "gwasanaethau" AS g JOIN "cwsmeriaid_a_gwasanaethau" AS c ON g.id_gwasanaeth = c.id_gwasanaeth JOIN "cwsmeriaid" AS cm ON c.id_cwsmer = cm.id_cwsmer WHERE c.manylion_cwsmeriaid_a_gwasanaethau = 'anfodlon'
SELECT COUNT(*) FROM cerbydau
SELECT COUNT(*) FROM cerbydau
SELECT enw, blwyddyn_model FROM cerbydau ORDER BY blwyddyn_model ASC
SELECT enw FROM cerbydau ORDER BY blwyddyn_model DESC
SELECT DISTINCT math_o_system_yriant FROM cerbydau
SELECT DISTINCT math_o_system_yriant FROM cerbydau
SELECT enw, math_o_system_yriant, cost_flynyddol_tanwydd FROM cerbydau WHERE blwyddyn_model IN (2013, 2014)
SELECT enw, math_o_system_yriant, cost_flynyddol_tanwydd FROM cerbydau WHERE blwyddyn_model = 2013 OR blwyddyn_model = 2014
SELECT DISTINCT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model IN (2014, 2013)
SELECT DISTINCT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model IN (2013, 2014)
SELECT math_o_system_yriant, COUNT(*) AS nifer_cerbydau FROM cerbydau GROUP BY math_o_system_yriant
SELECT COUNT(*) AS "nifer_cerbydau" FROM cerbydau WHERE math_o_system_yriant IS NOT NULL
SELECT math_o_system_yriant FROM cerbydau GROUP BY math_o_system_yriant ORDER BY COUNT(*) DESC LIMIT 1
SELECT math_o_system_yriant, COUNT(*) AS cyfrif FROM cerbydau GROUP BY math_o_system_yriant ORDER BY cyfrif DESC LIMIT 1
SELECT cerbydau.id, MIN(cerbydau.cyflynyddol_tanwydd) AS isafswm, MAX(cerbydau.cyflynyddol_tanwydd) AS uchafswm, AVG(cerbydau.cyflynyddol_tanwydd) AS cyfartaledd FROM cerbydau GROUP BY cerbydau.id
SELECT cerbydau.id, MIN(cerbydau.cost_flynyddol_tanwydd) AS isafswm, MAX(cerbydau.cost_flynyddol_tanwydd) AS uchafswm, AVG(cerbydau.cost_flynyddol_tanwydd) AS cyfartaledd FROM cerbydau GROUP BY cerbydau.id
SELECT enw, blwyddyn_model FROM cerbydau WHERE cyfradd_economi_tanwydd_dinas < cyfradd_economi_tanwydd_priffordd OR cyfradd_economi_tanwydd_dinas = cyfradd_economi_tanwydd_priffordd
SELECT enw, blwyddyn_model FROM cerbydau WHERE cyfradd_economi_tanwydd_dinas < cyfradd_economi_tanwydd_priffordd OR cyfradd_economi_tanwydd_dinas = cyfradd_economi_tanwydd_priffordd
SELECT math_o_system_yriant, COUNT(*) AS nifer_cerbydau, AVG(cyflynyddol_tanwydd) AS cyfartaledd_cyflynyddol FROM cerbydau GROUP BY math_o_system_yriant HAVING COUNT(*) >= 2 ORDER BY nifer_cerbydau DESC
SELECT c.math_o_system_yriant, AVG(c.cyfradd_economi_tanwydd_gyfunol) AS cost_blynyddol_tanwydd FROM cerbydau c JOIN hanes_rhentu hr ON c.id = hr.id_cerbydau WHERE hr.id_cwsmer IN (SELECT id FROM cwsmeriaid) GROUP BY c.math_o_system_yriant HAVING COUNT(hr.id_cerbydau) >= 2
SELECT "enw", "oedran", "credyd_aelodaeth" FROM "cwsmeriaid"
SELECT enw, oedran, credyd_aelodaeth FROM "cwsmeriaid"
SELECT enw, oedran FROM cwsmeriaid ORDER BY credyd_aelodaeth DESC LIMIT 1
SELECT enw, oedran FROM cwsmeriaid WHERE credyd_aelodaeth = (SELECT MAX(credyd_aelodaeth) FROM cwsmeriaid)
SELECT AVG("oedran") AS "oedran_cyfartalog" FROM "cwsmeriaid" WHERE "credyd_aelodaeth" > (SELECT AVG("credyd_aelodaeth") FROM "cwsmeriaid")
SELECT AVG(oedran) AS oedran_cyfartalog FROM cwsmeriaid WHERE oedran > (SELECT AVG(oedran) FROM cwsmeriaid)
SELECT * FROM "gostyngiad"
SELECT * FROM gostyngiad
SELECT c.enw AS cerbyd_enw, SUM(h.cyfanswm_oriau) AS cyfanswm_oriau FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau GROUP BY c.id
SELECT cerbydau.enw AS enw, hanes_rhentu.cyfanswm_oriau AS cyfanswm_oriau FROM cerbydau JOIN hanes_rhentu ON cerbydau.id = hanes_rhentu.id_cerbydau GROUP BY cerbydau.id
SELECT cerbydau.enw FROM cerbydau WHERE cerbydau.id NOT IN (SELECT id_cerbydau FROM hanes_rhentu)
SELECT cerbydau.enw FROM cerbydau WHERE cerbydau.id NOT IN (SELECT id_cerbydau FROM hanes_rhentu)
SELECT cwsmeriaid.enw FROM cwsmeriaid JOIN hanes_rhentu ON cwsmeriaid.id = hanes_rhentu.id_cwsmer GROUP BY cwsmeriaid.id HAVING COUNT(hanes_rhentu.id) >= 2 ORDER BY COUNT(hanes_rhentu.id) DESC LIMIT 1
SELECT DISTINCT cwsmeriaid.enw FROM cwsmeriaid JOIN hanes_rhentu ON cwsmeriaid.id = hanes_rhentu.id_cwsmer GROUP BY cwsmeriaid.id HAVING COUNT(hanes_rhentu.id) >= 2
SELECT cerbydau.enw, cerbydau.blwyddyn_model FROM cerbydau JOIN hanes_rhentu ON cerbydau.id = hanes_rhentu.id_cerbydau GROUP BY cerbydau.id ORDER BY cyfanswm_oriau DESC LIMIT 1
SELECT c.enw, c.blwyddyn_model FROM cerbydau c JOIN hanes_rhentu hr ON c.id = hr.id_cerbydau GROUP BY c.id ORDER BY cyfanswm_oriau DESC LIMIT 1
SELECT cerbydau.enw FROM cerbydau JOIN hanes_rhentu ON cerbydau.id = hanes_rhentu.id_cerbydau GROUP BY cerbydau.id ORDER BY hanes_rhentu.cyfanswm_oriau DESC
SELECT cerbydau.enw FROM cerbydau JOIN hanes_rhentu ON cerbydau.id = hanes_rhentu.id_cerbydau GROUP BY cerbydau.id ORDER BY cyfanswm_oriau DESC
SELECT g.enw FROM gostyngiad g JOIN hanes_rhentu hr ON g.id = hr.id_gostyngiad GROUP BY g.id ORDER BY COUNT(hr.id) DESC LIMIT 1
SELECT g.enw FROM gostyngiad g JOIN hanes_rhentu hr ON g.id = hr.id_gostyngiad GROUP BY g.id ORDER BY COUNT(hr.id) DESC LIMIT 1
SELECT c.enw, c.math_o_system_yriant FROM cerbydau c JOIN hanes_rhentu h ON c.id = h.id_cerbydau WHERE h.cyfanswm_oriau > 30
SELECT c.enw, c.math_o_system_yriant FROM cerbydau c JOIN hanes_rhentu hr ON c.id = hr.id_cerbydau WHERE hr.cyfanswm_oriau > 30
SELECT math_o_system_yriant, AVG(cyfradd_economi_tanwydd_dinas) AS cyfradd_dinas, AVG(cyfradd_economi_tanwydd_priffordd) AS cyfradd_priffordd FROM cerbydau GROUP BY math_o_system_yriant
SELECT math_o_system_yriant, AVG(cyfradd_economi_tanwydd_dinas) AS cyfradd_dinas, AVG(cyfradd_economi_tanwydd_priffordd) AS cyfradd_priffordd FROM cerbydau GROUP BY math_o_system_yriant
SELECT AVG(sw_m_benthyciad) FROM benthyciadau_myfyriwr
SELECT AVG(sw_m_benthyciad) FROM benthyciadau_myfyriwr
SELECT m.data_bywgraffyddol, m.id_myfyriwr FROM "myfyrwyr" m WHERE (SELECT COUNT(*) FROM "dosbarthiadau" d WHERE d.id_myfyriwr = m.id_myfyriwr) >= 2 AND (SELECT COUNT(*) FROM "cadwn_ol" c WHERE c.id_myfyriwr = m.id_myfyriwr) < 2
SELECT m.data_bywgraffyddol, m.id_myfyriwr FROM "myfyrwyr" m WHERE ( SELECT COUNT(*) FROM "dosbarthiadau" d WHERE d.id_myfyriwr = m.id_myfyriwr ) >= 2 AND ( SELECT COUNT(*) FROM "cadwn_ol" c WHERE c.id_myfyriwr = m.id_myfyriwr ) < 2
SELECT a.manylion_athro FROM athrawon a JOIN dosbarthiadau d ON a.id_athro = d.id_athro WHERE d.manylion_dosbarth LIKE '%data%' AND NOT EXISTS ( SELECT 1 FROM dosbarthiadau d2 WHERE d2.id_athro = a.id_athro AND d2.manylion_dosbarth LIKE '%rhwyd%' )
SELECT a.manylion_athro FROM "athrawon" a JOIN "dosbarthiadau" d ON a.id_athro = d.id_athro WHERE d.manylion_dosbarth LIKE '%data%' AND d.manylion_dosbarth NOT LIKE '%rhwyd%'
SELECT "data_bywgraffyddol" FROM "myfyrwyr" WHERE "id_myfyriwr" NOT IN ( SELECT "id_myfyriwr" FROM "cadwn_ol" UNION SELECT "id_myfyriwr" FROM "benthyciadau_myfyriwr" )
SELECT m.data_bywgraffyddol FROM "myfyrwyr" m WHERE NOT EXISTS ( SELECT 1 FROM "cadwn_ol" c WHERE c.id_myfyriwr = m.id_myfyriwr ) AND NOT EXISTS ( SELECT 1 FROM "benthyciadau_myfyriwr" b WHERE b.id_myfyriwr = m.id_myfyriwr )
SELECT SUM(b.swm_benthyciad) AS swm, b.dyddiad_benthyciad FROM "benthyciadau_myfyriwr" b JOIN "cyflawniadau" c ON b."id_myfyriwr" = c."id_myfyriwr" GROUP BY b."id_myfyriwr" HAVING COUNT(c."id_cyflawniad") >= 2
SELECT SUM(b.swm_benthyciad), b.dyddiad_benthyciad FROM "benthyciadau_myfyriwr" b JOIN "cyflawniadau" c ON b."id_myfyriwr" = c."id_myfyriwr" GROUP BY b."id_myfyriwr" HAVING COUNT(c."id_cyflawniad") >= 2
SELECT a.manylion_athro, COUNT(d.id_dosbarth) FROM dosbarthiadau d JOIN athrawon a ON d.id_athro = a.id_athro GROUP BY a.id_athro ORDER BY COUNT(d.id_dosbarth) DESC LIMIT 1
SELECT a.manylion_athro, a.id_athro FROM athrawon a JOIN dosbarthiadau d ON a.id_athro = d.id_athro GROUP BY a.id_athro ORDER BY COUNT(d.id_dosbarth) DESC LIMIT 1
SELECT DISTINCT "disgrifiad_math_cadwn_ol" FROM "math_cadwn_ol_cyfeirio"
SELECT DISTINCT "disgrifiad_math_cadwn_ol" FROM "math_cadwn_ol_cyfeirio" WHERE "cod_math_cadwn_ol" IN ( SELECT "cod_math_cadwn_ol" FROM "cadwn_ol" )
SELECT m.manylion_myfyriwr AS "manylion_personol", c.manylion_cyfeiriad AS "disgrifiad_math_cyfeiriad" FROM "myfyrwyr" m JOIN "cyfeiriadau" c ON m.id_myfyriwr = c.id_cyfeiriad JOIN "cyfeiriadau_myfyrwyr" cm ON c.id_cyfeiriad = cm.id_cyfeiriad ORDER BY m.id_myfyriwr
SELECT m.id_myfyriwr, m.data_bywgraffyddol, m.manylion_myfyriwr, c.manylion_cyfeiriad, mc.disgrifiad_math_cyfeiriad FROM "myfyrwyr" m JOIN "cyfeiriadau_myfyrwyr" cmy ON m.id_myfyriwr = cmy.id_myfyriwr JOIN "cyfeiriadau" c ON cmy.id_cyfeiriad = c.id_cyfeiriad JOIN "mathau_cyfeiriad_cyfeirio" mc ON cmy.cod_math_cyfeiriad = mc.cod_math_cyfeiriad ORDER BY m.id_myfyriwr
SELECT c.manylion_cyfeiriad, m.data_bywgraffyddol FROM cyfeiriadau c JOIN myfyrwyr m ON c.id_cyfeiriad = m.id_myfyriwr
SELECT m.manylion_cyfeiriad, m.data_bywgraffyddol FROM "myfyrwyr" m LEFT JOIN "cyfeiriadau" c ON m.id_myfyriwr = c.id_cyfeiriad LEFT JOIN "cyfeiriadau_myfyrwyr" cm ON c.id_cyfeiriad = cm.id_cyfeiriad GROUP BY m.id_myfyriwr
SELECT "data_bywgraffyddol", "dyddiad_trawsgrifiad" FROM "myfyrwyr" JOIN "trawsgrifiadau" ON "myfyrwyr"."id_myfyriwr" = "trawsgrifiadau"."id_myfyriwr"
SELECT m.data_bywgraffyddol, t.dyddiad_trawsgrifiad FROM "myfyrwyr" m JOIN "trawsgrifiadau" t ON m.id_myfyriwr = t.id_myfyriwr ORDER BY m.id_myfyriwr
SELECT manylion_monitro_ymddygiad, COUNT(*) AS cyfrif FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad ORDER BY cyfrif DESC LIMIT 1
SELECT manylion_monitro_ymddygiad, COUNT(*) AS cyfrif FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad ORDER BY cyfrif DESC LIMIT 1
SELECT m.data_bywgraffyddol, m.manylion_myfyriwr FROM "myfyrwyr" m JOIN "monitro_ymddygiad" mo ON m.id_myfyriwr = mo.id_myfyriwr GROUP BY m.id_myfyriwr HAVING COUNT(*) > 1 ORDER BY COUNT(*) DESC LIMIT 1
SELECT "data_bywgraffyddol", "manylion_myfyriwr" FROM "myfyrwyr" WHERE "id_myfyriwr" IN ( SELECT "id_myfyriwr" FROM "monitro_ymddygiad" GROUP BY "id_myfyriwr" HAVING COUNT(*) >= 3 ) UNION SELECT "data_bywgraffyddol", "manylion_myfyriwr" FROM "myfyrwyr" WHERE "id_myfyriwr" IN ( SELECT "id_myfyriwr" FROM "monitro_ymddygiad" GROUP BY "id_myfyriwr" HAVING COUNT(*) = 1 ) ORDER BY "data_bywgraffyddol", "manylion_myfyriwr"
SELECT m.data_bywgraffyddol FROM "myfyrwyr" m JOIN "monitro_ymddygiad" mo ON m.id_myfyriwr = mo.id_myfyriwr GROUP BY m.id_myfyriwr ORDER BY COUNT(*) DESC LIMIT 1
SELECT m.data_bywgraffyddol, COUNT(DISTINCT m.id_myfyriwr) AS nifer FROM "myfyrwyr" m JOIN "monitro_ymddygiad" mo ON m.id_myfyriwr = mo.id_myfyriwr GROUP BY m.data_bywgraffyddol ORDER BY nifer DESC LIMIT 1
SELECT m.data_bywgraffyddol, d.dyddiad_digwyddiad FROM "myfyrwyr" m JOIN "digwyddiadau_myfyriwr" d ON m.id_myfyriwr = d.id_myfyriwr
SELECT m.data_bywgraffyddol, d.dyddiad_digwyddiad FROM "myfyrwyr" m JOIN "digwyddiadau_myfyriwr" d ON m.id_myfyriwr = d.id_myfyriwr
SELECT COUNT(*) AS nifer, m.cod_math_digwyddiad, m.disgrifiad_math_digwyddiad FROM digwyddiadau_myfyriwr d JOIN mathau_digwyddiad_cyfeirio m ON d.cod_math_digwyddiad = m.cod_math_digwyddiad GROUP BY m.cod_math_digwyddiad ORDER BY nifer DESC LIMIT 1
SELECT m.disgrifiad_math_digwyddiad, COUNT(*) AS nifer_myfyrwyr, m.cod_math_digwyddiad FROM digwyddiadau_myfyriwr d JOIN mathau_digwyddiad_cyfeirio m ON d.cod_math_digwyddiad = m.cod_math_digwyddiad GROUP BY m.cod_math_digwyddiad ORDER BY nifer_myfyrwyr DESC LIMIT 1
SELECT c.manylion_cyflawniad, m.disgrifiad_math_cyflawniad FROM cyflawniadau c JOIN math_cyflawniad_cyfeirio m ON c.cod_math_cyflawniad = m.cod_math_cyflawniad
SELECT c.manylion_cyflawniad, m.disgrifiad_math_cyflwniad FROM cyflawniadau c JOIN math_cyflawniad_cyfeirio m ON c.cod_math_cyflwniad = m.cod_math_cyflwniad
SELECT COUNT(DISTINCT a.id_athro) FROM "athrawon" a JOIN "dosbarthiadau" d ON a.id_athro = d.id_athro JOIN "myfyrwyr" m ON d.id_myfyriwr = m.id_myfyriwr WHERE m.id_myfyriwr NOT IN ( SELECT DISTINCT id_myfyriwr FROM "cyflawniadau" )
SELECT COUNT(DISTINCT a.id_athro) FROM "athrawon" a JOIN "dosbarthiadau" d ON a.id_athro = d.id_athro JOIN "myfyrwyr" m ON d.id_myfyriwr = m.id_myfyriwr WHERE m.id_myfyriwr NOT IN ( SELECT id_myfyriwr FROM "cyflawniadau" )
SELECT "dyddiad_trawsgrifiad", "manylion_trawsgrifiad" FROM "trawsgrifiadau"
SELECT dyddiad_trawsgrifiad, manylion_trawsgrifiad FROM trawsgrifiadau
SELECT cod_math_cyflawniad, manylion_cyflawniad, dyddiad_cyflawniad FROM cyflawniadau
SELECT cod_math_cyflawniad, manylion_cyflawniad, dyddiad_cyflawniad FROM cyflawniadau
SELECT dyddiad_ac_amser_dechrau_cadwn_ol, dyddiad_ac_amser_gorffen_cadwn_ol FROM cadwn_ol
SELECT dyddiad_ac_amser_dechrau_cadwn_ol, dyddiad_ac_amser_gorffen_cadwn_ol FROM cadwn_ol
SELECT "data_bywgraffyddol" FROM "myfyrwyr" WHERE "manylion_myfyriwr" LIKE '%Suite%'
SELECT "data_bywgraffyddol" FROM "myfyrwyr" WHERE "manylion_myfyriwr" LIKE '%Suite%'
SELECT a.manylion_athro, m.manylion_myfyriwr FROM "athrawon" a JOIN "dosbarthiadau" d ON a.id_athro = d.id_athro JOIN "myfyrwyr" m ON d.id_myfyriwr = m.id_myfyriwr
SELECT a.manylion_athro, m.manylion_myfyriwr FROM "athrawon" a JOIN "dosbarthiadau" d ON a.id_athro = d.id_athro JOIN "myfyrwyr" m ON d.id_myfyriwr = m.id_myfyriwr
SELECT COUNT(*) AS nifer_cyrsiau, id_athro, manylion_athro FROM dosbarthiadau GROUP BY id_athro ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT a.id_athro, COUNT(d.id_dosbarth) AS nifer_cyrsiau FROM dosbarthiadau d JOIN athrawon a ON d.id_athro = a.id_athro GROUP BY a.id_athro ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT COUNT(*) AS nifer_cyrsiau, myfyrwyr.id_myfyriwr FROM dosbarthiadau JOIN myfyrwyr ON dosbarthiadau.id_myfyriwr = myfyrwyr.id_myfyriwr GROUP BY myfyrwyr.id_myfyriwr ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT m.id_myfyriwr, COUNT(d.id_dosbarth) AS nifer_cyrsiau FROM myfyrwyr m JOIN dosbarthiadau d ON m.id_myfyriwr = d.id_myfyriwr GROUP BY m.id_myfyriwr ORDER BY nifer_cyrsiau DESC LIMIT 1
SELECT m.id_myfyriwr, m.manylion_myfyriwr FROM "myfyrwyr" AS m JOIN "benthyciadau_myfyriwr" AS b ON m.id_myfyriwr = b.id_myfyriwr GROUP BY m.id_myfyriwr HAVING COUNT(b.id_benthyciad_myfyriwr) = 2
SELECT "id_myfyriwr", "manylion_myfyriwr" FROM "myfyrwyr" WHERE "id_myfyriwr" IN ( SELECT "id_myfyriwr" FROM "benthyciadau_myfyriwr" WHERE "swm_benthyciad" = 2 )
SELECT m.cod_math_cadwn_ol, m.disgrifiad_math_cadwn_ol FROM "math_cadwn_ol_cyfeirio" m GROUP BY m.cod_math_cadwn_ol ORDER BY COUNT(*) ASC LIMIT 1
SELECT m.disgrifiad_math_cadwn_ol, COUNT(c.id_cadwn_ol) FROM cadwn_ol c JOIN math_cadwn_ol_cyfeirio m ON c.cod_math_cadwn_ol = m.cod_math_cadwn_ol GROUP BY m.cod_math_cadwn_ol ORDER BY COUNT(c.id_cadwn_ol) ASC LIMIT 1
SELECT m.data_bywgraffyddol, m.manylion_myfyriwr FROM "myfyrwyr" m JOIN "benthyciadau_myfyriwr" b ON m.id_myfyriwr = b.id_myfyriwr WHERE b.swm_benthyciad > (SELECT AVG(sw) FROM "benthyciadau_myfyriwr")
SELECT "data_bywgraffyddol", "manylion_myfyriwr" FROM "myfyrwyr" WHERE "id_myfyriwr" IN ( SELECT "id_myfyriwr" FROM "benthyciadau_myfyriwr" GROUP BY "id_myfyriwr" HAVING SUM("swm_benthyciad") > ( SELECT AVG("swm_benthyciad") FROM "benthyciadau_myfyriwr" ) )
SELECT MIN(dyddiad_benthyciad) FROM benthyciadau_myfyriwr
SELECT MIN(dyddiad_benthyciad) FROM benthyciadau_myfyriwr
SELECT m.data_bywgraffyddol FROM "myfyrwyr" m JOIN "benthyciadau_myfyriwr" b ON m.id_myfyriwr = b.id_myfyriwr ORDER BY b.swm_benthyciad ASC LIMIT 1
SELECT "data_bywgraffyddol" FROM "myfyrwyr" WHERE "id_myfyriwr" IN (SELECT "id_myfyriwr" FROM "benthyciadau_myfyriwr" ORDER BY "swm_benthyciad" ASC LIMIT 1)
SELECT t.dyddiad_trawsgrifiad FROM trawsgrifiadau t JOIN benthyciadau_myfyriwr b ON t.id_myfyriwr = b.id_myfyriwr WHERE b.swm_benthyciad = (SELECT MAX(b2.swm_benthyciad) FROM benthyciadau_myfyriwr b2 WHERE b2.id_myfyriwr = t.id_myfyriwr) ORDER BY b.swm_benthyciad DESC LIMIT 1
SELECT t.dyddiad_trawsgrifiad FROM "trawsgrifiadau" t JOIN "benthyciadau_myfyriwr" b ON t.id_myfyriwr = b.id_myfyriwr ORDER BY b.swm_benthyciad DESC LIMIT 1
SELECT a.manylion_athro FROM "athrawon" a JOIN "dosbarthiadau" d ON a.id_athro = d.id_athro JOIN "myfyrwyr" m ON d.id_myfyriwr = m.id_myfyriwr JOIN "trawsgrifiadau" t ON d.id_myfyriwr = t.id_myfyriwr ORDER BY t.dyddiad_trawsgrifiad LIMIT 1
SELECT a.manylion_athro FROM athrawon a JOIN dosbarthiadau d ON a.id_athro = d.id_athro JOIN benthyciadau_myfyriwr b ON d.id_myfyriwr = b.id_myfyriwr JOIN trawsgrifiadau t ON b.id_myfyriwr = t.id_myfyriwr ORDER BY t.dyddiad_trawsgrifiad DESC LIMIT 1
SELECT "myfyrwyr"."id_myfyriwr", SUM("benthyciadau_myfyriwr"."swm_benthyciad") AS cyfanswm_benthyciad FROM "benthyciadau_myfyriwr" JOIN "myfyrwyr" ON "benthyciadau_myfyriwr"."id_myfyriwr" = "myfyrwyr"."id_myfyriwr" GROUP BY "myfyrwyr"."id_myfyriwr"
SELECT "myfyrwyr"."id_myfyriwr", COALESCE(SUM("benthyciadau_myfyriwr"."swm_benthyciad"), 0) AS cyfanswm_benthyciad FROM "myfyrwyr" LEFT JOIN "benthyciadau_myfyriwr" ON "myfyrwyr"."id_myfyriwr" = "benthyciadau_myfyriwr"."id_myfyriwr" GROUP BY "myfyrwyr"."id_myfyriwr"
SELECT m.id_myfyriwr, m.data_bywgraffyddol, COUNT(d.id_dosbarth) AS cyfrif_cyrsiau FROM "myfyrwyr" m JOIN "dosbarthiadau" d ON m.id_myfyriwr = d.id_myfyriwr GROUP BY m.id_myfyriwr, m.data_bywgraffyddol
SELECT m.id_myfyriwr, m.data_bywgraffyddol, COUNT(DISTINCT d.id_digwyddiad) AS nifer_cyrsiau FROM "myfyrwyr" m LEFT JOIN "digwyddiadau_myfyriwr" d ON m.id_myfyriwr = d.id_myfyriwr GROUP BY m.id_myfyriwr, m.data_bywgraffyddol
SELECT COUNT(*) FROM "myfyrwyr" m WHERE EXISTS (SELECT 1 FROM "cadwn_ol" c WHERE c."id_myfyriwr" = m."id_myfyriwr" AND c."cod_math_cadwn_ol" = 'sessiwn cadw'n ôl')
SELECT COUNT(*) FROM "myfyrwyr" m INNER JOIN "cadwn_ol" c ON m."id_myfyriwr" = c."id_myfyriwr" WHERE c."cod_math_cadwn_ol" IS NOT NULL
SELECT m.cod_math_cyfeiriad, m.disgrifiad_math_cyfeiriad, COUNT(*) AS cyfrif FROM cyfeiriadau_myfyrwyr c JOIN mathau_cyfeiriad_cyfeirio m ON c.cod_math_cyfeiriad = m.cod_math_cyfeiriad GROUP BY m.cod_math_cyfeiriad ORDER BY cyfrif DESC LIMIT 1
SELECT m.cod_math_cyfeiriad, m.disgrifiad_math_cyfeiriad, COUNT(*) AS cyfrif FROM cyfeiriadau_myfyrwyr c JOIN mathau_cyfeiriad_cyfeirio m ON c.cod_math_cyfeiriad = m.cod_math_cyfeiriad GROUP BY m.cod_math_cyfeiriad ORDER BY cyfrif DESC LIMIT 1
SELECT m.data_bywgraffyddol FROM "myfyrwyr" m JOIN "digwyddiadau_myfyriwr" d ON m.id_myfyriwr = d.id_myfyriwr LEFT JOIN "benthyciadau_myfyriwr" b ON m.id_myfyriwr = b.id_myfyriwr WHERE b.id_benthyciad_myfyriwr IS NULL
SELECT m.data_bywgraffyddol FROM "myfyrwyr" m INNER JOIN "digwyddiadau_myfyriwr" d ON m.id_myfyriwr = d.id_myfyriwr WHERE m.id_myfyriwr NOT IN (SELECT id_myfyriwr FROM "benthyciadau_myfyriwr")
SELECT t.dyddiad_trawsgrifiad AS amser_dechrau, t.dyddiad_trawsgrifiad AS amser_gorffen FROM trawsgrifiadau t WHERE t.id_myfyriwr IN ( SELECT t2.id_myfyriwr FROM trawsgrifiadau t2 GROUP BY t2.id_myfyriwr HAVING COUNT(*) = 2 )
SELECT t.dyddiad_trawsgrifiad, t.dyddiad_trawsgrifiad FROM trawsgrifiadau t WHERE t.id_myfyriwr IN ( SELECT t2.id_myfyriwr FROM trawsgrifiadau t2 GROUP BY t2.id_myfyriwr HAVING COUNT(*) = 2 )
SELECT MIN(dyddiad_ac_amser_dechrau_cadwn_ol) FROM cadwn_ol
SELECT dyddiad_ac_amser_dechrau_cadwn_ol FROM cadwn_ol
SELECT DISTINCT enw FROM "awdur"
SELECT DISTINCT enw FROM awdur
SELECT enw, cyfeiriad FROM "cleient"
SELECT enw, cyfeiriad FROM "cleient"
SELECT teitl, isbn, pris_gwerthu FROM llyfr
SELECT l.teitl, l.isbn, l.pris_gwerthu FROM llyfr l
SELECT COUNT(*) AS faint_o_lyfrau FROM llyfr
SELECT COUNT(*) FROM llyfr
SELECT COUNT(*) AS faint_o_awduron FROM "awdur"
SELECT COUNT(*) FROM awdur
SELECT COUNT(*) AS faint_o_gleientiaid FROM "cleient"
SELECT COUNT(*) FROM "cleient"
SELECT enw, cyfeiriad FROM "cleient" ORDER BY enw
SELECT enw, cyfeiriad FROM "cleient" ORDER BY enw
SELECT l.teitl, a.enw FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur
SELECT DISTINCT l.teitl, l.teitl AS enwau_holl_lyfrau FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE a.enw IS NOT NULL
SELECT a.id_archeb, c.enw FROM archebion a JOIN "cleient" c ON a.id_cleient = c.id_cleient
SELECT a.dyddiad_archeb, c.enw FROM archebion a JOIN "cleient" c ON a.id_cleient = c.id_cleient
SELECT DISTINCT a.enw, COUNT(l.isbn) AS nifer_llyfrau FROM awdur a JOIN llyfr_awdur la ON a.id_awdur = la.awdur GROUP BY a.id_awdur
SELECT a.enw, COUNT(l.isbn) FROM "awdur" a JOIN "llyfr_awdur" la ON a.id_awdur = la.awdur GROUP BY a.id_awdur
SELECT l.isbn, COUNT(a.id_archeb) AS nifer_archebion FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON la.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb GROUP BY l.isbn
SELECT l.llyfr.isbn, COUNT(a.id_archeb) AS nifer_archebu FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON la.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb GROUP BY l.isbn
SELECT llyfr.isbn, SUM(archeb_lyfrau.swm) AS cyfanswm FROM archeb_lyfrau JOIN llyfr ON archeb_lyfrau.isbn = llyfr.isbn GROUP BY llyfr.isbn
SELECT l.llyfr.isbn, SUM(al.swm) AS cyfanswm FROM "llyfr_awdur" al JOIN "llyfr" l ON al.isbn = l.isbn GROUP BY l.isbn
SELECT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb GROUP BY l.isbn ORDER BY COUNT(a.id_archeb) DESC LIMIT 1
SELECT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn GROUP BY l.isbn ORDER BY COUNT(al.id_archeb) DESC LIMIT 1
SELECT l.teitl, l.pris_prynu FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb WHERE a.dyddiad_archeb = ( SELECT MAX(a2.dyddiad_archeb) FROM archebion a2 )
SELECT l.teitl, l.pris_prynu FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb GROUP BY l.isbn ORDER BY COUNT(a.id_archeb) DESC LIMIT 1
SELECT DISTINCT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn
SELECT DISTINCT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb WHERE a.dyddiad_archeb < datetime('now') ORDER BY l.teitl
SELECT DISTINCT "enw" FROM "cleient" WHERE "id_cleient" IN ( SELECT DISTINCT "id_cleient" FROM "archebion" )
SELECT DISTINCT "enw" FROM "cleient" WHERE "id_cleient" IN (SELECT DISTINCT "id_cleient" FROM "archebion")
SELECT c.enw, COUNT(a.id_archeb) AS nifer_archebion FROM "cleient" c JOIN "archebion" a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient, c.enw
SELECT c.enw, COUNT(a.id_archeb) AS nifer_archebau FROM "cleient" c JOIN "archebion" a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient, c.enw
SELECT enw FROM cleient WHERE id_cleient = (SELECT id_cleient FROM archebion GROUP BY id_cleient ORDER BY COUNT(*) DESC LIMIT 1)
SELECT enw FROM cleient WHERE id_cleient IN (SELECT id_cleient FROM archebion GROUP BY id_cleient ORDER BY COUNT(*) DESC LIMIT 1)
SELECT c.enw, SUM(al.swm) AS cyfanswm_llyfrau FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb GROUP BY c.id_cleient, c.enw
SELECT c.enw, SUM(al.swm) AS cyfanswm_llyfrau FROM "cleient" c JOIN "archebion" a ON c.id_cleient = a.id_cleient JOIN "archeb_lyfrau" al ON a.id_archeb = al.id_archeb GROUP BY c.id_cleient, c.enw
SELECT c.enw FROM cleient c JOIN archebion a ON c.id_cleient = a.id_cleient JOIN archeb_lyfrau al ON a.id_archeb = al.id_archeb GROUP BY c.id_cleient ORDER BY SUM(al.swm) DESC LIMIT 1
SELECT c.enw FROM "cleient" c JOIN "archebion" a ON c.id_cleient = a.id_cleient JOIN "archeb_lyfrau" al ON a.id_archeb = al.id_archeb GROUP BY c.id_cleient ORDER BY SUM(al.swm) DESC LIMIT 1
SELECT teitl FROM llyfr WHERE isbn NOT IN (SELECT DISTINCT isbn FROM archeb_lyfrau)
SELECT teitl FROM llyfr WHERE isbn NOT IN (SELECT DISTINCT isbn FROM archeb_lyfrau)
SELECT DISTINCT enw FROM "cleient" WHERE "id_cleient" NOT IN (SELECT DISTINCT "id_cleient" FROM "archebion")
SELECT DISTINCT enw FROM "cleient" WHERE "id_cleient" NOT IN (SELECT DISTINCT "id_cleient" FROM "archebion")
SELECT MIN(pris_gwerthu) AS pris_isaf, MAX(pris_gwerthu) AS pris_uchaf FROM llyfr
SELECT MIN(pris_gwerthu) AS bris_isaf, MAX(pris_gwerthu) AS bris_uchaf FROM llyfr
SELECT AVG(l.pris_prynu) AS pris_prynu_cyfartalog, AVG(l.pris_gwerthu) AS pris_gwerthu_cyfartalog FROM llyfr l
SELECT AVG(l.pris_prynu) AS prynu_cyfartalog, AVG(l.pris_gwerthu) AS gwerthu_cyfartalog FROM llyfr l
SELECT MAX(pris_gwerthu - pris_prynu) AS gwahaniaeth_mwyaf FROM llyfr
SELECT MAX(pris_gwerthu - pris_prynu) AS gwahaniaeth_mwyaf FROM llyfr
SELECT teitl FROM llyfr WHERE pris_gwerthu > (SELECT AVG(pris_gwerthu) FROM llyfr)
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON la.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb WHERE l.pris_gwerthu > (SELECT AVG(llyfr.pris_gwerthu) FROM llyfr) ORDER BY l.teitl
SELECT teitl FROM llyfr ORDER BY pris_gwerthu ASC LIMIT 1
SELECT teitl, pris_gwerthu FROM llyfr WHERE pris_gwerthu = (SELECT MIN(pris_gwerthu) FROM llyfr)
SELECT teitl FROM llyfr ORDER BY pris_prynu DESC
SELECT teitl, MAX(pris_prynu) AS pris_max FROM llyfr GROUP BY teitl
SELECT AVG(l.pris_gwerthu) AS cyfartalog_pris FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON la.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient JOIN awdur au ON la.awdur = au.id_awdur WHERE au.enw = 'George Orwell'
SELECT AVG(l.pris_gwerthu) AS bris_gwerthu_cyfartalog FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN cleient c ON a.id_cleient = c.id_cleient JOIN awdur au ON la.awdur = au.id_awdur WHERE au.enw = 'George Orwell'
SELECT llyfr.pris_gwerthu FROM llyfr JOIN llyfr_awdur ON llyfr.isbn = llyfr_awdur.isbn JOIN awdur ON llyfr_awdur.awdur = awdur.id_awdur WHERE awdur.enw = 'Plato'
SELECT llyfr.pris_gwerthu FROM llyfr JOIN llyfr_awdur ON llyfr.isbn = llyfr_awdur.isbn JOIN awdur ON llyfr_awdur.awdur = awdur.id_awdur WHERE awdur.enw = 'Plato'
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn WHERE la.awdur = (SELECT id_awdur FROM awdur WHERE enw = 'George Orwell') ORDER BY l.pris_gwerthu ASC LIMIT 1
SELECT teitl FROM llyfr WHERE awdur = 'George Orwell' ORDER BY pris_gwerthu ASC LIMIT 1
SELECT teitl FROM llyfr WHERE awdur = (SELECT enw FROM awdur WHERE enw = 'Plato') AND pris_prynu < (SELECT AVG(pris_gwerthu) FROM llyfr)
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE a.enw = 'Plato' AND l.pris_gwerthu < (SELECT AVG(pris_gwerthu) FROM llyfr)
SELECT a.enw FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE l.teitl = 'Balchder a Rhagfarn'
SELECT enw FROM llyfr WHERE teitl = 'Balchder a Rhagfarn'
SELECT teitl FROM llyfr WHERE awdur IN (SELECT id_awdur FROM awdur WHERE enw LIKE '%Plato%')
SELECT l.teitl FROM llyfr l JOIN llyfr_awdur la ON l.isbn = la.isbn JOIN awdur a ON la.awdur = a.id_awdur WHERE a.enw LIKE '%Plato%'
SELECT COUNT(*) AS faint FROM archebion JOIN archeb_lyfrau ON archebion.id_archeb = archeb_lyfrau.id_archeb JOIN llyfr ON archeb_lyfrau.isbn = llyfr.isbn WHERE llyfr.teitl = 'Balchder a Rhagfarn'
SELECT COUNT(*) AS nifer_archebion FROM archebion WHERE id_cleient IN ( SELECT id_cleient FROM "cleient" WHERE cyfeiriad = 'Balchder a Rhagfarn' )
SELECT archebion.id_archeb FROM archebion JOIN archeb_lyfrau ON archebion.id_archeb = archeb_lyfrau.id_archeb JOIN llyfr ON archeb_lyfrau.isbn = llyfr.isbn WHERE (llyfr.teitl = 'Balchder a Rhagfarn' OR llyfr.teitl = 'Y Tywysog Bach') GROUP BY archebion.id_archeb HAVING COUNT(DISTINCT llyfr.teitl) = 2
SELECT id_archeb FROM archeb_lyfrau WHERE llyfr.teitl IN ('Balchder', 'Rhagfarn', 'Y Tywysog Bach') GROUP BY id_archeb HAVING COUNT(DISTINCT llyfr.teitl) = 2
SELECT DISTINCT llyfr.isbn FROM llyfr JOIN archeb_lyfrau ON llyfr.isbn = archeb_lyfrau.isbn JOIN archebion ON archeb_lyfrau.id_archeb = archebion.id_archeb JOIN "cleient" ON archebion.id_cleient = "cleient".id_cleient WHERE "cleient".enw IN ('Peter Doe', 'James Smith')
SELECT DISTINCT "llyfr".isbn FROM "llyfr_awdur" JOIN "archebion" ON "llyfr_awdur"."id_archeb" = "archebion"."id_archeb" JOIN "cleient" ON "archebion"."id_cleient" = "cleient"."id_cleient" WHERE "cleient"."enw" IN ('Peter Doe', 'James Smith')
SELECT l.teitl FROM llyfr l JOIN archeb_lyfrau al ON l.isbn = al.isbn JOIN archebion a ON al.id_archeb = a.id_archeb JOIN "cleient" c ON a.id_cleient = c.id_cleient WHERE c.enw = 'Peter Doe' AND c.enw != 'James Smith'
SELECT l.teitl FROM "llyfr" l JOIN "archeb_lyfrau" al ON l.isbn = al.isbn JOIN "archebion" a ON al.id_archeb = a.id_archeb JOIN "cleient" c ON a.id_cleient = c.id_cleient WHERE c.enw = 'Peter Doe' AND NOT EXISTS ( SELECT 1 FROM "archebion" a2 JOIN "cleient" c2 ON a2.id_cleient = c2.id_cleient WHERE c2.enw = 'James Smith' AND EXISTS ( SELECT 1 FROM "archeb_lyfrau" al2 WHERE al2.id_archeb = a2.id_archeb AND al2.isbn = l.isbn ) )
SELECT DISTINCT c.enw FROM "cleient" c JOIN "archebion" a ON c.id_cleient = a.id_cleient JOIN "archeb_lyfrau" al ON a.id_archeb = al.id_archeb JOIN "llyfr" l ON al.isbn = l.isbn WHERE l.teitl = 'Balchder a Rhagfarn'
SELECT DISTINCT c.enw FROM "cleient" c JOIN "archebion" a ON c.id_cleient = a.id_cleient JOIN "archeb_lyfrau" al ON a.id_archeb = al.id_archeb JOIN "llyfr" l ON al.isbn = l.isbn WHERE l.teitl IN ('Balchder', 'Rhagfarn')
SELECT COUNT(*) FROM "llyfr"
SELECT teitl FROM "llyfr" ORDER BY "sain"
SELECT teitl FROM "llyfr" ORDER BY tudalennau DESC
SELECT "math", "rhyddhau" FROM "llyfr"
SELECT "llyfr"."teitl", MIN("llyfr"."penodau") AS penodau_leiaf, MAX("llyfr"."penodau") AS penodau_fwyaf FROM "llyfr" GROUP BY "llyfr"."id_llyfr"
SELECT teitl FROM "llyfr" WHERE "math" != 'Bardd'
SELECT AVG(sgor) FROM "adolygiad"
SELECT "teitl", "sgor" FROM "adolygiad" JOIN "llyfr" ON "adolygiad"."id_llyfr" = "llyfr"."id_llyfr"
SELECT sgor FROM adolygiad a llyfr WHERE llyfr.id_llyfr = adolygiad.id_llyfr ORDER BY llyfr.penodau DESC LIMIT 1
SELECT "safle" FROM "adolygiad" WHERE "id_llyfr" IN (SELECT "id_llyfr" FROM "llyfr" ORDER BY "tudalennau" ASC LIMIT 1)
SELECT "teitl" FROM "llyfr" WHERE "id_llyfr" = (SELECT "id_llyfr" FROM "adolygiad" ORDER BY "safle" DESC LIMIT 1)
SELECT AVG(a.darllenwyr_mewn_miliynau) FROM "adolygiad" a JOIN "llyfr" l ON a.id_llyfr = l.id_llyfr WHERE l.math = 'Nofel'
SELECT "math", COUNT(*) AS nifer FROM "llyfr" GROUP BY "math"
SELECT math, COUNT(*) AS cyfrif FROM "llyfr" GROUP BY math ORDER BY cyfrif DESC LIMIT 1
SELECT "math" FROM "llyfr" WHERE "tudalennau" >= 3 GROUP BY "math"
SELECT "teitl" FROM "llyfr" JOIN "adolygiad" ON "llyfr"."id_llyfr" = "adolygiad"."id_llyfr" ORDER BY "adolygiad"."sgor" ASC
SELECT "teitl", "sain" FROM "llyfr" ORDER BY "adolygiad"."darllenwyr_mewn_miliynau" DESC
SELECT COUNT(*) FROM "llyfr" WHERE "id_llyfr" NOT IN (SELECT DISTINCT "id_llyfr" FROM "adolygiad")
SELECT DISTINCT "math" FROM "llyfr" WHERE "penodau" > 75 OR "penodau" < 50
SELECT COUNT(DISTINCT "math") FROM "llyfr"
SELECT "llyfr"."math", "llyfr"."teitl" FROM "llyfr" WHERE "llyfr"."id_llyfr" NOT IN (SELECT "id_llyfr" FROM "adolygiad")
SELECT COUNT(*) AS "Faint o gwsmeriaid" FROM "cwsmer"
SELECT COUNT(*) FROM "cwsmer"
SELECT "enw" FROM "cwsmer" ORDER BY "lefel_aelodaeth" ASC
SELECT "enw" FROM "cwsmer" ORDER BY "lefel_aelodaeth" ASC
SELECT "cenedligrwydd", "credyd_cerdyn" FROM "cwsmer"
SELECT "cenedligrwydd", "credyd_cerdyn" FROM "cwsmer"
SELECT enw FROM "cwsmer" WHERE "cenedligrwydd" IN ('Lloegr', 'Awstralia')
SELECT enw FROM cwsmer WHERE cenedligrwydd IN ('Lloegr', 'Awstralia')
SELECT AVG("credyd_cerdyn") FROM "cwsmer" WHERE "lefel_aelodaeth" > 1
SELECT AVG("credyd_cerdyn") FROM "cwsmer" WHERE "lefel_aelodaeth" > 1
SELECT "credyd_cerdyn" FROM "cwsmer" ORDER BY "lefel_aelodaeth" DESC LIMIT 1
SELECT "credyd_cerdyn" FROM "cwsmer" ORDER BY "lefel_aelodaeth" DESC LIMIT 1
SELECT "cenedligrwydd", COUNT(*) AS nifer_cwsmeriaid FROM "cwsmer" GROUP BY "cenedligrwydd"
SELECT "cenedligrwydd", COUNT(*) AS nifer_cwsmeriaid FROM "cwsmer" GROUP BY "cenedligrwydd"
SELECT "cenedligrwydd", COUNT(*) AS cyfrif FROM "cwsmer" GROUP BY "cenedligrwydd" ORDER BY cyfrif DESC LIMIT 1
SELECT cenedligrwydd, COUNT(*) AS nifer FROM "cwsmer" GROUP BY cenedligrwydd ORDER BY nifer DESC LIMIT 1
SELECT c.cenedligrwydd FROM "cwsmer" c WHERE c.credyd_cerdyn < 50 OR c.credyd_cerdyn > 75
SELECT DISTINCT cangen.lleoliad_y_swyddfa FROM cangen JOIN archeb_cwsmer ON cangen.id_cangen = archeb_cwsmer.id_cangen JOIN cwsmer ON archeb_cwsmer.id_cwsmer = cwsmer.id_cwsmer WHERE cwsmer.credyd_cerdyn > 50 AND cwsmer.credyd_cerdyn < 75
SELECT cwsmer.enw, archeb_cwsmer.enw_saig FROM cwsmer JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer
SELECT cwsmer.enw AS enw_cwsmer, archeb_cwsmer.enw_saig AS enw_saig FROM archeb_cwsmer JOIN cwsmer ON archeb_cwsmer.id_cwsmer = cwsmer.id_cwsmer
SELECT cwsmer.enw, archeb_saig.enw_saig FROM cwsmer JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer ORDER BY archeb_cwsmer.maint ASC
SELECT cwsmer.enw AS enw_cwsmer, archeb_saig.enw_saig AS enw_saig FROM archeb_cwsmer JOIN cwsmer ON archeb_cwsmer.id_cwsmer = cwsmer.id_cwsmer ORDER BY archeb_cwsmer.maint DESC
SELECT cwsmer.enw, SUM(archeb_cwsmer.maint) AS cyfanswm_meintiau FROM cwsmer JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer GROUP BY cwsmer.id_cwsmer
SELECT cwsmer.enw AS enw_cwsmer, SUM(archeb_cwsmer.maint) AS cyfanswm_maint FROM cwsmer JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer GROUP BY cwsmer.id_cwsmer, cwsmer.enw
SELECT cwsmer.enw FROM cwsmer JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer GROUP BY cwsmer.id_cwsmer HAVING SUM(archeb_cwsmer.maint) > 1
SELECT cwsmer.enw FROM cwsmer JOIN archeb_cwsmer ON cwsmer.id_cwsmer = archeb_cwsmer.id_cwsmer GROUP BY cwsmer.id_cwsmer HAVING SUM(archeb_cwsmer.maint) > 1
SELECT DISTINCT "rheolwr" FROM "cangen"
SELECT DISTINCT "rheolwr" FROM "cangen"
SELECT "enw" FROM "cwsmer" WHERE "id_cwsmer" NOT IN (SELECT DISTINCT "id_cwsmer" FROM "archeb_cwsmer")
SELECT "enw" FROM "cwsmer" WHERE "id_cwsmer" NOT IN (SELECT DISTINCT "id_cwsmer" FROM "archeb_cwsmer")
SELECT COUNT(*) AS faint FROM aelod
SELECT "enw" FROM "aelod" ORDER BY "oedran" ASC
SELECT "enw", "cenedligrwydd" FROM "aelod"
SELECT enw FROM "aelod" WHERE "cenedligrwydd" != 'Lloegr'
SELECT enw FROM aelod WHERE oedran = 19 OR oedran = 20
SELECT enw FROM aelod WHERE oedran = (SELECT MAX(oedran) FROM aelod)
SELECT "cenedligrwydd", COUNT(*) AS nifer_aelodau FROM "aelod" GROUP BY "cenedligrwydd"
SELECT "cenedligrwydd" AS "cenedligrwydd", COUNT(*) AS "nifer" FROM "aelod" GROUP BY "cenedligrwydd" ORDER BY "nifer" DESC LIMIT 1
SELECT DISTINCT "cenedligrwydd" FROM "aelod" WHERE "oedran" >= 2
SELECT a.enw_clwb, a.arweinydd_tim FROM "clwb" a JOIN "arweinydd_clwb" b ON a.id_clwb = b.id_clwb
SELECT DISTINCT arweinydd_tim FROM arweinydd_clwb WHERE id_clwb IN (SELECT id_clwb FROM clwb WHERE safle_cyffredinol > 100)
SELECT DISTINCT a.enw FROM "aelod" a JOIN "arweinydd_clwb" ac ON a.id_aelod = ac.id_aelod JOIN "clwb" c ON ac.id_clwb = c.id_clwb WHERE ac.blwyddyn_ymuno < 2018
SELECT a.enw FROM "aelod" a JOIN "arweinydd_clwb" ac ON a.id_aelod = ac.id_aelod JOIN "clwb" c ON ac.id_clwb = c.id_clwb WHERE c.enw_clwb = 'Houston'
SELECT enw FROM aelod WHERE id_aelod NOT IN (SELECT id_aelod FROM arweinydd_clwb)
SELECT DISTINCT "cenedligrwydd" FROM "aelod" WHERE "oedran" < 22 OR "oedran" >= 19
SELECT AVG(a.oedran) FROM "arweinydd_clwb" a JOIN "aelod" a2 ON a.id_aelod = a2.id_aelod
SELECT enw_clwb FROM clwb WHERE enw_clwb LIKE '%state%'
SELECT DISTINCT i.is_setiau_dogfen.enw_is_set_dogfen FROM "is_setiau_dogfen" i JOIN "dogfennau_mewn_casgliadau" d ON i.id_is_set_dogfen = d.id_gwrthrych_dogfen JOIN "casgliadau" c ON d.id_casgliad = c.id_casgliad
SELECT enw_is_set_casgliad FROM is_setiau_casgliad
SELECT * FROM "is_setiau_casgliad" WHERE "enw_is_set_casgliad" = 'Prif gasgliad'
SELECT c.disgrifiad_casgliad, c.enw_casgliad FROM casgliadau c JOIN dogfennau_mewn_casgliadau dmc ON c.id_casgliad = dmc.id_casgliad JOIN gwrthrychau_dogfen gd ON dmc.id_gwrthrych_dogfen = gd.id_gwrthrych_dogfen JOIN aelodau_is_set_dogfen aisd ON gd.id_gwrthrych_dogfen = aisd.id_gwrthrych_dogfen JOIN is_setiau_dogfen isd ON aisd.id_is_set_dogfen = isd.id_is_set_dogfen WHERE isd.enw_is_set_dogfen = 'Prif gasgliad'
SELECT DISTINCT "enw_is_set_dogfen" FROM "is_setiau_dogfen" WHERE "id_is_set_dogfen" IN ( SELECT DISTINCT "id_gwrthrych_dogfen" FROM "gwrthrychau_dogfen" WHERE "id_gwrthrych_dogfen" IN ( SELECT "id_gwrthrych_dogfen" FROM "dogfennau_mewn_casgliadau" ) )
SELECT enw_is_set_dogfen FROM "is_setiau_dogfen"
SELECT * FROM "is_setiau_dogfen" WHERE "enw_is_set_dogfen" = 'Gorau ar gyfer 2000'
SELECT * FROM "is_setiau_dogfen" WHERE "enw_is_set_dogfen" = 'Gorau ar gyfer 2000'
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen
SELECT id_gwrthrych_dogfen FROM "gwrthrychau_dogfen"
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT gwrthrych_dogfen.enw_gwrthrych_dogfen FROM gwrthrychau_dogfen AS gwrthrych_dogfen JOIN aelodau_is_set_dogfen AS aelodau ON gwrthrych_dogfen.id_gwrthrych_dogfen = aelodau.id_gwrthrych_dogfen WHERE aelodau.id_is_set_dogfen = (SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Marlin')
SELECT perchennog FROM gwrthrychau_dogfen WHERE disgrifiad = 'Casgliad Braeden'
SELECT DISTINCT perchennog FROM gwrthrychau_dogfen WHERE disgrifiad_casgliad = 'Casgliad Braeden'
SELECT perchennog FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant = ( SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_is_set_dogfen = ( SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Marlin' ) )
SELECT "perchennog" FROM "gwrthrychau_dogfen" WHERE "perchennog" = 'Marlin'
SELECT DISTINCT d.disgrifiad FROM "gwrthrychau_dogfen" d WHERE d.id_gwrthrych_dogfen_rhiant IS NOT NULL
SELECT DISTINCT "disgrifiad" FROM "gwrthrychau_dogfen" WHERE "id_gwrthrych_dogfen_rhiant" IS NOT NULL
SELECT COUNT(*) AS faint FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT COUNT(*) AS nifer_dogfennau FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT DISTINCT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant IS NULL
SELECT DISTINCT gwrthrych.dogfen.enw_is_set_dogfen FROM gwrthrychau_dogfen gwrthrych LEFT JOIN aelodau_is_set_dogfen aelodau ON gwrthrych.id_gwrthrych_dogfen = aelodau.id_gwrthrych_dogfen WHERE aelodau.id_is_set_dogfen IS NULL
SELECT gwrthrych_dogfen.id_gwrthrych_dogfen AS id_dogfen, COUNT(*) AS nifer FROM gwrthrychau_dogfen AS gwrthrych_dogfen JOIN dogfennau_mewn_casgliadau AS dogfennau_mewn_casgliadau ON gwrthrych_dogfen.id_gwrthrych_dogfen = dogfennau_mewn_casgliadau.id_gwrthrych_dogfen GROUP BY gwrthrych_dogfen.id_gwrthrych_dogfen
SELECT COUNT(*) AS nifer_dogfennau_plentyn, gwrthrych_dogfen_rhiant.enw_is_set_dogfen, SUM(CASE WHEN gwrthrych_dogfen_rhiant.id_gwrthrych_dogfen_rhiant = gwrthrych_dogfen.id_gwrthrych_dogfen THEN 1 ELSE 0 END) AS nifer_dogfennau_rhiant FROM gwrthrychau_dogfen AS gwrthrych_dogfen JOIN aelodau_is_set_dogfen AS aelodau ON gwrthrych_dogfen.id_gwrthrych_dogfen = aelodau.id_gwrthrych_dogfen JOIN is_setiau_dogfen AS gwrthrych_dogfen_rhiant ON aelodau.id_gwrthrych_dogfen_cysylltiedig = gwrthrych_dogfen_rhiant.id_is_set_dogfen GROUP BY gwrthrych_dogfen_rhiant.id_is_set_dogfen
SELECT enw_casgliad FROM casgliadau
SELECT enw_casgliad FROM casgliadau
SELECT disgrifiad_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau'
SELECT disgrifiad_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau'
SELECT enw_casgliad FROM casgliadau WHERE id_casgliad = (SELECT id_casgliad_rhiant FROM casgliadau WHERE enw_casgliad = 'Braf')
SELECT enw_casgliad FROM casgliadau WHERE id_casgliad_rhiant IN (SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = 'Braf')
SELECT enw_casgliad FROM casgliadau c1 WHERE NOT EXISTS ( SELECT 1 FROM casgliadau c2 WHERE c2.id_casgliad_rhiant = c1.id_casgliad )
SELECT enw_casgliad FROM casgliadau WHERE id_casgliad NOT IN ( SELECT id_casgliad_rhiant FROM casgliadau )
SELECT gwrthrych_dogfen.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS gwrthrych_dogfen JOIN aelodau_is_set_dogfen AS aelodau ON gwrthrych_dogfen.id_gwrthrych_dogfen = aelodau.id_gwrthrych_dogfen GROUP BY gwrthrych_dogfen.id_gwrthrych_dogfen HAVING COUNT(aelodau.id_is_set_dogfen) > 1
SELECT gwrthrych.dogfen.enw_is_set_dogfen FROM gwrthrychau_dogfen AS gwrthrych.dogfen JOIN aelodau_is_set_dogfen AS aelod ON gwrthrych.dogfen.id_gwrthrych_dogfen = aelod.id_gwrthrych_dogfen WHERE aelod.id_is_set_dogfen IN ( SELECT id_is_set_dogfen FROM aelodau_is_set_dogfen GROUP BY id_gwrthrych_dogfen HAVING COUNT(*) > 1 )
SELECT COUNT(*) AS faint FROM casgliadau WHERE enw_casgliad = 'Gorau' AND id_casgliad IN ( SELECT id_casgliad FROM dogfennau_mewn_casgliadau WHERE id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_is_set_dogfen IN ( SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'plentyn' ) ) )
SELECT COUNT(*) AS nifer FROM casgliadau c1 WHERE c1.enw_casgliad = 'Gorau' AND EXISTS ( SELECT 1 FROM casgliadau c2 WHERE c2.id_casgliad = c1.id_casgliad AND c2.enw_casgliad LIKE '%plentyn%' )
SELECT gwrthrych_dogfen.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen AS aelod JOIN is_setiau_dogfen AS set_dogfen ON aelod.id_is_set_dogfen = set_dogfen.id_is_set_dogfen WHERE set_dogfen.enw_is_set_dogfen = 'Ransom' JOIN aelodau_is_set_dogfen AS aelod2 ON aelod.id_gwrthrych_dogfen = aelod2.id_gwrthrych_dogfen_cysylltiedig JOIN gwrthrychau_dogfen AS gwrthrych_dogfen ON aelod2.id_gwrthrych_dogfen_cysylltiedig = gwrthrych_dogfen.id_gwrthrych_dogfen
SELECT gwrthrych_dogfen.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen AS aelod JOIN is_setiau_dogfen AS set_dogfen ON aelod.id_is_set_dogfen = set_dogfen.id_is_set_dogfen WHERE set_dogfen.enw_is_set_dogfen = 'Ransom' JOIN gwrthrychau_dogfen AS gwrthrych_dogfen ON aelod.id_gwrthrych_dogfen_cysylltiedig = gwrthrych_dogfen.id_gwrthrych_dogfen
SELECT a.id_is_set_casgliad, a.enw_is_set_casgliad, COUNT(d.id_casgliad) AS nifer_casgliadau FROM "is_setiau_casgliad" a JOIN "aelodau_is_set_casgliad" b ON a.id_is_set_casgliad = b.id_is_set_casgliad JOIN "casgliadau" d ON b.id_casgliad = d.id_casgliad GROUP BY a.id_is_set_casgliad, a.enw_is_set_casgliad
SELECT i.is_set_enw, COUNT(c.id_casgliad) AS nifer_casgliadau FROM "is_setiau_casgliad" i JOIN "casgliadau" c ON i.id_is_set_casgliad = c.id_casgliad GROUP BY i.id_is_set_casgliad, i.is_set_enw
SELECT gwrthrych_dogfen.id_gwrthrych_dogfen, COUNT(aelodau.id_gwrthrych_dogfen) AS nifer_plant FROM gwrthrychau_dogfen JOIN aelodau_is_set_dogfen ON gwrthrychau_dogfen.id_gwrthrych_dogfen = aelodau_is_set_dogfen.id_gwrthrych_dogfen GROUP BY gwrthrychau_dogfen.id_gwrthrych_dogfen ORDER BY nifer_plant DESC LIMIT 1
SELECT COUNT(*) AS nifer_plant FROM gwrthrychau_dogfen JOIN aelodau_is_set_dogfen ON gwrthrychau_dogfen.id_gwrthrych_dogfen = aelodau_is_set_dogfen.id_gwrthrych_dogfen JOIN is_setiau_dogfen ON aelodau_is_set_dogfen.id_is_set_dogfen = is_setiau_dogfen.id_is_set_dogfen
SELECT gwrthrych_dogfen.id_gwrthrych_dogfen, COUNT(aelodau.id_gwrthrych_dogfen_cysylltiedig) AS nifer_cysylltiedig FROM gwrthrychau_dogfen gwrthrych_dogfen JOIN aelodau_is_set_dogfen aelodau ON gwrthrych_dogfen.id_gwrthrych_dogfen = aelodau.id_gwrthrych_dogfen GROUP BY gwrthrych_dogfen.id_gwrthrych_dogfen ORDER BY nifer_cysylltiedig ASC LIMIT 1
SELECT gwrthrych.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS gwrthrych JOIN dogfennau_mewn_casgliadau AS dogfennau ON gwrthrych.id_gwrthrych_dogfen = dogfennau.id_gwrthrych_dogfen GROUP BY gwrthrych.id_gwrthrych_dogfen ORDER BY COUNT(dogfennau.id_gwrthrych_dogfen) ASC LIMIT 1
SELECT g.dogfen.id_gwrthrych_dogfen AS id_dogfen, COUNT(d.dogfen.id_gwrthrych_dogfen) AS nifer_dogfennau FROM aelodau_is_set_dogfen AS g JOIN gwrthrychau_dogfen AS d ON g.id_gwrthrych_dogfen = d.id_gwrthrych_dogfen GROUP BY g.dogfen.id_gwrthrych_dogfen HAVING COUNT(d.dogfen.id_gwrthrych_dogfen) BETWEEN 2 AND 4
SELECT COUNT(*) AS id, COUNT(DISTINCT a.id_gwrthrych_dogfen_cysylltiedig) AS nifer_eitemau_cysylltiedig FROM aelodau_is_set_dogfen a WHERE a.id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen GROUP BY id_gwrthrych_dogfen HAVING COUNT(*) BETWEEN 2 AND 4 )
SELECT DISTINCT perchennog FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen_cysylltiedig FROM aelodau_is_set_dogfen WHERE id_is_set_dogfen IN ( SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Braeden' ) )
SELECT DISTINCT gwrthrych_dogfen.perchennog FROM gwrthrychau_dogfen AS gwrthrych_dogfen JOIN aelodau_is_set_dogfen AS aelodau ON gwrthrych_dogfen.id_gwrthrych_dogfen = aelodau.id_gwrthrych_dogfen JOIN aelodau_is_set_dogfen AS aelodau_cysylltiedig ON aelodau.id_gwrthrych_dogfen_cysylltiedig = aelodau_cysylltiedig.id_gwrthrych_dogfen WHERE aelodau_cysylltiedig.id_is_set_dogfen IN ( SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Braeden' )
SELECT enw_is_set_dogfen FROM is_setiau_dogfen WHERE id_is_set_dogfen IN ( SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_is_set_dogfen = ( SELECT id_is_set_dogfen FROM aelodau_is_set_dogfen WHERE perchennog = 'Braeden' ) )
SELECT DISTINCT "enw_is_set_dogfen" FROM "is_setiau_dogfen" WHERE "id_is_set_dogfen" IN ( SELECT "id_is_set_dogfen" FROM "aelodau_is_set_dogfen" WHERE "id_gwrthrych_dogfen" IN ( SELECT "id_gwrthrych_dogfen" FROM "dogfennau_mewn_casgliadau" WHERE "id_casgliad" IN ( SELECT "id_casgliad" FROM "aelodau_is_set_casgliad" WHERE "id_casgliad_cysylltiedig" = ( SELECT "id_casgliad" FROM "casgliadau" WHERE "enw_casgliad" = 'Braeden' ) ) ) )
SELECT "id_is_set_dogfen", "enw_is_set_dogfen", COUNT(DISTINCT "id_gwrthrych_dogfen") AS "nifer_dogfennau" FROM "gwrthrychau_dogfen" GROUP BY "id_gwrthrych_dogfen" ORDER BY "id_gwrthrych_dogfen"
SELECT i.id_is_set_dogfen, i.enw_is_set_dogfen, COUNT(DISTINCT d.id_gwrthrych_dogfen) AS nifer_dogfennau FROM "is_setiau_dogfen" i JOIN "aelodau_is_set_dogfen" a ON i.id_is_set_dogfen = a.id_is_set_dogfen JOIN "gwrthrychau_dogfen" d ON a.id_gwrthrych_dogfen = d.id_gwrthrych_dogfen GROUP BY i.id_is_set_dogfen, i.enw_is_set_dogfen
SELECT "id_is_set_dogfen", "enw_is_set_dogfen", COUNT("id_gwrthrych_dogfen") AS nifer_dogfennau FROM "gwrthrychau_dogfen" GROUP BY "id_gwrthrych_dogfen" ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT i.id_is_set_dogfen AS ids, i.enw_is_set_dogfen AS enw, COUNT(DISTINCT d.id_gwrthrych_dogfen) AS nifer_dogfennau FROM "is_setiau_dogfen" i JOIN "gwrthrychau_dogfen" d ON i.id_is_set_dogfen = d.id_is_set_dogfen GROUP BY i.id_is_set_dogfen, i.enw_is_set_dogfen ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_is_set_dogfen = ( SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000' ) )
SELECT gwrthrych.dogfen.enw_is_set_dogfen, gwrthrych.dogfen.manylion_is_set_dogfen FROM gwrthrychau_dogfen AS gwrthrych.dogfen JOIN aelodau_is_set_dogfen AS aelod ON gwrthrych.dogfen.id_gwrthrych_dogfen = aelod.id_gwrthrych_dogfen JOIN is_setiau_dogfen AS is_set ON aelod.id_is_set_dogfen = is_set.id_is_set_dogfen WHERE is_set.enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT DISTINCT d.enw_is_set_dogfen, d.id_is_set_dogfen FROM "is_setiau_dogfen" d JOIN "aelodau_is_set_dogfen" a ON d.id_is_set_dogfen = a.id_is_set_dogfen JOIN "gwrthrychau_dogfen" g ON a.id_gwrthrych_dogfen = g.id_gwrthrych_dogfen JOIN "gwrthrychau_dogfen" g2 ON a.id_gwrthrych_dogfen_cysylltiedig = g2.id_gwrthrych_dogfen
SELECT DISTINCT d.enw_is_set_dogfen, d.id_is_set_dogfen FROM "gwrthrychau_dogfen" d JOIN "aelodau_is_set_dogfen" a ON d.id_gwrthrych_dogfen = a.id_gwrthrych_dogfen JOIN "is_setiau_dogfen" s ON a.id_is_set_dogfen = s.id_is_set_dogfen WHERE a.id_gwrthrych_dogfen_cysylltiedig IS NULL
SELECT enw_casgliad FROM casgliadau WHERE id_casgliad IN ( SELECT id_casgliad FROM dogfennau_mewn_casgliadau WHERE id_gwrthrych_dogfen IN ( SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen WHERE id_is_set_dogfen = (SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Ransom') ) )
SELECT c.enw_casgliad FROM casgliadau c JOIN dogfennau_mewn_casgliadau dmc ON c.id_casgliad = dmc.id_casgliad JOIN gwrthrychau_dogfen gd ON dmc.id_gwrthrych_dogfen = gd.id_gwrthrych_dogfen JOIN aelodau_is_set_dogfen aisd ON gd.id_gwrthrych_dogfen = aisd.id_gwrthrych_dogfen JOIN is_setiau_dogfen isd ON aisd.id_is_set_dogfen = isd.id_is_set_dogfen WHERE isd.enw_is_set_dogfen = 'Ransom'
SELECT c.id_casgliad, g.id_gwrthrych_dogfen FROM casgliadau c JOIN dogfennau_mewn_casgliadau dmc ON c.id_casgliad = dmc.id_casgliad JOIN gwrthrychau_dogfen g ON dmc.id_gwrthrych_dogfen = g.id_gwrthrych_dogfen GROUP BY c.id_casgliad, g.id_gwrthrych_dogfen HAVING COUNT(g.id_gwrthrych_dogfen) = (SELECT COUNT(*) FROM casgliadau c2 WHERE c2.id_casgliad = c.id_casgliad)
SELECT COUNT(*) AS nifer_casgliadau FROM "dogfennau_mewn_casgliadau" GROUP BY "id_gwrthrych_dogfen"
SELECT COUNT(*) AS faint FROM "gwrthrychau_dogfen" WHERE "id_gwrthrych_dogfen" IN ( SELECT "id_gwrthrych_dogfen" FROM "dogfennau_mewn_casgliadau" WHERE "id_casgliad" = ( SELECT "id_casgliad" FROM "casgliadau" WHERE "enw_casgliad" = 'Gorau' ) )
SELECT COUNT(*) AS nifer_dogfennau FROM "gwrthrychau_dogfen" gwd JOIN "dogfennau_mewn_casgliadau" dmc ON gwd.id_gwrthrych_dogfen = dmc.id_gwrthrych_dogfen JOIN "casgliadau" c ON dmc.id_casgliad = c.id_casgliad WHERE c.enw_casgliad = 'Gorau'
SELECT gwrthrych_dogfen.id_gwrthrych_dogfen FROM casgliadau JOIN dogfennau_mewn_casgliadau ON casgliadau.id_casgliad = dogfennau_mewn_casgliadau.id_casgliad WHERE casgliadau.enw_casgliad = 'Gorau'
SELECT COUNT(*) AS nifer_ids FROM "gwrthrychau_dogfen" g JOIN "dogfennau_mewn_casgliadau" d ON g.id_gwrthrych_dogfen = d.id_gwrthrych_dogfen JOIN "casgliadau" c ON d.id_casgliad = c.id_casgliad WHERE c.enw_casgliad = 'Gorau'
SELECT enw_casgliad, id_casgliad, COUNT(*) AS nifer_dogfennau FROM dogfennau_mewn_casgliadau GROUP BY id_casgliad ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT c.enw_casgliad, c.id_casgliad, COUNT(d.id_gwrthrych_dogfen) AS nifer_dogfennau FROM casgliadau c JOIN dogfennau_mewn_casgliadau dmc ON c.id_casgliad = dmc.id_casgliad JOIN gwrthrychau_dogfen d ON dmc.id_gwrthrych_dogfen = d.id_gwrthrych_dogfen WHERE c.enw_casgliad = 'Gorau' GROUP BY c.id_casgliad ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT DISTINCT gwrthrych_dogfen.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS gwrthrych_dogfen JOIN aelodau_is_set_dogfen AS aelodau_dogfen ON gwrthrych_dogfen.id_gwrthrych_dogfen = aelodau_dogfen.id_gwrthrych_dogfen JOIN is_setiau_dogfen AS is_setiau ON aelodau_dogfen.id_is_set_dogfen = is_setiau.id_is_set_dogfen JOIN dogfennau_mewn_casgliadau AS dogfennau_casgliad ON gwrthrych_dogfen.id_gwrthrych_dogfen = dogfennau_casgliad.id_gwrthrych_dogfen JOIN casgliadau AS casgliadau ON dogfennau_casgliad.id_casgliad = casgliadau.id_casgliad WHERE is_setiau.enw_is_set_dogfen = 'Gorau for 2000' AND casgliadau.enw_casgli
SELECT DISTINCT gwrthrych.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS gwrthrych JOIN aelodau_is_set_dogfen AS aelodau_set ON gwrthrych.id_gwrthrych_dogfen = aelodau_set.id_gwrthrych_dogfen JOIN is_setiau_dogfen AS is_set ON aelodau_set.id_is_set_dogfen = is_set.id_is_set_dogfen JOIN dogfennau_mewn_casgliadau AS dogfennau ON gwrthrych.id_gwrthrych_dogfen = dogfennau.id_gwrthrych_dogfen JOIN casgliadau AS casgliad ON dogfennau.id_casgliad = casgliad.id_casgliad WHERE is_set.enw_is_set_dogfen = 'Gorau for 2000' AND casgliad.enw_casgliad = 'Gorau'
SELECT DISTINCT gwrthrych_dogfen.id_gwrthrych_dogfen FROM casgliadau AS casgliad JOIN dogfennau_mewn_casgliadau AS dogfennau_mewn_casgliadau ON casgliad.id_casgliad = dogfennau_mewn_casgliadau.id_casgliad JOIN gwrthrychau_dogfen AS gwrthrych_dogfen ON dogfennau_mewn_casgliadau.id_gwrthrych_dogfen = gwrthrych_dogfen.id_gwrthrych_dogfen WHERE casgliad.enw_casgliad = 'Gorau' AND gwrthrych_dogfen.id_gwrthrych_dogfen NOT IN ( SELECT aelodau.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen AS aelodau JOIN is_setiau_dogfen AS is_set_dogfen ON aelodau.id_is_set_dogfen = is_set_dogfen.id_is_set_dogfen WHERE is_set_dog
SELECT DISTINCT gwrthrych.id_gwrthrych_dogfen FROM gwrthrychau_dogfen gwrthrych JOIN dogfennau_mewn_casgliadau dmc ON gwrthrych.id_gwrthrych_dogfen = dmc.id_gwrthrych_dogfen JOIN casgliadau cas ON dmc.id_casgliad = cas.id_casgliad JOIN aelodau_is_set_casgliad aisc ON cas.id_casgliad = aisc.id_casgliad JOIN is_setiau_casgliad isec ON aisc.id_is_set_casgliad = isec.id_is_set_casgliad WHERE cas.enw_casgliad = 'Gorau' AND isec.enw_is_set_casgliad != 'Gorau for 2000'
SELECT DISTINCT gwrthrych_dogfen.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS gwrthrych_dogfen INNER JOIN is_setiau_dogfen AS is_set_dogfen ON gwrthrych_dogfen.id_gwrthrych_dogfen = aelodau_is_set_dogfen.id_gwrthrych_dogfen_cysylltiedig INNER JOIN aelodau_is_set_dogfen AS aelodau_is_set_dogfen ON gwrthrych_dogfen.id_gwrthrych_dogfen = aelodau_is_set_dogfen.id_gwrthrych_dogfen INNER JOIN is_setiau_dogfen AS is_set_dogfen_2 ON aelodau_is_set_dogfen.id_is_set_dogfen = is_set_dogfen_2.id_is_set_dogfen WHERE is_set_dogfen_2.enw_is_set_dogfen = 'Gorau' AND is_set_dogfen_2.manylion_is_set_dogfen = '2000' UNION SELECT DISTINCT gwrth
SELECT DISTINCT "id_gwrthrych_dogfen" FROM "gwrthrychau_dogfen" WHERE "id_gwrthrych_dogfen" IN ( SELECT "id_gwrthrych_dogfen" FROM "aelodau_is_set_dogfen" WHERE "id_is_set_dogfen" IN ( SELECT "id_is_set_dogfen" FROM "is_setiau_dogfen" WHERE "enw_is_set_dogfen" = 'Gorau for 2000' ) ) UNION SELECT DISTINCT "id_gwrthrych_dogfen" FROM "gwrthrychau_dogfen" WHERE "id_gwrthrych_dogfen" IN ( SELECT "id_gwrthrych_dogfen" FROM "dogfennau_mewn_casgliadau" WHERE "id_casgliad" IN ( SELECT "id_casgliad" FROM "casgliadau" WHERE "enw_casgliad" = 'Gorau' )
SELECT enw_casgliad FROM casgliadau WHERE id_casgliad IN (SELECT id_casgliad_cysylltiedig FROM aelodau_is_set_casgliad WHERE id_is_set_casgliad = (SELECT id_is_set_casgliad FROM is_setiau_casgliad WHERE enw_is_set_casgliad = 'Gorau'))
SELECT enw_casgliad FROM casgliadau WHERE id_casgliad IN (SELECT id_casgliad_cysylltiedig FROM aelodau_is_set_casgliad WHERE id_is_set_casgliad = (SELECT id_is_set_casgliad FROM is_setiau_casgliad WHERE enw_is_set_casgliad = 'Gorau'))
SELECT COUNT(*) AS faint FROM casgliadau WHERE id_casgliad_rhiant IN ( SELECT id_casgliad FROM aelodau_is_set_casgliad WHERE id_is_set_casgliad = ( SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau' ) )
SELECT COUNT(*) AS faint FROM casgliadau WHERE enw_casgliad = 'Gorau'
SELECT enw_is_set_casgliad FROM is_setiau_casgliad WHERE id_is_set_casgliad IN ( SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau' )
SELECT enw_is_set_casgliad FROM is_setiau_casgliad WHERE id_is_set_casgliad IN ( SELECT id_casgliad_cysylltiedig FROM aelodau_is_set_casgliad WHERE id_casgliad = (SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau') )
SELECT COUNT(*) AS rhif_caneuon FROM caneuon WHERE enw LIKE '%Cariad%'
SELECT enw FROM caneuon ORDER BY enw
SELECT "enw", "iaith" FROM "caneuon"
SELECT MIN(ansawdd_sain_llais) AS sgôr_isaf, MAX(ansawdd_sain_llais) AS sgôr_uchaf FROM sgor_perfformiad
SELECT sg.ansawdd_sain_llais, sg.tempo_rhythm, sg.presenoldeb_llwyfan FROM "sgor_perfformiad" sg JOIN "cyfranogwyr" c ON sg.id_cyfranogwr = c.id WHERE c.enw = 'Freeway'
SELECT id, iaith, artist_gwreiddiol FROM caneuon WHERE enw != 'Love'
SELECT "enw", "artist_gwreiddiol" FROM "caneuon" WHERE "cyfieithiad_saesneg" = 'All the streets of love'
SELECT DISTINCT s.presenoldeb_llwyfan FROM "sgor_perfformiad" s JOIN "caneuon" c ON s.id_caneuon = c.id WHERE c.iaith = 'Saesneg'
SELECT "cyfranogwyr"."id", "cyfranogwyr"."enw" FROM "cyfranogwyr" JOIN "sgor_perfformiad" ON "cyfranogwyr"."id" = "sgor_perfformiad"."id_cyfranogwr" GROUP BY "cyfranogwyr"."id" HAVING COUNT("sgor_perfformiad"."id_caneuon") >= 2
SELECT c.id, c.enw, c.poblogrwydd, COUNT(s.id_caneuon) AS nifer_caneuon FROM "cyfranogwyr" c JOIN "sgor_perfformiad" s ON c.id = s.id_cyfranogwr GROUP BY c.id, c.enw, c.poblogrwydd ORDER BY nifer_caneuon DESC
SELECT "cyfranogwyr"."id", "cyfranogwyr"."enw" FROM "cyfranogwyr" JOIN "sgor_perfformiad" ON "cyfranogwyr"."id" = "sgor_perfformiad"."id_cyfranogwr" WHERE ("sgor_perfformiad"."ansawdd_sain_llais" = 5 OR "sgor_perfformiad"."tempo_rhythm" = 5)
SELECT s.ansawdd_sain_llais FROM "sgor_perfformiad" s JOIN "caneuon" c ON s.id_caneuon = c.id WHERE c.enw = 'Merched y Balcanau' AND c.iaith = 'Saesneg'
SELECT c.id, c.enw FROM caneuon c JOIN sgor_perfformiad sp ON c.id = sp.id_caneuon JOIN cyfranogwyr cy ON sp.id_cyfranogwr = cy.id GROUP BY c.id ORDER BY COUNT(cy.id) DESC LIMIT 1
SELECT COUNT(*) AS "nifer" FROM "sgor_perfformiad" WHERE "presenoldeb_llwyfan" < 7 OR "presenoldeb_llwyfan" > 9
SELECT COUNT(*) AS rhif_caneuon FROM caneuon WHERE id NOT IN (SELECT id_caneuon FROM sgor_perfformiad)
SELECT "caneuon"."iaith", AVG("sgor_perfformiad"."tempo_rhythm") AS cyfartalog_tempo FROM "caneuon" JOIN "sgor_perfformiad" ON "caneuon"."id" = "sgor_perfformiad"."id_caneuon" GROUP BY "caneuon"."iaith"
SELECT DISTINCT c.cyfranogwyr.enw FROM "cyfranogwyr" c JOIN "sgor_perfformiad" sp ON c.id = sp.id_cyfranogwr JOIN "caneuon" cn ON sp.id_caneuon = cn.id WHERE cn.iaith = 'Saesneg'
SELECT c.enw, c.poblogrwydd FROM "cyfranogwyr" c JOIN "sgor_perfformiad" sp ON c.id = sp.id_cyfranogwr JOIN "caneuon" ca ON sp.id_caneuon = ca.id WHERE ca.iaith IN ('Croateg', 'Saesneg') GROUP BY c.id HAVING COUNT(DISTINCT ca.iaith) = 2
SELECT enw FROM caneuon WHERE cyfieithiad_saesneg LIKE '%Yw%'
SELECT c.artist_gwreiddiol, s.ansawdd_sain_llais FROM "sgor_perfformiad" s JOIN "caneuon" c ON s.id_caneuon = c.id WHERE s.tempo_rhythm > 5 ORDER BY s.ansawdd_sain_llais DESC
SELECT COUNT(*) AS faint FROM dinas
SELECT COUNT(*) FROM dinas
SELECT DISTINCT talaith FROM "dinas"
SELECT DISTINCT talaith FROM "dinas"
SELECT COUNT(DISTINCT gwlad) FROM "dinas"
SELECT COUNT(DISTINCT gwlad) FROM "dinas"
SELECT enw_dinas, cod_dinas, talaith, gwlad FROM dinas
SELECT enw_dinas, cod_dinas, talaith, gwlad FROM dinas
SELECT lledred, hydred FROM dinas WHERE enw_dinas = 'Baltimore'
SELECT lledred, hydred FROM dinas WHERE enw_dinas = 'Baltimore'
SELECT enw_dinas FROM dinas WHERE talaith = 'PA'
SELECT enw_dinas FROM dinas WHERE talaith = 'PA'
SELECT COUNT(*) AS faint FROM dinas WHERE gwlad = 'Canada'
SELECT COUNT(*) FROM dinas WHERE gwlad = 'Canada'
SELECT enw_dinas FROM dinas WHERE gwlad = 'UDA' ORDER BY lledred
SELECT enw_dinas FROM dinas WHERE gwlad = 'UDA' ORDER BY lledred
SELECT talaith, COUNT(*) AS nifer_dinasoedd FROM dinas GROUP BY talaith
SELECT COUNT(DISTINCT d.talaith) AS faint, d.talaith FROM dinas d GROUP BY d.talaith
SELECT gwlad, COUNT(*) AS nifer_dinasoedd FROM dinas GROUP BY gwlad
SELECT COUNT(DISTINCT d.cod_dinas) AS faint, d.gwlad FROM "dinas" d GROUP BY d.gwlad ORDER BY COUNT(DISTINCT d.cod_dinas) DESC
SELECT talaith FROM dinas GROUP BY talaith HAVING COUNT(cod_dinas) >= 2 ORDER BY COUNT(cod_dinas) DESC
SELECT DISTINCT talaith FROM dinas GROUP BY talaith HAVING COUNT(cod_dinas) >= 2
SELECT talaith, COUNT(*) AS nifer_dinasoedd FROM dinas GROUP BY talaith ORDER BY nifer_dinasoedd DESC LIMIT 1
SELECT talaith, COUNT(*) AS nifer_dinasoedd FROM dinas GROUP BY talaith ORDER BY nifer_dinasoedd DESC LIMIT 1
SELECT gwlad, COUNT(*) AS nifer_dinasoedd FROM dinas GROUP BY gwlad ORDER BY nifer_dinasoedd ASC LIMIT 1
SELECT gwlad, COUNT(*) AS nifer_dinasoedd FROM dinas GROUP BY gwlad ORDER BY nifer_dinasoedd ASC LIMIT 1
SELECT "enw_cyntaf", "cyfenw" FROM "myfyriwr" WHERE "prif_bwnc" = (SELECT "cod_dinas" FROM "dinas" WHERE "talaith" = 'MD')
SELECT DISTINCT d.enw_dinas FROM dinas d WHERE d.cod_dinas = 'MD'
SELECT COUNT(*) AS faint FROM "myfyriwr" WHERE "gwlad" = 'Tsieina'
SELECT COUNT(*) FROM "myfyriwr" WHERE "prif_bwnc" = (SELECT "cod_dinas" FROM "dinas" WHERE "enw_dinas" = 'Tsieina')
SELECT m.enw_cyntaf, d.prif_bwnc FROM "myfyriwr" m JOIN "dinas" d ON m.prif_bwnc = d.prif_bwnc WHERE d.enw_dinas = 'Baltimore'
SELECT m.enw_cyntaf, d.prif_bwnc FROM "myfyriwr" m JOIN "dinas" d ON m.prif_bwnc = d.cod_dinas WHERE d.enw_dinas = 'Baltimore'
SELECT d.gwlad, COUNT(m.id_myfyriwr) AS nifer FROM "myfyriwr" m JOIN "dinas" d ON m.prif_bwnc = d.cod_dinas GROUP BY d.gwlad
SELECT COUNT(*) AS faint FROM "myfyriwr" GROUP BY "gwlad" ORDER BY COUNT(*) DESC
SELECT "dinas"."enw_dinas", COUNT("myfyriwr"."id_myfyriwr") AS nifer FROM "myfyriwr" JOIN "dinas" ON "myfyriwr"."cod_dinas" = "dinas"."cod_dinas" GROUP BY "dinas"."enw_dinas"
SELECT COUNT(*) AS faint FROM "myfyriwr" GROUP BY "cod_dinas" ORDER BY COUNT(*) DESC
SELECT t.talaith, COUNT(m.id_myfyriwr) AS nifer FROM "myfyriwr" m JOIN "dinas" t ON m.prif_bwnc = t.cod_dinas GROUP BY t.talaith ORDER BY nifer DESC LIMIT 1
SELECT t.talaith, COUNT(m.id_myfyriwr) AS nifer FROM "myfyriwr" m JOIN "dinas" t ON m.prif_bwnc = t.cod_dinas GROUP BY t.talaith ORDER BY nifer DESC LIMIT 1
SELECT d.gwlad FROM "myfyriwr" m JOIN "dinas" d ON m.prif_bwnc = d.cod_dinas GROUP BY d.gwlad ORDER BY COUNT(m.id_myfyriwr) ASC LIMIT 1
SELECT "gwlad" FROM "dinas" ORDER BY (SELECT COUNT(*) FROM "myfyriwr" WHERE "myfyriwr"."prif_bwnc" = "dinas"."cod_dinas") ASC LIMIT 1
SELECT DISTINCT d.enw_dinas FROM "dinas" d JOIN "myfyriwr" m ON d.cod_dinas = m.cod_dinas GROUP BY d.cod_dinas HAVING COUNT(m.id_myfyriwr) >= 3
SELECT DISTINCT d.enw_dinas FROM "dinas" d JOIN "myfyriwr" m ON d.cod_dinas = m.cod_dinas GROUP BY d.cod_dinas HAVING COUNT(m.id_myfyriwr) >= 3
SELECT DISTINCT talaith FROM "dinas" d JOIN "myfyriwr" m ON d."cod_dinas" = m."prif_bwnc" GROUP BY talaith HAVING COUNT(m."id_myfyriwr") > 5
SELECT d.talaith FROM "dinas" d JOIN "myfyriwr" m ON d.cod_dinas = m.prif_bwnc WHERE d.lledred > 5 GROUP BY d.talaith HAVING COUNT(m.id_myfyriwr) > 5
SELECT id_myfyriwr FROM "myfyriwr" WHERE "prif_bwnc" = 1000000
SELECT id_myfyriwr FROM "myfyriwr" WHERE "cod_dinas" NOT IN (SELECT cod_dinas FROM "dinas" WHERE "gwlad" = 'UDA')
SELECT "id_myfyriwr" FROM "myfyriwr" WHERE "rhyw" = 'F' AND "prif_bwnc" IN (SELECT "cod_dinas" FROM "dinas" WHERE "talaith" = 'PA')
SELECT COUNT(*) AS idd FROM "myfyriwr" WHERE "rhyw" = 'benvaidd' AND "talaith" = 'PA'
SELECT id_myfyriwr FROM "myfyriwr" WHERE "rhyw" = 'Gwrywaidd' AND "prif_bwnc" IS NULL
SELECT id_myfyriwr FROM "myfyriwr" WHERE "rhyw" = 'Gwrywaidd' AND "id_myfyriwr" NOT IN (SELECT id_myfyriwr FROM pellter_uniongyrchol)
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = 'BAL' AND cod_dinas2 = 'CHI' OR cod_dinas1 = 'CHI' AND cod_dinas2 = 'BAL'
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = 'BAL' AND cod_dinas2 = 'CHI' OR cod_dinas1 = 'CHI' AND cod_dinas2 = 'BAL'
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = 'BOS' AND cod_dinas2 = 'NEW' OR cod_dinas1 = 'NEW' AND cod_dinas2 = 'BOS'
SELECT p.pellter FROM pellter_uniongyrchol p WHERE p.cod_dinas1 = 'BOS' AND p.cod_dinas2 = 'NEW' OR p.cod_dinas1 = 'NEW' AND p.cod_dinas2 = 'BOS'
SELECT MIN(pellter) AS pellter_leiaf, MAX(pellter) AS pellter_mwyaf FROM pellter_uniongyrchol
SELECT AVG(p.pellter) AS cyfartalog, MIN(p.pellter) AS lleiaf, MAX(p.pellter) AS mwyaf FROM pellter_uniongyrchol p JOIN dinas d1 ON p.cod_dinas1 = d1.cod_dinas JOIN dinas d2 ON p.cod_dinas2 = d2.cod_dinas WHERE d1.talaith = d2.talaith GROUP BY d1.talaith ORDER BY cyfartalog DESC LIMIT 1
SELECT d1.enw_dinas, d2.enw_dinas, p.pellter FROM pellter_uniongyrchol p JOIN dinas d1 ON p.cod_dinas1 = d1.cod_dinas JOIN dinas d2 ON p.cod_dinas2 = d2.cod_dinas ORDER BY p.pellter DESC LIMIT 1
SELECT DISTINCT d.cod_dinas FROM "dinas" d JOIN "pellter_uniongyrchol" p ON d.cod_dinas = p.cod_dinas1 WHERE p.pellter = (SELECT MAX(pellter) FROM "pellter_uniongyrchol") ORDER BY d.cod_dinas
SELECT d1.enw_dinas, d2.enw_dinas FROM "dinas" d1 JOIN "dinas" d2 ON d1.cod_dinas != d2.cod_dinas JOIN "pellter_uniongyrchol" p ON d1.cod_dinas = p.cod_dinas1 OR d1.cod_dinas = p.cod_dinas2 JOIN "pellter_uniongyrchol" p2 ON d2.cod_dinas = p2.cod_dinas1 OR d2.cod_dinas = p2.cod_dinas2 WHERE (p.pellter > (SELECT AVG(pellter) FROM "pellter_uniongyrchol")) AND (p2.pellter > (SELECT AVG(pellter) FROM "pellter_uniongyrchol"))
SELECT d.cod_dinas FROM "dinas" d JOIN "pellter_uniongyrchol" p ON d.cod_dinas = p.cod_dinas1 WHERE p.pellter > (SELECT AVG(pellter) FROM "pellter_uniongyrchol")
SELECT d1.enw_dinas, d2.enw_dinas FROM "dinas" d1 JOIN "dinas" d2 ON d1.cod_dinas = d2.cod_dinas JOIN "pellter_uniongyrchol" p ON d1.cod_dinas = p.cod_dinas1 AND d2.cod_dinas = p.cod_dinas2 WHERE p.pellter < 1000
SELECT cod_dinas FROM pellter_uniongyrchol WHERE pellter < 1000
SELECT SUM(p.pellter) AS cyfanswm_pellter FROM "pellter_uniongyrchol" p JOIN "dinas" d1 ON p.cod_dinas1 = d1.cod_dinas JOIN "dinas" d2 ON p.cod_dinas2 = d2.cod_dinas WHERE d1.enw_dinas = 'BAL'
SELECT SUM(p.pellter) AS swm_pellteroedd FROM pellter_uniongyrchol p JOIN dinas d1 ON p.cod_dinas1 = d1.cod_dinas JOIN dinas d2 ON p.cod_dinas2 = d2.cod_dinas WHERE d1.enw_dinas = 'BAL' AND d1.cod_dinas = p.cod_dinas1
SELECT AVG(p.pellter) AS pellter_cyfartalog FROM "pellter_uniongyrchol" p JOIN "dinas" d1 ON p.cod_dinas1 = d1.cod_dinas JOIN "dinas" d2 ON p.cod_dinas2 = d2.cod_dinas WHERE d1.enw_dinas = 'Boston' AND d2.enw_dinas != 'Boston'
SELECT AVG(p.pellter) AS pellter_cyfartalog FROM "pellter_uniongyrchol" p WHERE p.cod_dinas1 = 'BOS' OR p.cod_dinas2 = 'BOS'
SELECT enw_dinas FROM dinas WHERE gwlad = 'Chicago' ORDER BY lledred LIMIT 1
SELECT enw_dinas FROM dinas WHERE gwlad = 'Chicago' ORDER BY lledred LIMIT 1
SELECT enw_dinas FROM dinas WHERE cod_dinas = 'BOS' ORDER BY hydred DESC LIMIT 1
SELECT enw_dinas FROM dinas WHERE cod_dinas = (SELECT cod_dinas1 FROM pellter_uniongyrchol WHERE pellter = (SELECT MAX(pellter) FROM pellter_uniongyrchol)) AND enw_dinas = 'Boston'
SELECT d1.cod_dinas AS cod_dinas, SUM(p.pellter) AS cyfanswm_pellter FROM "dinas" d1 JOIN "pellter_uniongyrchol" p ON d1.cod_dinas = p.cod_dinas1 JOIN "dinas" d2 ON p.cod_dinas2 = d2.cod_dinas WHERE d1.cod_dinas != d2.cod_dinas GROUP BY d1.cod_dinas
SELECT d.cod_dinas, SUM(p.pellter) AS swm_pellteroedd FROM "dinas" d JOIN "pellter_uniongyrchol" pu ON d.cod_dinas = pu.cod_dinas1 GROUP BY d.cod_dinas
SELECT d1.enw_dinas AS enw_dinas, d2.enw_dinas AS enw_dinas_arall, p.pellter AS pellter_cyfartalog FROM dinas d1 JOIN pellter_uniongyrchol p ON d1.cod_dinas = p.cod_dinas1 JOIN dinas d2 ON p.cod_dinas2 = d2.cod_dinas WHERE d1.cod_dinas != d2.cod_dinas GROUP BY d1.cod_dinas, d2.cod_dinas ORDER BY d1.cod_dinas, d2.cod_dinas
SELECT d.enw_dinas, AVG(p.pellter) AS pellter_cyfartalog FROM "dinas" d JOIN "pellter_uniongyrchol" pu ON d.cod_dinas = pu.cod_dinas1 JOIN "dinas" d2 ON pu.cod_dinas2 = d2.cod_dinas GROUP BY d.cod_dinas
SELECT ABS(pellter_uniongyrchol.pellter) AS bell FROM "myfyriwr" AS l, "myfyriwr" AS t, "pellter_uniongyrchol" AS p WHERE l.enw_cyntaf = 'Linda' AND l.cyfenw = 'Smith' AND t.enw_cyntaf = 'Tracy' AND t.cyfenw = 'Kim' AND p.cod_dinas1 = l.prif_bwnc AND p.cod_dinas2 = t.prif_bwnc
SELECT p.pellter FROM "myfyriwr" l, "myfyriwr" t, "pellter_uniongyrchol" p WHERE l.cyfenw = 'Linda Smith' AND t.cyfenw = 'Tracy Kim' AND l.cod_dinas = p.cod_dinas1 AND t.cod_dinas = p.cod_dinas2
SELECT m.enw_cyntaf, m.cyfenw FROM "myfyriwr" m JOIN "dinas" d ON m.prif_bwnc = d.cod_dinas JOIN "dinas" d2 ON m.cynghorydd = d2.cod_dinas WHERE d2.enw_dinas = 'Linda Smith' ORDER BY ABS(d.lledred - d2.lledred) LIMIT 1
SELECT enw_cyntaf || ' ' || cyfenw AS enw_llawn FROM "myfyriwr" WHERE "cod_dinas" = (SELECT "cod_dinas" FROM "dinas" WHERE "enw_dinas" = 'Linda Smith') AND "oedran" < (SELECT "oedran" FROM "myfyriwr" WHERE "cod_dinas" = (SELECT "cod_dinas" FROM "dinas" WHERE "enw_dinas" = 'Linda Smith')) ORDER BY "oedran" ASC LIMIT 1
SELECT d.talaith FROM "myfyriwr" m JOIN "dinas" d ON m.prif_bwnc = d.cod_dinas WHERE m.enw_cyntaf = 'Linda'
SELECT t.talaith FROM "myfyriwr" m JOIN "dinas" d ON m.prif_bwnc = d.cod_dinas WHERE m.enw_cyntaf = 'Linda'
SELECT * FROM "morwyr" WHERE "oedran" > 30
SELECT * FROM morwyr WHERE oedran < 30
SELECT "enw", "oedran" FROM "morwyr" WHERE "oedran" >= 30
SELECT "enw", "oedran" FROM "morwyr" WHERE "oedran" > 30
SELECT c.enw, c.lliw FROM "cychod" c JOIN "archebion" a ON c.id_cwch = a.id_cwch WHERE a.id_morwr = 1
SELECT DISTINCT c.id_cwch FROM "archebion" a JOIN "cychod" c ON a.id_cwch = c.id_cwch JOIN "morwyr" m ON a.id_morwr = m.id_morwr WHERE m.oedran = 1
SELECT enw FROM "morwyr" WHERE "id_morwr" IN (SELECT "id_morwr" FROM "archebion" WHERE "id_cwch" = 102)
SELECT enw FROM morwyr WHERE id_morwr IN (SELECT id_morwr FROM archebion WHERE id_cwch = 102)
SELECT DISTINCT cychod.id_cwch FROM archebion JOIN cychod ON archebion.id_cwch = cychod.id_cwch
SELECT DISTINCT c.id_cwch FROM "cychod" c JOIN "archebion" a ON c.id_cwch = a.id_cwch
SELECT enw FROM "morwyr" WHERE enw LIKE '%e%'
SELECT enw FROM "morwyr" WHERE enw LIKE '%e%'
SELECT id_morwr FROM morwyr WHERE oedran > 0
SELECT id_morwr, enw, oedran FROM morwyr WHERE oedran = (SELECT MIN(oedran) FROM morwyr) ORDER BY oedran ASC
SELECT DISTINCT "enw" FROM "morwyr" WHERE "sgor" > 7
SELECT DISTINCT "enw" FROM "morwyr" WHERE "sgor" > 7 AND "sgor" > ( SELECT MIN("sgor") FROM "morwyr" WHERE "sgor" > 7 )
SELECT m."enw", m."id_morwr" FROM "morwyr" m JOIN "archebion" a ON m."id_morwr" = a."id_morwr" GROUP BY m."id_morwr" HAVING COUNT(a."id_cwch") >= 1
SELECT m.enw, m.id_morwr FROM "morwyr" m JOIN "archebion" a ON m.id_morwr = a.id_morwr JOIN "cychod" c ON a.id_cwch = c.id_cwch GROUP BY m.id_morwr HAVING COUNT(c.id_cwch) >= 1
SELECT "morwyr"."id_morwr", "morwyr"."enw" FROM "morwyr" JOIN "archebion" ON "morwyr"."id_morwr" = "archebion"."id_morwr" GROUP BY "morwyr"."id_morwr" HAVING COUNT("archebion"."id_cwch") > 1
SELECT DISTINCT "enw" FROM "morwyr" m WHERE "id_morwr" IN (SELECT "id_morwr" FROM "archebion" GROUP BY "id_morwr" HAVING COUNT("id_cwch") >= 2)
SELECT m.id_morwr FROM "morwyr" m JOIN "archebion" a ON m.id_morwr = a.id_morwr JOIN "cychod" c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT m.sgor, m.oedran FROM "morwyr" m JOIN "archebion" a ON m.id_morwr = a.id_morwr JOIN "cychod" c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT m."enw", m."id_morwr" FROM "morwyr" m JOIN "archebion" a ON m."id_morwr" = a."id_morwr" JOIN "cychod" c ON a."id_cwch" = c."id_cwch" WHERE c."lliw" IN ('coch', 'glas')
SELECT m."enw", m."id_morwr" FROM "morwyr" m JOIN "archebion" a ON m."id_morwr" = a."id_morwr" JOIN "cychod" c ON a."id_cwch" = c."id_cwch" WHERE c."lliw" IN ('coch', 'glas')
SELECT m.id_morwr FROM "morwyr" m JOIN "archebion" a ON m.id_morwr = a.id_morwr JOIN "cychod" c ON a.id_cwch = c.id_cwch WHERE c.enw IN ('coch', 'glas')
SELECT m.id_morwr FROM "morwyr" m JOIN "archebion" a ON m.id_morwr = a.id_morwr JOIN "cychod" c ON a.id_cwch = c.id_cwch WHERE c.lliw IN ('coch', 'glas')
SELECT m."enw", m."id_morwr" FROM "morwyr" m JOIN "archebion" a ON m."id_morwr" = a."id_morwr" JOIN "cychod" c ON a."id_cwch" = c."id_cwch" WHERE c."lliw" IN ('coch', 'glas')
SELECT m."enw", m."id_morwr" FROM "morwyr" m JOIN "archebion" a ON m."id_morwr" = a."id_morwr" JOIN "cychod" c ON a."id_cwch" = c."id_cwch" WHERE c."lliw" IN ('coch', 'glas')
SELECT m.id_morwr FROM "morwyr" m LEFT JOIN "archebion" a ON m.id_morwr = a.id_morwr WHERE a.id_cwch IS NULL
SELECT m.id_morwr FROM "morwyr" m LEFT JOIN "archebion" a ON m.id_morwr = a.id_morwr WHERE a.id_cwch IS NULL
SELECT m."enw", m."id_morwr" FROM "morwyr" m LEFT JOIN "archebion" a ON m."id_morwr" = a."id_morwr" LEFT JOIN "cychod" c ON a."id_cwch" = c."id_cwch" WHERE c."lliw" IS NULL GROUP BY m."id_morwr" HAVING COUNT(a."id_cwch") = 0
SELECT "enw", "id_morwr" FROM "morwyr" WHERE "id_morwr" NOT IN (SELECT DISTINCT "id_morwr" FROM "archebion")
SELECT m.id_morwr, m.enw FROM "morwyr" m LEFT JOIN "archebion" a ON m.id_morwr = a.id_morwr LEFT JOIN "cychod" c ON a.id_cwch = c.id_cwch WHERE c.id_cwch IS NULL
SELECT "id_morwr" FROM "morwyr" WHERE "id_morwr" NOT IN (SELECT DISTINCT "id_morwr" FROM "archebion")
SELECT enw FROM morwyr WHERE id_morwr IN (SELECT id_morwr FROM archebion WHERE id_cwch = 103)
SELECT m.enw FROM "morwyr" m JOIN "archebion" a ON m.id_morwr = a.id_morwr JOIN "cychod" c ON a.id_cwch = c.id_cwch WHERE c.id_cwch = 103
SELECT enw FROM morwyr WHERE sgor > (SELECT sgor FROM morwyr WHERE enw = 'Luis')
SELECT enw FROM morwyr WHERE sgor > (SELECT sgor FROM morwyr WHERE enw = 'Luis')
SELECT enw FROM morwyr WHERE sgor > (SELECT sgor FROM morwyr WHERE enw = 'Luis')
SELECT "enw" FROM "morwyr" WHERE "sgor" > (SELECT AVG("sgor") FROM "morwyr" WHERE "enw" = 'Luis')
SELECT m."enw", m."id_morwr" FROM "morwyr" m JOIN "archebion" a ON m."id_morwr" = a."id_morwr" WHERE m."sgor" > 2
SELECT m."enw", m."id_morwr" FROM "morwyr" m JOIN "archebion" a ON m."id_morwr" = a."id_morwr" WHERE m."sgor" >= 3
SELECT "enw", "oedran" FROM "morwyr" ORDER BY "oedran" DESC LIMIT 1
SELECT enw, oedran FROM morwyr WHERE oedran = (SELECT MAX(oedran) FROM morwyr)
SELECT COUNT(*) FROM "morwyr"
SELECT COUNT(*) AS faint FROM "morwyr" WHERE "oedran" > 0
SELECT AVG("oedran") FROM "morwyr" WHERE "sgor" = 7
SELECT AVG("oedran") FROM "morwyr" WHERE "sgor" = 7
SELECT * FROM "morwyr" WHERE "enw" LIKE 'D%'
SELECT COUNT(*) AS nifer FROM "morwyr" WHERE "enw" LIKE 'D%'
SELECT AVG("sgor") AS sgor_cyfartalog, MAX("oedran") AS oedran_mwyaf FROM "morwyr"
SELECT AVG("sgor") AS sgor_cyfartalog, MAX("oedran") AS oedran_mwyaf FROM "morwyr"
SELECT "cychod"."enw", COUNT("archebion"."id_cwch") AS nifer_archebion FROM "archebion" JOIN "cychod" ON "archebion"."id_cwch" = "cychod"."id_cwch" GROUP BY "cychod"."id_cwch"
SELECT COUNT(*) AS faint, cychod.enw FROM archebion JOIN cychod ON archebion.id_cwch = cychod.id_cwch GROUP BY cychod.id_cwch
SELECT COUNT(*) AS nifer_archebion FROM archebion JOIN cychod ON archebion.id_cwch = cychod.id_cwch WHERE cychod.id_cwch > 50
SELECT COUNT(*) AS faint, cychod.id_cwch, cychod.enw, cychod.lliw FROM cychod JOIN archebion ON cychod.id_cwch = archebion.id_cwch WHERE cychod.id_cwch > 50
SELECT COUNT(*) AS nifer_archebion, cychod.enw FROM archebion JOIN cychod ON archebion.id_cwch = cychod.id_cwch GROUP BY cychod.id_cwch HAVING COUNT(*) > 1
SELECT COUNT(*) AS faint, cychod.enw FROM archebion a JOIN cychod ON archebion.id_cwch = cychod.id_cwch GROUP BY cychod.id_cwch HAVING COUNT(*) > 1
SELECT COUNT(*) AS nifer_archebion FROM archebion JOIN morwyr ON archebion.id_morwr = morwyr.id_morwr WHERE morwyr.sgor > 1
SELECT c.enw AS enw_cwch, COUNT(a.id_morwr) AS nifer_archebion FROM archebion a JOIN cychod c ON a.id_cwch = c.id_cwch JOIN "morwyr" m ON a.id_morwr = m.id_morwr WHERE m.sgor > 1 GROUP BY c.id_cwch, c.enw
SELECT AVG(m.sgor), AVG(m.oedran) FROM "morwyr" m JOIN "archebion" a ON m.id_morwr = a.id_morwr JOIN "cychod" c ON a.id_cwch = c.id_cwch WHERE c.enw = 'coch' GROUP BY m.sgor
SELECT AVG(a.sgor), AVG(a.oedran) FROM archebion a JOIN cychod c ON a.id_cwch = c.id_cwch WHERE c.lliw = 'coch' GROUP BY a.sgor
SELECT enw, sgor, oedran FROM morwyr ORDER BY sgor, oedran
SELECT enw, sgor, oedran FROM "morwyr" ORDER BY sgor, oedran
SELECT COUNT(*) FROM "cychod"
SELECT COUNT(*) AS faint_o_gychod FROM archebion
SELECT COUNT(*) AS faint FROM archebion JOIN cychod ON archebion.id_cwch = cychod.id_cwch WHERE cychod.lliw = 'coch'
SELECT COUNT(*) AS faint FROM archebion JOIN cychod ON archebion.id_cwch = cychod.id_cwch WHERE cychod.lliw = 'coch'
SELECT c.enw FROM "cychod" c JOIN "archebion" a ON c.id_cwch = a.id_cwch JOIN "morwyr" m ON a.id_morwr = m.id_morwr WHERE m.oedran BETWEEN 20 AND 30
SELECT c.enw FROM "cychod" c JOIN "archebion" a ON c.id_cwch = a.id_cwch JOIN "morwyr" m ON a.id_morwr = m.id_morwr WHERE m.oedran >= 20 AND m.oedran <= 30
SELECT "enw" FROM "morwyr" WHERE "sgor" > (SELECT AVG("sgor") FROM "morwyr" m JOIN "archebion" a ON m."id_morwr" = a."id_morwr" WHERE a."id_cwch" = (SELECT "id_cwch" FROM "cychod" WHERE "enw" = 'coch'))
SELECT "enw" FROM "morwyr" WHERE "sgor" > (SELECT AVG("sgor") FROM "morwyr" m JOIN "archebion" a ON m."id_morwr" = a."id_morwr" WHERE a."id_cwch" = (SELECT "id_cwch" FROM "cychod" WHERE "enw" = 'coch'))
SELECT sgor FROM morwyr ORDER BY sgor DESC LIMIT 1
SELECT sgor FROM morwyr ORDER BY sgor DESC LIMIT 1
SELECT m.enw FROM "morwyr" m JOIN "archebion" a ON m.id_morwr = a.id_morwr JOIN "cychod" c ON a.id_cwch = c.id_cwch WHERE c.enw = 'Melon'
SELECT enw FROM morwyr WHERE id_morwr IN (SELECT id_morwr FROM archebion WHERE id_cwch = (SELECT id_cwch FROM cychod WHERE enw = 'Melon'))
SELECT "enw", "oedran" FROM "morwyr" ORDER BY "sgor" DESC
SELECT enw, oedran FROM morwyr ORDER BY sgor DESC
SELECT model FROM clustffon ORDER BY pris DESC LIMIT 1
SELECT model FROM clustffon ORDER BY pris DESC LIMIT 1
SELECT DISTINCT model FROM "clustffon" ORDER BY model
SELECT model FROM "clustffon" ORDER BY model
SELECT "dosbarth" FROM "clustffon" GROUP BY "dosbarth" ORDER BY COUNT(*) DESC LIMIT 1
SELECT "dosbarth" FROM "clustffon" GROUP BY "dosbarth" ORDER BY COUNT(*) DESC LIMIT 1
SELECT "dosbarth" FROM "clustffon" WHERE "nifer" > 2
SELECT "dosbarth" FROM "stoc" WHERE "nifer" > 2 GROUP BY "id_clustffon" HAVING COUNT("id_clustffon") > 2
SELECT COUNT(*) AS nifer_clustffonau FROM "clustffon" WHERE "pris" > 200 GROUP BY "dosbarth"
SELECT COUNT(DISTINCT c.id_clustffon) FROM "clustffon" c WHERE c.pris > 200
SELECT COUNT(DISTINCT padiau_clust) FROM "clustffon"
SELECT COUNT(*) AS nifer_badiau_clust FROM "clustffon"
SELECT "clustffon"."id_clustffon", "clustffon"."model" FROM "clustffon" JOIN "stoc" ON "clustffon"."id_clustffon" = "stoc"."id_clustffon" GROUP BY "clustffon"."id_clustffon" ORDER BY SUM("stoc"."nifer") DESC LIMIT 2
SELECT "clustffon"."id_clustffon", COUNT("stoc"."id_clustffon") AS nifer FROM "clustffon" JOIN "stoc" ON "clustffon"."id_clustffon" = "stoc"."id_clustffon" GROUP BY "clustffon"."id_clustffon" ORDER BY nifer DESC LIMIT 2
SELECT model, dosbarth, gwneuthuriad FROM "clustffon" WHERE pris = (SELECT MAX(pris) FROM "clustffon")
SELECT model, dosbarth, gwneuthuriad, pris FROM clustffon ORDER BY pris ASC LIMIT 1
SELECT "dosbarth", AVG("pris") AS "pris_cyfartalog" FROM "clustffon" GROUP BY "dosbarth"
SELECT "dosbarth", AVG("pris") AS "cyfartaledd_pris" FROM "clustffon" GROUP BY "dosbarth"
SELECT DISTINCT "dosbarth" FROM "clustffon" WHERE "padiau_clust" IN ('Powlenni', 'Padiau Cysur')
SELECT DISTINCT "dosbarthiadau_clust" FROM "clustffon" WHERE "padiau_clust" IN ('Powlenni', 'Padiau Cysur')
SELECT padiau_clust FROM "clustffon" WHERE "dosbarth" = 'Plastig'
SELECT padiau_clust FROM "clustffon" WHERE dosbarth != 'Plastig'
SELECT model FROM clustffon WHERE pris < (SELECT AVG(pris) FROM clustffon)
SELECT model FROM "clustffon" WHERE "pris" < (SELECT AVG("pris") FROM "clustffon")
SELECT siop.enw FROM siop ORDER BY siop.dyddiad_agor
SELECT siop.enw FROM siop ORDER BY siop.dyddiad_agor
SELECT s.enw, s.parcio FROM "siop" s WHERE s.cymdogaeth = 'Tarzana'
SELECT siop.enw, siop.parcio FROM siop JOIN stoc ON siop.id_siop = stoc.id_siop JOIN clustffon ON stoc.id_clustffon = clustffon.id_clustffon WHERE siop.cymdogaeth = 'Tarzana'
SELECT COUNT(DISTINCT s.cymdogaeth) AS nifer_cymdogaethau FROM siop s
SELECT COUNT(DISTINCT s.cymdogaeth) AS nifer_cymdogaethau FROM "siop" s
SELECT "cymdogaeth", COUNT(*) AS nifer FROM "siop" GROUP BY "cymdogaeth"
SELECT COUNT(*) AS faint, siop.cymdogaeth FROM "siop" GROUP BY siop.cymdogaeth
SELECT s.enw, SUM(st.nifer) AS nifer_clustffonau FROM siop s JOIN stoc st ON s.id_siop = st.id_siop GROUP BY s.id_siop ORDER BY nifer_clustffonau DESC LIMIT 1
SELECT s.enw, SUM(stoc.nifer) AS cyfanswm_nifer FROM siop s JOIN stoc ON s.id_siop = stoc.id_siop GROUP BY s.id_siop
SELECT s.enw FROM "siop" s WHERE s.id_siop NOT IN ( SELECT DISTINCT st.id_siop FROM "stoc" st GROUP BY st.id_siop HAVING COUNT(DISTINCT st.id_clustffon) = 1 )
SELECT s.enw FROM "siop" s WHERE s.id_siop NOT IN (SELECT DISTINCT st.id_siop FROM "stoc" st)
SELECT model FROM "clustffon" WHERE "id_clustffon" NOT IN (SELECT DISTINCT "id_clustffon" FROM "stoc")
SELECT model FROM "clustffon" WHERE "id_clustffon" NOT IN ( SELECT DISTINCT "id_clustffon" FROM "stoc" )
SELECT c.model FROM "clustffon" c JOIN "stoc" s ON c.id_clustffon = s.id_clustffon GROUP BY c.model ORDER BY SUM(s.nifer) DESC LIMIT 1
SELECT model FROM stoc GROUP BY id_clustffon ORDER BY SUM(nifer) DESC LIMIT 1
SELECT COUNT(*) AS faint FROM "clustffon" JOIN "stoc" ON "clustffon"."id_clustffon" = "stoc"."id_clustffon" JOIN "siop" ON "stoc"."id_siop" = "siop"."id_siop" WHERE "siop"."enw" = 'Woodman'
SELECT COUNT(DISTINCT c.id_clustffon) AS cyfanswm_nifer FROM "clustffon" c JOIN "stoc" s ON c.id_clustffon = s.id_clustffon JOIN "siop" p ON s.id_siop = p.id_siop WHERE p.enw = 'Woodman'
SELECT s.cymdogaeth FROM "siop" s LEFT JOIN "stoc" st ON s.id_siop = st.id_siop LEFT JOIN "clustffon" c ON st.id_clustffon = c.id_clustffon WHERE c.id_clustffon IS NULL GROUP BY s.cymdogaeth
SELECT s.cymdogaeth FROM "siop" s LEFT JOIN "stoc" st ON s.id_siop = st.id_siop LEFT JOIN "clustffon" c ON st.id_clustffon = c.id_clustffon WHERE c.id_clustffon IS NULL GROUP BY s.cymdogaeth HAVING COUNT(c.id_clustffon) = 0
SELECT COUNT(*) FROM "cynhadledd"
SELECT COUNT(*) FROM "cynhadledd"
SELECT DISTINCT enw_cynhadledd FROM "cynhadledd"
SELECT DISTINCT enw_cynhadledd FROM "cynhadledd"
SELECT "enw_cynhadledd", "blwyddyn", "lleoliad" FROM "cynhadledd"
SELECT "enw_cynhadledd", "blwyddyn", "lleoliad" FROM "cynhadledd"
SELECT "cynhadledd"."enw_cynhadledd", COUNT("cyfranogiad_cynhadledd"."id_staff") AS nifer_gweithiau FROM "cynhadledd" LEFT JOIN "cyfranogiad_cynhadledd" ON "cynhadledd"."id_cynhadledd" = "cyfranogiad_cynhadledd"."id_cynhadledd" GROUP BY "cynhadledd"."id_cynhadledd"
SELECT "enw_cynhadledd", COUNT(*) AS nifer FROM "cynhadledd" GROUP BY "enw_cynhadledd"
SELECT blwyddyn, COUNT(*) AS nifer_cynadleddau FROM "cynhadledd" GROUP BY blwyddyn
SELECT COUNT(*) FROM cynhadledd
SELECT blwyddyn FROM cynhadledd GROUP BY blwyddyn ORDER BY COUNT(*) ASC LIMIT 1
SELECT blwyddyn FROM cynhadledd GROUP BY blwyddyn ORDER BY COUNT(*) ASC LIMIT 1
SELECT DISTINCT "lleoliad" FROM "cynhadledd" GROUP BY "lleoliad" HAVING COUNT(*) >= 2
SELECT DISTINCT "lleoliad" FROM "cynhadledd" WHERE "blwyddyn" IN ( SELECT "blwyddyn" FROM "cynhadledd" GROUP BY "blwyddyn" HAVING COUNT(*) >= 2 )
SELECT enw_sefydliad, lleoliad, sefydwyd FROM sefydliad
SELECT enw_sefydliad, lleoliad, sefydwyd FROM sefydliad
SELECT COUNT(*) AS faint FROM sefydliad WHERE sefydlwyd >= 1850 AND sefydlwyd < 1900
SELECT COUNT(*) AS faint FROM sefydliad WHERE sefydwyd >= 1850 AND sefydwyd < 1900
SELECT enw_sefydliad, lleoliad FROM sefydliad ORDER BY sefydlwyd DESC LIMIT 1
SELECT enw_sefydliad, lleoliad FROM sefydliad WHERE sefydlwyd = (SELECT MAX(sefydlwyd) FROM sefydliad)
SELECT s.enw_sefydliad, COUNT(st.id_staff) AS nifer_staff FROM sefydliad s JOIN staff st ON s.id_sefydliad = st.id_sefydliad WHERE s.sefydlwyd > 1800 GROUP BY s.id_sefydliad
SELECT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff JOIN sefydliad sef ON s.id_sefydliad = sef.id_sefydliad WHERE sef.sefydlwyd > 1800 GROUP BY sef.id_sefydliad ORDER BY sef.id_sefydliad
SELECT s.enw_sefydliad FROM sefydliad s WHERE s.id_sefydliad NOT IN ( SELECT DISTINCT st.id_sefydliad FROM staff st )
SELECT enw_sefydliad FROM sefydliad WHERE id_sefydliad NOT IN ( SELECT DISTINCT s.id_sefydliad FROM staff s )
SELECT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff JOIN cynhadledd ch ON c.id_cynhadledd = ch.id_cynhadledd WHERE s.oedran > (SELECT AVG(s2.oedran) FROM staff s2)
SELECT DISTINCT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff WHERE s.oedran > (SELECT AVG(oedran) FROM staff)
SELECT MIN(oedran) AS oedran_leiaf, MAX(oedran) AS oedran_mwyaf FROM staff WHERE cenedligrwydd = 'Unol Daleithiau'
SELECT oedran, COUNT(*) AS cyfrif, RANK() OVER (ORDER BY COUNT(*) DESC) AS rhydd FROM staff GROUP BY oedran ORDER BY cyfrif DESC
SELECT DISTINCT c.enw_cynhadledd FROM cynhadledd c JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd JOIN staff s ON cc.id_staff = s.id_staff WHERE s.cenedligrwydd = 'Canada'
SELECT DISTINCT c.enw_cynhadledd FROM "cynhadledd" c JOIN "cyfranogiad_cynhadledd" cc ON c.id_cynhadledd = cc.id_cynhadledd JOIN "staff" s ON cc.id_staff = s.id_staff WHERE s.cenedligrwydd = 'Canada'
SELECT DISTINCT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff WHERE c.rol IN ('Siaradwr', 'Noddwr')
SELECT DISTINCT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff WHERE c.rol IN ('Siaradwr', 'Noddwr')
SELECT DISTINCT enw_cynhadledd FROM "cynhadledd" WHERE "enw_cynhadledd" LIKE '%ACL%' OR "enw_cynhadledd" LIKE '%Naccl%'
SELECT DISTINCT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff JOIN cynhadledd ch ON c.id_cynhadledd = ch.id_cynhadledd WHERE ch.enw_cynhadledd IN ('ACL', 'NACCL') ORDER BY s.enw
SELECT DISTINCT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff JOIN "cynhadledd" c2 ON c.id_cynhadledd = c2.id_cynhadledd WHERE c2.blwyddyn IN (2003, 2004)
SELECT DISTINCT s.enw FROM staff s JOIN cyfranogiad_cynhadledd c ON s.id_staff = c.id_staff JOIN "cynhadledd" cn ON c.id_cynhadledd = cn.id_cynhadledd WHERE cn.blwyddyn IN (2003, 2004)
SELECT c.enw_cynhadledd, c.blwyddyn, COUNT(cc.id_staff) AS nifer_cyfranogwyr FROM "cynhadledd" c JOIN "cyfranogiad_cynhadledd" cc ON c.id_cynhadledd = cc.id_cynhadledd GROUP BY c.id_cynhadledd
SELECT c.enw_cynhadledd, c.blwyddyn, COUNT(cc.id_staff) AS nifer_cyfranogwyr FROM "cynhadledd" c JOIN "cyfranogiad_cynhadledd" cc ON c.id_cynhadledd = cc.id_cynhadledd GROUP BY c.id_cynhadledd
SELECT c.enw_cynhadledd FROM cynhadledd c JOIN cyfranogiad_cynhadledd cc ON c.id_cynhadledd = cc.id_cynhadledd GROUP BY c.id_cynhadledd ORDER BY COUNT(cc.id_staff) DESC LIMIT 2
SELECT c.enw_cynhadledd FROM cynhadledd c JOIN cyfranogiad_cynhadledd ch ON c.id_cynhadledd = ch.id_cynhadledd GROUP BY c.id_cynhadledd ORDER BY COUNT(ch.id_staff) DESC LIMIT 2
SELECT s.enw, s.cenedligrwydd FROM staff s WHERE s.id_staff NOT IN ( SELECT DISTINCT cs.id_staff FROM cyfranogiad_cynhadledd cs )
SELECT s.enw, s.cenedligrwydd FROM staff s WHERE s.id_staff NOT IN ( SELECT DISTINCT cs.id_staff FROM cyfranogiad_cynhadledd cs )
SELECT s.enw_sefydliad, s.lleoliad FROM sefydliad s WHERE s.id_sefydliad NOT IN ( SELECT DISTINCT st.id_sefydliad FROM cyfranogiad_cynhadledd ch JOIN staff st ON ch.id_staff = st.id_staff JOIN cynhadledd c ON ch.id_cynhadledd = c.id_cynhadledd WHERE c.blwyddyn = 2004 )
SELECT s.enw_sefydliad, s.lleoliad FROM sefydliad s WHERE s.id_sefydliad NOT IN ( SELECT DISTINCT c.id_sefydliad FROM cyfranogiad_cynhadledd c JOIN staff st ON c.id_staff = st.id_staff JOIN cynhadledd ch ON c.id_cynhadledd = ch.id_cynhadledd WHERE ch.blwyddyn = 2004 )
SELECT "enw_peilot" FROM "sgiliau_peilot" ORDER BY "oedran" ASC LIMIT 1
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "oedran" = 2
SELECT p."enw_peilot" FROM "sgiliau_peilot" p JOIN "awyrendy" a ON p."enw_awyren" = a."enw_awyren" WHERE p."oedran" < (SELECT AVG("oedran") FROM "sgiliau_peilot") ORDER BY p."oedran"
SELECT enw_peilot, oedran FROM "sgiliau_peilot" WHERE oedran < (SELECT AVG(oedran) FROM "sgiliau_peilot") ORDER BY oedran ASC
SELECT * FROM "sgiliau_peilot" WHERE "oedran" < 30
SELECT * FROM "sgiliau_peilot" WHERE "oedran" < 30
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "enw_awyren" = 'Piper Cub' AND "oedran" < 35
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "oedran" < 35 AND "enw_awyren" = 'Piper Cub'
SELECT "lleoliad" FROM "awyrendy" WHERE "enw_awyren" = 'F-14 Fighter'
SELECT a.lleoliad FROM "awyrendy" a JOIN "sgiliau_peilot" p ON a.enw_awyren = p.enw_awyren WHERE p.enw_peilot = 'F-14 Fighter'
SELECT COUNT(DISTINCT "enw_awyren") AS nifer_leoedd FROM "sgiliau_peilot" WHERE "enw_awyren" IS NOT NULL
SELECT COUNT(DISTINCT "lleoliad") FROM "awyrendy"
SELECT "enw_awyren" FROM "sgiliau_peilot" WHERE "enw_peilot" = 'Jones' AND "oedran" = 32
SELECT awyrendy.enw_awyren FROM "sgiliau_peilot" JOIN "awyrendy" ON "sgiliau_peilot".enw_awyren = "awyrendy".enw_awyren WHERE "sgiliau_peilot".oedran = 32 AND "sgiliau_peilot".enw_peilot = 'Jones'
SELECT * FROM "sgiliau_peilot" WHERE "oedran" < 40
SELECT COUNT(*) FROM "sgiliau_peilot" WHERE "oedran" > 40
SELECT DISTINCT a.enw_awyren FROM "sgiliau_peilot" p JOIN "awyrendy" a ON p.enw_awyren = a.enw_awyren WHERE p.enw_awyren LIKE '%B-52 Bomber%' AND p.oedran < 35
SELECT COUNT(*) FROM "sgiliau_peilot" WHERE "oedran" < 35
SELECT p."enw_peilot" FROM "sgiliau_peilot" AS p JOIN "awyrendy" AS a ON p."enw_awyren" = a."enw_awyren" WHERE a."enw_awyren" = 'Piper Cub' ORDER BY p."oedran" ASC LIMIT 1
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "enw_awyren" = 'Piper Cub' ORDER BY "oedran" ASC LIMIT 1
SELECT enw_awyren FROM "sgiliau_peilot" GROUP BY enw_awyren ORDER BY COUNT(*) DESC LIMIT 1
SELECT "enw_awyren" FROM "sgiliau_peilot" GROUP BY "enw_awyren" ORDER BY COUNT(*) DESC LIMIT 1
SELECT "enw_awyren" FROM "sgiliau_peilot" GROUP BY "enw_awyren" ORDER BY COUNT(*) ASC LIMIT 1
SELECT "enw_awyren" FROM "sgiliau_peilot" GROUP BY "enw_awyren" ORDER BY COUNT(*) ASC LIMIT 1
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "enw_awyren" = 'Chicago'
SELECT COUNT(*) FROM "sgiliau_peilot" s JOIN "awyrendy" a ON s."enw_awyren" = a."enw_awyren" WHERE a."lleoliad" = 'Chicago'
SELECT a.enw_awyren FROM "sgiliau_peilot" p JOIN "awyrendy" a ON p."enw_awyren" = a."enw_awyren" WHERE p."enw_peilot" = 'Smith' AND p."oedran" = 41
SELECT a.enw_awyren FROM "sgiliau_peilot" p JOIN "awyrendy" a ON p.enw_awyren = a.enw_awyren WHERE p.enw_peilot = 'Smith' AND p.oedran = 41
SELECT DISTINCT "enw_awyren" FROM "sgiliau_peilot" JOIN "awyrendy" ON "sgiliau_peilot"."enw_awyren" = "awyrendy"."enw_awyren" GROUP BY "enw_awyren" HAVING COUNT(*) > 1
SELECT COUNT(DISTINCT a.enw_awyren) AS nifer_enwau_awyrennau FROM "sgiliau_peilot" s JOIN "awyrendy" a ON s.enw_awyren = a.enw_awyren
SELECT DISTINCT a.enw_awyren FROM "sgiliau_peilot" p JOIN "awyrendy" a ON p.enw_awyren = a.enw_awyren WHERE p.enw_peilot = 'Smith'
SELECT COUNT(*) FROM "sgiliau_peilot" WHERE "enw_peilot" = 'Smith'
SELECT COUNT(*) AS faint FROM "sgiliau_peilot" WHERE "oedran" > 40
SELECT COUNT(*) FROM "sgiliau_peilot" WHERE "oedran" < 40
SELECT enw_peilot FROM "sgiliau_peilot" WHERE oedran >= 30 AND oedran <= 40 ORDER BY oedran ASC
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "oedran" >= 30 AND "oedran" <= 40 ORDER BY "oedran" ASC
SELECT "enw_peilot" FROM "sgiliau_peilot" ORDER BY "oedran" DESC
SELECT enw_peilot FROM "sgiliau_peilot" ORDER BY oedran ASC
SELECT DISTINCT a.lleoliad FROM "awyrendy" a, "sgiliau_peilot" p WHERE a.enw_awyren = p.enw_awyren ORDER BY p.enw_peilot
SELECT a.enw_awyren, a.lleoliad FROM "awyrendy" a JOIN "sgiliau_peilot" s ON a.enw_awyren = s.enw_awyren ORDER BY a.enw_awyren
SELECT DISTINCT "enw_awyren" FROM "sgiliau_peilot" ORDER BY "oedran"
SELECT DISTINCT "enw_awyren" FROM "sgiliau_peilot" ORDER BY "enw_awyren"
SELECT * FROM "sgiliau_peilot" WHERE "oedran" < 40 OR "oedran" > 30
SELECT COUNT(*) FROM "sgiliau_peilot" WHERE "oedran" > 40 OR "oedran" < 30
SELECT enw_peilot, oedran FROM "sgiliau_peilot" WHERE enw_awyren = 'Piper Cub' AND oedran < 35 UNION SELECT enw_peilot, oedran FROM "sgiliau_peilot" WHERE enw_awyren = 'F-14 Fighter' AND oedran >= 30
SELECT p."enw_peilot", p."oedran" FROM "sgiliau_peilot" p JOIN "awyrendy" a ON p."enw_awyren" = a."enw_awyren" WHERE (a."enw_awyren" = 'Piper Cub' AND p."oedran" > 35) OR (a."enw_awyren" = 'F-14 Fighter' AND p."oedran" < 30)
SELECT * FROM "sgiliau_peilot" WHERE "enw_awyren" = 'Piper Cub' AND "enw_awyren" != 'B-52 Bomber'
SELECT DISTINCT p.enw_peilot FROM "sgiliau_peilot" p JOIN "awyrendy" a ON p.enw_awyren = a.enw_awyren WHERE a.enw_awyren IN ('Piper Cub') AND a.enw_awyren NOT IN ('B-52 Bomber')
SELECT * FROM "sgiliau_peilot" WHERE "enw_awyren" IN ('Piper Cub', 'B-52 Bomber')
SELECT enw_peilot FROM "sgiliau_peilot" WHERE enw_awyren IN ('Piper Cub', 'B-52 Bomber')
SELECT AVG(oedran) AS cyfartalog, MIN(oedran) AS lleiaf FROM "sgiliau_peilot"
SELECT AVG(oedran) AS cyfartalog, MIN(oedran) AS lleiaf FROM "sgiliau_peilot"
SELECT DISTINCT p."enw_peilot" FROM "sgiliau_peilot" p JOIN "awyrendy" a ON p."enw_awyren" = a."enw_awyren" WHERE a."lleoliad" IN ('Austin', 'Boston')
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "enw_awyren" IN ('Austin', 'Boston')
SELECT DISTINCT "enw_peilot" FROM "sgiliau_peilot" WHERE "enw_awyren" IN ('Piper Cub', 'F-14 Fighter')
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "enw_awyren" IN ('Piper Cub', 'F-14 Fighter')
SELECT a.enw_awyren, AVG(s.oedran) AS cyfartalog_oedran FROM "sgiliau_peilot" s JOIN "awyrendy" a ON s.enw_awyren = a.enw_awyren GROUP BY a.enw_awyren
SELECT "enw_awyren", AVG("oedran") AS cyfartalog_oedran FROM "sgiliau_peilot" GROUP BY "enw_awyren"
SELECT COUNT(*) AS nifer, "enw_awyren" AS math FROM "awyrendy" GROUP BY "enw_awyren"
SELECT "enw_awyren", COUNT(*) FROM "sgiliau_peilot" GROUP BY "enw_awyren"
SELECT DISTINCT a.enw_awyren, MIN(p.enw_peilot) AS enw_peilot_hynaf FROM "sgiliau_peilot" p JOIN "awyrendy" a ON p.enw_awyren = a.enw_awyren GROUP BY a.enw_awyren ORDER BY a.enw_awyren
SELECT DISTINCT a.enw_awyren, p.enw_peilot FROM "sgiliau_peilot" p JOIN "awyrendy" a ON p.enw_awyren = a.enw_awyren ORDER BY p.enw_peilot DESC, a.enw_awyren
SELECT DISTINCT p."enw_peilot", a."enw_awyren" FROM "sgiliau_peilot" p JOIN "awyrendy" a ON p."enw_awyren" = a."enw_awyren" ORDER BY a."enw_awyren"
SELECT DISTINCT a.enw_awyren, p.enw_peilot FROM "sgiliau_peilot" p JOIN "awyrendy" a ON p.enw_awyren = a.enw_awyren WHERE p.oedran = (SELECT MAX(oedran) FROM "sgiliau_peilot") ORDER BY a.enw_awyren
SELECT MAX(oedran) AS mwyaf_oedran, enw_peilot FROM "sgiliau_peilot" GROUP BY enw_peilot
SELECT DISTINCT "enw_peilot", MAX("oedran") AS mwyaf_oedran FROM "sgiliau_peilot" GROUP BY "enw_peilot"
SELECT a.lleoliad, COUNT(s.enw_peilot) AS nifer, AVG(s.oedran) AS oedran_cyfartalog FROM "sgiliau_peilot" s JOIN "awyrendy" a ON s.enw_awyren = a.enw_awyren GROUP BY a.lleoliad
SELECT a.lleoliad, COUNT(p.enw_peilot) AS nifer_peilotiaid, AVG(p.oedran) AS hoedran_cyfartalog FROM "sgiliau_peilot" p JOIN "awyrendy" a ON p.enw_awyren = a.enw_awyren GROUP BY a.lleoliad
SELECT COUNT(*) AS nifer_peilotiaid FROM "sgiliau_peilot" WHERE "oedran" < 35
SELECT DISTINCT a.enw_awyren, COUNT(s.enw_peilot) FROM "sgiliau_peilot" s JOIN "awyrendy" a ON s.enw_awyren = a.enw_awyren WHERE s.oedran < 35 GROUP BY a.enw_awyren
SELECT a.lleoliad FROM "awyrendy" a JOIN "sgiliau_peilot" p ON a.enw_awyren = p.enw_awyren ORDER BY p.oedran ASC LIMIT 1
SELECT a.lleoliad FROM "sgiliau_peilot" s JOIN "awyrendy" a ON s."enw_awyren" = a."enw_awyren" ORDER BY s."oedran" ASC LIMIT 1
SELECT "enw_peilot", "oedran" FROM "sgiliau_peilot" WHERE "enw_awyren" = 'Austin'
SELECT p."enw_peilot", p."oedran" FROM "sgiliau_peilot" p JOIN "awyrendy" a ON p."enw_awyren" = a."enw_awyren" WHERE a."lleoliad" = 'Austin'
SELECT "enw_peilot" FROM "sgiliau_peilot" WHERE "oedran" > (SELECT MIN("oedran") FROM "sgiliau_peilot" WHERE "enw_awyren" = 'Piper Cub') ORDER BY "oedran" DESC
SELECT enw_peilot FROM "sgiliau_peilot" WHERE enw_awyren NOT IN (SELECT enw_awyren FROM "awyrendy" WHERE lleoliad = 'Piper Cub') ORDER BY enw_peilot
SELECT COUNT(*) FROM "sgiliau_peilot" p JOIN "awyrendy" a ON p."enw_awyren" = a."enw_awyren" WHERE a."enw_awyren" = 'F-14 Fighter'
SELECT COUNT(*) AS faint FROM "sgiliau_peilot" WHERE "enw_awyren" = 'F-14 Fighter' AND oedran < (SELECT MIN(oedran) FROM "sgiliau_peilot" WHERE "enw_awyren" = 'F-14 Fighter')
SELECT DISTINCT enw_awyren FROM awyrendy WHERE enw_awyren LIKE '%Bomber%'
SELECT DISTINCT enw_awyren FROM "awyrendy" WHERE enw_awyren LIKE '%Bomber%'
SELECT COUNT(*) AS nifer FROM "sgiliau_peilot" WHERE "oedran" > (SELECT MIN("oedran") FROM "sgiliau_peilot" WHERE "enw_awyren" = 'Piper Cub')
SELECT COUNT(*) FROM "sgiliau_peilot" WHERE "oedran" < (SELECT MIN("oedran") FROM "sgiliau_peilot" WHERE "enw_awyren" = 'Piper Cub')
SELECT enw FROM dosbarth ORDER BY arwynebedd_km DESC LIMIT 1
SELECT arwynebedd_km, gwefan_llywodraeth FROM dosbarth ORDER BY poblogaeth ASC LIMIT 1
SELECT "enw", "poblogaeth" FROM "dosbarth" WHERE "arwynebedd_km" > (SELECT AVG("arwynebedd_km") FROM "dosbarth")
SELECT MAX(arwynebedd_km) AS max_area, AVG(arwynebedd_km) AS avg_area FROM "dosbarth"
SELECT SUM(d.poblogaeth) FROM "dosbarth" d JOIN "dosbarth_llefarydd" dl ON d."id_dosbarth" = dl."id_dosbarth" JOIN "llefarydd" l ON dl."id_llefarydd" = l."id_llefarydd" ORDER BY l."safle" DESC LIMIT 3
SELECT "id_dosbarth", "enw", "gwefan_llywodraeth" FROM "dosbarth" ORDER BY "poblogaeth"
SELECT "enw" FROM "dosbarth" WHERE "gwefan_llywodraeth" LIKE '%gov%'
SELECT "id_dosbarth", "enw" FROM "dosbarth" WHERE "poblogaeth" > 4000 OR "arwynebedd_km" > 3000
SELECT l.enw AS enw_lefarwydd, dl.teitl_araith AS teitl_hareith FROM llefarydd l JOIN dosbarth_llefarydd dl ON l.id_llefarydd = dl.id_llefarydd
SELECT AVG(pwyntiau) AS cyfartalog_pwyntiau, AVG(oedran) AS cyfartalog_oedran FROM llefarydd WHERE safle = 1
SELECT l.enw, l.pwyntiau FROM "llefarydd" l JOIN "dosbarth_llefarydd" dl ON l.id_llefarydd = dl.id_llefarydd WHERE l.oedran < 40
SELECT l.enw, l.oedran FROM "llefarydd" l JOIN "dosbarth_llefarydd" dl ON l.id_llefarydd = dl.id_llefarydd ORDER BY l.oedran ASC LIMIT 1
SELECT l.* FROM llefarydd l JOIN dosbarth_llefarydd dlf ON l.id_llefarydd = dlf.id_llefarydd WHERE l.pwyntiau < (SELECT AVG(dlf.pwyntiau) FROM dosbarth_llefarydd dlf)
SELECT "enw" FROM "dosbarth" WHERE "id_dosbarth" IN (SELECT "id_dosbarth" FROM "dosbarth_llefarydd" GROUP BY "id_dosbarth" ORDER BY COUNT("id_llefarydd") DESC LIMIT 1)
SELECT l.enw FROM "llefarydd" l JOIN "dosbarth_llefarydd" dl ON l.id_llefarydd = dl.id_llefarydd JOIN "dosbarth" d ON dl.id_dosbarth = d.id_dosbarth WHERE dl.blwyddyn_dechrau < '2004' GROUP BY l.enw
SELECT d.enw AS enw_dosbarth, COUNT(dl.id_llefarydd) AS nifer_llefarydd FROM "dosbarth" d JOIN "dosbarth_llefarydd" dl ON d.id_dosbarth = dl.id_dosbarth GROUP BY d.id_dosbarth
SELECT DISTINCT "enw" FROM "dosbarth" WHERE "id_dosbarth" IN (SELECT "id_dosbarth" FROM "dosbarth_llefarydd" WHERE "id_llefarydd" IN (SELECT "id_llefarydd" FROM "llefarydd" WHERE "safle" = 1 OR "safle" = 2))
SELECT DISTINCT d.enw FROM "dosbarth" d JOIN "dosbarth_llefarydd" dl ON d.id_dosbarth = dl.id_dosbarth JOIN "llefarydd" l ON dl.id_llefarydd = l.id_llefarydd GROUP BY d.id_dosbarth HAVING COUNT(l.id_llefarydd) > 1
SELECT COUNT(*) FROM dosbarth WHERE id_dosbarth NOT IN (SELECT DISTINCT id_dosbarth FROM dosbarth_llefarydd)
SELECT l.enw FROM "llefarydd" l WHERE l.id_llefarydd NOT IN ( SELECT dl.id_llefarydd FROM "dosbarth_llefarydd" dl )
SELECT SUM(d.poblogaeth) AS cyfanswm_poblogaeth, AVG(d.poblogaeth) AS poblogaeth_gyfartalog FROM "dosbarth" d JOIN "dosbarth_llefarydd" dlf ON d."id_dosbarth" = dlf."id_dosbarth" JOIN "llefarydd" l ON dlf."id_llefarydd" = l."id_llefarydd"
SELECT teitl FROM cerfluniau ORDER BY blwyddyn DESC LIMIT 1
SELECT teitl FROM cerfluniau ORDER BY blwyddyn DESC LIMIT 1
SELECT teitl, lleoliad FROM paentiadau ORDER BY blwyddyn ASC LIMIT 1
SELECT p.teitl, p.lleoliad FROM "paentiadau" p JOIN "artistiaid" a ON p.id_peintiwr = a.id_artist ORDER BY p.blwyddyn ASC LIMIT 1
SELECT teitl FROM cerfluniau WHERE lleoliad = 'Oriel 226'
SELECT teitl FROM cerfluniau WHERE lleoliad = 'Oriel 226'
SELECT teitl, lleoliad FROM paentiadau
SELECT p.teitl, p.lleoliad FROM "paentiadau" p JOIN "artistiaid" a ON p.id_peintiwr = a.id_artist
SELECT teitl, lleoliad FROM cerfluniau
SELECT c.teitl AS enw, c.lleoliad AS lleoliad FROM cerfluniau c
SELECT cyfrwng FROM paentiadau WHERE id_paentiad = 80
SELECT cyfrwng FROM paentiadau WHERE id_paentiad = 80
SELECT "enw_cyntaf", "cyfenw" FROM "artistiaid" WHERE "blwyddyn_geni" > 1850
SELECT enw_cyntaf FROM "artistiaid" WHERE blwyddyn_geni > 1850
SELECT c.teitl, c.blwyddyn FROM cerfluniau c WHERE c.lleoliad != 'Oriel 226'
SELECT c.teitl, c.blwyddyn FROM cerfluniau c WHERE c.lleoliad != 'Oriel 226'
SELECT DISTINCT a.enw_cyntaf, a.cyfenw FROM "artistiaid" a WHERE a.id_artist IN ( SELECT c.id_cerflunydd FROM "cerfluniau" c WHERE c.blwyddyn < 1900 )
SELECT DISTINCT a.enw_cyntaf, a.cyfenw FROM "artistiaid" a JOIN "cerfluniau" c ON a.id_artist = c.id_cerflunydd WHERE c.blwyddyn < 1900
SELECT DISTINCT a.blwyddyn_geni FROM "artistiaid" a JOIN "cerfluniau" c ON a.id_artist = c.id_cerflunydd WHERE c.blwyddyn > 1920
SELECT DISTINCT a.blwyddyn_geni FROM "artistiaid" a JOIN "cerfluniau" c ON a.id_artist = c.id_cerflunydd WHERE c.blwyddyn > 1920
SELECT enw_cyntaf, cyfenw FROM artistiaid WHERE blwyddyn_marwolaeth - blwyddyn_geni = (SELECT MAX(blwyddyn_marwolaeth - blwyddyn_geni) FROM artistiaid) ORDER BY blwyddyn_marwolaeth - blwyddyn_geni DESC LIMIT 1
SELECT enw_cyntaf FROM artistiaid ORDER BY blwyddyn_marwolaeth - blwyddyn_geni DESC LIMIT 1
SELECT "artistiaid"."blwyddyn_marwolaeth" - "artistiaid"."blwyddyn_geni" AS oedran FROM "artistiaid" ORDER BY "artistiaid"."blwyddyn_marwolaeth" - "artistiaid"."blwyddyn_geni" ASC LIMIT 1
SELECT MAX("blwyddyn_marwolaeth" - "blwyddyn_geni") AS oedran FROM "artistiaid"
SELECT a.enw_cyntaf, a.blwyddyn_geni, a.blwyddyn_marwolaeth FROM "artistiaid" a JOIN "paentiadau" p ON a.id_artist = p.id_peintiwr WHERE (a.blwyddyn_marwolaeth - a.blwyddyn_geni) = ( SELECT MAX(p2.blwyddyn_marwolaeth - p2.blwyddyn_geni) FROM "artistiaid" p2 JOIN "paentiadau" p3 ON p2.id_artist = p3.id_peintiwr )
SELECT enw_cyntaf, blwyddyn_marwolaeth - blwyddyn_geni AS oedran FROM artistiaid ORDER BY (blwyddyn_marwolaeth - blwyddyn_geni) DESC LIMIT 1
SELECT COUNT(*) AS o_faint FROM paentiadau WHERE lleoliad = 'Oriel 240'
SELECT COUNT(*) FROM paentiadau WHERE lleoliad = 'Oriel 240'
SELECT COUNT(*) AS rhif_paentiadau FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE a.blwyddyn_marwolaeth - a.blwyddyn_geni = ( SELECT MAX(bmw - bbg) FROM artistiaid b WHERE b.bmw - b.bbg > 0 )
SELECT COUNT(*) AS nifer_paentiadau FROM paentiadau WHERE id_peintiwr = ( SELECT id_artist FROM artistiaid WHERE blwyddyn_marwolaeth - blwyddyn_geni = ( SELECT MAX(bmw - bg) FROM artistiaid ) )
SELECT p.teitl, p.blwyddyn FROM "paentiadau" p JOIN "artistiaid" a ON p.id_peintiwr = a.id_artist WHERE a.enw_cyntaf = 'Mary'
SELECT p.teitl, p.blwyddyn FROM "paentiadau" p JOIN "artistiaid" a ON p.id_peintiwr = a.id_artist WHERE a.enw_cyntaf = 'Mary'
SELECT p.lled_mm FROM "paentiadau" p JOIN "artistiaid" a ON p.id_peintiwr = a.id_artist WHERE a.blwyddyn_geni < 1850
SELECT COUNT(*) AS llydan FROM paentiadau JOIN artistiaid ON paentiadau.id_peintiwr = artistiaid.id_artist WHERE artistiaid.blwyddyn_geni < 1850
SELECT "lleoliad", "cyfrwng" FROM "paentiadau" WHERE "id_peintiwr" = (SELECT "id_artist" FROM "artistiaid" WHERE "enw_cyntaf" = 'Pablo')
SELECT "lleoliad", "cyfrwng" FROM "paentiadau" WHERE "id_peintiwr" = (SELECT "id_artist" FROM "artistiaid" WHERE "enw_cyntaf" = 'Pablo')
SELECT DISTINCT a.enw_cyntaf, a.cyfenw FROM "artistiaid" a WHERE a.id_artist IN ( SELECT id_peintiwr FROM "paentiadau" ) AND a.id_artist IN ( SELECT id_cerflunydd FROM "cerfluniau" )
SELECT DISTINCT "enw_cyntaf" FROM "artistiaid" WHERE "id_artist" IN (SELECT "id_peintiwr" FROM "paentiadau" UNION SELECT "id_cerflunydd" FROM "cerfluniau")
SELECT DISTINCT a.enw_cyntaf, a.cyfenw FROM "artistiaid" a WHERE a.id_artist IN ( SELECT id_peintiwr FROM "paentiadau" WHERE cyfrwng = 'olew' ) AND a.id_artist IN ( SELECT id_peintiwr FROM "paentiadau" WHERE cyfrwng = 'lithograffig' )
SELECT a.enw_cyntaf, a.cyfenw FROM "paentiadau" p JOIN "artistiaid" a ON p.id_peintiwr = a.id_artist WHERE p.cyfrwng = 'olew' AND p.cyfrwng_ar = 'lithograffig' ORDER BY a.enw_cyntaf, a.cyfenw
SELECT a.blwyddyn_geni FROM "paentiadau" p JOIN "artistiaid" a ON p.id_peintiwr = a.id_artist WHERE p.blwyddyn = 1884 AND p.lleoliad = 'cynfas'
SELECT a.blwyddyn_geni FROM "artistiaid" a JOIN "paentiadau" p ON a.id_artist = p.id_peintiwr WHERE p.blwyddyn = 1884
SELECT DISTINCT enw_cyntaf FROM "artistiaid" WHERE "id_artist" IN ( SELECT "id_peintiwr" FROM "paentiadau" WHERE "cyfrwng" = 'olew' AND "lleoliad" = 'Oriel 241' )
SELECT a.enw_cyntaf FROM "paentiadau" p JOIN "artistiaid" a ON p.id_peintiwr = a.id_artist WHERE p.cyfrwng = 'olew' AND p.lleoliad = 'Oriel 241'
SELECT cyfrwng, COUNT(*) AS nifer FROM paentiadau GROUP BY cyfrwng
SELECT cyfrwng, COUNT(*) AS nifer FROM paentiadau GROUP BY cyfrwng
SELECT cyfrwng, AVG(uchder_mm) AS uchder_cyfartalog FROM paentiadau GROUP BY cyfrwng
SELECT cyfrwng, AVG(uchder_mm) AS uchder_cyfartalog FROM paentiadau GROUP BY cyfrwng
SELECT COUNT(*) AS nifer, lleoliad FROM paentiadau WHERE blwyddyn < 1900 GROUP BY lleoliad
SELECT COUNT(*) AS o baentiadau FROM paentiadau WHERE blwyddyn < 1900 GROUP BY lleoliad
SELECT teitl FROM paentiadau WHERE blwyddyn > 1910 AND cyfrwng = 'olew'
SELECT teitl FROM paentiadau WHERE cyfrwng = 'olew' AND blwyddyn > 1910
SELECT DISTINCT "id_peintiwr" FROM "paentiadau" WHERE "cyfrwng" = 'olew' AND "lleoliad" = 'Oriel 240'
SELECT DISTINCT a.id_artist FROM "paentiadau" p JOIN "artistiaid" a ON p.id_peintiwr = a.id_artist WHERE p.cyfrwng = 'olew' AND p.lleoliad = 'Oriel 240'
SELECT teitl FROM paentiadau WHERE uchder_mm > (SELECT AVG(uchder_mm) FROM paentiadau)
SELECT DISTINCT p.teitl FROM "paentiadau" p WHERE p.uchder_mm > (SELECT AVG(uchder_mm) FROM "paentiadau") ORDER BY p.teitl
SELECT DISTINCT "id_paentiad" FROM "paentiadau" WHERE "lleoliad" = 'Oriel 240'
SELECT DISTINCT "id_paentiad" FROM "paentiadau" WHERE "id_peintiwr" IN ( SELECT "id_artist" FROM "artistiaid" WHERE "blwyddyn_marwolaeth" IS NOT NULL ) AND "lleoliad" = 'Oriel 240'
SELECT MIN("blwyddyn") FROM "paentiadau"
SELECT MIN(id_paentiad) FROM paentiadau
SELECT enw_cyntaf, cyfenw FROM artistiaid WHERE id_artist IN (SELECT id_cerflunydd FROM cerfluniau WHERE teitl LIKE '%benyw%')
SELECT enw_cyntaf FROM "artistiaid" WHERE "id_artist" IN (SELECT "id_cerflunydd" FROM "cerfluniau" WHERE "teitl" LIKE '%benyw%')
SELECT teitl FROM paentiadau ORDER BY cyfrwng
SELECT teitl FROM paentiadau WHERE lleoliad = 'yr wyddor' GROUP BY teitl
SELECT teitl FROM paentiadau ORDER BY uchder_mm
SELECT teitl FROM paentiadau ORDER BY uchder_mm ASC
SELECT p.teitl, c.teitl FROM "paentiadau" p JOIN "artistiaid" a ON p.id_peintiwr = a.id_artist JOIN "cerfluniau" c ON a.id_artist = c.id_cerflunydd WHERE p.blwyddyn BETWEEN 1900 AND 1950 AND c.blwyddyn BETWEEN 1900 AND 1950
SELECT p.teitl AS paentiad, c.teitl AS cerflun FROM "paentiadau" p JOIN "artistiaid" a ON p.id_peintiwr = a.id_artist JOIN "cerfluniau" c ON a.id_artist = c.id_cerflunydd WHERE p.blwyddyn BETWEEN 1900 AND 1950 OR c.blwyddyn BETWEEN 1900 AND 1950
SELECT p.teitl, c.teitl FROM "paentiadau" p JOIN "artistiaid" a ON p.id_peintiwr = a.id_artist JOIN "cerfluniau" c ON a.id_artist = c.id_cerflunydd WHERE a.blwyddyn_geni = 222
SELECT teitl FROM paentiadau WHERE id_peintiwr = 222 UNION SELECT teitl FROM cerfluniau WHERE id_cerflunydd = 222
SELECT "id_artist" FROM "paentiadau" WHERE "blwyddyn" < 1900 GROUP BY "id_artist" ORDER BY COUNT(*) DESC LIMIT 1
SELECT "id_artist" FROM "paentiadau" WHERE "blwyddyn" < 1900 GROUP BY "id_artist" ORDER BY COUNT(*) DESC LIMIT 1
SELECT enw_cyntaf FROM artistiaid a cerfluniau WHERE artistiaid.id_artist = cerfluniau.id_cerflunydd GROUP BY artistiaid.id_artist ORDER BY COUNT(cerfluniau.id_cerflun) DESC LIMIT 1
SELECT enw_cyntaf FROM artistiaid a WHERE id_artist IN (SELECT id_cerflunydd FROM cerfluniau GROUP BY id_cerflunydd ORDER BY COUNT(*) DESC LIMIT 1)
SELECT teitl FROM paentiadau WHERE lled_mm < 600 OR uchder_mm > 800
SELECT teitl FROM paentiadau WHERE lled_mm < 600 OR uchder_mm > 800
SELECT DISTINCT "lleoliad" FROM "paentiadau" WHERE "blwyddyn" < 1885 OR "blwyddyn" > 1930
SELECT DISTINCT "lleoliad" FROM "paentiadau" WHERE "blwyddyn" < 1885 OR "blwyddyn" > 1930
SELECT id_paentiad FROM paentiadau WHERE uchder_mm > 500 AND uchder_mm < 2000
SELECT id_paentiad FROM paentiadau WHERE uchder_mm > 500 AND lled_mm < 2000
SELECT DISTINCT "lleoliad" FROM "paentiadau" WHERE "cyfrwng_ar" IN ('panel', 'cynfas')
SELECT "lleoliad" FROM "paentiadau" WHERE "cyfrwng_ar" IN ('panel', 'cynfas')
SELECT "lleoliad" FROM "paentiadau" WHERE "blwyddyn" < 1885 OR "blwyddyn" > 1930
SELECT DISTINCT "lleoliad" FROM "paentiadau" WHERE "blwyddyn" < 1885 OR "blwyddyn" > 1930
SELECT AVG(uchder_mm, lled_mm) FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = 'Oriel 241'
SELECT AVG(uchder_mm, lled_mm) FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = 'Oriel 241'
SELECT MAX(uchder_mm) AS uchder_mwyaf, id_paentiad FROM paentiadau WHERE blwyddyn < 1900 ORDER BY uchder_mm DESC LIMIT 1
SELECT uchder_mm, lled_mm FROM paentiadau WHERE blwyddyn < 1900 ORDER BY uchder_mm DESC LIMIT 1
SELECT "blwyddyn", MAX("uchder_mm") AS mwyaf_uchder, MAX("lled_mm") AS mwyaf_lled FROM "paentiadau" GROUP BY "blwyddyn"
SELECT MAX(uchder_mm) AS mwyaf_uchder, MAX(lled_mm) AS mwyaf_lled, blwyddyn FROM paentiadau GROUP BY blwyddyn ORDER BY mwyaf_uchder DESC, mwyaf_lled DESC LIMIT 1
SELECT p.teitl, AVG(p.uchder_mm) AS uchder_cyartlogol, AVG(p.lled_mm) AS lled_cyartlogol, a.enw_cyntaf FROM "paentiadau" p JOIN "artistiaid" a ON p.id_peintiwr = a.id_artist GROUP BY a.id_artist, a.enw_cyntaf ORDER BY a.enw_cyntaf
SELECT p.teitl, AVG(p.uchder_mm), AVG(p.lled_mm), a.enw_cyntaf FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist GROUP BY a.id_artist, a.enw_cyntaf ORDER BY a.enw_cyntaf
SELECT "enw_cyntaf", COUNT(*) AS nifer_gweithiau FROM "paentiadau" GROUP BY "id_peintiwr" HAVING COUNT(*) >= 2
SELECT a.enw_cyntaf, COUNT(p.id_paentiad) AS nifer FROM "artistiaid" a JOIN "paentiadau" p ON a.id_artist = p.id_peintiwr GROUP BY a.id_artist HAVING COUNT(p.id_paentiad) >= 2 ORDER BY nifer DESC
SELECT "blwyddyn_marwolaeth" FROM "artistiaid" WHERE "id_artist" IN (SELECT "id_peintiwr" FROM "paentiadau" GROUP BY "id_peintiwr" HAVING COUNT(*) = 3)
SELECT a.enw_cyntaf, a.blwyddyn_marwolaeth FROM "artistiaid" a JOIN "paentiadau" p ON a.id_artist = p.id_peintiwr GROUP BY a.id_artist HAVING COUNT(p.id_paentiad) < 4
SELECT a.blwyddyn_marwolaeth FROM "artistiaid" a JOIN "cerfluniau" c ON a.id_artist = c.id_cerflunydd GROUP BY a.id_artist ORDER BY COUNT(c.id_cerflun) ASC LIMIT 1
SELECT a.blwyddyn_marwolaeth FROM "artistiaid" a JOIN "cerfluniau" c ON a.id_artist = c.id_cerflunydd GROUP BY a.id_artist ORDER BY COUNT(c.id_cerflun) ASC LIMIT 1
SELECT id_paentiad, uchder_mm FROM paentiadau WHERE lleoliad = 'Oriel 240' AND lled_mm = (SELECT MAX(lled_mm) FROM paentiadau WHERE lleoliad = 'Oriel 240')
SELECT uchder, id_paentiad FROM paentiadau WHERE lleoliad = 'Oriel 240' ORDER BY uchder ASC LIMIT 1
SELECT id_paentiad FROM paentiadau WHERE lleoliad = 'Oriel 240' ORDER BY blwyddyn ASC
SELECT id_paentiad, teitl, blwyddyn, uchder_mm, lled_mm, cyfrwng, cyfrwng_ar, lleoliad FROM paentiadau WHERE id_paentiad IN ( SELECT id_paentiad FROM paentiadau WHERE lleoliad = 'Oriel 240' ) AND blwyddyn < ( SELECT MIN(blwyddyn) FROM paentiadau WHERE lleoliad = 'Oriel 240' )
SELECT id_paentiad FROM paentiadau WHERE uchder_mm > (SELECT MAX(uchder_mm) FROM paentiadau WHERE blwyddyn > 1900)
SELECT id_paentiad FROM paentiadau WHERE blwyddyn > (SELECT MAX(blwyddyn) FROM paentiadau WHERE blwyddyn > 1900)
SELECT a.enw_cyntaf, COUNT(p.id_paentiad) FROM "artistiaid" a JOIN "paentiadau" p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' GROUP BY a.id_artist ORDER BY COUNT(p.id_paentiad) DESC LIMIT 3
SELECT a.enw_cyntaf, COUNT(p.id_paentiad) AS nifer_paentiadau FROM "artistiaid" a JOIN "paentiadau" p ON a.id_artist = p.id_peintiwr WHERE p.cyfrwng = 'olew' GROUP BY a.id_artist ORDER BY nifer_paentiadau DESC LIMIT 1
SELECT id_paentiad, lleoliad, teitl FROM paentiadau WHERE cyfrwng = 'olew' ORDER BY blwyddyn
SELECT p.id_paentiad, p.lleoliad, p.teitl FROM paentiadau p WHERE p.cyfrwng = 'olew' ORDER BY p.blwyddyn
SELECT blwyddyn, lleoliad, teitl FROM paentiadau WHERE uchder_mm > 1000 ORDER BY teitl
SELECT blwyddyn, lleoliad, teitl FROM paentiadau WHERE uchder_mm > 1000 ORDER BY blwyddyn
SELECT a.enw_cyntaf, a.cyfenw FROM "artistiaid" a JOIN "paentiadau" p ON a.id_artist = p.id_peintiwr WHERE a.id_artist NOT IN (SELECT id_cerflunydd FROM "cerfluniau")
SELECT a.enw_cyntaf, a.cyfenw FROM "artistiaid" a WHERE a.id_artist NOT IN (SELECT id_cerflunydd FROM "cerfluniau") AND a.id_artist IN (SELECT id_peintiwr FROM "paentiadau")
SELECT DISTINCT "lleoliad" FROM "paentiadau" WHERE "blwyddyn" < 1885 AND "cyfrwng_ar" = 'cynfas'
SELECT p.teitl, p.lleoliad FROM paentiadau p JOIN artistiaid a ON p.id_peintiwr = a.id_artist WHERE p.blwyddyn < 1885 AND p.lleoliad != 'cynfas'
SELECT COUNT(*) AS faint_o_rasys FROM "ras"
SELECT COUNT(*) FROM "ras"
SELECT r.enw_ras, r.tim_buddugol FROM ras r ORDER BY r.tim_buddugol
SELECT g.enw_gyrrwr, r.tim_buddugol FROM "gyrrwr" g JOIN "ras" r ON g.id_gyrrwr = r.id_gyrrwr ORDER BY r.tim_buddugol
SELECT DISTINCT r.gyrrwr_buddugol FROM "ras" r WHERE r.safle_blaen != 'Junior Strous'
SELECT g.enw_gyrrwr FROM "gyrrwr" g JOIN "ras" r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.gyrrwr_buddugol = 'Junior Strous' AND r.safle_blaen IS NULL
SELECT "gwneuthurwr" FROM "gyrrwr" ORDER BY "oedran" ASC
SELECT DISTINCT gwneuthurwr, oedran FROM "gyrrwr" ORDER BY oedran ASC
SELECT DISTINCT "cystadleuydd" FROM "gyrrwr" WHERE "oedran" <= 20
SELECT DISTINCT cystadleuydd FROM "gyrrwr" WHERE "oedran" >= 20
SELECT MIN(oedran) AS oedran_leiaf, MAX(oedran) AS oedran_mwyaf FROM "gyrrwr"
SELECT MIN(oedran) AS oedran_leiaf, MAX(oedran) AS oedran_mwyaf FROM "gyrrwr"
SELECT COUNT(DISTINCT r.ffordd) AS nifer_beiriannau FROM ras r JOIN "gyrrwr" g ON r.id_gyrrwr = g.id_gyrrwr WHERE g.oedran < 30 AND g.oedran >= 20
SELECT COUNT(DISTINCT "peiriant") FROM "gyrrwr" WHERE "oedran" > 30 OR "oedran" < 20
SELECT enw_gyrrwr FROM "gyrrwr" ORDER BY oedran DESC
SELECT enw_gyrrwr FROM "gyrrwr" ORDER BY enw_gyrrwr DESC
SELECT g.enw_gyrrwr, r.enw_ras FROM "gyrrwr" g JOIN "ras" r ON g.id_gyrrwr = r.id_gyrrwr
SELECT g.enw_gyrrwr, r.enw_ras FROM "gyrrwr" g JOIN "ras" r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.gyrrwr_buddugol = g.enw_gyrrwr
SELECT "gyrrwr"."enw_gyrrwr", COUNT("ras"."ffordd") AS nifer_rasys FROM "gyrrwr" JOIN "ras" ON "gyrrwr"."id_gyrrwr" = "ras"."id_gyrrwr" GROUP BY "gyrrwr"."id_gyrrwr" ORDER BY nifer_rasys DESC
SELECT COUNT(*) AS "nifer_rasys" FROM "ras" GROUP BY "gyrrwr_buddugol"
SELECT g.oedran FROM "gyrrwr" g JOIN "ras" r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.id_gyrrwr ORDER BY COUNT(r.ffordd) DESC LIMIT 1
SELECT g.oedran FROM "gyrrwr" g JOIN "ras" r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.id_gyrrwr ORDER BY COUNT(r.ffordd) DESC LIMIT 1
SELECT "enw_gyrrwr", "oedran" FROM "gyrrwr" WHERE "id_gyrrwr" IN ( SELECT "id_gyrrwr" FROM "ras" GROUP BY "id_gyrrwr" HAVING COUNT(*) >= 2 )
SELECT DISTINCT g.enw_gyrrwr, g.oedran FROM "gyrrwr" g JOIN "ras" r ON g.id_gyrrwr = r.id_gyrrwr GROUP BY g.id_gyrrwr HAVING COUNT(*) >= 2
SELECT DISTINCT r.enw_ras FROM ras r JOIN gyrrwr g ON r.id_gyrrwr = g.id_gyrrwr WHERE g.oedran <= 26
SELECT enw_ras FROM ras WHERE gyrrwr_buddugol IN ( SELECT enw_gyrrwr FROM "gyrrwr" WHERE oedran <= 26 )
SELECT enw_gyrrwr FROM "gyrrwr" WHERE gwneuthurwr != 'Bugatti'
SELECT DISTINCT enw_gyrrwr FROM "gyrrwr" WHERE gwneuthurwr != 'Bugatti'
SELECT "gwneuthurwr", COUNT(*) AS nifer FROM "gyrrwr" GROUP BY "gwneuthurwr"
SELECT DISTINCT "gyrrwr" FROM "ras" GROUP BY "gyrrwr" HAVING COUNT(DISTINCT "id_gyrrwr") = (SELECT COUNT(DISTINCT "id_gyrrwr") FROM "ras")
SELECT enw_gyrrwr, COUNT(*) AS cyfrif FROM "gyrrwr" GROUP BY enw_gyrrwr ORDER BY cyfrif DESC LIMIT 1
SELECT enw_gyrrwr, COUNT(*) AS cyfrif FROM "gyrrwr" GROUP BY enw_gyrrwr ORDER BY cyfrif DESC LIMIT 1
SELECT DISTINCT ras.enw_ras FROM ras JOIN gyrrwr ON ras.id_gyrrwr = gyrrwr.id_gyrrwr GROUP BY ras.enw_ras HAVING COUNT(gyrrwr.id_gyrrwr) >= 2
SELECT DISTINCT "peiriant" FROM "gyrrwr" WHERE "id_gyrrwr" IN ( SELECT "id_gyrrwr" FROM "ras" GROUP BY "id_gyrrwr" HAVING COUNT(*) >= 2 )
SELECT enw_gyrrwr FROM gyrrwr WHERE id_gyrrwr NOT IN (SELECT DISTINCT id_gyrrwr FROM ras)
SELECT enw_gyrrwr FROM "gyrrwr" WHERE "id_gyrrwr" NOT IN (SELECT DISTINCT "id_gyrrwr" FROM "ras")
SELECT DISTINCT g.gwneuthurwr FROM "gyrrwr" g WHERE g.oedran < 20 AND g.gwneuthurwr IN ( SELECT g2.gwneuthurwr FROM "gyrrwr" g2 WHERE g2.oedran > 30 )
SELECT DISTINCT g.gwneuthurwr FROM "gyrrwr" g JOIN "ras" r ON g.id_gyrrwr = r.id_gyrrwr WHERE g.oedran > 20 AND g.oedran < 30
SELECT DISTINCT r.tim_buddugol FROM "ras" r GROUP BY r.tim_buddugol HAVING COUNT(*) > 1
SELECT enw_gyrrwr, COUNT(*) AS dimau FROM "gyrrwr" JOIN "ras" ON "gyrrwr"."id_gyrrwr" = "ras"."id_gyrrwr" GROUP BY "gyrrwr"."id_gyrrwr" HAVING COUNT(*) > 1 ORDER BY dimau DESC
SELECT DISTINCT g.enw_gyrrwr FROM "gyrrwr" g JOIN "ras" r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.safle_blaen IN ('James Hinchcliffe', 'Carl Skerlong')
SELECT DISTINCT g.enw_gyrrwr FROM "gyrrwr" g JOIN "ras" r ON g.id_gyrrwr = r.id_gyrrwr WHERE r.safle_blaen IN ('James Hinchcliffe', 'Carl Skerlong') GROUP BY g.enw_gyrrwr
SELECT DISTINCT enw_gyrrwr FROM "gyrrwr" WHERE "id_gyrrwr" IN ( SELECT "id_gyrrwr" FROM "ras" WHERE "safle_blaen" = 'James Hinchcliffe' )
SELECT DISTINCT g.enw_gyrrwr FROM "gyrrwr" g WHERE g.id_gyrrwr NOT IN ( SELECT r.id_gyrrwr FROM "ras" r WHERE r.safle_blaen = 'James Hinchcliffe' )
SELECT COUNT(*) FROM "ieithoedd"
SELECT COUNT(*) FROM "ieithoedd"
SELECT enw FROM "ieithoedd" ORDER BY enw
SELECT ieithoedd.enw FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith ORDER BY ieithoedd_swyddogol.id_gwlad
SELECT ieithoedd.enw FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith WHERE ieithoedd.enw LIKE '%eg%'
SELECT enw FROM ieithoedd WHERE enw LIKE '%eg%'
SELECT g.enw FROM "gwledydd" g ORDER BY g.sgor_gyffredinol ASC
SELECT enw FROM gwledydd ORDER BY sgor_gyffredinol DESC
SELECT AVG("sgor_cyfiawnder") FROM "gwledydd"
SELECT AVG("sgor_cyfiawnder") FROM "gwledydd"
SELECT g.id, g.sgor_iechyd FROM "gwledydd" g WHERE g.enw != 'Norwy' ORDER BY g.sgor_iechyd LIMIT 1 OFFSET 1
SELECT sgor_iechyd, enw FROM gwledydd WHERE sgor_gyffredinol != 1 ORDER BY sgor_iechyd DESC LIMIT 1 UNION ALL SELECT sgor_iechyd, enw FROM gwledydd WHERE sgor_gyffredinol != 1 ORDER BY sgor_iechyd ASC LIMIT 1
SELECT COUNT(DISTINCT ieithoedd_swyddogol.id_iaith) AS nifer_ieithoedd FROM ieithoedd_swyddogol WHERE ieithoedd_swyddogol.id_gwlad IN ( SELECT gwledydd.id FROM gwledydd GROUP BY gwledydd.id HAVING COUNT(DISTINCT ieithoedd_swyddogol.id_iaith) > 0 ) GROUP BY ieithoedd_swyddogol.id_gwlad HAVING COUNT(DISTINCT ieithoedd_swyddogol.id_iaith) > 0
SELECT COUNT(DISTINCT ieithoedd_swyddogol.id_iaith) AS nifer_ieithoedd FROM ieithoedd_swyddogol
SELECT enw FROM "gwledydd" ORDER BY sgor_addysg DESC
SELECT gwledydd.enw FROM gwledydd ORDER BY gwledydd.sgor_addysg DESC
SELECT enw FROM gwledydd ORDER BY sgor_gwleidyddiaeth DESC LIMIT 1
SELECT gwledydd.enw FROM gwledydd ORDER BY sgor_gwleidyddiaeth DESC LIMIT 1
SELECT g.enw AS gwlad, i.enw AS iaith FROM "gwledydd" g JOIN "ieithoedd_swyddogol" iws ON g.id = iws.id_gwlad JOIN "ieithoedd" i ON iws.id_iaith = i.id
SELECT g.enw AS gwlad, i.enw AS iaith FROM "gwledydd" g JOIN "ieithoedd_swyddogol" iws ON g.id = iws.id_gwlad JOIN "ieithoedd" i ON iws.id_iaith = i.id
SELECT i.ieithoedd.enw, COUNT(ieithoedd_swyddogol.id_gwlad) AS nifer_gwledydd FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith GROUP BY ieithoedd.id ORDER BY nifer_gwledydd DESC
SELECT i.ieithoedd.enw, COUNT(ieithoedd_swyddogol.id_gwlad) AS nifer_gwledydd FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith GROUP BY ieithoedd.id ORDER BY nifer_gwledydd DESC
SELECT i.enw FROM "ieithoedd" i JOIN "ieithoedd_swyddogol" es ON i.id = es.id_iaith GROUP BY i.enw ORDER BY COUNT(es.id_gwlad) DESC LIMIT 1
SELECT i.enw FROM "ieithoedd" i JOIN "ieithoedd_swyddogol" es ON i.id = es.id_iaith WHERE es.id_gwlad IN (SELECT id FROM "gwledydd" ORDER BY sgor_cyfiawnder DESC LIMIT 1) ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT i.ieithoedd.enw FROM "ieithoedd_swyddogol" JOIN "ieithoedd" ON "ieithoedd_swyddogol".id_iaith = "ieithoedd".id GROUP BY "ieithoedd_swyddogol".id_iaith HAVING COUNT(DISTINCT "ieithoedd_swyddogol".id_gwlad) >= 2
SELECT DISTINCT ieithoedd.enw FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith JOIN gwledydd ON ieithoedd_swyddogol.id_gwlad = gwledydd.id GROUP BY ieithoedd.id HAVING COUNT(gwledydd.id) >= 2
SELECT AVG(g.sgor_gyffredinol) FROM "gwledydd" g JOIN "ieithoedd_swyddogol" es ON g.id = es.id_gwlad JOIN "ieithoedd" e ON es.id_iaith = e.id WHERE e.enw = 'Saesneg'
SELECT AVG(g.sgor_gyffredinol) FROM "gwledydd" g JOIN "ieithoedd_swyddogol" es ON g.id = es.id_gwlad JOIN "ieithoedd" i ON es.id_iaith = i.id WHERE i.enw = 'Saesneg'
SELECT i.enw, COUNT(*) AS cyfrif FROM "ieithoedd_swyddogol" JOIN "ieithoedd" ON "ieithoedd_swyddogol".id_iaith = "ieithoedd".id GROUP BY "ieithoedd".id ORDER BY cyfrif DESC LIMIT 3
SELECT ieithoedd.enw FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith GROUP BY ieithoedd.id ORDER BY COUNT(gwledydd.id) DESC LIMIT 3
SELECT i.enw, AVG(g.sgor_gyffredinol) FROM "ieithoedd" i JOIN "ieithoedd_swyddogol" s ON i.id = s.id_iaith JOIN "gwledydd" g ON s.id_gwlad = g.id GROUP BY i.id ORDER BY AVG(g.sgor_gyffredinol) ASC
SELECT ieithoedd.enw FROM ieithoedd_swyddogol JOIN gwledydd ON ieithoedd_swyddogol.id_gwlad = gwledydd.id JOIN ieithoedd ON ieithoedd_swyddogol.id_iaith = ieithoedd.id GROUP BY ieithoedd_swyddogol.id_iaith ORDER BY AVG(gwledydd.sgor_gyffredinol) ASC
SELECT gwledydd.enw FROM gwledydd JOIN ieithoedd_swyddogol ON gwledydd.id = ieithoedd_swyddogol.id_gwlad GROUP BY gwledydd.id ORDER BY COUNT(ieithoedd_swyddogol.id_iaith) DESC LIMIT 1
SELECT gwledydd.enw FROM gwledydd JOIN ieithoedd_swyddogol ON gwledydd.id = ieithoedd_swyddogol.id_gwlad GROUP BY gwledydd.id ORDER BY COUNT(ieithoedd_swyddogol.id_iaith) DESC LIMIT 1
SELECT ieithoedd.enw FROM ieithoedd WHERE ieithoedd.id NOT IN ( SELECT ieithoedd_swyddogol.id_iaith FROM ieithoedd_swyddogol )
SELECT ieithoedd.enw FROM ieithoedd WHERE ieithoedd.id NOT IN ( SELECT ieithoedd_swyddogol.id_iaith FROM ieithoedd_swyddogol )
SELECT gwledydd.enw FROM gwledydd WHERE id NOT IN (SELECT id_gwlad FROM ieithoedd_swyddogol)
SELECT gwledydd.enw FROM gwledydd WHERE id NOT IN (SELECT id_gwlad FROM ieithoedd_swyddogol)
SELECT DISTINCT ieithoedd.enw FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith JOIN gwledydd ON ieithoedd_swyddogol.id_gwlad = gwledydd.id WHERE gwledydd.sgor_gyffredinol > 95 AND gwledydd.sgor_gyffredinol < 90
SELECT DISTINCT ieithoedd.enw FROM ieithoedd JOIN ieithoedd_swyddogol ON ieithoedd.id = ieithoedd_swyddogol.id_iaith JOIN gwledydd ON ieithoedd_swyddogol.id_gwlad = gwledydd.id WHERE gwledydd.sgor_gyffredinol > 95 OR gwledydd.sgor_gyffredinol < 90
SELECT DISTINCT gwlad, tref_dinas FROM cyfeiriadau
SELECT gwlad, tref_dinas FROM cyfeiriadau
SELECT DISTINCT sir_talaith_rhanbarth FROM cyfeiriadau
SELECT DISTINCT sir_talaith_rhanbarth FROM cyfeiriadau WHERE id_cyfeiriad IN (SELECT id_cyfeiriad_eiddo FROM eiddo)
SELECT disgrifiad_nodwedd FROM nodweddion WHERE enw_nodwedd = 'pen to'
SELECT disgrifiad_nodwedd FROM nodweddion WHERE enw_nodwedd = 'pen to'
SELECT n.enw_nodwedd, n.disgrifiad_nodwedd FROM nodweddion n JOIN nodweddion_eiddo ne ON n.id_nodwedd = ne.id_nodwedd GROUP BY n.id_nodwedd ORDER BY COUNT(*) DESC LIMIT 1
SELECT n.enw_nodwedd, n.disgrifiad_nodwedd FROM nodweddion n JOIN nodweddion_eiddo ne ON n.id_nodwedd = ne.id_nodwedd GROUP BY n.id_nodwedd ORDER BY COUNT(*) DESC LIMIT 1
SELECT MIN(ystafelloedd.rhif_ystafell) FROM ystafelloedd WHERE ystafelloedd.rhif_ystafell IS NOT NULL
SELECT MIN(ystafelloedd.rhif_ystafell) FROM ystafelloedd
SELECT COUNT(*) AS nifer_eiddo FROM eiddo WHERE mannau_parcio = '1' OR garej_ie_na = '1'
SELECT COUNT(*) AS nifer_eiddo FROM eiddo WHERE mannau_parcio = '1' OR garej_ie_na = '1'
SELECT DISTINCT d.disgrifiad_categori_oedran FROM defnyddwyr d JOIN "categoriau_oedran_cyf" c ON d.cod_categori_oedran = c.cod_categori_oedran WHERE d.enw_mewngofnodi LIKE '%Mam%' OR d.enw_canol LIKE '%Mam%' OR d.enw_cyntaf LIKE '%Mam%' OR d.cyfenw LIKE '%Mam%'
SELECT c.disgrifiad_categori_oedran FROM "defnyddwyr" d JOIN "categoriau_oedran_cyf" c ON d.cod_categori_oedran = c.cod_categori_oedran WHERE d.enw_mewngofnodi LIKE '%Mam%'
SELECT d.enw_cyntaf FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog GROUP BY d.id_defnyddiwr ORDER BY COUNT(e.id_eiddo) DESC LIMIT 1
SELECT d.enw_cyntaf FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog GROUP BY d.id_defnyddiwr ORDER BY COUNT(e.id_eiddo) DESC LIMIT 1
SELECT AVG(ystafelloedd.maint_ystafell) FROM ystafelloedd JOIN eiddo ON ystafelloedd.id_eiddo = eiddo.id_eiddo WHERE eiddo.garej_ie_na = 'Gerddi'
SELECT AVG(ystafelloedd.rhif_ystafell) FROM ystafelloedd JOIN eiddo ON ystafelloedd.id_eiddo = eiddo.id_eiddo JOIN nodweddion_eiddo ON ystafelloedd.id_eiddo = nodweddion_eiddo.id_eiddo JOIN nodweddion ON nodweddion_eiddo.id_nodwedd = nodweddion.id_nodwedd WHERE nodweddion.enw_nodwedd = 'gardd'
SELECT DISTINCT tref_dinas FROM eiddo e JOIN nodweddion_eiddo ne ON e.id_eiddo = ne.id_eiddo JOIN nodweddion n ON ne.id_nodwedd = n.id_nodwedd WHERE n.enw_nodwedd = 'pwll nofio' JOIN cyfeiriadau c ON e.id_cyfeiriad_eiddo = c.id_cyfeiriad
SELECT DISTINCT tref_dinas FROM cyfeiriadau c JOIN eiddo e ON c.id_cyfeiriad = e.id_cyfeiriad_eiddo WHERE e.cod_math_eiddo = 'llanfa' ORDER BY tref_dinas
SELECT id_eiddo, pris_isaf FROM eiddo ORDER BY pris_isaf ASC LIMIT 1
SELECT e.id_eiddo, e.pris_gofynnol_gwerthwr FROM eiddo e WHERE e.pris_gofynnol_gwerthwr = (SELECT MIN(pris_gofynnol_gwerthwr) FROM eiddo) ORDER BY e.pris_gofynnol_gwerthwr ASC LIMIT 1
SELECT AVG(nifer_ystafelloedd) FROM eiddo
SELECT AVG(nifer_ystafelloedd) FROM eiddo
SELECT COUNT(DISTINCT maint_ystafell) AS nifer_maintiau FROM ystafelloedd
SELECT COUNT(DISTINCT maint_ystafell) AS nifer_maintiau_ystafell FROM ystafelloedd
SELECT d.id_defnyddiwr AS id_defnyddiwr, GROUP_CONCAT(c.llinyn_chwilio, ', ') AS chwilio FROM chwiliadau_defnyddiwr c JOIN defnyddwyr d ON c.id_defnyddiwr = d.id_defnyddiwr GROUP BY d.id_defnyddiwr HAVING COUNT(*) >= 2 ORDER BY COUNT(*) DESC
SELECT d.id_defnyddiwr, dc.dilyniant_chwilio FROM "chwiliadau_defnyddiwr" dc JOIN "defnyddwyr" d ON dc.id_defnyddiwr = d.id_defnyddiwr GROUP BY d.id_defnyddiwr HAVING COUNT(dc.dilyniant_chwilio) >= 2 ORDER BY d.id_defnyddiwr
SELECT MAX(c.dyddiad_ac_amser_chwilio) AS amser_chwilio FROM "chwiliadau_defnyddiwr" c
SELECT MAX(dyddiad_ac_amser_chwilio) FROM chwiliadau_defnyddiwr
SELECT d.amser, d.cynnwys FROM "chwiliadau_defnyddiwr" d ORDER BY d.cynnwys
SELECT llinyn_chwilio, stamp_dyddiad FROM chwiliadau_defnyddiwr ORDER BY dilyniant_chwilio DESC
SELECT DISTINCT e.cod_post_zip FROM eiddo e JOIN hanes_eiddo_defnyddiwr hed ON e.id_eiddo = hed.id_eiddo JOIN defnyddwyr d ON hed.id_defnyddiwr = d.id_defnyddiwr GROUP BY e.id_eiddo HAVING COUNT(*) = 2
SELECT c.cod_post_zip FROM eiddo e JOIN cyfeiriadau c ON e.id_cyfeiriad_eiddo = c.id_cyfeiriad WHERE e.id_defnyddiwr_perchennog IS NULL OR NOT EXISTS ( SELECT 1 FROM eiddo e2 WHERE e2.id_defnyddiwr_perchennog = e.id_defnyddiwr_perchennog GROUP BY e2.id_defnyddiwr_perchennog HAVING COUNT(*) >= 2 )
SELECT d.cod_categori_oedran, d.id_defnyddiwr FROM defnyddwyr d JOIN chwiliadau_defnyddiwr c ON d.id_defnyddiwr = c.id_defnyddiwr WHERE d.id_defnyddiwr IN ( SELECT id_defnyddiwr FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING COUNT(*) = 1 )
SELECT d.id_defnyddiwr, d.cod_categori_oedran FROM defnyddwyr d JOIN chwiliadau_defnyddiwr c ON d.id_defnyddiwr = c.id_defnyddiwr GROUP BY d.id_defnyddiwr HAVING COUNT(*) = 1
SELECT c.disgrifiad_categori_oedran FROM defnyddwyr d JOIN chwiliadau_defnyddiwr cch ON d.id_defnyddiwr = cch.id_defnyddiwr JOIN "categoriau_oedran_cyf" c ON d.cod_categori_oedran = c.cod_categori_oedran WHERE cch.dilyniant_chwilio = 1
SELECT d.disgrifiad_categori_oedran FROM defnyddwyr d JOIN chwiliadau_defnyddiwr c ON d.id_defnyddiwr = c.id_defnyddiwr JOIN "categoriau_oedran_cyf" cat ON d.cod_categori_oedran = cat.cod_categori_oedran ORDER BY c.dyddiad_ac_amser_chwilio ASC LIMIT 1
SELECT DISTINCT d.enw_mewngofnodi FROM defnyddwyr d JOIN "categoriau_defnyddiwr_cyf" c ON d.cod_categori_defnyddiwr = c.cod_categori_defnyddiwr WHERE c.disgrifiad_categori_defnyddiwr = 'Dinesydd Hŷn' ORDER BY d.enw_cyntaf
SELECT DISTINCT enw_mewngofnodi FROM defnyddwyr WHERE yn_brynwr = 1 ORDER BY enw_cyntaf
SELECT COUNT(*) AS nifer_chwiliadau FROM chwiliadau_defnyddiwr JOIN defnyddwyr ON chwiliadau_defnyddiwr.id_defnyddiwr = defnyddwyr.id_defnyddiwr WHERE defnyddwyr.yn_brynwr = 1
SELECT COUNT(*) AS nifer_chwiliadau FROM chwiliadau_defnyddiwr JOIN defnyddwyr ON chwiliadau_defnyddiwr.id_defnyddiwr = defnyddwyr.id_defnyddiwr WHERE defnyddwyr.yn_brynwr = 1
SELECT dyddiad_cofrestru FROM defnyddwyr WHERE enw_mewngofnodi = 'ratione'
SELECT dyddiad_cofrestru FROM defnyddwyr WHERE yn_brynwr = 'racione'
SELECT enw_cyntaf, enw_canol, cyfenw, enw_mewngofnodi FROM defnyddwyr WHERE yn_werthwr = 1
SELECT enw_cyntaf, enw_canol, cyfenw, enw_mewngofnodi FROM defnyddwyr WHERE yn_werthwr = 1
SELECT t.tref_dinas, t.llinell_2_rhif_stryd, t.llinell_1_rhif_adeilad FROM cyfeiriadau t JOIN defnyddwyr d ON t.id_cyfeiriad_defnyddiwr = d.id_cyfeiriad WHERE d.yn_brynwr = 1
SELECT t.tref_dinas AS tref, t.llinell_1_rhif_adeilad AS adeiladau, t.llinell_2_rhif_stryd AS strydoedd FROM cyfeiriadau t WHERE t.tref_dinas IS NOT NULL
SELECT COUNT(*) AS nifer_eiddo FROM eiddo JOIN nodweddion_eiddo ON eiddo.id_eiddo = nodweddion_eiddo.id_eiddo GROUP BY eiddo.id_eiddo HAVING COUNT(*) >= 2
SELECT COUNT(*) AS nifer_eiddo FROM eiddo JOIN nodweddion_eiddo ON eiddo.id_eiddo = nodweddion_eiddo.id_eiddo GROUP BY eiddo.id_eiddo HAVING COUNT(*) >= 2
SELECT COUNT(*) AS nifer_luniau FROM lluniau_eiddo GROUP BY id_eiddo
SELECT id_eiddo, COUNT(*) AS nifer_lluniau FROM lluniau_eiddo GROUP BY id_eiddo
SELECT d.id_defnyddiwr, COUNT(le.id_eiddo) AS nifer_lluniau FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog JOIN lluniau_eiddo le ON e.id_eiddo = le.id_eiddo GROUP BY d.id_defnyddiwr
SELECT d.id_defnyddiwr AS id_defnyddiwr, COUNT(le.id_eiddo) AS nifer_lluniau FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog JOIN lluniau_eiddo le ON e.id_eiddo = le.id_eiddo GROUP BY d.id_defnyddiwr
SELECT SUM(pris_uchaf) FROM eiddo WHERE cod_math_eiddo IN (SELECT cod_math_eiddo FROM mathau_eiddo_cyf WHERE disgrifiad_math_eiddo LIKE '%famau sengl%' OR disgrifiad_math_eiddo LIKE '%fyfyrwyr%')
SELECT SUM(pris_uchaf) FROM eiddo WHERE cod_math_eiddo IN (SELECT cod_math_eiddo FROM mathau_eiddo_cyf WHERE disgrifiad_math_eiddo LIKE '%sengl%' OR disgrifiad_math_eiddo LIKE '%fyfyrwyr%')
SELECT h.dyddiad_ac_amser_chwilio AS stamp_dyddiad, e.enw_eiddo AS enw_eiddo FROM "chwiliadau_defnyddiwr" h JOIN "defnyddwyr" d ON h.id_defnyddiwr = d.id_defnyddiwr JOIN "eiddo" e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog ORDER BY h.dyddiad_ac_amser_chwilio
SELECT h.dyddiad_ac_amser_chwilio AS stamp_dyddiad, e.enw_eiddo FROM "hanes_eiddo_defnyddiwr" h JOIN "eiddo" e ON h.id_eiddo = e.id_eiddo ORDER BY h.stamp_dyddiad
SELECT m.disgrifiad_math_eiddo, m.cod_math_eiddo FROM "eiddo" e JOIN "mathau_eiddo_cyf" m ON e.cod_math_eiddo = m.cod_math_eiddo GROUP BY e.cod_math_eiddo ORDER BY COUNT(*) DESC LIMIT 1
SELECT m.disgrifiad_math_eiddo, m.cod_math_eiddo FROM "eiddo" e JOIN "mathau_eiddo_cyf" m ON e.cod_math_eiddo = m.cod_math_eiddo GROUP BY m.cod_math_eiddo ORDER BY COUNT(*) DESC LIMIT 1
SELECT "disgrifiad_categori_oedran" FROM "categoriau_oedran_cyf" WHERE "cod_categori_oedran" = 'Dros 60'
SELECT "disgrifiad_categori_oedran" FROM "categoriau_oedran_cyf" WHERE "cod_categori_oedran" = 'Dros 60'
SELECT ystafell.maint_ystafell, COUNT(*) AS nifer FROM ystafelloedd GROUP BY ystafell.maint_ystafell
SELECT COUNT(*) AS nifer_ystafelloedd, maint_ystafell FROM ystafelloedd GROUP BY maint_ystafell
SELECT gwlad FROM cyfeiriadau WHERE id_cyfeiriad_defnyddiwr IN (SELECT id_defnyddiwr FROM defnyddwyr WHERE enw_cyntaf = 'Robbie')
SELECT gwlad FROM cyfeiriadau WHERE id_cyfeiriad_defnyddiwr IN (SELECT id_defnyddiwr FROM defnyddwyr WHERE enw_cyntaf = 'Robbie')
SELECT d.enw_cyntaf, d.enw_canol, d.cyfenw FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog WHERE e.id_eiddo IN ( SELECT id_eiddo FROM ystafelloedd WHERE id_eiddo = ( SELECT id_eiddo FROM eiddo WHERE id_defnyddiwr_perchennog = d.id_defnyddiwr ) ) ORDER BY d.enw_cyntaf, d.enw_canol, d.cyfenw
SELECT DISTINCT d.enw_cyntaf, d.enw_canol, d.cyfenw FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog WHERE e.id_eiddo IN ( SELECT id_eiddo FROM ystafelloedd WHERE id_eiddo = e.id_eiddo )
SELECT DISTINCT d.cyfeiriad FROM defnyddwyr d JOIN hanes_eiddo_defnyddiwr h ON d.id_defnyddiwr = h.id_defnyddiwr JOIN eiddo e ON h.id_eiddo = e.id_eiddo WHERE d.id_defnyddiwr NOT IN ( SELECT id_defnyddiwr FROM hanes_eiddo_defnyddiwr JOIN eiddo e ON hanes_eiddo_defnyddiwr.id_eiddo = e.id_eiddo GROUP BY id_defnyddiwr HAVING COUNT(*) = 1 )
SELECT DISTINCT c.llinyn_chwilio FROM "chwiliadau_defnyddiwr" c JOIN "defnyddwyr" d ON c.id_defnyddiwr = d.id_defnyddiwr WHERE d.id_defnyddiwr NOT IN (SELECT id_defnyddiwr FROM "hanes_eiddo_defnyddiwr") ORDER BY c.llinyn_chwilio
SELECT d.cyfenw, d.id_defnyddiwr FROM defnyddwyr d JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog JOIN chwiliadau_defnyddiwr c ON d.id_defnyddiwr = c.id_defnyddiwr GROUP BY d.id_defnyddiwr HAVING COUNT(*) >= 2 HAVING COUNT(e.id_eiddo) >= 2 ORDER BY COUNT(c.dilyniant_chwilio) DESC LIMIT 1
SELECT d.cyfenw, d.id_defnyddiwr FROM defnyddwyr d JOIN chwiliadau_defnyddiwr c ON d.id_defnyddiwr = c.id_defnyddiwr JOIN eiddo e ON d.id_defnyddiwr = e.id_defnyddiwr_perchennog WHERE d.id_defnyddiwr IN ( SELECT id_defnyddiwr FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING COUNT(*) <= 2 ) GROUP BY d.id_defnyddiwr, d.cyfenw HAVING COUNT(e.id_eiddo) >= 2 ORDER BY d.id_defnyddiwr
SELECT COUNT(*) FROM beic WHERE pwysau > 780
SELECT "enw_cynnyrch", "pwysau" FROM "beic" ORDER BY "pris" ASC
SELECT rhagras, enw, cenedl FROM beiciwr
SELECT MIN(pwysau) AS pwysau_leiaf, MAX(pwysau) AS pwysau_mwyaf FROM "beic"
SELECT AVG(pris) FROM beic WHERE deunydd = 'Carbon CC'
SELECT enw, canlyniad FROM beiciwr WHERE cenedl != 'Rwsia'
SELECT DISTINCT b.id, b.enw_cynnyrch FROM "beic" b JOIN "beicwyr_yn_berchen_ar_feiciau" bbf ON b.id = bbf.id_beic WHERE bbf.blwyddyn_brynu > 2015
SELECT b.id, b.enw_cynnyrch FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bbf ON b.id = bbf.id_beic GROUP BY b.id HAVING COUNT(*) >= 4
SELECT b.id, b.enw FROM "beiciwr" b JOIN "beicwyr_yn_berchen_ar_feiciau" bbf ON b.id = bbf.id_beiciwr GROUP BY b.id ORDER BY COUNT(bbf.id_beic) DESC LIMIT 1
SELECT DISTINCT b.enw_cynnyrch FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bfe ON b.id = bfe.id_beic JOIN beiciwr bc ON bfe.id_beiciwr = bc.id WHERE bc.cenedl IN ('Rwsia', 'Prydain Fawr')
SELECT COUNT(DISTINCT beiciwr.rhagras) FROM beiciwr
SELECT COUNT(DISTINCT b.id_beiciwr) AS nifer FROM "beicwyr_yn_berchen_ar_feiciau" b WHERE b.blwyddyn_brynu < 2015
SELECT DISTINCT b.enw_cynnyrch FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bba ON b.id = bba.id_beic JOIN beiciwr bc ON bba.id_beiciwr = bc.id WHERE bc.canlyniad > 4.21558
SELECT b.enw, b.pris FROM beic b JOIN beicwyr_yn_berchen_ar_feiciau bbf ON b.id = bbf.id_beic JOIN beiciwr bc ON bbf.id_beiciwr = bc.id WHERE bc.enw IN ('Bradley Wiggins', 'Antonio Tauler')
SELECT b.enw, b.cenedl, b.canlyniad FROM beiciwr b WHERE b.id NOT IN (SELECT DISTINCT id_beiciwr FROM beicwyr_yn_berchen_ar_feiciau)
SELECT enw_cynnyrch FROM beic WHERE deunydd LIKE '%ffibr%'
SELECT COUNT(*) AS faint, beiciwr.enw FROM beiciwr JOIN beicwyr_yn_berchen_ar_feiciau ON beiciwr.id = beicwyr_yn_berchen_ar_feiciau.id_beiciwr GROUP BY beiciwr.id ORDER BY beiciwr.id
SELECT cyfenw, blas FROM cwsmeriaid WHERE cyfenw = 'Cacen' ORDER BY blas ASC LIMIT 1
SELECT "id", "blas" FROM "nwyddau" WHERE "blas" = 'Cacen' ORDER BY "pris" ASC LIMIT 1
SELECT n.blas, n.pris FROM "nwyddau" n JOIN "eitemau" e ON n.id = e.eitem WHERE n.bwyd = 'Cwci' ORDER BY n.pris ASC LIMIT 1
SELECT n.id, n.blas FROM nwyddau n JOIN eitemau e ON n.id = e.eitem JOIN derbynebau d ON e.derbynneb = d.rhif_derbynneb JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE n.blas = 'Cwci' ORDER BY n.pris ASC LIMIT 1
SELECT "id" FROM "nwyddau" WHERE "blas" = 'Afal'
SELECT "id" FROM "nwyddau" WHERE "blas" = 'Afal'
SELECT "id" FROM "nwyddau" WHERE "pris" < 3
SELECT id FROM nwyddau WHERE pris < 3
SELECT DISTINCT "cwsmeriaid"."id" FROM "cwsmeriaid" JOIN "derbynebau" ON "cwsmeriaid"."id" = "derbynebau"."id_cwsmer" JOIN "eitemau" ON "derbynebau"."rhif_derbynneb" = "eitemau"."derbynneb" WHERE "eitemau"."eitem" = 'Lemwn' AND "nwyddau"."blas" = 'Cacen'
SELECT DISTINCT "cwsmeriaid"."id" FROM "cwsmeriaid" JOIN "derbynebau" ON "cwsmeriaid"."id" = "derbynebau"."id_cwsmer" JOIN "eitemau" ON "derbynebau"."rhif_derbynneb" = "eitemau"."derbynneb" WHERE "eitemau"."eitem" = 'Cacen' AND "nwyddau"."blas" = 'Lemwn'
SELECT COUNT(DISTINCT d.id_cwsmer) AS nifer_cwsmeriaid, n.bwyd FROM "derbynebau" d JOIN "cwsmeriaid" c ON d.id_cwsmer = c.id JOIN "eitemau" e ON d.derbynneb = e.derbynneb JOIN "nwyddau" n ON e.eitem = n.id GROUP BY n.bwyd
SELECT COUNT(DISTINCT cwsmeriaid.id) AS faint FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer JOIN eitemau ON derbynebau.rhif_derbynneb = eitemau.derbynneb JOIN nwyddau ON eitemau.eitem = nwyddau.id GROUP BY cwsmeriaid.id HAVING COUNT(DISTINCT nwyddau.id) = (SELECT COUNT(DISTINCT id) FROM nwyddau)
SELECT "id" FROM "cwsmeriaid" WHERE "id_cwsmer" IN (SELECT "id_cwsmer" FROM "derbynebau" GROUP BY "id_cwsmer" HAVING COUNT(*) >= 15)
SELECT "id" FROM "cwsmeriaid" WHERE "id" IN (SELECT "id_cwsmer" FROM "derbynebau" GROUP BY "id_cwsmer" HAVING COUNT(*) >= 15)
SELECT cyfenw FROM cwsmeriaid WHERE id IN (SELECT id_cwsmer FROM derbynebau GROUP BY id_cwsmer HAVING COUNT(*) > 10)
SELECT cyfenw FROM cwsmeriaid WHERE id IN (SELECT id_cwsmer FROM derbynebau WHERE rhif_derbynneb > 10)
SELECT COUNT(DISTINCT eitemau.eitem) AS faint_o_fathau FROM eitemau JOIN cwsmeriaid ON eitemau.derbynneb = cwsmeriaid.id WHERE cwsmeriaid.enw_cyntaf = 'Cacen'
SELECT COUNT(DISTINCT eitem) AS nifer_mathau FROM eitemau WHERE eitem = 'Cacen'
SELECT "blas" FROM "nwyddau" WHERE "bwyd" = 'Croissant'
SELECT blas FROM nwyddau WHERE bwyd = 'croissant'
SELECT DISTINCT e.eitem FROM "eitemau" e JOIN "derbynebau" d ON e.derbynneb = d.rhif_derbynneb JOIN "cwsmeriaid" c ON d.id_cwsmer = c.id WHERE c.id = 15
SELECT DISTINCT eitemau.eitem FROM eitemau JOIN "derbynebau" ON eitemau.derbynneb = "derbynebau".rhif_derbynneb JOIN "cwsmeriaid" ON "derbynebau".id_cwsmer = "cwsmeriaid".id WHERE "cwsmeriaid".id = 15
SELECT nwyddau.bwyd, AVG(nwyddau.pris) AS pris_cyfartalog, MAX(nwyddau.pris) AS pris_uchaf, MIN(nwyddau.pris) AS pris_isaf FROM nwyddau GROUP BY nwyddau.bwyd ORDER BY pris_cyfartalog DESC
SELECT bwyd, AVG(pris) AS cyfartalog, MIN(pris) AS isaf, MAX(pris) AS uchaf FROM nwyddau GROUP BY bwyd
SELECT DISTINCT e.derbynneb FROM "eitemau" e JOIN "nwyddau" n ON e.eitem = n.id WHERE n.bwyd = 'Cacen' OR n.bwyd = 'Cwci'
SELECT e.derbynneb FROM "eitemau" e JOIN "nwyddau" n ON e.eitem = n.id WHERE n.bwyd = 'cacennau' AND n.blas = 'cwcis'
SELECT "derbynneb" FROM "derbynebau" WHERE "id_cwsmer" = (SELECT "id" FROM "cwsmeriaid" WHERE "cyfenw" = 'LOGAN Croissant')
SELECT d.derbynneb FROM "derbynebau" d JOIN "cwsmeriaid" c ON d.id_cwsmer = c.id JOIN "eitemau" e ON d.derbynneb = e.derbynneb WHERE c.cyfenw = 'Logan' AND e.eitem = 'croissant'
SELECT d.derbynneb, d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id ORDER BY n.pris DESC LIMIT 1
SELECT d.derbynneb, d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.pris = (SELECT MAX(pris) FROM nwyddau n2 WHERE e.eitem = n2.id) ORDER BY n.pris DESC LIMIT 1
SELECT e.eitem FROM eitemau e JOIN derbynneb d ON e.derbynneb = d.derbynneb JOIN cwsmeriaid c ON d.id_cwsmer = c.id ORDER BY COUNT(*) ASC LIMIT 1
SELECT e.eitem FROM "eitemau" e JOIN "derbynebau" d ON e.derbynneb = d.rhif_derbynneb GROUP BY e.eitem ORDER BY COUNT(*) ASC LIMIT 1
SELECT COUNT(DISTINCT nwyddau.id) AS faint, nwyddau.bwyd FROM nwyddau GROUP BY nwyddau.bwyd
SELECT "bwyd", COUNT(*) AS nifer FROM "nwyddau" GROUP BY "bwyd"
SELECT "bwyd", AVG("pris") AS "pris_cyfartalog" FROM "nwyddau" GROUP BY "bwyd"
SELECT "bwyd", AVG("pris") AS "pris_cyfartalog" FROM "nwyddau" GROUP BY "bwyd"
SELECT "id" FROM "nwyddau" WHERE "blas" = 'Bricyllen' AND "pris" < 5
SELECT id FROM nwyddau WHERE blas = 'Bricyllen' AND pris < 5
SELECT blas FROM nwyddau WHERE pris > 10
SELECT n.blas FROM "nwyddau" n JOIN "eitemau" e ON n.id = e.eitem WHERE n.pris > 10
SELECT "nwyddau"."id", "nwyddau"."pris" FROM "nwyddau" WHERE "nwyddau"."pris" < (SELECT AVG("pris") FROM "nwyddau")
SELECT n.id, n.pris FROM "nwyddau" n JOIN "eitemau" e ON n.id = e.eitem WHERE n.pris < (SELECT AVG(pris) FROM "nwyddau") ORDER BY n.id
SELECT DISTINCT "nwyddau"."id" FROM "nwyddau" WHERE "nwyddau"."pris" < ( SELECT "nwyddau"."pris" FROM "nwyddau" WHERE "nwyddau"."bwyd" = 'Tarten' )
SELECT DISTINCT nwyddau.id FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem WHERE nwyddau.pris < (SELECT MAX(pris) FROM nwyddau)
SELECT DISTINCT eitemau.derbynneb FROM eitemau JOIN nwyddau ON eitemau.eitem = nwyddau.id WHERE nwyddau.pris > 13
SELECT DISTINCT e.derbynneb FROM "eitemau" e JOIN "nwyddau" n ON e.eitem = n.id JOIN "derbynebau" d ON e.derbynneb = d.rhif_derbynneb JOIN "cwsmeriaid" c ON d.id_cwsmer = c.id WHERE n.pris > 13
SELECT d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 15
SELECT d.dyddiad FROM derbynebau d JOIN eitemau e ON d.rhif_derbynneb = e.derbynneb JOIN nwyddau n ON e.eitem = n.id WHERE n.pris > 15
SELECT id FROM nwyddau WHERE blas LIKE '%APP%' OR bwyd LIKE '%APP%'
SELECT id FROM nwyddau WHERE blas LIKE '%APP%' OR bwyd LIKE '%APP%'
SELECT "nwyddau"."bwyd", "nwyddau"."pris" FROM "nwyddau" WHERE "nwyddau"."id" = '70'
SELECT "id", "pris" FROM "nwyddau" WHERE "id" = '70'
SELECT cyfenw FROM "cwsmeriaid" ORDER BY cyfenw
SELECT cyfenw FROM "cwsmeriaid" WHERE "id_cwsmer" = (SELECT "id_cwsmer" FROM "derbynebau" WHERE "dyddiad" = 'yr wyddor')
SELECT id FROM nwyddau ORDER BY id
SELECT DISTINCT "nwyddau"."id" FROM "nwyddau"
SELECT * FROM derbynebau WHERE id_cwsmer IN (SELECT id FROM "cwsmeriaid" WHERE "cyfenw" = 'Pastai') OR id_cwsmer = 12
SELECT DISTINCT e.derbynneb FROM "eitemau" e JOIN "nwyddau" n ON e.eitem = n.id WHERE (n.blas = 'Afal' AND n.bwyd = 'Pastai') OR e.derbynneb = 12
SELECT d.dyddiad, d.id_cwsmer FROM derbynebau d ORDER BY d.dyddiad DESC LIMIT 1
SELECT "derbynneb", "dyddiad" FROM "derbynebau" ORDER BY "dyddiad" DESC LIMIT 1
SELECT * FROM derbynebau WHERE dyddiad = (SELECT MIN(dyddiad) FROM derbynebau) OR EXISTS ( SELECT 1 FROM nwyddau n JOIN eitemau e ON n.id = e.eitem WHERE n.pris > 10 AND e.derbynneb = derbynebau.rhif_derbynneb )
SELECT DISTINCT e.derbynneb, MIN(d.dyddiad) FROM "eitemau" e JOIN "nwyddau" n ON e.eitem = n.id JOIN "derbynebau" d ON e.derbynneb = d.rhif_derbynneb WHERE n.pris > 10 GROUP BY e.derbynneb
SELECT "id" FROM "nwyddau" WHERE "pris" >= 3 AND "pris" <= 7
SELECT "id" FROM "cwsmeriaid" WHERE "id" IN (SELECT "id_cwsmer" FROM "derbynebau" WHERE "derbynneb" IN (SELECT "derbynneb" FROM "eitemau" WHERE "eitem" IN (SELECT "id" FROM "nwyddau" WHERE "pris" BETWEEN 3 AND 7)))
SELECT "cwsmeriaid"."enw_cyntaf", "cwsmeriaid"."cyfenw" FROM "cwsmeriaid" JOIN "derbynebau" ON "cwsmeriaid"."id" = "derbynebau"."id_cwsmer" ORDER BY "derbynebau"."dyddiad" LIMIT 1
SELECT cyfenw FROM cwsmeriaid WHERE id IN (SELECT id_cwsmer FROM derbynebau ORDER BY dyddiad LIMIT 1)
SELECT AVG(n.pris) FROM "nwyddau" n WHERE n.blas IN ('Mwyaren Ddu', 'Llusen')
SELECT AVG(n.pris) FROM "nwyddau" n WHERE n.blas IN ('Mwyaren Ddu', 'Llusen')
SELECT MAX(pris) AS pris_max FROM nwyddau WHERE blas = 'Caws'
SELECT "nwyddau"."id" FROM "nwyddau" WHERE "blas" = 'Caws' ORDER BY "pris" ASC LIMIT 1
SELECT "blas", MAX("pris") AS "prisiau_uchaf", MIN("pris") AS "prisiau_isaf", AVG("pris") AS "cyfartalog" FROM "nwyddau" GROUP BY "blas" ORDER BY "blas"
SELECT "blas", MAX("pris") AS "prisiau_mwyaf", MIN("pris") AS "prisiau_leiaf", AVG("pris") AS "cyfartalog" FROM "nwyddau" GROUP BY "blas" ORDER BY "blas"
SELECT bwyd, MIN(pris) AS prisiau_isaf, MAX(pris) AS prisiau_uchaf FROM nwyddau GROUP BY bwyd ORDER BY bwyd
SELECT "bwyd", MIN("pris") AS prisiau_leiaf, MAX("pris") AS prisiau_mwyaf FROM "nwyddau" WHERE "bwyd" = 'bwyd' GROUP BY "bwyd" ORDER BY "bwyd"
SELECT dyddiad, COUNT(*) AS nifer FROM derbynebau GROUP BY dyddiad ORDER BY nifer DESC LIMIT 3
SELECT dyddiad FROM derbynebau GROUP BY dyddiad ORDER BY COUNT(*) DESC LIMIT 3
SELECT cwsmeriaid.enw_cyntaf, COUNT(derbynneb) AS nifer FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer GROUP BY cwsmeriaid.id ORDER BY nifer DESC LIMIT 1
SELECT cwsmeriaid.id, COUNT(derbynebau.rhif_derbynneb) AS nifer_pryniannau FROM cwsmeriaid JOIN derbynebau ON cwsmeriaid.id = derbynebau.id_cwsmer GROUP BY cwsmeriaid.id ORDER BY nifer_pryniannau DESC LIMIT 1
SELECT COUNT(DISTINCT id_cwsmer) AS nifer_cwsmeriaid, dyddiad FROM derbynebau GROUP BY dyddiad
SELECT COUNT(DISTINCT "id_cwsmer") FROM "derbynebau"
SELECT c.cyfenw, c.enw_cyntaf FROM "cwsmeriaid" AS c JOIN "derbynebau" AS d ON c.id = d.id_cwsmer JOIN "eitemau" AS e ON d.rhif_derbynneb = e.derbynneb JOIN "nwyddau" AS n ON e.eitem = n.id WHERE n.blas = 'Afal'
SELECT cyfenw FROM cwsmeriaid WHERE id IN (SELECT id_cwsmer FROM derbynebau WHERE dyddiad = 'Afal')
SELECT "id" FROM "cwsmeriaid" WHERE "id" IN (SELECT "id_cwsmer" FROM "derbynebau" WHERE "id_cwsmer" IN (SELECT "id" FROM "nwyddau" WHERE "pris" < (SELECT "pris" FROM "nwyddau" WHERE "bwyd" = 'Croissant')))
SELECT "id" FROM "cwsmeriaid" WHERE "id" IN (SELECT "id_cwsmer" FROM "derbynebau" WHERE "derbynneb" IN (SELECT "derbynneb" FROM "eitemau" WHERE "eitem" = 'croissant')) AND "id" NOT IN (SELECT "id_cwsmer" FROM "derbynebau" WHERE "derbynneb" IN (SELECT "derbynneb" FROM "eitemau" WHERE "eitem" = 'croissant'))
SELECT n.id FROM nwyddau n JOIN eitemau e ON n.id = e.eitem JOIN "cwsmeriaid" c ON e.derbynneb = c.id JOIN "derbynebau" d ON e.derbynneb = d.rhif_derbynneb WHERE n.pris >= (SELECT AVG(nwyddau.pris) FROM nwyddau) ORDER BY n.pris ASC LIMIT 1
SELECT n.id FROM nwyddau n JOIN eitemau e ON n.id = e.eitem JOIN "cwsmeriaid" c ON e.derbynneb = c.id JOIN "derbynebau" d ON c.id = d.id_cwsmer GROUP BY n.id HAVING COUNT(*) >= ( SELECT COUNT(*) FROM "cwsmeriaid" ) ORDER BY COUNT(*) DESC LIMIT 1
SELECT nwyddau.id FROM nwyddau WHERE nwyddau.pris > (SELECT AVG(pris) FROM nwyddau) * 2
SELECT nwyddau.id FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem JOIN derbynebau ON eitemau.derbynneb = derbynebau.rhif_derbynneb JOIN cwsmeriaid ON derbynebau.id_cwsmer = cwsmeriaid.id WHERE nwyddau.pris > (SELECT AVG(nwyddau2.pris) FROM nwyddau nwyddau2) * 2
SELECT n.id, n.blas, n.bwyd FROM nwyddau n ORDER BY n.pris
SELECT n.id, n.blas, n.bwyd FROM "nwyddau" n ORDER BY n.pris
SELECT n.id, n.blas FROM nwyddau n JOIN eitemau e ON n.id = e.eitem WHERE n.bwyd = 'cacennau' ORDER BY n.blas
SELECT n.id, n.blas FROM nwyddau n JOIN eitemau e ON n.id = e.eitem WHERE n.blas IS NOT NULL ORDER BY n.blas
SELECT DISTINCT e.eitem FROM "eitemau" e JOIN "nwyddau" n ON e.eitem = n.id WHERE n.blas = 'Siocled' AND e.trefnol <= 10
SELECT e.eitem FROM "eitemau" e JOIN "derbynebau" d ON e.derbynneb = d.rhif_derbynneb WHERE "nwyddau"."blas" = 'Siocled' GROUP BY e.eitem ORDER BY COUNT(d.rhif_derbynneb) DESC LIMIT 1
SELECT n.blas FROM "nwyddau" n JOIN "eitemau" e ON n.id = e.eitem JOIN "derbynebau" d ON e.derbynneb = d.rhif_derbynneb JOIN "cwsmeriaid" c ON d.id_cwsmer = c.id WHERE c.cyfenw = 'Cacen' AND c.cyfenw != 'Tarten' GROUP BY n.blas
SELECT n.blas FROM nwyddau n JOIN eitemau e ON n.id = e.eitem JOIN derbynebau d ON e.derbynneb = d.rhif_derbynneb JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE c.cyfenw = 'Tarten' AND n.blas IS NULL
SELECT nwyddau.enw_cyntaf, nwyddau.id, COUNT(eitemau.derbynneb) AS cyfrif FROM nwyddau JOIN eitemau ON nwyddau.id = eitemau.eitem GROUP BY nwyddau.id ORDER BY cyfrif DESC LIMIT 3
SELECT eitem, COUNT(*) AS cyfrif FROM eitemau GROUP BY eitem ORDER BY cyfrif DESC LIMIT 3
SELECT "id" FROM "cwsmeriaid" WHERE "id" IN (SELECT "id_cwsmer" FROM "derbynebau" WHERE "rhif_derbynneb" IN (SELECT "derbynneb" FROM "eitemau" WHERE "eitem" IN (SELECT "id" FROM "nwyddau" WHERE "pris" > 150)))
SELECT "id" FROM "cwsmeriaid" WHERE "id_cwsmer" IN (SELECT "id_cwsmer" FROM "derbynebau" GROUP BY "id_cwsmer" HAVING SUM("pris") > 150)
SELECT "cwsmeriaid"."id" FROM "cwsmeriaid" JOIN "derbynebau" ON "cwsmeriaid"."id" = "derbynebau"."id_cwsmer" JOIN "eitemau" ON "derbynebau"."rhif_derbynneb" = "eitemau"."derbynneb" JOIN "nwyddau" ON "eitemau"."eitem" = "nwyddau"."id" GROUP BY "cwsmeriaid"."id" HAVING SUM("nwyddau"."pris") / COUNT(*) > 5
SELECT "cwsmeriaid"."id" FROM "cwsmeriaid" JOIN "derbynebau" ON "cwsmeriaid"."id" = "derbynebau"."id_cwsmer" JOIN "eitemau" ON "derbynebau"."rhif_derbynneb" = "eitemau"."derbynneb" JOIN "nwyddau" ON "eitemau"."eitem" = "nwyddau"."id" GROUP BY "cwsmeriaid"."id" HAVING SUM("nwyddau"."pris") / COUNT("nwyddau"."id") > 5
SELECT d.dyddiad FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE c.cyfenw = 'becws' AND d.derbynneb IN ( SELECT derbynneb FROM eitemau WHERE eitem IN ( SELECT id FROM nwyddau WHERE pris > 100 ) ) GROUP BY d.dyddiad HAVING COUNT(*) > 1 ORDER BY d.dyddiad DESC LIMIT 1
SELECT DISTINCT d.dyddiad FROM derbynebau d JOIN cwsmeriaid c ON d.id_cwsmer = c.id WHERE c.cyfenw = 'becws werth' AND (SELECT COUNT(*) FROM eitemau e WHERE e.derbynneb = d.derbynneb) > 100
SELECT COUNT(*) AS "nifer_yrwyr" FROM "gyrrwr" WHERE "enillion" IS NOT NULL
SELECT COUNT(*) FROM gyrrwr
SELECT COUNT(*) AS nifer FROM "gyrrwr" WHERE "pwyntiau" > 150
SELECT t.gwneuthuriad, COUNT(*) AS cyfrif FROM "gyrrwr" g JOIN "gyrrwr_tim" gt ON g.id_gyrrwr = gt.id_gyrrwr JOIN "tim" t ON gt.id_tim = t.id_tim WHERE g.pwyntiau > 150 GROUP BY t.gwneuthuriad HAVING COUNT(*) > 1
SELECT "gwneuthuriad", AVG("oedran") AS "oedran_cyfartalog" FROM "gyrrwr" GROUP BY "gwneuthuriad"
SELECT AVG(g.yrrwr.oedran) AS oedran_cyfartalog, g.gwneuthuriad FROM "gyrrwr" g GROUP BY g.gwneuthuriad
SELECT AVG(gyrrwr.lapiau) FROM gyrrwr WHERE oedran >= 20
SELECT AVG(g.lapiau) AS cyfartalog_lapiau FROM "gyrrwr" g WHERE g.oedran < 20
SELECT t.rheolwr, t.noddwr FROM tim t ORDER BY t.perchennog_car
SELECT t.rheolwr, t.noddwr, t.perchennog_car FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim GROUP BY t.perchennog_car
SELECT gwneuthuriad FROM tim GROUP BY gwneuthuriad HAVING COUNT(*) > 1 ORDER BY COUNT(*) DESC LIMIT 1
SELECT t.wneuthuriad FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim GROUP BY t.wneuthuriad HAVING COUNT(gt.id_gyrrwr) > 1
SELECT t."gwneuthuriad" FROM "tim" t JOIN "gyrrwr_tim" gt ON t."id_tim" = gt."id_tim" WHERE t."perchennog_car" = 'Buddy Arrington'
SELECT t.gwneuthuriad FROM "tim" t JOIN "gyrrwr_tim" gt ON t.id_tim = gt.id_tim WHERE t.perchennog_car = 'Buddy Arrington'
SELECT MAX(pwyntiau) AS pwyntiau_uchaf, MIN(pwyntiau) AS pwyntiau_isaf FROM gyrrwr
SELECT MAX(pwyntiau) AS uchaf, MIN(pwyntiau) AS isaf FROM gyrrwr
SELECT COUNT(*) AS oeryr FROM gyrrwr WHERE pwyntiau < 150
SELECT COUNT(*) AS nifer_y_gyrwyr FROM "gyrrwr" WHERE CAST("pwyntiau" AS INTEGER) < 150
SELECT gyrrwr FROM gyrrwr ORDER BY oedran ASC
SELECT gyrrwr FROM gyrrwr ORDER BY oedran ASC
SELECT gyrrwr FROM gyrrwr ORDER BY pwyntiau DESC
SELECT gyrrwr, pwyntiau FROM gyrrwr ORDER BY pwyntiau DESC
SELECT g.gyrrwr, g.gwlad FROM "gyrrwr" g
SELECT gyrrwr, gwlad FROM gyrrwr
SELECT g.pwyntiau FROM "gyrrwr" g JOIN "gwlad" w ON g.gwlad = w.id_gwlad WHERE w.prifddinas = 'Dulyn' ORDER BY g.pwyntiau DESC LIMIT 1
SELECT g.pwyntiau FROM "gyrrwr" g JOIN "gyrrwr_tim" gt ON g.id_gyrrwr = gt.id_gyrrwr JOIN "tim" t ON gt.id_tim = t.id_tim JOIN "gwlad" w ON g.gwlad = w.id_gwlad WHERE w.prifddinas = 'Dulyn' ORDER BY pwyntiau DESC LIMIT 1
SELECT AVG(g.oedran) FROM "gyrrwr" g JOIN "gwlad" w ON g.gwlad = w.id_gwlad WHERE w.iaith_frodorol_swyddogol = 'Saesneg'
SELECT AVG(g.oedran) FROM "gyrrwr" g JOIN "gwlad" w ON g.gwlad = w.id_gwlad WHERE w.iaith_frodorol_swyddogol = 'Saesneg'
SELECT DISTINCT g.gwlad FROM "gyrrwr" g WHERE CAST(g.pwyntiau AS INTEGER) > 150
SELECT DISTINCT "gwlad" FROM "gyrrwr" WHERE "pwyntiau" > 150
SELECT g.prifddinas FROM "gyrrwr" g JOIN "gwlad" w ON g.gwlad = w.id_gwlad GROUP BY w.id_gwlad ORDER BY SUM(g.pwyntiau) DESC LIMIT 1
SELECT g.prifddinas FROM "gyrrwr" g JOIN "gwlad" w ON g.gwlad = w.id_gwlad GROUP BY w.id_gwlad ORDER BY MAX(g.pwyntiau) DESC LIMIT 1
SELECT "gwneuthuriad", COUNT(*) AS nifer_gyrwyr FROM "gyrrwr" GROUP BY "gwneuthuriad"
SELECT "gwneuthuriad", COUNT(*) AS nifer_gyrwyr FROM "gyrrwr" GROUP BY "gwneuthuriad"
SELECT g.neithred FROM gyrrwr g JOIN gyrrwr_tim ggt ON g.id_gyrrwr = ggt.id_gyrrwr GROUP BY g.neithred ORDER BY COUNT(*) DESC LIMIT 1
SELECT t.gwneuthuriad FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr GROUP BY t.gwneuthuriad ORDER BY COUNT(g.id_gyrrwr) DESC LIMIT 1
SELECT DISTINCT t.gwneuthuriad FROM "gyrrwr" g JOIN "gyrrwr_tim" gt ON g.id_gyrrwr = gt.id_gyrrwr JOIN "tim" t ON gt.id_tim = t.id_tim GROUP BY t.gwneuthuriad HAVING COUNT(g.id_gyrrwr) >= 3
SELECT DISTINCT t.gwneuthuriad FROM "gyrrwr" g JOIN "gyrrwr_tim" gt ON g.id_gyrrwr = gt.id_gyrrwr JOIN "tim" t ON gt.id_tim = t.id_tim GROUP BY t.gwneuthuriad HAVING COUNT(g.id_gyrrwr) >= 3
SELECT t."tim" FROM "tim" t WHERE t."id_tim" NOT IN (SELECT g."id_tim" FROM "gyrrwr_tim" g)
SELECT t.id_tim, t.tim FROM tim t WHERE t.id_tim NOT IN (SELECT id_tim FROM gyrrwr_tim)
SELECT DISTINCT "gwlad" FROM "gyrrwr" WHERE "gwneuthuriad" IN ('Dodge', 'Chevrolet')
SELECT DISTINCT g.wlad FROM "gyrrwr" g WHERE g.gwneuthuriad IN ('Dodge', 'Chevrolet')
SELECT SUM(pwyntiau) AS cyfanswm_pwyntiau, AVG(pwyntiau) AS cyfartaledd_pwyntiau FROM gyrrwr
SELECT SUM(pwyntiau) AS cyfanswm_pwyntiau, AVG(pwyntiau) AS cyfartaledd_pwyntiau FROM gyrrwr
SELECT gwlad FROM gyrrwr GROUP BY gwlad HAVING COUNT(*) = 0
SELECT gwlad FROM gyrrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM gyrrwr_tim) GROUP BY gwlad HAVING COUNT(*) = 0
SELECT t.rheolwr, t.noddwr FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr GROUP BY t.id_tim ORDER BY COUNT(g.id_gyrrwr) DESC LIMIT 1
SELECT t.rheolwr, t.noddwr FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr GROUP BY t.id_tim ORDER BY COUNT(g.id_gyrrwr) DESC LIMIT 1
SELECT t.rheolwr, t.perchennog_car FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr GROUP BY t.id_tim HAVING COUNT(g.id_gyrrwr) >= 2
SELECT t.* FROM tim t JOIN gyrrwr_tim gt ON t.id_tim = gt.id_tim JOIN gyrrwr g ON gt.id_gyrrwr = g.id_gyrrwr WHERE t.reolwr IS NOT NULL AND t.perchennog_car IS NOT NULL AND COUNT(g.id_gyrrwr) >= 2
SELECT COUNT(*) FROM "sefydliad"
SELECT COUNT(*) FROM "sefydliad"
SELECT enw FROM "sefydliad" ORDER BY "enw"
SELECT enw FROM "sefydliad" ORDER BY enw
SELECT enw FROM "sefydliad" ORDER BY sefydlwyd ASC
SELECT enw, sefydlwyd FROM "sefydliad" ORDER BY sefydlwyd
SELECT DISTINCT "dinas", "talaith" FROM "sefydliad"
SELECT "dinas", "talaith" FROM "sefydliad"
SELECT MIN(cofrestriad) AS cofrestriad_isaf, MAX(cofrestriad) AS cofrestriad_uchaf FROM "sefydliad"
SELECT MIN(cofrestriad) AS cofrestriad_isaf, MAX(cofrestriad) AS cofrestriad_uchaf FROM "sefydliad"
SELECT cysylltiad FROM "sefydliad" WHERE dinas != 'Vancouver'
SELECT "cysylltiad" FROM "sefydliad" WHERE "dinas" != 'Vancouver'
SELECT stadiwm, sefydliad FROM sefydliad ORDER BY capasiti DESC
SELECT stadiwm, capasiti FROM "sefydliad" ORDER BY capasiti DESC
SELECT stadiwm FROM sefydliad WHERE cofrestriad = (SELECT MAX(cofrestriad) FROM sefydliad)
SELECT stadiwm FROM sefydliad ORDER BY cofrestriad DESC LIMIT 1
SELECT "enw", "llysenw" FROM "sefydliad" JOIN "pencampwriaeth" ON "sefydliad"."id_sefydliad" = "pencampwriaeth"."id_sefydliad"
SELECT "sefydliad"."enw", "pencampwriaeth"."llysenw" FROM "sefydliad" JOIN "pencampwriaeth" ON "sefydliad"."id_sefydliad" = "pencampwriaeth"."id_sefydliad"
SELECT enw FROM sefydliad WHERE cofrestriad = (SELECT MIN(cofrestriad) FROM sefydliad)
SELECT enw FROM sefydliad WHERE cofrestriad = (SELECT MIN(cofrestriad) FROM sefydliad)
SELECT s."enw" FROM "sefydliad" s JOIN "pencampwriaeth" p ON s."id_sefydliad" = p."id_sefydliad" ORDER BY p."nifer_pencampwriaethau" DESC
SELECT s."enw" FROM "sefydliad" s JOIN "pencampwriaeth" p ON s."id_sefydliad" = p."id_sefydliad" ORDER BY p."nifer_pencampwriaethau" DESC
SELECT DISTINCT s."enw" FROM "sefydliad" s JOIN "pencampwriaeth" p ON s."id_sefydliad" = p."id_sefydliad" WHERE p."nifer_pencampwriaethau" >= 1
SELECT enw FROM sefydliad WHERE id_sefydliad IN (SELECT id_sefydliad FROM pencampwriaeth WHERE nifer_pencampwriaethau >= 1)
SELECT SUM(p.nifer_pencampwriaethau) FROM "pencampwriaeth" p JOIN "sefydliad" s ON p.id_sefydliad = s.id_sefydliad WHERE s.cysylltiad = 'Cyhoeddus'
SELECT SUM(p.nifer_pencampwriaethau) FROM "pencampwriaeth" p JOIN "sefydliad" s ON p.id_sefydliad = s.id_sefydliad WHERE s.cysylltiad = 'Cyhoeddus'
SELECT "cysylltiad", COUNT(*) AS nifer FROM "sefydliad" GROUP BY "cysylltiad"
SELECT "cysylltiad", COUNT(*) AS nifer FROM "sefydliad" GROUP BY "cysylltiad"
SELECT "cysylltiad", COUNT(*) AS nifer FROM "sefydliad" GROUP BY "cysylltiad" ORDER BY nifer DESC LIMIT 1
SELECT "cysylltiad", COUNT(*) AS nifer FROM "sefydliad" GROUP BY "cysylltiad" ORDER BY nifer DESC LIMIT 1
SELECT DISTINCT sefydliad.sefydlwyd FROM sefydliad JOIN pencampwriaeth ON sefydliad.id_sefydliad = pencampwriaeth.id_sefydliad WHERE pencampwriaeth.nifer_pencampwriaethau > 1 GROUP BY sefydliad.sefydlwyd
SELECT "sefydliad"."sefydlwyd" AS blynydd, COUNT(*) AS nifer_sefydliadau FROM "sefydliad" GROUP BY "sefydliad"."sefydlwyd" HAVING COUNT(*) > 1 ORDER BY "sefydliad"."sefydlwyd"
SELECT enw FROM "sefydliad" ORDER BY capasiti DESC
SELECT enw FROM "sefydliad" ORDER BY capasiti DESC
SELECT SUM("cofrestriad") AS cyfanswm_cofrestriad FROM "sefydliad" WHERE "dinas" IN ('Vancouver', 'Calgary')
SELECT * FROM "sefydliad" WHERE "dinas" IN ('Vancouver', 'Calgary')
SELECT DISTINCT talaith FROM "sefydliad" WHERE sefydlwyd < 1920 OR sefydlwyd > 1950
SELECT DISTINCT talaith FROM "sefydliad" WHERE sefydlwyd < 1920 OR sefydlwyd > 1950
SELECT COUNT(DISTINCT talaith) FROM "sefydliad"
SELECT COUNT(DISTINCT talaith) AS nifer_taleithiau FROM "sefydliad"
SELECT * FROM "warysau"
SELECT * FROM "warysau"
SELECT DISTINCT "cynnwys" FROM "bocsys" WHERE "warws" IN (SELECT "cod" FROM "warysau" WHERE "lleoliad" = 'Efrog Newydd')
SELECT DISTINCT "cynnwys" FROM "bocsys" WHERE "warws" IN (SELECT "cod" FROM "warysau" WHERE "lleoliad" = 'Efrog Newydd')
SELECT "cynnwys" FROM "bocsys" WHERE "gwerth" > 150
SELECT "cynnwys" FROM "bocsys" WHERE "gwerth" > 150
SELECT b.cod AS cod, b.cynnwys AS cynnwys, b.gwerth AS gwerth, b.warws AS warws FROM bocsys b JOIN warysau w ON b.warws = w.cod GROUP BY b.cod, b.cynnwys, b.gwerth, b.warws
SELECT AVG(bocsys.gwerth) AS gwerth_cyfartalog, warws FROM bocsys GROUP BY warws
SELECT AVG(bocsys.gwerth) AS cyfartalog, SUM(bocsys.gwerth) AS cyfanswm FROM bocsys
SELECT AVG(gwerth) AS gwerth_cyartalog, SUM(gwerth) AS cyfanswm_gwerth FROM bocsys
SELECT AVG(capasiti) AS capasiti_cyfartalog, SUM(capasiti) AS capasiti_cyfanswm FROM "warysau"
SELECT AVG(capasiti) AS cyfartalog_capasiti, SUM(capasiti) AS cyfanswm_capasiti FROM "warysau"
SELECT "cynnwys", AVG("gwerth") AS gwerth_cyfartalog, MAX("gwerth") AS gwerth_uchaf FROM "bocsys" GROUP BY "cynnwys"
SELECT "cynnwys", AVG("gwerth") AS cyfartalog, MAX("gwerth") AS uchaf FROM "bocsys" GROUP BY "cynnwys"
SELECT "cynnwys" FROM "bocsys" GROUP BY "cynnwys" ORDER BY SUM("gwerth") DESC LIMIT 1
SELECT "cynnwys", "gwerth" FROM "bocsys" ORDER BY "gwerth" DESC LIMIT 1
SELECT AVG("gwerth") FROM "bocsys"
SELECT AVG("gwerth") FROM "bocsys"
SELECT DISTINCT "cynnwys" FROM "bocsys"
SELECT "cynnwys" FROM "bocsys"
SELECT COUNT(DISTINCT bocsys.cynnwys) AS nifer_cynnwys_gwahanol FROM bocsys
SELECT COUNT(DISTINCT bocsys.cynnwys) AS faint FROM bocsys
SELECT DISTINCT "lleoliad" FROM "warysau"
SELECT DISTINCT "lleoliad" FROM "warysau"
SELECT "bocsys"."cod" FROM "bocsys" JOIN "warysau" ON "bocsys"."warws" = "warysau"."cod" WHERE "warysau"."lleoliad" IN ('Chicago', 'Efrog Newydd')
SELECT b.cod FROM bocsys AS b JOIN warysau AS w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'Efrog Newydd')
SELECT SUM(b.gwerth) AS cyfanswm_gwerth FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'Efrog Newydd')
SELECT SUM(b.gwerth) AS cyfanswm_gwerth FROM bocsys b JOIN "warysau" w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'Efrog Newydd')
SELECT "cynnwys" FROM "bocsys" WHERE "warws" IN (SELECT "cod" FROM "warysau" WHERE "lleoliad" IN ('Chicago', 'Efrog Newydd'))
SELECT b.cynnwys FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad IN ('Chicago', 'Efrog Newydd')
SELECT "cynnwys" FROM "bocsys" WHERE "warws" IN (SELECT "cod" FROM "warysau" WHERE "lleoliad" = 'Efrog Newydd')
SELECT DISTINCT "bocsys"."cynnwys" FROM "bocsys" JOIN "warysau" ON "bocsys"."warws" = "warysau"."cod" WHERE "warysau"."lleoliad" = 'Efrog Newydd'
SELECT "warysau"."lleoliad" FROM "warysau" JOIN "bocsys" ON "warysau"."cod" = "bocsys"."warws" WHERE "bocsys"."cynnwys" = 'Cerrig' AND "bocsys"."cynnwys" != 'Siswrn'
SELECT "warysau"."lleoliad" FROM "warysau" JOIN "bocsys" ON "warysau"."cod" = "bocsys"."warws" WHERE "bocsys"."cynnwys" = 'Cerrig' AND "bocsys"."cynnwys" != 'Siswrn'
SELECT * FROM "bocsys" WHERE "cynnwys" IN ('Cerrig', 'Siswrn')
SELECT DISTINCT w."lleoliad" FROM "warysau" w JOIN "bocsys" b ON w."cod" = b."warws" WHERE b."cynnwys" IN ('Cerrig', 'Siswrn')
SELECT "warysau"."lleoliad" FROM "warysau" JOIN "bocsys" ON "warysau"."cod" = "bocsys"."warws" WHERE "bocsys"."cynnwys" IN ('Cerrig', 'Siswrn')
SELECT "warysau"."lleoliad" FROM "warysau" JOIN "bocsys" ON "warysau"."cod" = "bocsys"."warws" WHERE "bocsys"."cynnwys" LIKE '%Cerrig%' AND "bocsys"."cynnwys" LIKE '%Siswrn%'
SELECT "cod", "cynnwys" FROM "bocsys" ORDER BY "gwerth"
SELECT "bocsys"."cod", "bocsys"."cynnwys" FROM "bocsys" ORDER BY "bocsys"."gwerth"
SELECT "cod", "cynnwys" FROM "bocsys" ORDER BY "gwerth" LIMIT 1
SELECT "bocsys"."cod", "bocsys"."cynnwys" FROM "bocsys" ORDER BY "bocsys"."gwerth" LIMIT 1
SELECT "cynnwys" FROM "bocsys" WHERE "gwerth" > (SELECT AVG("gwerth") FROM "bocsys") GROUP BY "cynnwys" HAVING COUNT(*) = 1
SELECT "cynnwys" FROM "bocsys" WHERE "gwerth" > (SELECT AVG("gwerth") FROM "bocsys")
SELECT DISTINCT "cynnwys" FROM "bocsys" ORDER BY "cynnwys"
SELECT DISTINCT "bocsys"."cynnwys" FROM "bocsys" ORDER BY "bocsys"."cynnwys"
SELECT cod FROM bocsys WHERE gwerth > (SELECT MIN(gwerth) FROM bocsys WHERE cynwys = 'Cerrig')
SELECT bocsys.cod FROM bocsys WHERE bocsys.gwerth > ( SELECT MIN(bocsys2.gwerth) FROM bocsys bocsys2 WHERE bocsys2.cynnwys LIKE '%Cerrig%' )
SELECT cod, cynnwys FROM bocsys WHERE gwerth > (SELECT AVG(gwerth) FROM bocsys WHERE cynnwys = 'Siswrn')
SELECT b.cod, b.cynnwys FROM bocsys b WHERE b.gwerth > ( SELECT AVG(bocsys.gwerth) FROM bocsys bocsys WHERE bocsys.cynnwys LIKE '%Siswrn%' )
SELECT SUM(b.gwerth) AS cyfanswm_gwerth FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.capasiti = (SELECT MAX(capasiti) FROM warysau)
SELECT SUM(b.gwerth) AS cyfanswm_gwerth FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.capasiti = (SELECT MAX(capasiti) FROM warysau)
SELECT b.cynnwys, AVG(b.gwerth) AS gwerth_cyfartalog FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE w.lleoliad IN ('Llanelwydd', 'Llanelli', 'Llanfair') GROUP BY b.cynnwys HAVING AVG(b.gwerth) > 150
SELECT AVG(b.gwerth) AS gwerth_cyfartalog FROM bocsys b JOIN warysau w ON b.warws = w.cod GROUP BY w.cod HAVING AVG(b.gwerth) > 150
SELECT "cynnwys", SUM("gwerth"), COUNT(*) FROM "bocsys" GROUP BY "cynnwys"
SELECT "cynnwys", SUM("gwerth") AS cyfanswm_gwerth, COUNT(*) AS nifer_bocsys FROM "bocsys" GROUP BY "cynnwys"
SELECT "lleoliad", SUM("capasiti") AS cyfanswm_capasiti, AVG("capasiti") AS capasiti_cyfartalog, MAX("capasiti") AS capasiti_uchaf FROM "warysau" GROUP BY "lleoliad"
SELECT "lleoliad", SUM("capasiti") AS cyfanswm_capasiti, AVG("capasiti") AS capasiti_cyfartalog, MAX("capasiti") AS capasiti_uchaf FROM "warysau" GROUP BY "lleoliad"
SELECT SUM("capasiti") FROM "warysau"
SELECT SUM(capasiti) FROM "warysau"
SELECT b.gwerth FROM bocsys b JOIN warysau w ON b.warws = w.cod GROUP BY w.lleoliad ORDER BY b.gwerth DESC LIMIT 1
SELECT b.gwerth, b.cod, w.lleoliad FROM bocsys b JOIN warysau w ON b.warws = w.cod ORDER BY b.gwerth ASC LIMIT 1
SELECT w."cod", COUNT(b."cod") AS nifer_bocsys FROM "warysau" w LEFT JOIN "bocsys" b ON w."cod" = b."warws" GROUP BY w."cod"
SELECT COUNT(*) AS faint FROM bocsys GROUP BY cod HAVING COUNT(*) = (SELECT COUNT(*) FROM bocsys)
SELECT COUNT(DISTINCT "warysau"."cod") AS nifer_lleoliadau FROM "warysau" JOIN "bocsys" ON "warysau"."cod" = "bocsys"."warws" WHERE "bocsys"."cynnwys" LIKE '%Cerrig%'
SELECT COUNT(DISTINCT w.cod) FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.cynnwys = 'Cerrig'
SELECT b.cod, w.lleoliad FROM bocsys b JOIN warysau w ON b.warws = w.cod
SELECT b.cod, w.lleoliad FROM bocsys b JOIN warysau w ON b.warws = w.cod
SELECT "bocsys"."cod" FROM "bocsys" JOIN "warysau" ON "bocsys"."warws" = "warysau"."cod" WHERE "warysau"."lleoliad" = 'Chicago'
SELECT b.cod FROM bocsys AS b JOIN warysau AS w ON b.warws = w.cod WHERE w.lleoliad = 'Chicago'
SELECT COUNT(*) AS nifer_bocsys, "warws" FROM "bocsys" GROUP BY "warws"
SELECT COUNT(*) AS faint FROM bocsys GROUP BY warws
SELECT COUNT(DISTINCT bocsys.cynnwys) AS nifer_mathau_gwahanol FROM bocsys
SELECT COUNT(DISTINCT "cynnwys") AS nifer_fathau_cynnwys FROM "bocsys"
SELECT "cod" FROM "warysau" WHERE "capasiti" < 0
SELECT b.cod FROM bocsys b JOIN warysau w ON b.warws = w.cod WHERE b.gwerth > w.capasiti
SELECT SUM(b.gwerth) FROM bocsys b WHERE b.warws NOT IN (SELECT cod FROM "warysau") AND "warysau"."lleoliad" = 'Chicago'
SELECT SUM(b.gwerth) FROM bocsys b JOIN "warysau" w ON b.warws = w.cod WHERE w.lleoliad != 'Chicago'
SELECT enw_prifysgol, dinas, talaith FROM "prifysgol" ORDER BY enw_prifysgol
SELECT "enw_prifysgol", "dinas", "talaith" FROM "prifysgol" ORDER BY "enw_prifysgol"
SELECT COUNT(*) AS faint FROM "prifysgol" WHERE "dinas" IN ('Illinois', 'Ohio')
SELECT COUNT(*) AS cyfansom FROM "prifysgol" WHERE "dinas" IN ('Illinois', 'Ohio')
SELECT MIN(cofrestriad) AS cofrestriad_uchaf, AVG(cofrestriad) AS cyfartalog, MAX(cofrestriad) AS cofrestriad_isaf FROM "prifysgol"
SELECT MIN(cofrestriad) AS cofrestriad_uchaf, AVG(cofrestriad) AS cyfartalog, MAX(cofrestriad) AS cofrestriad_isaf FROM "prifysgol"
SELECT enw_tim FROM "prifysgol" WHERE "cofrestriad" > (SELECT AVG("cofrestriad") FROM "prifysgol")
SELECT "enw_tim" FROM "prifysgol" WHERE "cofrestriad" > (SELECT AVG("cofrestriad") FROM "prifysgol")
SELECT "cynhadledd_gartref" FROM "prifysgol"
SELECT "cynadledd_gartref" FROM "prifysgol"
SELECT "cynhadledd_gartref", COUNT(*) AS nifer_prifysgolion FROM "prifysgol" GROUP BY "cynhadledd_gartref"
SELECT COUNT(*) AS maint_prifysgolion FROM "prifysgol" WHERE "cynhadledd_gartref" IS NOT NULL
SELECT talaith, COUNT(*) AS nifer_prifysgolion FROM "prifysgol" GROUP BY talaith ORDER BY nifer_prifysgolion DESC LIMIT 1
SELECT talaith, COUNT(*) AS nifer_prifysgolion FROM "prifysgol" GROUP BY talaith ORDER BY nifer_prifysgolion DESC LIMIT 1
SELECT "cynhadledd_gartref" FROM "prifysgol" WHERE "cofrestriad" > 2000
SELECT "cynhadledd_gartref" FROM "prifysgol" WHERE "cofrestriad" > 2000
SELECT "cynhadledd_gartref" FROM "prifysgol" ORDER BY "cyfanswm" ASC LIMIT 1
SELECT "cynhadledd_gartref" FROM "prifysgol" ORDER BY "cofrestriad" ASC LIMIT 1
SELECT enw_prif_bwnc, cod_prif_bwnc FROM prif_bwnc ORDER BY cod_prif_bwnc
SELECT enw_prif_bwnc, cod_prif_bwnc FROM prif_bwnc ORDER BY cod_prif_bwnc
SELECT p.enw_prif_bwnc, sp.safle FROM "prif_bwnc" p JOIN "safle_prif_bwnc" sp ON p.id_prif_bwnc = sp.id_prif_bwnc JOIN "prifysgol" pr ON sp.id_prifysgol = pr.id_prifysgol WHERE pr.enw_prifysgol = 'Augustana College'
SELECT sb.safle, pb.enw_prif_bwnc FROM "prifysgol" p JOIN "safle_prif_bwnc" sb ON p.id_prifysgol = sb.id_prifysgol JOIN "prif_bwnc" pb ON sb.id_prif_bwnc = pb.id_prif_bwnc WHERE p.enw_prifysgol = 'Augustana College'
SELECT "prifysgol"."enw_prifysgol", "prifysgol"."dinas", "prifysgol"."talaith" FROM "prifysgol" JOIN "safle_prif_bwnc" ON "prifysgol"."id_prifysgol" = "safle_prif_bwnc"."id_prifysgol" JOIN "prif_bwnc" ON "safle_prif_bwnc"."id_prif_bwnc" = "prif_bwnc"."id_prif_bwnc" WHERE "prif_bwnc"."enw_prif_bwnc" = 'Cyfrifeg' AND "safle_prif_bwnc"."safle" = 1
SELECT p.enw_prifysgol, p.dinas, p.talaith FROM "prifysgol" p JOIN "safle_prif_bwnc" sp ON p.id_prifysgol = sp.id_prifysgol JOIN "prif_bwnc" pb ON sp.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.enw_prif_bwnc = 'Cyfrifeg' AND sp.safle = 1
SELECT "enw_prifysgol" FROM "prifysgol" JOIN "safle_prif_bwnc" ON "prifysgol"."id_prifysgol" = "safle_prif_bwnc"."id_prifysgol" WHERE "safle_prif_bwnc"."safle" = 1 GROUP BY "prifysgol"."id_prifysgol" ORDER BY COUNT("safle_prif_bwnc"."id_prifysgol") DESC LIMIT 1
SELECT "enw_prifysgol" FROM "prifysgol" WHERE "id_prifysgol" IN ( SELECT "id_prifysgol" FROM "safle_prif_bwnc" WHERE "safle" = 1 GROUP BY "id_prifysgol" ORDER BY COUNT(*) DESC LIMIT 1 )
SELECT "enw_prifysgol" FROM "prifysgol" WHERE "id_prifysgol" IN ( SELECT "id_prifysgol" FROM "safle_prif_bwnc" WHERE "safle" = 1 ) AND "id_prifysgol" NOT IN ( SELECT "id_prifysgol" FROM "safle_prif_bwnc" )
SELECT "enw_prifysgol" FROM "prifysgol" WHERE "id_prifysgol" NOT IN ( SELECT "id_prifysgol" FROM "safle_prif_bwnc" WHERE "safle" = 1 )
SELECT p.enw_prifysgol, pb1.enw_prif_bwnc, pb2.enw_prif_bwnc FROM "prifysgol" p JOIN "safle_prif_bwnc" spb ON p.id_prifysgol = spb.id_prifysgol JOIN "prif_bwnc" pb1 ON spb.id_prif_bwnc = pb1.id_prif_bwnc JOIN "safle_prif_bwnc" spb2 ON p.id_prifysgol = spb2.id_prifysgol JOIN "prif_bwnc" pb2 ON spb2.id_prif_bwnc = pb2.id_prif_bwnc WHERE pb1.enw_prif_bwnc = 'Cyfrifeg' AND pb2.enw_prif_bwnc = 'Addysg Drefol'
SELECT DISTINCT p.enw_prifysgol FROM "prifysgol" p JOIN "safle_prif_bwnc" spb ON p.id_prifysgol = spb.id_prifysgol JOIN "prif_bwnc" pb ON spb.id_prif_bwnc = pb.id_prif_bwnc WHERE pb.enw_prif_bwnc = 'Cyfrifeg' AND EXISTS ( SELECT 1 FROM "safle_prif_bwnc" spb2 JOIN "prif_bwnc" pb2 ON spb2.id_prif_bwnc = pb2.id_prif_bwnc WHERE spb2.id_prifysgol = p.id_prifysgol AND pb2.enw_prif_bwnc = 'Addysg Drefol' )
SELECT "enw_prifysgol", "safle_cyffredinol"."cyfanswm" FROM "prifysgol" JOIN "safle_cyffredinol" ON "prifysgol"."id_prifysgol" = "safle_cyffredinol"."id_prifysgol" WHERE "prifysgol"."talaith" = 'Wisconsin'
SELECT "enw_prifysgol", "safle" FROM "prifysgol" WHERE "talaith" = 'Wisconsin'
SELECT "enw_prifysgol" FROM "prifysgol" p JOIN "safle_cyffredinol" s ON p."id_prifysgol" = s."id_prifysgol" ORDER BY s."pwynt_ymchwil" DESC LIMIT 1
SELECT "enw_prifysgol" FROM "prifysgol" JOIN "safle_cyffredinol" ON "prifysgol"."id_prifysgol" = "safle_cyffredinol"."id_prifysgol" GROUP BY "prifysgol"."id_prifysgol" ORDER BY SUM("pwynt_ymchwil") DESC LIMIT 1
SELECT "enw_prifysgol" FROM "prifysgol" ORDER BY "safle_cyffredinol"."pwynt_enw_da" ASC
SELECT "enw_prifysgol" FROM "prifysgol" WHERE "id_prifysgol" IN (SELECT "id_prifysgol" FROM "safle_cyffredinol" ORDER BY "pwynt_enw_da" ASC)
SELECT "enw_prifysgol" FROM "prifysgol" WHERE "id_prifysgol" IN ( SELECT "id_prifysgol" FROM "safle_prif_bwnc" WHERE "id_prif_bwnc" = (SELECT "cod_prif_bwnc" FROM "prif_bwnc" WHERE "enw_prif_bwnc" = 'Cyfrifeg') AND "safle" <= 3 )
SELECT "enw_prifysgol" FROM "prifysgol" WHERE "id_prifysgol" IN ( SELECT "id_prifysgol" FROM "safle_prif_bwnc" WHERE "id_prif_bwnc" = (SELECT "id_prif_bwnc" FROM "prif_bwnc" WHERE "enw_prif_bwnc" = 'Cyfrifeg') AND "safle" <= 3 )
SELECT SUM(safle_cyffredinol.cyfanswm) AS cyfanswm_cofrestriad FROM safle_cyffredinol WHERE safle_cyffredinol.pwynt_enw_da <= 5
SELECT SUM(safle_cyffredinol.cyfanswm) AS cyfanswm_myrwyr FROM safle_cyffredinol WHERE safle_cyffredinol.safle <= 5
SELECT "enw_prifysgol", "pwynt_dyfynnu" FROM "prifysgol" WHERE "id_prifysgol" IN ( SELECT "id_prifysgol" FROM "safle_cyffredinol" ORDER BY "pwynt_enw_da" DESC LIMIT 3 ) ORDER BY "pwynt_enw_da" DESC LIMIT 1
SELECT "enw_prifysgol", "pwynt_dyfynnu" FROM "prifysgol" JOIN "safle_cyffredinol" ON "prifysgol"."id_prifysgol" = "safle_cyffredinol"."id_prifysgol" ORDER BY "pwynt_dyfynnu" DESC LIMIT 3
SELECT DISTINCT talaith FROM "prifysgol" WHERE "cofrestriad" < 3000 GROUP BY talaith HAVING COUNT("id_prifysgol") > 2
SELECT t.talith FROM "prifysgol" p JOIN "safle_cyffredinol" sc ON p."id_prifysgol" = sc."id_prifysgol" WHERE p."cofrestriad" < 3000 GROUP BY t.talith HAVING COUNT(p."id_prifysgol") > 2
SELECT teitl FROM "ffilmiau" WHERE gradd IS NULL
SELECT "teitl" FROM "ffilmiau" WHERE "gradd" IS NULL
SELECT "enw" FROM "sinemau" WHERE "ffilm" IN (SELECT "cod" FROM "ffilmiau" WHERE "gradd" = 'G')
SELECT "teitl" FROM "ffilmiau" WHERE "gradd" = 'G'
SELECT "ffilmiau"."teitl" FROM "ffilmiau" JOIN "sinemau" ON "ffilmiau"."cod" = "sinemau"."ffilm" WHERE "sinemau"."enw" = 'Odeon'
SELECT "ffilmiau"."teitl" FROM "ffilmiau" JOIN "sinemau" ON "ffilmiau"."cod" = "sinemau"."ffilm" WHERE "sinemau"."enw" = 'Odeon'
SELECT f."teitl", s."enw" FROM "ffilmiau" f JOIN "sinemau" s ON f."cod" = s."ffilm"
SELECT f."teitl", s."enw" FROM "ffilmiau" f JOIN "sinemau" s ON f."cod" = s."ffilm"
SELECT COUNT(*) AS nifer FROM "ffilmiau" WHERE "gradd" = 'G'
SELECT COUNT(*) AS faint FROM "ffilmiau" WHERE "gradd" = 'G'
SELECT COUNT(*) FROM "ffilmiau" f WHERE f."cod" IN (SELECT "ffilm" FROM "sinemau")
SELECT COUNT(*) AS faint FROM "ffilmiau" f JOIN "sinemau" s ON f."cod" = s."ffilm"
SELECT COUNT(DISTINCT s.cod) AS nifer_ffilmiau FROM "sinemau" s JOIN "ffilmiau" f ON s.ffilm = f.cod GROUP BY f.cod HAVING COUNT(*) > 1
SELECT COUNT(DISTINCT "ffilmiau"."cod") AS "nifer_ffilmiau" FROM "ffilmiau" JOIN "sinemau" ON "ffilmiau"."cod" = "sinemau"."ffilm" GROUP BY "sinemau"."cod" HAVING COUNT(*) > 1
SELECT COUNT(*) FROM "sinemau"
SELECT COUNT(*) AS faint FROM "sinemau" GROUP BY "enw" HAVING COUNT(*) > 1
SELECT "gradd" FROM "ffilmiau" WHERE "teitl" LIKE '%Dinesydd%'
SELECT "gradd" FROM "ffilmiau" WHERE "teitl" LIKE '%Dinesydd%'
SELECT "enw" FROM "sinemau" WHERE "ffilm" IN (SELECT "cod" FROM "ffilmiau" WHERE "gradd" IN ('G', 'PG'))
SELECT "enw" FROM "sinemau" WHERE "ffilm" IN (SELECT "cod" FROM "ffilmiau" WHERE "gradd" IN ('G', 'PG'))
SELECT DISTINCT "enw" FROM "sinemau" WHERE "ffilm" IN (SELECT "cod" FROM "ffilmiau" WHERE "teitl" LIKE '%Odeon%' OR "teitl" LIKE '%Imperial%')
SELECT "ffilmiau"."teitl" FROM "ffilmiau" JOIN "sinemau" ON "ffilmiau"."cod" = "sinemau"."ffilm" WHERE "sinemau"."enw" IN ('Odeon', 'Imperial')
SELECT s.enw FROM "sinemau" s JOIN "ffilmiau" f ON s.ffilm = f.cod WHERE s.enw IN ('Odeon', 'Imperial') ORDER BY s.enw
SELECT "ffilmiau"."teitl" FROM "ffilmiau" JOIN "sinemau" ON "ffilmiau"."cod" = "sinemau"."ffilm" WHERE "sinemau"."enw" IN ('Odeon', 'Imperial') GROUP BY "ffilmiau"."cod" HAVING COUNT("sinemau"."cod") = 2
SELECT "enw" FROM "sinemau" WHERE "ffilm" IN (SELECT "cod" FROM "ffilmiau" WHERE "teitl" LIKE '%Odeon%')
SELECT "ffilmiau"."teitl" FROM "ffilmiau" WHERE "ffilmiau"."cod" NOT IN (SELECT "ffilm" FROM "sinemau" WHERE "enw" = 'Odeon')
SELECT teitl FROM "ffilmiau" ORDER BY teitl
SELECT "enw" FROM "sinemau"
SELECT teitl FROM "ffilmiau" ORDER BY gradd
SELECT "teitl" FROM "ffilmiau" ORDER BY "gradd"
SELECT "enw" FROM "sinemau" GROUP BY "enw" ORDER BY COUNT("ffilm") DESC LIMIT 1
SELECT "enw" FROM "sinemau" GROUP BY "ffilm" ORDER BY COUNT(*) DESC LIMIT 1
SELECT s.enw FROM "sinemau" s JOIN "ffilmiau" f ON s.ffilm = f.cod GROUP BY s.enw ORDER BY COUNT(s.cod) DESC LIMIT 1
SELECT "ffilmiau"."teitl" FROM "ffilmiau" JOIN "sinemau" ON "ffilmiau"."cod" = "sinemau"."ffilm" GROUP BY "ffilmiau"."cod" ORDER BY COUNT(*) DESC LIMIT 1
SELECT "gradd", COUNT(*) AS nifer FROM "ffilmiau" GROUP BY "gradd"
SELECT "ffilmiau"."teitl", "ffilmiau"."gradd" FROM "ffilmiau" GROUP BY "ffilmiau"."gradd" ORDER BY "ffilmiau"."gradd"
SELECT COUNT(*) AS nifer FROM "ffilmiau" WHERE "gradd" IS NOT NULL
SELECT COUNT(*) AS faint_o_ffilmiau FROM "ffilmiau" WHERE "gradd" IS NOT NULL
SELECT "enw" FROM "sinemau" WHERE "ffilm" IS NOT NULL
SELECT DISTINCT "sinemau"."enw" FROM "sinemau" WHERE "sinemau"."ffilm" IN (SELECT "cod" FROM "ffilmiau")
SELECT "enw" FROM "sinemau" WHERE "ffilm" IN (SELECT "cod" FROM "ffilmiau" WHERE "gradd" = 'ar hyn o bryd')
SELECT "enw" FROM "sinemau" WHERE "ffilm" IS NULL
SELECT "enw" FROM "sinemau" WHERE "ffilm" IN (SELECT "cod" FROM "ffilmiau" WHERE "gradd" = 'G')
SELECT "enw" FROM "sinemau" WHERE "ffilm" IN (SELECT "cod" FROM "ffilmiau" WHERE "gradd" = 'G')
SELECT teitl FROM "ffilmiau"
SELECT enw FROM sinemau
SELECT DISTINCT "gradd" FROM "ffilmiau"
SELECT DISTINCT "gradd" FROM "ffilmiau"
SELECT * FROM "ffilmiau" WHERE "gradd" IS NULL
SELECT * FROM "ffilmiau" WHERE "gradd" IS NULL
SELECT "teitl" FROM "ffilmiau" WHERE "cod" NOT IN (SELECT "ffilm" FROM "sinemau")
SELECT "ffilmiau"."teitl" FROM "ffilmiau" WHERE "ffilmiau"."cod" NOT IN (SELECT "sinemau"."ffilm" FROM "sinemau")
SELECT c.enw FROM "pecyn" p JOIN "cleient" c ON p.derbynnydd = c.rhif_cyfrif WHERE p.llwyth IN ( SELECT id_llwyth FROM "llwyth" WHERE dyddiad = DATE('now', '+1 day') )
SELECT c.enw FROM "cleient" c JOIN "pecyn" p ON c.rhif_cyfrif = p.derbynnydd WHERE p.cynnwys = 'trymaf'
SELECT SUM(p.pwysau) AS cyfanswm_pwysau FROM "pecyn" p JOIN "llwyth" l ON p.llwyth = l.id_llwyth JOIN "cleient" c ON p.anfonwr = c.rhif_cyfrif WHERE c.enw = 'Leo Wong'
SELECT SUM(p.pwysau) FROM "pecyn" p JOIN "llwyth" l ON p.llwyth = l.id_llwyth JOIN "gweithiwr" g ON l.rheolwr = g.id_gweithiwr WHERE g.enw = 'Leo Wong'
SELECT swydd FROM "gweithiwr" WHERE enw = 'Amy Wong'
SELECT swydd FROM "gweithiwr" WHERE enw = 'Amy Wong'
SELECT cyflog, swydd FROM "gweithiwr" WHERE enw = 'Turanga Leela'
SELECT "cyflog", "swydd" FROM "gweithiwr" WHERE "enw" = 'Turanga Leela'
SELECT AVG("cyflog") FROM "gweithiwr" WHERE "swydd" = 'intern'
SELECT AVG("cyflog") FROM "gweithiwr" WHERE "swydd" = 'intern'
SELECT a.lefel FROM "a_chliriad" a JOIN "gweithiwr" g ON a.gweithiwr = g.id_gweithiwr WHERE g.enw = 'Meddyg'
SELECT l.level FROM a_chliriad a JOIN planed p ON a.planed = p.id_planed WHERE p.enw = 'Meddyg'
SELECT p.rhif_pecyn FROM "pecyn" p JOIN "llwyth" l ON p.llwyth = l.id_llwyth JOIN "gweithiwr" g ON l.rheolwr = g.id_gweithiwr WHERE g.enw = 'Leo Wong'
SELECT p.rhif_pecyn FROM "pecyn" p JOIN "llwyth" l ON p.llwyth = l.id_llwyth JOIN "gweithiwr" g ON l.rheolwr = g.id_gweithiwr WHERE g.enw = 'Leo Wong'
SELECT p.rhif_pecyn FROM "pecyn" p JOIN "llwyth" l ON p.llwyth = l.id_llwyth JOIN "gweithiwr" g ON l.rheolwr = g.id_gweithiwr WHERE g.enw = 'Leo Wong'
SELECT p.rhif_pecyn FROM "pecyn" p JOIN "llwyth" l ON p.llwyth = l.id_llwyth JOIN "gweithiwr" g ON l.rheolwr = g.id_gweithiwr WHERE g.enw = 'Leo Wong'
SELECT p.* FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN gweithiwr g ON l.rheolwr = g.id_gweithiwr WHERE g.enw = 'Leo Wong'
SELECT DISTINCT p.rhif_pecyn FROM "pecyn" p JOIN "llwyth" l ON p.llwyth = l.id_llwyth JOIN "gweithiwr" g ON l.rheolwr = g.id_gweithiwr WHERE g.enw = 'Leo Wong'
SELECT COUNT(*) AS nifer_pecynnau FROM "pecyn" WHERE "anfonwr" = (SELECT "rhif_cyfrif" FROM "cleient" WHERE "enw" = 'Ogden Wernstrom') AND "derbynnydd" = (SELECT "rhif_cyfrif" FROM "cleient" WHERE "enw" = 'Leo Wong')
SELECT COUNT(*) AS n_pecynnau FROM pecyn WHERE anfonwr = (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Ogden Wernstrom') AND derbynnydd = (SELECT rhif_cyfrif FROM cleient WHERE enw = 'Leo Wong')
SELECT p.cynnwys FROM "pecyn" p JOIN "llwyth" l ON p.llwyth = l.id_llwyth JOIN "cleient" c ON p.anfonwr = c.rhif_cyfrif WHERE c.enw = 'John Zoidfarb'
SELECT p.cynnwys FROM "pecyn" p JOIN "llwyth" l ON p.llwyth = l.id_llwyth JOIN "gweithiwr" g ON l.rheolwr = g.id_gweithiwr WHERE g.enw = 'John Zoidfarb'
SELECT p.rhif_pecyn, p.pwysau FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN cleient c ON p.anfonwr = c.rhif_cyfrif JOIN "gweithiwr" g ON l.rheolwr = g.id_gweithiwr WHERE g.enw = 'John'
SELECT p.rhif_pecyn, p.pwysau FROM "pecyn" p JOIN "llwyth" l ON p.llwyth = l.id_llwyth JOIN "gweithiwr" g ON l.rheolwr = g.id_gweithiwr JOIN "cleient" c ON p.anfonwr = c.rhif_cyfrif WHERE c.enw LIKE '%John%' ORDER BY p.rhif_pecyn
SELECT p.rhif_pecyn, p.pwysau FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN planed pl ON l.planed = pl.id_planed WHERE pl.cyfesurynnau < (SELECT AVG(cyfesurynnau) FROM planed) ORDER BY p.pwysau ASC LIMIT 3
SELECT p.rhif_pecyn, p.pwysau FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN planed pl ON l.planed = pl.id_planed JOIN a_chliriad ac ON p.llwyth = ac.llwyth JOIN gweithiwr g ON ac.gweithiwr = g.id_gweithiwr WHERE ac.lefel < (SELECT AVG(ac2.lefel) FROM a_chliriad ac2) ORDER BY ac.lefel ASC LIMIT 3
SELECT c.enw, COUNT(p.rhif_pecyn) AS nifer_pecynnau FROM "pecyn" p JOIN "cleient" c ON p.anfonwr = c.rhif_cyfrif GROUP BY c.rhif_cyfrif, c.enw ORDER BY nifer_pecynnau DESC LIMIT 1
SELECT c.enw, COUNT(p.rhif_pecyn) AS nifer_pecynnau FROM pecyn p JOIN cleient c ON p.anfonwr = c.rhif_cyfrif GROUP BY c.rhif_cyfrif, c.enw ORDER BY nifer_pecynnau DESC LIMIT 1
SELECT c.enw, COUNT(p.rhif_pecyn) AS nifer_pecynnau FROM "cleient" c JOIN "pecyn" p ON c.rhif_cyfrif = p.derbynnydd GROUP BY c.rhif_cyfrif ORDER BY nifer_pecynnau ASC LIMIT 1
SELECT COUNT(*) AS nifer_leiaf FROM pecyn WHERE pwysau = 1
SELECT c.enw FROM cleient c JOIN pecyn p ON c.rhif_cyfrif = p.anfonwr GROUP BY c.rhif_cyfrif HAVING COUNT(p.rhif_pecyn) > 1
SELECT c.enw FROM cleient c JOIN pecyn p ON c.rhif_cyfrif = p.anfonwr GROUP BY c.rhif_cyfrif HAVING COUNT(p.rhif_pecyn) > 1
SELECT cyfesurynnau FROM planed WHERE enw = 'Mars'
SELECT cyfesurynnau FROM planed WHERE enw = 'Mars'
SELECT enw, cyfesurynnau FROM planed ORDER BY enw
SELECT p.enw, p.cyfesurynnau FROM "planed" p ORDER BY p.enw
SELECT id_llwyth FROM llwyth WHERE rheolwr = (SELECT id_gweithiwr FROM "gweithiwr" WHERE enw = 'Phillip J. Fry')
SELECT l.id_llwyth FROM llwyth l JOIN gweithiwr g ON l.rheolwr = g.id_gweithiwr WHERE g.enw = 'Phillip J Fry'
SELECT dyddiad FROM llwyth
SELECT dyddiad FROM llwyth
SELECT llwyth.id_llwyth FROM llwyth WHERE llwyth.planed = (SELECT id_planed FROM planed WHERE enw = 'Mars')
SELECT "llwyth"."id_llwyth" FROM "llwyth" JOIN "planed" ON "llwyth"."planed" = "planed"."id_planed" WHERE "planed"."enw" = 'Mars'
SELECT llwyth.id_llwyth FROM llwyth JOIN planed ON llwyth.planed = planed.id_planed JOIN gweithiwr ON llwyth.rheolwr = gweithiwr.id_gweithiwr WHERE planed.enw = 'Mars' AND gweithiwr.enw = 'Turanga Leela'
SELECT l.id_llwyth FROM llwyth l JOIN planed p ON l.planed = p.id_planed JOIN gweithiwr g ON l.rheolwr = g.id_gweithiwr WHERE p.enw = 'Mars' AND g.enw = 'Turanga Leela'
SELECT llwyth.id_llwyth FROM llwyth JOIN planed ON llwyth.planed = planed.id_planed WHERE planed.enw = 'Mars' OR llwyth.rheolwr = (SELECT id_gweithiwr FROM "gweithiwr" WHERE enw = 'Turanga Leela')
SELECT l.id_llwyth FROM llwyth l JOIN planed p ON l.planed = p.id_planed JOIN "gweithiwr" g ON l.rheolwr = g.id_gweithiwr WHERE p.enw = 'Mars' AND g.enw = 'Turanga Leela'
SELECT p.enw AS planed, COUNT(l.id_llwyth) AS cyfanswm_llwythi FROM planed p LEFT JOIN llwyth l ON p.id_planed = l.planed GROUP BY p.id_planed, p.enw
SELECT "planed"."enw", COUNT("llwyth"."id_llwyth") AS "nifer_lwythi" FROM "llwyth" JOIN "planed" ON "llwyth"."planed" = "planed"."id_planed" GROUP BY "planed"."id_planed"
SELECT p.enw FROM "planed" p JOIN "llwyth" l ON p.id_planed = l.planed GROUP BY p.id_planed ORDER BY COUNT(l.id_llwyth) DESC LIMIT 1
SELECT p.enw FROM planed p JOIN llwyth l ON p.id_planed = l.planed GROUP BY p.id_planed ORDER BY COUNT(l.id_llwyth) DESC LIMIT 1
SELECT gweithiwr.enw, COUNT(llwyth.id_llwyth) AS nifer_llwythi FROM "gweithiwr" JOIN "llwyth" ON "gweithiwr".id_gweithiwr = "llwyth".rheolwr GROUP BY "gweithiwr".id_gweithiwr
SELECT COUNT(*) AS nifer_llwythi, enw, swydd FROM "gweithiwr" WHERE "id_gweithiwr" IN (SELECT DISTINCT "rheolwr" FROM "llwyth")
SELECT SUM(p.pwysau) AS cyfanswm_pwysau FROM "pecyn" p JOIN "llwyth" l ON p.llwyth = l.id_llwyth JOIN "planed" pl ON l.planed = pl.id_planed WHERE pl.enw = 'Mars'
SELECT SUM(p.pwysau) AS cyfanswm_pwysau FROM "pecyn" p JOIN "llwyth" l ON p.llwyth = l.id_llwyth JOIN "planed" pl ON l.planed = pl.id_planed WHERE pl.enw = 'Mars'
SELECT p.enw AS planed, SUM(pwysau) AS cyfanswm_pwysau FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN planed p2 ON l.planed = p2.id_planed GROUP BY p2.id_planed, p2.enw
SELECT p.enw AS planed_enw, SUM(pwysau) AS cyfanswm_pwysau FROM pecyn p JOIN llwyth l ON p.llwyth = l.id_llwyth JOIN planed pl ON l.planed = pl.id_planed GROUP BY pl.id_planed, p.enw
SELECT p.enw FROM "planed" p JOIN "llwyth" l ON p.id_planed = l.planed JOIN "pecyn" pc ON l.id_llwyth = pc.llwyth GROUP BY p.id_planed HAVING SUM(pc.pwysau) > 30
SELECT p.enw FROM "planed" p JOIN "llwyth" l ON p.id_planed = l.planed JOIN "pecyn" pc ON l.id_llwyth = pc.llwyth GROUP BY p.id_planed HAVING SUM(pc.pwysau) > 30
SELECT p.rhif_pecyn FROM "pecyn" p JOIN "llwyth" l ON p.llwyth = l.id_llwyth JOIN "planed" pl ON l.planed = pl.id_planed JOIN "gweithiwr" g ON l.rheolwr = g.id_gweithiwr WHERE pl.enw = 'Omicron Persei 8' AND g.enw = 'Zapp Brannigan'
SELECT COUNT(p.rhif_pecyn) AS rhif_pecynau FROM "pecyn" p JOIN "llwyth" l ON p.llwyth = l.id_llwyth JOIN "planed" pl ON l.planed = pl.id_planed JOIN "gweithiwr" g ON l.rheolwr = g.id_gweithiwr WHERE g.enw = 'Zapp Brannigan' AND pl.enw = 'Omicron Persei 8'
SELECT p.rhif_pecyn FROM "pecyn" p JOIN "llwyth" l ON p.llwyth = l.id_llwyth JOIN "planed" pl ON l.planed = pl.id_planed JOIN "gweithiwr" g ON l.rheolwr = g.id_gweithiwr WHERE pl.enw = 'Omicron Persei 8' OR g.enw = 'Zapp Brannigan'
SELECT COUNT(p.rhif_pecyn) AS rhif_pecynnau FROM "llwyth" l JOIN "pecyn" p ON l.id_llwyth = p.llwyth JOIN "planed" pl ON l.planed = pl.id_planed JOIN "gweithiwr" g ON l.rheolwr = g.id_gweithiwr WHERE pl.enw = 'Omicron Persei 8' OR g.enw = 'Zapp Brannigan'
SELECT "rhif_pecyn", "pwysau" FROM "pecyn" WHERE "pwysau" > 10 AND "pwysau" < 30
SELECT p.rhif_pecyn, p.pwysau FROM "pecyn" p WHERE p.pwysau >= 10 AND p.pwysau <= 30
SELECT gweithiwr.enw FROM "gweithiwr" WHERE gweithiwr.id_gweithiwr NOT IN ( SELECT DISTINCT a_chliriad.gweithiwr FROM "a_chliriad" WHERE a_chliriad.planed = (SELECT id_planed FROM "planed" WHERE enw = 'Mars') )
SELECT gweithiwr.enw FROM "gweithiwr" WHERE gweithiwr.id_gweithiwr NOT IN ( SELECT DISTINCT a_chliriad.gweithiwr FROM "a_chliriad" WHERE a_chliriad.planed = (SELECT id_planed FROM "planed" WHERE enw = 'Mars') )
SELECT gweithiwr.enw FROM "gweithiwr" JOIN "a_chliriad" ON "gweithiwr"."id_gweithiwr" = "a_chliriad"."gweithiwr" JOIN "planed" ON "a_chliriad"."planed" = "planed"."id_planed" WHERE "planed"."enw" = 'Omega III'
SELECT DISTINCT gweithiwr.enw FROM "gweithiwr" JOIN "a_chliriad" ON "gweithiwr"."id_gweithiwr" = "a_chliriad"."gweithiwr" JOIN "planed" ON "a_chliriad"."planed" = "planed"."id_planed" WHERE "planed"."enw" = 'Omega III'
SELECT p.enw FROM "planed" p JOIN "a_chliriad" ac ON p.id_planed = ac.planed JOIN "gweithiwr" g ON ac.gweithiwr = g.id_gweithiwr GROUP BY p.id_planed HAVING COUNT(g.id_gweithiwr) = 1
SELECT DISTINCT p.enw FROM "planed" p JOIN "a_chliriad" ac ON p.id_planed = ac.planed JOIN "gweithiwr" g ON ac.gweithiwr = g.id_gweithiwr GROUP BY p.id_planed HAVING COUNT(DISTINCT g.id_gweithiwr) = 1
SELECT enw FROM "gweithiwr" WHERE "cyflog" > 5000 AND "cyflog" < 10000
SELECT enw FROM "gweithiwr" WHERE cyflog > 5000 AND cyflog < 10000
SELECT enw FROM "gweithiwr" WHERE cyflog > (SELECT AVG(cyflog) FROM "gweithiwr") OR cyflog > 5000
SELECT enw FROM "gweithiwr" WHERE "cyflog" > (SELECT AVG("cyflog") FROM "gweithiwr") OR "cyflog" > 5000
SELECT COUNT(*) AS nifer_gweithwyr FROM "gweithiwr" g WHERE g.id_gweithiwr NOT IN ( SELECT DISTINCT a.gweithiwr FROM "a_chliriad" a WHERE a.planed = (SELECT id_planed FROM "planed" WHERE enw = 'Mars') )
SELECT COUNT(*) AS nifer FROM "gweithiwr" g WHERE g.id_gweithiwr NOT IN ( SELECT DISTINCT a.gweithiwr FROM "a_chliriad" a WHERE a.planed = (SELECT id_planed FROM "planed" WHERE enw = 'Mars') )
SELECT COUNT(*) FROM gem
SELECT COUNT(*) FROM gem
SELECT teitl, datblygwyr FROM gem ORDER BY unedau_a_werthwyd_mewn_miliynau DESC
SELECT g.teitl, g.datblygwyr, g.unedau_a_werthwyd_mewn_miliynau FROM "gem" g ORDER BY g.unedau_a_werthwyd_mewn_miliynau DESC
SELECT AVG(g.unedau_a_werthwyd_mewn_miliynau) FROM gem g JOIN "chwaraewr_gem" cg ON g.id_gem = cg.id_gem WHERE g.unedau_a_werthwyd_mewn_miliynau IS NOT NULL AND g.datblygwyr != 'Nintendo'
SELECT AVG(g.unedau_a_werthwyd_mewn_miliynau) FROM gem g WHERE g.datblygwyr != 'Nintendo'
SELECT p."enw_platfform", p."ardal_farchnad" FROM "platfform" p
SELECT "enw_platfform", "ardal_farchnad" FROM "platfform"
SELECT "enw_platfform", "id_platfform" FROM "platfform" WHERE "safle_lawrlwytho" = 1
SELECT "enw_platfform", "id_platfform" FROM "platfform" WHERE "safle_lawrlwytho" = 1
SELECT MAX(safle_flwyddyn) AS uchaf, MIN(safle_flwyddyn) AS isaf FROM "chwaraewr"
SELECT MAX(safler_flwyddyn) AS max_value, MIN(safler_flwyddyn) AS min_value FROM chwaraewr
SELECT COUNT(*) AS faint FROM chwaraewr WHERE safler_flwyddyn < 3
SELECT COUNT(*) FROM "chwaraewr" WHERE "safler_flwyddyn" = 3 ORDER BY "safler_flwyddyn" DESC LIMIT 1
SELECT enw_chwaraewr FROM chwaraewr ORDER BY enw_chwaraewr
SELECT enw_chwaraewr FROM chwaraewr WHERE safle = 'yr wyddor'
SELECT enw_chwaraewr, coleg FROM chwaraewr ORDER BY safle ASC
SELECT enw_chwaraewr, coleg FROM chwaraewr ORDER BY safler_flwyddyn ASC
SELECT c.enw_chwaraewr, c.safle FROM chwaraewr c JOIN chwaraewr_gem cwg ON c.id_chwaraewr = cwg.id_chwaraewr JOIN gem g ON cwg.id_gem = g.id_gem WHERE g.teitl = 'Byd Super Mario'
SELECT c.enw_chwaraewr, c.safle FROM "chwaraewr" c JOIN "chwaraewr_gem" cg ON c.id_chwaraewr = cg.id_chwaraewr JOIN "gem" g ON cg.id_gem = g.id_gem WHERE g.teitl = 'Byd Super Mario'
SELECT DISTINCT g.datblygwyr FROM "gem" g JOIN "chwaraewr_gem" cg ON g.id_gem = cg.id_gem JOIN "chwaraewr" c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.coleg = 'Auburn'
SELECT DISTINCT g.datblygwyr FROM "gem" g JOIN "chwaraewr_gem" cg ON g.id_gem = cg.id_gem JOIN "chwaraewr" c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.coleg = 'Auburn'
SELECT AVG(g.unedau_a_werthwyd_mewn_miliynau) FROM gem g JOIN chwaraewr_gem cg ON g.id_gem = cg.id_gem JOIN chwaraewr c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.safle = 'Gard'
SELECT AVG(g.unedau_a_werthwyd_mewn_miliynau) FROM gem g JOIN chwaraewr_gem c ON g.id_gem = c.id_gem JOIN chwaraewr ch ON c.id_chwaraewr = ch.id_chwaraewr WHERE ch.safle = 'Gard'
SELECT g.teitl, p.enw_platfform FROM "gem" g JOIN "platfform" p ON g.id_platfform = p.id_platfform
SELECT g.teitl, p.enw_platfform FROM "gem" g JOIN "platfform" p ON g.id_platfform = p.id_platfform
SELECT g.teitl FROM "gem" g JOIN "platfform" p ON g.id_platfform = p.id_platfform WHERE p.ardal_farchnad LIKE '%Asia%' OR p.ardal_farchnad LIKE '%UDA%'
SELECT g.teitl FROM "gem" g JOIN "platfform" p ON g.id_platfform = p.id_platfform WHERE p.ardal_farchnad LIKE '%Asia%' OR p.ardal_farchnad LIKE '%UDA%'
SELECT "masnachfraint", COUNT(*) AS nifer_gemau FROM "gem" GROUP BY "masnachfraint"
SELECT COUNT(*) AS faint FROM gem GROUP BY masnachfraint HAVING COUNT(*) = COUNT(DISTINCT masnachfraint)
SELECT masnachfraint FROM gem GROUP BY masnachfraint ORDER BY COUNT(*) DESC LIMIT 1
SELECT masnachfraint FROM gem GROUP BY masnachfraint ORDER BY COUNT(*) DESC LIMIT 1
SELECT DISTINCT g.masnachfraint FROM "gem" g GROUP BY g.masnachfraint HAVING COUNT(g.id_gem) >= 2
SELECT DISTINCT g.masnachfraint FROM "gem" g GROUP BY g.masnachfraint HAVING COUNT(*) >= 2
SELECT enw_chwaraewr FROM chwaraewr WHERE id_chwaraewr NOT IN (SELECT DISTINCT id_chwaraewr FROM chwaraewr_gem)
SELECT c.enw_chwaraewr FROM "chwaraewr" c LEFT JOIN "chwaraewr_gem" cg ON c.id_chwaraewr = cg.id_chwaraewr WHERE cg.id_gem IS NULL
SELECT g.teitl FROM "gem" g JOIN "chwaraewr_gem" cg ON g.id_gem = cg.id_gem JOIN "chwaraewr" c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.coleg = 'Oklahoma' OR c.coleg = 'Auburn'
SELECT g.teitl FROM "gem" g JOIN "chwaraewr_gem" cg ON g.id_gem = cg.id_gem JOIN "chwaraewr" c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.coleg = 'Oklahoma' OR c.coleg = 'Auburn'
SELECT DISTINCT masnachfraint FROM gem
SELECT DISTINCT masnachfraint FROM gem
SELECT g.teitl FROM "gem" g WHERE g.id_platfform = ( SELECT "safle" FROM "chwaraewr" WHERE "safle" = 'Gard' ) AND g.id_platfform NOT IN ( SELECT g2.id_gem FROM "chwaraewr_gem" cg2 WHERE cg2.id_chwaraewr IN ( SELECT id_chwaraewr FROM "chwaraewr" WHERE "safle" = 'Gard' ) )
SELECT g.teitl FROM "gem" g WHERE g.id_platfform = ( SELECT "safle_lawrlwytho" FROM "platfform" WHERE "enw_platfform" = 'Gard' ) AND g.id_platfform NOT IN ( SELECT g2.id_platfform FROM "chwaraewr_gem" cg JOIN "chwaraewr" c ON cg.id_chwaraewr = c.id_chwaraewr WHERE c.safle = 'Gard' )
SELECT enw, elw_blynyddol_biliwn FROM gwasg ORDER BY elw_blynyddol_biliwn ASC
SELECT enw FROM gwasg ORDER BY elw_blynyddol_biliwn DESC
SELECT enw FROM awdur WHERE id_awdur IN (SELECT id_awdur FROM llyfr WHERE id_gwasg IN (SELECT id_gwasg FROM gwasg WHERE elw_blynyddol_biliwn > 15 OR elw_misol_biliwn > 15000000000))
SELECT enw FROM gwasg WHERE elw_blynyddol_biliwn > 15 OR elw_misol_biliwn > 1
SELECT AVG(elw_blynyddol_biliwn) AS cyfartalog, MAX(elw_blynyddol_biliwn) AS uchaf FROM gwasg
SELECT "gwasg"."elw_blynyddol_biliwn", COUNT("llyfr"."id_llyfr") AS cyfrifol, AVG("llyfr"."elw_blynyddol_biliwn") AS cyfartalog, MAX("llyfr"."elw_blynyddol_biliwn") AS uchaf FROM "gwasg" JOIN "llyfr" ON "gwasg"."id_gwasg" = "llyfr"."id_gwasg" GROUP BY "gwasg"."id_gwasg" ORDER BY cyfartalog DESC
SELECT enw FROM "awdur" WHERE id_awdur = (SELECT id_awdur FROM "llyfr" WHERE id_gwasg = (SELECT id_gwasg FROM "gwasg" ORDER BY elw_misol_biliwn DESC LIMIT 1)) ORDER BY elw_misol_biliwn DESC LIMIT 1
SELECT enw FROM gwasg WHERE elw_misol_biliwn = (SELECT MAX(elw_misol_biliwn) FROM gwasg)
SELECT enw FROM "awdur" ORDER BY "oedran" DESC LIMIT 1
SELECT enw FROM gwasg WHERE elw_misol_biliwn = (SELECT MAX(elw_misol_biliwn) FROM gwasg) UNION SELECT enw FROM gwasg WHERE elw_misol_biliwn = (SELECT MIN(elw_misol_biliwn) FROM gwasg)
SELECT COUNT(*) AS faint FROM "awdur" WHERE "oedran" < 30
SELECT COUNT(*) FROM "awdur" WHERE "oedran" < 30
SELECT "rhyw", AVG("oedran") AS cyfartalog_oedran FROM "awdur" GROUP BY "rhyw"
SELECT rhyw, AVG(oedran) AS oedran_cyfartalog FROM "awdur" GROUP BY rhyw
SELECT rhyw, COUNT(*) AS nifer FROM "awdur" WHERE oedran > 30 GROUP BY rhyw
SELECT COUNT(*) AS faint FROM "awdur" WHERE "oedran" > 30 GROUP BY "rhyw"
SELECT teitl FROM llyfr ORDER BY dyddiad_rhyddhau DESC
SELECT teitl FROM llyfr ORDER BY dyddiad_rhyddhau DESC
SELECT cyfres_lyfrau, COUNT(*) AS nifer_llyfrau FROM llyfr GROUP BY cyfres_lyfrau
SELECT cyfres_lyfrau, COUNT(*) AS faint FROM llyfr GROUP BY cyfres_lyfrau
SELECT l.teitl, l.dyddiad_rhyddhau FROM "llyfr" l JOIN "gwasg" g ON l.id_gwasg = g.id_gwasg ORDER BY l.swm_gwerthiant DESC LIMIT 5
SELECT l.teitl, l.dyddiad_rhyddhau FROM "llyfr" l ORDER BY CAST(l.swm_gwerthiant AS INTEGER) DESC LIMIT 5
SELECT DISTINCT cyfres_lyfrau FROM llyfr WHERE swm_gwerthiant > 1000 OR swm_gwerthiant < 500
SELECT DISTINCT cyfres_lyfrau FROM llyfr WHERE swm_gwerthiant > 1000 OR swm_gwerthiant < 500
SELECT DISTINCT a.enw FROM "awdur" a JOIN "llyfr" l ON a.id_awdur = l.id_awdur WHERE l.cyfres_lyfrau IN ('MM', 'LT')
SELECT DISTINCT a.enw FROM "awdur" a JOIN "llyfr" l ON a.id_awdur = l.id_awdur WHERE l.cyfres_lyfrau IN ('MM', 'LT')
SELECT enw, oedran FROM "awdur" WHERE "id_awdur" NOT IN (SELECT DISTINCT "id_awdur" FROM "llyfr")
SELECT enw FROM "awdur" WHERE "id_awdur" NOT IN (SELECT DISTINCT "id_awdur" FROM "llyfr")
SELECT DISTINCT a.enw FROM "awdur" a JOIN "llyfr" l ON a.id_awdur = l.id_awdur GROUP BY a.id_awdur HAVING COUNT(l.id_llyfr) > 1
SELECT DISTINCT a.enw FROM "awdur" a JOIN "llyfr" l ON a.id_awdur = l.id_awdur GROUP BY a.id_awdur HAVING COUNT(l.id_llyfr) > 1
SELECT l.teitl, a.enw, g.enw FROM llyfr l JOIN awdur a ON l.id_awdur = a.id_awdur JOIN gwasg g ON l.id_gwasg = g.id_gwasg ORDER BY l.swm_gwerthiant DESC LIMIT 3
SELECT l.teitl, a.enw, g.enw FROM llyfr l JOIN awdur a ON l.id_awdur = a.id_awdur JOIN gwasg g ON l.id_gwasg = g.id_gwasg ORDER BY l.swm_gwerthiant DESC LIMIT 3
SELECT gwasg.enw, SUM(llyfr.swm_gwerthiant) AS cyfanswm_gwerthiant FROM llyfr JOIN gwasg ON llyfr.id_gwasg = gwasg.id_gwasg GROUP BY gwasg.id_gwasg
SELECT gwasg.enw, SUM(llyfr.swm_gwerthiant) AS cyfanswm_gwerthiant FROM llyfr JOIN gwasg ON llyfr.id_gwasg = gwasg.id_gwasg GROUP BY gwasg.id_gwasg
SELECT COUNT(*) AS nifer_llyfrau, gwasg.enw FROM llyfr JOIN gwasg ON llyfr.id_gwasg = gwasg.id_gwasg WHERE CAST(llyfr.swm_gwerthiant AS INTEGER) > 1000 GROUP BY gwasg.id_gwasg HAVING COUNT(*) > 1
SELECT g.enw AS gwasg_enw, COUNT(l.id_llyfr) AS nifer_llyfrau FROM "gwasg" g JOIN "llyfr" l ON g.id_gwasg = l.id_gwasg WHERE l.swm_gwerthiant > 1000 GROUP BY g.id_gwasg
SELECT a.enw FROM "awdur" a JOIN "llyfr" l ON a.id_awdur = l.id_awdur WHERE l.swm_gwerthiant = MAX(l.swm_gwerthiant)
SELECT a.enw FROM "awdur" a JOIN "llyfr" l ON a.id_awdur = l.id_awdur WHERE l.swm_gwerthiant = (SELECT MAX(sw) FROM "llyfr" l2 WHERE l2.swm_gwerthiant = l.swm_gwerthiant) ORDER BY l.swm_gwerthiant DESC LIMIT 1
SELECT enw, rhyw FROM awdur WHERE id_awdur = ( SELECT id_awdur FROM llyfr GROUP BY id_awdur ORDER BY swm_gwerthiant DESC LIMIT 1 )
SELECT a.enw, a.rhyw FROM "awdur" a JOIN "llyfr" l ON a.id_awdur = l.id_awdur GROUP BY a.id_awdur ORDER BY SWM_GWERTHIANT DESC LIMIT 1
SELECT DISTINCT a.enw FROM "awdur" a WHERE a.id_awdur NOT IN ( SELECT l.id_awdur FROM "llyfr" l WHERE l.id_gwasg = (SELECT id_gwasg FROM "gwasg" WHERE enw = 'Accor') )
SELECT DISTINCT a.enw FROM "awdur" a WHERE a.id_awdur NOT IN ( SELECT l.id_awdur FROM "llyfr" l WHERE l.id_gwasg = (SELECT id_gwasg FROM "gwasg" WHERE enw = 'Accor') )
SELECT g.enw, g.elw_blynyddol_biliwn FROM gwasg g JOIN llyfr l ON g.id_gwasg = l.id_gwasg GROUP BY g.id_gwasg HAVING COUNT(l.id_llyfr) > 2
SELECT g.enw, g.elw_blynyddol_biliwn FROM "gwasg" g JOIN "llyfr" l ON g.id_gwasg = l.id_gwasg GROUP BY g.id_gwasg HAVING COUNT(l.id_llyfr) > 2
SELECT COUNT(*) AS faint_o_awduron FROM awduron
SELECT enw_awdur FROM awduron
SELECT enw_awdur, manylion_eraill FROM awduron
SELECT manylion_eraill FROM awduron WHERE enw_awdur = 'Addison Denesik'
SELECT COUNT(*) FROM dogfennau
SELECT a.enw_awdur FROM "dogfennau" d JOIN "awduron" a ON d.enw_awdur = a.enw_awdur WHERE d.id_dogfen = 4
SELECT enw_awdur FROM dogfennau WHERE enw_dogfen = 'Teithio i Frasil'
SELECT COUNT(*) AS faint_o_dogfennau FROM dogfennau WHERE enw_awdur = 'Era Kerluke'
SELECT "enw_dogfen", "disgrifiad_dogfen" FROM "dogfennau"
SELECT d.id_dogfen, d.enw_dogfen FROM "dogfennau" d JOIN "awduron" a ON d.enw_awdur = a.enw_awdur WHERE a.enw_awdur = 'Bianka Cummings'
SELECT a.enw_awdur, a.manylion_eraill FROM "awduron" a JOIN "dogfennau" d ON a.enw_awdur = d.enw_awdur WHERE d.enw_dogfen = 'Teithio i Tsieina'
SELECT a.enw_awdur, COUNT(d.id_dogfen) AS nifer_dogfennau FROM awduron a JOIN dogfennau d ON a.enw_awdur = d.enw_awdur GROUP BY a.enw_awdur
SELECT enw_awdur, COUNT(*) AS nifer_dogfennau FROM dogfennau GROUP BY enw_awdur ORDER BY nifer_dogfennau DESC LIMIT 1
SELECT DISTINCT enw_awdur FROM dogfennau GROUP BY enw_awdur HAVING COUNT(*) >= 2
SELECT COUNT(*) FROM "prosesau_busnes"
SELECT id_proses, enw_proses, disgrifiad_proses FROM "prosesau_busnes" WHERE id_proses = 9 ORDER BY id_proses_nesaf LIMIT 1
SELECT enw_proses FROM prosesau_busnes WHERE id_proses = 9 AND id_proses_nesaf = 1 ORDER BY id_proses_nesaf ASC LIMIT 1
SELECT COUNT(*) FROM "canlyniadau_proses"
SELECT cod_canlyniad_proses, disgrifiad_canlyniad_proses FROM canlyniadau_proses
SELECT "disgrifiad_canlyniad_proses" FROM "canlyniadau_proses" WHERE "cod_canlyniad_proses" = 'gweithio'
SELECT COUNT(DISTINCT cod_statws_proses) FROM "prosesau_dogfennau"
SELECT cod_statws_proses, disgrifiad_statws_proses FROM statws_proses
SELECT disgrifiad_statws_proses FROM statws_proses WHERE cod_statws_proses = 'ct'
SELECT COUNT(*) FROM staff
SELECT id_staff, manylion_eraill FROM staff
SELECT * FROM staff WHERE id_staff = 100
SELECT COUNT(DISTINCT cod_rol_staff) FROM staff_mewn_prosesau
SELECT cod_rol_staff, disgrifiad_rol_staff FROM "rolau_staff_cyfeirio"
SELECT "disgrifiad_rol_staff" FROM "rolau_staff_cyfeirio" WHERE "cod_rol_staff" = 'HR'
SELECT COUNT(*) FROM dogfennau d WHERE d.id_dogfen IN (SELECT id_dogfen FROM prosesau_dogfennau)
SELECT DISTINCT id_proses FROM prosesau_dogfennau
SELECT id_dogfen FROM dogfennau WHERE id_dogfen NOT IN (SELECT DISTINCT id_dogfen FROM prosesau_dogfennau)
SELECT DISTINCT p.id_proses FROM prosesau_busnes p LEFT JOIN prosesau_dogfennau pd ON p.id_proses = pd.id_proses WHERE pd.id_dogfen IS NULL
SELECT p.disgrifiad_canlyniad_proses, s.disgrifiad_statws_proses FROM "prosesau_dogfennau" pd JOIN "canlyniadau_proses" p ON pd."cod_canlyniad_proses" = p."cod_canlyniad_proses" JOIN "statws_proses" s ON pd."cod_statws_proses" = s."cod_statws_proses" WHERE pd."id_dogfen" = 0
SELECT "enw_proses" FROM "prosesau_busnes" WHERE "id_dogfen" IN (SELECT "id_dogfen" FROM "dogfennau" WHERE "enw_dogfen" = 'Teithio i Frasil')
SELECT p.id_proses, COUNT(d.id_dogfen) AS nifer_dogfennau FROM prosesau_busnes p LEFT JOIN prosesau_dogfennau pd ON p.id_proses = pd.id_proses LEFT JOIN dogfennau d ON pd.id_dogfen = d.id_dogfen GROUP BY p.id_proses
SELECT COUNT(*) AS faint_o_staff FROM staff_mewn_prosesau WHERE id_dogfen = 0 AND id_proses = 9
SELECT s.id_staff, COUNT(pd.id_dogfen) AS nifer_prosesau FROM staff s JOIN staff_mewn_prosesau smp ON s.id_staff = smp.id_staff JOIN prosesau_dogfennau pd ON smp.id_dogfen = pd.id_dogfen GROUP BY s.id_staff
SELECT r.disgrifiad_rol_staff, COUNT(DISTINCT s.id_dogfen) AS nifer_prosesau FROM staff_mewn_prosesau s JOIN rolau_staff_cyfeirio r ON s.cod_rol_staff = r.cod_rol_staff GROUP BY r.disgrifiad_rol_staff
SELECT COUNT(DISTINCT s2.cod_rol_staff) AS nifer_rolau FROM staff s2 JOIN staff_mewn_prosesau smp ON s2.id_staff = smp.id_staff WHERE s2.id_staff = 3
SELECT COUNT(*) AS faint_o_asiantaethau FROM "asiantaethau"
SELECT COUNT(*) FROM "asiantaethau"
SELECT id_asiantaeth, manylion_asiantaeth FROM "asiantaethau"
SELECT id_asiantaeth, manylion_asiantaeth FROM "asiantaethau"
SELECT COUNT(*) AS nifer_cleientiaid FROM cleientiaid
SELECT COUNT(*) AS faint_o_gleientiaid FROM cleientiaid
SELECT id_cleient, * FROM cleientiaid
SELECT id_cleient, id_asiantaeth, cod_sic, manylion_cleient FROM cleientiaid
SELECT "asiantaethau"."id_asiantaeth", COUNT("cleientiaid"."id_cleient") AS nifer_cleientiaid FROM "asiantaethau" LEFT JOIN "cleientiaid" ON "asiantaethau"."id_asiantaeth" = "cleientiaid"."id_asiantaeth" GROUP BY "asiantaethau"."id_asiantaeth"
SELECT "asiantaethau"."id_asiantaeth", COUNT("cleientiaid"."id_cleient") AS "nifer_cleientiaid" FROM "asiantaethau" LEFT JOIN "cleientiaid" ON "asiantaethau"."id_asiantaeth" = "cleientiaid"."id_asiantaeth" GROUP BY "asiantaethau"."id_asiantaeth" ORDER BY "nifer_cleientiaid" ASC
SELECT "id_asiantaeth", "manylion_asiantaeth" FROM "asiantaethau" ORDER BY (SELECT COUNT(*) FROM "cleientiaid" WHERE "cleientiaid"."id_asiantaeth" = "asiantaethau"."id_asiantaeth") DESC LIMIT 1
SELECT "id_asiantaeth", "manylion_asiantaeth" FROM "asiantaethau" ORDER BY (SELECT COUNT(*) FROM "cleientiaid" WHERE "cleientiaid"."id_asiantaeth" = "asiantaethau"."id_asiantaeth") DESC LIMIT 1
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM "asiantaethau" a WHERE a.id_asiantaeth IN ( SELECT id_asiantaeth FROM "cleientiaid" GROUP BY id_asiantaeth HAVING COUNT(*) >= 2 )
SELECT "id_asiantaeth", "manylion_asiantaeth" FROM "asiantaethau" WHERE "id_asiantaeth" IN ( SELECT "id_asiantaeth" FROM "cleientiaid" GROUP BY "id_asiantaeth" HAVING COUNT(*) >= 2 )
SELECT a.manylion_asiantaeth FROM "asiantaethau" a JOIN "cleientiaid" c ON a.id_asiantaeth = c.id_asiantaeth WHERE c.cod_sic = 'Mac'
SELECT a.manylion_asiantaeth FROM "asiantaethau" a JOIN "cleientiaid" c ON a.id_asiantaeth = c.id_asiantaeth WHERE c.cod_sic = 'Mac'
SELECT c.id_cleient, c.manylion_cleient, a.manylion_asiantaeth FROM cleientiaid c JOIN asiantaethau a ON c.id_asiantaeth = a.id_asiantaeth
SELECT c.id_cleient, c.cod_sic, c.manylion_cleient, a.manylion_asiantaeth FROM cleientiaid c JOIN asiantaethau a ON c.id_asiantaeth = a.id_asiantaeth
SELECT cod_sic, COUNT(*) AS nifer_cleientiaid FROM cleientiaid GROUP BY cod_sic
SELECT cod_sic, COUNT(*) AS nifer_cleientiaid FROM cleientiaid GROUP BY cod_sic
SELECT id_cleient, * FROM cleientiaid WHERE cod_sic = 'Gwael'
SELECT id_cleient, cod_sic FROM cleientiaid WHERE cod_sic = 'Gwael'
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM "asiantaethau" a WHERE EXISTS ( SELECT 1 FROM "cleientiaid" c WHERE c.id_asiantaeth = a.id_asiantaeth )
SELECT a.id_asiantaeth, a.manylion_asiantaeth FROM "asiantaethau" a JOIN "cleientiaid" c ON a.id_asiantaeth = c.id_asiantaeth GROUP BY a.id_asiantaeth
SELECT DISTINCT a.id_asiantaeth FROM "asiantaethau" a WHERE a.id_asiantaeth NOT IN (SELECT id_asiantaeth FROM "cleientiaid")
SELECT "id_asiantaeth" FROM "asiantaethau" WHERE "id_asiantaeth" NOT IN (SELECT DISTINCT "id_asiantaeth" FROM "cleientiaid")
SELECT COUNT(*) AS faint_o_anfonebau FROM anfonebau
SELECT COUNT(*) AS nifer_anfonebau FROM anfonebau
SELECT a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb FROM "anfonebau" a JOIN "cleientiaid" c ON a.id_cleient = c.id_cleient
SELECT id_anfoneb, statws_anfoneb, manylion_anfoneb FROM anfonebau
SELECT c.id_cleient, COUNT(a.id_anfoneb) AS nifer_anfonebau FROM cleientiaid c LEFT JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient
SELECT id_cleient, COUNT(*) AS nifer_anfonebau FROM anfonebau GROUP BY id_cleient
SELECT c.id_cleient, c.manylion_cleient FROM cleientiaid c JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient ORDER BY COUNT(a.id_anfoneb) DESC LIMIT 1
SELECT c.id_cleient, c.manylion_cleient, COUNT(a.id_anfoneb) AS nifer_anfonebau FROM cleientiaid c JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient, c.manylion_cleient ORDER BY nifer_anfonebau DESC LIMIT 1
SELECT c.id_cleient FROM cleientiaid c JOIN anfonebau a ON c.id_cleient = a.id_cleient GROUP BY c.id_cleient HAVING COUNT(a.id_anfoneb) >= 2
SELECT id_cleient FROM anfonebau GROUP BY id_cleient HAVING COUNT(*) >= 2
SELECT statws_anfoneb, manylion_anfoneb, COUNT(*) AS nifer_anfonebau FROM anfonebau GROUP BY statws_anfoneb
SELECT statws_anfoneb, COUNT(*) AS nifer_anfonebau FROM anfonebau GROUP BY statws_anfoneb
SELECT statws_anfoneb, manylion_anfoneb FROM anfonebau ORDER BY manylion_anfoneb DESC LIMIT 1
SELECT statws_anfoneb, manylion_anfoneb FROM anfonebau ORDER BY manylion_anfoneb DESC LIMIT 1
SELECT a.statws_anfoneb, a.manylion_anfoneb, c.cod_sic, c.manylion_cleient, asiantaethau.manylion_asiantaeth FROM "anfonebau" a JOIN "cleientiaid" c ON a.id_cleient = c.id_cleient JOIN "asiantaethau" asiantaethau ON c.id_asiantaeth = asiantaethau.id_asiantaeth
SELECT a.statws_anfoneb, a.manylion_anfoneb, c.cod_sic, c.manylion_cleient, a.id_anfoneb, a.id_cleient, a.id_asiantaeth, a.id_asiantaeth, a.id_asiantaeth, a.id_asiantaeth FROM "anfonebau" a JOIN "cleientiaid" c ON a.id_cleient = c.id_cleient JOIN "asiantaethau" a2 ON a.id_asiantaeth = a2.id_asiantaeth
SELECT "pwrpas_cyfarfod" AS "god", "math_cyfarfod" AS "manylion", "math_cyfarfod" AS "mathau" FROM "cyfarfodydd"
SELECT math_cyfarfod, manylion_eraill FROM cyfarfodydd
SELECT canlyniad_cyfarfod, pwrpas_cyfarfod FROM cyfarfodydd
SELECT canlyniad_cyfarfod, pwrpas_cyfarfod FROM cyfarfodydd
SELECT t.id_taliad, t.manylion_taliad FROM taliadau t JOIN anfonebau a ON t.id_anfoneb = a.id_anfoneb WHERE a.statws_anfoneb = 'Gweithio'
SELECT t.id_taliad, t.manylion_taliad FROM taliadau t JOIN anfonebau a ON t.id_anfoneb = a.id_anfoneb WHERE a.statws_anfoneb = 'Gweithio'
SELECT a.id_anfoneb, a.statws_anfoneb FROM "anfonebau" a LEFT JOIN "taliadau" t ON a.id_anfoneb = t.id_anfoneb WHERE t.id_taliad IS NULL
SELECT a.id_anfoneb, a.statws_anfoneb FROM "anfonebau" a LEFT JOIN "taliadau" t ON a.id_anfoneb = t.id_anfoneb WHERE t.id_taliad IS NULL
SELECT COUNT(*) AS faint_o_daliadau FROM taliadau
SELECT COUNT(*) AS nifer_taliadau FROM taliadau
SELECT t.id_taliad, a.id_anfoneb, t.manylion_taliad FROM taliadau t JOIN anfonebau a ON t.id_anfoneb = a.id_anfoneb
SELECT t.id_taliad, a.id_anfoneb, t.manylion_taliad FROM taliadau t JOIN anfonebau a ON t.id_anfoneb = a.id_anfoneb
SELECT DISTINCT a.id_anfoneb, a.statws_anfoneb FROM "anfonebau" a JOIN "taliadau" t ON a.id_anfoneb = t.id_anfoneb
SELECT DISTINCT a.id_anfoneb, a.statws_anfoneb FROM "anfonebau" a JOIN "taliadau" t ON a.id_anfoneb = t.id_anfoneb
SELECT a.id_anfoneb, COUNT(t.id_taliad) AS nifer_taliadau FROM "anfonebau" a LEFT JOIN "taliadau" t ON a.id_anfoneb = t.id_anfoneb GROUP BY a.id_anfoneb
SELECT COUNT(*) AS faint, t.id_anfoneb FROM taliadau t GROUP BY t.id_anfoneb
SELECT a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb FROM "anfonebau" a JOIN "taliadau" t ON a.id_anfoneb = t.id_anfoneb GROUP BY a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb ORDER BY COUNT(t.id_taliad) DESC LIMIT 1
SELECT a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb, COUNT(t.id_taliad) AS nifer_taliadau FROM "anfonebau" a LEFT JOIN "taliadau" t ON a.id_anfoneb = t.id_anfoneb GROUP BY a.id_anfoneb, a.statws_anfoneb, a.manylion_anfoneb ORDER BY nifer_taliadau DESC LIMIT 1
SELECT COUNT(*) AS faint_o_staff FROM staff
SELECT COUNT(*) FROM staff
SELECT "asiantaethau"."id_asiantaeth", COUNT("staff"."id_staff") AS nifer_staff FROM "asiantaethau" LEFT JOIN "staff" ON "asiantaethau"."id_asiantaeth" = "staff"."id_asiantaeth" GROUP BY "asiantaethau"."id_asiantaeth"
SELECT "asiantaethau"."id_asiantaeth", COUNT("staff"."id_staff") AS nifer_staff FROM "asiantaethau" LEFT JOIN "staff" ON "asiantaethau"."id_asiantaeth" = "staff"."id_asiantaeth" GROUP BY "asiantaethau"."id_asiantaeth"
SELECT "id_asiantaeth", "manylion_asiantaeth" FROM "asiantaethau" WHERE "id_asiantaeth" IN (SELECT "id_asiantaeth" FROM "staff" GROUP BY "id_asiantaeth" ORDER BY COUNT(*) DESC LIMIT 1)
SELECT "id_asiantaeth", "manylion_asiantaeth" FROM "asiantaethau" WHERE "id_asiantaeth" IN (SELECT "id_asiantaeth" FROM "staff" GROUP BY "id_asiantaeth" ORDER BY COUNT(*) DESC LIMIT 1)
SELECT canlyniad_cyfarfod, COUNT(*) AS nifer_cyfarfodydd FROM cyfarfodydd GROUP BY canlyniad_cyfarfod
SELECT COUNT(*) AS faint_cyfarfodydd, canlyniad_cyfarfod FROM cyfarfodydd GROUP BY canlyniad_cyfarfod
SELECT c.id_cleient, COUNT(c.id_cyfarfod) AS nifer_cyfarfodydd FROM cleientiaid c JOIN cyfarfodydd cf ON c.id_cleient = cf.id_cleient GROUP BY c.id_cleient
SELECT COUNT(*) AS faint_cyfarfodydd, c.id_cleient FROM cyfarfodydd c GROUP BY c.id_cleient
SELECT "math_cyfarfod", COUNT(*) AS nifer_cyfarfodydd FROM "cyfarfodydd" GROUP BY "math_cyfarfod"
SELECT math_cyfarfod, COUNT(*) AS cyfrif FROM cyfarfodydd GROUP BY math_cyfarfod
SELECT c.id_cyfarfod, c.canlyniad_cyfarfod, c.math_cyfarfod, cl.cod_sic, cl.manylion_cleient FROM cyfarfodydd c JOIN cleientiaid cl ON c.id_cleient = cl.id_cleient
SELECT c.id_cyfarfod, c.canlyniad_cyfarfod, c.math_cyfarfod, cl.cod_sic, cl.manylion_cleient FROM cyfarfodydd c JOIN cleientiaid cl ON c.id_cleient = cl.id_cleient
SELECT c.id_cyfarfod, COUNT(DISTINCT s.id_staff) AS nifer_staff FROM cyfarfodydd c JOIN staff_mewn_cyfarfodydd smc ON c.id_cyfarfod = smc.id_cyfarfod JOIN staff s ON smc.id_staff = s.id_staff GROUP BY c.id_cyfarfod
SELECT COUNT(*) AS nifer_staff, cyfarfodydd.id_cyfarfod FROM cyfarfodydd JOIN staff_mewn_cyfarfodydd ON cyfarfodydd.id_cyfarfod = staff_mewn_cyfarfodydd.id_cyfarfod GROUP BY cyfarfodydd.id_cyfarfod
SELECT s.id_staff, COUNT(c.id_cyfarfod) AS nifer_cyfarfodydd FROM staff s JOIN staff_mewn_cyfarfodydd smc ON s.id_staff = smc.id_staff JOIN cyfarfodydd c ON smc.id_cyfarfod = c.id_cyfarfod WHERE c.biladwy_ie_na = 0 GROUP BY s.id_staff ORDER BY nifer_cyfarfodydd ASC LIMIT 1
SELECT s.id_staff FROM staff s JOIN staff_mewn_cyfarfodydd smc ON s.id_staff = smc.id_staff JOIN cyfarfodydd c ON smc.id_cyfarfod = c.id_cyfarfod GROUP BY s.id_staff HAVING COUNT(*) > 0 ORDER BY COUNT(*) ASC LIMIT 1
SELECT COUNT(DISTINCT s.id_staff) AS nifer_staff FROM staff_mewn_cyfarfodydd s
SELECT COUNT(DISTINCT s.id_staff) AS nifer_staff FROM staff_mewn_cyfarfodydd s
SELECT COUNT(*) AS faint_staff FROM staff WHERE id_staff NOT IN ( SELECT DISTINCT id_staff FROM staff_mewn_cyfarfodydd )
SELECT COUNT(*) AS nifer_staff FROM staff WHERE id_staff NOT IN ( SELECT DISTINCT staff.id_staff FROM staff_mewn_cyfarfodydd )
SELECT c.id_cleient, c.cod_sic, c.manylion_cleient FROM cleientiaid c WHERE c.id_cleient IN ( SELECT DISTINCT id_cleient FROM cyfarfodydd ) UNION SELECT c.id_cleient, c.cod_sic, c.manylion_cleient FROM cleientiaid c WHERE c.id_cleient IN ( SELECT DISTINCT id_cleient FROM anfonebau )
SELECT DISTINCT c.id_cleient, c.cod_sic, c.manylion_cleient FROM cleientiaid c WHERE c.id_cleient IN ( SELECT id_cleient FROM cyfarfodydd ) UNION SELECT DISTINCT c.id_cleient, c.cod_sic, c.manylion_cleient FROM cleientiaid c WHERE c.id_cleient IN ( SELECT id_cleient FROM anfonebau )
SELECT s.id_staff, s.manylion_staff FROM staff s JOIN staff_mewn_cyfarfodydd smc ON s.id_staff = smc.id_staff JOIN cyfarfodydd c ON smc.id_cyfarfod = c.id_cyfarfod GROUP BY s.id_staff HAVING COUNT(c.id_cyfarfod) >= 1 AND s.manylion_staff LIKE '%s%'
SELECT s.id_staff, s.manylion_staff FROM staff s JOIN staff_mewn_cyfarfodydd smc ON s.id_staff = smc.id_staff JOIN cyfarfodydd c ON smc.id_cyfarfod = c.id_cyfarfod GROUP BY s.id_staff HAVING COUNT(c.id_cyfarfod) >= 1 AND s.manylion_staff LIKE '%s%'
SELECT c.id_cleient, c.cod_sic, a.id_asiantaeth FROM cleientiaid c JOIN anfonebau a ON c.id_cleient = a.id_cleient JOIN cyfarfodydd cy ON c.id_cleient = cy.id_cleient GROUP BY c.id_cleient, a.id_asiantaeth HAVING COUNT(*) >= 1
SELECT c.id_cleient, c.cod_sic, a.id_asiantaeth FROM cleientiaid c JOIN anfonebau a ON c.id_cleient = a.id_cleient JOIN cyfarfodydd f ON c.id_cleient = f.id_cleient WHERE a.id_anfoneb IS NOT NULL AND f.id_cyfarfod IS NOT NULL GROUP BY c.id_cleient, c.cod_sic, a.id_asiantaeth HAVING COUNT(f.id_cyfarfod) = 1
SELECT c.dyddiad_ac_amser_dechrau, c.dyddiad_ac_amser_gorffen, c.pwrpas_cyfarfod, cl.cod_sic, cl.manylion_cleient, s.manylion_staff FROM cyfarfodydd c JOIN staff_mewn_cyfarfodydd smc ON c.id_cyfarfod = smc.id_cyfarfod JOIN staff s ON smc.id_staff = s.id_staff JOIN cleientiaid cl ON c.id_cleient = cl.id_cleient
SELECT c.dyddiad_ac_amser_dechrau, c.dyddiad_ac_amser_gorffen, cl.cod_sic, cl.manylion_cleient, s.manylion_staff FROM cyfarfodydd c JOIN staff_mewn_cyfarfodydd smc ON c.id_cyfarfod = smc.id_cyfarfod JOIN staff s ON smc.id_staff = s.id_staff JOIN cleientiaid cl ON c.id_cleient = cl.id_cleient
