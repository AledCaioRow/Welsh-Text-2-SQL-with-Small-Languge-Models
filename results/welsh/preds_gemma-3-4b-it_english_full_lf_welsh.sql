SELECT sum(glybiad) FROM chwaraewr
SELECT count(*) FROM clwb
SELECT enw , gwneuthurwr FROM clwb WHERE gwneuthurwr = 'esgynnol yr wyddor'
SELECT enw FROM clwb WHERE rheolwr = "yr wyddor"
SELECT rheolwr , capten FROM clwb
SELECT rheolwr , capten FROM clwb
SELECT enw FROM clwb WHERE gwneuthurwr != 'Nike'
SELECT enw FROM clwb WHERE rheolwr != 'Nike'
SELECT enw FROM chwaraewr ORDER BY nifer_buddugoliaethau DESC
SELECT enw , gwlad FROM chwaraewr ORDER BY nifer_buddugoliaethau DESC
SELECT enw FROM chwaraewr ORDER BY enillion DESC LIMIT 1
SELECT enw FROM chwaraewr ORDER BY enillion DESC LIMIT 1
SELECT gwlad FROM chwaraewr WHERE enillion > 1200000
SELECT gwlad FROM chwaraewr WHERE enillion > 1200000
SELECT gwlad FROM chwaraewr WHERE enillion > 2 AND nifer_buddugoliaethau > 2
SELECT gwlad FROM chwaraewr WHERE nifer_buddugoliaethau = (SELECT max(nifer_buddugoliaethau) FROM chwaraewr)
SELECT T2.enw , T1.enw FROM chwaraewr AS T1 JOIN clwb AS T2 ON T1.id_clwb = T2.id_clwb
SELECT T1.enw , T2.enw FROM chwaraewr AS T1 JOIN clwb AS T2 ON T1.id_clwb = T2.id_clwb
SELECT T2.enw FROM chwaraewr AS T1 JOIN clwb AS T2 ON T1.id_clwb = T2.id_clwb WHERE T1.nifer_buddugoliaethau > 2
SELECT T1.enw FROM clwb AS T1 JOIN chwaraewr AS T2 ON T1.id_clwb = T2.id_clwb WHERE T2.nifer_buddugoliaethau > 2
SELECT T2.enw FROM clwb AS T1 JOIN chwaraewr AS T2 ON T1.id_clwb = T2.id_clwb WHERE T1.rheolwr = "Sam Allardyce"
SELECT T2.enw FROM clwb AS T1 JOIN chwaraewr AS T2 ON T1.id_clwb = T2.id_clwb WHERE T1.capten = 'Sam Allardyce'
SELECT T1.enw , T2.enillion FROM clwb AS T1 JOIN chwaraewr AS T2 ON T1.id_clwb = T2.id_clwb GROUP BY T2.enillion
SELECT T2.enw FROM chwaraewr AS T1 JOIN clwb AS T2 ON T1.id_clwb = T2.id_clwb GROUP BY T1.id_clwb ORDER BY sum(T1.enillion) DESC LIMIT 1
SELECT gwneuthurwr , COUNT(*) FROM clwb GROUP BY gwneuthurwr
SELECT count(*) , gwneuthurwr FROM clwb GROUP BY gwneuthurwr
SELECT gwneuthurwr FROM clwb GROUP BY gwneuthurwr ORDER BY cnt DESC LIMIT 1
SELECT gwneuthurwr FROM clwb GROUP BY gwneuthurwr ORDER BY cnt SELECT gwneuthurwr FROM clwb GROUP BY gwneuthurwr ORDER BY count(*) DESC LIMIT 1
SELECT gwneuthurwr FROM clwb GROUP BY gwneuthurwr HAVING count(*) > 1
SELECT gwneuthurwr FROM clwb GROUP BY gwneuthurwr HAVING count(*) > 1
SELECT gwlad FROM chwaraewr GROUP BY gwlad HAVING count(*) > 1
SELECT gwlad FROM chwaraewr GROUP BY gwlad HAVING count(*) > 1
SELECT enw FROM clwb WHERE id_clwb NOT IN (SELECT id_clwb FROM chwaraewr)
SELECT enw FROM clwb WHERE id_clwb NOT IN (SELECT id_clwb FROM chwaraewr)
SELECT gwlad FROM chwaraewr WHERE enillion > 1400000 INTERSECT SELECT gwlad FROM chwaraewr WHERE enillion < 1100000
SELECT gwlad FROM chwaraewr WHERE enillion > 1400000 INTERSECT SELECT gwlad FROM chwaraewr WHERE enillion < 1100000
SELECT count(DISTINCT gwlad) FROM chwaraewr
SELECT count(DISTINCT gwlad) FROM chwaraewr
SELECT enillion FROM chwaraewr WHERE gwlad = "Awstralia" OR gwlad = "Zimbabwe"
SELECT enillion FROM chwaraewr WHERE gwlad = 'Awstralia' OR gwlad = 'Zimbabwe'
SELECT T1.id_cwsmer , T1.enw_cyntaf_cwsmer , T1.cyfenw_cwsmer FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer HAVING count(*) > 2 INTERSECT SELECT T1.id_cwsmer , T1.enw_cyntaf_cwsmer , T1.cyfenw_cwsmer FROM cwsmeriaid AS T1 JOIN dulliau_talu_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer HAVING count(*) > 2
SELECT T1.id_cwsmer , T1.enw_cyntaf_cwsmer , T1.cyfenw FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer = T2.id_cwsmer JOIN eitemau_archeb AS T3 ON T2.id_archeb = T3.id_archeb GROUP BY T1.id_cwsmer HAVING count(*) > 2 INTERSECT SELECT T1.id_cwsmer , T1.enw_cyntaf_cwsmer , T1.cyfenw FROM cwsmeriaid AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer HAVING count(*) >= 3
SELECT T1.id_archeb , T1.cod_statws_archeb , count(*) FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb GROUP BY T1.id_archeb HAVING count(*) > 0
SELECT count(*) , id_archeb , cod_statws_archeb FROM eitemau_archeb GROUP BY id_archeb , cod_statws_archeb
SELECT T1.dyddiad_gosod_archeb FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb GROUP BY T1.id_archeb HAVING count(*) > 1
SELECT dyddiad_gosod_archeb , dyddiad_llwyth FROM archebion AS T1 JOIN eitemau_llwyth AS T2 ON T1.id_archeb = T2.id_archeb GROUP BY T1.id_archeb HAVING count(*) > 1
SELECT enw_cyntaf_cwsmer , llythyren_ganol_cwsmer , cyfenw_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion)
SELECT enw_cyntaf_cwsmer , cyfenw_cwsmer , llythyren_ganol_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion)
SELECT T1.id_cynnyrch , T1.enw_cynnyrch , T1.pris_cynnyrch , T1.lliw_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch GROUP BY T1.id_cynnyrch HAVING count(*) >= 2
SELECT id_cynnyrch , enw_cynnyrch , pris_cynnyrch , lliw_cynnyrch FROM cynhyrchion GROUP BY id_cynnyrch HAVING count(*) < 2
SELECT T1.id_archeb , T1.dyddiad_gosod_archeb FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb GROUP BY T1.id_archeb HAVING count(*) >= 2
SELECT id_archeb , dyddiad_gosod_archeb FROM archebion GROUP BY id_archeb HAVING count(*) >= 2
SELECT T1.id_cynnyrch , T1.enw_cynnyrch , T1.pris_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch GROUP BY T1.id_cynnyrch ORDER BY sum(T2.cod_statws_eitem_archeb = 'Rest') DESC LIMIT 1
SELECT T1.id_cynnyrch , T1.enw_cynnyrch , T1.pris_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch ORDER BY T2.cod_statws_eitem_archeb = 'G' LIMIT 1
SELECT T1.id_archeb , sum(T2.pris_cynnyrch) FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb GROUP BY T1.id_archeb ORDER BY sum(T2.pris_cynnyrch) DESC LIMIT 1
SELECT T1.id_archeb , sum(T2.pris_cynnyrch) FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb GROUP BY T1.id_archeb ORDER BY sum(T2.pris_cynnyrch) LIMIT 1
SELECT cod_dull_talu FROM dulliau_talu_cwsmer GROUP BY cod_dull_talu ORDER BY count(*) DESC LIMIT 1
SELECT cod_dull_talu FROM dulliau_talu_cwsmer GROUP BY cod_dull_talu ORDER BY count(*) DESC LIMIT 1
SELECT enw_cynnyrch , COUNT(*) FROM cynhyrchion JOIN dulliau_talu_cwsmer ON cynhyrchion.id_cynnyrch = dulliau_talu_cwsmer.id_cynnyrch GROUP BY enw_cynnyrch
SELECT T1.enw_cynnyrch FROM cynhyrchion AS T1 JOIN dulliau_talu_cwsmer AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch
SELECT id_cwsmer FROM archebion
SELECT max(dyddiad_gosod_archeb) FROM archebion
SELECT T1.enw_cyntaf_cwsmer , T1.llythyren_ganol_cwsmer , T1.cyfenw_cwsmer , T2.cod_dull_talu FROM cwsmeriaid AS T1 JOIN dulliau_talu_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer
SELECT enw_cyntaf_cwsmer , llythyren_ganol_cwsmer , cyfenw_cwsmer , cod_dull_talu FROM cwsmeriaid AS T1 JOIN dulliau_talu_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer
SELECT cod_statws_anfoneb , dyddiad_anfoneb FROM anfonebau UNION SELECT cod_statws_llwyth , dyddiad_llwyth FROM llwythi
SELECT cod_statws_anfoneb , dyddiad_anfoneb FROM anfonebau
SELECT T1.enw_cynnyrch , T2.dyddiad_llwyth FROM cynhyrchion AS T1 JOIN eitemau_llwyth AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch JOIN llwythi AS T3 ON T2.id_llwyth = T3.id_llwyth
SELECT T1.enw_cynnyrch , T2.dyddiad_llwyth FROM cynhyrchion AS T1 JOIN eitemau_llwyth AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch JOIN archebion AS T3 ON T2.id_llwyth = T3.id_llwyth WHERE T3.cod_statws_archeb = 'Cludwyd'
SELECT cod_statws_eitem_archeb , rhif_olrhain_llwyth FROM eitemau_llwyth AS T1 JOIN llwythi AS T2 ON T1.id_llwyth = T2.id_llwyth WHERE T1.cod_statws_eitem_archeb = 'Cludiant'
SELECT T1.cod_statws_eitem_archeb , T2.rhif_olrhain_llwyth FROM eitemau_archeb AS T1 JOIN llwythi AS T2 ON T1.id_archeb = T2.id_archeb WHERE T1.cod_statws_eitem_archeb = 'Cludiant'
SELECT T1.enw_cynnyrch , T1.lliw_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch WHERE T2.cod_statws_eitem_archeb = 'Cludwyd'
SELECT enw_cynnyrch , lliw_cynnyrch FROM cynhyrchion WHERE maint_cynnyrch = 'Cludwyd'
SELECT T1.enw_cynnyrch , T1.disgrifiad_cynnyrch FROM cynhyrchion AS T1 JOIN dulliau_talu_cwsmer AS T2 ON T2.id_cwsmer = T1.id_cynnyrch WHERE T2.enw_mewngofnodi = 'Benyw'
SELECT T1.enw_cynnyrch , T1.pris_cynnyrch , T1.disgrifiad_cynnyrch FROM cynhyrchion AS T1 JOIN dulliau_talu_cwsmer AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch WHERE T2.enw_cyntaf_cwsmer = 'Benyw'
SELECT cod_statws_anfoneb FROM anfonebau WHERE id_archeb NOT IN (SELECT id_archeb FROM llwythi)
SELECT cod_statws_anfoneb FROM anfonebau WHERE id_llwyth NOT IN (SELECT id_llwyth FROM eitemau_llwyth)
SELECT T1.id_archeb , T1.dyddiad_llwyth , SUM(T2.pris_cynnyrch) FROM archebion AS T1 JOIN eitemau_llwyth AS T2 ON T1.id_archeb = T2.id_llwyth GROUP BY T1.id_archeb
SELECT id_archeb , dyddiad_llwyth , SUM(pris_cynnyrch) FROM eitemau_llwyth AS T1 JOIN cynhyrchion AS T2 ON T1.id_eitem_archeb = T2.id_cynnyrch GROUP BY id_archeb
SELECT count(DISTINCT id_cwsmer) FROM archebion
SELECT count(DISTINCT id_cwsmer) FROM archebion
SELECT cod_statws_eitem_archeb FROM eitemau_archeb
SELECT cod_statws_eitem_archeb FROM eitemau_archeb
SELECT DISTINCT cod_dull_talu FROM dulliau_talu_cwsmer
SELECT count(DISTINCT cod_dull_talu) FROM dulliau_talu_cwsmer
SELECT enw_mewngofnodi , cyfrinair_mewngofnodi FROM cwsmeriaid WHERE rhif_ffon LIKE '+12'
SELECT enw_mewngofnodi , cyfrinair_mewngofnodi FROM cwsmeriaid WHERE rhif_ffon LIKE '+12%'
SELECT maint_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE '%Dell%'
SELECT maint_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE '%Dell%'
SELECT enw_cynnyrch , pris_cynnyrch , maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT max(pris_cynnyrch) FROM cynhyrchion)
SELECT enw_cynnyrch , pris_cynnyrch , maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT avg(pris_cynnyrch) FROM cynhyrchion)
SELECT count(*) FROM cynhyrchion WHERE id_cynnyrch NOT IN ( SELECT id_cynnyrch FROM eitemau_llwyth )
SELECT count(*) FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT id_cynnyrch FROM eitemau_archeb)
SELECT id_cwsmer FROM cwsmeriaid EXCEPT SELECT id_cwsmer FROM dulliau_talu_cwsmer
SELECT id_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM dulliau_talu_cwsmer)
SELECT cod_statws_archeb , dyddiad_gosod_archeb FROM archebion
SELECT cod_statws_archeb , dyddiad_gosod_archeb FROM archebion
SELECT cyfeiriad_e_bost , tref_dinas , sir FROM cwsmeriaid WHERE gwlad = 'USA'
SELECT cyfeiriad_e_bost , tref_dinas , sir FROM cwsmeriaid WHERE gwlad = 'Unol Daleithiau America'
SELECT enw_cyntaf_cwsmer , enw_cynnyrch FROM cwsmeriaid AS T1 JOIN dulliau_talu_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer JOIN eitemau_archeb AS T3 ON T2.cod_dull_talu = T3.id_eitem_archeb JOIN cynhyrchion AS T4 ON T3.id_cynnyrch = T4.id_cynnyrch
SELECT enw_cyntaf_cwsmer , enw_cynnyrch FROM cwsmeriaid AS T1 JOIN dulliau_talu_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer JOIN eitemau_llwyth AS T3 ON T3.id_llwyth = T2.id_llwyth JOIN cynhyrchion AS T4 ON T4.id_cynnyrch = T3.id_cynnyrch
SELECT id_eitem_archeb FROM eitemau_archeb WHERE cod_statws_eitem_archeb = 'Cludliw'
SELECT enw_cynnyrch FROM cynhyrchion WHERE maint_cynnyrch = 'Cludwyd'
SELECT sum(pris_cynnyrch) FROM cynhyrchion
SELECT sum(pris_cynnyrch) FROM cynhyrchion
SELECT sum(pris_cynnyrch) FROM eitemau_archeb AS T1 JOIN cynhyrchion AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch WHERE T1.cod_statws_eitem_archeb = 'Gwir'
SELECT T1.enw_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch WHERE T2.cod_statws_eitem_archeb = "Archeb"
SELECT cyfeiriad_e_bost , tref_dinas , sir FROM cwsmeriaid GROUP BY cod_rhyw ORDER BY count(*) ASC LIMIT 1
SELECT T1.cyfeiriad_e_bost , T1.tref_dinas , T1.sir FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer = T2.id_cwsmer WHERE T2.cod_statws_archeb = 'Gynnarvar'
SELECT T1.dyddiad_gosod_archeb FROM archebion AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer HAVING count(*) >= 2
SELECT T1.dyddiad_gosod_archeb FROM archebion AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer JOIN dulliau_talu_cwsmer AS T3 ON T3.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer HAVING count(*) >= 2
SELECT cod_statws_archeb FROM archebion GROUP BY cod_statws_archeb ORDER BY count(*) DESC LIMIT 1
SELECT cod_statws_archeb FROM archebion GROUP BY cod_statws_archeb ORDER BY count(*) DESC LIMIT 1
SELECT id_cynnyrch , disgrifiad_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > 3
SELECT id_cynnyrch , disgrifiad_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > 3
SELECT T1.rhif_anfoneb , T1.dyddiad_anfoneb FROM anfonebau AS T1 JOIN llwythi AS T2 ON T1.rhif_anfoneb = T2.rhif_anfoneb GROUP BY T1.rhif_anfoneb HAVING count(*) >= 2
SELECT T1.rhif_anfoneb , T1.dyddiad_anfoneb FROM anfonebau AS T1 JOIN llwythi AS T2 ON T1.rhif_anfoneb = T2.rhif_anfoneb GROUP BY T1.rhif_anfoneb HAVING count(*) >= 2
SELECT rhif_olrhain_llwyth , dyddiad_llwyth FROM llwythi
SELECT rhif_olrhain_llwyth , dyddiad_llwyth FROM llwythi
SELECT lliw_cynnyrch , disgrifiad_cynnyrch , maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch < (SELECT max(pris_cynnyrch) FROM cynhyrchion)
SELECT lliw_cynnyrch , disgrifiad_cynnyrch , maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch = (SELECT max(pris_cynnyrch) FROM cynhyrchion)
SELECT enw FROM cyfarwyddwr WHERE oedran > (SELECT avg(oedran) FROM cyfarwyddwr)
SELECT enw FROM cyfarwyddwr ORDER BY oedran ASC LIMIT 1
SELECT count(*) FROM sianel WHERE rhyngrwyd LIKE '%bbc%'
SELECT count(DISTINCT sianel_ddaearol_ddigidol) FROM sianel
SELECT teitl FROM rhaglen ORDER BY blwyddyn_dechrau DESC LIMIT 1
SELECT T1.enw FROM cyfarwyddwr AS T1 JOIN rhaglen AS T2 ON T1.id_cyfarwyddwr = T2.id_cyfarwyddwr GROUP BY T1.id_cyfarwyddwr ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw , T1.oedran FROM cyfarwyddwr AS T1 JOIN rhaglen AS T2 ON T1.id_cyfarwyddwr = T2.id_cyfarwyddwr GROUP BY T1.id_cyfarwyddwr ORDER BY count(*) DESC LIMIT 1
SELECT teitl FROM rhaglen ORDER BY blwyddyn_dechrau ASC LIMIT 1
SELECT T1.enw , T1.sianel_ddaearol_analog FROM sianel AS T1 JOIN rhaglen AS T2 ON T1.id_sianel = T2.id_sianel GROUP BY T2.id_sianel HAVING count(*) > 1
SELECT T1.enw , count(*) FROM sianel AS T1 JOIN rhaglen AS T2 ON T1.id_sianel = T2.id_sianel GROUP BY T1.id_sianel
SELECT count(*) FROM sianel WHERE id_sianel NOT IN (SELECT id_sianel FROM rhaglen)
SELECT T2.enw FROM rhaglen AS T1 JOIN cyfarwyddwr AS T2 ON T1.id_cyfarwyddwr = T2.id_cyfarwyddwr WHERE T1.teitl = "Dracula"
SELECT T1.enw , T1.rhyngrwyd FROM sianel AS T1 JOIN gweinyddiaeth_cyfarwyddwr AS T2 ON T1.id_sianel = T2.id_sianel GROUP BY T2.id_sianel ORDER BY count(*) DESC LIMIT 1
SELECT enw FROM cyfarwyddwr WHERE oedran BETWEEN 30 AND 60
SELECT T1.enw FROM sianel AS T1 JOIN gweinyddiaeth_cyfarwyddwr AS T2 ON T1.id_sianel = T2.id_sianel WHERE T2.air_cyfarwyddwr_cyntaf = "cyfarwyddwr iau na 40" INTERSECT SELECT T1.enw FROM sianel AS T1 JOIN gweinyddiaeth_cyfarwyddwr AS T2 ON T1.id_sianel = T2.id_sianel WHERE T2.air_cyfarwyddwr_cyntaf = "cyfarwyddwr hŷn na 60"
SELECT T1.enw , T1.id_sianel FROM sianel AS T1 JOIN gweinyddiaeth_cyfarwyddwr AS T2 ON T1.id_sianel = T2.id_sianel WHERE T2.air_cyfarwyddwr_cyntaf = 'Hank Baskett'
SELECT count(*) FROM radio
SELECT trosglwyddydd FROM radio ORDER BY erp_kw DESC LIMIT 1
SELECT enw_sioe_deledu , dyddiad_darlledu_gwreiddiol FROM sioe_deledu
SELECT enw_gorsaf FROM sianel_dinas WHERE cysylltiad != "ABC"
SELECT trosglwyddydd FROM radio WHERE erp_kw > 150 OR erp_kw < 30
SELECT trosglwyddydd FROM radio ORDER BY ERP_kW DESC LIMIT 1
SELECT avg(erp_kw) FROM radio
SELECT cysylltiad , COUNT(*) FROM sianel_dinas GROUP BY cysylltiad
SELECT cysylltiad FROM sianel_dinas GROUP BY cysylltiad ORDER BY count(*) DESC LIMIT 1
SELECT cysylltiad FROM sianel_dinas GROUP BY cysylltiad HAVING count(*) > 3
SELECT T1.dinas , T1.enw_gorsaf FROM sianel_dinas AS T1 JOIN radio_sianel_dinas AS T2 ON T1.id = T2.id_sianel_dinas WHERE T1.yn_eiddo_ers = 1 ORDER BY T1.enw_gorsaf
SELECT trosglwyddydd , enw_gorsaf FROM radio AS id_radio JOIN radio_sianel_dinas AS id_sianel_dinas ON id_radio = id_radio JOIN sianel_dinas AS enw_dinas ON id_sianel_dinas = id_sianel_dinas
SELECT trosglwyddydd , enw_gorsaf FROM radio AS T1 JOIN sianel_dinas AS T2 ON T1.id_radio = T2.id_radio ORDER BY T1.erp_kw
SELECT T1.trosglwyddydd , COUNT(*) FROM radio AS T1 JOIN radio_sianel_dinas AS T2 ON T1.id_radio = T2.id_radio GROUP BY T1.trosglwyddydd
SELECT trosglwyddydd FROM radio WHERE id_radio NOT IN (SELECT id_radio FROM radio_sianel_dinas)
SELECT model FROM cerbyd WHERE cyflymder_brig = (SELECT max(cyflymder_brig) FROM cerbyd) AND pwer > 6000
SELECT model FROM cerbyd WHERE pwer > 6000 ORDER BY cyflymder_brig DESC LIMIT 1
SELECT enw FROM gyrwr WHERE dinasyddiaeth = 'Yr Unol Daleithiau'
SELECT enw FROM gyrwr WHERE dinasyddiaeth = 'Yr Unol Daleithiau'
SELECT T1.enw , T1.dinasyddiaeth , count(*) FROM gyrrwr AS T1 JOIN gyrrwyr_cerbyd AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.id_gyrrwr ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw , count(*) FROM gyrrwr AS T1 JOIN gyrwr_cerbyd AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.id_gyrrwr ORDER BY count(*) DESC LIMIT 1
SELECT max(pwer) , sum(pwer) FROM cerbyd WHERE adeiladwr = 'Zhuzhou'
SELECT max(pwer) , sum(pwer) FROM cerbyd WHERE adeiladwr = 'Zhuzhou'
SELECT T1.id_cerbyd , T1.cyflymder_brig FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd GROUP BY T1.id_cerbyd ORDER BY count(*) DESC LIMIT 1
SELECT T1.id_cerbyd FROM gyrrwr AS T1 JOIN gynyddiau AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.id_cerbyd ORDER BY count(*) LIMIT 1
SELECT cyflymder_brig , pwer FROM cerbyd WHERE blwyddyn_adeiladu = 1996
SELECT cyflymder_brig , pwer FROM cerbyd WHERE blwyddyn_adeiladu = 1996
SELECT blwyddyn_adeiladu , model , adeiladwr FROM cerbyd
SELECT blwyddyn_adeiladu , model , adeiladwr FROM cerbyd
SELECT count(*) FROM cerbyd WHERE blwyddyn_adeiladu = 2012
SELECT count(DISTINCT T1.id_gyrrwr) FROM gyrrwyr AS T1 JOIN cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd WHERE T2.blwyddyn_adeiladu = 2012
SELECT count(*) FROM gyrrwr WHERE cyfres_rasio = 'NASCAR'
SELECT count(*) FROM gyrwyr WHERE cyfres_rasio = "NASCAR"
SELECT avg(cyflymder_brig) FROM cerbyd
SELECT sum(cyflymder_brig) FROM cerbyd
SELECT T2.enw FROM cerbyd AS T1 JOIN gyrrwyr AS T2 ON T1.id_cerbyd = T2.id_gyrrwr WHERE T1.pwer > 5000
SELECT T2.enw FROM gyrrwr_cerbyd AS T1 JOIN gyrrwr AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr JOIN cerbyd AS T3 ON T1.id_cerbyd = T3.id_cerbyd WHERE T3.pwer > 5000
SELECT model FROM cerbyd WHERE cyfanswm_cynhyrchu > 100 OR cyflymder_brig > 150
SELECT model FROM cerbyd WHERE cyfanswm_cynhyrchu > 100 OR cyflymder_brig > 150
SELECT model , blwyddyn_adeiladu FROM cerbyd WHERE model LIKE '%DJ%'
SELECT model , blwyddyn_adeiladu FROM cerbyd WHERE model LIKE "%DJ%"
SELECT model FROM cerbyd WHERE id_cerbyd NOT IN (SELECT id_cerbyd FROM gyrrwr_cerbyd)
SELECT model FROM cerbyd EXCEPT SELECT T1.model FROM cerbyd AS T1 JOIN gyrrwyr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd
SELECT T1.id_cerbyd , T1.model FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd GROUP BY T1.id_cerbyd HAVING count(*) >= 2 UNION SELECT T1.id_cerbyd , T1.model FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd WHERE T1.cyfanswm_cynhyrchu = "Ziyang"
SELECT id_cerbyd , model FROM cerbyd WHERE id_cerbyd IN (SELECT id_cerbyd FROM gyrrwr_cerbyd GROUP BY id_cerbyd HAVING count(*) >= 2) UNION SELECT id_cerbyd , model FROM cerbyd WHERE adeiladwr = 'Ziyang'
SELECT T1.id_cerbyd , T1.model FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd GROUP BY T1.id_cerbyd HAVING count(*) > 2 UNION SELECT T1.id_cerbyd , T1.model FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd JOIN gyrrwr AS T3 ON T2.id_gyrrwr = T3.id_gyrrwr WHERE T3.enw = 'Jeff Gordon'
SELECT id_cerbyd , model FROM cerbyd AS T1 JOIN gyrrwyr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd WHERE id_gyrrwr IN (SELECT id_gyrrwr FROM gyrwr WHERE enw = "Jeff Gordon") GROUP BY id_cerbyd HAVING count(*) > 2
SELECT count(*) FROM cerbyd WHERE cyflymder_brig = (SELECT max(cyflymder_brig) FROM cerbyd)
SELECT count(*) FROM cerbyd WHERE cyflymder_brig = (SELECT max(cyflymder_brig) FROM cerbyd)
SELECT enw FROM gyrwyr ORDER BY dinasyddiaeth
SELECT T1.enw FROM gyrwyr AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr JOIN cerbyd AS T3 ON T2.id_cerbyd = T3.id_cerbyd WHERE T3.cyflymder_brig = "yr wyddor"
SELECT count(*) , cyfres_rasio FROM gyrrwyr GROUP BY cyfres_rasio
SELECT count(*) , cyfres_rasio FROM gyrwr GROUP BY cyfres_rasio
SELECT T3.enw , T3.dinasyddiaeth FROM gyrrwr_cerbyd AS T1 JOIN cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd JOIN gyrwr AS T3 ON T1.id_gyrrwr = T3.id_gyrrwr WHERE T2.model = 'DJ1'
SELECT T3.enw , T3.dinasyddiaeth FROM gyrrwr_cerbyd AS T1 JOIN cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd JOIN gyrwr AS T3 ON T1.id_gyrrwr = T3.id_gyrrwr WHERE T2.model = 'DJ1'
SELECT count(*) FROM gyrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM gyrwr_cerbyd)
SELECT count(*) FROM gyrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM gyrrwr_cerbyd)
SELECT count(*) FROM arholiadau
SELECT count(*) FROM arholiadau
SELECT DISTINCT cod_pwnc FROM arholiadau
SELECT cod_pwnc , enw_arholiad FROM arholiadau
SELECT enw_arholiad , dyddiad_arholiad FROM arholiadau WHERE cod_pwnc != "Cronfa Ddata"
SELECT dyddiad_arholiad , enw_arholiad FROM arholiadau WHERE cod_pwnc = "Cronfa Ddata"
SELECT dyddiad_arholiad FROM arholiadau WHERE cod_pwnc LIKE "%data%" ORDER BY dyddiad_arholiad
SELECT dyddiad_arholiad FROM arholiadau WHERE cod_pwnc LIKE "%data%"
SELECT cod_math_cwestiwn , COUNT(*) FROM cwestiynau GROUP BY cod_math_cwestiwn
SELECT cod_math_cwestiwn , COUNT(*) FROM cwestiynau GROUP BY cod_math_cwestiwn
SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau = "Arferol"
SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau = "Arferol"
SELECT count(*) FROM atebion_myfyriwr WHERE sylwadau != " "
SELECT count(DISTINCT sylwadau) FROM atebion_myfyriwr
SELECT DISTINCT testun_ateb_myfyriwr FROM atebion_myfyriwr
SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr ORDER BY hymddangosiad
SELECT T1.enw_cyntaf , T2.dyddiad_ateb FROM myfyrwyr AS T1 JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT T1.enw_cyntaf , T2.dyddiad FROM myfyrwyr AS T1 JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT T1.cyfeiriad_e_bost , T2.dyddiad_ateb FROM myfyrwyr AS T1 JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr ORDER BY T2.dyddiad_ateb
SELECT T1.cyfeiriad_e_bost , T2.dyddiad FROM myfyrwyr AS T1 JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT asesiad FROM asesiadau_myfyriwr GROUP BY asesiad ORDER BY count(*) ASC LIMIT 1
SELECT asesiad FROM asesiadau_myfyriwr ORDER BY boddhaol_yn ASC LIMIT 1
SELECT T1.enw_cyntaf FROM myfyrwyr AS T1 JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T2.id_myfyriwr HAVING count(*) >= 2
SELECT T1.enw_cyntaf FROM myfyrwyr AS T1 JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T2.id_myfyriwr HAVING count(*) >= 2
SELECT testun_ateb_dilys FROM atebion_dilys GROUP BY testun_ateb_dilys ORDER BY count(*) DESC LIMIT 1
SELECT testun_ateb_dilys FROM atebion_dilys GROUP BY testun_ateb_dilys ORDER BY count(*) DESC LIMIT 1
SELECT enw_cyntaf FROM myfyrwyr WHERE rhywedd_mfu != 'M'
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu = "M"
SELECT rhywedd_mfu , COUNT(*) FROM myfyrwyr GROUP BY rhywedd_mfu
SELECT rhywedd_mfu , COUNT(*) FROM myfyrwyr GROUP BY rhywedd_mfu
SELECT enw_cyntaf FROM myfyrwyr WHERE rhywedd_mfu = "F" OR rhywedd_mfu = "M"
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu = "F" OR rhywedd_mfu = "M"
SELECT enw_cyntaf FROM myfyrwyr WHERE id_myfyriwr NOT IN (SELECT id_myfyriwr FROM atebion_myfyriwr)
SELECT enw_cyntaf FROM myfyrwyr WHERE id_myfyriwr NOT IN (SELECT id_myfyriwr FROM atebion_myfyriwr)
SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau = "Arferol" OR sylwadau = "Absennol"
SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau = "Arferol" INTERSECT SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau = "Absennol"
SELECT cod_math_cwestiwn FROM cwestiynau_mewn_arholiadau GROUP BY cod_math_cwestiwn HAVING count(*) >= 3
SELECT cod_math_cwestiwn FROM cwestiynau GROUP BY cod_math_cwestiwn HAVING count(*) >= 3
SELECT * FROM myfyrwyr
SELECT * FROM myfyrwyr
SELECT count(*) FROM cyfeiriadau WHERE manylion_cyfeiriad = "Gennym"
SELECT count(*) FROM cyfeiriadau
SELECT id_cyfeiriad , manylion_cyfeiriad FROM cyfeiriadau
SELECT id_cyfeiriad , manylion_cyfeiriad FROM cyfeiriadau
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch < 100
SELECT count(*) FROM cynhyrchion
SELECT id_cynnyrch , cod_math_cynnyrch , enw_cynnyrch FROM cynhyrchion
SELECT id_cynnyrch , cod_math_cynnyrch , enw_cynnyrch FROM cynhyrchion
SELECT pris_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch = "Monitor"
SELECT pris_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch = "Monitor"
SELECT id_cynnyrch , sum(pris_cynnyrch) , max(pris_cynnyrch) FROM cynhyrchion GROUP BY id_cynnyrch
SELECT min(pris_cynnyrch) , enw_cynnyrch FROM cynhyrchion GROUP BY enw_cynnyrch
SELECT sum(pris_cynnyrch) FROM cynhyrchion WHERE enw_cynnyrch LIKE "%Dillad%"
SELECT sum(pris_cynnyrch) FROM cynhyrchion WHERE enw_cynnyrch = "Dillad"
SELECT enw_cynnyrch FROM cynhyrchion WHERE math_cynnyrch = "Caledwedd"
SELECT count(*) FROM cynhyrchion WHERE cod_math_cynnyrch = "Caledwedd"
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT avg(pris_cynnyrch) FROM cynhyrchion)
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT min(pris_cynnyrch) FROM cynhyrchion)
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT avg(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd')
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT avg(pris_cynnyrch) FROM cynhyrchion WHERE gair gael 'Caledwedd')
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = "Dillad" ORDER BY pris_cynnyrch DESC LIMIT 1
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = "Dillad"
SELECT id_cynnyrch , enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = "Caledwedd" ORDER BY pris_cynnyrch ASC LIMIT 1
SELECT id_cynnyrch , enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'C'
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch DESC
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch
SELECT enw_cynnyrch , pris_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = 'Caledwedd' ORDER BY pris_cynnyrch ASC
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_dull_talu = "Caledwedd" ORDER BY pris_cynnyrch
SELECT cod_math_cynnyrch , COUNT(*) FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT cod_math_cynnyrch , sum(pris_cynnyrch) FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT cod_math_cynnyrch , sum(pris_cynnyrch) FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch HAVING count(*) >= 2
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch HAVING count(*) >= 2
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY count(*) DESC LIMIT 1
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY sum(pris_cynnyrch) DESC LIMIT 1
SELECT count(*) FROM cwsmeriaid WHERE enw_cwsmer = "John"
SELECT count(*) FROM cwsmeriaid
SELECT id_cwsmer , enw_cwsmer FROM cwsmeriaid
SELECT id_cwsmer , enw_cwsmer FROM cwsmeriaid
SELECT cyfeiriad_cwsmer , ffon_cwsmer , e_bost_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = "Jeromy"
SELECT ffynon_cwsmer , e_bost_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = "Jeromy"
SELECT cod_dull_talu , COUNT(*) FROM cwsmeriaid GROUP BY cod_dull_talu
SELECT count(DISTINCT cod_dull_talu) FROM cwsmeriaid
SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY count(*) DESC LIMIT 1
SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY count(*) DESC LIMIT 1
SELECT enw_cwsmer FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY count(*) ASC LIMIT 1
SELECT enw_cwsmer FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY cnt(*) ASC LIMIT 1
SELECT cod_dull_talu , rhif_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = "Jeromy"
SELECT cod_dull_talu , rhif_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = "Jeromy"
SELECT DISTINCT cod_dull_talu FROM cwsmeriaid
SELECT DISTINCT cod_dull_talu FROM cwsmeriaid
SELECT id_cynnyrch , enw_cynnyrch FROM cynhyrchion ORDER BY enw_cynnyrch
SELECT id_cynnyrch , cod_math_cynnyrch FROM cynhyrchion ORDER BY enw_cynnyrch
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY count(*) ASC LIMIT 1
SELECT cod_math_cynnyrch FROM eitemau_archeb GROUP BY cod_math_cynnyrch ORDER BY count(*) ASC LIMIT 1
SELECT dyddiad_archeb FROM archebion_cwsmeriaid WHERE cod_statws_archeb = 'Gennym'
SELECT count(*) FROM archebion_cwsmeriaid
SELECT T1.id_archeb , T1.dyddiad_archeb , T1.cod_statws_archeb FROM archebion_cwsmeriaid AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer WHERE T2.enw_cwsmer = "Jeromy"
SELECT T1.id_archeb , T1.dyddiad_archeb , T1.cod_statws_archeb FROM archebion_cwsmeriaid AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer WHERE T2.enw_cwsmer = "Jeromy"
SELECT T1.enw_cwsmer , T1.id_cwsmer , COUNT(*) FROM cwsmeriaid AS T1 JOIN archebion_cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer
SELECT T1.enw_cwsmer , T1.id_cwsmer , COUNT(*) FROM cwsmeriaid AS T1 JOIN archebion_cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer
SELECT T1.rhif_cwsmer , T1.enw_cwsmer , T1.ffon_cwsmer , T1.e_bost_cwsmer FROM cwsmeriaid AS T1 JOIN archebion_cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T2.id_cwsmer ORDER BY count(*) DESC LIMIT 1
SELECT T1.id_cwsmer , T1.enw_cwsmer , T1.ffon_cwsmer , T1.e_bost_cwsmer FROM cwsmeriaid AS T1 JOIN archebion_cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer ORDER BY count(*) DESC LIMIT 1
SELECT cod_statws_archeb , COUNT(*) FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb
SELECT cod_statws_archeb FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb
SELECT cod_statws_archeb FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY count(*) DESC LIMIT 1
SELECT cod_statws_archeb FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY count(*) DESC LIMIT 1
SELECT count(*) FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion_cwsmeriaid)
SELECT count(*) FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion_cwsmeriaid)
SELECT enw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT id_cynnyrch FROM eitemau_archeb)
SELECT enw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT id_cynnyrch FROM eitemau_archeb)
SELECT T1.enw_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch WHERE T2.maint_archeb = "Harcheb" AND T1.enw_cynnyrch = "Monitor"
SELECT count(*) FROM eitemau_archeb AS T1 JOIN cynhyrchion AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch WHERE T2.enw_cynnyrch = 'Monitor'
SELECT count(*) FROM archebion_cwsmeriaid AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb JOIN cynhyrchion AS T3 ON T2.id_cynnyrch = T3.id_cynnyrch WHERE T3.enw_cynnyrch = 'Monitor'
SELECT count(DISTINCT id_cwsmer) FROM eitemau_archeb AS T1 JOIN cynhyrchion AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch WHERE T2.enw_cynnyrch = 'Monitor'
SELECT count(DISTINCT id_cwsmer) FROM archebion_cwsmeriaid
SELECT count(DISTINCT id_cwsmer) FROM archebion_cwsmeriaid
SELECT id_cwsmer FROM cwsmeriaid EXCEPT SELECT id_cwsmer FROM archebion_cwsmeriaid
SELECT id_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion_cwsmeriaid)
SELECT T1.dyddiad_archeb , T1.id_archeb FROM archebion_cwsmeriaid AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb WHERE T2.maint_archeb > 6 UNION SELECT T1.dyddiad_archeb , T1.id_archeb FROM archebion_cwsmeriaid AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb WHERE T2.maint_archeb > 3 GROUP BY T1.id_archeb HAVING count(*) > 3
SELECT id_archeb FROM eitemau_archeb WHERE maint_archeb > 6 UNION SELECT id_archeb FROM eitemau_archeb WHERE id_cynnyrch IN (SELECT id_cynnyrch FROM eitemau_archeb GROUP BY id_cynnyrch HAVING count(*) > 3)
SELECT count(*) FROM adeilad
SELECT count(*) FROM adeilad
SELECT enw , nifer_lloriau FROM adeilad WHERE nifer_lloriau >= 10
SELECT enw FROM adeilad WHERE nifer_lloriau >= (SELECT max(nifer_lloriau) FROM adeilad) ORDER BY nifer_lloriau
SELECT cyfeiriad FROM adeilad WHERE blwyddyn_cwblhau > 2000
SELECT enw , cyfeiriad FROM adeilad WHERE blwyddyn_cwblhau > 20
SELECT enw FROM adeilad WHERE blwyddyn_cwblhau = 1980 ORDER BY nifer_lloriau DESC LIMIT 1
SELECT enw , nifer_lloriau FROM adeilad WHERE blwyddyn_cwblhau = 1980 ORDER BY nifer_lloriau DESC LIMIT 1
SELECT max(poblogaeth) FROM rhanbarth
SELECT sum(poblogaeth) FROM rhanbarth
SELECT enw FROM rhanbarth WHERE arwynebedd > 1000000
SELECT enw FROM rhanbarth ORDER BY prifddinas
SELECT prifddinas FROM rhanbarth WHERE arwynebedd > 10000
SELECT prifddinas FROM rhanbarth WHERE arwynebedd > 10000
SELECT prifddinas FROM rhanbarth ORDER BY poblogaeth DESC LIMIT 1
SELECT enw , prifddinas FROM rhanbarth ORDER BY poblogaeth DESC LIMIT 1
SELECT enw FROM rhanbarth ORDER BY arwynebedd DESC LIMIT 5
SELECT enw FROM rhanbarth ORDER BY arwynebedd DESC LIMIT 5
SELECT T1.enw , T2.enw FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth
SELECT T1.enw , T2.enw FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth
SELECT T2.enw FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth GROUP BY T1.id_rhanbarth HAVING count(*) > 1
SELECT T2.enw FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth GROUP BY T1.id_rhanbarth HAVING count(*) > 1
SELECT T2.enw , T1.id_rhanbarth FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth GROUP BY T1.id_rhanbarth ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw , T1.prifddinas FROM rhanbarth AS T1 JOIN adeilad AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth GROUP BY T1.id_rhanbarth ORDER BY sum(T2.nifer_lloriau) DESC LIMIT 1
SELECT T1.cyfeiriad , T2.prifddinas FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth
SELECT T1.enw , T1.cyfeiriad , T2.enw FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth
SELECT sum(nifer_lloriau) FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth WHERE T2.enw = "Abruzzo"
SELECT sum(nifer_lloriau) FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth WHERE T2.enw = "Abruzzo"
SELECT blwyddyn_cwblhau , sum(nifer_lloriau) FROM adeilad GROUP BY blwyddyn_cwblhau
SELECT blwyddyn_cwblhau , sum(nifer_lloriau) FROM adeilad GROUP BY blwyddyn_cwblhau
SELECT yr_adeg FROM adeilad GROUP BY yr_adeg ORDER BY nifer_lloriau DESC LIMIT 1
SELECT blwyddyn_cwblhau FROM adeilad GROUP BY blwyddyn_cwblhau ORDER BY count(*) DESC LIMIT 1
SELECT enw FROM rhanbarth WHERE id_rhanbarth NOT IN (SELECT id_rhanbarth FROM adeilad)
SELECT enw FROM rhanbarth WHERE id_rhanbarth NOT IN (SELECT id_rhanbarth FROM adeilad)
SELECT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau > 20 INTERSECT SELECT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau < 15
SELECT yr adeilad FROM adeilad WHERE nifer_lloriau > 20 INTERSECT SELECT yr adeilad FROM adeilad WHERE nifer_lloriau < 15
SELECT cyfeiriad FROM adeilad GROUP BY cyfeiriad
SELECT cyfeiriad FROM adeilad GROUP BY cyfeiriad
SELECT enw , nifer_lloriau , blwyddyn_cwblhau FROM adeilad GROUP BY nifer_lloriau
SELECT enw , blwyddyn_cwblhau FROM adeilad GROUP BY enw , blwyddyn_cwblhau
SELECT manylion_sianel FROM sianeli WHERE manylion_sianel LIKE '%yr wyddor%'
SELECT manylion_sianel FROM sianeli WHERE manylion_sianel LIKE '%yr wyddor%'
SELECT manylion_gwasanaethau FROM gwasanaethau
SELECT count(*) FROM gwasanaethau
SELECT cod_math_haen_ddadansoddol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol ORDER BY count(*) DESC LIMIT 1
SELECT cod_math_haen_ddadansoddol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol ORDER BY count(*) DESC LIMIT 1
SELECT g.manylion_gwasanaeth FROM gwasanaethau AS g JOIN cwsmeriaid_a_gwasanaethau AS ca ON g.id_gwasanaeth = ca.id_gwasanaeth JOIN cwsmeriaid AS c ON ca.id_cwsmer = c.id_cwsmer WHERE c.manylion_cwsmer = "Hardy Kutch"
SELECT g.manylion_gwasanaeth FROM gwasanaethau AS g JOIN cwsmeriaid_a_gwasanaethau AS ca ON g.id_gwasanaeth = ca.id_gwasanaeth JOIN cwsmeriaid AS c ON ca.id_cwsmer = c.id_cwsmer WHERE c.manylion_cwsmer = "Hardy Kutch"
SELECT gwasanaethau.manylion_gwasanaeth FROM gwasanaethau JOIN cwsmeriaid_a_gwasanaethau ON gwasanaethau.id_gwasanaeth = cwsmeriaid_a_gwasanaethau.id_gwasanaeth GROUP BY gwasanaethau.id_gwasanaeth HAVING count(*) > 3
SELECT gwasanaethau.manylion_gwasanaeth FROM gwasanaethau JOIN cwsmeriaid_a_gwasanaethau ON gwasanaethau.id_gwasanaeth = cwsmeriaid_a_gwasanaethau.id_gwasanaeth GROUP BY cwsmeriaid_a_gwasanaethau.id_gwasanaeth HAVING count(*) > 3
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_cwsmer = T2.id_cwsmer JOIN gwasanaethau AS T3 ON T2.id_gwasanaeth = T3.id_gwasanaeth GROUP BY T1.id_cwsmer ORDER BY count(*) DESC LIMIT 1
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer ORDER BY count(*) DESC LIMIT 1
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer ORDER BY count(*) DESC LIMIT 1
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer ORDER BY count(*) DESC LIMIT 1
SELECT * FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM cwsmeriaid_a_gwasanaethau)
SELECT DISTINCT id_cwsmer FROM cwsmeriaid_a_gwasanaethau
SELECT c1.manylion_cwsmer FROM cwsmeriaid AS c1 JOIN cwsmeriaid_a_gwasanaethau AS c2 ON c1.id_cwsmer = c2.id_cwsmer GROUP BY c1.id_cwsmer ORDER BY count(*) DESC LIMIT 1
SELECT T1.manylion_cwsmer , T1.id_cwsmer FROM cwsmeriaid AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer ORDER BY count(*) DESC LIMIT 1
SELECT count(*) FROM gwasanaethau AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth
SELECT count(*) FROM gwasanaethau UNION SELECT count(*) FROM cwsmeriaid
SELECT * FROM cwsmeriaid WHERE manylion_cwsmer LIKE "%Kutch%"
SELECT manylion_cwsmer FROM cwsmeriaid WHERE manylion_cwsmer LIKE "%Kutch%"
SELECT g.manylion_gwasanaeth FROM gwasanaethau AS g JOIN rhyngweithiadau_cwsmer AS r ON g.id_gwasanaeth = r.id_gwasanaeth WHERE r.cod_statws = 'da' AND r.id_cwsmer = 'Hardy Kutch'
SELECT g.manylion_gwasanaeth FROM cwsmeriaid AS c JOIN rhyngweithiadau_cwsmer AS r ON c.id_cwsmer = r.id_cwsmer JOIN gwasanaethau AS g ON r.id_gwasanaeth = g.id_gwasanaeth WHERE c.manylion_cwsmer = "Hardy Kutch" AND r.cod_statws = "da"
SELECT g.manylion_gwasanaethau FROM gwasanaethau AS g JOIN rhyngweithiadau_cwsmer AS r ON g.id_gwasanaeth = r.id_gwasanaeth WHERE r.cod_statws = "gwael" AND r.id_cwsmer = "Hardy Kutch"
SELECT g.manylion_gwasanaeth FROM gwasanaethau AS g JOIN cwsmeriaid_a_gwasanaethau AS ca ON g.id_gwasanaeth = ca.id_gwasanaeth JOIN rhyngweithiadau_cwsmer AS rc ON rc.id_gwasanaeth = g.id_gwasanaeth WHERE ca.adnabod_patrymau = "Hardy Kutch" AND rc.cod_statws = "gwael"
SELECT T1.manylion_gwasanaethau_a_sianeli FROM rhyngweithiadau_cwsmer AS T1 JOIN gwasanaethau AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth WHERE T1.manylion_gwasanaethau_a_sianeli = "15 ij"
SELECT g.manylion_gwasanaeth FROM gwasanaethau AS g JOIN rhyngweithiadau_cwsmer AS r ON g.id_gwasanaeth = r.id_gwasanaeth WHERE r.manylion_gwasanaethau_a_sianeli = "15 ij"
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 JOIN rhyngweithiadau_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer WHERE T2.cod_statws = "Sownd" AND T2.manylion_gwasanaethau_a_sianeli = "gwael"
SELECT T1.id_cwsmer , T1.manylion_cwsmer FROM cwsmeriaid AS T1 JOIN rhyngweithiadau_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer WHERE T2.cod_statws = "Sownd" AND T2.manylion_gwasanaethau_a_sianeli = "gwael"
SELECT count(*) FROM rhyngweithiadau_cwsmer WHERE cod_statws = 'llwyddiannus'
SELECT count(*) FROM platfform_integreiddio WHERE manylion_platfform_integreiddio = "Llwyddiant"
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 JOIN rhyngweithiadau_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer JOIN platfform_integreiddio AS T3 ON T2.id_rhyngweithiad_cwsmer = T3.id_rhyngweithiad_cwsmer WHERE T2.cod_statws = 'aflwyddiannus'
SELECT T1.id_cwsmer , T1.manylion_cwsmer FROM cwsmeriaid AS T1 JOIN rhyngweithiadau_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer JOIN platfform_integreiddio AS T3 ON T2.id_rhyngweithiad_cwsmer = T3.id_rhyngweithiad_cwsmer WHERE T3.manylion_platfform_integreiddio = "Methu"
SELECT manylion_gwasanaethau FROM gwasanaethau WHERE id_gwasanaeth NOT IN (SELECT id_gwasanaeth FROM rhyngweithiadau_cwsmer WHERE cod_statws = 'yn awiron')
SELECT id_gwasanaeth FROM gwasanaethau WHERE id_gwasanaeth NOT IN (SELECT id_gwasanaeth FROM cwsmeriaid_a_gwasanaethau)
SELECT id_dadansoddol FROM haen_ddadansoddol GROUP BY id_dadansoddol HAVING sum(cod_math_haen_ddadansoddol) = '1'
SELECT cod_math_haen_ddadansoddol , count(*) FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol
SELECT DISTINCT T1.manylion_gwasanaethau FROM gwasanaethau AS T1 JOIN rhyngweithiadau_cwsmer AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth WHERE T2.cod_statws = "anfodlon"
SELECT manylion_gwasanaethau FROM rhyngweithiadau_cwsmer WHERE cod_statws = "anfodlon"
SELECT count(*) FROM cerbydau
SELECT count(*) FROM cerbydau
SELECT enw , blwyddyn_model FROM cerbydau GROUP BY blwyddyn_model
SELECT enw FROM cerbydau ORDER BY blwyddyn_model
SELECT math_o_system_yriant FROM cerbydau GROUP BY math_o_system_yriant
SELECT DISTINCT math_o_system_yriant FROM cerbydau
SELECT enw , math_o_system_yriant , cost_flynyddol_tanwydd FROM cerbydau WHERE blwyddyn_model = 2013 OR blwyddyn_model = 2014
SELECT enw , math_o_system_yriant , cyfradd_economi_tanwydd_gyfunol , cyfradd_economi_tanwydd_dinas , cyfradd_economi_tanwydd_priffordd , cost_flynyddol_tanwydd FROM cerbydau WHERE blwyddyn_model = 2013 OR blwyddyn_model = 2014
SELECT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model = 2014 UNION SELECT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model = 2013
SELECT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model = 2013 UNION SELECT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model = 2014
SELECT math_o_system_yriant , COUNT(*) FROM cerbydau GROUP BY math_o_system_yriant
SELECT math_o_system_yriant , COUNT(*) FROM cerbydau GROUP BY math_o_system_yriant
SELECT math_o_system_yriant FROM cerbydau GROUP BY math_o_system_yriant ORDER BY count(*) DESC LIMIT 1
SELECT math_o_system_yriant FROM cerbydau GROUP BY math_o_system_yriant ORDER BY count(*) DESC LIMIT 1
SELECT min(cost_flynyddol_tanwydd) , max(cost_flynyddol_tanwydd) , sum(cost_flynyddol_tanwydd) FROM cerbydau
SELECT min(cost_flynyddol_tanwydd) , max(cost_flynyddol_tanwydd) , sum(cost_flynyddol_tanwydd) FROM cerbydau
SELECT enw , blwyddyn_model FROM cerbydau WHERE cyfradd_economi_tanwydd_dinas < cyfradd_economi_tanwydd_priffordd OR cyfradd_economi_tanwydd_dinas = cyfradd_economi_tanwydd_priffordd
SELECT enw , blwyddyn_model FROM cerbydau WHERE cyfradd_economi_tanwydd_dinas < cyfradd_economi_tanwydd_priffordd OR cyfradd_economi_tanwydd_dinas = cyfradd_economi_tanwydd_priffordd
SELECT math_o_system_yriant , sum(cyfradd_economi_tanwydd_dinas) FROM cerbydau GROUP BY math_o_system_yriant HAVING count(*) >= 2
SELECT math_o_system_yriant , sum(cost_flynyddol_tanwydd) FROM cerbydau GROUP BY math_o_system_yriant HAVING count(*) >= 2
SELECT enw , oedran , credyd_aelodaeth FROM cwsmeriaid
SELECT enw , oedran , credyd_aelodaeth FROM cwsmeriaid
SELECT enw , oedran FROM cwsmeriaid ORDER BY credyd_aelodaeth DESC LIMIT 1
SELECT enw , oedran FROM cwsmeriaid ORDER BY credyd_aelodaeth DESC LIMIT 1
SELECT avg(oedran) FROM cwsmeriaid WHERE credyd_aelodaeth > (SELECT avg(credyd_aelodaeth) FROM cwsmeriaid)
SELECT sum(oedran) FROM cwsmeriaid WHERE credyd_aelodaeth > (SELECT max(credyd_aelodaeth) FROM cwsmeriaid)
SELECT * FROM gostyngiad
SELECT * FROM gostyngiad
SELECT T2.enw , sum(T1.cyfanswm_oriau) FROM hanesh_rhentu AS T1 JOIN cerbydau AS T2 ON T1.id_cerbydau = T2.id GROUP BY T1.id_cerbydau
SELECT T2.enw , sum(T1.cyfanswm_oriau) FROM hanesh_rhentu AS T1 JOIN cerbydau AS T2 ON T1.id_cerbydau = T2.id GROUP BY T1.id_cerbydau
SELECT enw FROM cerbydau WHERE id NOT IN (SELECT id_cerbydau FROM hanes_rhentu)
SELECT enw FROM cerbydau WHERE id NOT IN (SELECT id_cerbydau FROM hanes_rhentu)
SELECT T2.enw FROM hanes_rhentu AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id GROUP BY T1.id_cwsmer HAVING count(*) >= 2
SELECT T2.enw FROM hanes_rhentu AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id GROUP BY T1.id_cwsmer HAVING count(*) >= 2
SELECT T2.enw , T2.blwyddyn_model FROM hanes_rhentu AS T1 JOIN cerbydau AS T2 ON T1.id_cerbydau = T2.id GROUP BY T2.id ORDER BY count(*) DESC LIMIT 1
SELECT T2.enw , T2.blwyddyn_model FROM hanesh_rhentu AS T1 JOIN cerbydau AS T2 ON T1.id_cerbydau = T2.id GROUP BY T2.enw , T2.blwyddyn_model ORDER BY count(*) DESC LIMIT 1
SELECT T2.enw FROM hanes_rhentu AS T1 JOIN cerbydau AS T2 ON T1.id_cerbydau = T2.id GROUP BY T1.id_cerbydau
SELECT T2.enw FROM hanes_rhentu AS T1 JOIN cerbydau AS T2 ON T1.id_cerbydau = T2.id GROUP BY T1.id_cerbydau ORDER BY sum(T1.cyfanswm_oriau) DESC
SELECT T2.enw FROM hanes_rhentu AS T1 JOIN gostyngiad AS T2 ON T1.id_gostyngiad = T2.id GROUP BY T1.id_gostyngiad ORDER BY count(*) DESC LIMIT 1
SELECT T2.enw FROM hanes_rhentu AS T1 JOIN gostyngiad AS T2 ON T1.id_gostyngiad = T2.id GROUP BY T1.id_gostyngiad ORDER BY count(*) DESC LIMIT 1
SELECT T2.enw , T2.math_o_system_yriant FROM hanes_rhentu AS T1 JOIN cerbydau AS T2 ON T1.id_cerbydau = T2.id WHERE T1.cyfanswm_oriau > 30
SELECT T2.enw , T2.math_o_system_yriant FROM hanesh_rhentu AS T1 JOIN cerbydau AS T2 ON T1.id_cerbydau = T2.id WHERE T1.cyfanswm_oriau > 30
SELECT sum(cyfradd_economi_tanwydd_dinas) , sum(cyfradd_economi_tanwydd_priffordd) , math_o_system_yriant FROM cerbydau
SELECT math_o_system_yriant , avg(cyfradd_economi_tanwydd_dinas) , avg(cyfradd_economi_tanwydd_priffordd) FROM cerbydau GROUP BY math_o_system_yriant
SELECT sum(swm_benthyciad) FROM benthyciadau_myfyriwr
SELECT sum(swm_benthyciad) FROM benthyciadau_myfyriwr
SELECT T1.data_bywgraffyddol , T1.id_myfyriwr FROM myfyrwyr AS T1 JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*) >= 2 INTERSECT SELECT T1.data_bywgraffyddol , T1.id_myfyriwr FROM myfyrwyr AS T1 JOIN cadwn_ol AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*) <= 2
SELECT T1.data_bywgraffyddol , T1.id_myfyriwr FROM myfyrwyr AS T1 JOIN dosbarthau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*) > 2
SELECT * FROM athrawon WHERE manylion_athro LIKE '%data%' EXCEPT SELECT * FROM athrawon WHERE manylion_athro LIKE '%rhwyd%'
SELECT * FROM athrawon WHERE manylion_athro LIKE '%data%' EXCEPT SELECT * FROM athrawon WHERE manylion_athro LIKE '%rhwyd%'
SELECT data_bywgraffyddol FROM myfyrwyr WHERE id_myfyriwr NOT IN (SELECT id_myfyriwr FROM cadwn_ol UNION SELECT id_myfyriwr FROM benthyciadau_myfyriwr)
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN cadwn_ol AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr EXCEPT SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT T1.manylion_myfyriwr , T2.id_myfyriwr , T2.manylion_cyflawniad , T2.dyddiad_cyflawniad FROM myfyrwyr AS T1 JOIN cyflawniadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T2.id_myfyriwr HAVING count(*) >= 2
SELECT T1.id_myfyriwr , T1.swm_benthyciad , T1.dyddiad_benthyciad FROM benthyciadau_myfyriwr AS T1 JOIN cyflawniadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*) >= 2
SELECT T1.manylion_athro , T1.id_athro FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro GROUP BY T1.id_athro ORDER BY count(*) DESC LIMIT 1
SELECT T1.manylion_athro , T1.id_athro FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro GROUP BY T1.id_athro ORDER BY count(*) DESC LIMIT 1
SELECT DISTINCT T1.disgrifiad_cadwn_ol FROM cadwn_ol AS T1 JOIN math_cadwn_ol_cyfeirio AS T2 ON T1.cod_math_cadwn_ol = T2.cod_math_cadwn_ol
SELECT DISTINCT T1.disgrifiad_math_cadwn_ol FROM cadwn_ol AS T1 JOIN math_cadwn_ol_cyfeirio AS T2 ON T1.cod_math_cadwn_ol = T2.cod_math_cadwn_ol
SELECT T1.manylion_personol , T2.disgrifiad_math_cyfeiriad FROM myfyrwyr AS T1 JOIN cyfeiriadau_myfyrwyr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr JOIN mathau_cyfeiriad_cyfeirio AS T3 ON T2.cod_math_cyfeiriad = T3.cod_math_cyfeiriad JOIN cyfeiriadau AS T4 ON T4.id_cyfeiriad = T3.id_cyfeiriad
SELECT T1.manylion_personol , T2.disgrifiad_math_cyfeiriad FROM myfyrwyr AS T1 JOIN cyfeiriadau_myfyrwyr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr JOIN mathau_cyfeiriad_cyfeirio AS T3 ON T2.cod_math_cyfeiriad = T3.cod_math_cyfeiriad JOIN cyfeiriadau AS T4 ON T4.id_cyfeiriad = T3.id_cyfeiriad
SELECT T1.manylion_cyfeiriad , T2.data_bywgraffyddol FROM cyfeiriadau_myfyrwyr AS T1 JOIN myfyrwyr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT T1.manylion_cyfeiriad , T2.data_bywgraffyddol FROM cyfeiriadau AS T1 JOIN myfyrwyr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT T1.data_bywgraffyddol , T2.dyddiad_trawsgrifiad FROM myfyrwyr AS T1 JOIN trawsgrifiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT T1.data_bywgraffyddol , T2.dyddiad_trawsgrifiad FROM myfyrwyr AS T1 JOIN trawsgrifiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT T1.manylion_monitro_ymddygiad , T2.manylion_eraill FROM monitro_ymddygiad AS T1 JOIN myfyrwyr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.manylion_monitro_ymddygiad ORDER BY count(*) DESC LIMIT 1
SELECT count(*) , manylion_monitro_ymddygiad FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad ORDER BY count(*) DESC LIMIT 1
SELECT T1.data_bywgraffyddol , T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T2.id_myfyriwr HAVING count(*) >= 3
SELECT T1.data_bywgraffyddol , T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T2.id_myfyriwr ORDER BY count(*) DESC LIMIT 1
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T2.id_myfyriwr ORDER BY avg(T2.manylion_monitro_ymddygiad) DESC LIMIT 1
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr ORDER BY avg(T2.manylion_monitro_ymddygiad) DESC LIMIT 1
SELECT T1.data_bywgraffyddol , T2.dyddiad_digwyddiad FROM myfyrwyr AS T1 JOIN digwyddiadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT T1.data_bywgraffyddol , T2.dyddiad_digwyddiad FROM myfyrwyr AS T1 JOIN digwyddiadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT count(*) , T1.disgrifiad_math_digwyddiad , T2.disgrifiad_math_digwyddiad FROM mathau_digwyddiad_cyfeirio AS T1 JOIN digwyddiadau_myfyriwr AS T2 ON T1.cod_math_digwyddiad = T2.cod_math_digwyddiad GROUP BY T1.cod_math_digwyddiad ORDER BY count(*) DESC LIMIT 1
SELECT count(*) , T1.cod_math_digwyddiad , T2.disgrifiad_math_digwyddiad FROM digwyddiadau_myfyriwr AS T1 JOIN mathau_digwyddiad_cyfeirio AS T2 ON T1.cod_math_digwyddiad = T2.cod_math_digwyddiad GROUP BY T1.cod_math_digwyddiad ORDER BY count(*) DESC LIMIT 1
SELECT T1.manylion_cyflawniad , T2.disgrifiad_math_cyflawniad FROM cyflawniadau AS T1 JOIN math_cyflawniad_cyfeirio AS T2 ON T1.cod_math_cyflawniad = T2.cod_math_cyflawniad
SELECT manylion_cyflawniad , disgrifiad_math_cyflawniad FROM math_cyflawniad_cyfeirio
SELECT count(*) FROM dosbarthau WHERE id_myfyriwr NOT IN (SELECT id_myfyriwr FROM cyflawniadau)
SELECT count(*) FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro WHERE T2.id_myfyriwr NOT IN (SELECT id_myfyriwr FROM cyflawniadau)
SELECT dyddiad_trawsgrifiad , manylion_trawsgrifiad FROM trawsgrifiadau
SELECT dyddiad_trawsgrifiad , manylion_trawsgrifiad FROM trawsgrifiadau
SELECT cod_math_cyflawniad , manylion_cyflawniad , dyddiad_cyflawniad FROM cyflawniadau
SELECT cod_math_cyflawniad , disgrifiad_math_cyflawniad , dyddiad_cyflawniad FROM math_cyflawniad_cyfeirio
SELECT dyddiad_ac_amser_dechrau_cadwn_ol , dyddiad_ac_amser_gorffen_cadwn_ol FROM cadwn_ol
SELECT dyddiad_ac_amser_dechrau_cadwn_ol , dyddiad_ac_amser_gorffen_cadwn_ol FROM cadwn_ol
SELECT data_bywgraffyddol FROM myfyrwyr WHERE manylion_myfyriwr LIKE '%Suite%'
SELECT data_bywgraffyddol FROM myfyrwyr WHERE manylion_myfyriwr LIKE '%Suite%'
SELECT T1.manylion_athro , T2.manylion_dosbarth FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro
SELECT T1.manylion_athro , T2.manylion_dosbarth FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro
SELECT id_athro , COUNT(*) FROM dosbarthiadau GROUP BY id_athro ORDER BY COUNT(*) DESC LIMIT 1
SELECT T1.manylion_athro , COUNT(*) FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro GROUP BY T1.id_athro ORDER BY COUNT(*) DESC LIMIT 1
SELECT id_myfyriwr , count(*) FROM dosbarthau GROUP BY id_myfyriwr ORDER BY count(*) DESC LIMIT 1
SELECT id_myfyriwr , COUNT(*) FROM dosbarthau GROUP BY id_myfyriwr ORDER BY COUNT(*) DESC LIMIT 1
SELECT T1.id_myfyriwr , T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*) = 2
SELECT id_myfyriwr , manylion_eraill FROM dosbarthiadau GROUP BY id_myfyriwr HAVING sum(manylion_dosbarth) = 2
SELECT T1.cod_math_cadwn_ol , T2.disgrifiad_math_cadwn_ol FROM cadwn_ol AS T1 JOIN math_cadwn_ol_cyfeirio AS T2 ON T1.cod_math_cadwn_ol = T2.cod_math_cadwn_ol GROUP BY T1.cod_math_cadwn_ol ORDER BY count(*) DESC LIMIT 1
SELECT T1.cod_math_cadwn_ol , T2.disgrifiad_math_cadwn_ol FROM cadwn_ol AS T1 JOIN math_cadwn_ol_cyfeirio AS T2 ON T1.cod_math_cadwn_ol = T2.cod_math_cadwn_ol GROUP BY T1.cod_math_cadwn_ol ORDER BY count(*) ASC LIMIT 1
SELECT T1.data_bywgraffyddol , T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T2.swm_benthyciad > (SELECT sum(swm_benthyciad) FROM benthyciadau_myfyriwr)
SELECT T1.data_bywgraffyddol , T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T2.manylion_eraill > (SELECT sum(swm_benthyciad) FROM benthyciadau_myfyriwr)
SELECT dyddiad_benthyciad FROM benthyciadau_myfyriwr ORDER BY dyddiad_benthyciad DESC LIMIT 1
SELECT dyddiad_benthyciad FROM benthyciadau_myfyriwr ORDER BY dyddiad_benthyciad DESC LIMIT 1
SELECT data_bywgraffyddol FROM myfyrwyr WHERE id_myfyriwr IN (SELECT id_myfyriwr FROM benthyciadau_myfyriwr ORDER BY swm_benthyciad ASC LIMIT 1)
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr ORDER BY T2.swm_benthyciad LIMIT 1
SELECT T1.dyddiad_trawsgrifiad FROM trawsgrifiadau AS T1 JOIN myfyrwyr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr JOIN benthyciadau_myfyriwr AS T3 ON T1.id_trawsgrifiad = T3.id_trawsgrifiad WHERE T2.id_myfyriwr = (SELECT id_myfyriwr FROM benthyciadau_myfyriwr ORDER BY swm_benthyciad DESC LIMIT 1)
SELECT T1.dyddiad_trawsgrifiad FROM trawsgrifiadau AS T1 JOIN myfyrwyr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr JOIN benthyciadau_myfyriwr AS T3 ON T1.id_trawsgrifiad = T3.id_trawsgrifiad WHERE T3.swm_benthyciad = (SELECT max(swm_benthyciad) FROM benthyciadau_myfyriwr)
SELECT T1.manylion_athro FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro JOIN myfyrwyr AS T3 ON T2.id_myfyriwr = T3.id_myfyriwr WHERE T3.id_trawsgrifiad = (SELECT id_trawsgrifiad FROM trawsgrifiadau ORDER BY dyddiad_trawsgrifiad DESC LIMIT 1)
SELECT T1.manylion_athro FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro JOIN myfyrwyr AS T3 ON T2.id_myfyriwr = T3.id_myfyriwr JOIN trawsgrifiadau AS T4 ON T3.id_myfyriwr = T4.id_myfyriwr WHERE T4.dyddiad_trawsgrifiad = (SELECT max(dyddiad_trawsgrifiad) FROM trawsgrifiadau)
SELECT id_myfyriwr , sum(swm_benthyciad) FROM benthyciadau_myfyriwr GROUP BY id_myfyriwr
SELECT id_myfyriwr , sum(swm_benthyciad) FROM benthyciadau_myfyriwr GROUP BY id_myfyriwr
SELECT T1.id_myfyriwr , T1.data_bywgraffyddol , count(*) FROM myfyrwyr AS T1 JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr
SELECT id_myfyriwr , data_bywgraffyddol , COUNT(*) FROM dosbarthau GROUP BY id_myfyriwr
SELECT count(DISTINCT id_myfyriwr) FROM cadwn_ol
SELECT count(*) FROM cadwn_ol
SELECT T1.cod_math_cyfeiriad , T2.disgrifiad_math_cyfeiriad FROM cyfeiriadau_myfyrwyr AS T1 JOIN mathau_cyfeiriad_cyfeirio AS T2 ON T1.cod_math_cyfeiriad = T2.cod_math_cyfeiriad GROUP BY T1.cod_math_cyfeiriad ORDER BY count(*) DESC LIMIT 1
SELECT T1.disgrifiad_math_cyfeiriad , count(*) FROM mathau_cyfeiriad_cyfeirio AS T1 JOIN cyfeiriadau_myfyrwyr AS T2 ON T1.cod_math_cyfeiriad = T2.cod_math_cyfeiriad GROUP BY T1.cod_math_cyfeiriad ORDER BY count(*) DESC LIMIT 1
SELECT data_bywgraffyddol FROM myfyrwyr WHERE id_myfyriwr NOT IN ( SELECT id_myfyriwr FROM digwyddiadau_myfyriwr )
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN digwyddiadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T2.id_myfyriwr NOT IN (SELECT id_myfyriwr FROM benthyciadau_myfyriwr)
SELECT T1.dyddiad_o , T1.dyddiad_tan FROM cyfeiriadau_myfyrwyr AS T1 JOIN myfyrwyr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T2.id_myfyriwr HAVING count(*) = 2
SELECT T1.dyddiad_ac_amser_dechrau_cadwn_ol , T1.dyddiad_ac_amser_gorffen_cadwn_ol FROM cadwn_ol AS T1 JOIN myfyrwyr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T2.id_myfyriwr HAVING count(*) = 2
SELECT min(dyddiad_ac_amser_dechreu_cadwn_ol) FROM cadwn_ol
SELECT dyddiad_ac_amser_dechrau_cadwn_ol FROM cadwn_ol
SELECT enw FROM awdur
SELECT DISTINCT enw FROM awdur
SELECT enw , cyfeiriad FROM cleient
SELECT enw , cyfeiriad FROM cleient
SELECT teitl , isbn , pris_gwerthu FROM llyfr
SELECT teitl , isbn , pris_gwerthu FROM llyfr
SELECT teitl FROM llyfr
SELECT count(*) FROM llyfr
SELECT DISTINCT enw FROM awdur
SELECT count(DISTINCT enw) FROM awdur
SELECT enw FROM cleient
SELECT count(*) FROM cleient
SELECT enw , cyfeiriad FROM cleient WHERE yr_wyddor = 'yn nhrefn yr wyddor' ORDER BY enw
SELECT enw , cyfeiriad FROM cleient ORDER BY enw
SELECT teitl , enw FROM llyfr AS T1 JOIN awdur AS T2 ON T1.awdur = T2.id_awdur
SELECT T1.teitl , T2.enw FROM llyfr AS T1 JOIN awdur AS T2 ON T1.awdur = T2.id_awdur
SELECT T1.id_archeb , T2.enw FROM archebion AS T1 JOIN cleient AS T2 ON T1.id_cleient = T2.id_cleient
SELECT T1.id_archeb , T2.enw FROM archebion AS T1 JOIN cleient AS T2 ON T1.id_cleient = T2.id_cleient
SELECT enw , COUNT(*) FROM awdur GROUP BY enw
SELECT enw , count(*) FROM awdur GROUP BY enw
SELECT isbn , count(*) FROM archeb_lyfrau GROUP BY isbn
SELECT isbn , count(*) FROM archeb_lyfrau GROUP BY isbn
SELECT isbn , sum(swm) FROM archeb_lyfrau GROUP BY isbn
SELECT isbn , sum(swm) FROM archeb_lyfrau GROUP BY isbn
SELECT teitl FROM llyfr GROUP BY teitl ORDER BY count(*) DESC LIMIT 1
SELECT T1.teitl FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn GROUP BY T2.isbn ORDER BY count(*) DESC LIMIT 1
SELECT T2.teitl , T2.pris_prynu FROM archeb_lyfrau AS T1 JOIN llyfr AS T2 ON T1.isbn = T2.isbn WHERE T1.swm = (SELECT swm FROM archeb_lyfrau GROUP BY swm ORDER BY sum DESC LIMIT 1)
SELECT T1.teitl , T1.pris_prynu FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn GROUP BY T1.isbn ORDER BY sum(T2.swm) DESC LIMIT 1
SELECT T1.teitl FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn
SELECT DISTINCT T1.teitl FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn WHERE T2.swm > 1000
SELECT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.id_cleient HAVING count(*) >= 1
SELECT DISTINCT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient
SELECT enw , COUNT(*) FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.id_cleient
SELECT count(*) , T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.enw
SELECT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.enw ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.id_cleient ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw , sum(T2.swm) FROM cleient AS T1 JOIN archeb_lyfrau AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.enw
SELECT enw , sum(swm) FROM cleient AS T1 JOIN archeb_lyfrau AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.id_cleient
SELECT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.enw ORDER BY sum(T2.swm) DESC LIMIT 1
SELECT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.enw ORDER BY sum(T2.swm) DESC LIMIT 1
SELECT teitl FROM llyfr WHERE isbn NOT IN (SELECT isbn FROM archeb_lyfrau)
SELECT teitl FROM llyfr WHERE isbn NOT IN (SELECT isbn FROM archeb_lyfrau)
SELECT enw FROM cleient WHERE id_cleient NOT IN (SELECT id_cleient FROM archebion)
SELECT enw FROM cleient WHERE id_cleient NOT IN (SELECT id_cleient FROM archebion)
SELECT max(pris_gwerthu) , min(pris_gwerthu) FROM llyfr
SELECT max(pris_gwerthu) , min(pris_gwerthu) FROM llyfr
SELECT sum(pris_prynu) , sum(pris_gwerthu) FROM llyfr
SELECT sum(pris_prynu) , sum(pris_gwerthu) FROM llyfr
SELECT max(pris_gwerthu - pris_prynu) FROM llyfr
SELECT max(pris_gwerthu - pris_prynu) FROM llyfr
SELECT teitl FROM llyfr WHERE pris_gwerthu > pris_prynu
SELECT teitl FROM llyfr WHERE pris_gwerthu > (SELECT avg(pris_gwerthu) FROM llyfr)
SELECT teitl FROM llyfr ORDER BY pris_gwerthu ASC LIMIT 1
SELECT teitl FROM llyfr WHERE pris_gwerthu = (SELECT min(pris_gwerthu) FROM llyfr)
SELECT teitl FROM llyfr WHERE pris_prynu = (SELECT max(pris_prynu) FROM llyfr)
SELECT teitl FROM llyfr ORDER BY pris_prynu DESC LIMIT 1
SELECT sum(T2.pris_gwerthu) FROM llyfr AS T1 JOIN llyfr_awdur AS T2 ON T1.isbn = T2.isbn WHERE T1.teitl = "1984" AND T1.teitl = "Animal Farm"
SELECT sum(T2.pris_gwerthu) FROM llyfr AS T1 JOIN llyfr_awdur AS T2 ON T1.isbn = T2.isbn WHERE T1.teitl = "1984" AND T1.teitl = "Animal Farm"
SELECT T1.pris_gwerthu FROM llyfr AS T1 JOIN llyfr_awdur AS T2 ON T1.isbn = T2.isbn JOIN awdur AS T3 ON T2.awdur = T3.id_awdur WHERE T3.enw = "Plato"
SELECT T1.pris_gwerthu FROM llyfr AS T1 JOIN llyfr_awdur AS T2 ON T1.isbn = T2.isbn JOIN awdur AS T3 ON T2.awdurr = T3.id_awdur WHERE T3.enw = "Plato"
SELECT teitl FROM llyfr WHERE awdur = "George Orwell" ORDER BY pris_gwerthu ASC LIMIT 1
SELECT teitl FROM llyfr WHERE enw_awdur = "George Orwell" ORDER BY pris_gwerthu ASC LIMIT 1
SELECT teitl FROM llyfr WHERE awdur = "Plato" AND pris_gwerthu < (SELECT avg(pris_gwerthu) FROM llyfr)
SELECT teitl FROM llyfr WHERE teitl LIKE "%Plato%" AND pris_gwerthu < (SELECT min(pris_gwerthu) FROM llyfr)
SELECT awdur FROM llyfr WHERE teitl = "Balchder a Rhagfarn"
SELECT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.awdur WHERE T2.teitl = "Balchder a Rhagfarn"
SELECT teitl FROM llyfr WHERE awdur LIKE '%Plato%'
SELECT teitl FROM llyfr WHERE awdur LIKE "%Plato%"
SELECT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient WHERE T1.enw = "Balchder a Rhagfarn"
SELECT count(*) FROM archebion WHERE dyddiad_archeb = "2023-03-15"
SELECT id_archeb FROM archeb_lyfrau AS T1 JOIN llyfr AS T2 ON T1.isbn = T2.isbn WHERE T2.teitl = "Balchder a Rhagfarn" INTERSECT SELECT id_archeb FROM archeb_lyfrau AS T1 JOIN llyfr AS T2 ON T1.isbn = T2.isbn WHERE T2.teitl = "Y Tywysog Bach"
SELECT id_archeb FROM archeb_lyfrau WHERE isbn = "Tegau'r Ddraig" INTERSECT SELECT id_archeb FROM archeb_lyfrau WHERE isbn = "Y Tywysog Bach"
SELECT T1.isbn FROM archeb_lyfrau AS T1 JOIN archebion AS T2 ON T1.id_archeb = T2.id_archeb JOIN llyfr AS T3 ON T1.isbn = T3.isbn WHERE T2.enw = "Peter Doe" INTERSECT SELECT T1.isbn FROM archeb_lyfrau AS T1 JOIN archebion AS T2 ON T1.id_archeb = T2.id_archeb JOIN llyfr AS T3 ON T1.isbn = T3.isbn WHERE T2.enw = "James Smith"
SELECT T1.isbn FROM archeb_lyfrau AS T1 JOIN llyfr AS T2 ON T1.isbn = T2.isbn JOIN archebion AS T3 ON T1.id_archeb = T3.id_archeb JOIN client AS T4 ON T3.id_cleient = T4.id_cleient WHERE T4.enw = "Peter Doe" INTERSECT SELECT T1.isbn FROM archeb_lyfrau AS T1 JOIN llyfr AS T2 ON T1.isbn = T2.isbn JOIN archebion AS T3 ON T1.id_archeb = T3.id_archeb JOIN client AS T4 ON T3.id_cleient = T4.id_cleient WHERE T4.enw = "James Smith"
SELECT T1.teitl FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn JOIN archebion AS T3 ON T2.id_archeb = T3.id_archeb WHERE T3.enw = "Peter Doe" EXCEPT SELECT T1.teitl FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn JOIN archebion AS T3 ON T2.id_archeb = T3.id_archeb WHERE T3.enw = "James Smith"
SELECT T3.teitl FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient JOIN llyfr AS T3 ON T2.isbn = T3.isbn WHERE T1.enw = "Peter Doe" EXCEPT SELECT T3.teitl FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient JOIN llyfr AS T3 ON T2.isbn = T3.isbn WHERE T1.enw = "James Smith"
SELECT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient WHERE T2.dyddiad_dod_i_ben = "Balchder a Rhagfarn"
SELECT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient WHERE T2.dyddiad_archeb = "1998-03-11" AND T2.dyddiad_dod_i_ben = "1998-03-11"
SELECT count(*) FROM llyfr
SELECT teitl FROM llyfr ORDER BY math
SELECT teitl FROM llyfr ORDER BY tudalennau DESC
SELECT math , penodau , rhyddhau FROM llyfr
SELECT max(penodau) , min(penodau) FROM llyfr
SELECT teitl FROM llyfr WHERE teitl != "Bardd"
SELECT avg(sgor) FROM adolygiad
SELECT teitl , sgor FROM llyfr AS T1 JOIN adolygiad AS T2 ON T1.id_llyfr = T2.id_llyfr
SELECT T1.teitl FROM llyfr AS T1 JOIN adolygiad AS T2 ON T1.id_llyfr = T2.id_llyfr GROUP BY T2.id_llyfr ORDER BY count(*) DESC LIMIT 1
SELECT teitl , safle FROM llyfr AS id_llyfr JOIN adolygiad AS id_adolygiad ON id_llyfr = id_adolygiad GROUP BY id_adolygiad ORDER BY safle LIMIT 1
SELECT t1.teitl FROM llyfr AS t1 JOIN adolygiad AS t2 ON t1.id_llyfr = t2.id_llyfr ORDER BY t2.sgor DESC LIMIT 1
SELECT count(*) FROM llyfr WHERE math = "Nofel"
SELECT math , count(*) FROM llyfr GROUP BY math
SELECT math FROM llyfr GROUP BY math ORDER BY count(*) DESC LIMIT 1
SELECT math FROM llyfr GROUP BY math HAVING count(*) >= 3
SELECT T2.teitl , T1.sgor FROM adolygiad AS T1 JOIN llyfr AS T2 ON T1.id_llyfr = T2.id_llyfr ORDER BY T1.sgor
SELECT T1.teitl , T1.sain , count(*) FROM llyfr AS T1 JOIN adolygiad AS T2 ON T1.id_llyfr = T2.id_llyfr GROUP BY T1.id_llyfr
SELECT count(*) FROM llyfr WHERE id_llyfr NOT IN (SELECT id_llyfr FROM adolygiad)
SELECT math FROM llyfr WHERE tudalennau > 75 INTERSECT SELECT math FROM llyfr WHERE tudalennau < 50
SELECT count(DISTINCT math) FROM llyfr
SELECT math , teitl FROM llyfr WHERE id_llyfr NOT IN (SELECT id_llyfr FROM adolygiad)
SELECT count(*) FROM cwsmer
SELECT count(*) FROM cwsmer
SELECT enw , cenedligrwydd , lefel_aelodaeth FROM cwsmer WHERE cenedligrwydd = 'Esgynnol'
SELECT enw FROM cwsmer ORDER BY lefel_aelodaeth ASC
SELECT cenedligrwydd , credyd_cerdyn FROM cwsmer
SELECT enw , cenedligrwydd , credyd_cerdyn FROM cwsmer
SELECT enw FROM cwsmer WHERE cenedligrwydd = "Lloegr" OR cenedligrwydd = "Awstralia"
SELECT enw FROM cwsmer WHERE cenedligrwydd = "Lloegr" OR cenedligrwydd = "Awstralia"
SELECT sum(credyd_cerdyn) FROM cwsmer WHERE lefel_aelodaeth > 1
SELECT sum(credyd_cerdyn) FROM cwsmer WHERE lefel_aelodaeth > 1
SELECT credyd_cerdyn FROM cwsmer ORDER BY lefel_aelodaeth DESC LIMIT 1
SELECT credyd_cerdyn FROM cwsmer WHERE lefel_aelodaeth = "Uchaf"
SELECT cenedligrwydd , COUNT(*) FROM cwsmer GROUP BY cenedligrwydd
SELECT cenedligrwydd , COUNT(*) FROM cwsmer GROUP BY cenedligrwydd
SELECT cenedligrwydd FROM cwsmer GROUP BY cenedligrwydd ORDER BY cnt DESC LIMIT 1
SELECT cenedligrwydd FROM cwsmer GROUP BY cenedligrwydd ORDER BY count(*) DESC LIMIT 1
SELECT cenedligrwydd FROM cwsmer WHERE credyd_cerdyn < 50 INTERSECT SELECT cenedligrwydd FROM cwsmer WHERE credyd_cerdyn > 75
SELECT cenedligrwydd FROM cwsmer WHERE credyd_cerdyn > 50 INTERSECT SELECT cenedligrwydd FROM cwsmer WHERE credyd_cerdyn < 75
SELECT T1.enw , T2.enw_saig FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer
SELECT T1.enw , T2.enw_saig FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer
SELECT T1.enw , T2.enw_saig FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer ORDER BY T2.maint
SELECT T1.enw , T2.enw_saig FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer ORDER BY T2.maint
SELECT T1.enw , sum(T2.maint) FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer
SELECT T1.enw , sum(T2.maint) FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer
SELECT T1.enw , T1.cenedligrwydd FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer HAVING sum(T2.maint) > 1
SELECT T1.enw FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer HAVING sum(T2.maint) > 1
SELECT DISTINCT rheolwr FROM cangen
SELECT DISTINCT rheolwr FROM cangen
SELECT enw FROM cwsmer WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archeb_cwsmer)
SELECT enw FROM cwsmer WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archeb_cwsmer)
SELECT count(*) FROM aelod
SELECT enw , cenedligrwydd FROM aelod ORDER BY oedran ASC
SELECT enw , cenedligrwydd FROM aelod
SELECT enw FROM aelod WHERE cenedligrwydd != 'Lloegr'
SELECT enw FROM aelod WHERE oedran = 19 OR oedran = 20
SELECT enw FROM aelod ORDER BY oedran DESC LIMIT 1
SELECT cenedligrwydd , count(*) FROM aelod GROUP BY cenedligrwydd
SELECT cenedligrwydd FROM aelod GROUP BY cenedligrwydd ORDER BY count(*) DESC LIMIT 1
SELECT cenedligrwydd FROM aelod GROUP BY cenedligrwydd HAVING count(*) >= 2
SELECT T3.enw , T2.enw FROM arweinydd_tim AS T1 JOIN clwb AS T2 ON T1.id_clwb = T2.id_clwb JOIN aelod AS T3 ON T1.id_aelod = T3.id_aelod
SELECT arweinydd_tim FROM clwb WHERE safle_cyffredinol > 100
SELECT T1.enw FROM aelod AS T1 JOIN arweinydd_clwb AS T2 ON T1.id_aelod = T2.id_aelod WHERE T2.blwyddyn_ymuno < 2018
SELECT T3.enw FROM arweinydd_tim AS T1 JOIN clwb AS T2 ON T1.id_clwb = T2.id_clwb JOIN aelod AS T3 ON T1.id_aelod = T3.id_aelod WHERE T2.enw_clwb = "Houston"
SELECT enw FROM aelod WHERE id_aelod NOT IN (SELECT id_aelod FROM arweinydd_clwb)
SELECT cenedligrwydd FROM aelod WHERE oedran > 22 INTERSECT SELECT cenedligrwydd FROM aelod WHERE oedran < 19
SELECT avg(T1.oedran) FROM aelod AS T1 JOIN arweinydd_clwb AS T2 ON T1.id_aelod = T2.id_aelod
SELECT enw_clwb FROM clwb WHERE safle_cyffredinol = 'state'
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T2.id_casgliad = T1.id_casgliad JOIN is_setiau_casgliad AS T3 ON T3.id_is_set_casgliad = T2.id_is_set_casgliad
SELECT enw_is_set_casgliad FROM is_setiau_casgliad
SELECT manylion_is_set_casgliad FROM is_setiau_casgliad WHERE enw_is_set_casgliad = 'Prif gasgliad'
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T2.id_casgliad = T1.id_casgliad WHERE T2.id_is_set_casgliad = 'Prif gasgliad'
SELECT T1.enw_is_set_dogfen FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen
SELECT enw_is_set_dogfen FROM is_setiau_dogfen
SELECT manylion_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT manylion_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT perchennog FROM gwrthrychau_dogfen WHERE disgrifiad = "Casgliad Braeden"
SELECT perchennog FROM gwrthrychau_dogfen WHERE disgrifiad = 'Casgliad Braeden'
SELECT perchennog FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant = (SELECT id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau AS T1 JOIN casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T2.enw_casgliad = 'Marlin')
SELECT perchennog FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT DISTINCT disgrifiad FROM gwrthrychau_dogfen
SELECT DISTINCT disgrifiad FROM gwrthrychau_dogfen
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad JOIN gwrthrychau_dogfen AS T3 ON T2.id_gwrthrych_dogfen = T3.id_gwrthrych_dogfen WHERE T3.perchennog = "Marlin"
SELECT count(*) FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen EXCEPT SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant = 'n'
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant = "Nowher"
SELECT T1.enw_gwrthrych_dogfen , count(*) FROM gwrthrychau_dogfen AS T1 JOIN gwrthrychau_dogfen_riant AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen GROUP BY T1.enw_gwrthrych_dogfen
SELECT count(*) , id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE perchennog = ' plentyn'
SELECT enw_casgliad FROM casgliadau
SELECT enw_casgliad FROM casgliadau
SELECT disgrifiad_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau'
SELECT disgrifiad_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau'
SELECT enw_casgliad FROM casgliadau WHERE disgrifiad_casgliad = "Braf"
SELECT enw_casgliad FROM casgliadau WHERE id_casgliad_rhiant = (SELECT id_casgliad_rhiant FROM casgliadau WHERE enw_casgliad = "Braf")
SELECT enw_casgliad FROM casgliadau WHERE id_casgliad_rhiant = "null"
SELECT enw_casgliad FROM casgliadau WHERE id_casgliad NOT IN (SELECT id_casgliad_rhiant FROM casgliadau)
SELECT T1.enw_is_set_dogfen FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen GROUP BY T1.enw_is_set_dogfen HAVING count(*) > 1
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen GROUP BY id_gwrthrych_dogfen HAVING count(*) > 1
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T2.id_casgliad = T1.id_casgliad WHERE T2.id_is_set_casgliad = "Gorau"
SELECT count(*) FROM casgliadau WHERE enw_casgliad = 'Gorau'
SELECT T1.disgrifiad FROM gwrthrychau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen WHERE T2.id_is_set_dogfen = 'Ransom'
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE perchennog = 'Ransom'
SELECT id_is_set_casgliad , enw_is_set_casgliad , COUNT(*) FROM is_setiau_casgliad GROUP BY id_is_set_casgliad
SELECT id_is_set_casgliad , enw_is_set_casgliad , COUNT(*) FROM is_setiau_casgliad GROUP BY id_is_set_casgliad
SELECT gwrthrychau_dogfen.disgrifiad , count(*) FROM gwrthrychau_dogfen JOIN dogfennau_mewn_casgliadau ON gwrthrychau_dogfen.id_gwrthrych_dogfen = dogfennau_mewn_casgliadau.id_gwrthrych_dogfen JOIN is_setiau_dogfen ON gwrthrychau_dogfen.id_gwrthrych_dogfen = aelodau_is_set_dogfen.id_gwrthrych_dogfen_cysylltiedig GROUP BY gwrthrychau_dogfen.disgrifiad ORDER BY count(*) DESC LIMIT 1
SELECT id_gwrthrych_dogfen , count(*) FROM gwrthrychau_dogfen GROUP BY id_gwrthrych_dogfen
SELECT gwrthrychau_dogfen.disgrifiad , count(*) FROM gwrthrychau_dogfen JOIN dogfennau_mewn_casgliadau ON dogfennau_mewn_casgliadau.id_gwrthrych_dogfen = gwrthrychau_dogfen.id_gwrthrych_dogfen GROUP BY gwrthrychau_dogfen.disgrifiad ORDER BY count(*) ASC LIMIT 1
SELECT id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau GROUP BY id_gwrthrych_dogfen ORDER BY count(*) ASC LIMIT 1
SELECT T1.disgrifiad , count(*) FROM gwrthrychau_dogfen AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen WHERE count(*) BETWEEN 2 AND 4 GROUP BY T1.id_gwrthrych_dogfen
SELECT id_gwrthrych_dogfen , count(*) FROM dogfennau_mewn_casgliadau GROUP BY id_gwrthrych_dogfen HAVING count(*) BETWEEN 2 AND 4
SELECT DISTINCT T1.perchennog FROM gwrthrychau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen JOIN is_setiau_dogfen AS T3 ON T2.id_is_set_dogfen = T3.id_is_set_dogfen WHERE T3.enw_is_set_dogfen = 'Braeden'
SELECT DISTINCT T1.perchennog FROM gwrthrychau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen WHERE T2.id_is_set_dogfen = "Braeden"
SELECT T1.enw_is_set_dogfen FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen JOIN gwrthrychau_dogfen AS T3 ON T2.id_gwrthrych_dogfen = T3.id_gwrthrych_dogfen WHERE T3.perchennog = "Braeden"
SELECT T1.enw_is_set_dogfen FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen JOIN gwrthrychau_dogfen AS T3 ON T2.id_gwrthrych_dogfen_cysylltiedig = T3.id_gwrthrych_dogfen WHERE T3.perchennog = "Braeden"
SELECT id_is_set_dogfen , enw_is_set_dogfen , COUNT(*) FROM is_setiau_dogfen GROUP BY id_is_set_dogfen
SELECT id_is_set_dogfen , enw_is_set_dogfen , COUNT(*) FROM is_setiau_dogfen GROUP BY id_is_set_dogfen
SELECT T1.enw_is_set_dogfen , COUNT(*) FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen GROUP BY T1.id_is_set_dogfen ORDER BY COUNT(*) DESC LIMIT 1
SELECT T1.id_is_set_dogfen , T1.enw_is_set_dogfen , COUNT(*) FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen GROUP BY T1.id_is_set_dogfen ORDER BY COUNT(*) DESC LIMIT 1
SELECT T1.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen WHERE T2.id_is_set_dogfen = (SELECT id_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000')
SELECT id_gwrthrych_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT T1.enw_is_set_dogfen , T1.id_is_set_dogfen FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen
SELECT T1.enw_is_set_dogfen , T1.id_is_set_dogfen FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad JOIN gwrthrychau_dogfen AS T3 ON T2.id_gwrthrych_dogfen = T3.id_gwrthrych_dogfen WHERE T3.perchennog = 'Ransom'
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad JOIN gwrthrychau_dogfen AS T3 ON T2.id_gwrthrych_dogfen = T3.id_gwrthrych_dogfen WHERE T3.perchennog = 'Ransom'
SELECT id_casgliad , id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau
SELECT id_gwrthrych_dogfen , count(*) FROM dogfennau_mewn_casgliadau GROUP BY id_gwrthrych_dogfen
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = 'Gorau'
SELECT count(*) FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = 'Gorau'
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = "Gorau"
SELECT count(*) FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = "Gorau"
SELECT T1.enw_casgliad , T1.id_casgliad , count(*) FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad GROUP BY T1.id_casgliad ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw_casgliad , T1.id_casgliad , T2.enw_gwrthrych_dogfen , count(*) FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = 'Gorau' GROUP BY T1.id_casgliad ORDER BY count(*) DESC LIMIT 1
SELECT T1.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen JOIN is_setiau_dogfen AS T3 ON T2.id_is_set_dogfen = T3.id_is_set_dogfen WHERE T3.enw_is_set_dogfen = 'Gorau' AND T3.manylion_is_set_dogfen = 2000 INTERSECT SELECT T1.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen JOIN casgliadau AS T3 ON T2.id_casgliad = T3.id_casgliad WHERE T3.enw_casgliad
SELECT id_gwrthrych_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau for 2000' INTERSECT SELECT id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau AS T1 JOIN casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T2.enw_casgliad = 'Gorau'
SELECT id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau WHERE id_casgliad IN (SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau') EXCEPT SELECT id_gwrthrych_dogfen FROM is_setiau_dogfen WHERE manylion_is_set_dogfen = '2000'
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen NOT IN (SELECT id_gwrthrych_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau for 2000')
SELECT id_gwrthrych_dogfen FROM is_setiau_dogfen WHERE id_is_set_dogfen = (SELECT id_is_set_dogfen FROM is_setiau_dogfen ORDER BY manylion_is_set_dogfen DESC LIMIT 1) UNION SELECT id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau WHERE id_casgliad = (SELECT id_casgliad FROM casgliadau ORDER BY manylion_is_set_casgliad DESC LIMIT 1)
SELECT id_gwrthrych_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau for 2000' UNION SELECT id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau AS T1 JOIN casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T2.enw_casgliad = 'Gorau'
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T2.id_casgliad = T2.id_casgliad JOIN is_setiau_casgliad AS T3 ON T3.id_is_set_casgliad = T2.id_is_set_casgliad WHERE T3.enw_is_set_casgliad = "Gorau"
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T2.id_casgliad = T2.id_casgliad JOIN is_setiau_casgliad AS T3 ON T3.id_is_set_casgliad = T2.id_is_set_casgliad WHERE T2.id_casgliad = (SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = "Gorau")
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T2.id_casgliad = T1.id_casgliad WHERE T1.enw_casgliad = 'Gorau'
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T2.id_casgliad = T1.id_casgliad WHERE T1.enw_casgliad = 'Gorau'
SELECT T1.enw_is_set_casgliad FROM is_setiau_casgliad AS T1 JOIN casgliadau AS T2 ON T1.id_is_set_casgliad = T2.id_is_set_casgliad WHERE T2.enw_casgliad = 'Gorau'
SELECT T1.enw_is_set_casgliad FROM is_setiau_casgliad AS T1 JOIN casgliadau AS T2 ON T1.id_is_set_casgliad = T2.id_is_set_casgliad WHERE T2.enw_casgliad = 'Gorau'
SELECT count(*) FROM caneuon WHERE enw LIKE "%Cariad%"
SELECT enw FROM caneuon WHERE iaith = 'esgynnol' UNION SELECT enw FROM caneuon WHERE iaith = 'eiriadurol'
SELECT enw , iaith FROM caneuon
SELECT max(ansawdd_sain_llais) , min(ansawdd_sain_llais) FROM sgor_perfformiad
SELECT T1.ansawdd_sain_llais , T1.tempo_rhythm , T1.presenoldeb_llwyfan FROM sgor_perfformiad AS T1 JOIN cyfranogwyr AS T2 ON T1.id_cyfranogwr = T2.id WHERE T2.enw = 'Freeway'
SELECT id , iaith , artist_gwreiddiol FROM caneuon WHERE enw != 'Love'
SELECT artist_gwreiddiol , enw FROM caneuon WHERE cyfieithiad_saesneg = 'All the streets of love'
SELECT PRESENTOB_LLWYFAN FROM caneuon WHERE IAITH = 'Saesneg'
SELECT T1.id , T1.enw FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr GROUP BY T1.id HAVING count(*) >= 2
SELECT T1.id , T1.enw , T1.poblogrwydd FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr GROUP BY T1.id ORDER BY count(*) DESC
SELECT T1.id , T1.enw FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr WHERE T2.ansawdd_sain_llais = 5
SELECT T1.ansawdd_sain_llais FROM sgor_perfformiad AS T1 JOIN caneuon AS T2 ON T1.id_caneuon = T2.id WHERE T2.enw = 'Merched y Balcanau' AND T2.iaith = 'Saesneg'
SELECT T1.id , T1.enw , T2.id_cyfranogwr FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT count(*) FROM sgor_perfformiad WHERE presenoldeb_llwyfan < 7 OR presenoldeb_llwyfan > 9
SELECT count(*) FROM caneuon WHERE id NOT IN (SELECT id_caneuon FROM sgor_perfformiad)
SELECT tempo_rhythm , iaith FROM caneuon GROUP BY iaith
SELECT DISTINCT T1.enw FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr JOIN caneuon AS T3 ON T2.id_caneuon = T3.id WHERE T3.cyfieithiad_saesneg = 'Saesneg'
SELECT T1.enw , T1.poblogrwydd FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr JOIN caneuon AS T3 ON T2.id_caneuon = T3.id WHERE T3.iaith = 'Croateg' INTERSECT SELECT T1.enw , T1.poblogrwydd FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr JOIN caneuon AS T3 ON T2.id_caneuon = T3.id WHERE T3.iaith = 'Saesneg'
SELECT enw FROM caneuon WHERE cyfieithiad_saesneg LIKE "%Yw%"
SELECT T1.artist_gwreiddiol FROM sgor_perfformiad AS T1 JOIN caneuon AS T2 ON T1.id_caneuon = T2.id WHERE tempo_rhythm > 5 ORDER BY T1.ansawdd_sain_llais
SELECT count(*) FROM dinas WHERE lledred > 1000
SELECT count(*) FROM dinas
SELECT DISTINCT talaith FROM dinas
SELECT DISTINCT talaith FROM dinas
SELECT gwlad FROM dinas
SELECT count(DISTINCT gwlad) FROM dinas
SELECT enw_dinas , cod_dinas , talaith , gwlad FROM dinas
SELECT enw_dinas , cod_dinas , talaith , gwlad FROM dinas
SELECT lledred , hydred FROM dinas WHERE enw_dinas = "Baltimore"
SELECT lledred , hydred FROM dinas WHERE enw_dinas = "Baltimore"
SELECT enw_dinas FROM dinas WHERE gwlad = 'PA'
SELECT enw_dinas FROM dinas WHERE gwlad = 'PA'
SELECT enw_dinas FROM dinas WHERE gwlad = 'Canada'
SELECT count(*) FROM dinas WHERE gwlad = 'Canada'
SELECT enw_dinas FROM dinas WHERE gwlad = 'USA' ORDER BY lledred
SELECT enw_dinas FROM dinas WHERE gwlad = 'USA' ORDER BY lledred
SELECT talaith , COUNT(*) FROM dinas GROUP BY talaith
SELECT talaith , count(*) FROM dinas GROUP BY talaith
SELECT gwlad , COUNT(*) FROM dinas GROUP BY gwlad
SELECT count(*) , gwlad FROM dinas GROUP BY gwlad
SELECT gwlad FROM dinas GROUP BY gwlad HAVING count(*) >= 2
SELECT talaith FROM dinas GROUP BY talaith HAVING count(*) >= 2
SELECT gwlad FROM dinas GROUP BY gwlad ORDER BY count(*) DESC LIMIT 1
SELECT gwlad FROM dinas GROUP BY gwlad ORDER BY count(*) DESC LIMIT 1
SELECT gwlad FROM dinas GROUP BY gwlad ORDER BY count(*) DESC LIMIT 1
SELECT gwlad FROM dinas GROUP BY gwlad ORDER BY count(*) DESC LIMIT 1
SELECT enw_cyntaf , cyfenw FROM myfyriwr WHERE cod_dinas = "MD"
SELECT enw_cyntaf , cyfenw FROM myfyriwr WHERE cod_dinas = "MD"
SELECT count(*) FROM myfyriwr WHERE cod_dinas = "SH"
SELECT count(*) FROM myfyriwr WHERE cod_dinas = '841'
SELECT enw_cyntaf , prif_bwnc FROM myfyriwr WHERE cod_dinas = "22376"
SELECT enw_cyntaf , prif_bwnc FROM myfyriwr WHERE cod_dinas = "37566"
SELECT count(*) , gwlad FROM myfyriwr GROUP BY gwlad
SELECT count(*) , gwlad FROM myfyriwr GROUP BY gwlad
SELECT count(*) , cod_dinas FROM myfyriwr GROUP BY cod_dinas
SELECT count(*) , cod_dinas FROM myfyriwr GROUP BY cod_dinas
SELECT gwlad FROM myfyriwr GROUP BY gwlad ORDER BY count(*) DESC LIMIT 1
SELECT gwlad FROM myfyriwr GROUP BY gwlad ORDER BY count(*) DESC LIMIT 1
SELECT gwlad FROM myfyriwr GROUP BY gwlad ORDER BY count(*) DESC LIMIT 1
SELECT T1.gwlad FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cynghorydd GROUP BY T1.gwlad ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw_dinas FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T1.cod_dinas HAVING count(*) >= 3
SELECT T1.enw_dinas FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T1.enw_dinas HAVING count(*) >= 3
SELECT T1.talaith FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T1.talaith HAVING count(*) > 5
SELECT talaith FROM dinas GROUP BY talaith HAVING mwy_na = 5
SELECT id_myfyriwr FROM myfyriwr WHERE cod_dinas NOT IN (SELECT cod_dinas FROM dinas WHERE gwlad = 'USA')
SELECT id_myfyriwr FROM myfyriwr WHERE prif_bwnc = 'UDA'
SELECT id_myfyriwr FROM myfyriwr WHERE rhyw = 'F' AND cod_dinas = 'PA'
SELECT id_myfyriwr FROM myfyriwr WHERE oedran >= 18 AND rhyw = 'PA'
SELECT id_myfyriwr FROM myfyriwr WHERE oedran > 17 AND cynghorydd = "USA"
SELECT id_myfyriwr FROM myfyriwr WHERE enw_cyntaf NOT IN (SELECT enw_cyntaf FROM myfyriwr WHERE prif_bwnc = "US")
SELECT pellter FROM dinas WHERE enw_dinas = "BAL" INTERSECT SELECT pellter FROM dinas WHERE enw_dinas = "CHI"
SELECT pellter FROM dinas WHERE enw_dinas = "BAL" INTERSECT SELECT pellter FROM dinas WHERE enw_dinas = "CHI"
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = "Boston" AND cod_dinas2 = "Newark"
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1 = "Boston" AND cod_dinas2 = "Newark"
SELECT pellter FROM pellter_uniongyrchol GROUP BY pellter ORDER BY sum(pellter) DESC LIMIT 1
SELECT pellter FROM pellter_uniongyrchol GROUP BY cod_dinas1 , cod_dinas2 ORDER BY sum(pellter) DESC LIMIT 1
SELECT cod_dinas1 , cod_dinas2 FROM pellter_uniongyrchol ORDER BY pellter DESC LIMIT 2
SELECT cod_dinas FROM pellter_uniongyrchol ORDER BY pellter DESC LIMIT 1
SELECT cod_dinas1 , cod_dinas2 FROM pellter_uniongyrchol WHERE pellter > (SELECT avg(pellter) FROM pellter_uniongyrchol)
SELECT cod_dinas1 , cod_dinas2 FROM pellter_uniongyrchol WHERE pellter > (SELECT min(pellter) FROM pellter_uniongyrchol)
SELECT cod_dinas1 , cod_dinas2 FROM pellter_uniongyrchol WHERE pellter < 1000
SELECT cod_dinas1 , cod_dinas2 FROM pellter_uniongyrchol WHERE pellter < 1000
SELECT sum(T1.pellter) , T2.enw_dinas FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1 = T2.cod_dinas WHERE T2.enw_dinas = 'BAL'
SELECT sum(pellter) FROM dinas AS T1 JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas = T2.cod_dinas1 WHERE T2.pellter = 'bal' EXCEPT SELECT sum(pellter) FROM dinas AS T1 JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas = T2.cod_dinas2 WHERE T2.pellter = 'bal'
SELECT sum(T1.pellter) FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1 = T2.cod_dinas WHERE T2.enw_dinas = "Boston"
SELECT pellter FROM dinas AS T1 JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas = T2.cod_dinas1 WHERE T1.enw_dinas = "Boston"
SELECT enw_dinas FROM dinas WHERE enw_dinas LIKE "%Chicago%" ORDER BY lledred ASC LIMIT 1
SELECT enw_dinas FROM dinas WHERE enw_dinas = "Chicago"
SELECT enw_dinas FROM dinas WHERE enw_dinas = 'Boston' ORDER BY lledred DESC LIMIT 1
SELECT T1.enw_dinas FROM dinas AS T1 JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas = T2.cod_dinas1 WHERE T2.pellter = (SELECT max(pellter) FROM pellter_uniongyrchol) AND T1.enw_dinas = 'Boston'
SELECT cod_dinas1 , sum(pellter) FROM pellter_uniongyrchol GROUP BY cod_dinas1
SELECT cod_dinas , sum(pellter) FROM pellter_uniongyrchol GROUP BY cod_dinas
SELECT T1.enw_dinas , sum(T2.pellter) FROM dinas AS T1 JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas = T2.cod_dinas1 GROUP BY T1.cod_dinas
SELECT enw_dinas , sum(pellter) FROM dinas AS T1 JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas = T2.cod_dinas1 GROUP BY T1.cod_dinas
SELECT count(*) FROM myfyriwr WHERE enw_cyntaf = "Linda" AND cyfenw = "Smith" INTERSECT SELECT count(*) FROM myfyriwr WHERE enw_cyntaf = "Tracy" AND cyfenw = "Kim"
SELECT T1.pellter FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1 = T2.cod_dinas WHERE T2.enw_dinas = "Linda Smith" INTERSECT SELECT T1.pellter FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas2 = T2.cod_dinas WHERE T2.enw_dinas = "Tracy Kim"
SELECT enw_cyntaf , cyfenw FROM myfyriwr WHERE cyfenw = "Smith" AND enw_cyntaf = "Linda"
SELECT enw_cyntaf , cyfenw FROM myfyriwr WHERE cyfenw = "Linda Smith"
SELECT gwlad FROM myfyriwr WHERE enw_cyntaf = "Linda"
SELECT T1.gwlad FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas WHERE T2.enw_cyntaf = "Linda"
SELECT * FROM morwyr WHERE oedran > 30
SELECT enw , sgor , oedran FROM morwyr WHERE oedran > 30
SELECT enw , oedran FROM morwyr WHERE oedran > 30
SELECT enw , oedran FROM morwyr WHERE oedran > 30
SELECT T2.enw FROM archebion AS T1 JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch WHERE T1.diwrnod = 1
SELECT id_cwch FROM archebion WHERE id_morwr = 1
SELECT T2.enw FROM archebion AS T1 JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.id_cwch = 102
SELECT T2.enw FROM archebion AS T1 JOIN morwyr AS T2 ON T1.id_morwr = T2.id_morwr WHERE T1.id_cwch = 102
SELECT id_cwch FROM archebion UNION SELECT id_cwch FROM cychod
SELECT id_cwch FROM archebion
SELECT enw FROM morwyr WHERE enw LIKE '%e%'
SELECT enw FROM morwyr WHERE enw LIKE '%e%'
SELECT id_morwr FROM morwyr WHERE sgor < (SELECT min(sgor) FROM morwyr)
SELECT id_morwr FROM morwyr WHERE sgor != (SELECT min(sgor) FROM morwyr)
SELECT DISTINCT enw FROM morwyr WHERE oedran > (SELECT min(oedran) FROM morwyr WHERE sgor > 7)
SELECT DISTINCT enw FROM morwyr WHERE oedran > (SELECT min(oedran) FROM morwyr WHERE sgor > 7)
SELECT T1.enw , T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr GROUP BY T1.id_morwr HAVING count(*) >= 1
SELECT T1.enw , T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr GROUP BY T1.id_morwr HAVING count(*) >= 1
SELECT T1.enw , T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr GROUP BY T1.id_morwr HAVING count(*) > 1
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr GROUP BY T1.id_morwr HAVING count(*) >= 2
SELECT T1.id_morwr FROM archebion AS T1 JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.liw = 'cynnal' OR T2.liw = 'glas'
SELECT id_morwr FROM archebion WHERE id_cwch IN (SELECT id_cwch FROM cychod WHERE lliw = 'cynnal' OR lliw = 'glas')
SELECT T1.enw , T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.liw = 'cynnar' OR T3.liw = 'glas'
SELECT T1.enw , T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.liw = 'cynffrag' OR T3.liw = 'glas'
SELECT T1.id_morwr FROM archebion AS T1 JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.liw = 'cynnar' INTERSECT SELECT T1.id_morwr FROM archebion AS T1 JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.liw = 'glas'
SELECT T1.id_morwr FROM archebion AS T1 JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.liw = 'cynnal' INTERSECT SELECT T1.id_morwr FROM archebion AS T1 JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.liw = 'glas'
SELECT T1.enw , T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.liw = 'cynnar' INTERSECT SELECT T1.enw , T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.liw = 'glas'
SELECT T3.enw , T2.id_morwr FROM archebion AS T1 JOIN morwyr AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T1.id_cwch = T3.id_cwch WHERE T3.liw = 'cynnar' OR T3.liw = 'glas'
SELECT id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT enw , id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT enw , id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT T2.enw FROM archebion AS T1 JOIN morwyr AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T1.id_cwch = T3.id_cwch WHERE T3.liw = "Lliw 103"
SELECT T2.enw FROM archebion AS T1 JOIN morwyr AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T1.id_cwch = T3.id_cwch WHERE T3.liw = "103"
SELECT enw FROM morwyr WHERE sgor > (SELECT max(sgor) FROM morwyr WHERE enw = 'Luis')
SELECT enw FROM morwyr WHERE sgor > (SELECT max(sgor) FROM morwyr WHERE enw != "Luis")
SELECT enw FROM morwyr WHERE sgor > (SELECT max(sgor) FROM morwyr WHERE enw = "Luis")
SELECT enw FROM morwyr WHERE sgor > (SELECT max(sgor) FROM morwyr WHERE enw = 'Luis')
SELECT T1.enw , T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T1.sgor > 2
SELECT T1.enw , T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T1.sgor >= 3
SELECT enw , oedran FROM morwyr ORDER BY sgor ASC LIMIT 1
SELECT enw , oedran FROM morwyr ORDER BY oedran DESC LIMIT 1
SELECT enw FROM morwyr
SELECT count(*) FROM morwyr
SELECT avg(oedran) FROM morwyr WHERE sgor = 7
SELECT sum(oedran) FROM morwyr WHERE sgor = 7
SELECT enw FROM morwyr WHERE enw LIKE 'D%'
SELECT count(*) FROM morwyr WHERE enw LIKE 'D%'
SELECT sum(sgor) , max(oedran) FROM morwyr
SELECT sum(sgor) , max(oedran) FROM morwyr
SELECT count(*) , enw FROM cychod GROUP BY enw
SELECT id_cwch , COUNT(*) FROM archebion GROUP BY id_cwch
SELECT count(*) , id_cwch FROM archebion WHERE diwrnod > 50 GROUP BY id_cwch
SELECT count(*) , id_cwch FROM archebion WHERE diwrnod > 50 GROUP BY id_cwch
SELECT count(*) , enw FROM cychod AS T1 JOIN archebion AS T2 ON T1.id_cwch = T2.id_cwch GROUP BY T1.enw HAVING count(*) > 1
SELECT T2.enw FROM archebion AS T1 JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch GROUP BY T2.enw HAVING count(*) > 1
SELECT count(*) , id_cwch FROM archebion WHERE diwrnod > 1 GROUP BY id_cwch
SELECT count(*) , id_cwch FROM archebion WHERE id_morwr > 1 GROUP BY id_cwch
SELECT avg(T1.sgor) , avg(T1.oedran) , T2.enw FROM archebion AS T1 JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.liw = 'cynnar' GROUP BY T1.sgor
SELECT avg(T1.sgor) , avg(T1.oedran) FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T2.diwrnod = 'diwrnod coch'
SELECT enw , sgor , oedran FROM morwyr ORDER BY sgor , oedran
SELECT enw , sgor , oedran FROM morwyr ORDER BY sgor , oedran
SELECT count(*) FROM cychod
SELECT enw FROM cychod
SELECT enw FROM cychod WHERE lliw = 'cynllit'
SELECT enw FROM cychod WHERE lliw = 'cynllit'
SELECT T2.enw FROM archebion AS T1 JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch JOIN morwyr AS T3 ON T1.id_morwr = T3.id_morwr WHERE T3.oedran BETWEEN 20 AND 30
SELECT T2.enw FROM archebion AS T1 JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch JOIN morwyr AS T3 ON T1.id_morwr = T3.id_morwr WHERE T3.oedran BETWEEN 20 AND 30
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.liw = 'cynnar' AND T1.sgor > (SELECT max(sgor) FROM morwyr AS T4 JOIN archebion AS T5 ON T4.id_morwr = T5.id_morwr WHERE T5.id_cwch = (SELECT id_cwch FROM cychod WHERE liw = 'cynnar'))
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.liw = 'cynnar' AND T1.sgor > (SELECT max(sgor) FROM morwyr AS T4 JOIN archebion AS T5 ON T4.id_morwr = T5.id_morwr)
SELECT enw , sgor FROM morwyr ORDER BY sgor DESC LIMIT 1
SELECT sgor FROM morwyr ORDER BY sgor DESC LIMIT 1
SELECT T2.enw FROM archebion AS T1 JOIN morwyr AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T1.id_cwch = T3.id_cwch WHERE T3.enw = "Melon"
SELECT T2.enw FROM archebion AS T1 JOIN morwyr AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T1.id_cwch = T3.id_cwch WHERE T3.enw = "Melon"
SELECT enw , oedran FROM morwyr ORDER BY sgor
SELECT enw , oedran FROM morwyr ORDER BY sgor
SELECT model FROM clustffon ORDER BY id_clustffon DESC LIMIT 1
SELECT model FROM clustffon ORDER BY pris DESC LIMIT 1
SELECT model FROM clustffon GROUP BY dosbarth
SELECT model FROM clustffon WHERE dosbarth = 'gwneuthuriad'
SELECT dosbarth FROM clustffon GROUP BY dosbarth ORDER BY count(*) DESC LIMIT 1
SELECT dosbarth FROM clustffon GROUP BY dosbarth ORDER BY count(*) DESC LIMIT 1
SELECT dosbarth FROM clustffon GROUP BY dosbarth HAVING count(*) > 2
SELECT dosbarth FROM clustffon GROUP BY dosbarth HAVING count(*) > 2
SELECT dosbarth , max(pris) FROM clustffon GROUP BY dosbarth
SELECT dosbarth , count(*) FROM clustffon WHERE pris > 200 GROUP BY dosbarth
SELECT DISTINCT padiau_clust FROM clustffon
SELECT count(DISTINCT padiau_clust) FROM clustffon
SELECT padiau_clust FROM clustffon GROUP BY padiau_clust ORDER BY count(*) DESC LIMIT 2
SELECT T1.pris , T1.id_clustffon FROM clustffon AS T1 JOIN stoc AS T2 ON T1.id_clustffon = T2.id_clustffon GROUP BY T1.id_clustffon ORDER BY avg(T2.nifer) DESC LIMIT 2
SELECT model , dosbarth , gwneuthuriad FROM clustffon WHERE dosbarth = 'rhataf'
SELECT model , dosbarth , gwneuthuriad FROM clustffon ORDER BY pris ASC LIMIT 1
SELECT sum(pris) , gwneuthuriad FROM clustffon GROUP BY gwneuthuriad
SELECT sum(pris) , gwneuthuriad FROM clustffon GROUP BY gwneuthuriad
SELECT dosbarth FROM clustffon WHERE padiau_clust = "Powlenni" INTERSECT SELECT dosbarth FROM clustffon WHERE padiau_clust = "Padiau Cysur"
SELECT dosbarth FROM clustffon WHERE gwneuthuriad = "Powlenni" INTERSECT SELECT dosbarth FROM clustffon WHERE gwneuthuriad = "Padiau Cysur"
SELECT count(*) FROM clustffon WHERE gwneuthuriad != 'Plastig'
SELECT padiau_clust FROM clustffon WHERE gwneuthuriad != 'Plastig'
SELECT model FROM clustffon WHERE pris < (SELECT avg(pris) FROM clustffon)
SELECT model FROM clustffon WHERE pris < (SELECT avg(pris) FROM clustffon)
SELECT enw FROM siop ORDER BY dyddiad_agor
SELECT enw FROM siop ORDER BY dyddiad_agor
SELECT enw , cymdogaeth FROM siop WHERE cymdogaeth = 'Tarzana'
SELECT enw , parcio FROM siop WHERE cymdogaeth = "Tarzana"
SELECT DISTINCT cymdogaeth FROM siop
SELECT count(*) , cymdogaeth FROM siop GROUP BY cymdogaeth
SELECT cymdogaeth , sum(nifer) FROM stoc GROUP BY cymdogaeth
SELECT cymdogaeth , COUNT(*) FROM siop GROUP BY cymdogaeth
SELECT T1.enw , T1.nifer FROM stoc AS T1 JOIN siop AS T2 ON T1.id_siop = T2.id_siop GROUP BY T1.id_siop ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw , SUM(T2.nifer) FROM siop AS T1 JOIN stoc AS T2 ON T1.id_siop = T2.id_siop GROUP BY T1.id_siop
SELECT enw FROM siop WHERE id_siop NOT IN (SELECT id_siop FROM stoc)
SELECT enw FROM siop WHERE id_siop NOT IN (SELECT id_siop FROM stoc)
SELECT model FROM clustffon WHERE id_clustffon NOT IN (SELECT id_clustffon FROM stoc)
SELECT model FROM clustffon WHERE id_clustffon NOT IN (SELECT id_clustffon FROM stoc)
SELECT T1.model FROM stoc AS T1 JOIN clustffon AS T2 ON T1.id_clustffon = T2.id_clustffon GROUP BY T1.id_clustffon ORDER BY sum(T1.nifer) DESC LIMIT 1
SELECT t1.model FROM clustffon AS t1 JOIN stoc AS t2 ON t1.id_clustffon = t2.id_clustffon GROUP BY t1.model ORDER BY sum(t2.nifer) DESC LIMIT 1
SELECT T1.model FROM clustffon AS T1 JOIN stoc AS T2 ON T1.id_clustffon = T2.id_clustffon JOIN siop AS T3 ON T2.id_siop = T3.id_siop WHERE T3.enw = "Woodman"
SELECT sum(nifer) FROM stoc AS T1 JOIN siop AS T2 ON T1.id_siop = T2.id_siop WHERE T2.enw = "Woodman"
SELECT cymdogaeth FROM siop WHERE id_siop NOT IN (SELECT id_siop FROM stoc)
SELECT cymdogaeth FROM siop WHERE id_clustffon = "null"
SELECT count(*) FROM cynhadledd
SELECT count(*) FROM cynhadledd
SELECT enw_cynhadledd FROM cynhadledd
SELECT DISTINCT enw_sefydliad FROM sefydliad
SELECT enw_cynhadledd , blwyddyn , lleoliad FROM cynhadledd
SELECT enw_cynhadledd , blwyddyn , lleoliad FROM cynhadledd
SELECT enw_sefydliad , COUNT(*) FROM cynhadledd AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd = T2.id_cynhadledd GROUP BY T1.enw_sefydliad
SELECT enw_cynhadledd , COUNT(*) FROM cynhadledd GROUP BY enw_cynhadledd
SELECT blwyddyn , COUNT(*) FROM cynhadledd GROUP BY blwyddyn
SELECT count(*) FROM cynhadledd WHERE blwyddyn = 2023
SELECT blwyddyn FROM cynhadledd GROUP BY blwyddyn ORDER BY count(*) ASC LIMIT 1
SELECT blwyddyn FROM cynhadledd GROUP BY blwyddyn ORDER BY count(*) ASC LIMIT 1
SELECT lleoliad FROM cynhadledd GROUP BY lleoliad HAVING count(*) >= 2
SELECT lleoliad FROM cynhadledd GROUP BY lleoliad HAVING count(*) >= 2
SELECT enw_sefydliad , lleoliad , sefydlwyd FROM sefydliad
SELECT enw_sefydliad , lleoliad , sefydlwyd FROM sefydliad
SELECT count(*) FROM sefydliad WHERE sefydlwyd BETWEEN 1850 AND 1900
SELECT count(*) FROM sefydliad WHERE sefydlwyd BETWEEN 1850 AND 1900
SELECT enw_sefydliad , lleoliad FROM sefydliad ORDER BY sefydlwyd DESC LIMIT 1
SELECT enw_sefydliad , lleoliad FROM sefydliad ORDER BY sefydlwyd DESC LIMIT 1
SELECT T2.enw_sefydliad , count(*) FROM cyfranogiad_cynhadledd AS T1 JOIN staff AS T2 ON T1.id_staff = T2.id_staff JOIN sefydliad AS T3 ON T2.id_sefydliad = T3.id_sefydliad WHERE T3.sefydlwyd > 1800 GROUP BY T2.enw_sefydliad
SELECT T1.enw_sefydliad FROM sefydliad AS T1 JOIN staff AS T2 ON T1.id_sefydliad = T2.id_sefydliad WHERE T1.sefydlwyd > 1800 GROUP BY T1.id_sefydliad HAVING count(*) = (SELECT count(*) FROM staff AS T3 WHERE T3.id_sefydliad = T1.id_sefydliad)
SELECT enw_sefydliad FROM sefydliad WHERE id_sefydliad NOT IN (SELECT id_sefydliad FROM staff)
SELECT enw_sefydliad FROM sefydliad WHERE id_sefydliad NOT IN (SELECT id_sefydliad FROM staff)
SELECT enw FROM staff WHERE oedran > (SELECT avg(oedran) FROM staff)
SELECT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T1.oedran > (SELECT min(T1.oedran) FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff)
SELECT max(T1.oedran) , min(T1.oedran) FROM staff AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad = T2.id_sefydliad WHERE T2.enw_sefydliad = 'Unol Daleithiau America'
SELECT max(oedran) , min(oedran) FROM staff
SELECT T1.enw_sefydliad FROM sefydliad AS T1 JOIN staff AS T2 ON T1.id_sefydliad = T2.id_sefydliad WHERE T1.lleoliad = 'Canada'
SELECT T1.enw_sefydliad FROM sefydliad AS T1 JOIN staff AS T2 ON T1.id_sefydliad = T2.id_sefydliad WHERE T2.lleoliad = 'Canada'
SELECT T1.enw FROM staff AS T1 JOIN cynhadledd_cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.rol = 'Siaradwr' INTERSECT SELECT T1.enw FROM staff AS T1 JOIN cynhadledd_cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.rol = 'Noddwr'
SELECT T1.enw FROM staff AS T1 JOIN cynhadledd_cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.rol = 'Siaradwr' INTERSECT SELECT T1.enw FROM staff AS T1 JOIN cynhadledd_cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.rol = 'Noddwr'
SELECT enw FROM staff WHERE cenedligrwydd = 'ACL' INTERSECT SELECT enw FROM staff WHERE cenedligrwydd = 'NACL'
SELECT T1.enw FROM staff AS T1 JOIN cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.enw_cynhadledd = "ACL" INTERSECT SELECT T1.enw FROM staff AS T1 JOIN cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.enw_cynhadledd = "NACCL"
SELECT T1.enw FROM staff AS T1 JOIN cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.blwyddyn = 2003 OR T2.blwyddyn = 2004
SELECT T1.enw FROM staff AS T1 JOIN cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.blwyddyn = 2003 OR T2.blwyddyn = 2004
SELECT T1.enw_cynhadledd , T1.blwyddyn , COUNT(*) FROM cynhadledd AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd = T2.id_cynhadledd GROUP BY T1.id_cynhadledd
SELECT T1.enw_cynhadledd , T1.blwyddyn , COUNT(*) FROM cynhadledd AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd = T2.id_cynhadledd GROUP BY T1.id_cynhadledd
SELECT T1.enw_cynhadledd FROM cynhadledd AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd = T2.id_cynhadledd GROUP BY T1.id_cynhadledd ORDER BY count(*) DESC LIMIT 2
SELECT T2.enw_sefydliad FROM cyfranogiad_cynhadledd AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad = T2.id_sefydliad GROUP BY T1.id_sefydliad ORDER BY count(*) DESC LIMIT 2
SELECT T2.enw , T2.cenedligrwydd FROM cynhadledd AS T1 JOIN staff AS T2 ON T1.id_cynhadledd = T2.id_staff WHERE T1.rol = "ACL"
SELECT T1.enw , T1.cenedligrwydd FROM staff AS T1 JOIN cynhadledd_cynhadledd AS T2 ON T1.id_staff = T2.id_staff
SELECT T1.enw_sefydliad , T1.lleoliad FROM sefydliad AS T1 JOIN staff AS T2 ON T1.id_sefydliad = T2.id_sefydliad JOIN cynhadledd AS T3 ON T3.id_sefydliad = T1.id_sefydliad WHERE T3.blwyddyn = 2004 AND T2.cenedligrwydd = "Gwaelod"
SELECT T1.enw_sefydliad , T1.lleoliad FROM sefydliad AS T1 JOIN staff AS T2 ON T1.id_sefydliad = T2.id_sefydliad WHERE T2.cenedligrwydd = "Gweinydog" AND T1.sefydlwyd = 2004
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran ASC LIMIT 1
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC LIMIT 1
SELECT enw_peilot , oedran FROM sgiliau_peilot WHERE oedran < (SELECT avg(oedran) FROM sgiliau_peilot) ORDER BY oedran
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran > 20 ORDER BY oedran
SELECT * FROM sgiliau_peilot WHERE oedran < 30
SELECT * FROM sgiliau_peilot WHERE oedran > 30
SELECT T2.enw_peilot FROM awyrendy AS T1 JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T1.lleoliad = "Piper Cub" AND T2.oedran < 35
SELECT T2.enw_peilot FROM awyrendy AS T1 JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.oedran > 35 AND T2.enw_awyren = 'Piper Cub'
SELECT lleoliad FROM awyrendy WHERE enw_awyren = "F-14 Fighter"
SELECT lleoliad FROM awyrendy WHERE enw_awyren = "F-14 Fighter"
SELECT DISTINCT lleoliad FROM awyrendy
SELECT count(DISTINCT lleoliad) FROM awyrendy
SELECT T2.enw_awyren FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T1.enw_peilot = "Jones" AND T1.oedran = 32
SELECT T2.enw_awyren FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T1.enw_peilot = 'Jones' AND T1.oedran = 32
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran < 40
SELECT count(*) FROM sgiliau_peilot WHERE oedran > 40
SELECT T2.enw_awyren FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T1.oedran < 35 AND T2.enw_awyren = 'B-52 Bomber'
SELECT count(*) FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T1.oedran < 35 AND T2.enw_awyren = 'B-52 Bomber'
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' ORDER BY oedran ASC LIMIT 1
SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = 'Piper Cub' ORDER BY T1.oedran ASC LIMIT 1
SELECT enw_awyren FROM awyrendy GROUP BY enw_awyren ORDER BY count(*) DESC LIMIT 1
SELECT enw_awyren FROM awyrendy ORDER BY lleoliad DESC LIMIT 1
SELECT enw_awyren FROM awyrendy GROUP BY enw_awyren ORDER BY count(*) DESC LIMIT 1
SELECT enw_awyren FROM awyrendy GROUP BY enw_awyren ORDER BY sum(lleoliad) DESC LIMIT 1
SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = "Chicago"
SELECT count(*) FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = "Chicago"
SELECT T2.enw_awyren FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T1.enw_peilot = 'Smith' AND T1.oedran = 41
SELECT T2.enw_awyren FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T1.enw_peilot = 'Smith' AND T1.oedran = 41
SELECT DISTINCT enw_awyren FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren
SELECT count(DISTINCT enw_awyren) FROM sgiliau_peilot
SELECT T2.enw_awyren FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T1.enw_peilot = 'Smith'
SELECT count(*) FROM awyrendy AS T1 JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.enw_peilot = 'Smith'
SELECT T2.enw_awyren FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T1.oedran > 40
SELECT count(*) FROM sgiliau_peilot WHERE oedran > 40
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran BETWEEN 30 AND 40 ORDER BY oedran
SELECT enw_peilot , enw_awyren FROM sgiliau_peilot WHERE oedran BETWEEN 30 AND 40 ORDER BY oedran
SELECT enw_peilot , oedran FROM sgiliau_peilot ORDER BY oedran
SELECT enw_peilot FROM sgiliau_peilot GROUP BY oedran ORDER BY oedran
SELECT lleoliad FROM awyrendy GROUP BY enw_awyren
SELECT lleoliad FROM awyrendy GROUP BY enw_awyren
SELECT DISTINCT enw_awyren FROM awyrendy WHERE lleoliad = 'yr wyddor'
SELECT enw_awyren , lleoliad FROM awyrendy GROUP BY lleoliad
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran < 40 OR oedran > 30
SELECT count(*) FROM sgiliau_peilot WHERE oedran > 40 OR oedran < 30
SELECT enw_peilot , oedran FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' AND oedran > 35 UNION SELECT enw_peilot , oedran FROM sgiliau_peilot WHERE enw_awyren = 'F-14 Fighter' AND oedran < 30
SELECT enw_peilot , oedran FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' AND oedran > 35 UNION SELECT enw_peilot , oedran FROM sgiliau_peilot WHERE enw_awyren = 'F-14 Fighter' AND oedran > 30
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' EXCEPT SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'B-52 Bomber'
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' EXCEPT SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'B-52 Bomber'
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = "Piper Cub" INTERSECT SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = "B-52 Bomber"
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = "Piper Cub" INTERSECT SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = "B-52 Bomber"
SELECT oedran , avg(oedran) FROM sgiliau_peilot GROUP BY oedran ORDER BY avg(oedran) DESC LIMIT 1
SELECT sum(oedran) , max(oedran) FROM sgiliau_peilot
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = "Austin" INTERSECT SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = "Boston"
SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = "Austin" INTERSECT SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = "Boston"
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' OR enw_awyren = 'F-14 Fighter'
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' OR enw_awyren = 'F-14 Fighter'
SELECT enw_peilot , sum(oedran) , enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren
SELECT sum(oedran) , enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren
SELECT enw_awyren , count(*) FROM awyrendy GROUP BY enw_awyren
SELECT enw_awyren , count(*) FROM awyrendy GROUP BY enw_awyren
SELECT enw_peilot , enw_awyren , min(oedran) FROM sgiliau_peilot GROUP BY enw_awyren
SELECT T1.enw_peilot , T2.enw_awyren FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren GROUP BY T2.enw_awyren ORDER BY T2.enw_awyren
SELECT enw_peilot , enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren
SELECT T1.enw_awyren , T2.enw_peilot FROM awyrendy AS T1 JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren GROUP BY T1.enw_awyren
SELECT max(oedran) , enw_peilot FROM sgiliau_peilot GROUP BY enw_peilot
SELECT enw_peilot , max(oedran) FROM sgiliau_peilot GROUP BY enw_peilot
SELECT sum(T1.oedran) , T2.lleoliad FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren GROUP BY T2.lleoliad
SELECT T1.enw_awyren , T1.lleoliad , T2.enw_peilot , T2.oedran FROM awyrendy AS T1 JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren GROUP BY T1.enw_awyren
SELECT count(*) FROM sgiliau_peilot WHERE oedran < 35
SELECT DISTINCT T1.enw_peilot , T1.enw_awyren FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T1.oedran < 35 UNION SELECT T1.enw_peilot , T1.enw_awyren FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren GROUP BY T1.enw_awyren
SELECT T2.lleoliad FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T1.oedran = (SELECT min(oedran) FROM sgiliau_peilot)
SELECT T2.lleoliad FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren ORDER BY T1.oedran ASC LIMIT 1
SELECT T1.enw_peilot , T1.oedran FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = "Austin"
SELECT T1.enw_peilot , T1.oedran FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = 'Austin'
SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T1.oedran > (SELECT min(T1.oedran) FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.enw_awyren = 'Piper Cub')
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran < (SELECT max(oedran) FROM sgiliau_peilot WHERE enw_awyren = 'Piper Cub' AND lleoliad = 'Wydyr')
SELECT count(*) FROM sgiliau_peilot WHERE enw_awyren = 'F-14 Fighter'
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = 'F-14 Fighter'
SELECT enw_awyren FROM awyrendy WHERE enw_awyren LIKE '%Bomber%'
SELECT enw_awyren FROM awyrendy WHERE lleoliad LIKE "%Bomber%"
SELECT count(*) FROM sgiliau_peilot WHERE oedran > (SELECT max(oedran) FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.enw_awyren = 'Piper Cub')
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran < (SELECT min(oedran) FROM sgiliau_peilot WHERE enw_peilot = 'Piper Cub')
SELECT enw FROM dosbarth ORDER BY arwynebedd_km DESC LIMIT 1
SELECT arwynebedd_km , gwefan_llywodraeth FROM dosbarth ORDER BY poblogaeth ASC LIMIT 1
SELECT enw , poblogaeth FROM dosbarth WHERE arwynebedd_km > (SELECT avg(arwynebedd_km) FROM dosbarth)
SELECT enw , arwynebedd_km , arwynebedd_cyfartalog FROM dosbarth GROUP BY id_dosbarth ORDER BY arwynebedd_km DESC LIMIT 1
SELECT sum(poblogaeth) FROM dosbarth ORDER BY arwynebedd_km DESC LIMIT 3
SELECT id_dosbarth , enw , gwefan_llywodraeth FROM dosbarth ORDER BY poblogaeth
SELECT enw FROM dosbarth WHERE gwefan_llywodraeth LIKE '%gov%'
SELECT id_dosbarth , enw FROM dosbarth WHERE poblogaeth > 4000 OR arwynebedd_km > 3000
SELECT enw , teitl_araith FROM llefarydd
SELECT sum(pwyntiau) , sum(oedran) FROM llefarydd WHERE safle = 1
SELECT enw , pwyntiau FROM llefarydd WHERE pwyntiau > 40
SELECT enw FROM llefarydd ORDER BY oedran ASC LIMIT 1
SELECT enw , pwyntiau FROM llefarydd WHERE pwyntiau < (SELECT sum(pwyntiau) FROM llefarydd)
SELECT T2.enw FROM dosbarth_llefarydd AS T1 JOIN dosbarth AS T2 ON T1.id_dosbarth = T2.id_dosbarth GROUP BY T1.id_dosbarth ORDER BY count(*) DESC LIMIT 1
SELECT T2.enw FROM dosbarth_llefarydd AS T1 JOIN llefarydd AS T2 ON T1.id_llefarydd = T2.id_llefarydd WHERE T1.blwyddyn_dechrau < 2004
SELECT T1.enw , count(*) FROM dosbarth AS T1 JOIN dosbarth_llefarydd AS T2 ON T1.id_dosbarth = T2.id_dosbarth GROUP BY T1.id_dosbarth
SELECT T1.enw FROM dosbarth AS T1 JOIN dosbarth_llefarydd AS T2 ON T1.id_dosbarth = T2.id_dosbarth WHERE T2.safteulu = 1 INTERSECT SELECT T1.enw FROM dosbarth AS T1 JOIN dosbarth_llefarydd AS T2 ON T1.id_dosbarth = T2.id_dosbarth WHERE T2.safteulu = 2
SELECT T2.enw FROM dosbarth_llefarydd AS T1 JOIN dosbarth AS T2 ON T1.id_dosbarth = T2.id_dosbarth GROUP BY T1.id_dosbarth HAVING count(*) > 1
SELECT count(*) FROM dosbarth WHERE id_dosbarth NOT IN (SELECT id_dosbarth FROM dosbarth_llefarydd)
SELECT enw FROM llefarydd WHERE id_llefarydd NOT IN (SELECT id_llefarydd FROM dosbarth_llefarydd)
SELECT sum(T1.poblogaeth) , count(*) FROM dosbarth AS T1 JOIN dosbarth_llefarydd AS T2 ON T1.id_dosbarth = T2.id_dosbarth GROUP BY T2.id_dosbarth HAVING count(*) >= 1
SELECT teitl FROM cerfluniau ORDER BY blwyddyn DESC LIMIT 1
SELECT teitl FROM cerfluniau ORDER BY blwyddyn DESC LIMIT 1
SELECT teitl , lleoliad FROM paentiadau ORDER BY blwyddyn LIMIT 1
SELECT teitl , lleoliad FROM paentiadau ORDER BY blwyddyn LIMIT 1
SELECT teitl FROM cerfluniau WHERE lleoliad = "Oriel 226"
SELECT teitl FROM cerfluniau WHERE lleoliad = "Oriel 226"
SELECT teitl , lleoliad FROM paentiadau
SELECT teitl , lleoliad FROM paentiadau
SELECT teitl , lleoliad FROM cerfluniau
SELECT teitl , lleoliad FROM cerfluniau
SELECT cyfrwng FROM paentiadau WHERE id_paentiad = 80
SELECT cyfrwng_ar FROM paentiadau WHERE uchder_mm = 80
SELECT enw_cyntaf , cyfenw FROM artistiaid WHERE blwyddyn_geni > 1850
SELECT enw_cyntaf , cyfenw FROM artistiaid WHERE blwyddyn_geni > 1850
SELECT * FROM cerfluniau WHERE lleoliad != "Oriel 226"
SELECT teitl , blwyddyn , cyfrwng FROM cerfluniau WHERE lleoliad != "Oriel 226"
SELECT T1.enw_cyntaf , T1.cyfenw FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.blwyddyn < 1900
SELECT T1.enw_cyntaf , T1.cyfenw FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.blwyddyn < 1900
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.blwyddyn > 1920
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.blwyddyn > 1920
SELECT enw_cyntaf , cyfenw FROM artistiaid ORDER BY blwyddyn_marwolaeth DESC LIMIT 1
SELECT enw_cyntaf FROM artistiaid WHERE blwyddyn_marwolaeth = (SELECT blwyddyn_marwolaeth FROM artistiaid ORDER BY blwyddyn_marwolaeth DESC LIMIT 1)
SELECT enw_cyntaf FROM artistiaid WHERE blwyddyn_marwolaeth < blwyddyn_geni
SELECT enw_cyntaf FROM artistiaid WHERE blwyddyn_marwolaeth = (SELECT min(blwyddyn_marwolaeth) FROM artistiaid)
SELECT enw_cyntaf , blwyddyn_geni FROM artistiaid ORDER BY blwyddyn_marwolaeth DESC LIMIT 1
SELECT enw_cyntaf , blwyddyn_marwolaeth FROM artistiaid ORDER BY blwyddyn_marwolaeth DESC LIMIT 1
SELECT count(*) FROM paentiadau WHERE lleoliad = "Oriel 240"
SELECT count(*) FROM paentiadau WHERE lleoliad = "Oriel 240"
SELECT count(*) FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist WHERE T2.blwyddyn_marwolaeth = "null"
SELECT count(*) , T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr GROUP BY T1.enw_cyntaf ORDER BY T1.blwyddyn_marwolaeth LIMIT 1
SELECT T2.teitl , T2.blwyddyn FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T1.enw_cyntaf = "Mary"
SELECT T1.teitl , T1.blwyddyn FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist WHERE T2.enw_cyntaf = "Mary"
SELECT avg(lled_mm) FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist WHERE T2.blwyddyn_geni < 1850
SELECT T2.lleliad FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T1.blwyddyn_geni < 1850
SELECT T1.lleoliad , T1.cyfrwng FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist WHERE T2.enw_cyntaf = "Pablo"
SELECT T2.lleoliad , T2.cyfrwng FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T1.enw_cyntaf = "Pablo"
SELECT T1.enw_cyntaf , T1.cyfenw FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr INTERSECT SELECT T1.enw_cyntaf , T1.cyfenw FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr UNION SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd
SELECT T1.enw_cyntaf , T1.cyfenw FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'olew' INTERSECT SELECT T1.enw_cyntaf , T1.cyfenw FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'lithograffig'
SELECT T1.enw_cyntaf , T1.cyfenw FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'olew' INTERSECT SELECT T1.enw_cyntaf , T1.cyfenw FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'lithograffig'
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.blwyddyn = 1884
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.blwyddyn = 1884
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'olew' AND T2.lleoliad = 'Oriel 241'
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'olew' AND T2.lleoliad = "Oriel 241"
SELECT cyfrwng , COUNT(*) FROM paentiadau GROUP BY cyfrwng
SELECT cyfrwng , COUNT(*) FROM paentiadau GROUP BY cyfrwng
SELECT sum(uchder_mm) , cyfrwng FROM paentiadau GROUP BY cyfrwng
SELECT max(uchder_mm) , cyfrwng FROM paentiadau GROUP BY cyfrwng
SELECT count(*) , lleoliad FROM paentiadau WHERE blwyddyn < 1900 GROUP BY lleoliad
SELECT count(*) , lleoliad FROM paentiadau WHERE blwyddyn < 1900 GROUP BY lleoliad
SELECT teitl FROM paentiadau WHERE blwyddyn > 1910 AND cyfrwng = 'oleu'
SELECT teitl FROM paentiadau WHERE cyfrwng = 'olew' AND blwyddyn > 1910
SELECT id_peintiwr FROM paentiadau WHERE cyfrwng = 'olew' INTERSECT SELECT id_peintiwr FROM paentiadau WHERE cyfrwng_ar = 'Oriel 240'
SELECT id_peintiad , teitl FROM paentiadau WHERE cyfrwng = 'olew' INTERSECT SELECT id_cerflun , teitl FROM cerfluniau WHERE cyfrwng = 'olew'
SELECT teitl FROM paentiadau WHERE uchder_mm > (SELECT min(uchder_mm) FROM paentiadau)
SELECT teitl FROM paentiadau WHERE uchder_mm > (SELECT min(uchder_mm) FROM paentiadau)
SELECT id_paentiad FROM paentiadau WHERE uchyder_mm > (SELECT min(uchder_mm) FROM paentiadau WHERE lleoliad = 'Oriel 240')
SELECT id_paentiad FROM paentiadau WHERE lleoliad = "Oriel 240" ORDER BY uchder_mm DESC LIMIT 1
SELECT teitl FROM paentiadau ORDER BY blwyddyn DESC LIMIT 1
SELECT id_paentiad FROM paentiadau ORDER BY blwyddyn LIMIT 1
SELECT T1.enw_cyntaf , T1.cyfenw FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.teitl LIKE "%benyw%"
SELECT T2.enw_cyntaf FROM cerfluniau AS T1 JOIN artistiaid AS T2 ON T1.id_cerflunydd = T2.id_artist WHERE T1.teitl LIKE "%benyw%"
SELECT teitl FROM paentiadau GROUP BY lleoliad
SELECT teitl FROM paentiadau WHERE lleoliad = "yr wyddor"
SELECT teitl FROM paentiadau ORDER BY uchder_mm
SELECT teitl FROM paentiadau WHERE uchder_mm = (SELECT max(uchder_mm) FROM paentiadau)
SELECT teitl FROM paentiadau WHERE blwyddyn BETWEEN 1900 AND 1950 UNION SELECT teitl FROM cerfluniau WHERE blwyddyn BETWEEN 1900 AND 1950
SELECT teitl FROM paentiadau WHERE blwyddyn BETWEEN 1900 AND 1950 UNION SELECT teitl FROM cerfluniau WHERE blwyddyn BETWEEN 1900 AND 1950
SELECT T1.teitl , T1.blwyddyn FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist WHERE T2.id_artist = 222
SELECT T1.teitl FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist WHERE T2.enw_cyntaf = "Tudur"
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.blwyddyn < 1900 GROUP BY T1.enw_cyntaf ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T1.blwyddyn_geni < 1900 GROUP BY T1.id_artist ORDER BY count(*) DESC LIMIT 1
SELECT T2.enw_cyntaf FROM cerfluniau AS T1 JOIN artistiaid AS T2 ON T1.id_cerflunydd = T2.id_artist GROUP BY T2.enw_cyntaf ORDER BY count(*) DESC LIMIT 1
SELECT T2.enw_cyntaf FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist GROUP BY T1.id_peintiwr ORDER BY count(*) DESC LIMIT 1
SELECT teitl FROM paentiadau WHERE lled_mm < 600 OR uchder_mm > 800
SELECT teitl FROM paentiadau WHERE lled_mm < 600 OR uchder_mm > 800
SELECT lleoliad FROM paentiadau WHERE blwyddyn < 1885 OR blwyddyn > 1930
SELECT lleoliad FROM paentiadau WHERE blwyddyn < 1885 UNION SELECT lleoliad FROM paentiadau WHERE blwyddyn > 1930
SELECT id_paentiad FROM paentiadau WHERE uchder_mm > 500 AND uchder_mm < 2000
SELECT id_paentiad FROM paentiadau WHERE uchyder_mm > 500 AND lled_mm > 2000
SELECT lleoliad FROM paentiadau WHERE cyfrwng = 'panel' INTERSECT SELECT lleoliad FROM paentiadau WHERE cyfrwng_ar = 'cynfas'
SELECT lleoliad FROM paentiadau WHERE cyfrwng = 'panel' INTERSECT SELECT lleoliad FROM paentiadau WHERE cyfrwng_ar = 'cynfas'
SELECT lleoliad FROM paentiadau WHERE blwyddyn < 1885 INTERSECT SELECT lleoliad FROM paentiadau WHERE blwyddyn > 1930
SELECT lleoliad FROM paentiadau WHERE blwyddyn < 1885 INTERSECT SELECT lleoliad FROM paentiadau WHERE blwyddyn > 1930
SELECT sum(uchder_mm) , sum(lled_mm) FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = "Oriel 241"
SELECT sum(uchder_mm) , sum(lled_mm) FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = "Oriel 241"
SELECT max(uchder_mm) , id_paentiad FROM paentiadau WHERE blwyddyn < 1900
SELECT max(uchder_mm) , id_paentiad FROM paentiadau WHERE blwyddyn < 1900
SELECT max(uchder_mm) , max(lled_mm) , blwyddyn FROM paentiadau GROUP BY blwyddyn
SELECT max(uchder_mm) , max(lled_mm) , blwyddyn FROM paentiadau GROUP BY blwyddyn
SELECT sum(uchder_mm) , sum(lled_mm) , T.enw_cyntaf FROM artistiaid AS T JOIN paentiadau AS T2 ON T2.id_peintiwr = T.id_artist GROUP BY T.enw_cyntaf ORDER BY T.enw_cyntaf
SELECT T2.enw_cyntaf , sum(T1.uchder_mm) , sum(T1.lled_mm) FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist GROUP BY T2.enw_cyntaf ORDER BY T2.enw_cyntaf
SELECT T2.enw_cyntaf , COUNT(*) FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist GROUP BY T2.enw_cyntaf HAVING COUNT(*) >= 2
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr GROUP BY T1.id_artist HAVING count(*) >= 2
SELECT T1.blwyddyn_marwolaeth FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr GROUP BY T1.id_artist ORDER BY count(*) DESC LIMIT 3
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr GROUP BY T1.id_artist HAVING count(*) > 4 ORDER BY T1.blwyddyn_marwolaeth
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd GROUP BY T2.id_cerflunydd ORDER BY count(*) ASC LIMIT 1
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd GROUP BY T2.id_cerflunydd ORDER BY count(*) ASC LIMIT 1
SELECT id_paentiad , uchder_mm FROM paentiadau WHERE lleoliad = "Oriel 240" ORDER BY lled_mm DESC LIMIT 1
SELECT uchder_mm , id_paentiad FROM paentiadau WHERE lleoliad = "Oriel 240" ORDER BY uchder_mm DESC LIMIT 1
SELECT id_paentiad FROM paentiadau WHERE lleoliad = "Oriel 240" ORDER BY blwyddyn ASC
SELECT id_paentiad FROM paentiadau WHERE lleoliad = "Oriel 240" AND blwyddyn < (SELECT min(blwyddyn) FROM paentiadau WHERE lleoliad = "Oriel 240")
SELECT id_paentiad FROM paentiadau WHERE uchder_mm > (SELECT min(uchder_mm) FROM paentiadau WHERE blwyddyn > 1900)
SELECT id_paentiad FROM paentiadau WHERE blwyddyn > (SELECT max(blwyddyn) FROM paentiadau WHERE blwyddyn <= 1900)
SELECT T2.enw_cyntaf FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist WHERE T1.cyfrwng = 'olew' GROUP BY T2.enw_cyntaf ORDER BY count(*) DESC LIMIT 3
SELECT T2.enw_cyntaf FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist WHERE T1.cyfrwng = 'olew' GROUP BY T2.enw_cyntaf ORDER BY count(*) DESC LIMIT 1
SELECT teitl , lleoliad , blwyddyn FROM paentiadau WHERE cyfrwng = 'oleu' ORDER BY blwyddyn
SELECT id_paentiad , lleoliad , teitl FROM paentiadau WHERE cyfrwng = 'olew' ORDER BY blwyddyn
SELECT blwyddyn , lleoliad , teitl FROM paentiadau WHERE uchder_mm > 1000 ORDER BY teitl
SELECT blwyddyn , lleoliad , teitl FROM paentiadau WHERE uchder_mm > 1000
SELECT T1.enw_cyntaf , T1.cyfenw FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr EXCEPT SELECT T1.enw_cyntaf , T1.cyfenw FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd
SELECT T1.enw_cyntaf , T1.cyfenw FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd EXCEPT SELECT T1.enw_cyntaf , T1.cyfenw FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr
SELECT lleoliad FROM paentiadau WHERE blwyddyn < 1885 AND cyfrwng_ar != "cynfas"
SELECT teitl FROM paentiadau WHERE blwyddyn < 1885 AND cyfrwng = 'cynfas'
SELECT count(*) FROM ras
SELECT count(*) FROM ras
SELECT gyrrwr_buddugol , tim_buddugol FROM ras ORDER BY gyrrwr_buddugol , tim_buddugol
SELECT enw_gyrrwr , tim_buddugol FROM gyrrwyr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T2.enw_ras
SELECT gyrrwr_buddugol FROM ras WHERE safle_blaen != "Junior Strous"
SELECT gyrrwyr_buddugol FROM ras WHERE safle_blaen != 'Junior Strous'
SELECT enw_gyrrwr , gwneuthurwr , oedran FROM gyrrwyr ORDER BY oedran
SELECT gwneuthurwr FROM gyrrwyr GROUP BY oedran ORDER BY oedran ASC
SELECT count(*) , cystadleuydd FROM gyrrwyr WHERE oedran >= 20 GROUP BY cystadleuydd
SELECT DISTINCT cystadleuydd FROM gyrrwyr WHERE oedran >= 20
SELECT min(oedran) , max(oedran) FROM gyrrwyr
SELECT max(oedran) , min(oedran) FROM gyrrwyr
SELECT peiriant FROM gyrrwyr WHERE oedran > 20 INTERSECT SELECT peiriant FROM gyrrwyr WHERE oedran < 30
SELECT count(DISTINCT peiriant) FROM gyrrwyr WHERE oedran > 30 OR oedran < 20
SELECT enw_gyrrwr FROM gyrrwr WHERE siasi = 'ddisgynnol yr wyddor'
SELECT enw_gyrch FROM gyrwr AS enw_gyrch JOIN ras AS ras_tafylleID ON enw_gyrch.id_gyrrwr = ras_tafylleID.id_gyrrwr GROUP BY enw_gyrch.enw_gyrch
SELECT T2.enw_gyrrwr , T1.enw_ras FROM ras AS T1 JOIN gyrrwyr AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr
SELECT T1.enw_gyrrwr , T2.enw_ras FROM gyrrwyr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr
SELECT T2.enw_gyrrwr , count(*) FROM rys AS T1 JOIN gyrrwyr AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.id_gyrrwr
SELECT enw_ras FROM ras GROUP BY enw_ras HAVING count(*) = (SELECT count(*) FROM gyrrwr)
SELECT T1.oedran FROM gyrrwyr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.id_gyrrwr ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw_gyrrwr , T1.oedran FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.id_gyrrwr ORDER BY count(*) DESC LIMIT 1
SELECT T2.enw_gyrrwr , T2.oedran FROM rys AS T1 JOIN gyrwr AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.id_gyrrwr HAVING count(*) >= 2
SELECT T1.enw_gyrrwr , T1.oedran FROM gyrrwyr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T2.id_gyrrwr HAVING count(*) >= 2
SELECT T2.enw_ras FROM gyrrwyr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T1.oedran >= 26
SELECT T2.enw_ras FROM gyrrwyr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T1.oedran >= 26
SELECT enw_gyrrwr FROM gyrrwyr WHERE gwneuthurwr != 'Bugatti'
SELECT enw_gyrrwr FROM gyrrwyr WHERE gwneuthurwr != 'Bugatti'
SELECT gwneuthurwr , COUNT(*) FROM gyrrwr GROUP BY gwneuthurwr
SELECT count(*) FROM gyrrwr GROUP BY enw_gyrrwr
SELECT peiriant FROM gyrrwr GROUP BY peiriant ORDER BY count(*) DESC LIMIT 1
SELECT peiriant FROM gyrrwr GROUP BY peiriant ORDER BY count(*) DESC LIMIT 1
SELECT peiriant FROM gyrrwr GROUP BY peiriant HAVING count(*) >= 2
SELECT peiriant FROM gyrrwr GROUP BY peiriant HAVING count(*) >= 2
SELECT enw_gyrrwr FROM gyrrwyr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM ras)
SELECT enw_gyrrwr FROM gyrrwyr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM ras)
SELECT gwneuthurwr FROM gyrrwr WHERE oedran < 20 INTERSECT SELECT gwneuthurwr FROM gyrrwr WHERE oedran > 30
SELECT gwneuthurwr FROM gyrrwr WHERE oedran > 20 INTERSECT SELECT gwneuthurwr FROM gyrrwr WHERE oedran < 30
SELECT t1.enw_gyrrwr FROM gyrrwrr AS t1 JOIN ras AS t2 ON t1.id_gyrrwr = t2.id_gyrrwr GROUP BY t2.enw_gyrrwr HAVING count(*) > 1
SELECT enw_ras FROM ras GROUP BY enw_ras HAVING count(*) > 1
SELECT enw_gyrrwr FROM gyrrwyr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE safle_blaen = "James Hinchcliffe" INTERSECT SELECT enw_gyrrwr FROM gyrrwyr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE safle_blaen = "Carl Skerlong"
SELECT enw_gyrrwr FROM gyrrwyr WHERE siasi = "gywir" INTERSECT SELECT enw_gyrrwr FROM gyrrwyr WHERE siasi = "diol"
SELECT enw_gyrrwr FROM gyrrwyr WHERE enw_gyrrwr != "James Hinchcliffe"
SELECT enw_gyrrwr FROM gyrrwyr EXCEPT SELECT T2.enw_gyrrwr FROM ras AS T1 JOIN gyrrwyr AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T1.safle_blaen = "James Hinchcliffe"
SELECT count(*) FROM ieithoedd
SELECT count(*) FROM ieithoedd
SELECT enw FROM ieithoedd ORDER BY enw
SELECT enw FROM ieithoedd ORDER BY enw
SELECT enw FROM ieithoedd WHERE enw LIKE "%eg%"
SELECT enw FROM ieithoedd WHERE enw LIKE "%eg%"
SELECT enw , sgor_cyffredinol FROM gwledydd ORDER BY sgor_cyffredinol DESC
SELECT enw FROM gwledydd ORDER BY sgor_gyffredinol DESC
SELECT sum(sgor_cyfiawnder) FROM gwledydd
SELECT sum(sgor_cyffredinol) FROM gwledydd
SELECT max(sgor_iechyd) , min(sgor_iechyd) FROM gwledydd WHERE enw != "Norwy"
SELECT max(sgor_iechyd) , min(sgor_iechyd) FROM gwledydd WHERE enw != 'Norwy'
SELECT count(*) FROM ieithoedd_swyddogol
SELECT count(DISTINCT id_iaith) FROM ieithoedd_swyddogol
SELECT enw FROM gwledydd ORDER BY sgor_addysg DESC
SELECT enw FROM gwledydd ORDER BY sgor_addysg DESC
SELECT enw FROM gwledydd ORDER BY sgor_gwleidyddiaeth DESC LIMIT 1
SELECT enw FROM gwledydd ORDER BY sgor_gwleidyddiaeth DESC LIMIT 1
SELECT T1.enw , T3.enw FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_gwlad JOIN ieithoedd AS T3 ON T2.id_iaith = T3.id
SELECT T1.enw , T3.enw FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_gwlad JOIN ieithoedd AS T3 ON T2.id_iaith = T3.id
SELECT id_iaith , COUNT(*) FROM ieithoedd_swyddogol GROUP BY id_iaith HAVING COUNT(*) = (SELECT count(*) FROM ieithoedd_swyddogol)
SELECT T1.enw , count(*) FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith GROUP BY T1.id
SELECT T1.enw , T2.enw FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith GROUP BY T2.id_iaith ORDER BY count(*) DESC LIMIT 1
SELECT T2.enw FROM ieithoedd_swyddogol AS T1 JOIN ieithoedd AS T2 ON T1.id_iaith = T2.id GROUP BY T1.id_iaith ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith GROUP BY T2.id_iaith HAVING count(*) >= 2
SELECT T1.enw FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith GROUP BY T2.id_gwlad HAVING count(*) >= 2
SELECT sum(sgor_gyffredinol) FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_gwlad WHERE T2.enw = "Saesneg"
SELECT T1.sgor_gyffredinol FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_gwlad WHERE T2.id_iaith = (SELECT id FROM ieithoedd WHERE enw = 'Saesneg')
SELECT T1.enw , T2.enw FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith ORDER BY T2.enw DESC LIMIT 3
SELECT T1.enw FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith GROUP BY T2.id_iaith ORDER BY count(*) DESC LIMIT 3
SELECT T1.enw , T2.enw FROM ieithoedd AS T1 JOIN gwledydd AS T2 ON T1.id_iaith = T2.id_gwlad GROUP BY T1.enw ORDER BY avg(T2.sgor_cyffredinol) DESC
SELECT T1.enw FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith JOIN gwledydd AS T3 ON T3.id = T2.id_gwlad GROUP BY T3.enw ORDER BY avg(T3.sgor_cyffredinol)
SELECT T2.enw FROM ieithoedd_swyddogol AS T1 JOIN gwledydd AS T2 ON T1.id_gwlad = T2.id GROUP BY T1.id_gwlad ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_gwlad GROUP BY T1.enw ORDER BY count(*) DESC LIMIT 1
SELECT enw FROM ieithoedd WHERE id NOT IN (SELECT id_iaith FROM ieithoedd_swyddogol)
SELECT enw FROM ieithoedd WHERE id NOT IN (SELECT id_iaith FROM ieithoedd_swyddogol)
SELECT enw FROM gwledydd WHERE id NOT IN (SELECT id_gwlad FROM ieithoedd_swyddogol)
SELECT enw FROM gwledydd WHERE id NOT IN (SELECT id_gwlad FROM ieithoedd_swyddogol)
SELECT T1.enw FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith WHERE T2.id_gwlad = (SELECT id FROM gwledydd WHERE sgor_gyffredinol > 95) INTERSECT SELECT T1.enw FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith WHERE T2.id_gwlad = (SELECT id FROM gwledydd WHERE sgor_gyffredinol < 90)
SELECT T1.enw FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith WHERE T2.id_gwlad = (SELECT id FROM gwledydd WHERE sgor_gyffredinol > 95) INTERSECT SELECT T1.enw FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith WHERE T2.id_gwlad = (SELECT id FROM gwledydd WHERE sgor_gyffredinol < 90)
SELECT gwlad , tref_dinas FROM cyfeiriadau
SELECT gwlad , tref_dinas FROM cyfeiriadau
SELECT sir_talaith_rhanbarth FROM eiddo
SELECT sir_talaith_rhanbarth FROM cyfeiriadau
SELECT disgrifiad_nodwedd FROM nodweddion WHERE enw_nodwedd = 'pen to'
SELECT disgrifiad_nodwedd FROM nodweddion WHERE enw_nodwedd = 'pen to'
SELECT T1.enw_nodwedd , T1.disgrifiad_nodwedd FROM nodweddion AS T1 JOIN nodweddion_eiddo AS T2 ON T1.id_nodwedd = T2.id_nodwedd GROUP BY T2.id_nodwedd ORDER BY avg(T2.gwerth_nodwedd) DESC LIMIT 1
SELECT T1.enw_nodwedd , T1.disgrifiad_nodwedd FROM nodweddion AS T1 JOIN nodweddion_eiddo AS T2 ON T1.id_nodwedd = T2.id_nodwedd GROUP BY T2.id_nodwedd ORDER BY count(*) DESC LIMIT 1
SELECT count(*) FROM ystafelloedd GROUP BY id_eiddo ORDER BY count(*) ASC LIMIT 1
SELECT min(nifer_ystafelloedd) FROM eiddo
SELECT count(*) FROM eiddo WHERE mannau_parcio = 1 OR garej_ie_na = '1'
SELECT count(*) FROM eiddo WHERE mannau_parcio = 1 OR garej_ie_na = 1
SELECT T1.disgrifiad_categori_oedran FROM categoriau_oedran_cyf AS T1 JOIN defnyddwyr AS T2 ON T1.cod_categori_oedran = T2.cod_categori_oedran WHERE T2.enw_mewngofnodi LIKE '%Mam%'
SELECT T1.disgrifiad_categori_oedran FROM categoriau_oedran_cyf AS T1 JOIN defnyddwyr AS T2 ON T1.cod_categori_oedran = T2.cod_categori_oedran WHERE T2.enw_mewngofnodi LIKE '%Mam%'
SELECT T1.enw_cyntaf FROM defnyddwyr AS T1 JOIN hanes_eiddo_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr GROUP BY T1.id_defnyddiwr ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw_cyntaf FROM defnyddwyr AS T1 JOIN hanes_eiddo_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr GROUP BY T1.id_defnyddiwr ORDER BY count(*) DESC LIMIT 1
SELECT count(*) FROM ystafelloedd WHERE maint_ystafell = 'gerddi'
SELECT count(*) FROM nodweddion_eiddo WHERE disgrifiad_nodwedd_eiddo = 'gardd'
SELECT T1.tref_dinas FROM cyfeiriadau AS T1 JOIN eiddo AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_eiddo WHERE T2.disgrifiad_eiddo = 'pwll nofio'
SELECT T1.tref_dinas FROM cyfeiriadau AS T1 JOIN lluniau_eiddo AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad
SELECT id_eiddo , pris_isaf FROM eiddo ORDER BY pris_isaf ASC LIMIT 1
SELECT id_eiddo , pris_isaf FROM eiddo ORDER BY pris_isaf LIMIT 1
SELECT count(*) FROM ystafelloedd
SELECT count(*) FROM ystafelloedd
SELECT count(DISTINCT maint_ystafell) FROM ystafelloedd
SELECT count(DISTINCT maint_ystafell) FROM ystafelloedd
SELECT id_defnyddiwr , llinyn_chwilio FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING count(*) >= 2
SELECT id_defnyddiwr , sum(dilyniant_chwilio) FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING sum(dilyniant_chwilio) >= 2
SELECT max(dyddiad_ac_amser_chwilio) FROM chwiliadau_defnyddiwr
SELECT id_defnyddiwr , dyddiad_ac_amser_chwilio FROM chwiliadau_defnyddiwr ORDER BY dyddiad_ac_amser_chwilio DESC LIMIT 1
SELECT T1.dyddiad_ac_amser_chwilio , T1.llinyn_chwilio FROM chwiliadau AS T1 JOIN defnyddwyr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr GROUP BY T1.llinyn_chwilio ORDER BY count(*) DESC
SELECT llinyn_chwilio , stamp_dyddiad_ac_amser FROM chwiliadau_defnyddiwr ORDER BY llinyn_chwilio
SELECT T1.cod_post_zip FROM cyfeiriadau AS T1 JOIN eiddo AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad JOIN hanes_eiddo_defnyddiwr AS T3 ON T2.id_eiddo = T3.id_eiddo JOIN defnyddwyr AS T4 ON T3.id_defnyddiwr = T4.id_defnyddiwr GROUP BY T1.cod_post_zip ORDER BY count(*) DESC LIMIT 2
SELECT T1.cod_post_zip FROM cyfeiriadau AS T1 JOIN hanes_eiddo_defnyddiwr AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad GROUP BY T1.id_cyfeiriad HAVING count(*) >= 2
SELECT T1.cod_categori_defnyddiwr , T1.id_defnyddiwr FROM defnyddwyr AS T1 JOIN chwiliadau_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr GROUP BY T1.id_defnyddiwr HAVING count(*) = 1
SELECT id_defnyddiwr , cod_categori_defnyddiwr FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING count(*) = 1
SELECT T1.disgrifiad_categori_defnyddiwr FROM categoriu_defnyddiwr_cyf AS T1 JOIN chwiliadau_defnyddiwr AS T2 ON T1.cod_categori_defnyddiwr = T2.id_defnyddiwr ORDER BY T2.dyddiad_ac_amser_chwilio ASC LIMIT 1
SELECT T1.disgrifiad_categori_oedran FROM defnyddwyr AS T1 JOIN chwiliadau_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr ORDER BY T2.dilyniant_chwilio DESC LIMIT 1
SELECT enw_mewngofnodi FROM defnyddwyr WHERE cod_categori_oedran = 'Dinesydd Hŷn' ORDER BY enw_cyntaf
SELECT enw_mewngofnodi FROM definnyddwyr WHERE enw_cyntaf = "Gwyn" ORDER BY enw_cyntaf
SELECT count(*) FROM defnyddwyr WHERE yn_brynwr = 'yn_brynwr'
SELECT count(*) FROM chwiliadau_defnyddiwr WHERE id_defnyddiwr IN (SELECT id_defnyddiwr FROM defnyddwyr WHERE yn_brynwr = 1)
SELECT dyddiad_cofrestru FROM defnyddwyr WHERE enw_mewngofnodi = "ratione"
SELECT id_defnyddiwr FROM defnyddwyr WHERE enw_mewngofnodi = 'Ratione'
SELECT enw_cyntaf , enw_canol , cyfenw , enw_mewngofnodi FROM defnyddwyr WHERE yn_werthwr = 1
SELECT enw_cyntaf , enw_canol , cyfenw , enw_mewngofnodi FROM defnyddwyr WHERE yn_werthwr
SELECT T1.llinell_1_rhif_adeilad , T1.llinell_2_rhif_stryd , T1.tref_dinas FROM cyfeiriadau AS T1 JOIN defnyddwyr AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_defnyddiwr WHERE T2.enw_cyntaf = "Mr" OR T2.enw_cyntaf = "Ms" OR T2.enw_cyntaf = "Mrs"
SELECT T1.llinell_1_rhif_adeilad , T1.llinell_2_rhif_stryd , T1.tref_dinas FROM cyfeiriadau AS T1 JOIN categoriau_defnyddiwr_cyf AS T2 ON T1.id_defnyddiwr_perchennog = T2.id_defnyddiwr_perchennog WHERE T2.disgrifiad_categori_defnyddiwr = 'Yn Hŷn'
SELECT count(*) FROM nodweddion_eiddo GROUP BY id_eiddo HAVING count(*) >= 2
SELECT count(*) FROM nodweddion_eiddo GROUP BY id_eiddo HAVING count(*) >= 2
SELECT count(*) FROM lluniau_eiddo
SELECT count(*) , id_eiddo FROM lluniau_eiddo GROUP BY id_eiddo
SELECT T1.enw_defnyddiwr , count(*) FROM defnyddwyr AS T1 JOIN eiddo AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr_perchennog GROUP BY T1.id_defnyddiwr
SELECT id_defnyddiwr , dilyniant_llun FROM lluniau_eiddo
SELECT sum(pris_uchaf) FROM eiddo WHERE id_defnyddiwr_perchennog = (SELECT id_defnyddiwr FROM defnyddwyr WHERE yn_werthwr = 'Da') OR id_defnyddiwr_perchennog = (SELECT id_defnyddiwr FROM defnyddwyr WHERE yn_brynwr = 'Da')
SELECT sum(pris_uchaf) FROM eiddo AS T1 JOIN mathau_eiddo_cyf AS T2 ON T1.cod_math_eiddo = T2.cod_math_eiddo WHERE T2.disgrifiad_math_eiddo = 'famau sengl' OR T2.disgrifiad_math_eiddo = 'fyfyrwyr'
SELECT stamp_dyddiad , id_eiddo FROM hanes_eiddo_defnyddiwr ORDER BY stamp_dyddiad
SELECT stamp_dyddiad , enw_eiddo FROM hanes_eiddo_defnyddiwr ORDER BY stamp_dyddiad
SELECT T1.disgrifiad_math_eiddo , T1.cod_math_eiddo FROM mathau_eiddo_cyf AS T1 JOIN eiddo AS T2 ON T1.cod_math_eiddo = T2.cod_math_eiddo GROUP BY T1.cod_math_eiddo ORDER BY count(*) DESC LIMIT 1
SELECT T1.disgrifiad_math_eiddo , count(*) FROM mathau_eiddo_cyf AS T1 JOIN eiddo AS T2 ON T1.cod_math_eiddo = T2.cod_math_eiddo GROUP BY T1.cod_math_eiddo ORDER BY count(*) DESC LIMIT 1
SELECT disgrifiad_categori_oedran FROM categoriau_oedran_cyf WHERE cod_categori_oedran = 'Dros 60'
SELECT disgrifiad_categori_oedran FROM categoriau_oedran_cyf WHERE cod_categori_oedran = 'Dros 60'
SELECT maint_ystafell , count(*) FROM ystafelloedd GROUP BY maint_ystafell
SELECT count(*) , maint_ystafell FROM ystafelloedd GROUP BY maint_ystafell
SELECT T1.gwlad FROM cyfeiriadau AS T1 JOIN defnyddwyr AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_defnyddiwr WHERE T2.enw_cyntaf = "Robbie"
SELECT gwlad FROM defnyddwyr WHERE enw_cyntaf = "Robbie"
SELECT T1.enw_cyntaf , T1.enw_canol , T1.cyfenw FROM defnyddwyr AS T1 JOIN hanes_eiddo_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr
SELECT T1.enw_cyntaf , T1.enw_canol , T1.cyfenw FROM defnyddwyr AS T1 JOIN hanes_eiddo_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr WHERE T2.id_eiddo = T1.id_defnyddiwr
SELECT * FROM chwiliadau_defnyddiwr WHERE id_defnyddiwr NOT IN (SELECT id_defnyddiwr FROM hanes_eiddo_defnyddiwr)
SELECT DISTINCT llinyn_chwilio FROM chwiliadau_defnyddiwr WHERE id_defnyddiwr NOT IN (SELECT id_defnyddiwr FROM hanes_eiddo_defnyddiwr)
SELECT T1.cyfenw , T1.id_defnyddiwr FROM defnyddwyr AS T1 JOIN hanes_eiddo_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr JOIN eiddo AS T3 ON T3.id_defnyddiwr_perchennog = T2.id_defnyddiwr GROUP BY T1.id_defnyddiwr HAVING count(*) >= 2 INTERSECT SELECT T1.cyfenw , T1.id_defnyddiwr FROM defnyddwyr AS T1 JOIN chwiliadau_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr GROUP BY T1.id_defnyddiwr ORDER BY avg(T2.dilyniant_chwilio) DESC LIMIT 2
SELECT T1.cyfenw , T1.id_defnyddiwr FROM defnyddwyr AS T1 JOIN chwiliadau_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr GROUP BY T1.id_defnyddiwr HAVING count(*) >= 2
SELECT sum(pris) FROM beic WHERE pris > 780
SELECT enw_cynnyrch , pwysau FROM beic ORDER BY pris ASC
SELECT rhagras , enw , cenedl FROM beiciwr
SELECT max(pwysau) , min(pwysau) FROM beic
SELECT sum(pris) FROM beic WHERE deunydd = 'Carbon CC'
SELECT enw , canlyniad FROM beiciwr WHERE cenedl != 'Rwsia'
SELECT T1.id , T1.enw_cynnyrch , T2.enw FROM beic AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T1.id = T2.id_beic WHERE T2.blwyddyn_brynu > 2015
SELECT T1.id , T1.enw_cynnyrch FROM beic AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T2.id_beic = T1.id GROUP BY T1.id HAVING count(*) >= 4
SELECT T1.id , T1.enw FROM beiciwr AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T1.id = T2.id_beiciwr ORDER BY T2.blwyddyn_brynu DESC LIMIT 1
SELECT DISTINCT T1.enw_cynnyrch FROM beic AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T2.id_beic = T1.id JOIN beiciwr AS T3 ON T2.id_beiciwr = T3.id WHERE T3.cenedl = 'Rwsia' OR T3.cenedl = 'Prydain Fawr'
SELECT count(*) , rhagras FROM beiciwr GROUP BY rhagras
SELECT count(*) FROM beiciwr WHERE id NOT IN ( SELECT id FROM beicwyr_yn_berchen_ar_feiciau WHERE blwyddyn_brynu > 2015 )
SELECT T1.enw FROM beiciwr AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T1.id = T2.id_beiciwr WHERE T1.canlyniad > 4.21558
SELECT T1.enw , T1.pris FROM beic AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T2.id_beic = T1.id JOIN beiciwr AS T3 ON T2.id_beiciwr = T3.id WHERE T3.enw = 'Bradley Wiggins' INTERSECT SELECT T1.enw , T1.pris FROM beic AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T2.id_beic = T1.id JOIN beiciwr AS T3 ON T2.id_beiciwr = T3.id WHERE T3.enw = 'Antonio Tauler'
SELECT T2.enw , T2.cenedl , T2.canlyniad FROM beicwyr_yn_berchen_ar_feiciau AS T1 JOIN beiciwr AS T2 ON T1.id_beiciwr = T2.id WHERE T1.id_beic = (SELECT id FROM beic WHERE deunydd = 'rasio')
SELECT enw FROM beic WHERE deunydd LIKE '%ffibr%'
SELECT count(*) , enw FROM beiciwr GROUP BY enw ORDER BY count(*) DESC
SELECT flas , cyfenw FROM cwsmeriaid WHERE cyfenw = 'Cacen'
SELECT blas FROM nwyddau WHERE bwyd = 'Cacen'
SELECT enw_cyntaf , blas FROM cwsmeriaid WHERE enw_cyntaf = 'Cwci'
SELECT id , blas FROM nwyddau WHERE bwyd = 'Cwci'
SELECT id FROM nwyddau WHERE blas = 'Afal'
SELECT id FROM nwyddau WHERE blas = 'Afal'
SELECT id FROM nwyddau WHERE pris < 3
SELECT id FROM nwyddau WHERE pris < 3
SELECT DISTINCT T1.id FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer JOIN eitemau AS T3 ON T3.eitem = T2.eitem WHERE T3.eitem = 'Cacen' AND T1.cyfenw = 'Lemwn'
SELECT DISTINCT id_cwsmer FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id WHERE T2.cyfenw = 'Cacen' AND T1.eitem = 'Lemwn'
SELECT count(*) , bwyd FROM nwyddau GROUP BY bwyd
SELECT count(DISTINCT id_cwsmer) FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.derbynneb JOIN nwyddau AS T3 ON T2.eitem = T3.id WHERE T3.bwyd = 'cyfeiriad'
SELECT id FROM derbynebau GROUP BY id_cwsmer HAVING count(*) >= 15
SELECT id_cwsmer FROM derbynebau GROUP BY id_cwsmer HAVING count(*) >= 15
SELECT T1.cyfenw FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer GROUP BY T1.cyfenw HAVING count(*) > 10
SELECT cyfenw FROM cwsmeriaid GROUP BY cyfenw HAVING count(*) > 10
SELECT count(*) , cyfenw FROM cwsmeriaid GROUP BY cyfenw
SELECT count(*) FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer WHERE T1.cyfenw = 'Cacen'
SELECT flas FROM nwyddau ORDER BY pris ASC
SELECT DISTINCT blas FROM nwyddau WHERE bwyd = "croissant"
SELECT T1.eitem FROM eitemau AS T1 JOIN derbynebau AS T2 ON T1.derbynneb = T2.rhif_derbynneb JOIN cwsmeriaid AS T3 ON T2.id_cwsmer = T3.id WHERE T3.enw_cyntaf = 'John'
SELECT T1.eitem FROM eitemau AS T1 JOIN derbynebau AS T2 ON T1.derbynneb = T2.rhif_derbynneb JOIN cwsmeriaid AS T3 ON T2.id_cwsmer = T3.id WHERE T3.enw_cyntaf = 'John'
SELECT sum(pris) , max(pris) , min(pris) , bwyd FROM nwyddau GROUP BY bwyd
SELECT min(pris) , max(pris) , bwyd FROM nwyddau GROUP BY bwyd
SELECT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id WHERE T2.cyfenw = 'Cacen' INTERSECT SELECT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id WHERE T2.cyfenw = 'Cwci'
SELECT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id WHERE T2.cyfenw = 'Cacennau' INTERSECT SELECT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id WHERE T2.cyfenw = 'Chwcis'
SELECT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id WHERE T2.cyfenw = 'LOGAN' AND T2.enw_cyntaf = 'Croissant'
SELECT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id WHERE T2.enw_cyntaf = "Logan" AND T2.cyfenw = "Logan" AND T2.cyfenw = "Logan" AND T2.cyfenw = "Logan" AND T2.cyfenw = "Logan" AND T2.cyfenw = "Logan" AND T2.cyfenw = "Logan" AND T2.cyfenw = "Logan" AND T2.cyfenw = "Logan" AND T2.cyfenw = "Logan" AND T2.cyfenw = "Logan" AND T2.cyfenw = "Logan" AND T2.cyfenw = "Logan" AND T2.cyfenw = "Logan" AND T2.cyfenw = "Logan" AND T2.cyfenw = "Logan" AND T2.
SELECT T1.rhif_derbynneb , T1.dyddiad FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.eitem WHERE T2.eitem = (SELECT T4.eitem FROM eitemau AS T3 JOIN nwyddau AS T4 ON T3.eitem = T4.id ORDER BY T4.pris ASC LIMIT 1)
SELECT T1.rhif_derbynneb , T1.dyddiad FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.eitem ORDER BY T2.eitem LIMIT 1
SELECT T1.eitem FROM eitemau AS T1 JOIN nwyddau AS T2 ON T1.eitem = T2.id GROUP BY T1.eitem ORDER BY count(*) ASC LIMIT 1
SELECT T1.eitem FROM eitemau AS T1 JOIN nwyddau AS T2 ON T1.eitem = T2.id WHERE T2.bwyd = 'weithiau' GROUP BY T1.eitem ORDER BY count(*) ASC LIMIT 1
SELECT count(*) , bwyd FROM nwyddau GROUP BY bwyd
SELECT count(*) , bwyd FROM nwyddau GROUP BY bwyd
SELECT sum(pris) , bwyd FROM nwyddau GROUP BY bwyd
SELECT sum(pris) , bwyd FROM nwyddau GROUP BY bwyd
SELECT id FROM nwyddau WHERE pris > 5 AND blas = 'Bricyllen'
SELECT id FROM nwyddau WHERE pris < 5 AND blas = 'Bricyllen'
SELECT id , blas FROM nwyddau WHERE pris > 10
SELECT blas FROM nwyddau WHERE pris > 10
SELECT id , pris FROM nwyddau WHERE pris < (SELECT avg(pris) FROM nwyddau)
SELECT id , pris FROM nwyddau WHERE pris < (SELECT avg(pris) FROM nwyddau)
SELECT id FROM nwyddau WHERE pris > (SELECT min(pris) FROM nwyddau WHERE bwyd = 'Tarten')
SELECT id FROM nwyddau WHERE pris < (SELECT min(pris) FROM nwyddau)
SELECT DISTINCT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id JOIN eitemau AS T3 ON T3.derbynneb = T1.rhif_derbynneb JOIN nwyddau AS T4 ON T4.id = T3.eitem WHERE T4.pris > 13
SELECT DISTINCT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.eitem JOIN nwyddau AS T3 ON T2.eitem = T3.id WHERE T3.pris > 13
SELECT T1.dyddiad FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id JOIN eitemau AS T3 ON T3.eitem = T2.cyfenw JOIN nwyddau AS T4 ON T4.id = T3.eitem WHERE T4.pris > 15
SELECT T1.dyddiad FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id JOIN eitemau AS T3 ON T3.derbynneb = T1.rhif_derbynneb JOIN nwyddau AS T4 ON T4.id = T3.eitem WHERE T4.pris > 15
SELECT id FROM nwyddau WHERE id LIKE "%APP%"
SELECT id FROM nwyddau WHERE id LIKE "%APP%"
SELECT id , pris FROM nwyddau WHERE id = 70
SELECT id , pris FROM nwyddau WHERE id = 70
SELECT cyfenw FROM cwsmeriaid WHERE enw_cyntaf = 'Gwyn'
SELECT enw_cyntaf , cyfenw FROM cwsmeriaid
SELECT id FROM nwyddau ORDER BY id
SELECT DISTINCT id FROM nwyddau
SELECT T1.id_cwsmer FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer JOIN eitemau AS T3 ON T3.eitem = T2.rhif_derbynneb WHERE T3.eitem = 'Pastai' AND T3.trefnol = 12
SELECT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id WHERE T2.enw_cyntaf = 'Gwen' AND T2.cyfenw = 'Jones' AND T1.dyddiad = "2023-03-15"
SELECT * FROM derbynebau ORDER BY dyddiad DESC LIMIT 1
SELECT rhif_derbynneb , dyddiad FROM derbynebau ORDER BY dyddiad DESC LIMIT 1
SELECT * FROM derbynebau WHERE rhif_derbynneb = (SELECT min(rhif_derbynneb) FROM derbynebau) UNION SELECT * FROM eitemau AS T1 JOIN nwyddau AS T2 ON T1.eitem = T2.id WHERE T2.pris > 10
SELECT DISTINCT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id JOIN eitemau AS T3 ON T3.derbynneb = T1.rhif_derbynneb WHERE T3.eitem IN (SELECT id FROM nwyddau WHERE pris > 10) UNION SELECT DISTINCT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN eitemau AS T3 ON T1.rhif_derbynneb = T3.derbynneb WHERE T1.dyddiad = (SELECT max(dyddiad) FROM derbynebau)
SELECT id_cwsmer FROM derbynebau WHERE id_cwsmer IN (SELECT id FROM cwsmeriaid WHERE cyfenw = 'Cacen') INTERSECT SELECT id_cwsmer FROM derbynebau WHERE id_cwsmer IN (SELECT id FROM cwsmeriaid WHERE cyfenw = 'Cwci') AND pris BETWEEN 3 AND 7
SELECT id FROM nwyddau WHERE pris BETWEEN 3 AND 7
SELECT T1.enw_cyntaf , T1.cyfenw FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer ORDER BY T2.dyddiad ASC LIMIT 1
SELECT T1.enw_cyntaf FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer ORDER BY T2.dyddiad LIMIT 1
SELECT sum(pris) FROM nwyddau WHERE blas = 'Mwyaren Ddu' OR blas = 'Llusen'
SELECT sum(pris) FROM nwyddau WHERE blas = 'Mwyaren Ddu' OR blas = 'Llusen'
SELECT pris FROM nwyddau WHERE blas = 'Caws' ORDER BY pris DESC LIMIT 1
SELECT id FROM nwyddau WHERE blas = 'Caws' ORDER BY pris ASC LIMIT 1
SELECT max(pris) , min(pris) , avg(pris) , sum(pris) , stddev(pris) , count(*) , blas FROM nwyddau GROUP BY blas
SELECT max(pris) , min(pris) , avg(pris) , blas FROM nwyddau GROUP BY blas
SELECT min(pris) , max(pris) , bwyd FROM nwyddau GROUP BY bwyd
SELECT min(pris) , max(pris) , bwyd FROM nwyddau GROUP BY bwyd
SELECT dyddiad FROM derbynebau GROUP BY dyddiad ORDER BY count(*) DESC LIMIT 3
SELECT dyddiad FROM derbynebau GROUP BY dyddiad ORDER BY count(*) DESC LIMIT 3
SELECT T1.enw_cyntaf , count(*) FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer GROUP BY T1.enw_cyntaf ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw_cyntaf , count(*) FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT id_cwsmer , dyddiad FROM derbynebau GROUP BY dyddiad
SELECT count(DISTINCT id_cwsmer) FROM derbynebau GROUP BY dyddiad
SELECT T1.enw_cyntaf , T1.cyfenw FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer JOIN eitemau AS T3 ON T3.eitem = T2.derbynneb WHERE T3.eitem = 'Tarten' AND T3.trefnol = (SELECT T3.trefnol FROM nwyddau AS T4 JOIN eitemau AS T3 ON T3.eitem = T4.id WHERE T4.blas = 'Afal')
SELECT T1.enw_cyntaf , T1.cyfenw FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer JOIN eitemau AS T3 ON T3.eitem = T2.derbynneb WHERE T3.eitem = 'Afal'
SELECT id FROM cwsmeriaid WHERE id NOT IN (SELECT id_cwsmer FROM derbynebau WHERE dyddiad = "2023-03-15")
SELECT id FROM cwsmeriaid WHERE cyfenw = "Croissant"
SELECT id FROM nwyddau WHERE pris >= (SELECT min(pris) FROM nwyddau)
SELECT id FROM nwyddau WHERE pris >= (SELECT avg(pris) FROM nwyddau)
SELECT id FROM nwyddau WHERE pris > (SELECT avg(pris) FROM nwyddau)
SELECT id FROM nwyddau WHERE pris > 2 * (SELECT avg(pris) FROM nwyddau)
SELECT id , blas , bwyd FROM nwyddau ORDER BY pris
SELECT id , blas , bwyd , pris FROM nwyddau ORDER BY pris
SELECT id , blas FROM nwyddau ORDER BY pris
SELECT id , blas FROM nwyddau ORDER BY blas
SELECT T1.eitem FROM eitemau AS T1 JOIN nwyddau AS T2 ON T1.eitem = T2.id WHERE T2.blas = 'Siocled' GROUP BY T1.eitem HAVING count(*) > 10
SELECT eitem FROM nwyddau WHERE blas = 'Siocled' ORDER BY pris DESC LIMIT 10
SELECT blas FROM cwsmeriaid WHERE cyfenw = 'Cacen' EXCEPT SELECT blas FROM cwsmeriaid WHERE cyfenw = 'Tarten'
SELECT id FROM nwyddau WHERE id NOT IN (SELECT id FROM tarten)
SELECT T1.eitem , T1.pris FROM eitemau AS T1 JOIN nwyddau AS T2 ON T1.eitem = T2.id ORDER BY T1.pris DESC LIMIT 3
SELECT T1.eitem FROM eitemau AS T1 JOIN nwyddau AS T2 ON T1.eitem = T2.id ORDER BY T2.pris DESC LIMIT 3
SELECT id FROM cwsmeriaid WHERE cyfenw = 'Gwyn'
SELECT id FROM cwsmeriaid WHERE cyfenw = 'John'
SELECT id FROM cwsmeriaid GROUP BY id HAVING sum(pris) > 5
SELECT id_cwsmer FROM derbynebau GROUP BY id_cwsmer HAVING sum(pris) > 5
SELECT T1.dyddiad FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id WHERE T2.cyfenw = 'becws' AND T1.rhif_derbynneb > 100
SELECT T1.dyddiad FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id JOIN eitemau AS T3 ON T3.derbynneb = T1.rhif_derbynneb WHERE T3.eitem = 'becs' AND T1.amser_gwerthu > 100
SELECT count(*) FROM gyrrwr
SELECT count(*) FROM gyrwr
SELECT gwneuthuriad , COUNT(*) FROM gyrwr WHERE pwyntiau > 150 GROUP BY gwneuthuriad
SELECT gwneuthuriad , sum(pwyntiau) FROM gyrrwr GROUP BY gwneuthuriad HAVING sum(pwyntiau) > 150
SELECT gwneuthuriad , avg(oedran) FROM gyrwyr GROUP BY gwneuthuriad
SELECT count(*) , gwneuthuriad FROM gyrwr GROUP BY gwneuthuriad
SELECT avg(lapiau) FROM gyrrwr WHERE oedran > 20
SELECT sum(lapiau) FROM gyrwr WHERE oedran < 20
SELECT rheolwr , noddwr FROM tim GROUP BY perchennog_car ORDER BY perchennog_car
SELECT T1.tim , T1.gwneuthuriad , T1.rheolwr , T1.noddwr FROM tim AS T1 JOIN gyrrwr_tim AS T2 ON T1.id_tim = T2.id_tim GROUP BY T1.perchennog_car ORDER BY T1.perchennog_car
SELECT gwneuthuriad FROM tim GROUP BY gwneuthuriad HAVING count(*) > 1
SELECT gwneuthuriad FROM tim GROUP BY gwneuthuriad HAVING count(*) > 1
SELECT T2.tim FROM gyrrwr AS T1 JOIN gyrrwr_tim AS T3 ON T1.id_gyrrwr = T3.id_gyrrwr JOIN tim AS T2 ON T2.id_tim = T3.id_tim WHERE T1.perchennog_car = "Buddy Arrington"
SELECT T2.tim FROM gyrrwr AS T1 JOIN gyrrwr_tim AS T3 ON T1.id_gyrrwr = T3.id_gyrrwr JOIN tim AS T2 ON T2.id_tim = T3.id_tim WHERE T1.perchennog_car = "Buddy Arrington"
SELECT max(pwyntiau) , min(pwyntiau) FROM gyrwyr
SELECT max(pwyntiau) , min(pwyntiau) FROM gyrwr
SELECT count(*) FROM gyrrwr WHERE pwyntiau < 150
SELECT count(*) FROM gyrwr WHERE pwyntiau < 150
SELECT gyrwr , oedran FROM gyrwr ORDER BY oedran ASC
SELECT gyrrwr FROM gyrwr ORDER BY oedran ASC
SELECT gyrwr FROM gyrwr ORDER BY pwyntiau DESC
SELECT * FROM gyrrwr ORDER BY pwyntiau DESC
SELECT gyrwr , gwlad FROM gyrwr
SELECT gyrrwr , gwlad FROM gyrrwr
SELECT T1.pwyntiau FROM gyrwr AS T1 JOIN gwlad AS T2 ON T1.gwlad = T2.gwlad WHERE T2.prifddinas = "Dulyn" ORDER BY T1.pwyntiau DESC LIMIT 1
SELECT T1.pwyntiau FROM gyrwyr AS T1 JOIN gwlad AS T2 ON T1.gwlad = T2.gwlad WHERE T2.prifddinas = "Dulyn" ORDER BY T1.pwyntiau DESC LIMIT 1
SELECT avg(T1.oedran) FROM gyrwr AS T1 JOIN gwlad AS T2 ON T1.gwlad = T2.id_gwlad WHERE T2.iaith_frodorol_swyddogol = "Saesneg"
SELECT avg(T1.oedran) FROM gyrwyr AS T1 JOIN gwlad AS T2 ON T1.gwlad = T2.gwlad WHERE T2.iaith_frodorol_swyddogol = "Saesneg"
SELECT T1.gwlad FROM gyrwr AS T1 JOIN gyrrwr_tim AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T1.pwyntiau > 150
SELECT gwlad FROM gyrwr WHERE pwyntiau > 150
SELECT T1.prifddinas , T1.gwlad FROM gwlad AS T1 JOIN gyrrwr AS T2 ON T1.id_gwlad = T2.gwlad ORDER BY T2.pwyntiau DESC LIMIT 1
SELECT T1.prifddinas FROM gwlad AS T1 JOIN gyrrwr AS T2 ON T1.id_gwlad = T2.gwlad ORDER BY T2.pwyntiau DESC LIMIT 1
SELECT gwneuthuriad , COUNT(*) FROM gyrwr GROUP BY gwneuthuriad
SELECT gwneuthuriad , COUNT(*) FROM gyrwr GROUP BY gwneuthuriad
SELECT gwneuthuriad FROM gyrrwr GROUP BY gwneuthuriad ORDER BY count(*) DESC LIMIT 1
SELECT gwneuthuriad FROM gyrrwr GROUP BY gwneuthuriad ORDER BY count(*) DESC LIMIT 1
SELECT T1.gwneuthuriad FROM gyrrwr AS T1 JOIN gyrrwr_tim AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.gwneuthuriad HAVING count(*) >= 3
SELECT gwneuthuriad FROM gyrrwr GROUP BY gwneuthuriad HAVING count(*) >= 3
SELECT tim FROM tim WHERE id_tim NOT IN (SELECT id_tim FROM gynhyrchnu)
SELECT tim FROM tim WHERE id_tim NOT IN (SELECT id_tim FROM gyrrwr_tim)
SELECT gwlad FROM gyrwr WHERE gwneuthuriad = "Dodge" INTERSECT SELECT gwlad FROM gyrwr WHERE gwneuthuriad = "Chevrolet"
SELECT T1.gwlad FROM gyrwr AS T1 JOIN gwrw AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T1.gwneuthuriad = "Dodge" INTERSECT SELECT T1.gwlad FROM gyrwr AS T1 JOIN gwrw AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T1.gwneuthuriad = "Chevrolet"
SELECT sum(pwyntiau) , avg(pwyntiau) FROM gyrrwr
SELECT sum(pwyntiau) , sum(car) FROM gyrwr
SELECT id_gyrrwr FROM gyrrwr GROUP BY id_gyrrwr HAVING count(*) = (SELECT count(*) FROM gyrrwr)
SELECT gwlad FROM gwryr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM gwryr)
SELECT t1.tim , t1.rheolwr , t1.noddwr FROM tim AS t1 JOIN gyrrwr_tim AS t2 ON t1.id_tim = t2.id_tim GROUP BY t1.id_tim ORDER BY count(*) DESC LIMIT 1
SELECT T2.tim , T1.noddwr , T1.gwneuthuriad FROM gyrrwr_tim AS T1 JOIN tim AS T2 ON T1.id_tim = T2.id_tim GROUP BY T1.id_tim ORDER BY count(*) DESC LIMIT 1
SELECT T2.rheolwr , T2.perchennog_car FROM gyrrwr_tim AS T1 JOIN tim AS T2 ON T1.id_tim = T2.id_tim GROUP BY T1.id_tim ORDER BY count(*) LIMIT 2
SELECT T2.rheolwr , T2.perchennog_car FROM gyrrwr_tim AS T1 JOIN tim AS T2 ON T1.id_tim = T2.id_tim GROUP BY T1.id_tim HAVING count(*) >= 2
SELECT count(*) FROM sefydliad
SELECT count(*) FROM sefydliad
SELECT enw FROM sefydliad WHERE dinas = "Eswyn"
SELECT enw , dinas FROM sefydliad WHERE Dinas = "Wydyr"
SELECT enw , talaith FROM sefydliad WHERE sefydlwyd > 2020
SELECT enw , talaith FROM sefydliad ORDER BY trefnwyd
SELECT dinas , talaith FROM sefydliad
SELECT dinas , talaith FROM sefydliad
SELECT max(cofrestriad) , min(cofrestriad) FROM sefydliad
SELECT max(cofrestriad) , min(cofrestriad) FROM sefydliad
SELECT cysylltiad FROM sefydliad WHERE dinas != "Vancouver"
SELECT cysylltiad FROM sefydliad WHERE dinas != 'Vancouver'
SELECT stadiwm FROM sefydliad ORDER BY capasiti DESC
SELECT stadiwm FROM sefydliad ORDER BY capasiti DESC
SELECT stadiwm FROM sefydliad ORDER BY cofrestriad DESC LIMIT 1
SELECT stadiwm FROM sefydliad ORDER BY cofrestriad DESC LIMIT 1
SELECT enw , llysenw FROM sefydliad
SELECT enw , llysenw FROM sefydliad
SELECT llysenw FROM pencampwriaeth ORDER BY cofrestriad ASC LIMIT 1
SELECT llysenw FROM pencampwriaeth ORDER BY cofrestriad ASC LIMIT 1
SELECT enw , talaith FROM sefydliad GROUP BY talaith ORDER BY nifer_pencampwriaethau DESC LIMIT 1
SELECT T1.enw FROM sefydliad AS T1 JOIN pencampwriaeth AS T2 ON T1.id_sefydliad = T2.id_sefydliad GROUP BY T2.id_sefydliad ORDER BY nifer_pencampwriaethau DESC
SELECT T1.enw FROM sefydliad AS T1 JOIN pencampwriaeth AS T2 ON T1.id_sefydliad = T2.id_sefydliad GROUP BY T2.id_sefydliad HAVING count(*) >= 1
SELECT T1.enw FROM sefydliad AS T1 JOIN pencampwriaeth AS T2 ON T1.id_sefydliad = T2.id_sefydliad GROUP BY T2.id_sefydliad HAVING count(*) >= 1
SELECT sum(nifer_pencampwriaethau) FROM pencampwriaeth AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad = T2.id_sefydliad WHERE T2.cysylltiad = 'Cyhoeddus'
SELECT sum(nifer_pencampwriaethau) FROM pencampwriaeth AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad = T2.id_sefydliad WHERE T2.cysylltiad = 'Cyhoeddus'
SELECT cysylltiad , COUNT(*) FROM sefydliad GROUP BY cysylltiad
SELECT count(*) , cysylltiad FROM sefydliad GROUP BY cysylltiad
SELECT cysylltiad FROM sefydliad GROUP BY cysylltiad ORDER BY count(*) DESC LIMIT 1
SELECT cysylltiad FROM sefydliad GROUP BY cysylltiad ORDER BY count(*) DESC LIMIT 1
SELECT yr_flynyddoedd FROM sefydliad GROUP BY yr_flynyddoedd HAVING count(*) > 1
SELECT yr_blwyddyn , COUNT(*) FROM sefydliad GROUP BY yr_blwyddyn HAVING COUNT(*) > 1
SELECT enw FROM sefydliad WHERE capasiti > 100
SELECT enw FROM sefydliad ORDER BY capasiti DESC
SELECT sum(cofrestriad) FROM sefydliad WHERE dinas = "Vancouver" OR dinas = "Calgary"
SELECT * FROM sefydliad WHERE dinas = 'Vancouver' OR dinas = 'Calgary'
SELECT talaith FROM sefydliad WHERE sefydlwyd < 1920 INTERSECT SELECT talaith FROM sefydliad WHERE sefydlwyd > 1950
SELECT DISTINCT talaith FROM sefydliad WHERE sefydlwyd > 1920 INTERSECT SELECT DISTINCT talaith FROM sefydliad WHERE sefydlwyd < 1950
SELECT count(DISTINCT talaith) FROM sefydliad
SELECT count(DISTINCT talaith) FROM sefydliad
SELECT * FROM warysau
SELECT * FROM warysau
SELECT DISTINCT cynnwys FROM warysau WHERE lleoliad = 'Efrog Newydd'
SELECT DISTINCT cynnwys FROM bocsys WHERE warws = 100
SELECT cynnwys FROM bocsys WHERE gwerth > 150
SELECT cynnwys FROM bocsys WHERE gwerth > 150
SELECT warws , sum(gwerth) FROM bocsys GROUP BY warws
SELECT sum(gwerth) , warws FROM bocsys GROUP BY warws
SELECT sum(gwerth) , sum(cynnwys) FROM bocsys
SELECT sum(gwerth) , sum(cynnwys) FROM bocsys
SELECT sum(capasiti) FROM warysau
SELECT sum(capasiti) FROM warysau
SELECT cynnwys , sum(gwerth) , max(gwerth) FROM bocsys GROUP BY cynnwys
SELECT gwerth , cynnwys , sum(gwerth) , max(gwerth) FROM bocsys GROUP BY cynnwys
SELECT cynnwys , sum(gwerth) FROM bocsys GROUP BY cynnwys ORDER BY sum(gwerth) DESC LIMIT 1
SELECT cynnwys FROM bocsys ORDER BY gwerth DESC LIMIT 1
SELECT sum(gwerth) FROM bocsys
SELECT sum(gwerth) FROM bocsys
SELECT DISTINCT cynnwys FROM bocsys
SELECT DISTINCT cynnwys FROM bocsys
SELECT cynnwys , count(*) FROM bocsys GROUP BY cynnwys
SELECT DISTINCT cynnwys FROM bocsys
SELECT DISTINCT lleoliad FROM warysau
SELECT DISTINCT lleoliad FROM warysau
SELECT T1.cynnwys FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = "Chicago" OR T2.lleoliad = "Efrog Newydd"
SELECT T1.cod FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T1.lleoliad = "Chicago" OR T1.lleoliad = "Efrog Newydd"
SELECT sum(b.gwerth) FROM warysau AS a JOIN bocsys AS b ON a.cod = b.warws WHERE a.lleoliad = 'Chicago' OR a.lleoliad = 'Efrog Newydd'
SELECT sum(gwerth) FROM warysau WHERE lleoliad = 'Chicago' OR lleoliad = 'Efrog Newydd'
SELECT cynnwys FROM warysau WHERE lleoliad = 'Chicago' INTERSECT SELECT cynnwys FROM warysau WHERE lleoliad = 'Efrog Newydd'
SELECT lleoliad FROM warysau WHERE lleoliad = 'Chicago' INTERSECT SELECT lleoliad FROM warysau WHERE lleoliad = 'Efrog Newydd'
SELECT cynnwys FROM bocsys WHERE gwerth > (SELECT max(gwerth) FROM bocsys WHERE warws = 10)
SELECT cynnwys FROM warysau WHERE lleoliad LIKE "%Efrog Newydd%"
SELECT lleoliad FROM warysau WHERE cynnwys = 'Cerrig' AND lleoliad != 'Siswrn'
SELECT DISTINCT T1.lleoliad FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T1.lleoliad = 'Cerrig' EXCEPT SELECT DISTINCT T1.lleoliad FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T1.lleoliad = 'Siswrn'
SELECT lleoliad FROM warysau WHERE cynnwys = 'Cerrig' OR cynnwys = 'Siswrn'
SELECT DISTINCT T1.lleoliad FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T2.cynnwys = 'Cerrig' OR T2.cynnwys = 'Siswrn'
SELECT lleoliad FROM warysau WHERE cynnwys = 'Cerrig' INTERSECT SELECT lleoliad FROM warysau WHERE cynnwys = 'Siswrn'
SELECT DISTINCT T1.lleoliad FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T2.cynnwys = 'Cerrig' INTERSECT SELECT DISTINCT T1.lleoliad FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T2.cynnwys = 'Siswrn'
SELECT cynnwys , gwerth FROM bocsys ORDER BY gwerth
SELECT cod , cynnwys FROM bocsys ORDER BY gwerth
SELECT lleoliad FROM warysau JOIN bocsys ON warysau.cod = bocsys.warws ORDER BY gwerth ASC LIMIT 1
SELECT cod , cynnwys FROM bocsys ORDER BY gwerth ASC LIMIT 1
SELECT cynnwys FROM bocsys WHERE gwerth > (SELECT avg(gwerth) FROM bocsys)
SELECT DISTINCT cynnwys FROM bocsys WHERE gwerth > (SELECT avg(gwerth) FROM bocsys)
SELECT DISTINCT cynnwys FROM bocsys ORDER BY cynnwys
SELECT DISTINCT cynnwys FROM bocsys
SELECT cynnwys FROM bocsys WHERE gwerth > (SELECT max(gwerth) FROM bocsys WHERE cynnwys = 'Cerrig')
SELECT cod FROM bocsys WHERE gwerth > (SELECT min(gwerth) FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad LIKE '%Cerrig%')
SELECT gwerth FROM bocsys WHERE cynnwys = 'Siswrn' GROUP BY gwerth ORDER BY gwerth DESC LIMIT 1 UNION SELECT gwerth FROM bocsys WHERE cynnwys != 'Siswrn' GROUP BY gwerth ORDER BY gwerth DESC LIMIT 1
SELECT cod , cynnwys FROM bocsys WHERE gwerth > (SELECT min(gwerth) FROM bocsys WHERE cynnwys = 'Siswrn')
SELECT sum(gwerth) FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod ORDER BY T2.capasiti DESC LIMIT 1
SELECT sum(gwerth) FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.capasiti = (SELECT max(capasiti) FROM warysau)
SELECT T1.cynnwys , sum(T2.gwerth) FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod GROUP BY T1.cynnwys HAVING sum(T2.gwerth) > 150
SELECT sum(gwerth) , warws FROM bocsys WHERE gwerth > 150 GROUP BY warws
SELECT cynnwys , sum(gwerth) , count(*) FROM bocsys GROUP BY cynnwys
SELECT sum(gwerth) , count(*) FROM bocsys
SELECT sum(capasiti) , max(capasiti) , (SELECT sum(capasiti) FROM warysau) FROM warysau
SELECT sum(capasiti) , sum(capasiti) , max(capasiti) FROM warysau
SELECT sum(capasiti) FROM warysau
SELECT sum(capasiti) FROM warysau
SELECT lleoliad , sum(gwerth) FROM bocsys GROUP BY lleoliad
SELECT min(gwerth) , lleoliad FROM bocsys GROUP BY lleoliad
SELECT T1.cod , T1.lleoliad , count(*) , T2.warws FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws GROUP BY T2.warws
SELECT count(*) , warws FROM warysau GROUP BY warws
SELECT count(DISTINCT lleoliad) FROM warysau WHERE lleoliad = 'Cerrig'
SELECT DISTINCT T1.lleoliad FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T1.lleoliad = 'Cerrig'
SELECT T2.cynnwys , T1.lleoliad FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws
SELECT T1.cynnwys , T2.lleoliad FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod
SELECT cod FROM warysau WHERE lleoliad = 'Chicago'
SELECT cod FROM warysau WHERE lleoliad = 'Chicago' INTERSECT SELECT warws FROM bocsys
SELECT warws , count(*) FROM bocsys GROUP BY warws
SELECT warws , sum(gwerth) FROM bocsys GROUP BY warws
SELECT count(*) , warws FROM bocsys GROUP BY warws
SELECT count(DISTINCT cynnwys) , warws FROM bocsys GROUP BY warws
SELECT cod FROM warysau WHERE kapasiti > capasiti
SELECT cod FROM warysau WHERE capaciti > capasiti
SELECT sum(gwerth) FROM bocsys WHERE warws NOT IN (SELECT cod FROM warysau WHERE lleoliad = 'Chicago')
SELECT sum(gwerth) FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad != 'Chicago'
SELECT enw_prifysgol , dinas , talaith FROM prifysgol WHERE dinas = 'yr wyddor' ORDER BY enw_prifysgol
SELECT enw_prifysgol , dinas , talaith FROM prifysgol
SELECT enw_prifysgol FROM prifysgol WHERE dinas = "Illinois" OR dinas = "Ohio"
SELECT count(*) FROM prifysgol WHERE dinas = 'Illinois' OR dinas = 'Ohio'
SELECT max(cofrestriad) , avg(cofrestriad) , min(cofrestriad) FROM prifysgol
SELECT max(cofrestriad) , cyfanswm , min(cofrestriad) , cyfanswm FROM prifysgol
SELECT enw_tim FROM prifysgol WHERE cofrestriad > (SELECT max(cofrestriad) FROM prifysgol)
SELECT enw_prifysgol FROM prifysgol WHERE cofrestriad > (SELECT avg(cofrestriad) FROM prifysgol)
SELECT cynhadledd_gartref FROM prifysgol
SELECT DISTINCT cynhadledd_gartref FROM prifysgol
SELECT cynhadledd_gartref , COUNT(*) FROM prifysgol GROUP BY cynhadledd_gartref
SELECT count(*) , cynhadledd_gartref FROM prifysgol GROUP BY cynhadledd_gartref
SELECT dinas FROM prifysgol GROUP BY dinas ORDER BY talgylu DESC LIMIT 1
SELECT talaith FROM prifysgol GROUP BY talaith ORDER BY count(*) DESC LIMIT 1
SELECT cynhadledd_gartref FROM prifysgol WHERE cofrestriad > 2000
SELECT cynhadledd_gartref FROM prifysgol WHERE cofrestriad > 2000
SELECT cynhadledd_gartref FROM prifysgol GROUP BY cynhadledd_gartref ORDER BY count(*) ASC LIMIT 1
SELECT cynhadledd_gartref FROM prifysgol GROUP BY cynhadledd_gartref ORDER BY count(*) ASC LIMIT 1
SELECT enw_prif_bwnc , cod_prif_bwnc FROM prif_bwnc
SELECT enw_prif_bwnc , cod_prif_bwnc FROM prif_bwnc ORDER BY cod_prif_bwnc
SELECT T1.enw_prifysgol , T2.safle , T2.pwynt_enw_da , T2.pwynt_ymchwil , T2.pwynt_dyfynnu , T2.cyfanswm FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T1.enw_prifysgol = "Augustana College"
SELECT T1.safle , T2.enw_prif_bwnc FROM safle_cyffredinol AS T1 JOIN prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prif_bwnc WHERE T2.enw_prif_bwnc = "Augustana College"
SELECT T1.enw_prifysgol , T1.dinas , T1.talaith FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.safle = 1 AND T1.enw_tim = "Cyfrifeg"
SELECT T1.enw_prifysgol , T1.dinas , T1.talaith FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.safle = 1 AND T1.enw_tim = "Cyfrifeg"
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.safle = 1 GROUP BY T1.enw_prifysgol ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.safle = 1 GROUP BY T1.enw_prifysgol ORDER BY count(*) DESC LIMIT 1
SELECT enw_prifysgol FROM prifysgol EXCEPT SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.safle = 1
SELECT enw_prifysgol FROM prifysgol WHERE id_prifysgol NOT IN (SELECT id_prifysgol FROM safle_prif_bwnc WHERE safle = 1)
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol JOIN prif_bwnc AS T3 ON T2.id_prif_bwnc = T3.id_prif_bwnc WHERE T3.enw_prif_bwnc = "Cyfrifeg" INTERSECT SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol JOIN prif_bwnc AS T3 ON T2.id_prif_bwnc = T3.id_prif_bwnc WHERE T3.enw_prif_bwnc = "Addysg Drefol"
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.id_prif_bwnc = "Cyfrifeg" INTERSECT SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.id_prif_bwnc = "Addysg Drefol"
SELECT enw_prifysgol , talaith FROM prifysgol WHERE talaith = "Wisconsin"
SELECT enw_prifysgol FROM prifysgol WHERE dinas = "Wisconsin"
SELECT enw_prifysgol FROM safle_cyffredinol ORDER BY pwynt_ymchwil DESC LIMIT 1
SELECT enw_prifysgol FROM safle_cyffredinol ORDER BY cyfanswm DESC LIMIT 1
SELECT enw_prifysgol , pwynt_enw_da FROM prifysgol ORDER BY pwynt_enw_da
SELECT enw_prifysgol FROM safle_cyffredinol
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.safle >= 3
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.safle >= 3
SELECT sum(cofrestriad) FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.cyfanswm <= 5
SELECT sum(T2.cyfanswm) FROM safle_cyffredinol AS T1 JOIN T2 ON T1.safle = T2.safle WHERE T2.cyfanswm <= 5
SELECT T1.enw_prifysgol , T1.pwynt_dyfynnu FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol = T2.id_prifysgol ORDER BY T2.pwynt_dyfynnu DESC LIMIT 3
SELECT enw_prifysgol , pwynt_dyfynnu FROM safle_cyffredinol ORDER BY pwynt_ymchwil DESC LIMIT 3
SELECT talithiau FROM prifysgol WHERE cofrestriad < 3000 GROUP BY talithiau HAVING count(*) > 2
SELECT talithiau FROM prifysgol GROUP BY talithiau HAVING cofrestriad < 3000
SELECT teitl FROM ffilmiau WHERE gradd = "Gwên"
SELECT enw FROM sinemau WHERE ffilm NOT IN (SELECT cod FROM ffilmiau GROUP BY ffilm HAVING max(gradd) >= 3)
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T1.gradd = 'G'
SELECT teitl FROM ffilmiau WHERE gradd = 'G'
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = "Odeon"
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = 'Odeon'
SELECT T1.enw , T2.teitl FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod
SELECT T1.enw , T2.enw FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod
SELECT count(*) FROM ffilmiau WHERE gradd = 'G'
SELECT teitl FROM ffilmiau WHERE gradd = 'G'
SELECT T1.enw FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm
SELECT DISTINCT enw FROM sinemau
SELECT DISTINCT enw FROM sinemau
SELECT DISTINCT enw FROM sinemau
SELECT DISTINCT enw FROM sinemau
SELECT teitl FROM ffilmiau WHERE gradd LIKE '%Dinesydd%'
SELECT gradd FROM ffilmiau WHERE teitl LIKE '%Dinesydd%'
SELECT T1.enw FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod WHERE T2.gradd = 'G' OR T2.gradd = 'PG'
SELECT T1.enw FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod WHERE T2.gradd = 'G' OR T2.gradd = 'PG'
SELECT T1.enw FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod WHERE T2.gradd = 'Odeon' OR T2.gradd = 'Imperial'
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = 'Odeon' OR T2.enw = 'Imperial'
SELECT T1.enw FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod WHERE T2.enw = 'Odeon' INTERSECT SELECT T1.enw FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod WHERE T2.enw = 'Imperial'
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = "Odeon" INTERSECT SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = "Imperial"
SELECT T1.enw FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod WHERE T2.gradd = 'Odeon'
SELECT enw FROM sinemau WHERE ffilm != 1
SELECT teitl FROM ffilmiau ORDER BY gradd
SELECT enw FROM sinemau WHERE enw = 'yr wyddor'
SELECT teitl , gradd FROM ffilmiau ORDER BY gradd
SELECT T1.enw , T2.gradd FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod ORDER BY T2.gradd
SELECT enw FROM sinemau GROUP BY enw ORDER BY count(*) DESC LIMIT 1
SELECT enw FROM sinemau GROUP BY enw ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod GROUP BY T1.enw ORDER BY count(*) DESC LIMIT 1
SELECT t1.enw FROM sinemau AS t1 JOIN ffilmiau AS t2 ON t1.ffilm = t2.cod GROUP BY t1.ffilm ORDER BY count(*) DESC LIMIT 1
SELECT grad , count(*) FROM ffilmiau GROUP BY grad
SELECT DISTINCT gradd FROM ffilmiau
SELECT count(*) FROM ffilmiau WHERE gradd != "null"
SELECT teitl FROM ffilmiau WHERE gradd != "null"
SELECT enw FROM sinemau GROUP BY enw HAVING min(ffilm) >= 1
SELECT enw FROM sinemau GROUP BY enw HAVING count(*) >= 1
SELECT enw FROM sinemau WHERE ffilm NOT IN (SELECT cod FROM ffilmiau WHERE grad = 'ar bynnau')
SELECT enw FROM sinemau WHERE enw NOT IN (SELECT enw FROM sinemau GROUP BY enw HAVING count(*) = 1)
SELECT T1.enw FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod WHERE T2.gradd = 'G'
SELECT T1.enw FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod WHERE T2.gradd = 'G'
SELECT teitl FROM ffilmiau
SELECT teitl FROM ffilmiau
SELECT DISTINCT gradd FROM ffilmiau
SELECT DISTINCT gradd FROM ffilmiau
SELECT * FROM ffilmiau WHERE gradd = ""
SELECT * FROM ffilmiau WHERE gradd = " "
SELECT DISTINCT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = "Nid ydynt yn cael eu dangos ar hyn o bryd"
SELECT teitl FROM ffilmiau WHERE cod NOT IN (SELECT ffilm FROM sinemau)
SELECT T1.enw FROM cleient AS T1 JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.derbynnydd ORDER BY T2.pwysau DESC LIMIT 1
SELECT T1.enw FROM cleient AS T1 JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.derbynnydd ORDER BY T2.pwysau DESC LIMIT 1
SELECT sum(T1.pwysau) FROM pecyn AS T1 JOIN anfonwr AS T2 ON T1.anfonwr = T2.rhif_cyfrif WHERE T2.enw = "Leo Wong"
SELECT sum(T1.pwysau) FROM pecyn AS T1 JOIN anfonwr AS T2 ON T1.anfonwr = T2.rhif_cyfrif WHERE T2.enw = "Leo Wong"
SELECT swydd FROM gweithiwr WHERE enw = "Amy Wong"
SELECT swydd FROM gweithiwr WHERE enw = "Amy Wong"
SELECT cyflog , swydd FROM gweithiwr WHERE enw = "Turanga Leela"
SELECT cyflog , swydd FROM gweithiwr WHERE enw = "Turanga Leela"
SELECT sum(cyflog) , swydd FROM gweithiwr WHERE swydd = 'intern' GROUP BY swydd
SELECT sum(cyflog) FROM gweithiwr WHERE swydd = 'intern'
SELECT lefel FROM a_chliriad WHERE gweithiwr = 10
SELECT lefel FROM a_chliriad WHERE gweithiwr = 1234567890
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr = T2.rhif_cyfrif WHERE T2.enw = "Leo Wong"
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN anfonwr AS T2 ON T1.anfonwr = T2.rhif_cyfrif WHERE T2.enw = "Leo Wong"
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN client AS T2 ON T1.derbynnydd = T2.rhif_cyfrif WHERE T2.enw = "Leo Wong"
SELECT count(*) FROM cleient AS T1 JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.derbynnydd WHERE T1.enw = "Leo Wong"
SELECT c1.rhif_pecyn FROM pecyn AS c1 JOIN anfonwr AS c2 ON c1.anfonwr = c2.rhif_cyfrif WHERE c2.enw = "Leo Wong" UNION SELECT c1.rhif_pecyn FROM pecyn AS c1 JOIN derbynnydd AS c2 ON c1.derbynnydd = c2.rhif_cyfrif WHERE c2.enw = "Leo Wong"
SELECT count(*) FROM gweithiwr AS T1 JOIN llwyth AS T2 ON T1.id_gweithiwr = T2.rheolwr JOIN pecyn AS T3 ON T3.anfonwr = T3.anfonwr WHERE T1.enw = "Leo Wong" UNION SELECT count(*) FROM gweithiwr AS T1 JOIN llwyth AS T2 ON T1.id_gweithiwr = T2.rheolwr JOIN pecyn AS T3 ON T3.derbynnydd = T3.derbynnydd WHERE T1.enw = "Leo Wong"
SELECT count(*) FROM pecyn WHERE anfonwr = "Ogden Wernstrom" AND derbynnydd = "Leo Wong"
SELECT count(*) FROM pecyn WHERE anfonwr = "Ogden Wernstrom" AND derbynnydd = "Leo Wong"
SELECT cynnwys FROM pecyn WHERE anfonwr = "John Zoidfarb"
SELECT cynnwys FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr = T2.rhif_cyfrif WHERE T2.enw = "John Zoidfarb"
SELECT T1.rhif_pecyn , T1.pwysau FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr = T2.rhif_cyfrif WHERE T2.enw = 'John' ORDER BY T1.pwysau DESC LIMIT 1
SELECT T1.rhif_pecyn , T1.pwysau FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr = T2.rhif_cyfrif WHERE T2.enw LIKE "john" ORDER BY T1.pwysau DESC LIMIT 1
SELECT rhif_pecyn , pwysau FROM pecyn ORDER BY pwysau ASC LIMIT 3
SELECT rhif_pecyn , pwysau FROM pecyn ORDER BY pwysau LIMIT 3
SELECT T1.enw , count(*) FROM cleient AS T1 JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.anfonwr GROUP BY T2.anfonwr ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw , count(*) FROM cleient AS T1 JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.anfonwr GROUP BY T2.anfonwr ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw , count(*) FROM cleient AS T1 JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.derbynnydd GROUP BY T1.rhif_cyfrif ORDER BY count(*) ASC LIMIT 1
SELECT derbynnydd , min(pwysau) FROM pecyn GROUP BY derbynnydd
SELECT T1.enw FROM cleient AS T1 JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.anfonwr GROUP BY T2.anfonwr HAVING count(*) > 1
SELECT T1.enw FROM cleient AS T1 JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.anfonwr GROUP BY T2.anfonwr HAVING count(*) > 1
SELECT cyfesurynnau FROM planed WHERE enw = "Mars"
SELECT cyfesurynnau FROM planed WHERE enw = "Mars"
SELECT enw , cyfesurynnau FROM planed ORDER BY enw
SELECT enw , cyfesurynnau FROM planed ORDER BY enw
SELECT T1.dyddiad FROM llwyth AS T1 JOIN gweithiwr AS T2 ON T1.rheolwr = T2.id_gweithiwr WHERE T2.enw = "Phillip J. Fry"
SELECT id_llwyth FROM llwyth AS T1 JOIN gweithiwr AS T2 ON T1.rheolwr = T2.id_gweithiwr WHERE T2.enw = "Phillip J Fry"
SELECT ddiffiad FROM llwyth
SELECT dyddiad FROM llwyth
SELECT T1.id_llwyth FROM llwyth AS T1 JOIN planed AS T2 ON T1.planed = T2.id_planed WHERE T2.enw = 'Mars'
SELECT planed FROM llwyth WHERE planed = 1
SELECT T1.dyddiad FROM llwyth AS T1 JOIN planed AS T2 ON T1.planed = T2.id_planed WHERE T2.enw = "Mars" AND T1.rheolwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = "Turanga Leela")
SELECT id_llwyth FROM gweithiwr JOIN llwyth ON gweithiwr.id_gweithiwr = llwyth.rheolwr WHERE gweithiwr.enw = "Turanga Leela" AND llwyth.planed = 1
SELECT T1.dyddiad FROM llwyth AS T1 JOIN planed AS T2 ON T1.planed = T2.id_planed WHERE T2.enw = 'Mars' OR T1.rheolwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Turanga Leela')
SELECT id_llwyth FROM gweithiwr JOIN llwyth ON gweithiwr.id_gweithiwr = llwyth.rheolwr WHERE gweithiwr.enw = "Turanga Leela" AND planed = (SELECT id_planed FROM planed WHERE enw = "Mars")
SELECT T1.enw , count(*) FROM planed AS T1 JOIN llwyth AS T2 ON T1.id_planed = T2.planed GROUP BY T1.id_planed
SELECT count(*) , planed FROM llwyth GROUP BY planed
SELECT T2.enw FROM llwyth AS T1 JOIN planed AS T2 ON T1.planed = T2.id_planed GROUP BY T1.planed ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw FROM planed AS T1 JOIN llwyth AS T2 ON T1.id_planed = T2.planed GROUP BY T1.id_planed ORDER BY count(*) DESC LIMIT 1
SELECT T2.enw , COUNT(*) FROM llwyth AS T1 JOIN gweithiwr AS T2 ON T1.rheolwr = T2.id_gweithiwr GROUP BY T2.enw
SELECT count(*) , T1.enw FROM gweithiwr AS T1 JOIN llwyth AS T2 ON T1.id_gweithiwr = T2.rheolwr
SELECT sum(pwysau) FROM pecyn AS T1 JOIN llwyth AS T2 ON T1.llwyth = T2.id_llwyth WHERE T2.dyddiad = "Mars"
SELECT sum(pwysau) FROM pecyn AS T1 JOIN llwyth AS T2 ON T1.llwyth = T2.id_llwyth WHERE T2.dyddiad = "Mars"
SELECT T1.enw , sum(T2.pwysau) FROM planed AS T1 JOIN pecyn AS T2 ON T1.id_planed = T2.planed GROUP BY T2.planed
SELECT T1.enw , sum(T2.pwysau) FROM planed AS T1 JOIN pecyn AS T2 ON T1.id_planed = T2.planed GROUP BY T1.enw
SELECT T1.enw FROM planed AS T1 JOIN llwyth AS T2 ON T1.id_planed = T2.planed GROUP BY T1.id_planed HAVING sum(T2.pwysau) > 30
SELECT T1.enw FROM planed AS T1 JOIN llwyth AS T2 ON T1.id_planed = T2.planed GROUP BY T1.id_planed HAVING sum(T2.pwysau) > 30
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN llwyth AS T2 ON T1.llwyth = T2.id_llwyth JOIN client AS T3 ON T3.rhif_cyfrif = T2.anfonwr WHERE T2.planed = "Omicron Persei 8" AND T3.enw = "Zapp Brannigan"
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN anfonwr AS T2 ON T1.anfonwr = T2.rhif_cyfrif JOIN derbynnydd AS T3 ON T1.derbynnydd = T3.rhif_cyfrif JOIN cleient AS T4 ON T3.rhif_cyfrif = T4.rhif_cyfrif WHERE T4.enw = "Zapp Brannigan" AND T3.enw = "Omicron Persei 8"
SELECT rhif_pecyn FROM pecyn WHERE derbynnydd = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Zapp Brannigan') UNION SELECT rhif_pecyn FROM pecyn WHERE anfonwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Zapp Brannigan')
SELECT rhif_pecyn FROM pecyn WHERE derbynnydd = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Zapp Brannigan') UNION SELECT rhif_pecyn FROM pecyn WHERE anfonwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = 'Zapp Brannigan')
SELECT rhif_pecyn , pwysau FROM pecyn WHERE pwysau BETWEEN 10 AND 30
SELECT rhif_pecyn , sum(pwysau) FROM pecyn WHERE pwysau BETWEEN 10 AND 30 GROUP BY rhif_pecyn
SELECT enw FROM gweithiwr WHERE id_gweithiwr NOT IN (SELECT gweithiwr FROM a_chliriad)
SELECT enw FROM gweithiwr WHERE id_gweithiwr NOT IN (SELECT gweithiwr FROM a_chliriad WHERE lefel = 2)
SELECT T1.enw FROM gweithiwr AS T1 JOIN a_chliriad AS T2 ON T1.id_gweithiwr = T2.gweithiwr WHERE T2.lefel = "Omega III"
SELECT T1.enw FROM gweithiwr AS T1 JOIN a_chliriad AS T2 ON T1.id_gweithiwr = T2.gweithiwr WHERE T2.lefel = "Omega III"
SELECT T1.enw FROM planed AS T1 JOIN a_chliriad AS T2 ON T1.id_planed = T2.planed GROUP BY T1.enw HAVING count(*) >= 1
SELECT T1.enw FROM planed AS T1 JOIN a_chliriad AS T2 ON T1.id_planed = T2.planed
SELECT enw FROM gweithiwr WHERE cyflog BETWEEN 5000 AND 10000
SELECT enw FROM gweithiwr WHERE cyflog BETWEEN 5000 AND 10000
SELECT enw FROM gweithiwr WHERE cyflog > (SELECT avg(cyflog) FROM gweithiwr) OR cyflog > 5000
SELECT enw FROM gweithiwr WHERE cyflog > 5000
SELECT count(*) FROM gweithiwr WHERE id_gweithiwr NOT IN (SELECT gweithiwr FROM a_chliriad)
SELECT count(*) FROM gweithiwr WHERE id_gweithiwr NOT IN (SELECT gweithiwr FROM a_chliriad)
SELECT count(*) FROM gem
SELECT count(*) FROM gem
SELECT teitl , datblygwyr FROM gem ORDER BY unedau_a_werthwyd_mewn_miliynau ASC INTO DESC
SELECT teitl , datblygwyr FROM gem ORDER BY masnachfraint DESC
SELECT masnachfraint FROM gem WHERE datblygwyr != 'Nintendo'
SELECT sum(unedau_a_werthwyd_mewn_miliynau) FROM gem WHERE datblygwyr != 'Nintendo'
SELECT enw_platfform , ardal_farchnad FROM platfform
SELECT enw_platfform , ardal_farchnad FROM platfform
SELECT enw_platfform , id_platfform FROM platfform WHERE safle_lawrlwytho = 1
SELECT enw_platfform FROM platfform WHERE safle_lawrlwytho = 1
SELECT max(safler_flwyddyn) , min(safler_flwyddyn) FROM chwaraewr
SELECT max(safler_flwyddyn) , min(safler_flwyddyn) FROM chwaraewr
SELECT count(*) FROM chwaraewr WHERE safler_flwyddyn < 3
SELECT count(*) FROM chwaraewr WHERE safler_flwyddyn = 3
SELECT enw_chwaraewr FROM chwaraewr ORDER BY safle
SELECT enw_chwaraewr FROM chwaraewr
SELECT enw_chwaraewr , coleg FROM chwaraewr ORDER BY safler_flwyddyn
SELECT enw_chwaraewr , coleg FROM chwaraewr ORDER BY safler_flwyddyn DESC
SELECT T1.enw_chwaraewr , T1.safle FROM chwaraewr AS T1 JOIN chwaraewr_gem AS T2 ON T2.id_chwaraewr = T1.id_chwaraewr JOIN gem AS T3 ON T2.id_gem = T3.id_gem WHERE T3.teitl = "Byd Super Mario"
SELECT T1.enw_chwaraewr , T1.safle FROM chwaraewr AS T1 JOIN chwaraewr_gem AS T2 ON T2.id_chwaraewr = T1.id_chwaraewr JOIN gem AS T3 ON T2.id_gem = T3.id_gem WHERE T3.teitl = "Byd Super Mario"
SELECT DISTINCT T1.datblygwyr FROM gem AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_gem = T2.id_gem JOIN chwaraewr AS T3 ON T2.id_chwaraewr = T3.id_chwaraewr WHERE T3.coleg = "Auburn"
SELECT DISTINCT T1.datblygwyr FROM gem AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_gem = T2.id_gem JOIN chwaraewr AS T3 ON T2.id_chwaraewr = T3.id_chwaraewr WHERE T3.coleg = "Auburn"
SELECT sum(T1.unedau_a_werthwyd_mewn_miliynau) FROM gem AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_gem = T2.id_gem JOIN chwaraewr AS T3 ON T2.id_chwaraewr = T3.id_chwaraewr WHERE T3.safle = "Gard"
SELECT sum(T1.unedau_a_werthwyd_mewn_miliynau) FROM gem AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_gem = T2.id_gem JOIN chwaraewr AS T3 ON T2.id_chwaraewr = T3.id_chwaraewr WHERE T3.safle = "Gard"
SELECT T1.teitl , T1.enw_platfform FROM gem AS T1 JOIN platfform AS T2 ON T1.id_platfform = T2.id_platfform
SELECT T1.teitl , T1.enw_platfform FROM gem AS T1 JOIN platfform AS T2 ON T1.id_platfform = T2.id_platfform
SELECT T1.teitl FROM gem AS T1 JOIN platfform AS T2 ON T1.id_platfform = T2.id_platfform WHERE T2.ardal_farchnad = 'Asia' OR T2.ardal_farchnad = 'USA'
SELECT T1.teitl FROM gem AS T1 JOIN platfform AS T2 ON T1.id_platfform = T2.id_platfform WHERE T2.ardal_farchnad = 'Asia' OR T2.ardal_farchnad = 'UDA'
SELECT masnachfraint , COUNT(*) FROM gem GROUP BY masnachfraint
SELECT count(*) FROM gem WHERE masnachfraint = 'Nawr'
SELECT masnachfraint FROM gem GROUP BY masnachfraint ORDER BY count(*) DESC LIMIT 1
SELECT masnachfraint FROM gem GROUP BY masnachfraint ORDER BY count(*) DESC LIMIT 1
SELECT T1.masnachfraint FROM masnachfraint AS T1 JOIN gem AS T2 ON T1.id_masnachfraint = T2.masnachfraint GROUP BY T1.masnachfraint HAVING count(*) >= 2
SELECT masnachfraint FROM gem GROUP BY masnachfraint HAVING count(*) >= 2
SELECT enw_chwaraewr FROM chwaraewr WHERE id_chwaraewr NOT IN (SELECT id_chwaraewr FROM chwaraewr_gem)
SELECT enw_chwaraewr FROM chwaraewr WHERE id_chwaraewr NOT IN (SELECT id_chwaraewr FROM chwaraewr_gem)
SELECT T1.teitl FROM gem AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_gem = T2.id_gem JOIN chwaraewr AS T3 ON T2.id_chwaraewr = T3.id_chwaraewr WHERE T3.coleg = "Oklahoma" INTERSECT SELECT T1.teitl FROM gem AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_gem = T2.id_gem JOIN chwaraewr AS T3 ON T2.id_chwaraewr = T3.id_chwaraewr WHERE T3.coleg = "Auburn"
SELECT T1.teitl FROM gem AS T1 JOIN chwaraewr AS T2 ON T1.id_gem = T2.id_gem WHERE T2.coleg = "Oklahoma" OR T2.coleg = "Auburn"
SELECT masnachfraint FROM gem
SELECT DISTINCT masnachfraint FROM gem
SELECT teitl FROM gem WHERE id_gem NOT IN (SELECT id_gem FROM chwaraewr AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_chwaraewr = T2.id_chwaraewr WHERE T1.safle = "Gard")
SELECT teitl FROM gem WHERE id_gem NOT IN (SELECT id_gem FROM chwaraewr AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_chwaraewr = T2.id_chwaraewr WHERE T1.safle = "Gard")
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn
SELECT enw FROM gwasg ORDER BY elw_blynyddol_biliwn DESC LIMIT 1
SELECT enw FROM gwasg WHERE elw_misol_biliwn > 1 OR elw_blynyddol_biliwn > 15
SELECT enw FROM gwasg WHERE elw_misol_biliwn > 1 OR elw_blynyddol_biliwn > 15
SELECT sum(elw_misol_biliwn) , max(elw_blynyddol_biliwn) FROM gwasg
SELECT id_gwasg , sum(elw_blynyddol_biliwn) FROM gwasg GROUP BY id_gwasg ORDER BY sum(elw_blynyddol_biliwn) DESC LIMIT 1
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1
SELECT count(*) FROM awdur WHERE oedran < 30
SELECT count(*) FROM awdur WHERE oedran < 30
SELECT avg(oedran) , rhyw FROM awdur GROUP BY rhyw
SELECT sum(oedran) , enw FROM awdur GROUP BY enw
SELECT count(*) , rhyw FROM awdur WHERE oedran > 30 GROUP BY rhyw
SELECT count(*) , rhyw FROM awdur WHERE oedran > 30 GROUP BY rhyw
SELECT teitl FROM llyfr ORDER BY dyddiad_rhyddhau DESC
SELECT teitl , swm_gwerthiant FROM llyfr ORDER BY dyddiad_rhyddhau
SELECT cyfres_lyfrau , COUNT(*) FROM llyfr GROUP BY cyfres_lyfrau
SELECT count(*) , cyfres_lyfrau FROM llyfr GROUP BY cyfres_lyfrau
SELECT title FROM llyfr ORDER BY swm_gwerthiant DESC LIMIT 5
SELECT teitl , dyddiad_rhyddhau FROM llyfr ORDER BY swm_gwerthiant DESC LIMIT 5
SELECT teitl FROM llyfr WHERE swm_gwerthiant > 1000 INTERSECT SELECT teitl FROM llyfr WHERE swm_gwerthiant < 500
SELECT cyfres_lyfrau FROM llyfr WHERE swm_gwerthiant > 1000 INTERSECT SELECT cyfres_lyfrau FROM llyfr WHERE swm_gwerthiant < 500
SELECT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur WHERE T2.cyfres_lyfrau = "MM" INTERSECT SELECT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur WHERE T2.cyfres_lyfrau = "LT"
SELECT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur WHERE T2.cyfres_lyfrau = "MM" INTERSECT SELECT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur WHERE T2.cyfres_lyfrau = "LT"
SELECT enw , oedran FROM awdur WHERE id_awdur NOT IN (SELECT id_awdur FROM llyfr)
SELECT enw FROM awdur WHERE id_awdur NOT IN (SELECT id_awdur FROM llyfr)
SELECT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur GROUP BY T2.id_awdur HAVING count(*) > 1
SELECT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur GROUP BY T1.enw HAVING count(*) > 1
SELECT T1.teitl , T1.enw , T1.enw_cyhoeddwr FROM llyfr AS T1 JOIN awdur AS T2 ON T1.id_awdur = T2.id_awdur JOIN gwasg AS T3 ON T1.id_gwasg = T3.id_gwasg ORDER BY T1.swm_gwerthiant DESC LIMIT 3
SELECT T1.teitl , T2.enw , T3.enw FROM llyfr AS T1 JOIN awdur AS T2 ON T1.id_awdur = T2.id_awdur JOIN gwasg AS T3 ON T1.id_gwasg = T3.id_gwasg ORDER BY T1.swm_gwerthiant DESC LIMIT 3
SELECT id_gwasg , sum(swm_gwerthiant) FROM llyfr GROUP BY id_gwasg
SELECT enw , sum(swm_gwerthiant) FROM gwasg GROUP BY enw
SELECT T1.enw , T2.cyfres_lyfrau FROM gwasg AS T1 JOIN llyfr AS T2 ON T1.id_gwasg = T2.id_gwasg WHERE T2.swm_gwerthiant > 1000 GROUP BY T2.cyfres_lyfrau
SELECT T1.enw , count(*) FROM gwasg AS T1 JOIN llyfr AS T2 ON T1.id_gwasg = T2.id_gwasg WHERE T2.swm_gwerthiant > 1000 GROUP BY T1.id_gwasg
SELECT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur ORDER BY T2.swm_gwerthiant DESC LIMIT 1
SELECT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur ORDER BY T2.swm_gwerthiant DESC LIMIT 1
SELECT T1.enw , T1.rhyw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur GROUP BY T1.id_awdur ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw , T1.rhyw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur GROUP BY T1.id_awdur ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur WHERE T2.id_gwasg = (SELECT id_gwasg FROM gwasg WHERE enw = "Accor" EXCEPT SELECT id_gwasg FROM llyfr WHERE id_gwasg = (SELECT id_gwasg FROM gwasg WHERE enw = "Accor") GROUP BY id_gwasg HAVING count(*) = 0)
SELECT enw FROM awdur WHERE id_awdur NOT IN (SELECT id_awdur FROM llyfr AS T1 JOIN gwasg AS T2 ON T1.id_gwasg = T2.id_gwasg WHERE enw = "Accor")
SELECT T1.enw , T1.elw_blynyddol_biliwn FROM gwasg AS T1 JOIN llyfr AS T2 ON T1.id_gwasg = T2.id_gwasg GROUP BY T2.id_gwasg HAVING count(*) > 2
SELECT T1.enw , T1.elw_blynyddol_biliwn FROM gwasg AS T1 JOIN llyfr AS T2 ON T1.id_gwasg = T2.id_gwasg GROUP BY T2.id_gwasg HAVING count(*) > 2
SELECT DISTINCT enw_awdur FROM dogfennau
SELECT enw_awdur FROM awduron
SELECT enw_awdur , manylion_eraill FROM awduron
SELECT manylion_eraill FROM dogfennau WHERE enw_awdur = 'Addison Denesik'
SELECT count(*) FROM dogfennau
SELECT enw_awdur FROM dogfennau WHERE id_dogfen = 4
SELECT enw_awdur FROM dogfennau WHERE enw_dogfen = "Teithio i Frasil"
SELECT enw_dogfen FROM dogfennau WHERE enw_awdur = 'Era Kerluke'
SELECT enw_dogfen , disgrifiad_dogfen FROM dogfennau
SELECT id_dogfen , enw_awdur FROM dogfennau WHERE enw_awdur = "Bianka Cummings"
SELECT enw_awdur , manylion_eraill FROM dogfennau WHERE enw_dogfen = "Teithio i Tsieina"
SELECT enw_awdur , COUNT(*) FROM dogfennau GROUP BY enw_awdur
SELECT enw_awdur FROM dogfennau GROUP BY enw_awdur ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw_awdur FROM awduron AS T1 JOIN dogfennau AS T2 ON T1.enw_awdur = T2.enw_awdur GROUP BY T1.enw_awdur HAVING count(*) >= 2
SELECT enw_proses FROM prosesau_busnes WHERE id_proses_nesaf > 10
SELECT enw_proses , disgrifiad_proses FROM prosesau_busnes WHERE id_proses = 9
SELECT enw_proses FROM prosesau_busnes WHERE id_proses_nesaf = 9
SELECT count(*) FROM canlyniadau_proses
SELECT cod_canlyniad_proses , disgrifiad_canlyniad_proses FROM canlyniadau_proses
SELECT T1.disgrifiad_canlyniad_proses FROM canlyniadau_proses AS T1 JOIN prosesau_dogfennau AS T2 ON T1.cod_canlyniad_proses = T2.cod_canlyniad_proses WHERE T1.disgrifiad_canlyniad_proses = 'gweithio'
SELECT count(*) FROM statws_proses
SELECT cod_statws_proses , disgrifiad_statws_proses FROM statws_proses
SELECT disgrifiad_statws_proses FROM statws_proses WHERE cod_statws_proses = 'ct'
SELECT enw_awdur FROM staff AS T1 JOIN staff_mewn_prosesau AS T2 ON T1.id_staff = T2.id_staff GROUP BY T1.id_staff HAVING sum(T2.manylion_eraill) > 100
SELECT id_staff , manylion_staff FROM staff
SELECT manylion_eraill FROM staff WHERE id_staff = 100
SELECT count(*) FROM rolau_staff_cyfeirio
SELECT cod_rol_staff , disgrifiad_rol_staff FROM rolau_staff_cyfeirio
SELECT disgrifiad_rol_staff FROM rolau_staff_cyfeirio WHERE cod_rol_staff = "HR"
SELECT T1.enw_dogfen FROM dogfennau AS T1 JOIN prosesau_dogfennau AS T2 ON T1.id_dogfen = T2.id_dogfen
SELECT id_proses FROM prosesau_dogfennau
SELECT id_dogfen FROM dogfennau WHERE id_dogfen NOT IN (SELECT id_dogfen FROM prosesau_dogfennau)
SELECT id_proses FROM prosesau_busnes WHERE id_proses NOT IN (SELECT id_proses FROM prosesau_dogfennau)
SELECT T1.disgrifiad_canlyniad_proses , T2.disgrifiad_statws_proses FROM prosesau_dogfennau AS T1 JOIN statws_proses AS T2 ON T1.cod_statws_proses = T2.cod_statws_proses WHERE T1.id_dogfen = 0
SELECT T1.enw_proses FROM prosesau_busnes AS T1 JOIN prosesau_dogfennau AS T2 ON T1.id_proses = T2.id_proses JOIN dogfennau AS T3 ON T2.id_dogfen = T3.id_dogfen WHERE T3.enw_dogfen = "Teithio i Frasil"
SELECT id_proses , COUNT(*) FROM prosesau_dogfennau GROUP BY id_proses
SELECT T1.enw_awdur FROM dogfennau AS T1 JOIN staff_mewn_prosesau AS T2 ON T1.id_dogfen = T2.id_dogfen JOIN prosesau_dogfennau AS T3 ON T1.id_dogfen = T3.id_dogfen WHERE T3.id_proses = 9
SELECT id_staff , COUNT(*) FROM staff_mewn_prosesau GROUP BY id_staff
SELECT cod_rol_staff , COUNT(*) FROM staff_mewn_prosesau GROUP BY cod_rol_staff
SELECT DISTINCT cod_rol_staff FROM staff_mewn_prosesau WHERE id_staff = 3
SELECT count(*) FROM asiantaethau
SELECT count(*) FROM asiantaethau
SELECT id_asiantaeth , manylion_asiantaeth FROM asiantaethau
SELECT id_asiantaeth , manylion_asiantaeth FROM asiantaethau
SELECT count(*) FROM cleientiaid
SELECT count(*) FROM cleientiaid
SELECT id_cleient , manylion_cleient FROM cleientiaid
SELECT id_cleient , manylion_cleient FROM cleientiaid
SELECT id_asiantaeth , count(*) FROM cleientiaid GROUP BY id_asiantaeth
SELECT count(DISTINCT id_cleient) FROM cleientiaid
SELECT T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN cleientiaid AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth GROUP BY T1.id_asiantaeth ORDER BY count(*) DESC LIMIT 1
SELECT T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN cleientiaid AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth GROUP BY T1.id_asiantaeth ORDER BY count(*) DESC LIMIT 1
SELECT id_asiantaeth , manylion_asiantaeth FROM cleientiaid GROUP BY id_asiantaeth HAVING count(*) >= 2
SELECT id_asiantaeth , manylion_asiantaeth FROM asiantaethau GROUP BY id_asiantaeth HAVING count(*) >= 2
SELECT T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN cleientiaid AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth WHERE T2.manylion_cleient = 'Mac'
SELECT T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN cleientiaid AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth WHERE T2.manylion_cleient = 'Mac'
SELECT T1.id_cleient , T1.manylion_cleient , T2.manylion_asiantaeth FROM cleientiaid AS T1 JOIN asiantaethau AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth
SELECT manylion_cleient , id_asiantaeth FROM cleientiaid
SELECT cod_sic , count(*) FROM cleientiaid GROUP BY cod_sic
SELECT count(*) , cod_sic FROM cleientiaid GROUP BY cod_sic
SELECT id_cleient , manylion_cleient FROM cleientiaid WHERE cod_sic = "Gwael"
SELECT id_cleient , manylion_cleient FROM cleientiaid WHERE cod_sic = "Gwael"
SELECT id_asiantaeth , manylion_asiantaeth FROM asiantaethau WHERE manylion_asiantaeth = 'cleient'
SELECT id_asiantaeth , manylion_asiantaeth FROM asiantaethau AS id_asiantaeth WHERE id_asiantaeth IN (SELECT id_asiantaeth FROM cleientiaid)
SELECT id_asiantaeth FROM asiantaethau WHERE id_asiantaeth NOT IN (SELECT id_asiantaeth FROM cleientiaid)
SELECT id_asiantaeth FROM asiantaethau EXCEPT SELECT id_asiantaeth FROM cleientiaid
SELECT count(*) FROM anfonebau
SELECT count(*) FROM anfonebau
SELECT id_anfoneb , statws_anfoneb , manylion_anfoneb FROM anfonebau WHERE id_cleient IN (SELECT id_cleient FROM cleientiaid)
SELECT id_anfoneb , statws_anfoneb , manylion_anfoneb FROM anfonebau
SELECT id_cleient , count(*) FROM anfonebau GROUP BY id_cleient
SELECT count(*) , id_cleient FROM anfonebau GROUP BY id_cleient
SELECT T1.id_cleient , T1.manylion_cleient FROM cleientiaid AS T1 JOIN anfonebau AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.id_cleient ORDER BY count(*) DESC LIMIT 1
SELECT T1.manylion_cleient FROM cleientiaid AS T1 JOIN anfonebau AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.id_cleient ORDER BY count(*) DESC LIMIT 1
SELECT id_cleient FROM anfonebau GROUP BY id_cleient HAVING count(*) >= 2
SELECT id_cleient FROM anfonebau GROUP BY id_cleient HAVING count(*) >= 2
SELECT statws_anfoneb , COUNT(*) FROM anfonebau GROUP BY statws_anfoneb
SELECT count(*) , statws_anfoneb FROM anfonebau GROUP BY statws_anfoneb
SELECT statws_anfoneb FROM anfonebau GROUP BY statws_anfoneb ORDER BY count(*) DESC LIMIT 1
SELECT statws_anfoneb FROM anfonebau GROUP BY statws_anfoneb ORDER BY count(*) DESC LIMIT 1
SELECT statws_anfoneb , manylion_anfoneb , id_cleient , manylion_cleient , id_asiantaeth FROM anfonebau AS T1 JOIN cleientiaid AS T2 ON T1.id_cleient = T2.id_cleient
SELECT statws_anfoneb , manylion_anfoneb , id_cleient , manylion_cleient , id_asiantaeth FROM anfonebau AS T1 JOIN cleientiaid AS T2 ON T1.id_cleient = T2.id_cleient
SELECT cod_sic , manylion_cleient FROM cleientiaid GROUP BY math_cyfarfod
SELECT math_cyfarfod , manylion_eraill FROM cyfarfodydd
SELECT canlyniad_cyfarfod , pwrpas_cyfarfod FROM cyfarfodydd
SELECT canlyniad_cyfarfod , pwrpas_cyfarfod FROM cyfarfodydd
SELECT id_taliad , manylion_taliad FROM taliadau WHERE id_anfoneb IN (SELECT id_anfoneb FROM anfonebau WHERE statws_anfoneb = 'Gweithio')
SELECT id_taliad , manylion_taliad FROM taliadau WHERE id_anfoneb IN (SELECT id_anfoneb FROM anfonebau WHERE statws_anfoneb = 'Gweithio')
SELECT id_anfoneb , statws_anfoneb FROM anfonebau WHERE id_anfoneb NOT IN (SELECT id_anfoneb FROM taliadau)
SELECT id_anfoneb , statws_anfoneb FROM anfonebau WHERE id_anfoneb NOT IN (SELECT id_anfoneb FROM taliadau)
SELECT count(*) FROM taliadau
SELECT count(*) FROM taliadau
SELECT T1.id_taliad , T2.id_anfoneb , T2.manylion_taliad FROM taliadau AS T1 JOIN anfonebau AS T2 ON T1.id_anfoneb = T2.id_anfoneb
SELECT id_taliad , id_anfoneb , manylion_taliad FROM taliadau
SELECT id_anfoneb , statws_anfoneb FROM anfonebau
SELECT id_anfoneb , statws_anfoneb FROM anfonebau GROUP BY id_anfoneb
SELECT id_anfoneb , count(*) FROM taliadau GROUP BY id_anfoneb
SELECT count(*) , id_anfoneb FROM taliadau GROUP BY id_anfoneb
SELECT T1.id_anfoneb , T1.statws_anfoneb , T1.manylion_anfoneb FROM anfonebau AS T1 JOIN taliadau AS T2 ON T1.id_anfoneb = T2.id_anfoneb GROUP BY T1.id_anfoneb ORDER BY count(*) DESC LIMIT 1
SELECT id_anfoneb , statws_anfoneb , manylion_anfoneb FROM anfonebau GROUP BY id_anfoneb ORDER BY count(*) DESC LIMIT 1
SELECT count(*) FROM staff
SELECT count(*) FROM staff
SELECT id_asiantaeth , count(*) FROM staff GROUP BY id_asiantaeth
SELECT id_asiantaeth , count(*) FROM staff GROUP BY id_asiantaeth
SELECT T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN staff AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth GROUP BY T1.id_asiantaeth ORDER BY count(*) DESC LIMIT 1
SELECT T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN staff AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth GROUP BY T1.id_asiantaeth ORDER BY count(*) DESC LIMIT 1
SELECT canlyniad_cyfarfod , COUNT(*) FROM cyfarfodydd GROUP BY canlyniad_cyfarfod
SELECT count(*) , canlyniad_cyfarfod FROM cyfarfodydd GROUP BY canlyniad_cyfarfod
SELECT id_cleient , count(*) FROM cyfarfodydd GROUP BY id_cleient
SELECT count(*) FROM cyfarfodydd
SELECT math_cyfarfod , count(*) FROM cyfarfodydd GROUP BY id_cleient
SELECT count(*) FROM cyfarfodydd GROUP BY math_cyfarfod
SELECT T1.id_cyfarfod , T1.canlyniad_cyfarfod , T1.math_cyfarfod , T2.manylion_eraill FROM cyfarfodydd AS T1 JOIN staff_mewn_cyfarfodydd AS T2 ON T1.id_cyfarfod = T2.id_cyfarfod
SELECT id_cyfarfod , canlyniad_cyfarfod , math_cyfarfod , manylion_eraill FROM cyfarfodydd
SELECT id_cyfarfod , count(*) FROM staff_mewn_cyfarfodydd GROUP BY id_cyfarfod
SELECT count(*) , id_cyfarfod FROM staff_mewn_cyfarfodydd GROUP BY id_cyfarfod
SELECT T1.manylion_staff , count(*) FROM staff AS T1 JOIN staff_mewn_cyfarfodydd AS T2 ON T1.id_staff = T2.id_staff GROUP BY T1.id_staff ORDER BY count(*) ASC LIMIT 1
SELECT id_staff FROM staff_mewn_cyfarfodydd GROUP BY id_staff ORDER BY count(*) DESC LIMIT 1
SELECT count(*) FROM staff_mewn_cyfarfodydd
SELECT count(DISTINCT id_staff) FROM staff_mewn_cyfarfodydd
SELECT count(*) FROM staff WHERE id_staff NOT IN ( SELECT id_staff FROM staff_mewn_cyfarfodydd )
SELECT count(*) FROM staff WHERE id_staff IN (SELECT id_staff FROM staff_mewn_cyfarfodydd)
SELECT id_cleient , manylion_eraill FROM cyfarfodydd UNION SELECT id_cleient , manylion_eraill FROM anfonebau
SELECT id_cleient , manylion_cleient FROM cleientiaid UNION SELECT id_cyfarfod , manylion_eraill FROM cyfarfodydd UNION SELECT id_anfoneb , manylion_anfoneb FROM anfonebau
SELECT id_staff , manylion_staff FROM staff AS T1 JOIN staff_mewn_cyfarfodydd AS T2 ON T1.id_staff = T2.id_staff GROUP BY T1.id_staff HAVING count(*) >= 1 INTERSECT SELECT id_staff , manylion_staff FROM staff WHERE manylion_staff LIKE '%s%'
SELECT T1.id_staff , T1.manylion_staff FROM staff AS T1 JOIN staff_mewn_cyfarfodydd AS T2 ON T1.id_staff = T2.id_staff GROUP BY T1.id_staff HAVING count(*) >= 1
SELECT id_cleient , cod_sic , id_asiantaeth FROM cleientiaid AS T1 JOIN cyfarfodydd AS T2 ON T1.id_cleient = T2.id_cleient WHERE T2.canlyniad_cyfarfod = 'Cynaliadwy' AND T1.id_cleient IN (SELECT id_cleient FROM anfonebau GROUP BY id_cleient HAVING count(*) = 1)
SELECT T1.id_cleient , T1.cod_sic , T1.id_asiantaeth FROM cleientiaid AS T1 JOIN cyfarfodydd AS T2 ON T1.id_cleient = T2.id_cleient WHERE T2.id_cyfarfod = 1 INTERSECT SELECT T1.id_cleient , T1.cod_sic , T1.id_asiantaeth FROM cleientiaid AS T1 JOIN anfonebau AS T2 ON T1.id_cleient = T2.id_cleient
SELECT T1.dyddiad_ac_amser_dechrau , T1.dyddiad_ac_amser_gorffen , T2.manylion_eraill FROM cyfarfodydd AS T1 JOIN staff_mewn_cyfarfodydd AS T2 ON T1.id_cyfarfod = T2.id_cyfarfod
SELECT T1.dyddiad_ac_amser_dechrau , T1.dyddiad_ac_amser_gorffen , T2.manylion_eraill , T3.manylion_cleient FROM cyfarfodydd AS T1 JOIN staff_mewn_cyfarfodydd AS T2 ON T1.id_cyfarfod = T2.id_cyfarfod JOIN cleientiaid AS T3 ON T1.id_cleient = T3.id_cleient
