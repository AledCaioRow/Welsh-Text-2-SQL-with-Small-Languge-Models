SELECT count(*) FROM clwb
SELECT count(*) FROM clwb
SELECT enw FROM clwb ORDER BY enw DESC
SELECT enw FROM clwb ORDER BY enw
SELECT rheolwr , capten FROM clwb
SELECT rheolwr , capten FROM clwb
SELECT enw FROM clwb WHERE gwneuthurwr != "Nike"
SELECT enw FROM clwb WHERE gwneuthurwr != 'Nike'
SELECT enw FROM chwaraewr ORDER BY nifer_buddugoliaethau DESC
SELECT enw FROM chwaraewr ORDER BY nifer_buddugoliaethau DESC
SELECT enw FROM chwaraewr ORDER BY enillion DESC LIMIT 1
SELECT enw FROM chwaraewr ORDER BY enillion DESC LIMIT 1
SELECT DISTINCT gwlad FROM chwaraewr WHERE enillion > 1200000
SELECT gwlad FROM chwaraewr WHERE enillion > 1200000
SELECT gwlad FROM chwaraewr WHERE nifer_buddugoliaethau > 2 ORDER BY enillion DESC LIMIT 1
SELECT gwlad FROM chwaraewr WHERE nifer_buddugoliaethau > 2 ORDER BY enillion DESC LIMIT 1
SELECT T1.enw , T2.enw FROM chwaraewr AS T1 JOIN clwb AS T2 ON T1.id_clwb = T2.id_clwb
SELECT T1.enw , T2.enw FROM chwaraewr AS T1 JOIN clwb AS T2 ON T1.id_clwb = T2.id_clwb
SELECT DISTINCT T1.enw FROM clwb AS T1 JOIN chwaraewr AS T2 ON T1.id_clwb = T2.id_clwb WHERE T2.nifer_buddugoliaethau > 2
SELECT DISTINCT T1.enw FROM clwb AS T1 JOIN chwaraewr AS T2 ON T1.id_clwb = T2.id_clwb WHERE T2.enillion > 2
SELECT T2.enw FROM clwb AS T1 JOIN chwaraewr AS T2 ON T1.id_clwb = T2.id_clwb WHERE T1.rheolwr = "Sam Allardyce"
SELECT T1.enw FROM chwaraewr AS T1 JOIN clwb AS T2 ON T1.id_clwb = T2.id_clwb WHERE T2.rheolwr = "Sam Allardyce"
SELECT T1.enw FROM clwb AS T1 JOIN chwaraewr AS T2 ON T1.id_clwb = T2.id_clwb GROUP BY T1.id_clwb ORDER BY avg(T2.enillion) DESC
SELECT T1.enw FROM clwb AS T1 JOIN chwaraewr AS T2 ON T1.id_clwb = T2.id_clwb GROUP BY T1.id_clwb ORDER BY avg(T2.enillion) DESC
SELECT gwneuthurwr , count(*) FROM clwb GROUP BY gwneuthurwr
SELECT gwneuthurwr , count(*) FROM clwb GROUP BY gwneuthurwr
SELECT gwneuthurwr FROM clwb GROUP BY gwneuthurwr ORDER BY count(*) DESC LIMIT 1
SELECT gwneuthurwr FROM clwb GROUP BY gwneuthurwr ORDER BY count(*) DESC LIMIT 1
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
SELECT enillion FROM chwaraewr WHERE gwlad = "Awstralia" OR gwlad = "Zimbabwe"
SELECT T1.id_cwsmer , T1.enw_cyntaf_cwsmer , T1.cyfenw_cwsmer FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer HAVING count(*) > 2 INTERSECT SELECT T1.id_cwsmer , T1.enw_cyntaf_cwsmer , T1.cyfenw_cwsmer FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer = T2.id_cwsmer JOIN eitemau_archeb AS T3 ON T2.id_archeb = T3.id_archeb GROUP BY T1.id_cwsmer HAVING count(*) >= 3
SELECT T1.id_cwsmer , T1.enw_cyntaf_cwsmer , T1.cyfenw_cwsmer FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer HAVING count(*) > 2 INTERSECT SELECT T1.id_cwsmer , T1.enw_cyntaf_cwsmer , T1.cyfenw_cwsmer FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer = T2.id_cwsmer JOIN eitemau_archeb AS T3 ON T2.id_archeb = T3.id_archeb GROUP BY T1.id_cwsmer HAVING count(*) >= 3
SELECT T1.id_archeb , T1.cod_statws_archeb , count(*) FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb GROUP BY T1.id_archeb
SELECT count(*) , T1.id_archeb , T1.cod_statws_archeb FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb GROUP BY T1.id_archeb
SELECT T1.dyddiad_gosod_archeb FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb GROUP BY T1.id_archeb HAVING count(*) > 1 ORDER BY T1.dyddiad_gosod_archeb ASC LIMIT 1
SELECT min(T1.dyddiad_gosod_archeb) , max(T1.dyddiad_gosod_archeb) FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb GROUP BY T1.id_archeb HAVING count(*) > 1
SELECT enw_cyntaf_cwsmer , llythyren_ganol_cwsmer , cyfenw_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion)
SELECT enw_cyntaf_cwsmer , cyfenw_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion)
SELECT id_cynnyrch , enw_cynnyrch , pris_cynnyrch , lliw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN ( SELECT id_cynnyrch FROM eitemau_archeb GROUP BY id_cynnyrch HAVING count(*) >= 2 )
SELECT T1.id_cynnyrch , T1.enw_cynnyrch , T1.pris_cynnyrch , T1.lliw_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch GROUP BY T1.id_cynnyrch HAVING count(*) < 2
SELECT T1.id_archeb , T1.dyddiad_gosod_archeb FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb GROUP BY T1.id_archeb HAVING count(*) >= 2
SELECT T1.id_archeb , T1.dyddiad_gosod_archeb FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb GROUP BY T1.id_archeb HAVING count(*) >= 2
SELECT T1.id_cynnyrch , T1.enw_cynnyrch , T1.pris_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch GROUP BY T1.id_cynnyrch ORDER BY count(*) DESC LIMIT 1
SELECT T1.id_cynnyrch , T1.enw_cynnyrch , T1.pris_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch JOIN archebion AS T3 ON T2.id_archeb = T3.id_archeb GROUP BY T1.id_cynnyrch ORDER BY count(*) DESC LIMIT 3
SELECT T1.id_archeb , sum(T2.pris_cynnyrch) FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb JOIN cynhyrchion AS T3 ON T2.id_cynnyrch = T3.id_cynnyrch GROUP BY T1.id_archeb ORDER BY sum(T2.pris_cynnyrch) LIMIT 1
SELECT T1.id_archeb , sum(T2.pris_cynnyrch) FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb JOIN cynhyrchion AS T3 ON T2.id_cynnyrch = T3.id_cynnyrch GROUP BY T1.id_archeb ORDER BY sum(T2.pris_cynnyrch) LIMIT 1
SELECT cod_dull_talu FROM dulliau_talu_cwsmer GROUP BY cod_dull_talu ORDER BY count(*) DESC LIMIT 1
SELECT cod_dull_talu FROM dulliau_talu_cwsmer GROUP BY cod_dull_talu ORDER BY count(*) DESC LIMIT 1
SELECT T1.cod_rhyw , count(*) FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.cod_rhyw
SELECT count(*) , cod_rhyw FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer = T2.id_cwsmer WHERE T2.cod_statws_archeb = "Terfynog" GROUP BY cod_rhyw
SELECT T1.cod_rhyw , count(*) FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.cod_rhyw
SELECT T1.cod_rhyw , count(*) FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.cod_rhyw
SELECT T1.enw_cyntaf_cwsmer , T1.llythyren_ganol_cwsmer , T1.cyfenw_cwsmer , T2.cod_dull_talu FROM cwsmeriaid AS T1 JOIN dulliau_talu_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer
SELECT T1.enw_cyntaf_cwsmer , T1.llythyren_ganol_cwsmer , T1.cyfenw_cwsmer , T2.cod_dull_talu FROM cwsmeriaid AS T1 JOIN dulliau_talu_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer
SELECT T1.cod_statws_anfoneb , T1.dyddiad_anfoneb , T2.dyddiad_llwyth FROM anfonebau AS T1 JOIN llwythi AS T2 ON T1.rhif_anfoneb = T2.rhif_anfoneb
SELECT T1.cod_statws_anfoneb , T1.dyddiad_anfoneb , T2.dyddiad_llwyth FROM anfonebau AS T1 JOIN llwythi AS T2 ON T1.rhif_anfoneb = T2.rhif_anfoneb
SELECT T3.enw_cynnyrch , T2.dyddiad_llwyth FROM eitemau_llwyth AS T1 JOIN llwythi AS T2 ON T1.id_llwyth = T2.id_llwyth JOIN eitemau_archeb AS T3 ON T1.id_eitem_archeb = T3.id_eitem_archeb JOIN cynhyrchion AS T4 ON T3.id_cynnyrch = T4.id_cynnyrch
SELECT T3.enw_cynnyrch , T2.dyddiad_llwyth FROM eitemau_llwyth AS T1 JOIN llwythi AS T2 ON T1.id_llwyth = T2.id_llwyth JOIN eitemau_archeb AS T3 ON T1.id_eitem_archeb = T3.id_eitem_archeb JOIN cynhyrchion AS T4 ON T3.id_cynnyrch = T4.id_cynnyrch
SELECT T1.cod_statws_eitem_archeb , T2.rhif_olrhain_llwyth FROM eitemau_archeb AS T1 JOIN llwythi AS T2 ON T1.id_archeb = T2.id_archeb JOIN eitemau_llwyth AS T3 ON T1.id_eitem_archeb = T3.id_eitem_archeb
SELECT T1.cod_statws_eitem_archeb , T2.rhif_olrhain_llwyth FROM eitemau_archeb AS T1 JOIN eitemau_llwyth AS T2 ON T1.id_eitem_archeb = T2.id_eitem_archeb WHERE T1.cod_statws_eitem_archeb = "archebwyd" INTERSECT SELECT T1.cod_statws_eitem_archeb , T2.rhif_olrhain_llwyth FROM eitemau_archeb AS T1 JOIN eitemau_llwyth AS T2 ON T1.id_eitem_archeb = T2.id_eitem_archeb WHERE T1.cod_statws_eitem_archeb = "cludwyd"
SELECT T1.enw_cynnyrch , T1.lliw_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch JOIN llwythi AS T3 ON T2.id_archeb = T3.id_archeb WHERE T3.dyddiad_llwyth = "2023-04-16 11:00:00"
SELECT T1.enw_cynnyrch , T1.lliw_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch JOIN llwythi AS T3 ON T2.id_archeb = T3.id_archeb
SELECT DISTINCT T3.enw_cynnyrch , T3.pris_cynnyrch , T3.disgrifiad_cynnyrch FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer = T2.id_cwsmer JOIN eitemau_archeb AS T4 ON T2.id_archeb = T4.id_archeb JOIN cynhyrchion AS T3 ON T4.id_cynnyrch = T3.id_cynnyrch WHERE T1.cod_rhyw = 'Benyw'
SELECT DISTINCT T1.enw_cynnyrch , T1.pris_cynnyrch , T1.disgrifiad_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch JOIN archebion AS T3 ON T2.id_archeb = T3.id_archeb JOIN cwsmeriaid AS T4 ON T3.id_cwsmer = T4.id_cwsmer WHERE T4.cod_rhyw = 'Benyw'
SELECT T1.cod_statws_anfoneb FROM anfonebau AS T1 JOIN llwythi AS T2 ON T1.rhif_anfoneb = T2.rhif_anfoneb WHERE T2.id_archeb NOT IN (SELECT id_archeb FROM llwythi)
SELECT T1.cod_statws_anfoneb FROM anfonebau AS T1 JOIN llwythi AS T2 ON T1.rhif_anfoneb = T2.rhif_anfoneb WHERE T2.dyddiad_llwyth > "2021-06-19"
SELECT T1.id_archeb , T1.dyddiad_gosod_archeb , sum(T2.pris_cynnyrch) FROM archebion AS T1 JOIN eitemau_archeb AS T2 JOIN cynhyrchion AS T3 ON T1.id_archeb = T2.id_archeb AND T2.id_cynnyrch = T3.id_cynnyrch GROUP BY T1.id_archeb
SELECT T1.id_archeb , T1.dyddiad_gosod_archeb , sum(T2.pris_cynnyrch) FROM archebion AS T1 JOIN eitemau_archeb AS T3 JOIN cynhyrchion AS T2 ON T1.id_archeb = T3.id_archeb AND T3.id_cynnyrch = T2.id_cynnyrch GROUP BY T1.id_archeb
SELECT count(DISTINCT id_cwsmer) FROM archebion
SELECT count(DISTINCT id_cwsmer) FROM archebion
SELECT count(DISTINCT cod_statws_eitem_archeb) FROM eitemau_archeb
SELECT count(DISTINCT cod_statws_eitem_archeb) FROM eitemau_archeb
SELECT count(DISTINCT cod_dull_talu) FROM dulliau_talu_cwsmer
SELECT count(DISTINCT cod_dull_talu) FROM dulliau_talu_cwsmer
SELECT enw_mewngofnodi , cyfrinair_mewngofnodi FROM cwsmeriaid WHERE rhif_ffon LIKE "+12%"
SELECT enw_mewngofnodi , cyfrinair_mewngofnodi FROM cwsmeriaid WHERE rhif_ffon LIKE "+12%"
SELECT maint_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE "%Dell%"
SELECT maint_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE "%Dell%"
SELECT pris_cynnyrch , maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT avg(pris_cynnyrch) FROM cynhyrchion)
SELECT pris_cynnyrch , maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT avg(pris_cynnyrch) FROM cynhyrchion)
SELECT count(DISTINCT enw_cynnyrch) FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT id_cynnyrch FROM eitemau_archeb)
SELECT count(*) FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT id_cynnyrch FROM eitemau_archeb)
SELECT count(*) FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM dulliau_talu_cwsmer)
SELECT count(*) FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM dulliau_talu_cwsmer)
SELECT cod_statws_archeb , dyddiad_gosod_archeb FROM archebion
SELECT cod_statws_archeb , dyddiad_gosod_archeb FROM archebion
SELECT cyfeiriad_e_bost , tref_dinas , sir FROM cwsmeriaid WHERE gwlad = "Unol Daleithiau America"
SELECT cyfeiriad_e_bost , tref_dinas , sir FROM cwsmeriaid WHERE gwlad = 'Unol Daleithiau America'
SELECT T1.enw_cyntaf_cwsmer , T2.enw_cynnyrch FROM cwsmeriaid AS T1 JOIN archebion AS T3 ON T1.id_cwsmer = T3.id_cwsmer JOIN eitemau_archeb AS T4 ON T3.id_archeb = T4.id_archeb JOIN cynhyrchion AS T2 ON T4.id_cynnyrch = T2.id_cynnyrch
SELECT T1.enw_cyntaf_cwsmer , T3.enw_cynnyrch FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer = T2.id_cwsmer JOIN eitemau_archeb AS T4 ON T2.id_archeb = T4.id_archeb JOIN cynhyrchion AS T3 ON T4.id_cynnyrch = T3.id_cynnyrch
SELECT count(*) FROM eitemau_llwyth
SELECT count(DISTINCT id_cynnyrch) FROM eitemau_llwyth JOIN eitemau_archeb ON id_eitem_archeb = id_eitem_archeb
SELECT avg(pris_cynnyrch) FROM cynhyrchion
SELECT avg(pris_cynnyrch) FROM cynhyrchion
SELECT avg(T1.pris_cynnyrch) FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch
SELECT avg(T1.pris_cynnyrch) FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch
SELECT cyfeiriad_e_bost , tref_dinas , sir FROM cwsmeriaid WHERE cod_rhyw = (SELECT cod_rhyw FROM cwsmeriaid GROUP BY cod_rhyw ORDER BY count(*) ASC LIMIT 1)
SELECT cyfeiriad_e_bost , tref_dinas , sir FROM cwsmeriaid WHERE cod_rhyw = "F"
SELECT T1.dyddiad_gosod_archeb FROM archebion AS T1 JOIN dulliau_talu_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer HAVING count(*) >= 2
SELECT T1.dyddiad_gosod_archeb FROM archebion AS T1 JOIN dulliau_talu_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer HAVING count(*) >= 2
SELECT cod_statws_archeb FROM archebion GROUP BY cod_statws_archeb ORDER BY count(*) ASC LIMIT 1
SELECT cod_statws_archeb FROM archebion GROUP BY cod_statws_archeb ORDER BY count(*) ASC LIMIT 1
SELECT id_cynnyrch , disgrifiad_cynnyrch FROM cynhyrchion GROUP BY id_cynnyrch HAVING count(*) > 3
SELECT id_cynnyrch , disgrifiad_cynnyrch FROM cynhyrchion GROUP BY id_cynnyrch HAVING count(*) > 3
SELECT T1.dyddiad_anfoneb , T1.rhif_anfoneb FROM anfonebau AS T1 JOIN llwythi AS T2 ON T1.rhif_anfoneb = T2.rhif_anfoneb GROUP BY T1.rhif_anfoneb HAVING count(*) >= 2
SELECT T1.dyddiad_anfoneb , T1.rhif_anfoneb FROM anfonebau AS T1 JOIN llwythi AS T2 ON T1.rhif_anfoneb = T2.rhif_anfoneb GROUP BY T1.rhif_anfoneb HAVING count(*) >= 2
SELECT rhif_olrhain_llwyth , dyddiad_llwyth FROM llwythi
SELECT rhif_olrhain_llwyth , dyddiad_llwyth FROM llwythi
SELECT lliw_cynnyrch , disgrifiad_cynnyrch , maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch < (SELECT max(pris_cynnyrch) FROM cynhyrchion)
SELECT DISTINCT lliw_cynnyrch , disgrifiad_cynnyrch , maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch != (SELECT max(pris_cynnyrch) FROM cynhyrchion)
SELECT enw FROM cyfarwyddwr WHERE oedran > (SELECT avg(oedran) FROM cyfarwyddwr)
SELECT enw FROM cyfarwyddwr ORDER BY oedran DESC LIMIT 1
SELECT count(*) FROM sianel WHERE enw LIKE '%bbc%'
SELECT count(DISTINCT sianel_ddaearol_ddigidol) FROM sianel
SELECT teitl FROM rhaglen ORDER BY blwyddyn_dechrau DESC
SELECT T1.enw FROM cyfarwyddwr AS T1 JOIN rhaglen AS T2 ON T1.id_cyfarwyddwr = T2.id_cyfarwyddwr GROUP BY T1.id_cyfarwyddwr ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw , T1.oedran FROM cyfarwyddwr AS T1 JOIN rhaglen AS T2 ON T1.id_cyfarwyddwr = T2.id_cyfarwyddwr GROUP BY T1.id_cyfarwyddwr ORDER BY count(*) DESC LIMIT 1
SELECT teitl FROM rhaglen ORDER BY blwyddyn_dechrau DESC LIMIT 1
SELECT T1.enw , T1.sianel_ddaearol_analog FROM sianel AS T1 JOIN rhaglen AS T2 ON T1.id_sianel = T2.id_sianel GROUP BY T1.id_sianel HAVING count(*) > 1
SELECT count(*) , T1.enw FROM sianel AS T1 JOIN rhaglen AS T2 ON T1.id_sianel = T2.id_sianel GROUP BY T1.id_sianel
SELECT count(*) FROM sianel WHERE id_sianel NOT IN (SELECT id_sianel FROM rhaglen)
SELECT T2.enw FROM raglen AS T1 JOIN cyfarwyddwr AS T2 ON T1.id_cyfarwyddwr = T2.id_cyfarwyddwr WHERE T1.teitl = "Dracula"
SELECT T1.enw , T1.rhyngrwyd FROM sianel AS T1 JOIN gweinyddiaeth_cyfarwyddwr AS T2 ON T1.id_sianel = T2.id_sianel GROUP BY T1.id_sianel ORDER BY count(*) DESC LIMIT 1
SELECT enw FROM cyfarwyddwr WHERE oedran BETWEEN 30 AND 60
SELECT DISTINCT T3.enw FROM cyfarwyddwr AS T1 JOIN gweinyddiaeth_cyfarwyddwr AS T2 ON T1.id_cyfarwyddwr = T2.id_cyfarwyddwr JOIN sianel AS T3 ON T2.id_sianel = T3.id_sianel WHERE T1.oedran < 40 INTERSECT SELECT DISTINCT T3.enw FROM cyfarwyddwr AS T1 JOIN gweinyddiaeth_cyfarwyddwr AS T2 ON T1.id_cyfarwyddwr = T2.id_cyfarwyddwr JOIN sianel AS T3 ON T2.id_sianel = T3.id_sianel WHERE T1.oedran > 60
SELECT id_sianel , enw FROM sianel EXCEPT SELECT T1.id_sianel , T2.enw FROM gweinyddiaeth_cyfarwyddwr AS T1 JOIN cyfarwyddwr AS T2 ON T1.id_cyfarwyddwr = T2.id_cyfarwyddwr WHERE T2.enw = "Hank Baskett"
SELECT count(*) FROM radio
SELECT trosglwyddydd FROM radio ORDER BY erp_kw DESC
SELECT enw_sioe_deledu , dyddiad_darlledu_gwreiddiol FROM sioe_deledu
SELECT enw_gorsaf FROM sianel_dinas WHERE cysylltiad != "ABC"
SELECT trosglwyddydd FROM radio WHERE erp_kw > 150 OR erp_kw < 30
SELECT trosglwyddydd FROM radio ORDER BY erp_kw DESC LIMIT 1
SELECT avg(erp_kw) FROM radio
SELECT cysylltiad , count(*) FROM sianel_dinas GROUP BY cysylltiad
SELECT cysylltiad FROM sianel_dinas GROUP BY cysylltiad ORDER BY count(*) DESC LIMIT 1
SELECT cysylltiad FROM sianel_dinas GROUP BY cysylltiad HAVING count(*) > 3
SELECT dinas , enw_gorsaf FROM sianel_dinas ORDER BY enw_gorsaf
SELECT T2.trosglwyddydd , T3.dinas FROM radio_sianel_dinas AS T1 JOIN radio AS T2 ON T1.id_radio = T2.id_radio JOIN sianel_dinas AS T3 ON T1.id_sianel_dinas = T3.id
SELECT T2.trosglwyddydd , T3.enw_gorsaf FROM radio_sianel_dinas AS T1 JOIN radio AS T2 ON T1.id_radio = T2.id_radio JOIN sianel_dinas AS T3 ON T1.id_sianel_dinas = T3.id ORDER BY T2.erp_kw DESC
SELECT T2.trosglwyddydd , count(*) FROM radio_sianel_dinas AS T1 JOIN radio AS T2 ON T1.id_radio = T2.id_radio GROUP BY T2.trosglwyddydd
SELECT trosglwyddydd FROM radio WHERE id_radio NOT IN (SELECT id_radio FROM radio_sianel_dinas)
SELECT model FROM cerbyd WHERE cyflymder_brig = (SELECT max(cyflymder_brig) FROM cerbyd WHERE pwer > 6000)
SELECT model FROM cerbyd WHERE pwer > 6000 ORDER BY cyflymder_brig DESC LIMIT 1
SELECT enw FROM gyrrwr WHERE dinasyddiaeth = 'Yr Unol Daleithiau'
SELECT enw FROM gyrrwr WHERE dinasyddiaeth = "Yr Unol Daleithiau"
SELECT count(*) , T1.id_gyrrwr FROM gyrrwr AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.id_gyrrwr ORDER BY count(*) DESC LIMIT 1
SELECT T1.id_gyrrwr , count(*) FROM gyrrwr AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.id_gyrrwr ORDER BY count(*) DESC LIMIT 1
SELECT max(pwer) , avg(pwer) FROM cerbyd WHERE adeiladwr = 'Zhuzhou'
SELECT max(pwer) , avg(pwer) FROM cerbyd WHERE adeiladwr = "Zhuzhou"
SELECT id_cerbyd FROM gyrrwr_cerbyd GROUP BY id_cerbyd ORDER BY count(*) LIMIT 1
SELECT T2.id_cerbyd FROM gyrrwr AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T2.id_cerbyd ORDER BY count(*) LIMIT 1
SELECT cyflymder_brig , pwer FROM cerbyd WHERE blwyddyn_adeiladu = 1996
SELECT cyflymder_brig , pwer FROM cerbyd WHERE blwyddyn_adeiladu = 1996
SELECT blwyddyn_adeiladu , model , adeiladwr FROM cerbyd
SELECT blwyddyn_adeiladu , model , adeiladwr FROM cerbyd
SELECT count(*) FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd WHERE T1.blwyddyn_adeiladu = 2012
SELECT count(DISTINCT T1.id_gyrrwr) FROM gyrrwr_cerbyd AS T1 JOIN cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd WHERE T2.blwyddyn_adeiladu = 2012
SELECT count(*) FROM gyrrwr WHERE cyfres_rasio = 'NASCAR'
SELECT count(*) FROM gyrrwr WHERE cyfres_rasio = "NASCAR"
SELECT avg(cyflymder_brig) FROM cerbyd
SELECT avg(cyflymder_brig) FROM cerbyd
SELECT DISTINCT T2.enw FROM gyrrwr_cerbyd AS T1 JOIN gyrrwr AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr JOIN cerbyd AS T3 ON T1.id_cerbyd = T3.id_cerbyd WHERE T3.pwer > 5000
SELECT T2.enw FROM gyrrwr_cerbyd AS T1 JOIN gyrrwr AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr JOIN cerbyd AS T3 ON T1.id_cerbyd = T3.id_cerbyd WHERE T3.pwer > 5000
SELECT model FROM cerbyd WHERE cyfanswm_cynhyrchu > 100 OR cyflymder_brig > 150
SELECT model FROM cerbyd WHERE cyfanswm_cynhyrchu > 100 OR cyflymder_brig > 150
SELECT model , blwyddyn_adeiladu FROM cerbyd WHERE model LIKE '%DJ%'
SELECT model , blwyddyn_adeiladu FROM cerbyd WHERE model LIKE "%DJ%"
SELECT model FROM cerbyd WHERE id_cerbyd NOT IN (SELECT id_cerbyd FROM gyrrwr_cerbyd)
SELECT model FROM cerbyd WHERE id_cerbyd NOT IN (SELECT id_cerbyd FROM gyrrwr_cerbyd)
SELECT id_cerbyd , model FROM cerbyd WHERE adeiladwr = 'Ziyang' INTERSECT SELECT T1.id_cerbyd , T1.model FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd JOIN gyrrwr AS T3 ON T2.id_gyrrwr = T3.id_gyrrwr
SELECT id_cerbyd , model FROM gyrrwr_cerbyd GROUP BY id_cerbyd HAVING count(*) = 2 UNION SELECT id_cerbyd , model FROM cerbyd WHERE adeiladwr = "Ziyang"
SELECT T1.id_cerbyd , T1.model FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd JOIN gyrrwr AS T3 ON T2.id_gyrrwr = T3.id_gyrrwr GROUP BY T1.id_cerbyd HAVING count(*) > 2 UNION SELECT T1.id_cerbyd , T1.model FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd JOIN gyrrwr AS T3 ON T2.id_gyrrwr = T3.id_gyrrwr WHERE T3.enw = 'Jeff Gordon'
SELECT T1.id_cerbyd , T1.model FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd JOIN gyrrwr AS T3 ON T2.id_gyrrwr = T3.id_gyrrwr GROUP BY T1.id_cerbyd HAVING count(*) > 2 UNION SELECT T1.id_cerbyd , T1.model FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd = T2.id_cerbyd JOIN gyrrwr AS T3 ON T2.id_gyrrwr = T3.id_gyrrwr WHERE T3.enw = "Jeff Gordon"
SELECT count(*) FROM cerbyd WHERE cyflymder_brig = (SELECT max(cyflymder_brig) FROM cerbyd)
SELECT count(*) FROM cerbyd WHERE cyflymder_brig = (SELECT max(cyflymder_brig) FROM cerbyd)
SELECT enw FROM gyrrwr ORDER BY enw
SELECT enw FROM gyrrwr ORDER BY enw
SELECT count(*) , cyfres_rasio FROM gyrrwr GROUP BY cyfres_rasio
SELECT cyfres_rasio , count(*) FROM gyrrwr GROUP BY cyfres_rasio
SELECT T1.enw , T1.dinasyddiaeth FROM gyrrwr AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr JOIN cerbyd AS T3 ON T2.id_cerbyd = T3.id_cerbyd WHERE T3.model = 'DJ1'
SELECT T1.enw , T1.dinasyddiaeth FROM gyrrwr AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr JOIN cerbyd AS T3 ON T2.id_cerbyd = T3.id_cerbyd WHERE T3.model = 'DJ1'
SELECT count(*) FROM gyrrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM gyrrwr_cerbyd)
SELECT count(*) FROM gyrrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM gyrrwr_cerbyd)
SELECT count(*) FROM arholiadau
SELECT count(*) FROM arholiadau
SELECT DISTINCT cod_pwnc FROM arholiadau ORDER BY cod_pwnc DESC
SELECT DISTINCT cod_pwnc FROM arholiadau ORDER BY cod_pwnc
SELECT enw_arholiad , dyddiad_arholiad FROM arholiadau WHERE cod_pwnc != "Cronfa Ddata"
SELECT dyddiad_arholiad , enw_arholiad FROM arholiadau WHERE cod_pwnc != "Cronfa Ddata"
SELECT dyddiad_arholiad FROM arholiadau WHERE enw_arholiad LIKE "%data%" ORDER BY dyddiad_arholiad DESC
SELECT dyddiad_arholiad FROM arholiadau WHERE cod_pwnc LIKE "%data%" ORDER BY dyddiad_arholiad DESC
SELECT cod_math_cwestiwn , count(*) FROM cwestiynau GROUP BY cod_math_cwestiwn
SELECT cod_math_cwestiwn , count(*) FROM cwestiynau GROUP BY cod_math_cwestiwn
SELECT DISTINCT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau = "Arferol"
SELECT DISTINCT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau = "Arferol"
SELECT count(DISTINCT sylwadau) FROM atebion_myfyriwr
SELECT count(DISTINCT sylwadau) FROM atebion_myfyriwr
SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr ORDER BY boddhaol_yn DESC
SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr GROUP BY testun_ateb_myfyriwr ORDER BY count(*) DESC
SELECT T1.enw_cyntaf , T2.dyddiad_ateb FROM myfyrwyr AS T1 JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT T1.enw_cyntaf , T2.dyddiad_ateb FROM myfyrwyr AS T1 JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT T1.cyfeiriad_e_bost , T2.dyddiad_ateb FROM myfyrwyr AS T1 JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr ORDER BY T2.dyddiad_ateb DESC
SELECT T1.cyfeiriad_e_bost , T2.dyddiad_ateb FROM myfyrwyr AS T1 JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr ORDER BY T2.dyddiad_ateb DESC
SELECT asesiad FROM asesiadau_myfyriwr GROUP BY asesiad ORDER BY count(*) DESC LIMIT 1
SELECT asesiad FROM asesiadau_myfyriwr GROUP BY asesiad ORDER BY count(*) ASC LIMIT 1
SELECT T1.enw_cyntaf FROM myfyrwyr AS T1 JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*) >= 2
SELECT T1.enw_cyntaf FROM myfyrwyr AS T1 JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*) >= 2
SELECT testun_ateb_dilys FROM atebion_dilys GROUP BY testun_ateb_dilys ORDER BY count(*) DESC LIMIT 1
SELECT testun_ateb_dilys FROM atebion_dilys GROUP BY testun_ateb_dilys ORDER BY count(*) DESC LIMIT 1
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu != "M"
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu != "M"
SELECT rhywedd_mfu , count(*) FROM myfyrwyr GROUP BY rhywedd_mfu
SELECT rhywedd_mfu , count(*) FROM myfyrwyr GROUP BY rhywedd_mfu
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu = "F" OR rhywedd_mfu = "M"
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu = "F" OR rhywedd_mfu = "M"
SELECT enw_cyntaf FROM myfyrwyr EXCEPT SELECT T1.enw_cyntaf FROM myfyrwyr AS T1 JOIN atebion_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT enw_cyntaf FROM myfyrwyr WHERE id_myfyriwr NOT IN (SELECT id_myfyriwr FROM atebion_myfyriwr)
SELECT testun_ateb_myfyriwr FROM asesiadau_myfyriwr WHERE asesiad = "Arferol" INTERSECT SELECT testun_ateb_myfyriwr FROM asesiadau_myfyriwr WHERE asesiad = "Absennol"
SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau = "Arferol" INTERSECT SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau = "Absennol"
SELECT cod_math_cwestiwn FROM cwestiynau GROUP BY cod_math_cwestiwn HAVING count(*) >= 3
SELECT cod_math_cwestiwn FROM cwestiynau_mewn_arholiadau GROUP BY cod_math_cwestiwn HAVING count(*) >= 3
SELECT * FROM myfyrwyr
SELECT * FROM myfyrwyr
SELECT count(*) FROM cyfeiriadau
SELECT count(*) FROM cyfeiriadau
SELECT id_cyfeiriad , manylion_cyfeiriad FROM cyfeiriadau
SELECT id_cyfeiriad , manylion_cyfeiriad FROM cyfeiriadau
SELECT count(*) FROM cynhyrchion
SELECT count(*) FROM cynhyrchion
SELECT id_cynnyrch , cod_math_cynnyrch , enw_cynnyrch FROM cynhyrchion
SELECT id_cynnyrch , cod_math_cynnyrch , enw_cynnyrch FROM cynhyrchion
SELECT pris_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch = "Monitor"
SELECT pris_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch = "Monitor"
SELECT min(pris_cynnyrch) , avg(pris_cynnyrch) , max(pris_cynnyrch) FROM cynhyrchion
SELECT min(pris_cynnyrch) , avg(pris_cynnyrch) , max(pris_cynnyrch) FROM cynhyrchion
SELECT avg(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch = "Dillad"
SELECT avg(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch = "Dillad"
SELECT count(*) FROM cynhyrchion WHERE cod_math_cynnyrch = "Caledwedd"
SELECT count(*) FROM cynhyrchion WHERE cod_math_cynnyrch = "Caledwedd"
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT avg(pris_cynnyrch) FROM cynhyrchion)
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch > (SELECT avg(pris_cynnyrch) FROM cynhyrchion)
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = "Caledwedd" AND pris_cynnyrch > (SELECT avg(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch = "Caledwedd")
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = "Caledwedd" AND pris_cynnyrch > (SELECT avg(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch = "Caledwedd")
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = "Dillad" ORDER BY pris_cynnyrch DESC LIMIT 1
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = "Dillad" ORDER BY pris_cynnyrch DESC LIMIT 1
SELECT id_cynnyrch , enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = "Caledwedd" ORDER BY pris_cynnyrch ASC LIMIT 1
SELECT id_cynnyrch , enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch LIMIT 1
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch DESC
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch DESC
SELECT * FROM cynhyrchion WHERE cod_math_cynnyrch = "Caledwedd" ORDER BY pris_cynnyrch ASC
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch = "Caledwedd" ORDER BY pris_cynnyrch DESC
SELECT cod_math_cynnyrch , count(*) FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT count(*) , cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT cod_math_cynnyrch , avg(pris_cynnyrch) FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT cod_math_cynnyrch , avg(pris_cynnyrch) FROM cynhyrchion GROUP BY cod_math_cynnyrch
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch HAVING count(*) >= 2
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch HAVING count(*) >= 2
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY count(*) DESC LIMIT 1
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY count(*) DESC LIMIT 1
SELECT count(*) FROM cwsmeriaid
SELECT count(*) FROM cwsmeriaid
SELECT id_cwsmer , enw_cwsmer FROM cwsmeriaid
SELECT id_cwsmer , enw_cwsmer FROM cwsmeriaid
SELECT cyfeiriad_cwsmer , ffon_cwsmer , e_bost_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = "Jeromy"
SELECT cyfeiriad_cwsmer , ffon_cwsmer , e_bost_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = "Jeromy"
SELECT cod_dull_talu , count(*) FROM cwsmeriaid GROUP BY cod_dull_talu
SELECT cod_dull_talu , count(*) FROM cwsmeriaid GROUP BY cod_dull_talu
SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY count(*) DESC LIMIT 1
SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY count(*) DESC LIMIT 1
SELECT enw_cwsmer FROM cwsmeriaid WHERE cod_dull_talu = (SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY count(*) ASC LIMIT 1)
SELECT enw_cwsmer FROM cwsmeriaid WHERE cod_dull_talu = (SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY count(*) ASC LIMIT 1)
SELECT cod_dull_talu , rhif_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = "Jeromy"
SELECT cod_dull_talu , rhif_cwsmer FROM cwsmeriaid WHERE enw_cwsmer = "Jeromy"
SELECT DISTINCT cod_dull_talu FROM cwsmeriaid
SELECT DISTINCT cod_dull_talu FROM cwsmeriaid
SELECT id_cynnyrch , cod_math_cynnyrch FROM cynhyrchion ORDER BY enw_cynnyrch
SELECT id_cynnyrch , cod_math_cynnyrch FROM cynhyrchion ORDER BY enw_cynnyrch
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY count(*) ASC LIMIT 1
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY count(*) ASC LIMIT 1
SELECT count(*) FROM archebion_cwsmeriaid
SELECT count(*) FROM archebion_cwsmeriaid
SELECT T1.id_archeb , T1.dyddiad_archeb , T1.cod_statws_archeb FROM archebion_cwsmeriaid AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer WHERE T2.enw_cwsmer = "Jeromy"
SELECT T1.id_archeb , T1.dyddiad_archeb , T1.cod_statws_archeb FROM archebion_cwsmeriaid AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer WHERE T2.enw_cwsmer = "Jeromy"
SELECT T1.enw_cwsmer , T1.id_cwsmer , count(*) FROM cwsmeriaid AS T1 JOIN archebion_cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer
SELECT T1.enw_cwsmer , T1.id_cwsmer , count(*) FROM cwsmeriaid AS T1 JOIN archebion_cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer
SELECT T1.id_cwsmer , T1.enw_cwsmer , T1.ffon_cwsmer , T1.e_bost_cwsmer FROM cwsmeriaid AS T1 JOIN archebion_cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer ORDER BY count(*) DESC LIMIT 1
SELECT T1.id_cwsmer , T1.enw_cwsmer , T1.ffon_cwsmer , T1.e_bost_cwsmer FROM cwsmeriaid AS T1 JOIN archebion_cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer ORDER BY count(*) DESC LIMIT 1
SELECT cod_statws_archeb , count(*) FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb
SELECT cod_statws_archeb , count(*) FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb
SELECT cod_statws_archeb FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY count(*) DESC LIMIT 1
SELECT cod_statws_archeb FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY count(*) DESC LIMIT 1
SELECT count(*) FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion_cwsmeriaid)
SELECT count(*) FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archebion_cwsmeriaid)
SELECT enw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT id_cynnyrch FROM eitemau_archeb)
SELECT enw_cynnyrch FROM cynhyrchion WHERE id_cynnyrch NOT IN (SELECT id_cynnyrch FROM eitemau_archeb)
SELECT count(*) FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch WHERE T1.enw_cynnyrch = "Monitor"
SELECT count(*) FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch = T2.id_cynnyrch WHERE T1.cod_math_cynnyrch = "Monitor"
SELECT count(DISTINCT T1.id_cwsmer) FROM cwsmeriaid AS T1 JOIN archebion_cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer JOIN eitemau_archeb AS T3 ON T2.id_archeb = T3.id_archeb JOIN cynhyrchion AS T4 ON T3.id_cynnyrch = T4.id_cynnyrch WHERE T4.enw_cynnyrch = "Monitor"
SELECT count(DISTINCT T1.id_cwsmer) FROM archebion_cwsmeriaid AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb JOIN cynhyrchion AS T3 ON T2.id_cynnyrch = T3.id_cynnyrch WHERE T3.enw_cynnyrch = "Monitor"
SELECT count(DISTINCT id_cwsmer) FROM archebion_cwsmeriaid
SELECT count(DISTINCT id_cwsmer) FROM archebion_cwsmeriaid
SELECT id_cwsmer FROM cwsmeriaid EXCEPT SELECT id_cwsmer FROM archebion_cwsmeriaid
SELECT id_cwsmer FROM cwsmeriaid EXCEPT SELECT id_cwsmer FROM archebion_cwsmeriaid
SELECT DISTINCT T1.dyddiad_archeb , T1.id_archeb FROM archebion_cwsmeriaid AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb WHERE T2.maint_archeb > 6 OR T2.maint_archeb > 3
SELECT T1.id_archeb , T1.dyddiad_archeb FROM archebion_cwsmeriaid AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb WHERE T2.maint_archeb > 6 UNION SELECT T1.id_archeb , T1.dyddiad_archeb FROM archebion_cwsmeriaid AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb = T2.id_archeb GROUP BY T1.id_archeb HAVING count(*) > 3
SELECT count(*) FROM adeilad
SELECT count(*) FROM adeilad
SELECT enw FROM adeilad ORDER BY nifer_lloriau DESC
SELECT enw FROM adeilad ORDER BY nifer_lloriau ASC
SELECT cyfeiriad FROM adeilad ORDER BY blwyddyn_cwblhau DESC
SELECT cyfeiriad FROM adeilad ORDER BY blwyddyn_cwblhau DESC
SELECT max(nifer_lloriau) FROM adeilad WHERE blwyddyn_cwblhau = 1980
SELECT max(nifer_lloriau) FROM adeilad WHERE blwyddyn_cwblhau = 1980
SELECT avg(poblogaeth) , id_rhanbarth FROM rhanbarth GROUP BY id_rhanbarth
SELECT avg(poblogaeth) FROM rhanbarth
SELECT enw FROM rhanbarth ORDER BY enw
SELECT enw FROM rhanbarth ORDER BY enw
SELECT prifddinas FROM rhanbarth WHERE arwynebedd > 10000
SELECT prifddinas FROM rhanbarth WHERE arwynebedd > 10000
SELECT prifddinas FROM rhanbarth ORDER BY poblogaeth DESC LIMIT 1
SELECT prifddinas FROM rhanbarth ORDER BY poblogaeth DESC LIMIT 1
SELECT enw FROM rhanbarth ORDER BY arwynebedd DESC LIMIT 5
SELECT enw FROM rhanbarth ORDER BY arwynebedd DESC LIMIT 5
SELECT T1.enw , T2.enw FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth
SELECT T1.enw , T2.enw FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth
SELECT T1.enw FROM rhanbarth AS T1 JOIN adeilad AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth GROUP BY T1.id_rhanbarth HAVING count(*) > 1
SELECT T1.enw FROM rhanbarth AS T1 JOIN adeilad AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth GROUP BY T1.id_rhanbarth HAVING count(*) > 1
SELECT T1.prifddinas FROM rhanbarth AS T1 JOIN adeilad AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth GROUP BY T1.id_rhanbarth ORDER BY sum(T2.nifer_lloriau) DESC LIMIT 1
SELECT T1.prifddinas FROM rhanbarth AS T1 JOIN adeilad AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth GROUP BY T1.id_rhanbarth ORDER BY count(*) DESC LIMIT 1
SELECT T1.cyfeiriad , T2.prifddinas FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth
SELECT T1.cyfeiriad , T2.enw FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth
SELECT sum(nifer_lloriau) FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth WHERE T2.enw = "Abruzzo"
SELECT T1.nifer_lloriau FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth = T2.id_rhanbarth WHERE T2.enw = "Abruzzo"
SELECT blwyddyn_cwblhau , count(*) FROM adeilad GROUP BY blwyddyn_cwblhau
SELECT blwyddyn_cwblhau , count(*) FROM adeilad GROUP BY blwyddyn_cwblhau
SELECT blwyddyn_cwblhau FROM adeilad GROUP BY blwyddyn_cwblhau ORDER BY count(*) DESC LIMIT 1
SELECT blwyddyn_cwblhau FROM adeilad GROUP BY blwyddyn_cwblhau ORDER BY count(*) DESC LIMIT 1
SELECT enw FROM rhanbarth WHERE id_rhanbarth NOT IN (SELECT id_rhanbarth FROM adeilad)
SELECT enw FROM rhanbarth WHERE id_rhanbarth NOT IN (SELECT id_rhanbarth FROM adeilad)
SELECT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau > 20 UNION SELECT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau < 15
SELECT DISTINCT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau > 20 UNION SELECT DISTINCT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau < 15
SELECT DISTINCT cyfeiriad FROM adeilad
SELECT DISTINCT cyfeiriad FROM adeilad
SELECT blwyddyn_cwblhau FROM adeilad ORDER BY nifer_lloriau DESC
SELECT blwyddyn_cwblhau FROM adeilad ORDER BY nifer_lloriau DESC
SELECT manylion_sianel FROM sianeli ORDER BY manylion_sianel
SELECT manylion_sianel FROM sianeli ORDER BY manylion_sianel
SELECT count(*) FROM gwasanaethau
SELECT count(*) FROM gwasanaethau
SELECT cod_math_haen_ddadansoddol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol ORDER BY count(*) DESC LIMIT 1
SELECT cod_math_haen_ddadansoddol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol ORDER BY count(*) DESC LIMIT 1
SELECT T3.manylion_gwasanaeth FROM cwsmeriaid AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_cwsmer = T2.id_cwsmer JOIN gwasanaethau AS T3 ON T2.id_gwasanaeth = T3.id_gwasanaeth WHERE T1.manylion_cwsmer = "Hardy Kutch"
SELECT DISTINCT T3.manylion_gwasanaeth FROM cwsmeriaid AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_cwsmer = T2.id_cwsmer JOIN gwasanaethau AS T3 ON T2.id_gwasanaeth = T3.id_gwasanaeth WHERE T1.manylion_cwsmer = "Hardy Kutch"
SELECT T1.manylion_gwasanaeth FROM gwasanaethau AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth GROUP BY T1.id_gwasanaeth HAVING count(*) > 3
SELECT T1.manylion_gwasanaeth FROM gwasanaethau AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth GROUP BY T2.id_gwasanaeth HAVING count(*) > 3
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer ORDER BY count(*) DESC LIMIT 1
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer ORDER BY count(*) DESC LIMIT 1
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer ORDER BY count(*) DESC LIMIT 1
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer ORDER BY count(*) DESC LIMIT 1
SELECT manylion_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM cwsmeriaid_a_gwasanaethau)
SELECT manylion_cwsmer FROM cwsmeriaid WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM cwsmeriaid_a_gwasanaethau)
SELECT T2.manylion_cwsmer FROM cwsmeriaid_a_gwasanaethau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer JOIN gwasanaethau AS T3 ON T1.id_gwasanaeth = T3.id_gwasanaeth GROUP BY T1.id_gwasanaeth ORDER BY count(*) LIMIT 1
SELECT T2.manylion_cwsmer FROM cwsmeriaid_a_gwasanaethau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer ORDER BY count(*) DESC LIMIT 1
SELECT count(DISTINCT manylion_cwsmeriaid_a_gwasanaethau) FROM cwsmeriaid_a_gwasanaethau
SELECT count(*) FROM cwsmeriaid_a_gwasanaethau
SELECT * FROM cwsmeriaid WHERE manylion_cwsmer LIKE "%Kutch%"
SELECT manylion_cwsmer FROM cwsmeriaid WHERE manylion_cwsmer LIKE "%Kutch%"
SELECT DISTINCT T1.manylion_gwasanaeth FROM gwasanaethau AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth JOIN cwsmeriaid AS T3 ON T2.id_cwsmer = T3.id_cwsmer WHERE T3.manylion_cwsmer = "Hardy Kutch" UNION SELECT DISTINCT T1.manylion_gwasanaeth FROM gwasanaethau AS T1 JOIN rhyngweithiadau_cwsmer AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth WHERE T2.cod_statws = "da"
SELECT DISTINCT T3.manylion_gwasanaeth FROM cwsmeriaid AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_cwsmer = T2.id_cwsmer JOIN gwasanaethau AS T3 ON T2.id_gwasanaeth = T3.id_gwasanaeth WHERE T1.manylion_cwsmer = "Hardy Kutch" UNION SELECT DISTINCT T3.manylion_gwasanaeth FROM rhyngweithiadau_cwsmer AS T1 JOIN gwasanaethau AS T3 ON T1.id_gwasanaeth = T3.id_gwasanaeth WHERE T1.cod_statws = "da"
SELECT DISTINCT T1.manylion_gwasanaeth FROM gwasanaethau AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth JOIN rhyngweithiadau_cwsmer AS T3 ON T2.id_cwsmer = T3.id_cwsmer AND T2.id_gwasanaeth = T3.id_gwasanaeth JOIN cwsmeriaid AS T4 ON T3.id_cwsmer = T4.id_cwsmer WHERE T4.manylion_cwsmer = "Hardy Kutch" AND T3.cod_statws = "gwael"
SELECT DISTINCT T1.manylion_gwasanaeth FROM gwasanaethau AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth JOIN cwsmeriaid AS T3 ON T2.id_cwsmer = T3.id_cwsmer JOIN rhyngweithiadau_cwsmer AS T4 ON T4.id_gwasanaeth = T1.id_gwasanaeth AND T4.id_cwsmer = T3.id_cwsmer WHERE T3.manylion_cwsmer = "Hardy Kutch" AND T4.cod_statws = "gwael"
SELECT DISTINCT T1.manylion_gwasanaeth FROM gwasanaethau AS T1 JOIN rhyngweithiadau_cwsmer AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth JOIN sianeli AS T3 ON T2.id_sianel = T3.id_sianel WHERE T3.manylion_sianel = "15 ij"
SELECT DISTINCT T3.manylion_gwasanaeth FROM rhyngweithiadau_cwsmer AS T1 JOIN sianeli AS T2 JOIN gwasanaethau AS T3 ON T1.id_sianel = T2.id_sianel AND T1.id_gwasanaeth = T3.id_gwasanaeth WHERE T2.manylion_sianel = "15 ij"
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 JOIN rhyngweithiadau_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer WHERE T2.cod_statws = "Sownd" AND T2.manylion_gwasanaethau_a_sianeli = "gwael"
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 JOIN rhyngweithiadau_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer WHERE T2.cod_statws = "Sownd" AND T2.manylion_gwasanaethau_a_sianeli = "gwael"
SELECT count(*) FROM platfform_integreiddio AS T1 JOIN rhyngweithiadau_cwsmer AS T2 ON T1.id_rhyngweithiad_cwsmer = T2.id_rhyngweithiad_cwsmer WHERE T2.cod_statws = "llwyddiannus"
SELECT count(*) FROM platfform_integreiddio WHERE manylion_platfform_integreiddio = "Llwyddiant"
SELECT T1.manylion_cwsmer FROM cwsmeriaid AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_cwsmer = T2.id_cwsmer JOIN rhyngweithiadau_cwsmer AS T3 ON T2.id_cwsmer = T3.id_cwsmer JOIN platfform_integreiddio AS T4 ON T3.id_rhyngweithiad_cwsmer = T4.id_rhyngweithiad_cwsmer WHERE T4.cod_statws = "aflwyddiannus"
SELECT T2.manylion_cwsmer FROM platfform_integreiddio AS T1 JOIN cwsmeriaid AS T2 ON T1.id_rhyngweithiad_cwsmer = T2.id_cwsmeriaid_a_gwasanaethau WHERE T1.manylion_platfform_integreiddio = "Methu"
SELECT manylion_gwasanaeth FROM gwasanaethau WHERE id_gwasanaeth NOT IN (SELECT id_gwasanaeth FROM cwsmeriaid_a_gwasanaethau)
SELECT manylion_gwasanaeth FROM gwasanaethau WHERE id_gwasanaeth NOT IN (SELECT id_gwasanaeth FROM cwsmeriaid_a_gwasanaethau)
SELECT cod_math_haen_ddadansoddol , count(*) FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol
SELECT cod_math_haen_ddadansoddol , count(*) FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol
SELECT T2.manylion_gwasanaeth FROM cwsmeriaid_a_gwasanaethau AS T1 JOIN gwasanaethau AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth WHERE T1.manylion_cwsmeriaid_a_gwasanaethau = "anfodlon"
SELECT T1.manylion_gwasanaeth FROM gwasanaethau AS T1 JOIN cwsmeriaid_a_gwasanaethau AS T2 ON T1.id_gwasanaeth = T2.id_gwasanaeth WHERE T2.manylion_cwsmeriaid_a_gwasanaethau = "anfodlon"
SELECT count(*) FROM cerbydau
SELECT count(*) FROM cerbydau
SELECT enw FROM cerbydau ORDER BY blwyddyn_model DESC
SELECT enw FROM cerbydau ORDER BY blwyddyn_model DESC
SELECT DISTINCT math_o_system_yriant FROM cerbydau
SELECT DISTINCT math_o_system_yriant FROM cerbydau
SELECT enw , math_o_system_yriant , cost_flynyddol_tanwydd FROM cerbydau WHERE blwyddyn_model = 2013 OR blwyddyn_model = 2014
SELECT enw , math_o_system_yriant , cost_flynyddol_tanwydd FROM cerbydau WHERE blwyddyn_model = 2013 OR blwyddyn_model = 2014
SELECT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model = 2014 INTERSECT SELECT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model = 2013
SELECT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model = 2013 INTERSECT SELECT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model = 2014
SELECT math_o_system_yriant , count(*) FROM cerbydau GROUP BY math_o_system_yriant
SELECT math_o_system_yriant , count(*) FROM cerbydau GROUP BY math_o_system_yriant
SELECT math_o_system_yriant FROM cerbydau GROUP BY math_o_system_yriant ORDER BY count(*) DESC LIMIT 1
SELECT math_o_system_yriant FROM cerbydau GROUP BY math_o_system_yriant ORDER BY count(*) DESC LIMIT 1
SELECT min(cost_flynyddol_tanwydd) , max(cost_flynyddol_tanwydd) , avg(cost_flynyddol_tanwydd) FROM cerbydau
SELECT min(cost_flynyddol_tanwydd) , max(cost_flynyddol_tanwydd) , avg(cost_flynyddol_tanwydd) FROM cerbydau
SELECT enw , blwyddyn_model FROM cerbydau WHERE cyfradd_economi_tanwydd_dinas < cyfradd_economi_tanwydd_priffordd OR cyfradd_economi_tanwydd_dinas = cyfradd_economi_tanwydd_priffordd
SELECT enw , blwyddyn_model FROM cerbydau WHERE cyfradd_economi_tanwydd_dinas < cyfradd_economi_tanwydd_priffordd OR cyfradd_economi_tanwydd_dinas = cyfradd_economi_tanwydd_priffordd
SELECT math_o_system_yriant , avg(cost_flynyddol_tanwydd) FROM cerbydau GROUP BY math_o_system_yriant HAVING count(*) >= 2
SELECT T1.math_o_system_yriant , avg(T1.cost_flynyddol_tanwydd) FROM cerbydau AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau GROUP BY T1.math_o_system_yriant HAVING count(*) >= 2
SELECT enw , oedran , credyd_aelodaeth FROM cwsmeriaid
SELECT enw , oedran , credyd_aelodaeth FROM cwsmeriaid
SELECT enw , oedran FROM cwsmeriaid ORDER BY credyd_aelodaeth DESC LIMIT 1
SELECT enw , oedran FROM cwsmeriaid ORDER BY credyd_aelodaeth DESC LIMIT 1
SELECT avg(oedran) FROM cwsmeriaid WHERE credyd_aelodaeth > (SELECT avg(credyd_aelodaeth) FROM cwsmeriaid)
SELECT avg(oedran) FROM cwsmeriaid WHERE credyd_aelodaeth > (SELECT avg(credyd_aelodaeth) FROM cwsmeriaid)
SELECT * FROM gostyngiad
SELECT * FROM gostyngiad
SELECT T1.enw , T2.cyfanswm_oriau FROM cerbydau AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau
SELECT T1.enw , T2.cyfanswm_oriau FROM cerbydau AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau GROUP BY T2.id_cerbydau
SELECT enw FROM cerbydau WHERE id NOT IN (SELECT id_cerbydau FROM hanes_rhentu)
SELECT enw FROM cerbydau WHERE id NOT IN (SELECT id_cerbydau FROM hanes_rhentu)
SELECT T1.enw FROM cwsmeriaid AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cwsmer GROUP BY T2.id_cwsmer HAVING count(*) >= 2
SELECT T1.enw FROM cwsmeriaid AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cwsmer GROUP BY T1.id HAVING count(*) >= 2
SELECT T1.enw , T1.blwyddyn_model FROM cerbydau AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw , T1.blwyddyn_model FROM cerbydau AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw FROM cerbydau AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau ORDER BY T2.cyfanswm_oriau DESC
SELECT T1.enw FROM cerbydau AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau GROUP BY T2.id_cerbydau ORDER BY sum(T2.cyfanswm_oriau) DESC
SELECT T1.enw FROM gostyngiad AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_gostyngiad GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw FROM gostyngiad AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_gostyngiad GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT T2.enw , T2.math_o_system_yriant FROM hanes_rhentu AS T1 JOIN cerbydau AS T2 ON T1.id_cerbydau = T2.id WHERE T1.cyfanswm_oriau > 30
SELECT T1.enw , T1.math_o_system_yriant FROM cerbydau AS T1 JOIN hanes_rhentu AS T2 ON T1.id = T2.id_cerbydau GROUP BY T1.id HAVING sum(T2.cyfanswm_oriau) > 30
SELECT math_o_system_yriant , avg(cyfradd_economi_tanwydd_dinas) , avg(cyfradd_economi_tanwydd_priffordd) FROM cerbydau GROUP BY math_o_system_yriant
SELECT math_o_system_yriant , avg(cyfradd_economi_tanwydd_dinas) , avg(cyfradd_economi_tanwydd_priffordd) FROM cerbydau GROUP BY math_o_system_yriant
SELECT avg(swm_benthyciad) FROM benthyciadau_myfyriwr
SELECT avg(swm_benthyciad) FROM benthyciadau_myfyriwr
SELECT T1.data_bywgraffyddol , T1.id_myfyriwr FROM myfyrwyr AS T1 JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*) >= 2 INTERSECT SELECT T1.data_bywgraffyddol , T1.id_myfyriwr FROM myfyrwyr AS T1 JOIN cadwn_ol AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*) < 2
SELECT T1.data_bywgraffyddol , T1.id_myfyriwr FROM myfyrwyr AS T1 JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*) >= 2 UNION SELECT T1.data_bywgraffyddol , T1.id_myfyriwr FROM myfyrwyr AS T1 JOIN cadwn_ol AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*) < 2
SELECT DISTINCT T1.manylion_athro FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro WHERE T2.manylion_dosbarth LIKE '%data%' EXCEPT SELECT DISTINCT T1.manylion_athro FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro WHERE T2.manylion_dosbarth LIKE '%rhwyd%'
SELECT T1.manylion_athro FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro WHERE T2.manylion_dosbarth LIKE '%data%' EXCEPT SELECT T1.manylion_athro FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro WHERE T2.manylion_dosbarth LIKE '%rhwyd%'
SELECT data_bywgraffyddol FROM myfyrwyr EXCEPT SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN cadwn_ol AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr UNION SELECT data_bywgraffyddol FROM myfyrwyr EXCEPT SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT data_bywgraffyddol FROM myfyrwyr WHERE id_myfyriwr NOT IN (SELECT id_myfyriwr FROM cadwn_ol UNION SELECT id_myfyriwr FROM benthyciadau_myfyriwr)
SELECT T1.swm_benthyciad , T1.dyddiad_benthyciad FROM benthyciadau_myfyriwr AS T1 JOIN cyflawniadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*) >= 2
SELECT T1.swm_benthyciad , T1.dyddiad_benthyciad FROM benthyciadau_myfyriwr AS T1 JOIN cyflawniadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*) >= 2
SELECT T1.manylion_athro , T1.id_athro FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro GROUP BY T1.id_athro ORDER BY count(*) DESC LIMIT 1
SELECT T1.manylion_athro , T1.id_athro FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro GROUP BY T1.id_athro ORDER BY count(*) DESC LIMIT 1
SELECT DISTINCT T1.disgrifiad_math_cadwn_ol FROM math_cadwn_ol_cyfeirio AS T1 JOIN cadwn_ol AS T2 ON T1.cod_math_cadwn_ol = T2.cod_math_cadwn_ol
SELECT DISTINCT crynodeb_cadwn_ol FROM cadwn_ol
SELECT T1.manylion_myfyriwr , T2.disgrifiad_math_cyfeiriad FROM myfyrwyr AS T1 JOIN cyfeiriadau_myfyrwyr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT T1.manylion_myfyriwr , T2.disgrifiad_math_cyfeiriad FROM myfyrwyr AS T1 JOIN cyfeiriadau_myfyrwyr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT T1.manylion_cyfeiriad , T2.data_bywgraffyddol FROM cyfeiriadau AS T1 JOIN myfyrwyr AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_myfyriwr
SELECT T1.manylion_cyfeiriad , T2.data_bywgraffyddol FROM cyfeiriadau AS T1 JOIN myfyrwyr AS T2 ON T1.id_cyfeiriad = T2.id_myfyriwr
SELECT T1.data_bywgraffyddol , T2.dyddiad_trawsgrifiad FROM myfyrwyr AS T1 JOIN trawsgrifiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT T1.data_bywgraffyddol , T2.dyddiad_trawsgrifiad FROM myfyrwyr AS T1 JOIN trawsgrifiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT count(*) , manylion_monitro_ymddygiad FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad ORDER BY count(*) DESC LIMIT 1
SELECT manylion_monitro_ymddygiad , count(*) FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad ORDER BY count(*) DESC LIMIT 1
SELECT T1.data_bywgraffyddol , T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*) = 3 INTERSECT SELECT T1.data_bywgraffyddol , T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*) = (SELECT count(*) FROM myfyrwyr AS T3 JOIN monitro_ymddygiad AS T4 ON T3.id_myfyriwr = T4.id_myfyriwr GROUP BY T3.id_myfyriwr ORDER BY count(*) DESC LIMIT 1)
SELECT T1.data_bywgraffyddol , T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*) = 3 INTERSECT SELECT T1.data_bywgraffyddol , T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*) = (SELECT count(*) FROM myfyrwyr AS T3 JOIN monitro_ymddygiad AS T4 ON T3.id_myfyriwr = T4.id_myfyriwr GROUP BY T3.id_myfyriwr ORDER BY count(*) DESC LIMIT 1)
SELECT T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T2.id_myfyriwr ORDER BY count(*) DESC LIMIT 1
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.data_bywgraffyddol ORDER BY count(*) DESC LIMIT 1
SELECT T1.data_bywgraffyddol , T2.dyddiad_digwyddiad FROM myfyrwyr AS T1 JOIN digwyddiadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT T1.data_bywgraffyddol , T2.dyddiad_digwyddiad FROM myfyrwyr AS T1 JOIN digwyddiadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT count(*) , T1.disgrifiad_math_digwyddiad , T1.cod_math_digwyddiad FROM mathau_digwyddiad_cyfeirio AS T1 JOIN digwyddiadau_myfyriwr AS T2 ON T1.cod_math_digwyddiad = T2.cod_math_digwyddiad GROUP BY T1.cod_math_digwyddiad ORDER BY count(*) DESC LIMIT 1
SELECT T1.disgrifiad_math_digwyddiad , count(*) , T2.cod_math_digwyddiad FROM mathau_digwyddiad_cyfeirio AS T1 JOIN digwyddiadau_myfyriwr AS T2 ON T1.cod_math_digwyddiad = T2.cod_math_digwyddiad GROUP BY T2.cod_math_digwyddiad ORDER BY count(*) DESC LIMIT 1
SELECT T1.manylion_cyflawniad , T2.disgrifiad_math_cyflawniad FROM cyflawniadau AS T1 JOIN math_cyflawniad_cyfeirio AS T2 ON T1.cod_math_cyflawniad = T2.cod_math_cyflawniad
SELECT T1.manylion_cyflawniad , T2.disgrifiad_math_cyflawniad FROM cyflawniadau AS T1 JOIN math_cyflawniad_cyfeirio AS T2 ON T1.cod_math_cyflawniad = T2.cod_math_cyflawniad
SELECT count(*) FROM dosbarthiadau WHERE id_myfyriwr NOT IN (SELECT id_myfyriwr FROM cyflawniadau)
SELECT count(*) FROM dosbarthiadau WHERE id_myfyriwr NOT IN (SELECT id_myfyriwr FROM cyflawniadau)
SELECT dyddiad_trawsgrifiad , manylion_trawsgrifiad FROM trawsgrifiadau
SELECT dyddiad_trawsgrifiad , manylion_trawsgrifiad FROM trawsgrifiadau
SELECT cod_math_cyflawniad , manylion_cyflawniad , dyddiad_cyflawniad FROM cyflawniadau
SELECT cod_math_cyflawniad , manylion_cyflawniad , dyddiad_cyflawniad FROM cyflawniadau
SELECT dyddiad_ac_amser_dechrau_cadwn_ol , dyddiad_ac_amser_gorffen_cadwn_ol FROM cadwn_ol
SELECT dyddiad_ac_amser_dechrau_cadwn_ol , dyddiad_ac_amser_gorffen_cadwn_ol FROM cadwn_ol
SELECT data_bywgraffyddol FROM myfyrwyr WHERE manylion_myfyriwr LIKE '%Suite%'
SELECT data_bywgraffyddol FROM myfyrwyr WHERE manylion_myfyriwr LIKE "%Suite%"
SELECT T1.manylion_athro , T2.manylion_myfyriwr FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro
SELECT T1.manylion_athro , T2.manylion_myfyriwr FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro
SELECT id_athro , count(*) FROM dosbarthiadau GROUP BY id_athro ORDER BY count(*) DESC LIMIT 1
SELECT T1.manylion_athro , count(*) FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro GROUP BY T1.id_athro ORDER BY count(*) DESC LIMIT 1
SELECT count(*) , T1.id_myfyriwr FROM myfyrwyr AS T1 JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr ORDER BY count(*) DESC LIMIT 1
SELECT T1.manylion_myfyriwr , count(*) FROM myfyrwyr AS T1 JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr ORDER BY count(*) DESC LIMIT 1
SELECT T1.manylion_myfyriwr , T1.id_myfyriwr FROM myfyrwyr AS T1 JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*) = 2
SELECT id_myfyriwr FROM dosbarthiadau GROUP BY id_myfyriwr HAVING count(*) = 2
SELECT T1.cod_math_cadwn_ol , T1.disgrifiad_math_cadwn_ol FROM math_cadwn_ol_cyfeirio AS T1 JOIN cadwn_ol AS T2 ON T1.cod_math_cadwn_ol = T2.cod_math_cadwn_ol GROUP BY T1.cod_math_cadwn_ol ORDER BY count(*) DESC LIMIT 1
SELECT T1.cod_math_cadwn_ol , T1.disgrifiad_math_cadwn_ol FROM math_cadwn_ol_cyfeirio AS T1 JOIN cadwn_ol AS T2 ON T1.cod_math_cadwn_ol = T2.cod_math_cadwn_ol GROUP BY T1.cod_math_cadwn_ol ORDER BY count(*) DESC LIMIT 1
SELECT T1.data_bywgraffyddol , T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T2.swm_benthyciad > (SELECT avg(swm_benthyciad) FROM benthyciadau_myfyriwr)
SELECT T1.data_bywgraffyddol , T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr WHERE T2.swm_benthyciad > (SELECT avg(swm_benthyciad) FROM benthyciadau_myfyriwr)
SELECT dyddiad_benthyciad FROM benthyciadau_myfyriwr ORDER BY dyddiad_benthyciad ASC LIMIT 1
SELECT dyddiad_benthyciad FROM benthyciadau_myfyriwr ORDER BY dyddiad_benthyciad ASC LIMIT 1
SELECT T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr ORDER BY T2.swm_benthyciad LIMIT 1
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr ORDER BY T2.swm_benthyciad LIMIT 1
SELECT T1.dyddiad_trawsgrifiad FROM trawsgrifiadau AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr ORDER BY T2.swm_benthyciad DESC LIMIT 1
SELECT T1.dyddiad_trawsgrifiad FROM trawsgrifiadau AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr ORDER BY T2.swm_benthyciad DESC LIMIT 1
SELECT T1.manylion_athro FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro JOIN trawsgrifiadau AS T3 ON T2.id_myfyriwr = T3.id_myfyriwr ORDER BY T3.dyddiad_trawsgrifiad LIMIT 1
SELECT T1.manylion_athro FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro = T2.id_athro WHERE T2.id_myfyriwr = (SELECT id_myfyriwr FROM trawsgrifiadau ORDER BY dyddiad_trawsgrifiad LIMIT 1)
SELECT id_myfyriwr , sum(swm_benthyciad) FROM benthyciadau_myfyriwr GROUP BY id_myfyriwr
SELECT T1.manylion_myfyriwr , sum(T2.swm_benthyciad) FROM myfyrwyr AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr
SELECT T1.data_bywgraffyddol , count(*) FROM myfyrwyr AS T1 JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr
SELECT T1.id_myfyriwr , T1.data_bywgraffyddol , count(*) FROM myfyrwyr AS T1 JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr
SELECT count(DISTINCT id_myfyriwr) FROM cadwn_ol
SELECT count(DISTINCT id_myfyriwr) FROM cadwn_ol
SELECT T1.cod_math_cyfeiriad , T2.disgrifiad_math_cyfeiriad FROM cyfeiriadau_myfyrwyr AS T1 JOIN mathau_cyfeiriad_cyfeirio AS T2 ON T1.cod_math_cyfeiriad = T2.cod_math_cyfeiriad GROUP BY T1.cod_math_cyfeiriad ORDER BY count(*) DESC LIMIT 1
SELECT T1.cod_math_cyfeiriad , T2.disgrifiad_math_cyfeiriad FROM cyfeiriadau_myfyrwyr AS T1 JOIN mathau_cyfeiriad_cyfeirio AS T2 ON T1.cod_math_cyfeiriad = T2.cod_math_cyfeiriad GROUP BY T1.cod_math_cyfeiriad ORDER BY count(*) DESC LIMIT 1
SELECT data_bywgraffyddol FROM myfyrwyr EXCEPT SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr
SELECT data_bywgraffyddol FROM myfyrwyr WHERE id_myfyriwr IN (SELECT id_myfyriwr FROM digwyddiadau_myfyriwr EXCEPT SELECT id_myfyriwr FROM benthyciadau_myfyriwr)
SELECT T1.dyddiad_ac_amser_dechrau_cadwn_ol , T1.dyddiad_ac_amser_gorffen_cadwn_ol FROM cadwn_ol AS T1 JOIN trawsgrifiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*) = 2
SELECT T1.dyddiad_o , T1.dyddiad_tan FROM cyfeiriadau_myfyrwyr AS T1 JOIN trawsgrifiadau AS T2 ON T1.id_myfyriwr = T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*) = 2
SELECT dyddiad_ac_amser_dechrau_cadwn_ol FROM cadwn_ol
SELECT dyddiad_ac_amser_dechrau_cadwn_ol FROM cadwn_ol
SELECT enw FROM awdur
SELECT enw FROM awdur
SELECT enw , cyfeiriad FROM cleient
SELECT enw , cyfeiriad FROM cleient
SELECT teitl , isbn , pris_gwerthu FROM llyfr
SELECT teitl , isbn , pris_gwerthu FROM llyfr
SELECT count(*) FROM llyfr
SELECT count(*) FROM llyfr
SELECT count(*) FROM awdur
SELECT count(*) FROM awdur
SELECT count(*) FROM cleient
SELECT count(*) FROM cleient
SELECT enw , cyfeiriad FROM cleient ORDER BY enw
SELECT enw , cyfeiriad FROM cleient ORDER BY enw
SELECT teitl , awdur FROM llyfr
SELECT teitl , awdur FROM llyfr
SELECT T1.id_archeb , T2.enw FROM archebion AS T1 JOIN cleient AS T2 ON T1.id_cleient = T2.id_cleient
SELECT T1.id_archeb , T2.enw FROM archebion AS T1 JOIN cleient AS T2 ON T1.id_cleient = T2.id_cleient
SELECT T1.enw , count(*) FROM awdur AS T1 JOIN llyfr_awdur AS T2 ON T1.id_awdur = T2.awdur GROUP BY T1.enw
SELECT T1.enw , count(*) FROM awdur AS T1 JOIN llyfr_awdur AS T2 ON T1.id_awdur = T2.awdur GROUP BY T1.enw
SELECT T1.isbn , count(*) FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn GROUP BY T1.isbn
SELECT T1.isbn , count(*) FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn GROUP BY T1.isbn
SELECT isbn , sum(swm) FROM archeb_lyfrau GROUP BY isbn
SELECT T1.isbn , sum(T2.swm) FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn GROUP BY T1.isbn
SELECT T1.teitl FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn GROUP BY T2.isbn ORDER BY count(*) DESC LIMIT 1
SELECT T1.teitl FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn GROUP BY T2.isbn ORDER BY count(*) DESC LIMIT 1
SELECT T1.teitl , T1.pris_prynu FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn ORDER BY T2.swm DESC LIMIT 1
SELECT T1.teitl , T1.pris_prynu FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn GROUP BY T2.isbn ORDER BY count(*) DESC LIMIT 1
SELECT T1.teitl FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn
SELECT DISTINCT T1.teitl FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn JOIN archebion AS T3 ON T2.id_archeb = T3.id_archeb WHERE T3.dyddiad_dod_i_ben < "now"
SELECT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.id_cleient HAVING count(*) >= 1
SELECT DISTINCT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient
SELECT T1.enw , count(*) FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.enw
SELECT T1.enw , count(*) FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.enw
SELECT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.id_cleient ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.id_cleient ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw , count(*) FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.enw
SELECT T1.enw , count(*) FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.enw
SELECT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.id_cleient ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.id_cleient ORDER BY count(*) DESC LIMIT 1
SELECT teitl FROM llyfr WHERE isbn NOT IN (SELECT isbn FROM archeb_lyfrau)
SELECT teitl FROM llyfr WHERE isbn NOT IN (SELECT isbn FROM archeb_lyfrau)
SELECT enw FROM cleient EXCEPT SELECT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient
SELECT enw FROM cleient WHERE id_cleient NOT IN (SELECT id_cleient FROM archebion)
SELECT max(pris_gwerthu) , min(pris_gwerthu) FROM llyfr
SELECT max(pris_gwerthu) , min(pris_gwerthu) FROM llyfr
SELECT avg(pris_prynu) , avg(pris_gwerthu) FROM llyfr
SELECT avg(pris_prynu) , avg(pris_gwerthu) FROM llyfr
SELECT max(pris_prynu - pris_gwerthu) FROM llyfr
SELECT max(pris_prynu - pris_gwerthu) FROM llyfr
SELECT teitl FROM llyfr WHERE pris_gwerthu > (SELECT avg(pris_gwerthu) FROM llyfr)
SELECT teitl FROM llyfr WHERE pris_gwerthu > (SELECT avg(pris_gwerthu) FROM llyfr)
SELECT teitl FROM llyfr ORDER BY pris_gwerthu ASC LIMIT 1
SELECT teitl FROM llyfr WHERE pris_gwerthu = (SELECT min(pris_gwerthu) FROM llyfr)
SELECT teitl FROM llyfr ORDER BY pris_prynu DESC LIMIT 3
SELECT teitl FROM llyfr ORDER BY pris_prynu DESC LIMIT 1
SELECT avg(pris_gwerthu) FROM llyfr WHERE awdur = "George Orwell"
SELECT avg(pris_gwerthu) FROM llyfr WHERE awdur = "George Orwell"
SELECT pris_gwerthu FROM llyfr WHERE awdur = "Plato"
SELECT pris_gwerthu FROM llyfr WHERE awdur = "Plato"
SELECT teitl FROM llyfr WHERE awdur = "George Orwell" ORDER BY pris_gwerthu LIMIT 1
SELECT teitl FROM llyfr WHERE awdur = "George Orwell" ORDER BY pris_gwerthu LIMIT 1
SELECT teitl FROM llyfr WHERE awdur = "Plato" AND pris_prynu < (SELECT avg(pris_gwerthu) FROM llyfr)
SELECT teitl FROM llyfr WHERE awdur = "Plato" AND pris_gwerthu < (SELECT avg(pris_gwerthu) FROM llyfr)
SELECT awdur FROM llyfr WHERE teitl = "Balchder a Rhagfarn"
SELECT awdur FROM llyfr WHERE teitl = "Balchder a Rhagfarn"
SELECT T1.teitl FROM llyfr AS T1 JOIN awdur AS T2 ON T1.awdur = T2.id_awdur WHERE T2.enw LIKE '%Plato%'
SELECT T1.teitl FROM llyfr AS T1 JOIN awdur AS T2 ON T1.awdur = T2.enw WHERE T2.enw LIKE "%Plato%"
SELECT count(*) FROM archeb_lyfrau AS T1 JOIN llyfr AS T2 ON T1.isbn = T2.isbn WHERE T2.teitl = "Balchder a Rhagfarn"
SELECT count(*) FROM archebion WHERE dyddiad_dod_i_ben = "Balchder a Rhagfarn"
SELECT id_archeb FROM archeb_lyfrau AS T1 JOIN llyfr AS T2 ON T1.isbn = T2.isbn WHERE T2.teitl = "Balchder a Rhagfarn" INTERSECT SELECT id_archeb FROM archeb_lyfrau AS T1 JOIN llyfr AS T2 ON T1.isbn = T2.isbn WHERE T2.teitl = "Y Tywysog Bach"
SELECT id_archeb FROM archeb_lyfrau AS T1 JOIN llyfr AS T2 ON T1.isbn = T2.isbn WHERE T2.teitl = "Balchder a Rhagfarn" INTERSECT SELECT id_archeb FROM archeb_lyfrau AS T1 JOIN llyfr AS T2 ON T1.isbn = T2.isbn WHERE T2.teitl = "Y Tywysog Bach"
SELECT T3.isbn FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient JOIN archeb_lyfrau AS T3 ON T2.id_archeb = T3.id_archeb WHERE T1.enw = "Peter Doe" INTERSECT SELECT T3.isbn FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient JOIN archeb_lyfrau AS T3 ON T2.id_archeb = T3.id_archeb WHERE T1.enw = "James Smith"
SELECT T3.isbn FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient JOIN archeb_lyfrau AS T3 ON T2.id_archeb = T3.id_archeb WHERE T1.enw = "Peter Doe" INTERSECT SELECT T3.isbn FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient JOIN archeb_lyfrau AS T3 ON T2.id_archeb = T3.id_archeb WHERE T1.enw = "James Smith"
SELECT T3.teitl FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient JOIN archeb_lyfrau AS T4 ON T2.id_archeb = T4.id_archeb JOIN llyfr AS T3 ON T4.isbn = T3.isbn WHERE T1.enw = "Peter Doe" EXCEPT SELECT T3.teitl FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient JOIN archeb_lyfrau AS T4 ON T2.id_archeb = T4.id_archeb JOIN llyfr AS T3 ON T4.isbn = T3.isbn WHERE T1.enw = "James Smith"
SELECT T1.teitl FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn JOIN archebion AS T3 ON T2.id_archeb = T3.id_archeb JOIN cleient AS T4 ON T3.id_cleient = T4.id_cleient WHERE T4.enw = "Peter Doe" EXCEPT SELECT T1.teitl FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn = T2.isbn JOIN archebion AS T3 ON T2.id_archeb = T3.id_archeb JOIN cleient AS T4 ON T3.id_cleient = T4.id_cleient WHERE T4.enw = "James Smith"
SELECT DISTINCT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient JOIN archeb_lyfrau AS T3 ON T2.id_archeb = T3.id_archeb JOIN llyfr AS T4 ON T3.isbn = T4.isbn WHERE T4.teitl = "Balchder a Rhagfarn"
SELECT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient = T2.id_cleient JOIN archeb_lyfrau AS T3 ON T3.id_archeb = T2.id_archeb JOIN llyfr AS T4 ON T4.isbn = T3.isbn WHERE T4.teitl = "Balchder a Rhagfarn"
SELECT count(*) FROM llyfr
SELECT teitl FROM llyfr ORDER BY teitl DESC
SELECT teitl FROM llyfr ORDER BY tudalennau DESC
SELECT math , rhyddhau FROM llyfr
SELECT max(penodau) , min(penodau) FROM llyfr
SELECT teitl FROM llyfr WHERE math != "Bardd"
SELECT avg(sgor) FROM adolygiad
SELECT T1.teitl , T2.sgor FROM llyfr AS T1 JOIN adolygiad AS T2 ON T1.id_llybr = T2.id_llyfr
SELECT T2.sgor FROM llyfr AS T1 JOIN adolygiad AS T2 ON T1.id_llybr = T2.id_llyfr ORDER BY T1.penodau DESC LIMIT 1
SELECT T1.safle FROM adolygiad AS T1 JOIN llyfr AS T2 ON T1.id_llyfr = T2.id_llyfr ORDER BY T2.tudalennau LIMIT 1
SELECT T1.teitl FROM llyfr AS T1 JOIN adolygiad AS T2 ON T1.id_llybr = T2.id_llyfr ORDER BY T2.safle LIMIT 1
SELECT avg(T1.darllenwyr_mewn_miliynau) FROM adolygiad AS T1 JOIN llyfr AS T2 ON T1.id_llybr = T2.id_llyfr WHERE T2.math = "Nofel"
SELECT math , count(*) FROM llyfr GROUP BY math
SELECT math FROM llyfr GROUP BY math ORDER BY count(*) DESC LIMIT 1
SELECT math FROM llyfr GROUP BY math HAVING count(*) >= 3
SELECT T1.teitl FROM llyfr AS T1 JOIN adolygiad AS T2 ON T1.id_llybr = T2.id_llyfr ORDER BY T2.sgor DESC
SELECT T1.teitl , T1.sain FROM llyfr AS T1 JOIN adolygiad AS T2 ON T1.id_llybr = T2.id_llyfr ORDER BY T2.darllenwyr_mewn_miliynau DESC
SELECT count(*) FROM llyfr WHERE id_llyfr NOT IN (SELECT id_llyfr FROM adolygiad)
SELECT DISTINCT math FROM llyfr WHERE penodau > 75 UNION SELECT DISTINCT math FROM llyfr WHERE penodau < 50
SELECT count(DISTINCT math) FROM llyfr
SELECT math , teitl FROM llyfr WHERE id_llyfr NOT IN (SELECT id_llyfr FROM adolygiad)
SELECT count(*) FROM cwsmer
SELECT count(*) FROM cwsmer
SELECT enw FROM cwsmer ORDER BY lefel_aelodaeth DESC
SELECT enw FROM cwsmer ORDER BY lefel_aelodaeth ASC
SELECT cenedligrwydd , credyd_cerdyn FROM cwsmer
SELECT cenedligrwydd , credyd_cerdyn FROM cwsmer
SELECT enw FROM cwsmer WHERE cenedligrwydd = "Lloegr" OR cenedligrwydd = "Awstralia"
SELECT enw FROM cwsmer WHERE cenedligrwydd = "Lloegr" OR cenedligrwydd = "Awstralia"
SELECT avg(credyd_cerdyn) FROM cwsmer WHERE lefel_aelodaeth > 1
SELECT credyd_cerdyn FROM cwsmer WHERE lefel_aelodaeth > 1
SELECT credyd_cerdyn FROM cwsmer ORDER BY lefel_aelodaeth DESC LIMIT 1
SELECT credyd_cerdyn FROM cwsmer ORDER BY lefel_aelodaeth DESC LIMIT 1
SELECT cenedligrwydd , count(*) FROM cwsmer GROUP BY cenedligrwydd
SELECT cenedligrwydd , count(*) FROM cwsmer GROUP BY cenedligrwydd
SELECT cenedligrwydd FROM cwsmer GROUP BY cenedligrwydd ORDER BY count(*) DESC LIMIT 1
SELECT cenedligrwydd FROM cwsmer GROUP BY cenedligrwydd ORDER BY count(*) DESC LIMIT 1
SELECT cenedligrwydd FROM cwsmer WHERE credyd_cerdyn < 50 UNION SELECT cenedligrwydd FROM cwsmer WHERE credyd_cerdyn > 75
SELECT cenedligrwydd FROM cwsmer WHERE credyd_cerdyn > 50 INTERSECT SELECT cenedligrwydd FROM cwsmer WHERE credyd_cerdyn < 75
SELECT T1.enw , T2.enw_saig FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer
SELECT T1.enw , T2.enw_saig FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer
SELECT T1.enw , T2.enw_saig FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer ORDER BY T2.maint DESC
SELECT T1.enw , T2.enw_saig FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer ORDER BY T2.maint DESC
SELECT T1.enw , sum(T2.maint) FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer
SELECT T1.enw , sum(T2.maint) FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer
SELECT id_cwsmer FROM archeb_cwsmer GROUP BY id_cwsmer HAVING sum(maint) > 1
SELECT T1.enw FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer GROUP BY T1.id_cwsmer HAVING sum(T2.maint) > 1
SELECT DISTINCT rheolwr FROM cangen
SELECT DISTINCT rheolwr FROM cangen
SELECT enw FROM cwsmer EXCEPT SELECT T1.enw FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer = T2.id_cwsmer
SELECT enw FROM cwsmer WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archeb_cwsmer)
SELECT count(*) FROM aelod
SELECT enw FROM aelod ORDER BY oedran DESC
SELECT enw , cenedligrwydd FROM aelod
SELECT enw FROM aelod WHERE cenedligrwydd != 'Lloegr'
SELECT enw FROM aelod WHERE oedran = 19 OR oedran = 20
SELECT enw FROM aelod ORDER BY oedran DESC LIMIT 1
SELECT cenedligrwydd , count(*) FROM aelod GROUP BY cenedligrwydd
SELECT cenedligrwydd FROM aelod GROUP BY cenedligrwydd ORDER BY count(*) DESC LIMIT 1
SELECT cenedligrwydd FROM aelod GROUP BY cenedligrwydd HAVING count(*) >= 2
SELECT T2.arweinydd_tim , T2.enw_clwb FROM arweinydd_clwb AS T1 JOIN clwb AS T2 ON T1.id_clwb = T2.id_clwb
SELECT arweinydd_tim FROM clwb WHERE safle_cyffredinol > 100
SELECT T2.enw_clwb , T1.enw FROM arweinydd_clwb AS T1 JOIN clwb AS T2 ON T1.id_clwb = T2.id_clwb WHERE T1.blwyddyn_ymuno < 2018
SELECT arweinydd_tim FROM clwb WHERE enw_clwb = "Houston"
SELECT enw FROM aelod WHERE id_aelod NOT IN (SELECT id_aelod FROM arweinydd_clwb)
SELECT cenedligrwydd FROM aelod WHERE oedran > 22 INTERSECT SELECT cenedligrwydd FROM aelod WHERE oedran < 19
SELECT avg(T1.oedran) FROM aelod AS T1 JOIN arweinydd_clwb AS T2 ON T1.id_aelod = T2.id_aelod
SELECT enw_clwb FROM clwb WHERE enw_clwb LIKE '%state%'
SELECT T1.enw_is_set_casgliad FROM is_setiau_casgliad AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T1.id_is_set_casgliad = T2.id_is_set_casgliad
SELECT enw_is_set_casgliad FROM is_setiau_casgliad
SELECT manylion_is_set_casgliad FROM is_setiau_casgliad WHERE enw_is_set_casgliad = "Prif gasgliad"
SELECT T1.disgrifiad_casgliad FROM casgliadau AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T1.id_casgliad = T2.id_casgliad JOIN is_setiau_casgliad AS T3 ON T2.id_is_set_casgliad = T3.id_is_set_casgliad WHERE T3.enw_is_set_casgliad = 'Prif gasgliad'
SELECT enw_is_set_dogfen FROM is_setiau_dogfen
SELECT enw_is_set_dogfen FROM is_setiau_dogfen
SELECT manylion_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT manylion_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = "Gorau ar gyfer 2000"
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen
SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE perchennog = "Marlin"
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE perchennog = "Marlin"
SELECT perchennog FROM gwrthrychau_dogfen WHERE disgrifiad = 'Casgliad Braeden'
SELECT T1.perchennog FROM gwrthrychau_dogfen AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen JOIN casgliadau AS T3 ON T2.id_casgliad = T3.id_casgliad WHERE T3.disgrifiad_casgliad = 'Casgliad Braeden'
SELECT T1.perchennog FROM gwrthrychau_dogfen AS T1 JOIN gwrthrychau_dogfen AS T2 ON T1.id_gwrthrych_dogfen_rhiant = T2.id_gwrthrych_dogfen WHERE T1.perchennog = 'Marlin'
SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE perchennog = 'Marlin'
SELECT DISTINCT disgrifiad FROM gwrthrychau_dogfen
SELECT DISTINCT disgrifiad FROM gwrthrychau_dogfen
SELECT count(*) FROM gwrthrychau_dogfen WHERE perchennog = "Marlin"
SELECT count(*) FROM gwrthrychau_dogfen WHERE perchennog = "Marlin"
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen EXCEPT SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen EXCEPT SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen
SELECT T1.disgrifiad , count(*) FROM gwrthrychau_dogfen AS T1 JOIN gwrthrychau_dogfen AS T2 ON T1.id_gwrthrych_dogfen_rhiant = T2.id_gwrthrych_dogfen WHERE T1.disgrifiad != T2.disgrifiad GROUP BY T1.disgrifiad
SELECT count(*) , id_casgliad_rhiant FROM dogfennau_mewn_casgliadau JOIN gwrthrychau_dogfen ON gwrthrychau_dogfen.id_gwrthrych_dogfen = dogfennau_mewn_casgliadau.id_gwrthrych_dogfen GROUP BY id_casgliad_rhiant
SELECT enw_casgliad FROM casgliadau
SELECT enw_casgliad FROM casgliadau
SELECT disgrifiad_casgliad FROM casgliadau WHERE enw_casgliad = "Gorau"
SELECT disgrifiad_casgliad FROM casgliadau WHERE enw_casgliad = 'Gorau'
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN casgliadau AS T2 ON T1.id_casgliad_rhiant = T2.id_casgliad WHERE T2.enw_casgliad = "Braf"
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN casgliadau AS T2 ON T1.id_casgliad_rhiant = T2.id_casgliad WHERE T2.enw_casgliad = "Braf"
SELECT enw_casgliad FROM casgliadau WHERE id_casgliad_rhiant = "null"
SELECT enw_casgliad FROM casgliadau WHERE id_casgliad_rhiant = "null"
SELECT T1.disgrifiad FROM gwrthrychau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen GROUP BY T1.id_gwrthrych_dogfen HAVING count(*) > 1
SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen GROUP BY id_gwrthrych_dogfen HAVING count(*) > 1
SELECT count(*) FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = "Gorau" AND T2.id_gwrthrych_dogfen NOT IN (SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE id_gwrthrych_dogfen_rhiant = (SELECT id_casgliad_rhiant FROM casgliadau WHERE enw_casgliad = "Gorau") )
SELECT count(*) FROM casgliadau AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T1.id_casgliad = T2.id_casgliad_cysylltiedig WHERE T2.id_is_set_casgliad = (SELECT id_is_set_casgliad FROM is_setiau_casgliad WHERE enw_is_set_casgliad = "Gorau")
SELECT T1.disgrifiad FROM gwrthrychau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen_cysylltiedig WHERE T2.id_gwrthrych_dogfen = (SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen WHERE perchennog = "Ransom")
SELECT id_gwrthrych_dogfen_cysylltiedig FROM aelodau_is_set_dogfen AS T1 JOIN gwrthrychau_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen WHERE T2.perchennog = "Ransom"
SELECT T1.id_is_set_casgliad , T1.enw_is_set_casgliad , count(*) FROM is_setiau_casgliad AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T1.id_is_set_casgliad = T2.id_is_set_casgliad GROUP BY T1.id_is_set_casgliad
SELECT T1.id_is_set_casgliad , T1.enw_is_set_casgliad , count(*) FROM is_setiau_casgliad AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T1.id_is_set_casgliad = T2.id_is_set_casgliad GROUP BY T1.id_is_set_casgliad
SELECT T1.enw_is_set_dogfen , count(*) FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen GROUP BY T1.id_is_set_dogfen ORDER BY count(*) DESC LIMIT 1
SELECT id_gwrthrych_dogfen , count(*) FROM gwrthrychau_dogfen GROUP BY id_gwrthrych_dogfen
SELECT T1.enw_is_set_dogfen , count(*) FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen GROUP BY T1.id_is_set_dogfen ORDER BY count(*) ASC LIMIT 1
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen GROUP BY id_gwrthrych_dogfen_rhiant ORDER BY count(*) LIMIT 1
SELECT T1.enw_is_set_dogfen , count(*) FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen GROUP BY T1.id_is_set_dogfen HAVING count(*) >= 2 AND count(*) <= 4
SELECT id_gwrthrych_dogfen , count(*) FROM aelodau_is_set_dogfen GROUP BY id_gwrthrych_dogfen HAVING count(*) BETWEEN 2 AND 4
SELECT DISTINCT T2.perchennog FROM is_setiau_dogfen AS T1 JOIN gwrthrychau_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_gwrthrych_dogfen_rhiant JOIN aelodau_is_set_dogfen AS T3 ON T1.id_is_set_dogfen = T3.id_is_set_dogfen WHERE T2.perchennog = "Braeden"
SELECT DISTINCT T1.perchennog FROM gwrthrychau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen_cysylltiedig JOIN is_setiau_dogfen AS T3 ON T2.id_is_set_dogfen = T3.id_is_set_dogfen WHERE T3.enw_is_set_dogfen = "Braeden"
SELECT DISTINCT T1.enw_is_set_dogfen FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen JOIN gwrthrychau_dogfen AS T3 ON T2.id_gwrthrych_dogfen = T3.id_gwrthrych_dogfen WHERE T3.perchennog = "Braeden"
SELECT DISTINCT T1.enw_is_set_dogfen FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen JOIN gwrthrychau_dogfen AS T3 ON T2.id_gwrthrych_dogfen = T3.id_gwrthrych_dogfen WHERE T3.perchennog = "Braeden"
SELECT id_is_set_dogfen , enw_is_set_dogfen , count(*) FROM is_setiau_dogfen GROUP BY id_is_set_dogfen
SELECT id_is_set_dogfen , enw_is_set_dogfen , count(DISTINCT id_gwrthrych_dogfen) FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen GROUP BY T1.id_is_set_dogfen
SELECT T1.enw_is_set_dogfen , count(*) FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen GROUP BY T1.enw_is_set_dogfen ORDER BY count(*) DESC LIMIT 1
SELECT id_is_set_dogfen , enw_is_set_dogfen , count(DISTINCT id_gwrthrych_dogfen) FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen GROUP BY id_is_set_dogfen ORDER BY count(DISTINCT id_gwrthrych_dogfen) DESC LIMIT 1
SELECT id_gwrthrych_dogfen FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen WHERE T1.enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT id_gwrthrych_dogfen FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen WHERE T1.enw_is_set_dogfen = 'Gorau ar gyfer 2000'
SELECT T1.enw_is_set_dogfen , T2.id_gwrthrych_dogfen FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T3 ON T1.id_is_set_dogfen = T3.id_is_set_dogfen JOIN gwrthrychau_dogfen AS T2 ON T3.id_gwrthrych_dogfen_cysylltiedig = T2.id_gwrthrych_dogfen
SELECT T1.enw_is_set_dogfen , T2.id_gwrthrych_dogfen FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen
SELECT T2.enw_casgliad FROM dogfennau_mewn_casgliadau AS T1 JOIN casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad JOIN gwrthrychau_dogfen AS T3 ON T1.id_gwrthrych_dogfen = T3.id_gwrthrych_dogfen WHERE T3.perchennog = 'Ransom'
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad JOIN gwrthrychau_dogfen AS T3 ON T2.id_gwrthrych_dogfen = T3.id_gwrthrych_dogfen WHERE T3.perchennog = 'Ransom'
SELECT count(*) , T1.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen GROUP BY T1.id_gwrthrych_dogfen HAVING count(*) = 1
SELECT id_gwrthrych_dogfen , count(*) FROM dogfennau_mewn_casgliadau GROUP BY id_gwrthrych_dogfen
SELECT count(*) FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = 'Gorau'
SELECT count(*) FROM gwrthrychau_dogfen AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen JOIN casgliadau AS T3 ON T2.id_casgliad = T3.id_casgliad WHERE T3.enw_casgliad = 'Gorau'
SELECT T1.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen JOIN casgliadau AS T3 ON T2.id_casgliad = T3.id_casgliad WHERE T3.enw_casgliad = "Gorau"
SELECT count(*) FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = "Gorau"
SELECT T1.enw_casgliad , T1.id_casgliad , count(*) FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad GROUP BY T1.id_casgliad ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw_casgliad , T2.enw_is_set_casgliad , count(*) FROM casgliadau AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T1.id_casgliad = T2.id_casgliad JOIN is_setiau_casgliad AS T3 ON T2.id_is_set_casgliad = T3.id_is_set_casgliad WHERE T1.enw_casgliad = 'Gorau' GROUP BY T2.enw_is_set_casgliad ORDER BY count(*) DESC LIMIT 1
SELECT T1.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen JOIN is_setiau_dogfen AS T3 ON T2.id_is_set_dogfen = T3.id_is_set_dogfen WHERE T3.enw_is_set_dogfen = "Gorau for 2000" INTERSECT SELECT T1.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_gwrthrych_dogfen = T2.id_gwrthrych_dogfen JOIN casgliadau AS T3 ON T2.id_casgliad = T3.id_casgliad WHERE T3.enw_casgliad = "Gorau"
SELECT DISTINCT T3.id_gwrthrych_dogfen FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen JOIN gwrthrychau_dogfen AS T3 ON T2.id_gwrthrych_dogfen = T3.id_gwrthrych_dogfen JOIN dogfennau_mewn_casgliadau AS T4 ON T3.id_gwrthrych_dogfen = T4.id_gwrthrych_dogfen JOIN casgliadau AS T5 ON T4.id_casgliad = T5.id_casgliad WHERE T1.enw_is_set_dogfen = 'Gorau for 2000' AND T5.enw_casgliad = 'Gorau'
SELECT id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau AS T1 JOIN casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T2.enw_casgliad = "Gorau" EXCEPT SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen AS T1 JOIN is_setiau_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen WHERE T2.enw_is_set_dogfen = "Gorau for 2000"
SELECT id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau AS T1 JOIN casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T2.enw_casgliad = "Gorau" EXCEPT SELECT id_gwrthrych_dogfen FROM aelodau_is_set_dogfen AS T1 JOIN is_setiau_dogfen AS T2 ON T1.id_is_set_dogfen = T2.id_is_set_dogfen WHERE T2.enw_is_set_dogfen = "Gorau for 2000"
SELECT id_gwrthrych_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = "Gorau" FOR 2000 UNION SELECT id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau WHERE id_casgliad IN (SELECT id_casgliad FROM casgliadau WHERE enw_casgliad = "Gorau")
SELECT DISTINCT id_gwrthrych_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = 'Gorau for 2000' UNION SELECT DISTINCT id_gwrthrych_dogfen FROM dogfennau_mewn_casgliadau AS T1 JOIN casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T2.enw_casgliad = 'Gorau'
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T1.id_casgliad = T2.id_casgliad_cysylltiedig WHERE T1.enw_casgliad = "Gorau"
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T1.id_casgliad = T2.id_casgliad_cysylltiedig WHERE T1.enw_casgliad = "Gorau"
SELECT count(*) FROM casgliadau AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T1.id_casgliad = T2.id_casgliad_cysylltiedig WHERE T1.enw_casgliad = "Gorau"
SELECT count(*) FROM casgliadau WHERE enw_casgliad LIKE '%Gorau%'
SELECT T1.enw_is_set_casgliad FROM is_setiau_casgliad AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T1.id_is_set_casgliad = T2.id_is_set_casgliad JOIN casgliadau AS T3 ON T2.id_casgliad = T3.id_casgliad WHERE T3.enw_casgliad = "Gorau"
SELECT T1.enw_is_set_casgliad FROM is_setiau_casgliad AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T1.id_is_set_casgliad = T2.id_is_set_casgliad JOIN casgliadau AS T3 ON T2.id_casgliad = T3.id_casgliad WHERE T3.enw_casgliad = 'Gorau'
SELECT count(*) FROM caneauon WHERE enw LIKE "%Cariad%"
SELECT enw FROM caneauon ORDER BY cyfieithiad_saesneg
SELECT enw , iaith FROM caneauon
SELECT max(ansawdd_sain_llais) , min(ansawdd_sain_llais) FROM sgor_perfformiad
SELECT T2.ansawdd_sain_llais , T2.tempo_rhythm , T2.presenoldeb_llwyfan FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr WHERE T1.enw = 'Freeway'
SELECT id , iaith , artist_gwreiddiol FROM caneuon WHERE enw != 'Love'
SELECT enw , artist_gwreiddiol FROM caneauon WHERE cyfieithiad_saesneg = "All the streets of love"
SELECT DISTINCT T1.presenoldeb_llwyfan FROM sgor_perfformiad AS T1 JOIN caneauon AS T2 ON T1.id_caneuon = T2.id WHERE T2.iaith = 'Saesneg'
SELECT T1.id , T1.enw FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr GROUP BY T1.id HAVING count(*) >= 2
SELECT T1.id , T1.enw , T1.poblogrwydd FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr GROUP BY T1.id ORDER BY count(*) DESC
SELECT T1.id , T1.enw FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr WHERE T2.ansawdd_sain_llais = 5 OR T2.tempo_rhythm = 5
SELECT T2.ansawdd_sain_llais FROM caneauon AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_caneuon WHERE T1.enw = "Merched y Balcanau" AND T1.iaith = "Saesneg"
SELECT T1.id , T1.enw FROM caneauon AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_caneuon GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT count(*) FROM sgor_perfformiad WHERE presenoldeb_llwyfan < 7 OR presenoldeb_llwyfan > 9
SELECT count(*) FROM caneauon WHERE id NOT IN (SELECT id_caneuon FROM sgor_perfformiad)
SELECT T1.iaith , avg(T2.tempo_rhythm) FROM caneauon AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_caneuon GROUP BY T1.iaith
SELECT DISTINCT T1.enw FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr JOIN caneauon AS T3 ON T2.id_caneuon = T3.id WHERE T3.iaith = 'Saesneg'
SELECT T1.enw , T1.poblogrwydd FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr JOIN caneauon AS T3 ON T2.id_caneuon = T3.id WHERE T3.iaith = 'Croateg' INTERSECT SELECT T1.enw , T1.poblogrwydd FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_cyfranogwr JOIN caneauon AS T3 ON T2.id_caneuon = T3.id WHERE T3.iaith = 'Saesneg'
SELECT enw FROM caneauon WHERE enw LIKE "%Yw%"
SELECT T1.artist_gwreiddiol FROM caneuon AS T1 JOIN sgor_perfformiad AS T2 ON T1.id = T2.id_caneuon WHERE T2.tempo_rhythm > 5 ORDER BY T2.ansawdd_sain_llais DESC
SELECT count(*) FROM dinas
SELECT count(*) FROM dinas
SELECT DISTINCT talaith FROM dinas
SELECT DISTINCT talaith FROM dinas
SELECT count(DISTINCT gwlad) FROM dinas
SELECT count(DISTINCT gwlad) FROM dinas
SELECT enw_dinas , cod_dinas , talaith , gwlad FROM dinas
SELECT enw_dinas , cod_dinas , talaith , gwlad FROM dinas
SELECT lledred , hydred FROM dinas WHERE enw_dinas = "Baltimore"
SELECT lledred , hydred FROM dinas WHERE enw_dinas = "Baltimore"
SELECT enw_dinas FROM dinas WHERE talaith = "PA"
SELECT enw_dinas FROM dinas WHERE talaith = "PA"
SELECT count(*) FROM dinas WHERE gwlad = "Canada"
SELECT count(*) FROM dinas WHERE gwlad = "Canada"
SELECT enw_dinas FROM dinas WHERE gwlad = 'UDA' ORDER BY lledred
SELECT enw_dinas FROM dinas WHERE gwlad = 'Y Deyrnas Unedig' ORDER BY lledred
SELECT t1.talaith , count(*) FROM dinas AS t1 JOIN pellter_uniongyrchol AS t2 ON t1.cod_dinas = t2.cod_dinas1 GROUP BY t1.talaith
SELECT count(*) , talaith FROM dinas GROUP BY talaith
SELECT gwlad , count(*) FROM dinas GROUP BY gwlad
SELECT count(*) , gwlad FROM dinas GROUP BY gwlad
SELECT t1.talaith FROM dinas AS t1 JOIN pellter_uniongyrchol AS t2 ON t1.cod_dinas = t2.cod_dinas1 GROUP BY t1.talaith HAVING count(*) >= 2
SELECT t1.talaith FROM dinas AS t1 JOIN pellter_uniongyrchol AS t2 ON t1.cod_dinas = t2.cod_dinas1 GROUP BY t1.talaith HAVING count(*) >= 2
SELECT t1.talaith FROM dinas AS t1 JOIN (SELECT talaith , count(*) FROM dinas GROUP BY talaith ORDER BY count(*) DESC LIMIT 1) AS t2 ON t1.talaith = t2.talaith
SELECT t1.talaith FROM dinas AS t1 JOIN (SELECT talaith , count(*) FROM dinas GROUP BY talaith ORDER BY count(*) DESC LIMIT 1) AS t2 ON t1.talaith = t2.talaith
SELECT gwlad FROM dinas GROUP BY gwlad ORDER BY count(*) ASC LIMIT 1
SELECT gwlad FROM dinas GROUP BY gwlad ORDER BY count(*) ASC LIMIT 1
SELECT T1.enw_cyntaf , T1.cyfenw FROM myfyriwr AS T1 JOIN dinas AS T2 ON T1.cod_dinas = T2.cod_dinas WHERE T2.talaith = "MD"
SELECT T1.enw_dinas FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas WHERE T1.talaith = "MD"
SELECT count(*) FROM myfyriwr AS T1 JOIN dinas AS T2 ON T1.cod_dinas = T2.cod_dinas WHERE T2.gwlad = "Tsieina"
SELECT count(*) FROM myfyriwr AS T1 JOIN dinas AS T2 ON T1.cod_dinas = T2.cod_dinas WHERE T2.gwlad = "Tsieina"
SELECT enw_cyntaf , prin_bwnc FROM myfyriwr AS T1 JOIN dinas AS T2 ON T1.cod_dinas = T2.cod_dinas WHERE enw_dinas = "Baltimore"
SELECT T1.enw_cyntaf , T1.prif_bwnc FROM myfyriwr AS T1 JOIN dinas AS T2 ON T1.cod_dinas = T2.cod_dinas WHERE T2.enw_dinas = "Baltimore"
SELECT count(*) , T1.gwlad FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T1.gwlad
SELECT count(*) , T1.gwlad FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T1.gwlad
SELECT count(*) , T1.enw_dinas FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T1.enw_dinas
SELECT count(*) , cod_dinas FROM myfyriwr GROUP BY cod_dinas
SELECT t1.talaith FROM dinas AS t1 JOIN myfyriwr AS t2 ON t1.cod_dinas = t2.cod_dinas GROUP BY t1.talaith ORDER BY count(*) DESC LIMIT 1
SELECT t1.talaith FROM dinas AS t1 JOIN myfyriwr AS t2 ON t1.cod_dinas = t2.cod_dinas GROUP BY t1.talaith ORDER BY count(*) DESC LIMIT 1
SELECT T1.gwlad FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T1.gwlad ORDER BY count(*) ASC LIMIT 1
SELECT T1.gwlad FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T1.gwlad ORDER BY count(*) ASC LIMIT 1
SELECT T1.enw_dinas FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T1.enw_dinas HAVING count(*) >= 3
SELECT T1.enw_dinas FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T1.enw_dinas HAVING count(*) >= 3
SELECT T1.talaith FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T1.talaith HAVING count(*) > 5
SELECT T1.talaith FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas GROUP BY T1.talaith HAVING count(*) > 5
SELECT id_myfyriwr FROM myfyriwr EXCEPT SELECT id_myfyriwr FROM myfyriwr WHERE cod_dinas = "UDA"
SELECT id_myfyriwr FROM myfyriwr EXCEPT SELECT T1.id_myfyriwr FROM myfyriwr AS T1 JOIN dinas AS T2 ON T1.cod_dinas = T2.cod_dinas WHERE T2.gwlad = 'Unol Daleithiau America'
SELECT T1.id_myfyriwr FROM myfyriwr AS T1 JOIN dinas AS T2 ON T1.cod_dinas = T2.cod_dinas WHERE T2.talaith = "PA" AND T1.rhyw = "F"
SELECT id_myfyriwr FROM myfyriwr AS T1 JOIN dinas AS T2 ON T1.cod_dinas = T2.cod_dinas WHERE T2.talaith = "PA" AND T1.rhyw = "benyw"
SELECT id_myfyriwr FROM myfyriwr WHERE cod_dinas NOT IN (SELECT cod_dinas FROM dinas WHERE gwlad = 'Unol Daleithiau America') AND rhyw = 'gwrywaidd'
SELECT id_myfyriwr FROM myfyriwr WHERE rhyw = "gwrywaidd" EXCEPT SELECT T1.id_myfyriwr FROM myfyriwr AS T1 JOIN dinas AS T2 ON T1.cod_dinas = T2.cod_dinas WHERE T2.gwlad = "Y Deyrnas Unedig"
SELECT T1.pellter FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1 = T2.cod_dinas WHERE T2.enw_dinas = "BAL" INTERSECT SELECT T1.pellter FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas2 = T2.cod_dinas WHERE T2.enw_dinas = "CHI"
SELECT T1.pellter FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1 = T2.cod_dinas WHERE T2.enw_dinas = "BAL" INTERSECT SELECT T1.pellter FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas2 = T2.cod_dinas WHERE T2.enw_dinas = "CHI"
SELECT T1.pellter FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1 = T2.cod_dinas JOIN pellter_uniongyrchol AS T3 ON T1.cod_dinas2 = T3.cod_dinas1 JOIN dinas AS T4 ON T3.cod_dinas2 = T4.cod_dinas WHERE T2.enw_dinas = "Boston" AND T4.enw_dinas = "Newark"
SELECT T1.pellter FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1 = T2.cod_dinas JOIN dinas AS T3 ON T1.cod_dinas2 = T3.cod_dinas WHERE T2.enw_dinas = "Boston" AND T3.enw_dinas = "Newark"
SELECT avg(pellter) , min(pellter) , max(pellter) FROM pellter_uniongyrchol
SELECT avg(pellter) , min(pellter) , max(pellter) FROM pellter_uniongyrchol
SELECT cod_dinas1 , cod_dinas2 FROM pellter_uniongyrchol ORDER BY pellter DESC LIMIT 1
SELECT cod_dinas1 , cod_dinas2 FROM pellter_uniongyrchol ORDER BY pellter DESC LIMIT 1
SELECT cod_dinas1 , cod_dinas2 FROM pellter_uniongyrchol WHERE pellter > (SELECT avg(pellter) FROM pellter_uniongyrchol)
SELECT cod_dinas FROM pellter_uniongyrchol WHERE pellter > (SELECT avg(pellter) FROM pellter_uniongyrchol)
SELECT cod_dinas1 , cod_dinas2 FROM pellter_uniongyrchol WHERE pellter < 1000
SELECT DISTINCT cod_dinas1 FROM pellter_uniongyrchol WHERE pellter < 1000
SELECT sum(T1.pellter) FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1 = T2.cod_dinas WHERE T2.enw_dinas = "BAL" UNION SELECT sum(T1.pellter) FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas2 = T2.cod_dinas WHERE T2.enw_dinas = "BAL"
SELECT sum(T1.pellter) FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1 = T2.cod_dinas WHERE T2.enw_dinas = "BAL" UNION SELECT sum(T1.pellter) FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas2 = T2.cod_dinas WHERE T2.enw_dinas = "BAL"
SELECT avg(pellter) FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1 = T2.cod_dinas WHERE T2.enw_dinas = "Boston" UNION SELECT avg(pellter) FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas2 = T2.cod_dinas WHERE T2.enw_dinas = "Boston"
SELECT avg(pellter) FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1 = T2.cod_dinas WHERE T2.enw_dinas = "Boston"
SELECT T1.enw_dinas FROM dinas AS T1 JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas = T2.cod_dinas1 WHERE T1.enw_dinas = "Chicago" ORDER BY T2.pellter LIMIT 1
SELECT T1.enw_dinas FROM dinas AS T1 JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas = T2.cod_dinas1 WHERE T1.enw_dinas = "Chicago" ORDER BY T2.pellter LIMIT 1
SELECT T1.enw_dinas FROM dinas AS T1 JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas = T2.cod_dinas1 WHERE T2.cod_dinas2 = (SELECT cod_dinas FROM dinas WHERE enw_dinas = "Boston") ORDER BY T2.pellter DESC LIMIT 1
SELECT T1.enw_dinas FROM dinas AS T1 JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas = T2.cod_dinas1 WHERE T2.cod_dinas2 = (SELECT cod_dinas FROM pellter_uniongyrchol WHERE cod_dinas1 = (SELECT cod_dinas FROM dinas WHERE enw_dinas = 'Boston') ) ORDER BY T2.pellter DESC LIMIT 1
SELECT cod_dinas1 , sum(pellter) FROM pellter_uniongyrchol GROUP BY cod_dinas1
SELECT cod_dinas , sum(pellter) FROM pellter_uniongyrchol GROUP BY cod_dinas
SELECT enw_dinas , avg(pellter) FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1 = T2.cod_dinas GROUP BY T1.cod_dinas1
SELECT T1.enw_dinas , avg(T2.pellter) FROM dinas AS T1 JOIN pellter_uniongyrchol AS T2 ON T1.cod_dinas = T2.cod_dinas1 GROUP BY T1.cod_dinas
SELECT T1.pellter FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1 = T2.cod_dinas JOIN myfyriwr AS T3 ON T2.cod_dinas = T3.cod_dinas WHERE T3.enw_cyntaf = "Linda" AND T3.cyfenw = "Smith" INTERSECT SELECT T1.pellter FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1 = T2.cod_dinas JOIN myfyriwr AS T3 ON T2.cod_dinas = T3.cod_dinas WHERE T3.enw_cyntaf = "Tracy" AND T3.cyfenw = "Kim"
SELECT T1.pellter FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1 = T2.cod_dinas JOIN pellter_uniongyrchol AS T3 ON T1.cod_dinas2 = T3.cod_dinas1 JOIN dinas AS T4 ON T3.cod_dinas2 = T4.cod_dinas WHERE T2.enw_dinas = "Linda Smith" AND T4.enw_dinas = "Tracy Kim"
SELECT T1.enw_cyntaf , T1.cyfenw FROM myfyriwr AS T1 JOIN dinas AS T2 ON T1.cod_dinas = T2.cod_dinas JOIN pellter_uniongyrchol AS T3 ON T2.cod_dinas = T3.cod_dinas1 WHERE T2.enw_dinas = "Linda Smith" ORDER BY T3.pellter DESC LIMIT 1
SELECT T1.enw_cyntaf FROM myfyriwr AS T1 JOIN dinas AS T2 ON T1.cod_dinas = T2.cod_dinas WHERE T2.enw_dinas = "Linda Smith" ORDER BY pellter_uniongyrchol LIMIT 1
SELECT T1.talaith FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas WHERE T2.enw_cyntaf = "Linda"
SELECT T1.talaith FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas = T2.cod_dinas WHERE T2.enw_cyntaf = "Linda"
SELECT * FROM morwyr WHERE oedran > 30
SELECT * FROM morwyr WHERE oedran > 30
SELECT enw , oedran FROM morwyr WHERE oedran < 30
SELECT enw , oedran FROM morwyr WHERE oedran < 30
SELECT T1.enw FROM cychod AS T1 JOIN archebion AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.id_morwr = 1
SELECT DISTINCT id_cwch FROM archebion WHERE id_morwr = 1
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T2.id_cwch = 102
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T2.id_cwch = 102
SELECT id_cwch FROM archebion
SELECT DISTINCT id_cwch FROM archebion
SELECT enw FROM morwyr WHERE enw LIKE '%e%'
SELECT enw FROM morwyr WHERE enw LIKE '%e%'
SELECT DISTINCT id_morwr FROM morwyr WHERE oedran > (SELECT max(oedran) FROM morwyr)
SELECT id_morwr FROM morwyr WHERE oedran > (SELECT min(oedran) FROM morwyr)
SELECT DISTINCT enw FROM morwyr WHERE oedran > (SELECT max(oedran) FROM morwyr WHERE sgor > 7)
SELECT DISTINCT enw FROM morwyr WHERE oedran > (SELECT max(oedran) FROM morwyr WHERE sgôr > 7)
SELECT T1.enw , T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr GROUP BY T1.id_morwr HAVING count(*) >= 1
SELECT T1.enw , T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr GROUP BY T1.id_morwr HAVING count(*) >= 1
SELECT T1.id_morwr , T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr GROUP BY T1.id_morwr HAVING count(*) > 1
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr GROUP BY T1.id_morwr HAVING count(*) >= 2
SELECT T1.id_morwr FROM archebion AS T1 JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.lliw = 'coch' OR T2.lliw = 'glas'
SELECT T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.lliw = 'coch' OR T3.lliw = 'glas'
SELECT T1.id_morwr , T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.lliw = 'coch' OR T3.lliw = 'glas'
SELECT T1.enw , T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.lliw = 'coch' OR T3.lliw = 'glas'
SELECT T1.id_morwr FROM archebion AS T1 JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.lliw = 'coch' INTERSECT SELECT T1.id_morwr FROM archebion AS T1 JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.lliw = 'glas'
SELECT id_morwr FROM archebion AS T1 JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.lliw = 'coch' INTERSECT SELECT id_morwr FROM archebion AS T1 JOIN cychod AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.lliw = 'glas'
SELECT T1.id_morwr , T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.lliw = 'coch' INTERSECT SELECT T1.id_morwr , T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.lliw = 'glas'
SELECT T1.id_morwr , T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.lliw = 'coch' INTERSECT SELECT T1.id_morwr , T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.lliw = 'glas'
SELECT id_morwr FROM morwyr EXCEPT SELECT id_morwr FROM archebion
SELECT id_morwr FROM morwyr EXCEPT SELECT id_morwr FROM archebion
SELECT enw , id_morwr FROM morwyr EXCEPT SELECT T1.enw , T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr
SELECT enw , id_morwr FROM morwyr WHERE id_morwr NOT IN (SELECT id_morwr FROM archebion)
SELECT id_morwr FROM morwyr EXCEPT SELECT id_morwr FROM archebion
SELECT id_morwr FROM morwyr EXCEPT SELECT id_morwr FROM archebion
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T2.id_cwch = 103
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T2.id_cwch = 103
SELECT enw FROM morwyr WHERE sgor > (SELECT max(sgor) FROM morwyr WHERE enw = "Lluis")
SELECT enw FROM morwyr WHERE sgor > (SELECT max(sgor) FROM morwyr WHERE enw = "Lluis")
SELECT enw FROM morwyr WHERE sgôr > (SELECT max(sgôr) FROM morwyr WHERE enw = "Lluis")
SELECT enw FROM morwyr WHERE sgôr > (SELECT max(sgôr) FROM morwyr WHERE enw = "Llŷs")
SELECT T1.id_morwr , T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T1.sgor > 2
SELECT T1.id_morwr , T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr WHERE T1.sgor >= 3
SELECT enw , oedran FROM morwyr ORDER BY oedran DESC LIMIT 1
SELECT enw , oedran FROM morwyr ORDER BY oedran DESC LIMIT 1
SELECT count(*) FROM morwyr
SELECT count(*) FROM morwyr
SELECT avg(oedran) FROM morwyr WHERE sgor = 7
SELECT avg(oedran) FROM morwyr WHERE sgor = 7
SELECT count(*) FROM morwyr WHERE enw LIKE 'D%'
SELECT count(*) FROM morwyr WHERE enw LIKE 'D%'
SELECT avg(sgor) , max(oedran) FROM morwyr
SELECT avg(sgor) , max(oedran) FROM morwyr
SELECT count(*) , id_cwch FROM archebion GROUP BY id_cwch
SELECT count(*) FROM cychod
SELECT count(*) FROM archebion WHERE id_cwch > 50
SELECT count(*) FROM archebion WHERE id_cwch IN (SELECT id_cwch FROM cychod WHERE llawr > 50)
SELECT count(*) , T1.enw FROM cychod AS T1 JOIN archebion AS T2 ON T1.id_cwch = T2.id_cwch GROUP BY T1.id_cwch HAVING count(*) > 1
SELECT count(*) FROM archebion GROUP BY id_cwch HAVING count(*) > 1
SELECT count(*) , id_cwch FROM archebion GROUP BY id_cwch HAVING count(*) > 1
SELECT count(*) , T1.enw FROM cychod AS T1 JOIN archebion AS T2 ON T1.id_cwch = T2.id_cwch WHERE T2.id_morwr > 1 GROUP BY T1.enw
SELECT avg(T1.sgor) , avg(T1.oedran) , T1.sgor FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.lliw = 'coch' GROUP BY T1.sgor
SELECT T1.sgor , T1.oedran FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.lliw = 'coch' GROUP BY T1.sgor
SELECT enw , sgôr , oedran FROM morwyr ORDER BY sgôr , oedran
SELECT enw , sgôr , oedran FROM morwyr ORDER BY sgôr , oedran
SELECT count(*) FROM cychod
SELECT count(*) FROM cychod
SELECT count(*) FROM cychod WHERE lliw = 'coch'
SELECT count(*) FROM cychod WHERE lliw = 'coch'
SELECT T1.enw FROM cychod AS T1 JOIN archebion AS T2 ON T1.id_cwch = T2.id_cwch JOIN morwyr AS T3 ON T2.id_morwr = T3.id_morwr WHERE T3.oedran >= 20 AND T3.oedran <= 30
SELECT T1.enw FROM cychod AS T1 JOIN archebion AS T2 ON T1.id_cwch = T2.id_cwch JOIN morwyr AS T3 ON T2.id_morwr = T3.id_morwr WHERE T3.oedran >= 20 AND T3.oedran <= 30
SELECT enw FROM morwyr WHERE sgôr > (SELECT max(T1.sgôr) FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.lliw = 'coch')
SELECT enw FROM morwyr WHERE sgôr > (SELECT max(T1.sgôr) FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.lliw = 'coch')
SELECT max(sgor) FROM morwyr
SELECT sgor FROM morwyr ORDER BY sgor DESC LIMIT 1
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.enw = "Melon"
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr = T2.id_morwr JOIN cychod AS T3 ON T2.id_cwch = T3.id_cwch WHERE T3.enw = "Melon"
SELECT enw , oedran FROM morwyr ORDER BY sgor DESC
SELECT enw , oedran FROM morwyr ORDER BY sgor DESC
SELECT model FROM clustffon ORDER BY pris DESC LIMIT 1
SELECT model FROM clustffon ORDER BY pris DESC LIMIT 1
SELECT DISTINCT model FROM clustffon ORDER BY model
SELECT DISTINCT model FROM clustffon ORDER BY model
SELECT dosbarth FROM clustffon GROUP BY dosbarth ORDER BY count(*) DESC LIMIT 1
SELECT dosbarth FROM clustffon GROUP BY dosbarth ORDER BY count(*) DESC LIMIT 1
SELECT dosbarth FROM clustffon WHERE padiau_clust > 2
SELECT dosbarth FROM clustffon GROUP BY dosbarth HAVING count(*) <= 2
SELECT count(*) , dosbarth FROM clustffon WHERE pris > 200 GROUP BY dosbarth
SELECT count(*) , dosbarth FROM clustffon WHERE pris > 200 GROUP BY dosbarth
SELECT count(DISTINCT padiau_clust) FROM clustffon
SELECT count(DISTINCT padiau_clust) FROM clustffon
SELECT padiau_clust FROM clustffon GROUP BY padiau_clust ORDER BY count(*) DESC LIMIT 2
SELECT padiau_clust FROM clustffon GROUP BY padiau_clust ORDER BY count(*) DESC LIMIT 2
SELECT model , dosbarth , gwneuthuriad FROM clustffon ORDER BY pris LIMIT 1
SELECT model , dosbarth , gwneuthuriad FROM clustffon ORDER BY pris LIMIT 1
SELECT gwneuthuriad , avg(pris) FROM clustffon GROUP BY gwneuthuriad
SELECT gwneuthuriad , avg(pris) FROM clustffon GROUP BY gwneuthuriad
SELECT dosbarth FROM clustffon WHERE padiau_clust = "Powlenni" INTERSECT SELECT dosbarth FROM clustffon WHERE padiau_clust = "Padiau Cysur"
SELECT DISTINCT dosbarth FROM clustffon WHERE padiau_clust = "Powlenni" INTERSECT SELECT DISTINCT dosbarth FROM clustffon WHERE padiau_clust = "Padiau Cysur"
SELECT DISTINCT padiau_clust FROM clustffon WHERE gwneuthuriad != 'Plastig'
SELECT DISTINCT padiau_clust FROM clustffon WHERE gwneuthuriad != 'Plastig'
SELECT model FROM clustffon WHERE pris < (SELECT avg(pris) FROM clustffon)
SELECT model FROM clustffon WHERE pris < (SELECT avg(pris) FROM clustffon)
SELECT enw FROM siop ORDER BY dyddiad_agor
SELECT enw FROM siop ORDER BY dyddiad_agor
SELECT enw , parcio FROM siop WHERE cymdogaeth = "Tarzana"
SELECT enw , parcio FROM siop WHERE cymdogaeth = "Tarzana"
SELECT count(DISTINCT cymdogaeth) FROM siop
SELECT count(DISTINCT cymdogaeth) FROM siop
SELECT cymdogaeth , count(*) FROM siop GROUP BY cymdogaeth
SELECT cymdogaeth , count(*) FROM siop GROUP BY cymdogaeth
SELECT T1.enw , sum(T2.nifer) FROM siop AS T1 JOIN stoc AS T2 ON T1.id_siop = T2.id_siop GROUP BY T1.id_siop ORDER BY sum(T2.nifer) DESC LIMIT 1
SELECT T1.enw , sum(T2.nifer) FROM siop AS T1 JOIN stoc AS T2 ON T1.id_siop = T2.id_siop GROUP BY T1.id_siop
SELECT enw FROM siop WHERE id_siop NOT IN (SELECT id_siop FROM stoc GROUP BY id_siop HAVING count(*) > 1)
SELECT enw FROM siop WHERE id_siop NOT IN (SELECT id_siop FROM stoc)
SELECT model FROM clustffon WHERE id_clustffon NOT IN (SELECT id_clustffon FROM stoc)
SELECT model FROM clustffon WHERE id_clustffon NOT IN (SELECT id_clustffon FROM stoc)
SELECT t1.model FROM clustffon AS t1 JOIN stoc AS t2 ON t1.id_clustffon = t2.id_clustffon GROUP BY t1.model ORDER BY sum(t2.nifer) DESC LIMIT 1
SELECT t1.model FROM clustffon AS t1 JOIN stoc AS t2 ON t1.id_clustffon = t2.id_clustffon GROUP BY t1.model ORDER BY sum(t2.nifer) DESC LIMIT 1
SELECT count(*) FROM siop AS T1 JOIN stoc AS T2 ON T1.id_siop = T2.id_siop JOIN clustffon AS T3 ON T2.id_clustffon = T3.id_clustffon WHERE T1.enw = "Woodman"
SELECT sum(T1.nifer) FROM stoc AS T1 JOIN siop AS T2 ON T1.id_siop = T2.id_siop WHERE T2.enw = "Woodman"
SELECT cymdogaeth FROM siop EXCEPT SELECT T1.cymdogaeth FROM siop AS T1 JOIN stoc AS T2 ON T1.id_siop = T2.id_siop
SELECT cymdogaeth FROM siop EXCEPT SELECT T1.cymdogaeth FROM siop AS T1 JOIN stoc AS T2 ON T1.id_siop = T2.id_siop
SELECT count(*) FROM cynhadledd
SELECT count(*) FROM cynhadledd
SELECT DISTINCT enw_cynhadledd FROM cynhadledd
SELECT DISTINCT enw_cynhadledd FROM cynhadledd
SELECT enw_cynhadledd , blwyddyn , lleoliad FROM cynhadledd
SELECT enw_cynhadledd , blwyddyn , lleoliad FROM cynhadledd
SELECT enw_cynhadledd , count(*) FROM cynhadledd GROUP BY enw_cynhadledd
SELECT enw_cynhadledd , count(*) FROM cynhadledd GROUP BY enw_cynhadledd
SELECT blwyddyn , count(*) FROM cynhadledd GROUP BY blwyddyn
SELECT count(*) , blwyddyn FROM cynhadledd GROUP BY blwyddyn
SELECT blwyddyn FROM cynhadledd GROUP BY blwyddyn ORDER BY count(*) ASC LIMIT 1
SELECT blwyddyn FROM cynhadledd GROUP BY blwyddyn ORDER BY count(*) ASC LIMIT 1
SELECT lleoliad FROM cynhadledd GROUP BY lleoliad HAVING count(*) >= 2
SELECT lleoliad FROM cynhadledd GROUP BY lleoliad HAVING count(*) >= 2
SELECT enw_sefydliad , lleoliad , sefydlwyd FROM sefydliad
SELECT enw_sefydliad , lleoliad , sefydlwyd FROM sefydliad
SELECT count(*) FROM sefydliad WHERE sefydlwyd BETWEEN 1850 AND 1900
SELECT count(*) FROM sefydliad WHERE sefydlwyed BETWEEN 1850 AND 1900
SELECT enw_sefydliad , lleoliad FROM sefydliad ORDER BY sefydlwyd DESC LIMIT 1
SELECT enw_sefydliad , lleoliad FROM sefydliad ORDER BY sefydlwyd DESC LIMIT 1
SELECT T1.enw_sefydliad , count(*) FROM sefydliad AS T1 JOIN staff AS T2 ON T1.id_sefydliad = T2.id_sefydliad WHERE T1.sefydlwyd > 1800 GROUP BY T1.id_sefydliad
SELECT count(*) , T1.enw_sefydliad FROM sefydliad AS T1 JOIN staff AS T2 ON T1.id_sefydliad = T2.id_sefydliad WHERE T1.sefydlwyd > 1800 GROUP BY T1.id_sefydliad
SELECT enw_sefydliad FROM sefydliad WHERE id_sefydliad NOT IN (SELECT id_sefydliad FROM staff)
SELECT enw_sefydliad FROM sefydliad WHERE id_sefydliad NOT IN (SELECT id_sefydliad FROM staff)
SELECT enw FROM staff WHERE oedran > (SELECT avg(oedran) FROM staff)
SELECT enw FROM staff WHERE oedran > (SELECT avg(oedran) FROM staff)
SELECT max(oedran) , min(oedran) FROM staff WHERE cenedligrwydd = "Unol Daleithiau"
SELECT max(oedran) , min(oedran) FROM staff
SELECT DISTINCT T3.enw_cynhadledd FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff JOIN cynhadledd AS T3 ON T2.id_cynhadledd = T3.id_cynhadledd WHERE T1.cenedligrwydd = "Canada"
SELECT DISTINCT T1.enw_cynhadledd FROM cynhadledd AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd = T2.id_cynhadledd JOIN staff AS T3 ON T2.id_staff = T3.id_staff WHERE T3.cenedligrwydd = "Canada"
SELECT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.rol = 'Siaradwr' INTERSECT SELECT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.rol = 'Noddwr'
SELECT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.rol = 'Siaradwr' INTERSECT SELECT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff WHERE T2.rol = 'Noddwr'
SELECT enw FROM cyfranogiad_cynhadledd WHERE rol = 'ACL' INTERSECT SELECT enw FROM cyfranogiad_cynhadledd WHERE rol = 'Naccl'
SELECT T2.enw FROM cyfranogiad_cynhadledd AS T1 JOIN staff AS T2 ON T1.id_staff = T2.id_staff JOIN cynhadledd AS T3 ON T1.id_cynhadledd = T3.id_cynhadledd WHERE T3.enw_cynhadledd = "ACL" INTERSECT SELECT T2.enw FROM cyfranogiad_cynhadledd AS T1 JOIN staff AS T2 ON T1.id_staff = T2.id_staff JOIN cynhadledd AS T3 ON T1.id_cynhadledd = T3.id_cynhadledd WHERE T3.enw_cynhadledd = "NACCL"
SELECT DISTINCT T3.enw FROM cynhadledd AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd = T2.id_cynhadledd JOIN staff AS T3 ON T2.id_staff = T3.id_staff WHERE T1.blwyddyn = 2003 OR T1.blwyddyn = 2004
SELECT DISTINCT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff = T2.id_staff JOIN cynhadledd AS T3 ON T2.id_cynhadledd = T3.id_cynhadledd WHERE T3.blwyddyn = 2003 OR T3.blwyddyn = 2004
SELECT T1.enw_cynhadledd , T1.blwyddyn , count(*) FROM cynhadledd AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd = T2.id_cynhadledd GROUP BY T1.id_cynhadledd
SELECT T1.enw_cynhadledd , T1.blwyddyn , count(*) FROM cynhadledd AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd = T2.id_cynhadledd GROUP BY T1.id_cynhadledd
SELECT T1.enw_cynhadledd FROM cynhadledd AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd = T2.id_cynhadledd GROUP BY T1.id_cynhadledd ORDER BY count(*) DESC LIMIT 2
SELECT T1.enw_cynhadledd FROM cynhadledd AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd = T2.id_cynhadledd GROUP BY T1.id_cynhadledd ORDER BY count(*) DESC LIMIT 2
SELECT enw , cenedligrwydd FROM staff WHERE id_staff NOT IN (SELECT id_staff FROM cyfranogiad_cynhadledd)
SELECT enw , cenedligrwydd FROM staff WHERE id_staff NOT IN (SELECT id_staff FROM cyfranogiad_cynhadledd)
SELECT enw_sefydliad , lleoliad FROM sefydliad WHERE id_sefydliad NOT IN (SELECT id_staff FROM cyfranogiad_cynhadledd AS T1 JOIN cynhadledd AS T2 ON T1.id_cynhadledd = T2.id_cynhadledd WHERE T2.blwyddyn = 2004)
SELECT enw_sefydliad , lleoliad FROM sefydliad WHERE enw_sefydliad LIKE "%prifysgol%" EXCEPT SELECT T1.enw_sefydliad , T1.lleoliad FROM sefydliad AS T1 JOIN staff AS T2 ON T1.id_sefydliad = T2.id_sefydliad JOIN cyfranogiad_cynhadledd AS T3 ON T2.id_staff = T3.id_staff JOIN cynhadledd AS T4 ON T3.id_cynhadledd = T4.id_cynhadledd WHERE T4.blwyddyn = 2004
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC LIMIT 1
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC LIMIT 1
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran < (SELECT avg(oedran) FROM sgiliau_peilot) ORDER BY oedran
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran < (SELECT avg(oedran) FROM sgiliau_peilot) ORDER BY oedran ASC
SELECT * FROM sgiliau_peilot WHERE oedran < 30
SELECT * FROM sgiliau_peilot WHERE oedran < 30
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = "Piper Cub" AND oedran < 35
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = "Piper Cub" AND oedran < 35
SELECT lleoliad FROM awyrendy WHERE enw_awyren = "F-14 Fighter"
SELECT lleoliad FROM awyrendy WHERE enw_awyren = "F-14 Fighter"
SELECT count(DISTINCT lleoliad) FROM awyrendy
SELECT count(DISTINCT lleoliad) FROM awyrendy
SELECT enw_awyren FROM sgiliau_peilot WHERE enw_peilot = "Jones" AND oedran = 32
SELECT enw_awyren FROM sgiliau_peilot WHERE enw_peilot = "Jones" AND oedran = 32
SELECT count(*) FROM sgiliau_peilot WHERE oedran > 40
SELECT count(*) FROM sgiliau_peilot WHERE oedran > 40
SELECT count(*) FROM sgiliau_peilot WHERE enw_awyren = "B-52 Bomber" AND oedran < 35
SELECT count(*) FROM sgiliau_peilot WHERE enw_awyren = "B-52 Bombers" AND oedran < 35
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = "Piper Cub" ORDER BY oedran LIMIT 1
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = "Piper Cub" ORDER BY oedran LIMIT 1
SELECT enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren ORDER BY count(*) DESC LIMIT 1
SELECT enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren ORDER BY count(*) DESC LIMIT 1
SELECT enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren ORDER BY count(*) DESC LIMIT 1
SELECT enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren ORDER BY count(*) DESC LIMIT 1
SELECT count(*) FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = "Chicago"
SELECT count(*) FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = "Chicago"
SELECT enw_awyren FROM sgiliau_peilot WHERE enw_peilot = "Smith" AND oedran = 41
SELECT enw_awyren FROM sgiliau_peilot WHERE enw_peilot = "Smith" AND oedran = 41
SELECT count(DISTINCT enw_awyren) FROM sgiliau_peilot
SELECT count(DISTINCT enw_awyren) FROM sgiliau_peilot
SELECT count(*) FROM sgiliau_peilot WHERE enw_peilot = "Smith"
SELECT count(*) FROM sgiliau_peilot WHERE enw_peilot = "Smith"
SELECT count(DISTINCT enw_awyren) FROM sgiliau_peilot WHERE oedran > 40
SELECT count(DISTINCT enw_awyren) FROM sgiliau_peilot WHERE oedran > 40
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran BETWEEN 30 AND 40 ORDER BY oedran ASC
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran BETWEEN 30 AND 40 ORDER BY oedran ASC
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC
SELECT lleoliad FROM awyrendy ORDER BY enw_awyren
SELECT T1.lleoliad FROM awyrendy AS T1 JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren ORDER BY T2.enw_awyren
SELECT DISTINCT enw_awyren FROM sgiliau_peilot ORDER BY enw_awyren
SELECT DISTINCT enw_awyren FROM sgiliau_peilot ORDER BY enw_awyren
SELECT count(*) FROM sgiliau_peilot WHERE oedran > 40 OR oedran < 30
SELECT count(*) FROM sgiliau_peilot WHERE oedran > 40 OR oedran < 30
SELECT enw_peilot , oedran FROM sgiliau_peilot WHERE enw_awyren = "Piper Cub" AND oedran > 35 UNION SELECT enw_peilot , oedran FROM sgiliau_peilot WHERE enw_awyren = "F-14 Fighter" AND oedran < 30
SELECT enw_peilot , oedran FROM sgiliau_peilot WHERE enw_awyren = "Piper Cub" AND oedran > 35 UNION SELECT enw_peilot , oedran FROM sgiliau_peilot WHERE enw_awyren = "F-14 Fighter" AND oedran < 30
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = "Piper Cub" EXCEPT SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = "B-52 Bomber"
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = "Piper Cub" EXCEPT SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = "B-52 Bomber"
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = "Piper Cub" INTERSECT SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = "B-52 Bomber"
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = "Piper Cub" INTERSECT SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = "B-52 Bomber"
SELECT avg(oedran) , min(oedran) FROM sgiliau_peilot
SELECT avg(oedran) , min(oedran) FROM sgiliau_peilot
SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = "Austin" INTERSECT SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = "Boston"
SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = "Austin" INTERSECT SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = "Boston"
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = "Piper Cub" OR enw_awyren = "F-14 Fighter"
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren = "Piper Cub" OR enw_awyren = "F-14 Fighter"
SELECT enw_awyren , avg(oedran) FROM sgiliau_peilot GROUP BY enw_awyren
SELECT enw_awyren , avg(oedran) FROM sgiliau_peilot GROUP BY enw_awyren
SELECT enw_awyren , count(*) FROM sgiliau_peilot GROUP BY enw_awyren
SELECT enw_awyren , count(*) FROM sgiliau_peilot GROUP BY enw_awyren
SELECT enw_peilot , enw_awyren FROM sgiliau_peilot ORDER BY oedran DESC , enw_awyren
SELECT enw_awyren , max(oedran) FROM sgiliau_peilot GROUP BY enw_awyren ORDER BY enw_awyren
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran LIMIT 1 GROUP BY enw_awyren
SELECT enw_awyren , enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC
SELECT max(oedran) , enw_peilot FROM sgiliau_peilot GROUP BY enw_peilot
SELECT enw_peilot , max(oedran) FROM sgiliau_peilot GROUP BY enw_peilot
SELECT count(*) , avg(oedran) FROM sgiliau_peilot GROUP BY enw_awyren
SELECT count(*) , T1.lleoliad , avg(T2.oedran) FROM awyrendy AS T1 JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren GROUP BY T1.lleoliad
SELECT count(*) , enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren HAVING avg(oedran) < 35
SELECT enw_awyren , count(*) FROM sgiliau_peilot WHERE oedran < 35 GROUP BY enw_awyren
SELECT T1.lleoliad FROM awyrendy AS T1 JOIN sgiliau_peilot AS T2 ON T1.enw_awyren = T2.enw_awyren ORDER BY T2.oedran LIMIT 1
SELECT T2.lleoliad FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren ORDER BY T1.oedran LIMIT 1
SELECT T1.enw_peilot , T1.oedran FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = "Austin"
SELECT T1.enw_peilot , T1.oedran FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren = T2.enw_awyren WHERE T2.lleoliad = "Austin"
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran > (SELECT max(oedran) FROM sgiliau_peilot WHERE enw_awyren = "Piper Cub") ORDER BY enw_peilot
SELECT count(*) FROM sgiliau_peilot WHERE oedran < (SELECT max(oedran) FROM sgiliau_peilot WHERE enw_awyren = "F-14 Fighter")
SELECT count(*) FROM sgiliau_peilot WHERE oedran > (SELECT max(oedran) FROM sgiliau_peilot WHERE enw_awyren = "F-14 Fighter")
SELECT DISTINCT enw_awyren FROM sgiliau_peilot WHERE enw_awyren LIKE "%Bomber%"
SELECT DISTINCT enw_awyren FROM sgiliau_peilot WHERE enw_awyren LIKE "%Bomber%"
SELECT count(*) FROM sgiliau_peilot WHERE oedran > (SELECT max(oedran) FROM sgiliau_peilot WHERE enw_awyren = "Piper Cub")
SELECT count(*) FROM sgiliau_peilot WHERE oedran > (SELECT min(oedran) FROM sgiliau_peilot WHERE enw_awyren = "Piper Cub")
SELECT enw FROM dosbarth ORDER BY arwynebedd_km DESC LIMIT 1
SELECT arwynebedd_km , gwefan_llywodraeth FROM dosbarth ORDER BY poblogaeth LIMIT 1
SELECT enw , poblogaeth FROM dosbarth WHERE arwynebedd_km > (SELECT avg(arwynebedd_km) FROM dosbarth)
SELECT max(arwynebedd_km) , avg(arwynebedd_km) FROM dosbarth
SELECT sum(poblogaeth) FROM dosbarth ORDER BY arwynebedd_km DESC LIMIT 3
SELECT id_dosbarth , enw , gwefan_llywodraeth FROM dosbarth ORDER BY poblogaeth
SELECT enw FROM dosbarth WHERE gwefan_llywodraeth LIKE "gov%"
SELECT id_dosbarth , enw FROM dosbarth WHERE poblogaeth > 4000 OR arwynebedd_km > 3000
SELECT enw , teitl_araith FROM llefarydd
SELECT avg(pwyntiau) , avg(oedran) FROM llefarydd WHERE safle = 1
SELECT enw , pwyntiau FROM llefarydd WHERE oedran < 40
SELECT enw FROM llefarydd ORDER BY oedran DESC LIMIT 1
SELECT enw FROM llefarydd WHERE pwyntiau < (SELECT avg(pwyntiau) FROM llefarydd)
SELECT T1.enw FROM dosbarth AS T1 JOIN dosbarth_llefarydd AS T2 ON T1.id_dosbarth = T2.id_dosbarth GROUP BY T1.id_dosbarth ORDER BY count(*) DESC LIMIT 1
SELECT T2.enw FROM dosbarth_llefarydd AS T1 JOIN llefarydd AS T2 ON T1.id_llefarydd = T2.id_llefarydd WHERE T1.blwyddyn_dechrau < 2004
SELECT count(*) , T1.enw FROM dosbarth AS T1 JOIN dosbarth_llefarydd AS T2 ON T1.id_dosbarth = T2.id_dosbarth GROUP BY T1.id_dosbarth
SELECT DISTINCT T2.enw FROM dosbarth_llefarydd AS T1 JOIN dosbarth AS T2 ON T1.id_dosbarth = T2.id_dosbarth JOIN llefarydd AS T3 ON T1.id_llefarydd = T3.id_llefarydd WHERE T3.safle = 1 INTERSECT SELECT DISTINCT T2.enw FROM dosbarth_llefarydd AS T1 JOIN dosbarth AS T2 ON T1.id_dosbarth = T2.id_dosbarth JOIN llefarydd AS T3 ON T1.id_llefarydd = T3.id_llefarydd WHERE T3.safle = 2
SELECT T1.enw FROM dosbarth AS T1 JOIN dosbarth_llefarydd AS T2 ON T1.id_dosbarth = T2.id_dosbarth GROUP BY T1.id_dosbarth HAVING count(*) > 1
SELECT count(*) FROM dosbarth WHERE id_dosbarth NOT IN (SELECT id_dosbarth FROM dosbarth_llefarydd)
SELECT enw FROM llefarydd WHERE id_llefarydd NOT IN (SELECT id_llefarydd FROM dosbarth_llefarydd)
SELECT sum(T1.poblogaeth) , avg(T1.poblogaeth) FROM dosbarth AS T1 JOIN dosbarth_llefarydd AS T2 ON T1.id_dosbarth = T2.id_dosbarth
SELECT teitl FROM cerfluniau WHERE blwyddyn = (SELECT max(blwyddyn) FROM cerfluniau)
SELECT teitl FROM cerfluniau ORDER BY blwyddyn DESC LIMIT 1
SELECT teitl , lleoliad FROM paentiadau ORDER BY blwyddyn ASC LIMIT 1
SELECT teitl , lleoliad FROM paentiadau ORDER BY blwyddyn ASC LIMIT 1
SELECT teitl FROM cerfluniau WHERE lleoliad = 'Oriel 226'
SELECT teitl FROM cerfluniau WHERE lleoliad = 'Oriel 226'
SELECT teitl , lleoliad FROM paentiadau
SELECT teitl , lleoliad FROM paentiadau
SELECT teitl , lleoliad FROM cerfluniau
SELECT teitl , lleoliad FROM cerfluniau
SELECT cyfrwng FROM paentiadau WHERE id_paentiad = 80
SELECT cyfrwng , cyfrwng_ar FROM paentiadau WHERE id_paentiad = 80
SELECT cyfenw , enw_cyntaf FROM artistiaid WHERE blwyddyn_geni > 1850
SELECT enw_cyntaf FROM artistiaid WHERE blwyddyn_geni > 1850
SELECT teitl , blwyddyn FROM cerfluniau WHERE lleoliad != 'Oriel 226'
SELECT teitl , blwyddyn FROM cerfluniau WHERE lleoliad != 'Oriel 226'
SELECT DISTINCT T1.cyfenw , T1.enw_cyntaf FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.blwyddyn < 1900
SELECT DISTINCT T1.cyfenw , T1.enw_cyntaf FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.blwyddyn < 1900
SELECT DISTINCT T1.blwyddyn_geni FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.blwyddyn > 1920
SELECT DISTINCT T1.blwyddyn_geni FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.blwyddyn > 1920
SELECT enw_cyntaf , cyfenw FROM artistiaid WHERE blwyddyn_geni = (SELECT min(blwyddyn_geni) FROM artistiaid)
SELECT enw_cyntaf FROM artistiaid WHERE blwyddyn_geni - blwyddyn_marwolaeth = (SELECT max(blwyddyn_geni - blwyddyn_marwolaeth) FROM artistiaid)
SELECT max(blwyddyn_marwolaeth) - max(blwyddyn_geni) FROM artistiaid
SELECT min(blwyddyn_marwolaeth - blwyddyn_geni) FROM artistiaid
SELECT enw_cyntaf , blwyddyn_geni FROM artistiaid ORDER BY blwyddyn_marwolaeth - blwyddyn_geni DESC LIMIT 1
SELECT enw_cyntaf , blwyddyn_geni FROM artistiaid ORDER BY (blwyddyn_marwolaeth - blwyddyn_geni) DESC LIMIT 1
SELECT count(*) FROM paentiadau WHERE lleoliad = 'Oriel 240'
SELECT count(*) FROM paentiadau WHERE lleoliad = 'Oriel 240'
SELECT count(*) FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr ORDER BY T1.blwyddyn_marwolaeth - T1.blwyddyn_geni DESC LIMIT 1
SELECT count(*) FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr ORDER BY T1.blwyddyn_marwolaeth - T1.blwyddyn_geni DESC LIMIT 1
SELECT T2.teitl , T2.blwyddyn FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T1.enw_cyntaf = "Mary"
SELECT T1.teitl , T1.blwyddyn FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist WHERE T2.enw_cyntaf = "Mary"
SELECT T1.lled_mm FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist WHERE T2.blwyddyn_geni < 1850
SELECT avg(T1.lled_mm) FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist WHERE T2.blwyddyn_geni < 1850
SELECT T1.lleoliad , T1.cyfrwng FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist WHERE T2.enw_cyntaf = "Pablo"
SELECT T1.leloliad , T1.cyfrwng FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist WHERE T2.enw_cyntaf = "Pablo"
SELECT T1.enw_cyntaf , T1.cyfenw FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr JOIN cerfluniau AS T3 ON T1.id_artist = T3.id_cerflunydd WHERE T2.teitl = T3.teitl
SELECT DISTINCT T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr JOIN cerfluniau AS T3 ON T1.id_artist = T3.id_cerflunydd
SELECT T1.cyfenw , T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'olew' INTERSECT SELECT T1.cyfenw , T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'lithograffig'
SELECT T1.enw_cyntaf , T1.cyfenw FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'olew' INTERSECT SELECT T1.enw_cyntaf , T1.cyfenw FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'lithograffig'
SELECT T1.blwyddyn_geni FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.blwyddyn = 1884 AND T2.cyfrwng = 'cynfas'
SELECT T1.blwyddyn_geni FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.blwyddyn = 1884
SELECT DISTINCT T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'olew' AND T2.lleoliad = 'Oriel 241'
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = "olew" AND T2.lleoliad = "Oriel 241"
SELECT count(*) , cyfrwng FROM paentiadau GROUP BY cyfrwng UNION SELECT count(*) , cyfrwng FROM cerfluniau GROUP BY cyfrwng
SELECT cyfrwng , count(*) FROM paentiadau GROUP BY cyfrwng UNION SELECT cyfrwng , count(*) FROM cerfluniau GROUP BY cyfrwng
SELECT cyfrwng , avg(uchder_mm) FROM paentiadau GROUP BY cyfrwng
SELECT cyfrwng , avg(uchder_mm) FROM paentiadau GROUP BY cyfrwng
SELECT count(*) , lleoliad FROM paentiadau WHERE blwyddyn < 1900 GROUP BY lleoliad
SELECT count(*) , lleoliad FROM paentiadau WHERE blwyddyn < 1900 GROUP BY lleoliad
SELECT teitl FROM paentiadau WHERE blwyddyn > 1910 AND cyfrwng = 'olew'
SELECT teitl FROM paentiadau WHERE cyfrwng = 'olew' AND blwyddyn > 1910
SELECT DISTINCT id_peintiwr FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = 'Oriel 240'
SELECT DISTINCT id_peintiwr FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = 'Oriel 240'
SELECT DISTINCT teitl FROM paentiadau WHERE uchder_mm > (SELECT min(uchder_mm) FROM paentiadau WHERE lleoliad = 'cynfas')
SELECT DISTINCT teitl FROM paentiadau WHERE uchder_mm > (SELECT min(uchder_mm) FROM paentiadau WHERE cyfrwng = 'cynfas')
SELECT id_paentiad FROM paentiadau WHERE blwyddyn > (SELECT max(blwyddyn) FROM paentiadau WHERE lleoliad = 'Oriel 240')
SELECT id_paentiad FROM paentiadau WHERE blwyddyn < (SELECT blwyddyn FROM paentiadau WHERE lleoliad = 'Oriel 240')
SELECT id_paentiad FROM paentiadau ORDER BY blwyddyn ASC LIMIT 1
SELECT id_paentiad FROM paentiadau ORDER BY blwyddyn ASC LIMIT 1
SELECT T1.enw_cyntaf , T1.cyfenw FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.teitl LIKE "%benyw%"
SELECT T1.enw_cyntaf , T1.cyfenw FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd WHERE T2.teitl LIKE "%benyw%"
SELECT DISTINCT teitl FROM paentiadau ORDER BY teitl
SELECT DISTINCT teitl FROM paentiadau ORDER BY teitl
SELECT DISTINCT teitl FROM paentiadau ORDER BY uchder_mm
SELECT DISTINCT teitl FROM paentiadau ORDER BY uchder_mm
SELECT teitl FROM paentiadau WHERE blwyddyn BETWEEN 1900 AND 1950 UNION SELECT teitl FROM cerfluniau WHERE blwyddyn BETWEEN 1900 AND 1950
SELECT teitl FROM paentiadau WHERE blwyddyn BETWEEN 1900 AND 1950 UNION SELECT teitl FROM cerfluniau WHERE blwyddyn BETWEEN 1900 AND 1950
SELECT T1.teitl , T2.teitl FROM paentiadau AS T1 JOIN artistiaid AS T3 ON T1.id_peintiwr = T3.id_artist JOIN cerfluniau AS T2 ON T2.id_cerflunydd = T3.id_artist WHERE T3.id_artist = 222
SELECT T1.teitl FROM paentiadau AS T1 JOIN artistiaid AS T2 ON T1.id_peintiwr = T2.id_artist UNION SELECT T3.teitl FROM cerfluniau AS T3 JOIN artistiaid AS T4 ON T3.id_cerflunydd = T4.id_artist WHERE T2.id_artist = 222 INTERSECT SELECT T5.teitl FROM paentiadau AS T5 JOIN artistiaid AS T6 ON T5.id_peintiwr = T6.id_artist UNION SELECT T7.teitl FROM cerfluniau AS T7 JOIN artistiaid AS T8 ON T7.id_cerflunydd = T8.id_artist WHERE T4.id_artist = 222
SELECT T1.id_artist FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.blwyddyn < 1900 GROUP BY T1.id_artist ORDER BY count(*) DESC LIMIT 1
SELECT id_peintiwr FROM paentiadau WHERE blwyddyn < 1900 GROUP BY id_peintiwr ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd GROUP BY T1.id_artist ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd GROUP BY T1.id_artist ORDER BY count(*) DESC LIMIT 1
SELECT teitl FROM paentiadau WHERE lled_mm < 600 OR uchder_mm > 800
SELECT teitl FROM paentiadau WHERE lled_mm < 600 OR uchder_mm > 800
SELECT lleoliad FROM paentiadau WHERE blwyddyn < 1885 OR blwyddyn > 1930
SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn < 1885 OR blwyddyn > 1930
SELECT id_paentiad FROM paentiadau WHERE uchder_mm > 500 AND uchder_mm < 2000
SELECT id_paentiad FROM paentiadau WHERE lled_mm < 500 AND uchder_mm > 2000
SELECT lleoliad FROM paentiadau WHERE cyfrwng = 'panel' INTERSECT SELECT lleoliad FROM paentiadau WHERE cyfrwng = 'cynfas'
SELECT lleoliad FROM paentiadau WHERE cyfrwng_ar = 'panel' INTERSECT SELECT lleoliad FROM paentiadau WHERE cyfrwng = 'cynfas'
SELECT lleoliad FROM paentiadau WHERE blwyddyn < 1885 INTERSECT SELECT lleoliad FROM paentiadau WHERE blwyddyn > 1930
SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn < 1885 INTERSECT SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn > 1930
SELECT avg(uchder_mm) , avg(lled_mm) FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = 'Oriel 241'
SELECT avg(uchder_mm) , avg(lled_mm) FROM paentiadau WHERE cyfrwng = 'olew' AND lleoliad = 'Oriel 241'
SELECT max(uchder_mm) FROM paentiadau WHERE blwyddyn < 1900
SELECT uchder_mm , id_paentiad FROM paentiadau WHERE blwyddyn < 1900 ORDER BY blwyddyn DESC LIMIT 1
SELECT max(uchder_mm) , max(lled_mm) , blwyddyn FROM paentiadau GROUP BY blwyddyn
SELECT max(uchder_mm) , max(lled_mm) , blwyddyn FROM paentiadau GROUP BY blwyddyn
SELECT avg(uchder_mm) , avg(lled_mm) FROM paentiadau GROUP BY id_peintiwr ORDER BY T1.enw_cyntaf
SELECT avg(uchder_mm) , avg(lled_mm) , T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr GROUP BY T1.id_artist ORDER BY T1.enw_cyntaf
SELECT T1.enw_cyntaf , count(*) FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr GROUP BY T1.id_artist HAVING count(*) >= 2
SELECT T1.enw_cyntaf , count(*) FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr GROUP BY T1.id_artist HAVING count(*) >= 2
SELECT T1.blwyddyn_marwolaeth FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr GROUP BY T1.id_artist HAVING count(*) <= 3
SELECT T1.blwyddyn_marwolaeth FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr GROUP BY T1.id_artist HAVING count(*) < 4
SELECT T1.blwyddyn_marwolaeth FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd GROUP BY T1.id_artist ORDER BY count(*) ASC LIMIT 1
SELECT T1.blwyddyn_marwolaeth FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd GROUP BY T1.id_artist ORDER BY count(*) ASC LIMIT 1
SELECT id_paentiad , uchder_mm FROM paentiadau WHERE lleoliad = "Oriel 240" ORDER BY lled_mm DESC LIMIT 1
SELECT uchder_mm , id_paentiad FROM paentiadau WHERE lleoliad = 'Oriel 240' ORDER BY lled_mm ASC LIMIT 1
SELECT id_paentiad FROM paentiadau WHERE blwyddyn < (SELECT max(blwyddyn) FROM paentiadau WHERE lleoliad = 'Oriel 240')
SELECT id_paentiad FROM paentiadau WHERE blwyddyn < (SELECT max(blwyddyn) FROM paentiadau WHERE lleoliad = 'Oriel 240')
SELECT id_paentiad FROM paentiadau WHERE uchder_mm > (SELECT max(uchder_mm) FROM paentiadau WHERE blwyddyn > 1900)
SELECT id_paentiad FROM paentiadau WHERE blwyddyn > 1900 AND lled_mm > (SELECT max(lled_mm) FROM paentiadau WHERE blwyddyn > 1900)
SELECT T1.cyfenw FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'olew' GROUP BY T1.cyfenw ORDER BY count(*) DESC LIMIT 3
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr WHERE T2.cyfrwng = 'olew' GROUP BY T1.id_artist ORDER BY count(*) DESC LIMIT 1
SELECT id_paentiad , lleoliad , teitl FROM paentiadau WHERE cyfrwng = 'olew' ORDER BY blwyddyn
SELECT id_paentiad , lleoliad , teitl FROM paentiadau WHERE cyfrwng = 'olew' ORDER BY blwyddyn
SELECT blwyddyn , lleoliad , teitl FROM paentiadau WHERE uchder_mm > 1000 ORDER BY teitl
SELECT blwyddyn , lleoliad , teitl FROM paentiadau WHERE uchder_mm < 1000 ORDER BY teitl
SELECT T1.cyfenw , T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist = T2.id_peintiwr EXCEPT SELECT T1.cyfenw , T1.enw_cyntaf FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd
SELECT enw_cyntaf , cyfenw FROM artistiaid WHERE id_artist IN (SELECT id_peintiwr FROM paentiadau) EXCEPT SELECT T1.enw_cyntaf , T1.cyfenw FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist = T2.id_cerflunydd
SELECT lleoliad FROM paentiadau WHERE blwyddyn < 1885 AND cyfrwng_ar = 'cynfas'
SELECT lleoliad FROM paentiadau WHERE cyfrwng != 'cynfas' AND blwyddyn < 1885
SELECT count(*) FROM ras
SELECT count(*) FROM ras
SELECT gyrrwr_buddugol , tim_buddugol FROM ras ORDER BY tim_buddugol
SELECT gyrrwr_buddugol , tim_buddugol FROM ras ORDER BY tim_buddugol
SELECT gyrrwr_buddugol FROM ras WHERE safle_blaen != "Junior Strous"
SELECT gyrrwr_buddugol FROM ras WHERE safle_blaen != "Junior Strous"
SELECT gwneuthurwr FROM gyrrwr ORDER BY oedran ASC
SELECT DISTINCT gwneuthurwr FROM gyrrwr ORDER BY oedran ASC
SELECT DISTINCT cystadleuydd FROM gyrrwr WHERE oedran >= 20
SELECT DISTINCT cystadleuydd FROM gyrrwr WHERE oedran >= 20
SELECT max(oedran) , min(oedran) FROM gyrrwr
SELECT max(oedran) , min(oedran) FROM gyrrwr
SELECT count(DISTINCT peiriant) FROM gyrrwr WHERE oedran > 30 OR oedran < 20
SELECT count(DISTINCT peiriant) FROM gyrrwr WHERE oedran > 30 OR oedran < 20
SELECT DISTINCT enw_gyrrwr FROM ras ORDER BY enw_ras
SELECT enw_gyrrwr FROM gyrrwr ORDER BY enw_gyrrwr DESC
SELECT T1.enw_gyrrwr , T2.enw_ras FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr
SELECT T1.enw_gyrrwr , T2.enw_ras FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr
SELECT T1.enw_gyrrwr , count(*) FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.enw_gyrrwr
SELECT T1.enw_gyrrwr , count(*) FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.enw_gyrrwr
SELECT T1.oedran FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.id_gyrrwr ORDER BY count(*) DESC LIMIT 1
SELECT T1.oedran FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T2.enw_ras ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw_gyrrwr , T1.oedran FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.id_gyrrwr HAVING count(*) >= 2
SELECT T1.enw_gyrrwr , T1.oedran FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr GROUP BY T1.id_gyrrwr HAVING count(*) >= 2
SELECT DISTINCT T1.enw_ras FROM ras AS T1 JOIN gyrrwr AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T2.oedran >= 26
SELECT T2.enw_ras FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T1.oedran >= 26
SELECT enw_gyrrwr FROM gyrrwr WHERE gwneuthurwr != "Bugatti"
SELECT enw_gyrrwr FROM gyrrwr WHERE gwneuthurwr != "Bugatti"
SELECT gwneuthurwr , count(*) FROM gyrrwr GROUP BY gwneuthurwr
SELECT gwneuthurwr , count(*) FROM gyrrwr GROUP BY gwneuthurwr
SELECT peiriant FROM gyrrwr GROUP BY peiriant ORDER BY count(*) DESC LIMIT 1
SELECT peiriant FROM gyrrwr GROUP BY peiriant ORDER BY count(*) DESC LIMIT 1
SELECT peiriant FROM gyrrwr GROUP BY peiriant HAVING count(*) >= 2
SELECT peiriant FROM gyrrwr GROUP BY peiriant HAVING count(*) >= 2
SELECT enw_gyrrwr FROM gyrrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM ras)
SELECT enw_gyrrwr FROM gyrrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM ras)
SELECT gwneuthurwr FROM gyrrwr WHERE oedran < 20 INTERSECT SELECT gwneuthurwr FROM gyrrwr WHERE oedran > 30
SELECT gwneuthurwr FROM gyrrwr WHERE oedran < 20 INTERSECT SELECT gwneuthurwr FROM gyrrwr WHERE oedran > 30
SELECT tim_buddugol FROM ras GROUP BY tim_buddugol HAVING count(*) > 1
SELECT tim_buddugol FROM ras GROUP BY tim_buddugol HAVING count(*) > 1
SELECT enw_ras FROM ras WHERE safle_blaen = "James Hinchcliffe" INTERSECT SELECT enw_ras FROM ras WHERE safle_blaen = "Carl Skerlong"
SELECT enw_ras FROM ras WHERE safle_blaen = "James Hinchcliffe" INTERSECT SELECT enw_ras FROM ras WHERE safle_blaen = "Carl Skerlong"
SELECT enw_gyrrwr FROM gyrrwr EXCEPT SELECT T1.enw_gyrrwr FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T2.safle_blaen = "James Hinchcliffe"
SELECT enw_gyrrwr FROM gyrrwr EXCEPT SELECT T1.enw_gyrrwr FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T2.safle_blaen = "James Hinchcliffe"
SELECT count(*) FROM ieithoedd
SELECT count(*) FROM ieithoedd
SELECT T2.enw FROM ieithoedd_swyddogol AS T1 JOIN ieithoedd AS T2 ON T1.id_iaith = T2.id ORDER BY T1.id_gwlad
SELECT enw FROM ieithoedd ORDER BY enw
SELECT enw FROM ieithoedd WHERE enw LIKE "%eg%"
SELECT enw FROM ieithoedd WHERE enw LIKE "%eg%"
SELECT enw FROM gwledydd ORDER BY sgor_gyffredinol DESC
SELECT enw FROM gwledydd ORDER BY sgor_gyffredinol DESC
SELECT avg(sgor_cyfiawnder) FROM gwledydd
SELECT avg(sgor_cyfiawnder) FROM gwledydd
SELECT max(sgor_iechyd) , min(sgor_iechyd) FROM gwledydd WHERE enw != "Norwy"
SELECT max(sgor_iechyd) , min(sgor_iechyd) FROM gwledydd WHERE enw != "Norwy"
SELECT count(DISTINCT id_iaith) FROM ieithoedd_swyddogol
SELECT count(DISTINCT id_iaith) FROM ieithoedd_swyddogol
SELECT enw FROM gwledydd ORDER BY sgor_addysg ASC
SELECT enw FROM gwledydd ORDER BY sgor_addysg DESC
SELECT enw FROM gwledydd ORDER BY sgor_gwleidyddiaeth DESC LIMIT 1
SELECT enw FROM gwledydd ORDER BY sgor_gwleidyddiaeth DESC LIMIT 1
SELECT T1.enw , T2.enw FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_gwlad JOIN ieithoedd AS T3 ON T2.id_iaith = T3.id
SELECT T1.enw , T2.enw FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_gwlad JOIN ieithoedd AS T3 ON T2.id_iaith = T3.id
SELECT T1.enw , count(*) FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith GROUP BY T1.id
SELECT T1.enw , count(*) FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith GROUP BY T1.enw
SELECT T1.enw FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith GROUP BY T2.id_iaith ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith GROUP BY T1.id HAVING count(*) >= 2
SELECT T1.enw FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith GROUP BY T2.id_iaith HAVING count(*) >= 2
SELECT avg(T1.sgor_gyffredinol) FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_gwlad JOIN ieithoedd AS T3 ON T2.id_iaith = T3.id WHERE T3.enw = "Saesneg"
SELECT avg(T2.sgor_gyffredinol) FROM ieithoedd AS T1 JOIN gwledydd AS T2 ON T1.id = id_iaith JOIN ieithoedd_swyddogol AS T3 ON T2.id = id_gwlad WHERE T1.enw = "Saesneg"
SELECT T1.enw FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith GROUP BY T2.id_iaith ORDER BY count(*) DESC LIMIT 3
SELECT T1.enw FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith GROUP BY T1.id ORDER BY count(*) DESC LIMIT 3
SELECT T1.enw FROM ieithoedd_swyddogol AS T1 JOIN gwledydd AS T2 ON T1.id_gwlad = T2.id ORDER BY avg(T2.sgor_gyffredinol) DESC
SELECT T1.enw FROM ieithoedd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_iaith JOIN gwledydd AS T3 ON T2.id_gwlad = T3.id GROUP BY T2.id_gwlad ORDER BY avg(T3.sgor_gyffredinol) DESC
SELECT T1.enw FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_gwlad GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id = T2.id_gwlad GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT enw FROM ieithoedd WHERE id NOT IN (SELECT id_iaith FROM ieithoedd_swyddogol)
SELECT enw FROM ieithoedd WHERE id NOT IN (SELECT id_iaith FROM ieithoedd_swyddogol)
SELECT enw FROM gwledydd WHERE id NOT IN (SELECT id_gwlad FROM ieithoedd_swyddogol)
SELECT enw FROM gwledydd WHERE id NOT IN (SELECT id_gwlad FROM ieithoedd_swyddogol)
SELECT T3.enw FROM ieithoedd_swyddogol AS T1 JOIN gwledydd AS T2 ON T1.id_gwlad = T2.id JOIN ieithoedd AS T3 ON T1.id_iaith = T3.id WHERE T2.sgor_gyffredinol > 95 INTERSECT SELECT T3.enw FROM ieithoedd_swyddogol AS T1 JOIN gwledydd AS T2 ON T1.id_gwlad = T2.id JOIN ieithoedd AS T3 ON T1.id_iaith = T3.id WHERE T2.sgor_gyffredinol < 90
SELECT T3.enw FROM ieithoedd_swyddogol AS T1 JOIN gwledydd AS T2 ON T1.id_gwlad = T2.id JOIN ieithoedd AS T3 ON T1.id_iaith = T3.id WHERE T2.sgor_gyffredinol > 95 INTERSECT SELECT T3.enw FROM ieithoedd_swyddogol AS T1 JOIN gwledydd AS T2 ON T1.id_gwlad = T2.id JOIN ieithoedd AS T3 ON T1.id_iaith = T3.id WHERE T2.sgor_gyffredinol < 90
SELECT gwlad , tref_dinas FROM cyfeiriadau
SELECT gwlad , tref_dinas FROM cyfeiriadau
SELECT T1.sir_talaith_rhanbarth FROM cyfeiriadau AS T1 JOIN eiddo AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_eiddo
SELECT T1.sir_talaith_rhanbarth FROM cyfeiriadau AS T1 JOIN eiddo AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_eiddo
SELECT disgrifiad_nodwedd FROM nodweddion WHERE enw_nodwedd = "pen to"
SELECT disgrifiad_nodwedd FROM nodweddion WHERE enw_nodwedd = "pen to"
SELECT T1.enw_nodwedd , T1.disgrifiad_nodwedd FROM nodweddion AS T1 JOIN nodweddion_eiddo AS T2 ON T1.id_nodwedd = T2.id_nodwedd GROUP BY T1.enw_nodwedd ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw_nodwedd , T1.disgrifiad_nodwedd FROM nodweddion AS T1 JOIN nodweddion_eiddo AS T2 ON T1.id_nodwedd = T2.id_nodwedd GROUP BY T1.enw_nodwedd ORDER BY count(*) DESC LIMIT 1
SELECT min(nifer_ystafelloedd) FROM eiddo
SELECT min(nifer_ystafelloedd) FROM eiddo
SELECT count(*) FROM eiddo WHERE mannau_parcio = 1 OR garej_ie_na = 1
SELECT count(*) FROM eiddo WHERE manau_parcio = 1 OR garej_ie_na = 1
SELECT DISTINCT T1.disgrifiad_categori_oedran FROM categoriau_oedran_cyf AS T1 JOIN defnyddwyr AS T2 ON T1.cod_categori_oedran = T2.cod_categori_oedran WHERE T2.disgrifiad_defnyddiwr LIKE "%Mam%"
SELECT cod_categori_oedran FROM categoriau_oedran_cyf WHERE disgrifiad_categori_oedran LIKE "%Mam%"
SELECT T1.enw_cyntaf FROM defnyddwyr AS T1 JOIN eiddo AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr_perchennog GROUP BY T1.id_defnyddiwr ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw_cyntaf FROM defnyddwyr AS T1 JOIN hanes_eiddo_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr GROUP BY T1.id_defnyddiwr ORDER BY count(*) DESC LIMIT 1
SELECT avg(nifer_ystafelloedd) FROM eiddo WHERE enw_eiddo = "gerddi"
SELECT avg(T1.nifer_ystafelloedd) FROM eiddo AS T1 JOIN nodweddion_eiddo AS T2 ON T1.id_eiddo = T2.id_eiddo JOIN nodweddion AS T3 ON T2.id_nodwedd = T3.id_nodwedd WHERE T3.enw_nodwedd = 'gardd'
SELECT DISTINCT T1.tref_dinas FROM cyfeiriadau AS T1 JOIN eiddo AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_eiddo JOIN nodweddion AS T3 ON T2.id_eiddo = T3.id_eiddo JOIN nodweddion_eiddo AS T4 ON T2.id_eiddo = T4.id_eiddo WHERE T3.enw_nodwedd = 'pwll nofio'
SELECT DISTINCT T1.tref_dinas FROM cyfeiriadau AS T1 JOIN eiddo AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_eiddo JOIN nodweddion AS T3 ON T3.id_nodwedd = T2.id_nodwedd1 JOIN nodweddion_eiddo AS T4 ON T4.id_eiddo = T2.id_eiddo WHERE T3.enw_nodwedd = "pyllau nofio"
SELECT id_eiddo , pris_gofynnol_gwerthwr FROM eiddo ORDER BY pris_gofynnol_gwerthwr ASC LIMIT 1
SELECT id_eiddo , pris_gofynnol_gwerthwr FROM eiddo ORDER BY pris_gofynnol_gwerthwr ASC LIMIT 1
SELECT avg(nifer_ystafelloedd) FROM eiddo
SELECT avg(nifer_ystafelloedd) FROM eiddo
SELECT count(DISTINCT maint_ystafell) FROM ystafelloedd
SELECT count(DISTINCT maint_ystafell) FROM ystafelloedd
SELECT id_defnyddiwr , llinyn_chwilio FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING count(*) >= 2
SELECT id_defnyddiwr , dilyniant_chwilio FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING count(*) >= 2
SELECT dyddiad_ac_amser_chwilio FROM chwiliadau_defnyddiwr ORDER BY dyddiad_ac_amser_chwilio DESC LIMIT 1
SELECT dyddiad_ac_amser_chwilio FROM chwiliadau_defnyddiwr ORDER BY dyddiad_ac_amser_chwilio DESC LIMIT 1
SELECT dyddiad_ac_amser_chwilio , llinyn_chwilio FROM chwiliadau_defnyddiwr ORDER BY llinyn_chwilio DESC
SELECT llinyn_chwilio , stamp_dyddiad FROM chwiliadau_defnyddiwr AS T1 JOIN hanes_eiddo_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr ORDER BY T2.stamp_dyddiad DESC
SELECT T1.cod_post_zip FROM cyfeiriadau AS T1 JOIN eiddo AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_eiddo GROUP BY T1.cod_post_zip HAVING count(*) < (SELECT max(count(*)) FROM eiddo GROUP BY id_defnyddiwr_perchennog)
SELECT T1.cod_post_zip FROM cyfeiriadau AS T1 JOIN eiddo AS T2 ON T1.id_cyfeiriad = T2.id_cyfeiriad_eiddo WHERE T2.id_defnyddiwr_perchennog NOT IN (SELECT id_defnyddiwr_perchennog FROM eiddo GROUP BY id_defnyddiwr_perchennog HAVING count(*) >= 2)
SELECT T1.disgrifiad_categori_oedran , T2.id_defnyddiwr FROM categoriau_oedran_cyf AS T1 JOIN defnyddwyr AS T2 ON T1.cod_categori_oedran = T2.cod_categori_oedran JOIN chwiliadau_defnyddiwr AS T3 ON T2.id_defnyddiwr = T3.id_defnyddiwr GROUP BY T2.id_defnyddiwr HAVING count(*) = 1
SELECT id_defnyddiwr , cod_categori_oedran FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING count(*) = 1
SELECT T1.disgrifiad_categori_oedran FROM defnyddwyr AS T1 JOIN chwiliadau_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr ORDER BY T2.dyddiad_ac_amser_chwilio LIMIT 1
SELECT T1.disgrifiad_categori_oedran FROM defnyddwyr AS T1 JOIN chwiliadau_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr ORDER BY T2.dyddiad_ac_amser_chwilio LIMIT 1
SELECT enw_mewngofnodi FROM defnyddwyr WHERE cod_categori_oedran = 'Dinesydd Hŷn' ORDER BY enw_cyntaf
SELECT enw_mewngofnodi FROM defnyddwyr WHERE cod_categori_oedran = "Dinasyddion hŷn" ORDER BY enw_cyntaf
SELECT count(*) FROM defnyddwyr AS T1 JOIN chwiliadau_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr WHERE T1.yn_brynwr = "Y"
SELECT count(*) FROM chwiliadau_defnyddiwr AS T1 JOIN defnyddwyr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr WHERE T2.yn_brynwr = 'Y'
SELECT dyddiad_cofrestru FROM defnyddwyr WHERE enw_mewngofnodi = "ratione"
SELECT dyddiad_cofrestru FROM defnyddwyr WHERE enw_mewngofnodi = "ratione"
SELECT enw_cyntaf , enw_canol , cyfenw , enw_mewngofnodi FROM defnyddwyr WHERE yn_werthwr = 1
SELECT enw_cyntaf , enw_canol , cyfenw , enw_mewngofnodi FROM defnyddwyr WHERE yn_werthwr = 'Y'
SELECT T1.llinell_1_rhif_adeilad , T1.llinell_2_rhif_stryd , T1.tref_dinas FROM cyfeiriadau AS T1 JOIN defnyddwyr AS T2 ON T1.id_cyfeiriad_defnyddiwr = T2.id_defnyddiwr JOIN categoriau_oedran_cyf AS T3 ON T2.cod_categori_oedran = T3.cod_categori_oedran WHERE T3.disgrifiad_categori_oedran = "Dinasyddion hŷn"
SELECT T1.llinell_1_rhif_adeilad , T1.llinell_2_rhif_stryd , T1.tref_dinas FROM cyfeiriadau AS T1 JOIN defnyddwyr AS T2 ON T1.id_cyfeiriad_defnyddiwr = T2.id_defnyddiwr WHERE T2.cod_categori_oedran = "dynes_hŷn"
SELECT count(*) FROM eiddo WHERE id_eiddo IN ( SELECT id_eiddo FROM nodweddion_eiddo GROUP BY id_eiddo HAVING count(*) >= 2 )
SELECT count(*) FROM (SELECT id_eiddo FROM nodweddion_eiddo GROUP BY id_eiddo HAVING count(*) >= 2)
SELECT id_eiddo , count(*) FROM lluniau_eiddo GROUP BY id_eiddo
SELECT id_eiddo , count(*) FROM lluniau_eiddo GROUP BY id_eiddo
SELECT T1.id_defnyddiwr , count(*) FROM defnyddwyr AS T1 JOIN eiddo AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr_perchennog JOIN lluniau_eiddo AS T3 ON T2.id_eiddo = T3.id_eiddo GROUP BY T1.id_defnyddiwr
SELECT id_eiddo , count(*) FROM lluniau_eiddo GROUP BY id_eiddo
SELECT sum(T1.pris_uchaf) FROM eiddo AS T1 JOIN defnyddwyr AS T2 ON T1.id_defnyddiwr_perchennog = T2.id_defnyddiwr WHERE T2.cod_categori_oedran = "famau_sengl" OR T2.cod_categori_oedran = "fyfyrwyr"
SELECT sum(T1.pris_uchaf) FROM eiddo AS T1 JOIN defnyddwyr AS T2 ON T1.id_defnyddiwr_perchennog = T2.id_defnyddiwr WHERE T2.cod_categori_oedran = "mamau_sengl" OR T2.cod_categori_oedran = "fyfyrwyr"
SELECT T1.stamp_dyddiad , T2.enw_eiddo FROM hanes_eiddo_defnyddiwr AS T1 JOIN eiddo AS T2 ON T1.id_eiddo = T2.id_eiddo ORDER BY T1.stamp_dyddiad
SELECT T1.stamp_dyddiad , T2.enw_eiddo FROM hanes_eiddo_defnyddiwr AS T1 JOIN eiddo AS T2 ON T1.id_eiddo = T2.id_eiddo ORDER BY T1.stamp_dyddiad
SELECT T1.disgrifiad_math_eiddo , T1.cod_math_eiddo FROM mathau_eiddo_cyf AS T1 JOIN eiddo AS T2 ON T1.cod_math_eiddo = T2.cod_math_eiddo GROUP BY T1.cod_math_eiddo ORDER BY count(*) DESC LIMIT 1
SELECT T1.disgrifiad_math_eiddo , T1.cod_math_eiddo FROM mathau_eiddo_cyf AS T1 JOIN eiddo AS T2 ON T1.cod_math_eiddo = T2.cod_math_eiddo GROUP BY T1.cod_math_eiddo ORDER BY count(*) DESC LIMIT 1
SELECT disgrifiad_categori_oedran FROM categoriau_oedran_cyf WHERE cod_categori_oedran = 'Dros 60'
SELECT disgrifiad_categori_oedran FROM categoriau_oedran_cyf WHERE cod_categori_oedran = 'Dros 60'
SELECT maint_ystafell , count(*) FROM ystafelloedd GROUP BY maint_ystafell
SELECT count(*) , maint_ystafell FROM ystafelloedd GROUP BY maint_ystafell
SELECT T2.gwlad FROM defnyddwyr AS T1 JOIN cyfeiriadau AS T2 ON T1.id_cyfeiriad_defnyddiwr = T2.id_cyfeiriad WHERE T1.enw_cyntaf = "Robbie"
SELECT T1.gwlad FROM cyfeiriadau AS T1 JOIN defnyddwyr AS T2 ON T1.id_cyfeiriad_defnyddiwr = T2.id_cyfeiriad_defnyddiwr WHERE T2.enw_cyntaf = "Robbie"
SELECT T1.enw_cyntaf , T1.enw_canol , T1.cyfenw FROM defnyddwyr AS T1 JOIN cyfeiriadau AS T2 ON T1.id_cyfeiriad_defnyddiwr = T2.id_cyfeiriad WHERE T2.llinell_1_rhif_adeilad = T1.id_eiddo
SELECT T1.enw_mewngofnodi FROM defnyddwyr AS T1 JOIN eiddo AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr_perchennog JOIN cyfeiriadau AS T3 ON T2.id_cyfeiriad_eiddo = T3.id_cyfeiriad WHERE T3.tref_dinas = "Llanelli"
SELECT DISTINCT llinyn_chwilio FROM chwiliadau_defnyddiwr WHERE id_defnyddiwr NOT IN (SELECT id_defnyddiwr FROM hanes_eiddo_defnyddiwr GROUP BY id_defnyddiwr HAVING count(*) > 1)
SELECT llinyn_chwilio FROM chwiliadau_defnyddiwr WHERE id_defnyddiwr NOT IN (SELECT id_defnyddiwr FROM eiddo)
SELECT T1.cyfenw FROM defnyddwyr AS T1 JOIN hanes_eiddo_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr GROUP BY T1.id_defnyddiwr HAVING count(*) >= 2 INTERSECT SELECT T1.cyfenw FROM defnyddwyr AS T1 JOIN chwiliadau_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr GROUP BY T1.id_defnyddiwr HAVING count(*) <= 2
SELECT T1.cyfenw FROM defnyddwyr AS T1 JOIN chwiliadau_defnyddiwr AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr GROUP BY T1.id_defnyddiwr HAVING count(*) >= 2 INTERSECT SELECT T1.cyfenw FROM defnyddwyr AS T1 JOIN eiddo AS T2 ON T1.id_defnyddiwr = T2.id_defnyddiwr_perchennog GROUP BY T1.id_defnyddiwr HAVING count(*) >= 2
SELECT count(*) FROM beic WHERE pwysau < 780
SELECT enw_cynnyrch , pwysau FROM beic ORDER BY pris DESC
SELECT rhagras , enw , cenedl FROM beiciwr
SELECT max(pwysau) , min(pwysau) FROM beic
SELECT avg(pris) FROM beic WHERE deunydd = 'Carbon CC'
SELECT enw , canlyniad FROM beiciwr WHERE cenedl != 'Rwsia'
SELECT DISTINCT T1.enw_cynnyrch FROM beic AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T1.id = T2.id_beic WHERE T2.blwyddyn_brynu > 2015
SELECT id_beic FROM beicwyr_yn_berchen_ar_feiciau WHERE id_beic IN (SELECT id_beic FROM beicwyr_yn_berchen_ar_feiciau GROUP BY id_beic HAVING count(*) >= 4)
SELECT T1.id , T1.enw FROM beiciwr AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T1.id = T2.id_beiciwr GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT DISTINCT T3.enw_cynnyrch FROM beiciwr AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T1.id = T2.id_beiciwr JOIN beic AS T3 ON T2.id_beic = T3.id WHERE T1.cenedl = 'Rwsia' OR T1.cenedl = 'Prydain Fawr'
SELECT count(DISTINCT rhagras) FROM beiciwr
SELECT count(*) FROM beicwyr_yn_berchen_ar_feiciau WHERE blwyddyn_brynu > 2015
SELECT T3.enw_cynnyrch FROM beiciwr AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T1.id = T2.id_beiciwr JOIN beic AS T3 ON T2.id_beic = T3.id WHERE T1.canlyniad > 4.21558 AND T3.deunydd = "rasio"
SELECT T2.enw , T1.pris FROM beicwyr_yn_berchen_ar_feiciau AS T1 JOIN beiciwr AS T2 ON T1.id_beiciwr = T2.id JOIN beic AS T3 ON T1.id_beic = T3.id WHERE T2.enw = 'Bradley Wiggins' INTERSECT SELECT T2.enw , T1.pris FROM beicwyr_yn_berchen_ar_feiciau AS T1 JOIN beiciwr AS T2 ON T1.id_beiciwr = T2.id JOIN beic AS T3 ON T1.id_beic = T3.id WHERE T2.enw = 'Antonio Tauler'
SELECT enw , cenedl , canlyniad FROM beiciwr EXCEPT SELECT T1.enw , T1.cenedl , T1.canlyniad FROM beiciwr AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T2.id_beiciwr = T1.id WHERE T2.id_beic NOT IN (SELECT id FROM beic WHERE deunydd = "rasio")
SELECT enw_cynnyrch FROM beic WHERE deunydd = 'ffibr'
SELECT count(*) FROM beicwyr_yn_berchen_ar_feiciau GROUP BY id_beiciwr
SELECT T1.id , T1.blas FROM nwyddau AS T1 JOIN eitemau AS T2 ON T1.id = T2.eitem WHERE T1.blas = "Cacen" ORDER BY T2.derbynneb DESC LIMIT 1
SELECT id , blas FROM nwyddau WHERE bwyd = "Cacen" drutaf
SELECT T1.blas , T1.id FROM nwyddau AS T1 JOIN eitemau AS T2 ON T1.id = T2.eitem JOIN derbynebau AS T3 ON T2.derbynneb = T3.rhif_derbynneb WHERE T1.blas = "Cwci" ORDER BY T1.pris LIMIT 1
SELECT T1.id , T1.blas FROM nwyddau AS T1 JOIN eitemau AS T2 ON T1.id = T2.eitem JOIN derbynebau AS T3 ON T2.derbynneb = T3.rhif_derbynneb JOIN cwsmeriaid AS T4 ON T3.id_cwsmer = T4.id WHERE T4.enw_cyntaf = "Cwci" ORDER BY T1.pris LIMIT 1
SELECT id FROM nwyddau WHERE blas = 'Afal'
SELECT id FROM nwyddau WHERE blas = 'Afal'
SELECT id FROM nwyddau WHERE pris < 3
SELECT id FROM nwyddau WHERE pris < 3
SELECT DISTINCT T1.id FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer JOIN eitemau AS T3 ON T2.rhif_derbynneb = T3.derbynneb JOIN nwyddau AS T4 ON T3.eitem = T4.id WHERE T4.blas = "Lemwn" AND T3.eitem = "Cacen"
SELECT DISTINCT T1.id FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer JOIN eitemau AS T3 ON T2.rhif_derbynneb = T3.derbynneb JOIN nwyddau AS T4 ON T3.eitem = T4.id WHERE T1.enw_cyntaf = 'Cacen' AND T4.blas = 'Lemwn'
SELECT T3.bwyd , count(*) FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer JOIN eitemau AS T3 ON T2.rhif_derbynneb = T3.derbynneb JOIN nwyddau AS T4 ON T3.eitem = T4.id GROUP BY T3.bwyd
SELECT count(*) FROM (SELECT T1.id FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer WHERE T2.dyddiad = "2013-01-01" INTERSECT SELECT T1.id FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer WHERE T2.dyddiad = "2013-01-02")
SELECT id_cwsmer FROM derbynebau GROUP BY id_cwsmer HAVING count(*) >= 15
SELECT id_cwsmer FROM derbynebau GROUP BY id_cwsmer HAVING count(*) >= 15
SELECT T1.cyfenw FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer WHERE T2.id_cwsmer IN (SELECT id_cwsmer FROM derbynebau GROUP BY id_cwsmer HAVING count(*) > 10)
SELECT T1.cyfenw FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer GROUP BY T2.id_cwsmer HAVING count(*) > 10
SELECT count(DISTINCT T1.blas) FROM nwyddau AS T1 JOIN eitemau AS T2 ON T1.id = T2.eitem WHERE T1.blas = "Cacen"
SELECT count(*) FROM nwyddau WHERE blas = "Cacen"
SELECT DISTINCT blas FROM nwyddau WHERE bwyd = "Croissant"
SELECT DISTINCT blas FROM nwyddau WHERE bwyd = "croissant"
SELECT DISTINCT T2.eitem FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.derbynneb WHERE T1.id_cwsmer = 15
SELECT DISTINCT T2.eitem FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.derbynneb WHERE T1.id_cwsmer = 15
SELECT bwyd , avg(pris) , max(pris) , min(pris) FROM nwyddau GROUP BY bwyd
SELECT max(pris) , min(pris) , avg(pris) , bwyd FROM nwyddau GROUP BY bwyd
SELECT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.derbynneb JOIN nwyddau AS T3 ON T2.eitem = T3.id WHERE T3.blas = "Cacen" INTERSECT SELECT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.derbynneb JOIN nwyddau AS T3 ON T2.eitem = T3.id WHERE T3.blas = "Cwci"
SELECT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.derbynneb JOIN nwyddau AS T3 ON T2.eitem = T3.id WHERE T3.blas = "cacennau" INTERSECT SELECT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.derbynneb JOIN nwyddau AS T3 ON T2.eitem = T3.id WHERE T3.blas = "cwcis"
SELECT T2.rhif_derbynneb FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer WHERE T1.cyfenw = "LOGAN"
SELECT T3.rhif_derbynneb FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer JOIN eitemau AS T3 ON T2.rhif_derbynneb = T3.derbynneb JOIN nwyddau AS T4 ON T3.eitem = T4.id WHERE T1.cyfenw = "Logan" AND T4.blas = "croissant"
SELECT T1.rhif_derbynneb , T1.dyddiad FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.derbynneb ORDER BY T2.eitem DESC LIMIT 1
SELECT T1.rhif_derbynneb , T1.dyddiad FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.derbynneb JOIN nwyddau AS T3 ON T2.eitem = T3.id WHERE T3.bwyd = "drud" ORDER BY T3.pris DESC LIMIT 1
SELECT eitem FROM eitemau GROUP BY eitem ORDER BY count(*) ASC LIMIT 1
SELECT eitem FROM eitemau GROUP BY eitem ORDER BY count(*) ASC LIMIT 1
SELECT count(*) , bwyd FROM nwyddau GROUP BY bwyd
SELECT count(*) , bwyd FROM nwyddau GROUP BY bwyd
SELECT bwyd , avg(pris) FROM nwyddau GROUP BY bwyd
SELECT bwyd , avg(pris) FROM nwyddau GROUP BY bwyd
SELECT id FROM nwyddau WHERE blas = "Bricyllen" AND pris < 5
SELECT id FROM nwyddau WHERE pris < 5 AND blas = "Bricyllen"
SELECT blas FROM nwyddau WHERE bwyd = "cacennau" AND pris > 10
SELECT DISTINCT blas FROM nwyddau WHERE bwyd = "cacennau" AND pris > 10
SELECT id , pris FROM nwyddau WHERE pris < (SELECT avg(pris) FROM nwyddau)
SELECT id , pris FROM nwyddau WHERE pris < (SELECT avg(pris) FROM nwyddau)
SELECT id FROM nwyddau WHERE pris < (SELECT max(pris) FROM nwyddau WHERE blas = "Tarten")
SELECT DISTINCT id FROM nwyddau WHERE pris < 10
SELECT DISTINCT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.derbynneb JOIN nwyddau AS T3 ON T2.eitem = T3.id WHERE T3.pris > 13
SELECT DISTINCT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.derbynneb JOIN nwyddau AS T3 ON T2.eitem = T3.id WHERE T3.pris > 13
SELECT T3.dyddiad FROM nwyddau AS T1 JOIN eitemau AS T2 ON T1.id = T2.eitem JOIN derbynebau AS T3 ON T2.derbynneb = T3.rhif_derbynneb WHERE T1.pris > 15
SELECT T3.dyddiad FROM nwyddau AS T1 JOIN eitemau AS T2 ON T1.id = T2.eitem JOIN derbynebau AS T3 ON T2.derbynneb = T3.rhif_derbynneb WHERE T1.pris > 15
SELECT id FROM nwyddau WHERE id LIKE "%APP%"
SELECT id FROM nwyddau WHERE id LIKE "%APP%"
SELECT blas , pris FROM nwyddau WHERE id = "70"
SELECT id , pris FROM nwyddau WHERE id = "70"
SELECT cyfenw FROM cwsmeriaid ORDER BY cyfenw
SELECT cyfenw FROM cwsmeriaid ORDER BY cyfenw
SELECT id FROM nwyddau ORDER BY id
SELECT DISTINCT id FROM nwyddau ORDER BY id
SELECT T1.* FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.derbynneb JOIN nwyddau AS T3 ON T2.eitem = T3.id WHERE T3.blas = 'Afal' AND T3.bwyd = 'Pastai' UNION SELECT T1.* FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id WHERE T2.id = 12
SELECT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id WHERE T2.id = 12 UNION SELECT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer = T2.id JOIN eitemau AS T3 ON T1.rhif_derbynneb = T3.derbynneb JOIN nwyddau AS T4 ON T3.eitem = T4.id WHERE T4.blas = 'Pastai' AND T4.bwyd = 'Afal'
SELECT * , max(dyddiad) FROM derbynebau GROUP BY rhif_derbynneb
SELECT rhif_derbynneb , dyddiad FROM derbynebau ORDER BY dyddiad DESC LIMIT 1
SELECT DISTINCT T1.* FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.derbynneb JOIN nwyddau AS T3 ON T2.eitem = T3.id WHERE T3.pris > 10 OR T1.dyddiad = (SELECT min(dyddiad) FROM derbynebau)
SELECT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.derbynneb JOIN nwyddau AS T3 ON T2.eitem = T3.id WHERE T3.pris > 10 UNION SELECT min(rhif_derbynneb) FROM derbynebau
SELECT id FROM nwyddau WHERE bwyd = "Cwci a Cacen" AND pris BETWEEN 3 AND 7
SELECT id FROM nwyddau WHERE pris BETWEEN 3 AND 7
SELECT T1.enw_cyntaf , T1.cyfenw FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer ORDER BY T2.dyddiad LIMIT 1
SELECT T1.enw_cyntaf , T1.cyfenw FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer ORDER BY T2.dyddiad LIMIT 1
SELECT avg(pris) FROM nwyddau WHERE blas = 'Mwyaren Ddu' OR blas = 'Llusen'
SELECT avg(pris) FROM nwyddau WHERE blas = 'Mwyaren Ddu' OR blas = 'Llusen'
SELECT pris FROM nwyddau WHERE blas = 'Caws' ORDER BY pris ASC LIMIT 1
SELECT bwyd FROM nwyddau WHERE blas = "Caws" ORDER BY pris LIMIT 1
SELECT max(pris) , min(pris) , avg(pris) , blas FROM nwyddau GROUP BY blas ORDER BY blas
SELECT max(pris) , min(pris) , avg(pris) , blas FROM nwyddau GROUP BY blas ORDER BY blas
SELECT min(pris) , max(pris) , bwyd FROM nwyddau GROUP BY bwyd ORDER BY bwyd
SELECT min(pris) , max(pris) FROM nwyddau ORDER BY bwyd
SELECT dyddiad FROM derbynebau GROUP BY dyddiad ORDER BY count(*) DESC LIMIT 3
SELECT dyddiad FROM derbynebau GROUP BY dyddiad ORDER BY count(*) DESC LIMIT 3
SELECT T1.enw_cyntaf , count(*) FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1
SELECT id_cwsmer , count(*) FROM derbynebau GROUP BY id_cwsmer ORDER BY count(*) DESC LIMIT 1
SELECT count(DISTINCT id_cwsmer) , dyddiad FROM derbynebau GROUP BY dyddiad
SELECT count(*) , dyddiad FROM derbynebau GROUP BY dyddiad
SELECT T1.enw_cyntaf , T1.cyfenw FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id = T2.id_cwsmer JOIN eitemau AS T3 ON T2.rhif_derbynneb = T3.derbynneb JOIN nwyddau AS T4 ON T3.eitem = T4.id WHERE T4.blas = 'Afal'
SELECT T3.enw_cyntaf FROM eitemau AS T1 JOIN nwyddau AS T2 ON T1.eitem = T2.id JOIN cwsmeriaid AS T3 ON T1.derbynneb = T3.id WHERE T2.blas = 'Afal'
SELECT id FROM nwyddau WHERE pris < (SELECT max(pris) FROM nwyddau WHERE blas = "Croissant")
SELECT id FROM nwyddau WHERE pris < (SELECT min(pris) FROM nwyddau WHERE blas = "croissant")
SELECT id FROM nwyddau WHERE bwyd = "cacen" AND pris >= (SELECT avg(pris) FROM nwyddau WHERE bwyd = "tarten")
SELECT id FROM nwyddau WHERE bwyd = "cacennau" AND pris >= (SELECT avg(pris) FROM nwyddau WHERE bwyd = "tartan")
SELECT id FROM nwyddau WHERE pris > (SELECT avg(pris) FROM nwyddau) * 2
SELECT id FROM nwyddau WHERE pris > 2 * (SELECT avg(pris) FROM nwyddau)
SELECT id , blas , bwyd FROM nwyddau ORDER BY pris
SELECT id , blas , bwyd FROM nwyddau ORDER BY pris
SELECT id , blas FROM nwyddau WHERE blas = "cacennau" ORDER BY blas
SELECT id , blas FROM nwyddau WHERE blas = "cacen" ORDER BY blas
SELECT DISTINCT T1.eitem FROM eitemau AS T1 JOIN nwyddau AS T2 ON T1.eitem = T2.id WHERE T2.blas = 'Siocled' GROUP BY T1.eitem HAVING count(*) <= 10
SELECT T1.eitem FROM eitemau AS T1 JOIN nwyddau AS T2 ON T1.eitem = T2.id WHERE T2.blas = 'Siocled' GROUP BY T1.eitem ORDER BY count(*) DESC LIMIT 1
SELECT DISTINCT blas FROM nwyddau WHERE bwyd = "Cacen" EXCEPT SELECT DISTINCT blas FROM nwyddau WHERE bwyd = "Tarten"
SELECT DISTINCT blas FROM nwyddau WHERE bwyd = "cacen" EXCEPT SELECT DISTINCT blas FROM nwyddau WHERE bwyd = "cacen" AND pris > (SELECT max(pris) FROM nwyddau WHERE bwyd = "cacen")
SELECT eitem FROM eitemau WHERE derbynneb = 1 ORDER BY trefnol LIMIT 3
SELECT eitem FROM eitemau GROUP BY eitem ORDER BY count(*) DESC LIMIT 3
SELECT id_cwsmer FROM derbynebau WHERE sum(pris) > 150 GROUP BY id_cwsmer
SELECT id_cwsmer FROM derbynebau GROUP BY id_cwsmer HAVING sum(pris) > 150
SELECT id_cwsmer FROM derbynebau GROUP BY id_cwsmer HAVING avg(pris) > 5
SELECT id_cwsmer FROM derbynebau GROUP BY id_cwsmer HAVING avg(pris) > 5
SELECT T1.dyddiad FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.derbynneb JOIN nwyddau AS T3 ON T2.eitem = T3.id WHERE T3.blas = "becws" AND T3.pris > 100
SELECT T1.dyddiad FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb = T2.derbynneb JOIN nwyddau AS T3 ON T2.eitem = T3.id WHERE T3.blas = "becws" AND T3.pris > 100
SELECT count(*) FROM gyrrwr
SELECT count(*) FROM gyrrwr
SELECT count(*) , gwneuthuriad FROM gyrrwr WHERE pwyntiau > 150 GROUP BY gwneuthuriad
SELECT gwneuthuriad , count(*) FROM gyrrwr WHERE pwyntiau > 150 GROUP BY gwneuthuriad
SELECT gwneuthuriad , avg(oedran) FROM gyrrwr GROUP BY gwneuthuriad
SELECT gwneuthuriad , avg(oedran) FROM gyrrwr GROUP BY gwneuthuriad
SELECT avg(lapiau) FROM gyrrwr WHERE oedran < 20
SELECT avg(lapiau) FROM gyrrwr WHERE oedran < 20
SELECT rheolwr , noddwr FROM tim ORDER BY perchennog_car
SELECT rheolwr , noddwr FROM tim ORDER BY perchennog_car
SELECT gwneuthuriad FROM tim GROUP BY gwneuthuriad HAVING count(*) > 1
SELECT gweithgaredd FROM tim GROUP BY gweithgaredd HAVING count(*) > 1
SELECT gwneuthuriad FROM tim WHERE perchennog_car = "Buddy Arrington"
SELECT gweithgaredd FROM tim WHERE perchennog_car = "Buddy Arrington"
SELECT max(pwyntiau) , min(pwyntiau) FROM gyrrwr
SELECT max(pwyntiau) , min(pwyntiau) FROM gyrrwr
SELECT count(*) FROM gyrrwr WHERE pwyntiau < 150
SELECT count(*) FROM gyrrwr WHERE pwyntiau < 150
SELECT gyrrwr FROM gyrrwr ORDER BY oedran ASC
SELECT gyrrwr FROM gyrrwr ORDER BY oedran ASC
SELECT gyrrwr FROM gyrrwr ORDER BY pwyntiau DESC
SELECT gyrrwr FROM gyrrwr ORDER BY pwyntiau DESC
SELECT T1.gyrrwr , T2.gwlad FROM gyrrwr AS T1 JOIN gwlad AS T2 ON T1.gwlad = T2.id_gwlad
SELECT T1.gyrrwr , T1.gwlad FROM gyrrwr AS T1 JOIN gyrrwr_tim AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr
SELECT T2.pwyntiau FROM gwlad AS T1 JOIN gyrrwr AS T2 ON T1.id_gwlad = T2.gwlad WHERE T1.prifddinas = "Dulyn" ORDER BY T2.pwyntiau DESC LIMIT 1
SELECT max(T1.pwyntiau) FROM gyrrwr AS T1 JOIN gwlad AS T2 ON T1.gwlad = T2.id_gwlad WHERE T2.prifddinas = "Dulyn"
SELECT avg(T1.oedran) FROM gyrrwr AS T1 JOIN gwlad AS T2 ON T1.gwlad = T2.id_gwlad WHERE T2.iaith_frodorol_swyddogol = "Saesneg"
SELECT avg(T1.oedran) FROM gyrrwr AS T1 JOIN gwlad AS T2 ON T1.gwlad = T2.id_gwlad WHERE T2.iaith_frodorol_swyddogol = "Saesneg"
SELECT DISTINCT T1.gwlad FROM gyrrwr AS T1 JOIN gyrrwr_tim AS T2 ON T1.id_gyrrwr = T2.id_gyrrwr WHERE T1.pwyntiau > 150
SELECT DISTINCT T1.gwlad FROM gwlad AS T1 JOIN gyrrwr AS T2 ON T1.id_gwlad = T2.gwlad WHERE T2.pwyntiau > 150
SELECT T1.prifddinas FROM gwlad AS T1 JOIN gyrrwr AS T2 ON T1.id_gwlad = T2.gwlad ORDER BY T2.pwyntiau DESC LIMIT 1
SELECT T1.prifddinas FROM gwlad AS T1 JOIN gyrrwr AS T2 ON T1.id_gwlad = T2.gwlad ORDER BY T2.pwyntiau DESC LIMIT 1
SELECT gwneuthuriad , count(*) FROM gyrrwr GROUP BY gwneuthuriad
SELECT gwneuthuriad , count(*) FROM gyrrwr GROUP BY gwneuthuriad
SELECT gwneuthuriad FROM gyrrwr GROUP BY gwneuthuriad ORDER BY count(*) DESC LIMIT 1
SELECT gwneuthuriad FROM gyrrwr GROUP BY gwneuthuriad ORDER BY count(*) DESC LIMIT 1
SELECT gwneuthuriad FROM gyrrwr GROUP BY gwneuthuriad HAVING count(*) >= 3
SELECT gwneuthuriad FROM gyrrwr GROUP BY gwneuthuriad HAVING count(*) >= 3
SELECT tim FROM tim WHERE id_tim NOT IN (SELECT id_tim FROM gyrrwr_tim)
SELECT tim FROM tim WHERE id_tim NOT IN (SELECT id_tim FROM gyrrwr_tim)
SELECT gwlad FROM gyrrwr WHERE gwneuthuriad = "Dodge" INTERSECT SELECT gwlad FROM gyrrwr WHERE gwneuthuriad = "Chevrolet"
SELECT gwlad FROM gyrrwr WHERE gwneuthuriad = "Dodge" INTERSECT SELECT gwlad FROM gyrrwr WHERE gwneuthuriad = "Chevrolet"
SELECT sum(pwyntiau) , avg(pwyntiau) FROM gyrrwr
SELECT sum(pwyntiau) , avg(pwyntiau) FROM gyrrwr
SELECT gwlad FROM gyrrwr EXCEPT SELECT gwlad FROM gyrrwr_tim
SELECT gwlad FROM gyrrwr EXCEPT SELECT gwlad FROM gyrrwr_tim
SELECT T2.rheolwr , T2.noddwr FROM gyrrwr AS T1 JOIN tim AS T2 ON T1.id_tim = T2.id_tim GROUP BY T1.id_tim ORDER BY count(*) DESC LIMIT 1
SELECT T2.rheolwr , T2.noddwr FROM gyrrwr_tim AS T1 JOIN tim AS T2 ON T1.id_tim = T2.id_tim GROUP BY T2.id_tim ORDER BY count(*) DESC LIMIT 1
SELECT T2.rheolwr , T2.perchennog_car FROM gyrrwr_tim AS T1 JOIN tim AS T2 ON T1.id_tim = T2.id_tim GROUP BY T1.id_tim HAVING count(*) >= 2
SELECT T1.reolwr , T1.perchennog_car FROM tim AS T1 JOIN gyrrwr_tim AS T2 ON T1.id_tim = T2.id_tim GROUP BY T1.id_tim HAVING count(*) >= 2
SELECT count(*) FROM sefydliad
SELECT count(*) FROM sefydliad
SELECT enw FROM sefydliad ORDER BY enw
SELECT enw FROM sefydliad ORDER BY enw
SELECT enw FROM sefydliad ORDER BY sefydlwyd
SELECT enw FROM sefydliad ORDER BY sefydlwyd
SELECT dinas , talaith FROM sefydliad
SELECT dinas , talaith FROM sefydliad
SELECT max(cofrestriad) , min(cofrestriad) FROM sefydliad
SELECT max(cofrestriad) , min(cofrestriad) FROM sefydliad
SELECT cysylltiad FROM sefydliad WHERE dinas != "Vancouver"
SELECT cysylltiad FROM sefydliad WHERE dinas != "Vancouver"
SELECT stadiwm FROM sefydliad ORDER BY capasiti DESC
SELECT stadiwm FROM sefydliad ORDER BY capasiti DESC
SELECT stadiwm FROM sefydliad ORDER BY cofrestriad DESC LIMIT 1
SELECT stadiwm FROM sefydliad ORDER BY cofrestriad DESC LIMIT 1
SELECT T1.enw , T2.llysenw FROM sefydliad AS T1 JOIN pencampwriaeth AS T2 ON T1.id_sefydliad = T2.id_sefydliad
SELECT T1.enw , T2.llysenw FROM sefydliad AS T1 JOIN pencampwriaeth AS T2 ON T1.id_sefydliad = T2.id_sefydliad
SELECT T1.llysenw FROM pencampwriaeth AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad = T2.id_sefydliad ORDER BY T2.cofrestriad LIMIT 1
SELECT T1.lysenw FROM pencampwriaeth AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad = T2.id_sefydliad ORDER BY T2.cofrestriad LIMIT 1
SELECT T1.enw FROM sefydliad AS T1 JOIN pencampwriaeth AS T2 ON T1.id_sefydliad = T2.id_sefydliad ORDER BY T2.nifer_pencampwriaethau DESC
SELECT T1.enw FROM sefydliad AS T1 JOIN pencampwriaeth AS T2 ON T1.id_sefydliad = T2.id_sefydliad ORDER BY T2.nifer_pencampwriaethau DESC
SELECT T1.enw FROM sefydliad AS T1 JOIN pencampwriaeth AS T2 ON T1.id_sefydliad = T2.id_sefydliad WHERE T2.nifer_pencampwriaethau >= 1
SELECT T1.enw FROM sefydliad AS T1 JOIN pencampwriaeth AS T2 ON T1.id_sefydliad = T2.id_sefydliad WHERE T2.nifer_pencampwriaethau >= 1
SELECT sum(nifer_pencampwriaethau) FROM pencampwriaeth AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad = T2.id_sefydliad WHERE T2.cysylltiad = 'Cyhoeddus'
SELECT sum(nifer_pencampwriaethau) FROM pencampwriaeth AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad = T2.id_sefydliad WHERE T2.cysylltiad = 'Cyhoeddus'
SELECT cysylltiad , count(*) FROM sefydliad GROUP BY cysylltiad
SELECT count(*) , cysylltiad FROM sefydliad GROUP BY cysylltiad
SELECT cysylltiad FROM sefydliad GROUP BY cysylltiad ORDER BY count(*) DESC LIMIT 1
SELECT cysylltiad FROM sefydliad GROUP BY cysylltiad ORDER BY count(*) DESC LIMIT 1
SELECT sefydlwyd FROM sefydliad GROUP BY sefydlwyd HAVING count(*) > 1
SELECT sefydlwyd , count(*) FROM sefydliad GROUP BY sefydlwyd HAVING count(*) > 1
SELECT T1.lysenw FROM pencampwriaeth AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad = T2.id_sefydliad ORDER BY T2.capasiti DESC
SELECT T1.llysenw FROM pencampwriaeth AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad = T2.id_sefydliad ORDER BY T2.capasiti DESC
SELECT sum(cofrestriad) FROM sefydliad WHERE dinas = "Vancouver" OR dinas = "Calgary"
SELECT cofrestriad FROM sefydliad WHERE dinas = "Vancouver" OR dinas = "Calgary"
SELECT DISTINCT talaith FROM sefydliad WHERE sefydlwyd < 1920 INTERSECT SELECT DISTINCT talaith FROM sefydliad WHERE sefydlwyd > 1950
SELECT DISTINCT talaith FROM sefydliad WHERE sefydlwyd < 1920 INTERSECT SELECT DISTINCT talaith FROM sefydliad WHERE sefydlwyd > 1950
SELECT count(DISTINCT talaith) FROM sefydliad
SELECT count(DISTINCT talaith) FROM sefydliad
SELECT * FROM warysau
SELECT * FROM warysau
SELECT DISTINCT T1.cynnwys FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = "Efrog Newydd"
SELECT DISTINCT T1.cynnwys FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = "Efrog Newydd"
SELECT cynnwys FROM bocsys WHERE gwerth > 150
SELECT cynnwys FROM bocsys WHERE gwerth > 150
SELECT T1.cod , avg(T1.gwerth) FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod GROUP BY T1.cod
SELECT T1.cynnwys , avg(gwerth) FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod GROUP BY T1.warws
SELECT avg(gwerth) , sum(gwerth) FROM bocsys
SELECT avg(gwerth) , sum(gwerth) FROM bocsys
SELECT avg(capasiti) , sum(capasiti) FROM warysau
SELECT avg(capasiti) , sum(capasiti) FROM warysau
SELECT avg(gwerth) , max(gwerth) , cynwys FROM bocsys GROUP BY cynwys
SELECT avg(gwerth) , max(gwerth) , cynnwys FROM bocsys GROUP BY cynnwys
SELECT cynwys FROM bocsys GROUP BY cynwys ORDER BY sum(gwerth) DESC LIMIT 1
SELECT cynwys FROM bocsys ORDER BY gwerth DESC LIMIT 1
SELECT avg(gwerth) FROM bocsys
SELECT avg(gwerth) FROM bocsys
SELECT DISTINCT cynnwys FROM bocsys
SELECT DISTINCT cynnwys FROM bocsys
SELECT count(DISTINCT cynnwys) FROM bocsys
SELECT count(DISTINCT cynnwys) FROM bocsys
SELECT DISTINCT lleoliad FROM warysau
SELECT DISTINCT lleoliad FROM warysau
SELECT T1.cod FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = "Chicago" OR T2.lleoliad = "Efrog Newydd"
SELECT T1.cod FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = "Chicago" OR T2.lleoliad = "Efrog Newydd"
SELECT sum(gwerth) FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = "Chicago" OR T2.lleoliad = "Efrog Newydd"
SELECT sum(gwerth) FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = "Chicago" OR T2.lleoliad = "Efrog Newydd"
SELECT T1.cynnwys FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = "Chicago" INTERSECT SELECT T1.cynnwys FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = "Efrog Newydd"
SELECT cynnwys FROM bocsys WHERE warws = (SELECT cod FROM warysau WHERE lleoliad = "Chicago") INTERSECT SELECT cynnwys FROM bocsys WHERE warws = (SELECT cod FROM warysau WHERE lleoliad = "Efrog Newydd")
SELECT cynnwys FROM bocsys EXCEPT SELECT T1.cynnwys FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = "Efrog Newydd"
SELECT T1.cynnwys FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = "Efrog Newydd"
SELECT T1.lleoliad FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T2.cynnwys = 'Cerrig' EXCEPT SELECT T1.lleoliad FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T2.cynnwys = 'Siswrn'
SELECT T1.lleoliad FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T2.cynnwys = 'Cerrig' EXCEPT SELECT T1.lleoliad FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T2.cynnwys = 'Siswrn'
SELECT T1.lleoliad FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T2.cynnwys = 'Cerrig' OR T2.cynnwys = 'Siswrn'
SELECT DISTINCT T1.lleoliad FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T2.cynnwys = 'Cerrig' OR T2.cynnwys = 'Siswrn'
SELECT T1.lleoliad FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T2.cynnwys = 'Cerrig' INTERSECT SELECT T1.lleoliad FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T2.cynnwys = 'Siswrn'
SELECT DISTINCT T1.lleoliad FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T2.cynnwys = 'Cerrig' INTERSECT SELECT DISTINCT T1.lleoliad FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T2.cynnwys = 'Siswrn'
SELECT cod , cynnwys FROM bocsys ORDER BY gwerth
SELECT cod , cynnwys FROM bocsys ORDER BY gwerth
SELECT cod , cynnwys FROM bocsys ORDER BY gwerth LIMIT 1
SELECT cod , cynnwys FROM bocsys ORDER BY gwerth LIMIT 1
SELECT DISTINCT cynnwys FROM bocsys WHERE gwerth > (SELECT avg(gwerth) FROM bocsys)
SELECT DISTINCT cynnwys FROM bocsys WHERE gwerth > (SELECT avg(gwerth) FROM bocsys)
SELECT DISTINCT cynnwys FROM bocsys ORDER BY cynnwys
SELECT DISTINCT cynnwys FROM bocsys ORDER BY cynnwys
SELECT cod FROM bocsys WHERE gwerth > (SELECT max(gwerth) FROM bocsys WHERE cynnwys = 'Cerrig')
SELECT cod FROM bocsys WHERE gwerth > (SELECT max(gwerth) FROM bocsys WHERE cynnwys = 'Cerrig')
SELECT cod , cynwys FROM bocsys WHERE gwerth > (SELECT max(gwerth) FROM bocsys WHERE cynwys = 'Sisnr')
SELECT cod , cynwys FROM bocsys WHERE gwerth > (SELECT max(gwerth) FROM bocsys WHERE cynwys = 'Siswrn')
SELECT sum(t2.gwerth) FROM warysau AS t1 JOIN bocsys AS t2 ON t1.cod = t2.warws WHERE t1.capasiti = (SELECT max(capasiti) FROM warysau)
SELECT sum(t2.gwerth) FROM warysau AS t1 JOIN bocsys AS t2 ON t1.cod = t2.warws ORDER BY t1.capasiti DESC LIMIT 1
SELECT T1.cod , avg(T2.gwerth) FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws GROUP BY T1.cod HAVING avg(T2.gwerth) > 150
SELECT T1.cod FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod GROUP BY T1.cod HAVING avg(T1.gwerth) > 150
SELECT sum(gwerth) , count(*) , cynnwys FROM bocsys GROUP BY cynnwys
SELECT sum(gwerth) , count(*) FROM bocsys GROUP BY cynnwys
SELECT sum(capasiti) , avg(capasiti) , max(capasiti) , lleoliad FROM warysau GROUP BY lleoliad
SELECT sum(capasiti) , avg(capasiti) , max(capasiti) , lleoliad FROM warysau GROUP BY lleoliad
SELECT sum(capasiti) FROM warysau
SELECT sum(capasiti) FROM warysau
SELECT max(gwerth) , T1.lleoliad FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws GROUP BY T1.lleoliad
SELECT T1.lleoliad , max(T2.gwerth) FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws GROUP BY T1.lleoliad
SELECT T1.cod , count(*) FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws GROUP BY T1.cod
SELECT count(*) , warws FROM bocsys GROUP BY warws
SELECT count(DISTINCT T1.lleoliad) FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T1.cynnwys = 'Cerrig'
SELECT count(DISTINCT T1.warws) FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T1.cynnwys = 'Cerrig'
SELECT T1.cod , T2.lleoliad FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod
SELECT T1.cod , T2.lleoliad FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod
SELECT T1.cod FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = "Chicago"
SELECT T1.cod FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T2.lleoliad = "Chicago"
SELECT count(*) , warws FROM bocsys GROUP BY warws
SELECT count(*) , warws FROM bocsys GROUP BY warws
SELECT count(DISTINCT cynnwys) , warws FROM bocsys GROUP BY warws
SELECT count(DISTINCT cynnwys) FROM bocsys
SELECT cod FROM warysau WHERE capasiti > 100
SELECT T1.cod FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws = T2.cod WHERE T1.gwerth > T2.capasiti
SELECT sum(gwerth) FROM bocsys WHERE warws NOT IN (SELECT cod FROM warysau WHERE lleoliad = "Chicago")
SELECT sum(gwerth) FROM bocsys WHERE warws NOT IN (SELECT T1.cod FROM warysau AS T1 JOIN bocsys AS T2 ON T1.cod = T2.warws WHERE T1.lleoliad = "Chicago")
SELECT enw_prifysgol , dinas , talaith FROM prifysgol ORDER BY enw_prifysgol
SELECT enw_prifysgol , dinas , talaith FROM prifysgol ORDER BY enw_prifysgol
SELECT count(*) FROM prifysgol WHERE talaith = "Illinois" OR talaith = "Ohio"
SELECT count(*) FROM prifysgol WHERE talaith = "Illinois" OR talaith = "Ohio"
SELECT max(cofrestriad) , avg(cofrestriad) , min(cofrestriad) FROM prifysgol
SELECT max(cofrestriad) , avg(cofrestriad) , min(cofrestriad) FROM prifysgol
SELECT enw_tim FROM prifysgol WHERE cofrestriad > (SELECT avg(cofrestriad) FROM prifysgol)
SELECT enw_tim FROM prifysgol WHERE cofrestriad > (SELECT avg(cofrestriad) FROM prifysgol)
SELECT cynhadledd_gartref FROM prifysgol
SELECT DISTINCT cynhadledd_gartref FROM prifysgol
SELECT cynhadledd_gartref , count(*) FROM prifysgol GROUP BY cynhadledd_gartref
SELECT count(*) , cynhadledd_gartref FROM prifysgol GROUP BY cynhadledd_gartref
SELECT talaith FROM prifysgol GROUP BY talaith ORDER BY count(*) DESC LIMIT 1
SELECT talaith FROM prifysgol GROUP BY talaith ORDER BY count(*) DESC LIMIT 1
SELECT cynhadledd_gartref FROM prifysgol WHERE cofrestriad > 2000
SELECT cynhadledd_gartref FROM prifysgol GROUP BY cynhadledd_gartref HAVING avg(cofrestriad) > 2000
SELECT cynhadledd_gartref FROM prifysgol ORDER BY cofrestriad LIMIT 1
SELECT cynhadledd_gartref FROM prifysgol ORDER BY cofrestriad ASC LIMIT 1
SELECT enw_prif_bwnc , cod_prif_bwnc FROM prif_bwnc ORDER BY cod_prif_bwnc
SELECT enw_prif_bwnc , cod_prif_bwnc FROM prif_bwnc ORDER BY cod_prif_bwnc
SELECT T2.enw_prif_bwnc , T1.safle FROM safle_prif_bwnc AS T1 JOIN prif_bwnc AS T2 ON T1.id_prif_bwnc = T2.id_prif_bwnc JOIN prifysgol AS T3 ON T1.id_prifysgol = T3.id_prifysgol WHERE T3.enw_prifysgol = "Augustana College"
SELECT T1.safle , T2.enw_prif_bwnc FROM safle_prif_bwnc AS T1 JOIN prif_bwnc AS T2 ON T1.id_prif_bwnc = T2.id_prif_bwnc JOIN prifysgol AS T3 ON T1.id_prifysgol = T3.id_prifysgol WHERE T3.enw_prifysgol = "Augustana College"
SELECT T1.enw_prifysgol , T1.dinas , T1.talaith FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol JOIN prif_bwnc AS T3 ON T2.id_prif_bwnc = T3.id_prif_bwnc WHERE T3.enw_prif_bwnc = "Cyfrifeg" AND T2.safle = 1
SELECT T1.enw_prifysgol , T1.dinas , T1.talaith FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol JOIN prif_bwnc AS T3 ON T2.id_prif_bwnc = T3.id_prif_bwnc WHERE T3.enw_prif_bwnc = "Cyfrifeg" AND T2.safle = 1
SELECT t1.enw_prifysgol FROM prifysgol AS t1 JOIN safle_prif_bwnc AS t2 ON t1.id_prifysgol = t2.id_prifysgol WHERE t2.safle = 1 GROUP BY t1.id_prifysgol ORDER BY count(*) DESC LIMIT 1
SELECT t1.enw_prifysgol FROM prifysgol AS t1 JOIN safle_prif_bwnc AS t2 ON t1.id_prifysgol = t2.id_prifysgol WHERE t2.safle = 1 GROUP BY t1.id_prifysgol ORDER BY count(*) DESC LIMIT 1
SELECT enw_prifysgol FROM prifysgol WHERE id_prifysgol NOT IN (SELECT id_prifysgol FROM safle_prif_bwnc WHERE safle = 1)
SELECT enw_prifysgol FROM prifysgol WHERE id_prifysgol NOT IN (SELECT id_prifysgol FROM safle_prif_bwnc WHERE safle = 1)
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol JOIN prif_bwnc AS T3 ON T2.id_prif_bwnc = T3.id_prif_bwnc WHERE T3.enw_prif_bwnc = "Cyfrifeg" INTERSECT SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol JOIN prif_bwnc AS T3 ON T2.id_prif_bwnc = T3.id_prif_bwnc WHERE T3.enw_prif_bwnc = "Addysg Drefol"
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol JOIN prif_bwnc AS T3 ON T2.id_prif_bwnc = T3.id_prif_bwnc WHERE T3.enw_prif_bwnc = "Cyfrifeg" INTERSECT SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol JOIN prif_bwnc AS T3 ON T2.id_prif_bwnc = T3.id_prif_bwnc WHERE T3.enw_prif_bwnc = "Addysg Drefol"
SELECT T1.enw_prifysgol , T2.safle FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T1.talaith = "Wisconsin"
SELECT T1.enw_prifysgol , T2.safle FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T1.talaith = "Wisconsin"
SELECT t1.enw_prifysgol FROM prifysgol AS t1 JOIN safle_cyffredinol AS t2 ON t1.id_prifysgol = t2.id_prifysgol ORDER BY t2.pwynt_ymchwil DESC LIMIT 1
SELECT t1.enw_prifysgol FROM prifysgol AS t1 JOIN safle_cyffredinol AS t2 ON t1.id_prifysgol = t2.id_prifysgol ORDER BY t2.pwynt_ymchwil DESC LIMIT 1
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol = T2.id_prifysgol ORDER BY T2.pwynt_enw_da
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol = T2.id_prifysgol ORDER BY T2.pwynt_enw_da DESC
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol JOIN prif_bwnc AS T3 ON T2.id_prif_bwnc = T3.id_prif_bwnc WHERE T3.enw_prif_bwnc = "Cyfrifeg" AND T2.safle >= 3
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_prif_bwnc AS T2 ON T1.id_prifysgol = T2.id_prifysgol JOIN prif_bwnc AS T3 ON T2.id_prif_bwnc = T3.id_prif_bwnc WHERE T3.enw_prif_bwnc = "Cyfrifeg" AND T2.safle >= 3
SELECT sum(T1.cofrestriad) FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.cyfanswm <= 5
SELECT sum(T1.cofrestriad) FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol = T2.id_prifysgol WHERE T2.safle <= 5
SELECT T1.enw_prifysgol , T1.pwynt_dyfynnu FROM safle_cyffredinol AS T1 JOIN prifysgol AS T2 ON T1.id_prifysgol = T2.id_prifysgol ORDER BY T1.pwynt_enw_da DESC LIMIT 3
SELECT T1.enw_prifysgol , T2.pwynt_dyfynnu FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol = T2.id_prifysgol ORDER BY T2.pwynt_enw_da DESC LIMIT 3
SELECT talaith FROM prifysgol WHERE cofrestriad < 3000 GROUP BY talaith HAVING count(*) > 2
SELECT talaith FROM prifysgol WHERE cofrestriad < 3000 GROUP BY talaith HAVING count(*) > 2
SELECT teitl FROM ffilmiau WHERE gradd = "N/A"
SELECT teitl FROM ffilmiau WHERE gradd = "N/A"
SELECT teitl FROM ffilmiau WHERE gradd = 'G'
SELECT teitl FROM ffilmiau WHERE gradd = 'G'
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = "Odeon"
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = "Odeon"
SELECT T1.enw , T2.teitl FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod
SELECT T1.enw , T2.teitl FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod
SELECT count(*) FROM ffilmiau WHERE gradd = 'G'
SELECT count(*) FROM ffilmiau WHERE gradd = 'G'
SELECT count(DISTINCT ffilm) FROM sinemau
SELECT count(DISTINCT ffilm) FROM sinemau
SELECT count(DISTINCT ffilm) FROM sinemau
SELECT count(DISTINCT cod) FROM ffilmiau
SELECT count(DISTINCT enw) FROM sinemau
SELECT count(DISTINCT enw) FROM sinemau
SELECT gradd FROM ffilmiau WHERE teitl LIKE "%Dinesydd%"
SELECT T1.gradd FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw LIKE '%Dinesydd%'
SELECT T2.enw FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T1.gradd = 'G' OR T1.gradd = 'PG'
SELECT T2.enw FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T1.gradd = 'G' OR T1.gradd = 'PG'
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = "Odeon" OR T2.enw = "Imperial"
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = "Odeon" OR T2.enw = "Imperial"
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = "Odeon" INTERSECT SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = "Imperial"
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = "Odeon" INTERSECT SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = "Imperial"
SELECT DISTINCT teitl FROM ffilmiau EXCEPT SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw = "Odeon"
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T2.enw != "Odeon"
SELECT teitl FROM ffilmiau ORDER BY teitl
SELECT teitl FROM ffilmiau ORDER BY teitl
SELECT teitl FROM ffilmiau ORDER BY gradd
SELECT teitl FROM ffilmiau ORDER BY gradd
SELECT T1.enw FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod GROUP BY T1.enw ORDER BY count(*) DESC LIMIT 1
SELECT enw FROM sinemau GROUP BY enw ORDER BY count(*) DESC LIMIT 1
SELECT T2.teitl FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod GROUP BY T1.ffilm ORDER BY count(*) DESC LIMIT 1
SELECT T2.teitl FROM sinemau AS T1 JOIN ffilmiau AS T2 ON T1.ffilm = T2.cod GROUP BY T1.ffilm ORDER BY count(*) DESC LIMIT 1
SELECT count(*) , gradd FROM ffilmiau GROUP BY gradd
SELECT count(*) , gradd FROM ffilmiau GROUP BY gradd
SELECT count(*) FROM ffilmiau WHERE gradd != "null"
SELECT count(*) FROM ffilmiau WHERE gradd != "null"
SELECT enw FROM sinemau GROUP BY enw HAVING count(*) >= 1
SELECT enw FROM sinemau GROUP BY enw HAVING count(*) >= 1
SELECT enw FROM sinemau EXCEPT SELECT T1.enw FROM sinemau AS T1 JOIN ffilmau AS T2 ON T1.ffilm = T2.cod
SELECT enw FROM sinemau WHERE cod NOT IN (SELECT cod FROM sinemau)
SELECT T2.enw FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T1.gradd = 'G'
SELECT T2.enw FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm WHERE T1.gradd = 'G'
SELECT teitl FROM ffilmiau
SELECT teitl FROM ffilmiau
SELECT DISTINCT gradd FROM ffilmiau
SELECT DISTINCT gradd FROM ffilmiau
SELECT * FROM ffilmiau WHERE gradd = "heb ei graddio"
SELECT * FROM ffilmiau WHERE gradd = "heb eu graddio"
SELECT teitl FROM ffilmiau EXCEPT SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod = T2.ffilm
SELECT teitl FROM ffilmiau WHERE cod NOT IN (SELECT ffilm FROM sinemau)
SELECT T1.enw FROM cleient AS T1 JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.derbynnydd WHERE T2.cynnwys = "trydan"
SELECT T1.enw FROM cleient AS T1 JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.derbynnydd WHERE T2.cynnwys = "trydan"
SELECT sum(T1.pwysau) FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr = T2.rhif_cyfrif WHERE T2.enw = "Leo Wong"
SELECT sum(T1.pwysau) FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr = T2.rhif_cyfrif WHERE T2.enw = "Leo Wong"
SELECT swydd FROM gweithiwr WHERE enw = "Amy Wong"
SELECT swydd FROM gweithiwr WHERE enw = "Amy Wong"
SELECT cyflog , swydd FROM gweithiwr WHERE enw = "Turanga Leela"
SELECT cyflog , swydd FROM gweithiwr WHERE enw = "Turanga Leela"
SELECT avg(cyflog) FROM gweithiwr WHERE swydd = 'intern'
SELECT avg(cyflog) FROM gweithiwr WHERE swydd = 'intern'
SELECT T2.lefel FROM gweithiwr AS T1 JOIN a_chliriad AS T2 ON T1.id_gweithiwr = T2.gweithiwr WHERE T1.swydd = "Meddyg"
SELECT T2.lefel FROM gweithiwr AS T1 JOIN a_chliriad AS T2 ON T1.id_gweithiwr = T2.gweithiwr WHERE T1.swydd = 'Meddyg'
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr = T2.rhif_cyfrif WHERE T2.enw = "Leo Wong"
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr = T2.rhif_cyfrif WHERE T2.enw = "Leo Wong"
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN cleient AS T2 ON T1.derbynnydd = T2.rhif_cyfrif WHERE T2.enw = "Leo Wong"
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN cleient AS T2 ON T1.derbynnydd = T2.rhif_cyfrif WHERE T2.enw = "Leo Wong"
SELECT DISTINCT T1.cynnwys FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr = T2.rhif_cyfrif JOIN cleient AS T3 ON T1.derbynnydd = T3.rhif_cyfrif WHERE T2.enw = "Leo Wong" OR T3.enw = "Leo Wong"
SELECT DISTINCT T1.rhif_pecyn FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr = T2.rhif_cyfrif JOIN pecyn AS T3 JOIN cleient AS T4 ON T3.derbynnydd = T4.rhif_cyfrif WHERE T2.enw = "Leo Wong" OR T4.enw = "Leo Wong"
SELECT count(*) FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr = T2.rhif_cyfrif JOIN cleient AS T3 ON T1.derbynnydd = T3.rhif_cyfrif WHERE T2.enw = "Ogden Wernstrom" AND T3.enw = "Leo Wong"
SELECT count(*) FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr = T2.rhif_cyfrif JOIN cleient AS T3 ON T1.derbynnydd = T3.rhif_cyfrif WHERE T2.enw = "Ogden Wernstrom" AND T3.enw = "Leo Wong"
SELECT T1.cynnwys FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr = T2.rhif_cyfrif WHERE T2.enw = "John Zoidfarb"
SELECT T2.cynnwys FROM cleient AS T1 JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.anfonwr WHERE T1.enw = "John Zoidfarb"
SELECT T1.rhif_pecyn , T1.pwysau FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr = T2.rhif_cyfrif WHERE T2.enw LIKE "%John%"
SELECT T1.rhif_pecyn , T1.pwysau FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr = T2.rhif_cyfrif WHERE T2.enw = "John"
SELECT rhif_pecyn , pwysau FROM pecyn ORDER BY pwysau ASC LIMIT 3
SELECT rhif_pecyn , pwysau FROM pecyn ORDER BY pwysau ASC LIMIT 3
SELECT T1.enw , count(*) FROM cleient AS T1 JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.anfonwr GROUP BY T2.anfonwr ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw , count(*) FROM cleient AS T1 JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.anfonwr GROUP BY T2.anfonwr ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw , count(*) FROM cleient AS T1 JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.derbynnydd GROUP BY T1.enw ORDER BY count(*) ASC LIMIT 1
SELECT min(T1.rhif_pecyn) FROM pecyn AS T1 JOIN cleient AS T2 ON T1.derbynnydd = T2.rhif_cyfrif WHERE T2.enw = "can bwy"
SELECT T1.enw FROM cleient AS T1 JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.anfonwr GROUP BY T2.anfonwr HAVING count(*) > 1
SELECT T1.enw FROM cleient AS T1 JOIN pecyn AS T2 ON T1.rhif_cyfrif = T2.anfonwr GROUP BY T2.anfonwr HAVING count(*) > 1
SELECT cyfesurynnau FROM planed WHERE enw = "Mars"
SELECT cyfesurynnau FROM planed WHERE enw = "Mars"
SELECT enw , cyfesurynnau FROM planed ORDER BY enw
SELECT enw , cyfesurynnau FROM planed ORDER BY enw
SELECT id_llwyth FROM llwyth WHERE rheolwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = "Phillip J. Fry")
SELECT id_llwyth FROM llwyth WHERE rheolwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = "Phillip J Fry")
SELECT dyddiad FROM llwyth
SELECT dyddiad FROM llwyth
SELECT T1.id_llwyth FROM llwyth AS T1 JOIN planed AS T2 ON T1.planed = T2.id_planed WHERE T2.enw = "Mars"
SELECT T1.id_llwyth FROM llwyth AS T1 JOIN planed AS T2 ON T1.planed = T2.id_planed WHERE T2.enw = "Mars"
SELECT T1.id_llwyth FROM llwyth AS T1 JOIN planed AS T2 ON T1.planed = T2.id_planed JOIN gweithiwr AS T3 ON T1.rheolwr = T3.id_gweithiwr WHERE T2.enw = "Mars" AND T3.enw = "Turanga Leela"
SELECT T1.id_llwyth FROM llwyth AS T1 JOIN planed AS T2 ON T1.planed = T2.id_planed JOIN gweithiwr AS T3 ON T1.rheolwr = T3.id_gweithiwr WHERE T2.enw = "Mars" AND T3.enw = "Turanga Leela"
SELECT id_llwyth FROM llwyth WHERE planed = (SELECT id_planed FROM planed WHERE enw = "Mars") UNION SELECT id_llwyth FROM llwyth WHERE rheolwr = (SELECT id_gweithiwr FROM gweithiwr WHERE enw = "Turanga Leela")
SELECT T1.id_llwyth FROM llwyth AS T1 JOIN planed AS T2 ON T1.planed = T2.id_planed JOIN gweithiwr AS T3 ON T1.rheolwr = T3.id_gweithiwr WHERE T2.enw = "Mars" AND T3.enw = "Turanga Leela"
SELECT T1.enw , count(*) FROM planed AS T1 JOIN llwyth AS T2 ON T1.id_planed = T2.planed GROUP BY T1.id_planed
SELECT count(*) , T1.enw FROM planed AS T1 JOIN llwyth AS T2 ON T1.id_planed = T2.planed GROUP BY T1.enw
SELECT T1.enw FROM planed AS T1 JOIN llwyth AS T2 ON T1.id_planed = T2.planed GROUP BY T1.id_planed ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw FROM planed AS T1 JOIN llwyth AS T2 ON T1.id_planed = T2.planed GROUP BY T1.id_planed ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw , count(*) FROM gweithiwr AS T1 JOIN llwyth AS T2 ON T1.id_gweithiwr = T2.rheolwr GROUP BY T2.rheolwr
SELECT count(*) , T1.enw FROM gweithiwr AS T1 JOIN llwyth AS T2 ON T1.id_gweithiwr = T2.rheolwr GROUP BY T1.enw
SELECT sum(T1.pwysau) FROM pecyn AS T1 JOIN llwyth AS T2 ON T1.llwyth = T2.id_llwyth JOIN planed AS T3 ON T2.planed = T3.id_planed WHERE T3.enw = "Mars"
SELECT sum(T2.pwysau) FROM planed AS T1 JOIN pecyn AS T2 ON T1.id_planed = T2.llwyth WHERE T1.enw = "Mars"
SELECT T1.enw , sum(T3.pwysau) FROM planed AS T1 JOIN llwyth AS T2 ON T1.id_planed = T2.planed JOIN pecyn AS T3 ON T2.id_llwyth = T3.llwyth GROUP BY T1.enw
SELECT T1.enw , sum(T3.pwysau) FROM planed AS T1 JOIN llwyth AS T2 ON T1.id_planed = T2.planed JOIN pecyn AS T3 ON T2.id_llwyth = T3.llwyth GROUP BY T1.id_planed
SELECT T1.enw FROM planed AS T1 JOIN llwyth AS T2 ON T1.id_planed = T2.planed GROUP BY T1.id_planed HAVING sum(T2.cyfesurynnau) > 30
SELECT T1.enw FROM planed AS T1 JOIN llwyth AS T2 ON T1.id_planed = T2.planed JOIN pecyn AS T3 ON T2.id_llwyth = T3.llwyth GROUP BY T1.id_planed HAVING sum(T3.pwysau) > 30
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN llwyth AS T2 ON T1.llwyth = T2.id_llwyth JOIN planed AS T3 ON T2.planed = T3.id_planed JOIN cleient AS T4 ON T1.anfonwr = T4.rhif_cyfrif WHERE T3.enw = "Omicron Persei 8" AND T4.enw = "Zapp Brannigan"
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN llwyth AS T2 ON T1.llwyth = T2.id_llwyth JOIN cleient AS T3 ON T1.anfonwr = T3.rhif_cyfrif JOIN planed AS T4 ON T2.planed = T4.id_planed WHERE T3.enw = "Zapp Brannigan" AND T4.enw = "Omicron Persei 8"
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN llwyth AS T2 ON T1.llwyth = T2.id_llwyth JOIN planed AS T3 ON T2.planed = T3.id_planed JOIN cleient AS T4 ON T1.anfonwr = T4.rhif_cyfrif WHERE T3.enw = "Omicron Persei 8" OR T4.enw = "Zapp Brannigan"
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN llwyth AS T2 ON T1.llwyth = T2.id_llwyth JOIN planed AS T3 ON T2.planed = T3.id_planed JOIN cleient AS T4 ON T1.anfonwr = T4.rhif_cyfrif WHERE T3.enw = "Omicron Persei 8" OR T4.enw = "Zapp Brannigan"
SELECT rhif_pecyn , pwysau FROM pecyn WHERE pwysau BETWEEN 10 AND 30
SELECT rhif_pecyn , pwysau FROM pecyn WHERE pwysau BETWEEN 10 AND 30
SELECT enw FROM gweithiwr EXCEPT SELECT T1.enw FROM gweithiwr AS T1 JOIN a_chliriad AS T2 ON T1.id_gweithiwr = T2.gweithiwr JOIN planed AS T3 ON T3.id_planed = T2.planed WHERE T3.enw = "Mars"
SELECT enw FROM gweithiwr EXCEPT SELECT T1.enw FROM gweithiwr AS T1 JOIN a_chliriad AS T2 ON T1.id_gweithiwr = T2.gweithiwr JOIN planed AS T3 ON T3.id_planed = T2.planed WHERE T3.enw = "Mars"
SELECT T1.enw FROM gweithiwr AS T1 JOIN a_chliriad AS T2 ON T1.id_gweithiwr = T2.gweithiwr JOIN planed AS T3 ON T3.id_planed = T2.planed WHERE T3.enw = "Omega III"
SELECT T2.enw FROM a_chliriad AS T1 JOIN gweithiwr AS T2 ON T1.gweithiwr = T2.id_gweithiwr JOIN planed AS T3 ON T3.id_planed = T1.planed WHERE T3.enw = "Omega III"
SELECT T1.enw FROM planed AS T1 JOIN a_chliriad AS T2 ON T1.id_planed = T2.planed GROUP BY T1.id_planed HAVING count(*) = 1
SELECT T1.enw FROM planed AS T1 JOIN a_chliriad AS T2 ON T1.id_planed = T2.planed GROUP BY T1.id_planed HAVING count(*) = 1
SELECT enw FROM gweithiwr WHERE cyflog BETWEEN 5000 AND 10000
SELECT enw FROM gweithiwr WHERE cyflog BETWEEN 5000 AND 10000
SELECT enw FROM gweithiwr WHERE cyflog > (SELECT avg(cyflog) FROM gweithiwr) OR cyflog > 5000
SELECT enw FROM gweithiwr WHERE cyflog > (SELECT avg(cyflog) FROM gweithiwr) OR cyflog > 5000
SELECT count(*) FROM gweithiwr WHERE id_gweithiwr NOT IN (SELECT gweithiwr FROM a_chliriad AS T1 JOIN planed AS T2 ON T1.planed = T2.id_planed WHERE T2.enw = "Mars")
SELECT count(*) FROM gweithiwr WHERE id_gweithiwr NOT IN (SELECT gweithiwr FROM a_chliriad AS T1 JOIN planed AS T2 ON T1.planed = T2.id_planed WHERE T2.enw = "Mars")
SELECT count(*) FROM gem
SELECT count(*) FROM gem
SELECT teitl , datblygwyr FROM gem ORDER BY unedau_a_werthwyd_mewn_miliynau DESC
SELECT teitl , datblygwyr FROM gem ORDER BY unedau_a_werthwyd_mewn_miliynau ASC
SELECT avg(unedau_a_werthwyd_mewn_miliynau) FROM gem WHERE datblygwyr != 'Nintendo'
SELECT avg(unedau_a_werthwyd_mewn_miliynau) FROM gem WHERE datblygwyr != 'Nintendo'
SELECT enw_platfform , ardal_farchnad FROM platfform
SELECT enw_platfform , ardal_farchnad FROM platfform
SELECT enw_platfform , id_platfform FROM platfform WHERE safle_lawrlwytho = 1
SELECT enw_platfform , id_platfform FROM platfform WHERE safle_lawrlwytho = 1
SELECT max(safler_flwyddyn) , min(safler_flwyddyn) FROM chwaraewr
SELECT max(safler_flwyddyn) , min(safler_flwyddyn) FROM chwaraewr
SELECT count(*) FROM chwaraewr WHERE safler_flwyddyn < 3
SELECT count(*) FROM chwaraewr WHERE safler_flwyddyn >= 3
SELECT enw_chwaraewr FROM chwaraewr ORDER BY enw_chwaraewr
SELECT enw_chwaraewr FROM chwaraewr ORDER BY enw_chwaraewr
SELECT enw_chwaraewr , coleg FROM chwaraewr ORDER BY safler_flwyddyn DESC
SELECT enw_chwaraewr , coleg FROM chwaraewr ORDER BY safler_flwyddyn DESC
SELECT T1.enw_chwaraewr , T1.safle FROM chwaraewr AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_chwaraewr = T2.id_chwaraewr JOIN gem AS T3 ON T2.id_gem = T3.id_gem WHERE T3.teitl = "Byd Super Mario"
SELECT T1.enw_chwaraewr , T1.safle FROM chwaraewr AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_chwaraewr = T2.id_chwaraewr JOIN gem AS T3 ON T2.id_gem = T3.id_gem WHERE T3.teitl = "Byd Super Mario"
SELECT DISTINCT T1.datblygwyr FROM gem AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_gem = T2.id_gem JOIN chwaraewr AS T3 ON T2.id_chwaraewr = T3.id_chwaraewr WHERE T3.coleg = "Auburn"
SELECT DISTINCT T1.datblygwyr FROM gem AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_gem = T2.id_gem JOIN chwaraewr AS T3 ON T2.id_chwaraewr = T3.id_chwaraewr WHERE T3.coleg = "Auburn"
SELECT avg(T1.unedau_a_werthwyd_mewn_miliynau) FROM gem AS T1 JOIN chwaraewr AS T2 ON T1.id_gem = T3.id_gem JOIN chwaraewr_gem AS T3 ON T3.id_gem = T1.id_gem WHERE T2.safle = "Gard"
SELECT avg(T1.unedau_a_werthwyd_mewn_miliynau) FROM gem AS T1 JOIN chwaraewr AS T2 ON T1.id_gem = T3.id_gem JOIN chwaraewr_gem AS T3 ON T1.id_gem = T3.id_gem WHERE T2.safle = "Gard"
SELECT T1.teitl , T2.enw_platfform FROM gem AS T1 JOIN platfform AS T2 ON T1.id_platfform = T2.id_platfform
SELECT T1.teitl , T2.enw_platfform FROM gem AS T1 JOIN platfform AS T2 ON T1.id_platfform = T2.id_platfform
SELECT T1.teitl FROM gem AS T1 JOIN platfform AS T2 ON T1.id_platfform = T2.id_platfform WHERE T2.ardal_farchnad = "Asia" OR T2.ardal_farchnad = "USA"
SELECT T1.teitl FROM gem AS T1 JOIN platfform AS T2 ON T1.id_platfform = T2.id_platfform WHERE T2.ardal_farchnad = "Asia" OR T2.ardal_farchnad = "USA"
SELECT masnachfraint , count(*) FROM gem GROUP BY masnachfraint
SELECT masnachfraint , count(*) FROM gem GROUP BY masnachfraint
SELECT masnachfraint FROM gem GROUP BY masnachfraint ORDER BY count(*) DESC LIMIT 1
SELECT masnachfraint FROM gem GROUP BY masnachfraint ORDER BY count(*) DESC LIMIT 1
SELECT masnachfraint FROM gem GROUP BY masnachfraint HAVING count(*) >= 2
SELECT masnachfraint FROM gem GROUP BY masnachfraint HAVING count(*) >= 2
SELECT enw_chwaraewr FROM chwaraewr WHERE id_chwaraewr NOT IN (SELECT id_chwaraewr FROM chwaraewr_gem)
SELECT enw_chwaraewr FROM chwaraewr WHERE id_chwaraewr NOT IN (SELECT id_chwaraewr FROM chwaraewr_gem)
SELECT T3.teitl FROM chwareawr AS T1 JOIN chwareawr_gem AS T2 ON T1.id_chwaraewr = T2.id_chwaraewr JOIN gem AS T3 ON T2.id_gem = T3.id_gem WHERE T1.coleg = "Oklahoma" INTERSECT SELECT T3.teitl FROM chwareawr AS T1 JOIN chwareawr_gem AS T2 ON T1.id_chwaraewr = T2.id_chwaraewr JOIN gem AS T3 ON T2.id_gem = T3.id_gem WHERE T1.coleg = "Auburn"
SELECT T1.teitl FROM gem AS T1 JOIN chwareawr AS T2 JOIN chwareawr_gem AS T3 ON T1.id_gem = T3.id_gem AND T2.id_chwaraewr = T3.id_chwaraewr WHERE T2.coleg = "Oklahoma" OR T2.coleg = "Auburn"
SELECT DISTINCT masnachfraint FROM gem
SELECT DISTINCT masnachfraint FROM gem
SELECT teitl FROM gem WHERE id_gem NOT IN (SELECT id_gem FROM chwaraewr_gem AS T1 JOIN chwaraewr AS T2 ON T1.id_chwaraewr = T2.id_chwaraewr WHERE T2.safle = "Gard")
SELECT teitl FROM gem WHERE id_gem NOT IN (SELECT id_gem FROM chwaraewr_gem AS T1 JOIN chwaraewr AS T2 ON T1.id_chwaraewr = T2.id_chwaraewr WHERE T2.safle = "Gard")
SELECT enw FROM gwasg ORDER BY elw_blynyddol_biliwn DESC
SELECT enw FROM gwasg ORDER BY elw_blynyddol_biliwn DESC
SELECT enw FROM gwasg WHERE elw_blynyddol_biliwn > 15 OR elw_misol_biliwn > 1
SELECT enw FROM gwasg WHERE elw_blynyddol_biliwn > 15 OR elw_misol_biliwn > 1
SELECT avg(elw_blynyddol_biliwn) , max(elw_blynyddol_biliwn) FROM gwasg
SELECT elw_blynyddol_biliwn , avg(elw_blynyddol_biliwn) FROM gwasg GROUP BY elw_blynyddol_biliwn ORDER BY avg(elw_blynyddol_biliwn) DESC LIMIT 1
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1 UNION SELECT enw FROM gwasg ORDER BY elw_misol_biliwn ASC LIMIT 1
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1 UNION SELECT enw FROM gwasg ORDER BY elw_misol_biliwn ASC LIMIT 1
SELECT count(*) FROM awdur WHERE oedran < 30
SELECT count(*) FROM awdur WHERE oedran < 30
SELECT rhyw , avg(oedran) FROM awdur GROUP BY rhyw
SELECT rhyw , avg(oedran) FROM awdur GROUP BY rhyw
SELECT count(*) , rhyw FROM awdur WHERE oedran > 30 GROUP BY rhyw
SELECT count(*) , rhyw FROM awdur WHERE oedran > 30 GROUP BY rhyw
SELECT teitl FROM llyfr ORDER BY dyddiad_rhyddhau DESC
SELECT teitl FROM llyfr ORDER BY dyddiad_rhyddhau DESC
SELECT cyfres_lyfrau , count(*) FROM llyfr GROUP BY cyfres_lyfrau
SELECT cyfres_lyfrau , count(*) FROM llyfr GROUP BY cyfres_lyfrau
SELECT teitl , dyddiad_rhyddhau FROM llyfr ORDER BY swm_gwerthiant DESC LIMIT 5
SELECT teitl , dyddiad_rhyddhau FROM llyfr ORDER BY swm_gwerthiant DESC LIMIT 5
SELECT cyfres_lyfrau FROM llyfr WHERE swm_gwerthiant > 1000 INTERSECT SELECT cyfres_lyfrau FROM llyfr WHERE swm_gwerthiant < 500
SELECT cyfres_lyfrau FROM llyfr WHERE swm_gwerthiant > 1000 INTERSECT SELECT cyfres_lyfrau FROM llyfr WHERE swm_gwerthiant < 500
SELECT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur WHERE T2.cyfres_lyfrau = "MM" INTERSECT SELECT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur WHERE T2.cyfres_lyfrau = "LT"
SELECT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur WHERE T2.cyfres_lyfrau = "MM" INTERSECT SELECT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur WHERE T2.cyfres_lyfrau = "LT"
SELECT enw , oedran FROM awdur WHERE id_awdur NOT IN (SELECT id_awdur FROM llyfr)
SELECT enw FROM awdur WHERE id_awdur NOT IN (SELECT id_awdur FROM llyfr)
SELECT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur GROUP BY T1.id_awdur HAVING count(*) > 1
SELECT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur GROUP BY T1.id_awdur HAVING count(*) > 1
SELECT T1.teitl , T2.enw , T3.enw FROM llyfr AS T1 JOIN awdur AS T2 ON T1.id_awdur = T2.id_awdur JOIN gwasg AS T3 ON T1.id_gwasg = T3.id_gwasg ORDER BY T1.swm_gwerthiant DESC LIMIT 3
SELECT T1.teitl , T3.enw , T2.enw FROM llyfr AS T1 JOIN gwasg AS T2 ON T1.id_gwasg = T2.id_gwasg JOIN awdur AS T3 ON T1.id_awdur = T3.id_awdur ORDER BY T1.swm_gwerthiant DESC LIMIT 3
SELECT T1.enw , sum(T2.swm_gwerthiant) FROM gwasg AS T1 JOIN llyfr AS T2 ON T1.id_gwasg = T2.id_gwasg GROUP BY T1.id_gwasg
SELECT T1.enw , sum(T2.swm_gwerthiant) FROM gwasg AS T1 JOIN llyfr AS T2 ON T1.id_gwasg = T2.id_gwasg GROUP BY T1.id_gwasg
SELECT count(*) , T1.enw FROM gwasg AS T1 JOIN llyfr AS T2 ON T1.id_gwasg = T2.id_gwasg WHERE T2.swm_gwerthiant > 1000 GROUP BY T1.id_gwasg
SELECT T1.enw , count(*) FROM gwasg AS T1 JOIN llyfr AS T2 ON T1.id_gwasg = T2.id_gwasg WHERE T2.swm_gwerthiant > 1000 GROUP BY T1.id_gwasg
SELECT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur ORDER BY T2.swm_gwerthiant DESC LIMIT 1
SELECT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur ORDER BY T2.swm_gwerthiant DESC LIMIT 1
SELECT T1.enw , T1.rhyw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur GROUP BY T1.id_awdur ORDER BY count(*) DESC LIMIT 1
SELECT T1.enw , T1.rhyw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur GROUP BY T1.id_awdur ORDER BY count(*) DESC LIMIT 1
SELECT enw FROM awdur EXCEPT SELECT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur JOIN gwasg AS T3 ON T2.id_gwasg = T3.id_gwasg WHERE T3.enw = "Accor"
SELECT DISTINCT T1.enw FROM awdur AS T1 JOIN llyfr AS T2 ON T1.id_awdur = T2.id_awdur JOIN gwasg AS T3 ON T2.id_gwasg = T3.id_gwasg WHERE T3.enw = "Accor"
SELECT T1.enw , T1.elw_blynyddol_biliwn FROM gwasg AS T1 JOIN llyfr AS T2 ON T1.id_gwasg = T2.id_gwasg GROUP BY T1.id_gwasg HAVING count(*) > 2
SELECT enw , elw_blynyddol_biliwn FROM gwasg GROUP BY id_gwasg HAVING count(*) > 2
SELECT count(*) FROM awduron
SELECT enw_awdur FROM awduron
SELECT enw_awdur , manylion_eraill FROM awduron
SELECT manylion_eraill FROM awduron WHERE enw_awdur = "Addison Denesik"
SELECT count(*) FROM dogfennau
SELECT enw_awdur FROM dogfennau WHERE id_dogfen = 4
SELECT enw_awdur FROM dogfennau WHERE enw_dogfen = "Teithio i Frasil"
SELECT count(*) FROM awduron AS T1 JOIN dogfennau AS T2 ON T1.enw_awdur = T2.enw_awdur WHERE T1.enw_awdur = "Era Kerluke"
SELECT enw_dogfen , disgrifiad_dogfen FROM dogfennau
SELECT id_dogfen , enw_dogfen FROM dogfennau WHERE enw_awdur = "Bianka Cummings"
SELECT enw_awdur , manylion_eraill FROM dogfennau WHERE enw_dogfen = "Teithio i Tsieina"
SELECT enw_awdur , count(*) FROM awduron JOIN dogfennau ON enw_awdur = enw_awdur GROUP BY enw_awdur
SELECT enw_awdur FROM dogfennau GROUP BY enw_awdur ORDER BY count(*) DESC LIMIT 1
SELECT enw_awdur FROM dogfennau GROUP BY enw_awdur HAVING count(*) >= 2
SELECT count(*) FROM prosesau_busnes
SELECT id_proses_nesaf , enw_proses , disgrifiad_proses FROM prosesau_busnes WHERE id_proses = 9
SELECT T1.enw_proses FROM prosesau_busnes AS T1 JOIN prosesau_busnes AS T2 ON T1.id_proses = T2.id_proses_nesaf WHERE T2.id_proses = 9
SELECT count(*) FROM canlyniadau_proses
SELECT cod_canlyniad_proses , disgrifiad_canlyniad_proses FROM canlyniadau_proses
SELECT disgrifiad_canlyniad_proses FROM canlyniadau_proses WHERE cod_canlyniad_proses = "gweithio"
SELECT count(*) FROM statws_proses
SELECT cod_statws_proses , disgrifiad_statws_proses FROM statws_proses
SELECT disgrifiad_statws_proses FROM statws_proses WHERE cod_statws_proses = 'ct'
SELECT count(*) FROM staff
SELECT id_staff , manylion_staff FROM staff
SELECT manylion_staff FROM staff WHERE id_staff = 100
SELECT count(DISTINCT cod_rol_staff) FROM staff_mewn_prosesau
SELECT cod_rol_staff , disgrifiad_rol_staff FROM rolau_staff_cyfeirio
SELECT disgrifiad_rol_staff FROM rolau_staff_cyfeirio WHERE cod_rol_staff = "HR"
SELECT count(DISTINCT id_dogfen) FROM prosesau_dogfennau
SELECT DISTINCT id_proses FROM prosesau_dogfennau
SELECT id_dogfen FROM dogfennau EXCEPT SELECT id_dogfen FROM prosesau_dogfennau
SELECT id_proses FROM prosesau_busnes EXCEPT SELECT id_proses FROM prosesau_dogfennau
SELECT T1.disgrifiad_canlyniad_proses , T2.disgrifiad_statws_proses FROM canlyniadau_proses AS T1 JOIN statws_proses AS T2 JOIN prosesau_dogfennau AS T3 ON T1.cod_canlyniad_proses = T3.cod_canlyniad_proses AND T2.cod_statws_proses = T3.cod_statws_proses WHERE T3.id_dogfen = 0
SELECT T1.enw_proses FROM prosesau_busnes AS T1 JOIN prosesau_dogfennau AS T2 ON T1.id_proses = T2.id_proses JOIN dogfennau AS T3 ON T2.id_dogfen = T3.id_dogfen WHERE T3.enw_dogfen = "Teithio i Frasil"
SELECT id_proses , count(*) FROM prosesau_dogfennau GROUP BY id_proses
SELECT count(*) FROM staff_mewn_prosesau WHERE id_dogfen = 0 AND id_proses = 9
SELECT id_staff , count(*) FROM staff_mewn_prosesau GROUP BY id_staff
SELECT cod_rol_staff , count(*) FROM staff_mewn_prosesau GROUP BY cod_rol_staff
SELECT count(DISTINCT cod_rol_staff) FROM staff_mewn_prosesau WHERE id_staff = 3
SELECT count(*) FROM asiantaethau
SELECT count(*) FROM asiantaethau
SELECT id_asiantaeth , manylion_asiantaeth FROM asiantaethau
SELECT id_asiantaeth , manylion_asiantaeth FROM asiantaethau
SELECT count(*) FROM cleientiaid
SELECT count(*) FROM cleientiaid
SELECT id_cleient , manylion_cleient FROM cleientiaid
SELECT id_cleient , manylion_cleient FROM cleientiaid
SELECT id_asiantaeth , count(*) FROM cleientiaid GROUP BY id_asiantaeth
SELECT count(*) , T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN cleientiaid AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth GROUP BY T1.id_asiantaeth
SELECT T1.id_asiantaeth , T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN cleientiaid AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth GROUP BY T1.id_asiantaeth ORDER BY count(*) DESC LIMIT 1
SELECT T1.id_asiantaeth , T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN cleientiaid AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth GROUP BY T1.id_asiantaeth ORDER BY count(*) DESC LIMIT 1
SELECT T1.id_asiantaeth , T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN cleientiaid AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth GROUP BY T1.id_asiantaeth HAVING count(*) >= 2
SELECT T1.id_asiantaeth , T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN cleientiaid AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth GROUP BY T1.id_asiantaeth HAVING count(*) >= 2
SELECT T2.manylion_asiantaeth FROM cleientiaid AS T1 JOIN asiantaethau AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth WHERE T1.manylion_cleient = 'Mac'
SELECT T2.manylion_asiantaeth FROM cleientiaid AS T1 JOIN asiantaethau AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth WHERE T1.manylion_cleient = "Mac"
SELECT T1.manylion_cleient , T2.manylion_asiantaeth FROM cleientiaid AS T1 JOIN asiantaethau AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth
SELECT T1.manylion_cleient , T2.manylion_asiantaeth FROM cleientiaid AS T1 JOIN asiantaethau AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth
SELECT cod_sic , count(*) FROM cleientiaid GROUP BY cod_sic
SELECT count(*) , cod_sic FROM cleientiaid GROUP BY cod_sic
SELECT id_cleient , manylion_cleient FROM cleientiaid WHERE cod_sic = "Gwael"
SELECT id_cleient , manylion_cleient FROM cleientiaid WHERE cod_sic = "Gwael"
SELECT DISTINCT id_asiantaeth FROM cleientiaid
SELECT DISTINCT id_asiantaeth , manylion_asiantaeth FROM asiantaethau WHERE id_asiantaeth IN (SELECT id_asiantaeth FROM cleientiaid)
SELECT id_asiantaeth FROM asiantaethau EXCEPT SELECT id_asiantaeth FROM cleientiaid
SELECT id_asiantaeth FROM asiantaethau EXCEPT SELECT id_asiantaeth FROM cleientiaid
SELECT count(*) FROM anfonebau
SELECT count(*) FROM anfonebau
SELECT id_anfoneb , cod_sic , manylion_anfoneb FROM anfonebau AS T1 JOIN cleientiaid AS T2 ON T1.id_cleient = T2.id_cleient
SELECT id_anfoneb , statws_anfoneb , manylion_anfoneb FROM anfonebau
SELECT id_cleient , count(*) FROM anfonebau GROUP BY id_cleient
SELECT count(*) , id_cleient FROM anfonebau GROUP BY id_cleient
SELECT T1.id_cleient , T1.manylion_cleient FROM cleientiaid AS T1 JOIN anfonebau AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.id_cleient ORDER BY count(*) DESC LIMIT 1
SELECT T1.id_cleient , T1.manylion_cleient FROM cleientiaid AS T1 JOIN anfonebau AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T1.id_cleient ORDER BY count(*) DESC LIMIT 1
SELECT id_cleient FROM anfonebau GROUP BY id_cleient HAVING count(*) >= 2
SELECT id_cleient FROM anfonebau GROUP BY id_cleient HAVING count(*) >= 2
SELECT statws_anfoneb , count(*) FROM anfonebau GROUP BY statws_anfoneb
SELECT statws_anfoneb , count(*) FROM anfonebau GROUP BY statws_anfoneb
SELECT cod_sic FROM cleientiaid GROUP BY cod_sic ORDER BY count(*) DESC LIMIT 1
SELECT statws_anfoneb FROM anfonebau GROUP BY statws_anfoneb ORDER BY count(*) DESC LIMIT 1
SELECT T1.cod_sic , T1.manylion_cleient , T1.id_asiantaeth , T2.manylion_anfoneb , T2.statws_anfoneb FROM cleientiaid AS T1 JOIN anfonebau AS T2 ON T1.id_cleient = T2.id_cleient
SELECT T1.statws_anfoneb , T1.manylion_anfoneb , T2.id , T2.manylion_cleient , T3.id_asiantaeth , T3.manylion_asiantaeth FROM anfonebau AS T1 JOIN cleientiaid AS T2 ON T1.id_cleient = T2.id_cleient JOIN asiantaethau AS T3 ON T2.id_asiantaeth = T3.id_asiantaeth
SELECT math_cyfarfod , math_cyfarfod FROM cyfarfodydd
SELECT DISTINCT math_cyfarfod , manylion_eraill FROM cyfarfodydd
SELECT canlyniad_cyfarfod , pwrpas_cyfarfod FROM cyfarfodydd
SELECT canlyniad_cyfarfod , pwrpas_cyfarfod FROM cyfarfodydd
SELECT T1.id_taliad , T1.manylion_taliad FROM taliadau AS T1 JOIN anfonebau AS T2 ON T1.id_anfoneb = T2.id_anfoneb WHERE T2.statws_anfoneb = 'Gweithio'
SELECT T1.id_taliad , T1.manylion_taliad FROM taliadau AS T1 JOIN anfonebau AS T2 ON T1.id_anfoneb = T2.id_anfoneb WHERE T2.statws_anfoneb = "Gweithio"
SELECT id_anfoneb , statws_anfoneb FROM anfonebau WHERE id_anfoneb NOT IN (SELECT id_anfoneb FROM taliadau)
SELECT id_anfoneb , statws_anfoneb FROM anfonebau EXCEPT SELECT T1.id_anfoneb , T1.statws_anfoneb FROM anfonebau AS T1 JOIN taliadau AS T2 ON T1.id_anfoneb = T2.id_anfoneb
SELECT count(*) FROM taliadau
SELECT count(*) FROM taliadau
SELECT id_taliad , id_anfoneb , manylion_taliad FROM taliadau
SELECT id_taliad , id_anfoneb , manylion_taliad FROM taliadau
SELECT id_anfoneb , statws_anfoneb FROM anfonebau INTERSECT SELECT id_anfoneb , statws_anfoneb FROM anfonebau
SELECT id_anfoneb , statws_anfoneb FROM anfonebau INTERSECT SELECT id_anfoneb , statws_anfoneb FROM anfonebau
SELECT id_anfoneb , count(*) FROM taliadau GROUP BY id_anfoneb
SELECT count(*) , id_anfoneb FROM taliadau GROUP BY id_anfoneb
SELECT T1.id_anfoneb , T1.statws_anfoneb , T1.manylion_anfoneb FROM anfonebau AS T1 JOIN taliadau AS T2 ON T1.id_anfoneb = T2.id_anfoneb GROUP BY T1.id_anfoneb ORDER BY count(*) DESC LIMIT 1
SELECT T1.id_anfoneb , T1.statws_anfoneb , T1.manylion_anfoneb FROM anfonebau AS T1 JOIN taliadau AS T2 ON T1.id_anfoneb = T2.id_anfoneb GROUP BY T1.id_anfoneb ORDER BY count(*) DESC LIMIT 1
SELECT count(*) FROM staff
SELECT count(*) FROM staff
SELECT id_asiantaeth , count(*) FROM staff GROUP BY id_asiantaeth
SELECT id_asiantaeth , count(*) FROM staff GROUP BY id_asiantaeth
SELECT id_asiantaeth , T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN staff AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth GROUP BY T1.id_asiantaeth ORDER BY count(*) DESC LIMIT 1
SELECT T1.id_asiantaeth , T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN staff AS T2 ON T1.id_asiantaeth = T2.id_asiantaeth GROUP BY T1.id_asiantaeth ORDER BY count(*) DESC LIMIT 1
SELECT canlyniad_cyfarfod , count(*) FROM cyfarfodydd GROUP BY canlyniad_cyfarfod
SELECT canlyniad_cyfarfod , count(*) FROM cyfarfodydd GROUP BY canlyniad_cyfarfod
SELECT id_cleient , count(*) FROM cyfarfodydd GROUP BY id_cleient
SELECT count(*) , id_cleient FROM cyfarfodydd GROUP BY id_cleient
SELECT count(*) , T1.id_cleient , T2.math_cyfarfod FROM cleientiaid AS T1 JOIN cyfarfodydd AS T2 ON T1.id_cleient = T2.id_cleient GROUP BY T2.id_cleient , T2.math_cyfarfod
SELECT math_cyfarfod , count(*) FROM cyfarfodydd GROUP BY math_cyfarfod
SELECT T1.id_cyfarfod , T1.canlyniad_cyfarfod , T1.math_cyfarfod , T2.manylion_cleient FROM cyfarfodydd AS T1 JOIN cleientiaid AS T2 ON T1.id_cleient = T2.id_cleient
SELECT T1.id_cyfarfod , T1.canlyniad_cyfarfod , T1.math_cyfarfod , T2.manylion_cleient FROM cyfarfodydd AS T1 JOIN cleientiaid AS T2 ON T1.id_cleient = T2.id_cleient
SELECT id_cyfarfod , count(*) FROM staff_mewn_cyfarfodydd GROUP BY id_cyfarfod
SELECT count(*) , T1.id_cyfarfod FROM cyfarfodydd AS T1 JOIN staff_mewn_cyfarfodydd AS T2 ON T1.id_cyfarfod = T2.id_cyfarfod GROUP BY T1.id_cyfarfod
SELECT T1.id_staff , count(*) FROM staff AS T1 JOIN staff_mewn_cyfarfodydd AS T2 ON T1.id_staff = T2.id_staff GROUP BY T1.id_staff ORDER BY count(*) LIMIT 1
SELECT id_staff FROM staff_mewn_cyfarfodydd GROUP BY id_staff ORDER BY count(*) ASC LIMIT 1
SELECT count(DISTINCT id_staff) FROM staff_mewn_cyfarfodydd
SELECT count(DISTINCT id_staff) FROM staff_mewn_cyfarfodydd
SELECT count(*) FROM staff WHERE id_staff NOT IN (SELECT id_staff FROM staff_mewn_cyfarfodydd)
SELECT count(*) FROM staff WHERE id_staff NOT IN (SELECT id_staff FROM staff_mewn_cyfarfodydd)
SELECT id_cleient FROM cyfarfodydd UNION SELECT id_cleient FROM anfonebau
SELECT id_cleient FROM cyfarfodydd UNION SELECT id_cleient FROM anfonebau
SELECT T1.id_staff , T1.manylion_staff FROM staff AS T1 JOIN staff_mewn_cyfarfodydd AS T2 ON T1.id_staff = T2.id_staff GROUP BY T1.id_staff HAVING count(*) >= 1 INTERSECT SELECT id_staff , manylion_staff FROM staff WHERE manylion_staff LIKE '%s%'
SELECT T1.id_staff , T1.manylion_staff FROM staff AS T1 JOIN staff_mewn_cyfarfodydd AS T2 ON T1.id_staff = T2.id_staff GROUP BY T1.id_staff HAVING count(*) >= 1 INTERSECT SELECT id_staff , manylion_staff FROM staff WHERE manylion_staff LIKE "%s%"
SELECT T1.id_cleient , T1.cod_sic , T1.id_asiantaeth FROM cleientiaid AS T1 JOIN cyfarfodydd AS T2 ON T1.id_cleient = T2.id_cleient JOIN anfonebau AS T3 ON T1.id_cleient = T3.id_cleient GROUP BY T1.id_cleient HAVING count(*) = 1
SELECT T1.id_cleient , T1.cod_sic , T1.id_asiantaeth FROM cleientiaid AS T1 JOIN cyfarfodydd AS T2 ON T1.id_cleient = T2.id_cleient JOIN anfonebau AS T3 ON T1.id_cleient = T3.id_cleient GROUP BY T1.id_cleient HAVING count(*) = 1
SELECT T1.dyddiad_ac_amser_dechrau , T1.dyddiad_ac_amser_gorffen , T3.manylion_cleient , T4.manylion_staff FROM cyfarfodydd AS T1 JOIN staff_mewn_cyfarfodydd AS T2 ON T1.id_cyfarfod = T2.id_cyfarfod JOIN cleientiaid AS T3 ON T1.id_cleient = T3.id_cleient JOIN staff AS T4 ON T2.id_staff = T4.id_staff
SELECT T1.dyddiad_ac_amser_dechrau , T1.dyddiad_ac_amser_gorffen , T3.manylion_cleient , T4.manylion_staff FROM cyfarfodydd AS T1 JOIN cleientiaid AS T2 JOIN staff AS T3 JOIN staff_mewn_cyfarfodydd AS T4 ON T1.id_cleient = T2.id_cleient AND T4.id_cyfarfod = T1.id_cyfarfod AND T4.id_staff = T3.id_staff
