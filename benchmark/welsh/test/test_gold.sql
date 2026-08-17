SELECT count(*) FROM clwb	pel_droed_3
SELECT count(*) FROM clwb	pel_droed_3
SELECT enw FROM clwb ORDER BY enw ASC	pel_droed_3
SELECT enw FROM clwb ORDER BY enw ASC	pel_droed_3
SELECT rheolwr ,  capten FROM clwb	pel_droed_3
SELECT rheolwr ,  capten FROM clwb	pel_droed_3
SELECT enw FROM clwb WHERE gwneuthurwr != "Nike"	pel_droed_3
SELECT enw FROM clwb WHERE gwneuthurwr != "Nike"	pel_droed_3
SELECT enw FROM chwaraewr ORDER BY nifer_buddugoliaethau ASC	pel_droed_3
SELECT enw FROM chwaraewr ORDER BY nifer_buddugoliaethau ASC	pel_droed_3
SELECT enw FROM chwaraewr ORDER BY enillion DESC LIMIT 1	pel_droed_3
SELECT enw FROM chwaraewr ORDER BY enillion DESC LIMIT 1	pel_droed_3
SELECT DISTINCT gwlad FROM chwaraewr WHERE enillion  >  1200000	pel_droed_3
SELECT DISTINCT gwlad FROM chwaraewr WHERE enillion  >  1200000	pel_droed_3
SELECT gwlad FROM chwaraewr WHERE nifer_buddugoliaethau  >  2 ORDER BY enillion DESC LIMIT 1	pel_droed_3
SELECT gwlad FROM chwaraewr WHERE nifer_buddugoliaethau  >  2 ORDER BY enillion DESC LIMIT 1	pel_droed_3
SELECT T2.enw ,  T1.enw FROM clwb AS T1 JOIN chwaraewr AS T2 ON T1.id_clwb  =  T2.id_clwb	pel_droed_3
SELECT T2.enw ,  T1.enw FROM clwb AS T1 JOIN chwaraewr AS T2 ON T1.id_clwb  =  T2.id_clwb	pel_droed_3
SELECT T1.enw FROM clwb AS T1 JOIN chwaraewr AS T2 ON T1.id_clwb  =  T2.id_clwb WHERE T2.nifer_buddugoliaethau  >  2	pel_droed_3
SELECT T1.enw FROM clwb AS T1 JOIN chwaraewr AS T2 ON T1.id_clwb  =  T2.id_clwb WHERE T2.nifer_buddugoliaethau  >  2	pel_droed_3
SELECT T2.enw FROM clwb AS T1 JOIN chwaraewr AS T2 ON T1.id_clwb  =  T2.id_clwb WHERE T1.rheolwr  =  "Sam Allardyce"	pel_droed_3
SELECT T2.enw FROM clwb AS T1 JOIN chwaraewr AS T2 ON T1.id_clwb  =  T2.id_clwb WHERE T1.rheolwr  =  "Sam Allardyce"	pel_droed_3
SELECT T1.enw FROM clwb AS T1 JOIN chwaraewr AS T2 ON T1.id_clwb  =  T2.id_clwb GROUP BY T1.id_clwb ORDER BY avg(T2.enillion) DESC	pel_droed_3
SELECT T1.enw FROM clwb AS T1 JOIN chwaraewr AS T2 ON T1.id_clwb  =  T2.id_clwb GROUP BY T1.id_clwb ORDER BY avg(T2.enillion) DESC	pel_droed_3
SELECT gwneuthurwr ,  COUNT(*) FROM clwb GROUP BY gwneuthurwr	pel_droed_3
SELECT gwneuthurwr ,  COUNT(*) FROM clwb GROUP BY gwneuthurwr	pel_droed_3
SELECT gwneuthurwr FROM clwb GROUP BY gwneuthurwr ORDER BY COUNT(*) DESC LIMIT 1	pel_droed_3
SELECT gwneuthurwr FROM clwb GROUP BY gwneuthurwr ORDER BY COUNT(*) DESC LIMIT 1	pel_droed_3
SELECT gwneuthurwr FROM clwb GROUP BY gwneuthurwr HAVING COUNT(*)  >  1	pel_droed_3
SELECT gwneuthurwr FROM clwb GROUP BY gwneuthurwr HAVING COUNT(*)  >  1	pel_droed_3
SELECT gwlad FROM chwaraewr GROUP BY gwlad HAVING COUNT(*)  >  1	pel_droed_3
SELECT gwlad FROM chwaraewr GROUP BY gwlad HAVING COUNT(*)  >  1	pel_droed_3
SELECT enw FROM clwb WHERE id_clwb NOT IN (SELECT id_clwb FROM chwaraewr)	pel_droed_3
SELECT enw FROM clwb WHERE id_clwb NOT IN (SELECT id_clwb FROM chwaraewr)	pel_droed_3
SELECT gwlad FROM chwaraewr WHERE enillion  >  1400000 INTERSECT SELECT gwlad FROM chwaraewr WHERE enillion  <  1100000	pel_droed_3
SELECT gwlad FROM chwaraewr WHERE enillion  >  1400000 INTERSECT SELECT gwlad FROM chwaraewr WHERE enillion  <  1100000	pel_droed_3
SELECT COUNT (DISTINCT gwlad) FROM chwaraewr	pel_droed_3
SELECT COUNT (DISTINCT gwlad) FROM chwaraewr	pel_droed_3
SELECT enillion FROM chwaraewr WHERE gwlad  =  "Awstralia" OR gwlad  =  "Zimbabwe"	pel_droed_3
SELECT enillion FROM chwaraewr WHERE gwlad  =  "Awstralia" OR gwlad  =  "Zimbabwe"	pel_droed_3
SELECT T1.id_cwsmer ,  T1.enw_cyntaf_cwsmer ,  T1.cyfenw_cwsmer FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer GROUP BY T1.id_cwsmer HAVING count(*)  >  2 INTERSECT SELECT T1.id_cwsmer ,  T1.enw_cyntaf_cwsmer ,  T1.cyfenw_cwsmer FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer JOIN eitemau_archeb AS T3 ON T2.id_archeb  =  T3.id_archeb GROUP BY T1.id_cwsmer HAVING count(*)  >= 3	e_fasnach
SELECT T1.id_cwsmer ,  T1.enw_cyntaf_cwsmer ,  T1.cyfenw_cwsmer FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer GROUP BY T1.id_cwsmer HAVING count(*)  >  2 INTERSECT SELECT T1.id_cwsmer ,  T1.enw_cyntaf_cwsmer ,  T1.cyfenw_cwsmer FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer JOIN eitemau_archeb AS T3 ON T2.id_archeb  =  T3.id_archeb GROUP BY T1.id_cwsmer HAVING count(*)  >= 3	e_fasnach
SELECT T1.id_archeb ,  T1.cod_statws_archeb ,  count(*) FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb  =  T2.id_archeb GROUP BY T1.id_archeb	e_fasnach
SELECT T1.id_archeb ,  T1.cod_statws_archeb ,  count(*) FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb  =  T2.id_archeb GROUP BY T1.id_archeb	e_fasnach
SELECT min(dyddiad_gosod_archeb) FROM archebion UNION SELECT T1.dyddiad_gosod_archeb FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb  =  T2.id_archeb GROUP BY T1.id_archeb HAVING count(*)  >  1	e_fasnach
SELECT min(dyddiad_gosod_archeb) FROM archebion UNION SELECT T1.dyddiad_gosod_archeb FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb  =  T2.id_archeb GROUP BY T1.id_archeb HAVING count(*)  >  1	e_fasnach
SELECT enw_cyntaf_cwsmer ,  llythyren_ganol_cwsmer ,  cyfenw_cwsmer FROM cwsmeriaid EXCEPT SELECT T1.enw_cyntaf_cwsmer ,  T1.llythyren_ganol_cwsmer ,  T1.cyfenw_cwsmer FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer	e_fasnach
SELECT enw_cyntaf_cwsmer ,  llythyren_ganol_cwsmer ,  cyfenw_cwsmer FROM cwsmeriaid EXCEPT SELECT T1.enw_cyntaf_cwsmer ,  T1.llythyren_ganol_cwsmer ,  T1.cyfenw_cwsmer FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer	e_fasnach
SELECT id_cynnyrch ,  enw_cynnyrch ,  pris_cynnyrch ,  lliw_cynnyrch FROM cynhyrchion EXCEPT SELECT T1.id_cynnyrch ,  T1.enw_cynnyrch ,  T1.pris_cynnyrch ,  T1.lliw_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch  =  T2.id_cynnyrch JOIN archebion AS T3 ON T2.id_archeb  =  T3.id_archeb GROUP BY T1.id_cynnyrch HAVING count(*)  >=  2	e_fasnach
select t1.id_cynnyrch ,  t1.enw_cynnyrch ,  t1.pris_cynnyrch ,  t1.lliw_cynnyrch from cynhyrchion as t1 join eitemau_archeb as t2 on t1.id_cynnyrch  =  t2.id_cynnyrch join archebion as t3 on t2.id_archeb  =  t3.id_archeb group by t1.id_cynnyrch having count(*) < 2	e_fasnach
SELECT T1.id_archeb ,  T1.dyddiad_gosod_archeb FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb  =  T2.id_archeb GROUP BY T1.id_archeb HAVING count(*)  >=  2	e_fasnach
SELECT T1.id_archeb ,  T1.dyddiad_gosod_archeb FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb  =  T2.id_archeb GROUP BY T1.id_archeb HAVING count(*)  >=  2	e_fasnach
SELECT T1.id_cynnyrch ,  T1.enw_cynnyrch ,  T1.pris_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch  =  T2.id_cynnyrch GROUP BY T1.id_cynnyrch ORDER BY count(*) DESC LIMIT 1	e_fasnach
SELECT T1.id_cynnyrch ,  T1.enw_cynnyrch ,  T1.pris_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch  =  T2.id_cynnyrch GROUP BY T1.id_cynnyrch ORDER BY count(*) DESC LIMIT 1	e_fasnach
SELECT T1.id_archeb ,  sum(T2.pris_cynnyrch) FROM eitemau_archeb AS T1 JOIN cynhyrchion AS T2 ON T1.id_cynnyrch  =  T2.id_cynnyrch GROUP BY T1.id_archeb ORDER BY sum(T2.pris_cynnyrch) ASC LIMIT 1	e_fasnach
select t1.id_archeb ,  sum(t2.pris_cynnyrch) from eitemau_archeb as t1 join cynhyrchion as t2 on t1.id_cynnyrch  =  t2.id_cynnyrch group by t1.id_archeb order by sum(t2.pris_cynnyrch) asc limit 1	e_fasnach
SELECT cod_dull_talu FROM dulliau_talu_cwsmer GROUP BY cod_dull_talu ORDER BY count(*) DESC LIMIT 1	e_fasnach
SELECT cod_dull_talu FROM dulliau_talu_cwsmer GROUP BY cod_dull_talu ORDER BY count(*) DESC LIMIT 1	e_fasnach
SELECT T1.cod_rhyw ,  count(*) FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer JOIN eitemau_archeb AS T3 ON T2.id_archeb  =  T3.id_archeb GROUP BY T1.cod_rhyw	e_fasnach
SELECT T1.cod_rhyw ,  count(*) FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer JOIN eitemau_archeb AS T3 ON T2.id_archeb  =  T3.id_archeb GROUP BY T1.cod_rhyw	e_fasnach
SELECT T1.cod_rhyw ,  count(*) FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer GROUP BY T1.cod_rhyw	e_fasnach
SELECT T1.cod_rhyw ,  count(*) FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer GROUP BY T1.cod_rhyw	e_fasnach
SELECT T1.enw_cyntaf_cwsmer ,  T1.llythyren_ganol_cwsmer ,  T1.cyfenw_cwsmer ,  T2.cod_dull_talu FROM cwsmeriaid AS T1 JOIN dulliau_talu_cwsmer AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer	e_fasnach
SELECT T1.enw_cyntaf_cwsmer ,  T1.llythyren_ganol_cwsmer ,  T1.cyfenw_cwsmer ,  T2.cod_dull_talu FROM cwsmeriaid AS T1 JOIN dulliau_talu_cwsmer AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer	e_fasnach
SELECT T1.cod_statws_anfoneb ,  T1.dyddiad_anfoneb ,  T2.dyddiad_llwyth FROM anfonebau AS T1 JOIN llwythi AS T2 ON T1.rhif_anfoneb  =  T2.rhif_anfoneb	e_fasnach
SELECT T1.cod_statws_anfoneb ,  T1.dyddiad_anfoneb ,  T2.dyddiad_llwyth FROM anfonebau AS T1 JOIN llwythi AS T2 ON T1.rhif_anfoneb  =  T2.rhif_anfoneb	e_fasnach
SELECT T1.enw_cynnyrch ,  T4.dyddiad_llwyth FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch  =  T2.id_cynnyrch JOIN eitemau_llwyth AS T3 ON T2.id_eitem_archeb  =  T3.id_eitem_archeb JOIN llwythi AS T4 ON T3.id_llwyth  =  T4.id_llwyth	e_fasnach
SELECT T1.enw_cynnyrch ,  T4.dyddiad_llwyth FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch  =  T2.id_cynnyrch JOIN eitemau_llwyth AS T3 ON T2.id_eitem_archeb  =  T3.id_eitem_archeb JOIN llwythi AS T4 ON T3.id_llwyth  =  T4.id_llwyth	e_fasnach
SELECT T1.cod_statws_eitem_archeb ,  T3.rhif_olrhain_llwyth FROM eitemau_archeb AS T1 JOIN eitemau_llwyth AS T2 ON T1.id_eitem_archeb  =  T2.id_eitem_archeb JOIN llwythi AS T3 ON T2.id_llwyth  =  T3.id_llwyth	e_fasnach
SELECT T1.cod_statws_eitem_archeb ,  T3.rhif_olrhain_llwyth FROM eitemau_archeb AS T1 JOIN eitemau_llwyth AS T2 ON T1.id_eitem_archeb  =  T2.id_eitem_archeb JOIN llwythi AS T3 ON T2.id_llwyth  =  T3.id_llwyth	e_fasnach
SELECT T1.enw_cynnyrch ,  T1.lliw_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch  =  T2.id_cynnyrch JOIN eitemau_llwyth AS T3 ON T2.id_eitem_archeb  =  T3.id_eitem_archeb JOIN llwythi AS T4 ON T3.id_llwyth  =  T4.id_llwyth	e_fasnach
SELECT T1.enw_cynnyrch ,  T1.lliw_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch  =  T2.id_cynnyrch JOIN eitemau_llwyth AS T3 ON T2.id_eitem_archeb  =  T3.id_eitem_archeb JOIN llwythi AS T4 ON T3.id_llwyth  =  T4.id_llwyth	e_fasnach
SELECT DISTINCT T1.enw_cynnyrch ,  T1.pris_cynnyrch ,  T1.disgrifiad_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch  =  T2.id_cynnyrch JOIN archebion AS T3 ON T2.id_archeb  =  T3.id_archeb JOIN cwsmeriaid AS T4 ON T3.id_cwsmer  =  T4.id_cwsmer WHERE T4.cod_rhyw  =  'Benyw'	e_fasnach
SELECT DISTINCT T1.enw_cynnyrch ,  T1.pris_cynnyrch ,  T1.disgrifiad_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch  =  T2.id_cynnyrch JOIN archebion AS T3 ON T2.id_archeb  =  T3.id_archeb JOIN cwsmeriaid AS T4 ON T3.id_cwsmer  =  T4.id_cwsmer WHERE T4.cod_rhyw  =  'Benyw'	e_fasnach
SELECT cod_statws_anfoneb FROM anfonebau WHERE rhif_anfoneb NOT IN ( SELECT rhif_anfoneb FROM llwythi )	e_fasnach
SELECT cod_statws_anfoneb FROM anfonebau WHERE rhif_anfoneb NOT IN ( SELECT rhif_anfoneb FROM llwythi )	e_fasnach
select t1.id_archeb ,  t1.dyddiad_gosod_archeb ,  sum(t3.pris_cynnyrch) from archebion as t1 join eitemau_archeb as t2 on t1.id_archeb  =  t2.id_archeb join cynhyrchion as t3 on t2.id_cynnyrch  =  t3.id_cynnyrch group by t1.id_archeb	e_fasnach
SELECT T1.id_archeb ,  T1.dyddiad_gosod_archeb ,  sum(T3.pris_cynnyrch) FROM archebion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb  =  T2.id_archeb JOIN cynhyrchion AS T3 ON T2.id_cynnyrch  =  T3.id_cynnyrch GROUP BY T1.id_archeb	e_fasnach
SELECT count(DISTINCT id_cwsmer) FROM archebion	e_fasnach
SELECT count(DISTINCT id_cwsmer) FROM archebion	e_fasnach
SELECT count(DISTINCT cod_statws_eitem_archeb) FROM eitemau_archeb	e_fasnach
SELECT count(DISTINCT cod_statws_eitem_archeb) FROM eitemau_archeb	e_fasnach
SELECT count(DISTINCT cod_dull_talu) FROM dulliau_talu_cwsmer	e_fasnach
SELECT count(DISTINCT cod_dull_talu) FROM dulliau_talu_cwsmer	e_fasnach
SELECT enw_mewngofnodi ,  cyfrinair_mewngofnodi FROM cwsmeriaid WHERE rhif_ffon LIKE '+12%'	e_fasnach
SELECT enw_mewngofnodi ,  cyfrinair_mewngofnodi FROM cwsmeriaid WHERE rhif_ffon LIKE '+12%'	e_fasnach
SELECT maint_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE '%Dell%'	e_fasnach
SELECT maint_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch LIKE '%Dell%'	e_fasnach
SELECT pris_cynnyrch ,  maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch  >  ( SELECT avg(pris_cynnyrch) FROM cynhyrchion )	e_fasnach
SELECT pris_cynnyrch ,  maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch  >  ( SELECT avg(pris_cynnyrch) FROM cynhyrchion )	e_fasnach
SELECT count(*) FROM cynhyrchion WHERE id_cynnyrch NOT IN ( SELECT id_cynnyrch FROM eitemau_archeb )	e_fasnach
SELECT count(*) FROM cynhyrchion WHERE id_cynnyrch NOT IN ( SELECT id_cynnyrch FROM eitemau_archeb )	e_fasnach
SELECT count(*) FROM cwsmeriaid WHERE id_cwsmer NOT IN ( SELECT id_cwsmer FROM dulliau_talu_cwsmer )	e_fasnach
SELECT count(*) FROM cwsmeriaid WHERE id_cwsmer NOT IN ( SELECT id_cwsmer FROM dulliau_talu_cwsmer )	e_fasnach
SELECT cod_statws_archeb ,  dyddiad_gosod_archeb FROM archebion	e_fasnach
SELECT cod_statws_archeb ,  dyddiad_gosod_archeb FROM archebion	e_fasnach
SELECT llinell_gyfeiriad_1 ,  tref_dinas ,  sir FROM cwsmeriaid WHERE gwlad  =  'UDA'	e_fasnach
SELECT llinell_gyfeiriad_1 ,  tref_dinas ,  sir FROM cwsmeriaid WHERE gwlad  =  'UDA'	e_fasnach
SELECT T1.enw_cyntaf_cwsmer ,  T4.enw_cynnyrch FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer JOIN eitemau_archeb AS T3 ON T2.id_archeb  =  T3.id_archeb JOIN cynhyrchion AS T4 ON T3.id_cynnyrch  =  T4.id_cynnyrch	e_fasnach
SELECT T1.enw_cyntaf_cwsmer ,  T4.enw_cynnyrch FROM cwsmeriaid AS T1 JOIN archebion AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer JOIN eitemau_archeb AS T3 ON T2.id_archeb  =  T3.id_archeb JOIN cynhyrchion AS T4 ON T3.id_cynnyrch  =  T4.id_cynnyrch	e_fasnach
SELECT count(*) FROM eitemau_llwyth	e_fasnach
SELECT count(*) FROM eitemau_llwyth	e_fasnach
SELECT avg(pris_cynnyrch) FROM cynhyrchion	e_fasnach
SELECT avg(pris_cynnyrch) FROM cynhyrchion	e_fasnach
SELECT avg(T1.pris_cynnyrch) FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch  =  T2.id_cynnyrch	e_fasnach
SELECT avg(T1.pris_cynnyrch) FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch  =  T2.id_cynnyrch	e_fasnach
SELECT cyfeiriad_e_bost ,  tref_dinas ,  sir FROM cwsmeriaid WHERE cod_rhyw  =  ( SELECT cod_rhyw FROM cwsmeriaid GROUP BY cod_rhyw ORDER BY count(*) ASC LIMIT 1 )	e_fasnach
SELECT cyfeiriad_e_bost ,  tref_dinas ,  sir FROM cwsmeriaid WHERE cod_rhyw  =  ( SELECT cod_rhyw FROM cwsmeriaid GROUP BY cod_rhyw ORDER BY count(*) ASC LIMIT 1 )	e_fasnach
SELECT dyddiad_gosod_archeb FROM archebion WHERE id_cwsmer IN ( SELECT T1.id_cwsmer FROM cwsmeriaid AS T1 JOIN dulliau_talu_cwsmer AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer GROUP BY T1.id_cwsmer HAVING count(*)  >=  2 )	e_fasnach
SELECT dyddiad_gosod_archeb FROM archebion WHERE id_cwsmer IN ( SELECT T1.id_cwsmer FROM cwsmeriaid AS T1 JOIN dulliau_talu_cwsmer AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer GROUP BY T1.id_cwsmer HAVING count(*)  >=  2 )	e_fasnach
SELECT cod_statws_archeb FROM archebion GROUP BY cod_statws_archeb ORDER BY count(*) LIMIT 1	e_fasnach
SELECT cod_statws_archeb FROM archebion GROUP BY cod_statws_archeb ORDER BY count(*) LIMIT 1	e_fasnach
SELECT T1.id_cynnyrch ,  T1.disgrifiad_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch  =  T2.id_cynnyrch GROUP BY T1.id_cynnyrch HAVING count(*)  >  3	e_fasnach
SELECT T1.id_cynnyrch ,  T1.disgrifiad_cynnyrch FROM cynhyrchion AS T1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch  =  T2.id_cynnyrch GROUP BY T1.id_cynnyrch HAVING count(*)  >  3	e_fasnach
SELECT T1.dyddiad_anfoneb ,  T1.rhif_anfoneb FROM anfonebau AS T1 JOIN llwythi AS T2 ON T1.rhif_anfoneb  =  T2.rhif_anfoneb GROUP BY T1.rhif_anfoneb HAVING count(*)  >=  2	e_fasnach
SELECT T1.dyddiad_anfoneb ,  T1.rhif_anfoneb FROM anfonebau AS T1 JOIN llwythi AS T2 ON T1.rhif_anfoneb  =  T2.rhif_anfoneb GROUP BY T1.rhif_anfoneb HAVING count(*)  >=  2	e_fasnach
SELECT rhif_olrhain_llwyth ,  dyddiad_llwyth FROM llwythi	e_fasnach
SELECT rhif_olrhain_llwyth ,  dyddiad_llwyth FROM llwythi	e_fasnach
SELECT lliw_cynnyrch ,  disgrifiad_cynnyrch ,  maint_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch  <  ( SELECT max(pris_cynnyrch) FROM cynhyrchion )	e_fasnach
select lliw_cynnyrch ,  disgrifiad_cynnyrch ,  maint_cynnyrch from cynhyrchion where pris_cynnyrch  !=  ( select max(pris_cynnyrch) from cynhyrchion )	e_fasnach
SELECT enw FROM cyfarwyddwr WHERE oedran  >  (SELECT avg(oedran) FROM cyfarwyddwr)	sianeli_bbc
SELECT enw FROM cyfarwyddwr ORDER BY oedran DESC LIMIT 1	sianeli_bbc
SELECT count(*) FROM sianel WHERE rhyngrwyd LIKE "%bbc%"	sianeli_bbc
SELECT count(DISTINCT sianel_ddaearol_ddigidol) FROM sianel	sianeli_bbc
SELECT teitl FROM rhaglen ORDER BY blwyddyn_dechrau DESC	sianeli_bbc
SELECT t2.enw FROM rhaglen AS t1 JOIN cyfarwyddwr AS t2 ON t1.id_cyfarwyddwr  =  t2.id_cyfarwyddwr GROUP BY t1.id_cyfarwyddwr ORDER BY count(*) DESC LIMIT 1	sianeli_bbc
SELECT t2.enw ,  t2.oedran FROM rhaglen AS t1 JOIN cyfarwyddwr AS t2 ON t1.id_cyfarwyddwr  =  t2.id_cyfarwyddwr GROUP BY t1.id_cyfarwyddwr ORDER BY count(*) DESC LIMIT 1	sianeli_bbc
SELECT teitl FROM rhaglen ORDER BY blwyddyn_dechrau DESC LIMIT 1	sianeli_bbc
SELECT t1.enw ,  t1.rhyngrwyd FROM sianel AS t1 JOIN rhaglen AS t2 ON t1.id_sianel  =  t2.id_sianel GROUP BY t1.id_sianel HAVING count(*)  >  1	sianeli_bbc
SELECT t1.enw ,  count(*) FROM sianel AS t1 JOIN rhaglen AS t2 ON t1.id_sianel  =  t2.id_sianel GROUP BY t1.id_sianel	sianeli_bbc
SELECT count(*) FROM sianel WHERE id_sianel NOT IN (SELECT id_sianel FROM rhaglen)	sianeli_bbc
SELECT t2.enw FROM rhaglen AS t1 JOIN cyfarwyddwr AS t2 ON t1.id_cyfarwyddwr  =  t2.id_cyfarwyddwr WHERE t1.teitl  =  'Dracula'	sianeli_bbc
SELECT t1.enw ,  t1.rhyngrwyd FROM sianel AS t1 JOIN gweinyddiaeth_cyfarwyddwr AS t2 ON t1.id_sianel  =  t2.id_sianel GROUP BY t1.id_sianel ORDER BY count(*) DESC LIMIT 1	sianeli_bbc
SELECT enw FROM cyfarwyddwr WHERE oedran BETWEEN 30 AND 60	sianeli_bbc
SELECT t1.enw FROM sianel AS t1 JOIN gweinyddiaeth_cyfarwyddwr AS t2 ON t1.id_sianel  =  t2.id_sianel JOIN cyfarwyddwr AS t3 ON t2.id_cyfarwyddwr  =  t3.id_cyfarwyddwr WHERE t3.oedran  <  40 INTERSECT SELECT t1.enw FROM sianel AS t1 JOIN gweinyddiaeth_cyfarwyddwr AS t2 ON t1.id_sianel  =  t2.id_sianel JOIN cyfarwyddwr AS t3 ON t2.id_cyfarwyddwr  =  t3.id_cyfarwyddwr WHERE t3.oedran  >  60	sianeli_bbc
SELECT t1.enw ,  t1.id_sianel FROM sianel AS t1 JOIN gweinyddiaeth_cyfarwyddwr AS t2 ON t1.id_sianel  =  t2.id_sianel JOIN cyfarwyddwr AS t3 ON t2.id_cyfarwyddwr  =  t3.id_cyfarwyddwr WHERE t3.enw != "Hank Baskett"	sianeli_bbc
SELECT count(*) FROM radio	sioeau_teledu
select trosglwyddydd from radio order by erp_kw asc	sioeau_teledu
SELECT enw_sioe_deledu ,  dyddiad_darlledu_gwreiddiol FROM sioe_deledu	sioeau_teledu
SELECT enw_gorsaf FROM sianel_dinas WHERE cysylltiad != "ABC"	sioeau_teledu
SELECT trosglwyddydd FROM radio WHERE erp_kw  >  150 OR erp_kw  <  30	sioeau_teledu
SELECT trosglwyddydd FROM radio ORDER BY erp_kw DESC LIMIT 1	sioeau_teledu
SELECT avg(erp_kw) FROM radio	sioeau_teledu
SELECT cysylltiad ,  COUNT(*) FROM sianel_dinas GROUP BY cysylltiad	sioeau_teledu
SELECT cysylltiad FROM sianel_dinas GROUP BY cysylltiad ORDER BY COUNT(*) DESC LIMIT 1	sioeau_teledu
SELECT cysylltiad FROM sianel_dinas GROUP BY cysylltiad HAVING COUNT(*)  >  3	sioeau_teledu
SELECT dinas ,  enw_gorsaf FROM sianel_dinas ORDER BY enw_gorsaf ASC	sioeau_teledu
SELECT T3.trosglwyddydd ,  T2.dinas FROM radio_sianel_dinas AS T1 JOIN sianel_dinas AS T2 ON T1.id_sianel_dinas  =  T2.id JOIN radio AS T3 ON T1.id_radio  =  T3.id_radio	sioeau_teledu
SELECT T3.trosglwyddydd ,  T2.enw_gorsaf FROM radio_sianel_dinas AS T1 JOIN sianel_dinas AS T2 ON T1.id_sianel_dinas  =  T2.id JOIN radio AS T3 ON T1.id_radio  =  T3.id_radio ORDER BY T3.erp_kw DESC	sioeau_teledu
SELECT T2.trosglwyddydd ,  COUNT(*) FROM radio_sianel_dinas AS T1 JOIN radio AS T2 ON T1.id_radio  =  T2.id_radio GROUP BY T2.trosglwyddydd	sioeau_teledu
SELECT trosglwyddydd FROM radio WHERE id_radio NOT IN (SELECT id_radio FROM radio_sianel_dinas)	sioeau_teledu
SELECT model FROM cerbyd WHERE pwer  >  6000 ORDER BY cyflymder_brig DESC LIMIT 1	gyrrwr_cerbyd
SELECT model FROM cerbyd WHERE pwer  >  6000 ORDER BY cyflymder_brig DESC LIMIT 1	gyrrwr_cerbyd
SELECT enw FROM gyrrwr WHERE dinasyddiaeth  =  'Yr Unol Daleithiau'	gyrrwr_cerbyd
SELECT enw FROM gyrrwr WHERE dinasyddiaeth  =  'Yr Unol Daleithiau'	gyrrwr_cerbyd
SELECT count(*) ,  id_gyrrwr FROM gyrrwr_cerbyd GROUP BY id_gyrrwr ORDER BY count(*) DESC LIMIT 1	gyrrwr_cerbyd
SELECT count(*) ,  id_gyrrwr FROM gyrrwr_cerbyd GROUP BY id_gyrrwr ORDER BY count(*) DESC LIMIT 1	gyrrwr_cerbyd
SELECT max(pwer) ,  avg(pwer) FROM cerbyd WHERE adeiladwr  =  'Zhuzhou'	gyrrwr_cerbyd
SELECT max(pwer) ,  avg(pwer) FROM cerbyd WHERE adeiladwr  =  'Zhuzhou'	gyrrwr_cerbyd
SELECT id_cerbyd FROM gyrrwr_cerbyd GROUP BY id_cerbyd ORDER BY count(*) ASC LIMIT 1	gyrrwr_cerbyd
SELECT id_cerbyd FROM gyrrwr_cerbyd GROUP BY id_cerbyd ORDER BY count(*) ASC LIMIT 1	gyrrwr_cerbyd
SELECT cyflymder_brig ,  pwer FROM cerbyd WHERE blwyddyn_adeiladu  =  1996	gyrrwr_cerbyd
SELECT cyflymder_brig ,  pwer FROM cerbyd WHERE blwyddyn_adeiladu  =  1996	gyrrwr_cerbyd
SELECT blwyddyn_adeiladu ,  model ,  adeiladwr FROM cerbyd	gyrrwr_cerbyd
SELECT blwyddyn_adeiladu ,  model ,  adeiladwr FROM cerbyd	gyrrwr_cerbyd
SELECT count(DISTINCT T1.id_gyrrwr) FROM gyrrwr_cerbyd AS T1 JOIN cerbyd AS T2 ON T1.id_cerbyd  =  T2.id_cerbyd WHERE T2.blwyddyn_adeiladu  =  2012	gyrrwr_cerbyd
SELECT count(DISTINCT T1.id_gyrrwr) FROM gyrrwr_cerbyd AS T1 JOIN cerbyd AS T2 ON T1.id_cerbyd  =  T2.id_cerbyd WHERE T2.blwyddyn_adeiladu  =  2012	gyrrwr_cerbyd
SELECT count(*) FROM gyrrwr WHERE cyfres_rasio  =  'NASCAR'	gyrrwr_cerbyd
SELECT count(*) FROM gyrrwr WHERE cyfres_rasio  =  'NASCAR'	gyrrwr_cerbyd
SELECT avg(cyflymder_brig) FROM cerbyd	gyrrwr_cerbyd
SELECT avg(cyflymder_brig) FROM cerbyd	gyrrwr_cerbyd
select distinct t1.enw from gyrrwr as t1 join gyrrwr_cerbyd as t2 on t1.id_gyrrwr  =  t2.id_gyrrwr join cerbyd as t3 on t2.id_cerbyd  =  t3.id_cerbyd where t3.pwer  >  5000	gyrrwr_cerbyd
SELECT DISTINCT T1.enw FROM gyrrwr AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_gyrrwr  =  T2.id_gyrrwr JOIN cerbyd AS T3 ON T2.id_cerbyd  =  T3.id_cerbyd WHERE T3.pwer  >  5000	gyrrwr_cerbyd
SELECT model FROM cerbyd WHERE cyfanswm_cynhyrchu  >  100 OR cyflymder_brig  >  150	gyrrwr_cerbyd
SELECT model FROM cerbyd WHERE cyfanswm_cynhyrchu  >  100 OR cyflymder_brig  >  150	gyrrwr_cerbyd
SELECT model ,  blwyddyn_adeiladu FROM cerbyd WHERE model LIKE '%DJ%'	gyrrwr_cerbyd
SELECT model ,  blwyddyn_adeiladu FROM cerbyd WHERE model LIKE '%DJ%'	gyrrwr_cerbyd
SELECT model FROM cerbyd EXCEPT SELECT T1.model FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd  =  T2.id_cerbyd	gyrrwr_cerbyd
SELECT model FROM cerbyd EXCEPT SELECT T1.model FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd  =  T2.id_cerbyd	gyrrwr_cerbyd
SELECT T1.id_cerbyd ,  T1.model FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd  =  T2.id_cerbyd GROUP BY T2.id_cerbyd HAVING count(*)  =  2 OR T1.adeiladwr  =  'Ziyang'	gyrrwr_cerbyd
SELECT T1.id_cerbyd ,  T1.model FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd  =  T2.id_cerbyd GROUP BY T2.id_cerbyd HAVING count(*)  =  2 OR T1.adeiladwr  =  'Ziyang'	gyrrwr_cerbyd
SELECT T1.id_cerbyd ,  T1.model FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd  =  T2.id_cerbyd JOIN gyrrwr AS T3 ON T2.id_gyrrwr  =  T3.id_gyrrwr WHERE T3.enw  =  'Jeff Gordon' UNION SELECT T1.id_cerbyd ,  T1.model FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd  =  T2.id_cerbyd GROUP BY T2.id_cerbyd HAVING count(*)  >  2	gyrrwr_cerbyd
SELECT T1.id_cerbyd ,  T1.model FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd  =  T2.id_cerbyd JOIN gyrrwr AS T3 ON T2.id_gyrrwr  =  T3.id_gyrrwr WHERE T3.enw  =  'Jeff Gordon' UNION SELECT T1.id_cerbyd ,  T1.model FROM cerbyd AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_cerbyd  =  T2.id_cerbyd GROUP BY T2.id_cerbyd HAVING count(*)  >  2	gyrrwr_cerbyd
SELECT count(*) FROM cerbyd WHERE cyflymder_brig  =  (SELECT max(cyflymder_brig) FROM cerbyd)	gyrrwr_cerbyd
SELECT count(*) FROM cerbyd WHERE cyflymder_brig  =  (SELECT max(cyflymder_brig) FROM cerbyd)	gyrrwr_cerbyd
SELECT enw FROM gyrrwr ORDER BY enw	gyrrwr_cerbyd
SELECT enw FROM gyrrwr ORDER BY enw	gyrrwr_cerbyd
SELECT count(*) ,  cyfres_rasio FROM gyrrwr GROUP BY cyfres_rasio	gyrrwr_cerbyd
SELECT count(*) ,  cyfres_rasio FROM gyrrwr GROUP BY cyfres_rasio	gyrrwr_cerbyd
SELECT T1.enw ,  T1.dinasyddiaeth FROM gyrrwr AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_gyrrwr  =  T2.id_gyrrwr JOIN cerbyd AS T3 ON T2.id_cerbyd  =  T3.id_cerbyd WHERE T3.model  =  'DJ1'	gyrrwr_cerbyd
SELECT T1.enw ,  T1.dinasyddiaeth FROM gyrrwr AS T1 JOIN gyrrwr_cerbyd AS T2 ON T1.id_gyrrwr  =  T2.id_gyrrwr JOIN cerbyd AS T3 ON T2.id_cerbyd  =  T3.id_cerbyd WHERE T3.model  =  'DJ1'	gyrrwr_cerbyd
SELECT count(*) FROM gyrrwr WHERE id_gyrrwr NOT IN ( SELECT id_gyrrwr FROM gyrrwr_cerbyd )	gyrrwr_cerbyd
SELECT count(*) FROM gyrrwr WHERE id_gyrrwr NOT IN ( SELECT id_gyrrwr FROM gyrrwr_cerbyd )	gyrrwr_cerbyd
SELECT count(*) FROM arholiadau	arholiadau_ar_lein
SELECT count(*) FROM arholiadau	arholiadau_ar_lein
select distinct cod_pwnc from arholiadau order by cod_pwnc asc	arholiadau_ar_lein
SELECT DISTINCT cod_pwnc FROM arholiadau ORDER BY cod_pwnc	arholiadau_ar_lein
SELECT dyddiad_arholiad ,  enw_arholiad FROM arholiadau WHERE cod_pwnc != 'Cronfa Ddata'	arholiadau_ar_lein
SELECT dyddiad_arholiad ,  enw_arholiad FROM arholiadau WHERE cod_pwnc != 'Cronfa Ddata'	arholiadau_ar_lein
SELECT dyddiad_arholiad FROM arholiadau WHERE cod_pwnc LIKE '%data%' ORDER BY dyddiad_arholiad DESC	arholiadau_ar_lein
SELECT dyddiad_arholiad FROM arholiadau WHERE cod_pwnc LIKE '%data%' ORDER BY dyddiad_arholiad DESC	arholiadau_ar_lein
SELECT cod_math_cwestiwn ,  COUNT(*) FROM cwestiynau GROUP BY cod_math_cwestiwn	arholiadau_ar_lein
SELECT cod_math_cwestiwn ,  COUNT(*) FROM cwestiynau GROUP BY cod_math_cwestiwn	arholiadau_ar_lein
SELECT DISTINCT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau  =  "Arferol"	arholiadau_ar_lein
SELECT DISTINCT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau  =  "Arferol"	arholiadau_ar_lein
SELECT count(DISTINCT sylwadau) FROM atebion_myfyriwr	arholiadau_ar_lein
SELECT count(DISTINCT sylwadau) FROM atebion_myfyriwr	arholiadau_ar_lein
SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr GROUP BY testun_ateb_myfyriwr ORDER BY COUNT(*) DESC	arholiadau_ar_lein
SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr GROUP BY testun_ateb_myfyriwr ORDER BY COUNT(*) DESC	arholiadau_ar_lein
SELECT T2.enw_cyntaf ,  T1.dyddiad_ateb FROM atebion_myfyriwr AS T1 JOIN myfyrwyr AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr	arholiadau_ar_lein
SELECT T2.enw_cyntaf ,  T1.dyddiad_ateb FROM atebion_myfyriwr AS T1 JOIN myfyrwyr AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr	arholiadau_ar_lein
SELECT T2.cyfeiriad_e_bost ,  T1.dyddiad_ateb FROM atebion_myfyriwr AS T1 JOIN myfyrwyr AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr ORDER BY T1.dyddiad_ateb DESC	arholiadau_ar_lein
SELECT T2.cyfeiriad_e_bost ,  T1.dyddiad_ateb FROM atebion_myfyriwr AS T1 JOIN myfyrwyr AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr ORDER BY T1.dyddiad_ateb DESC	arholiadau_ar_lein
SELECT asesiad FROM asesiadau_myfyriwr GROUP BY asesiad ORDER BY COUNT(*) ASC LIMIT 1	arholiadau_ar_lein
SELECT asesiad FROM asesiadau_myfyriwr GROUP BY asesiad ORDER BY COUNT(*) ASC LIMIT 1	arholiadau_ar_lein
SELECT T2.enw_cyntaf FROM atebion_myfyriwr AS T1 JOIN myfyrwyr AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING COUNT(*)  >=  2	arholiadau_ar_lein
SELECT T2.enw_cyntaf FROM atebion_myfyriwr AS T1 JOIN myfyrwyr AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING COUNT(*)  >=  2	arholiadau_ar_lein
SELECT testun_ateb_dilys FROM atebion_dilys GROUP BY testun_ateb_dilys ORDER BY COUNT(*) DESC LIMIT 1	arholiadau_ar_lein
SELECT testun_ateb_dilys FROM atebion_dilys GROUP BY testun_ateb_dilys ORDER BY COUNT(*) DESC LIMIT 1	arholiadau_ar_lein
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu != "M"	arholiadau_ar_lein
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu != "M"	arholiadau_ar_lein
SELECT rhywedd_mfu ,  COUNT(*) FROM myfyrwyr GROUP BY rhywedd_mfu	arholiadau_ar_lein
SELECT rhywedd_mfu ,  COUNT(*) FROM myfyrwyr GROUP BY rhywedd_mfu	arholiadau_ar_lein
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu  =  "F" OR rhywedd_mfu  =  "M"	arholiadau_ar_lein
SELECT cyfenw FROM myfyrwyr WHERE rhywedd_mfu  =  "F" OR rhywedd_mfu  =  "M"	arholiadau_ar_lein
SELECT enw_cyntaf FROM myfyrwyr WHERE id_myfyriwr NOT IN (SELECT id_myfyriwr FROM atebion_myfyriwr)	arholiadau_ar_lein
SELECT enw_cyntaf FROM myfyrwyr WHERE id_myfyriwr NOT IN (SELECT id_myfyriwr FROM atebion_myfyriwr)	arholiadau_ar_lein
SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau  =  "Arferol" INTERSECT SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau  =  "Absennol"	arholiadau_ar_lein
SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau  =  "Arferol" INTERSECT SELECT testun_ateb_myfyriwr FROM atebion_myfyriwr WHERE sylwadau  =  "Absennol"	arholiadau_ar_lein
SELECT cod_math_cwestiwn FROM cwestiynau GROUP BY cod_math_cwestiwn HAVING count(*)  >=  3	arholiadau_ar_lein
SELECT cod_math_cwestiwn FROM cwestiynau GROUP BY cod_math_cwestiwn HAVING count(*)  >=  3	arholiadau_ar_lein
SELECT * FROM myfyrwyr	arholiadau_ar_lein
SELECT * FROM myfyrwyr	arholiadau_ar_lein
SELECT count(*) FROM cyfeiriadau	cwsmeriaid_ac_archebion
SELECT count(*) FROM cyfeiriadau	cwsmeriaid_ac_archebion
SELECT id_cyfeiriad ,  manylion_cyfeiriad FROM cyfeiriadau	cwsmeriaid_ac_archebion
SELECT id_cyfeiriad ,  manylion_cyfeiriad FROM cyfeiriadau	cwsmeriaid_ac_archebion
SELECT count(*) FROM cynhyrchion	cwsmeriaid_ac_archebion
SELECT count(*) FROM cynhyrchion	cwsmeriaid_ac_archebion
SELECT id_cynnyrch ,  cod_math_cynnyrch ,  enw_cynnyrch FROM cynhyrchion	cwsmeriaid_ac_archebion
SELECT id_cynnyrch ,  cod_math_cynnyrch ,  enw_cynnyrch FROM cynhyrchion	cwsmeriaid_ac_archebion
SELECT pris_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch  =  "Monitor"	cwsmeriaid_ac_archebion
SELECT pris_cynnyrch FROM cynhyrchion WHERE enw_cynnyrch  =  "Monitor"	cwsmeriaid_ac_archebion
SELECT min(pris_cynnyrch) ,  avg(pris_cynnyrch) ,  max(pris_cynnyrch) FROM cynhyrchion	cwsmeriaid_ac_archebion
SELECT min(pris_cynnyrch) ,  avg(pris_cynnyrch) ,  max(pris_cynnyrch) FROM cynhyrchion	cwsmeriaid_ac_archebion
SELECT avg(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch  =  "Dillad"	cwsmeriaid_ac_archebion
SELECT avg(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch  =  "Dillad"	cwsmeriaid_ac_archebion
SELECT count(*) FROM cynhyrchion WHERE cod_math_cynnyrch  =  "Caledwedd"	cwsmeriaid_ac_archebion
SELECT count(*) FROM cynhyrchion WHERE cod_math_cynnyrch  =  "Caledwedd"	cwsmeriaid_ac_archebion
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch  >  (SELECT avg(pris_cynnyrch) FROM cynhyrchion)	cwsmeriaid_ac_archebion
SELECT enw_cynnyrch FROM cynhyrchion WHERE pris_cynnyrch  >  (SELECT avg(pris_cynnyrch) FROM cynhyrchion)	cwsmeriaid_ac_archebion
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch  =  "Caledwedd" AND pris_cynnyrch  >  (SELECT avg(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch  =  "Caledwedd")	cwsmeriaid_ac_archebion
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch  =  "Caledwedd" AND pris_cynnyrch  >  (SELECT avg(pris_cynnyrch) FROM cynhyrchion WHERE cod_math_cynnyrch  =  "Caledwedd")	cwsmeriaid_ac_archebion
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch  =  "Dillad" ORDER BY pris_cynnyrch DESC LIMIT 1	cwsmeriaid_ac_archebion
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch  =  "Dillad" ORDER BY pris_cynnyrch DESC LIMIT 1	cwsmeriaid_ac_archebion
SELECT id_cynnyrch ,  enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch  =  "Caledwedd" ORDER BY pris_cynnyrch ASC LIMIT 1	cwsmeriaid_ac_archebion
SELECT id_cynnyrch ,  enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch  =  "Caledwedd" ORDER BY pris_cynnyrch ASC LIMIT 1	cwsmeriaid_ac_archebion
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch DESC	cwsmeriaid_ac_archebion
SELECT enw_cynnyrch FROM cynhyrchion ORDER BY pris_cynnyrch DESC	cwsmeriaid_ac_archebion
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch  =  "Caledwedd" ORDER BY pris_cynnyrch ASC	cwsmeriaid_ac_archebion
SELECT enw_cynnyrch FROM cynhyrchion WHERE cod_math_cynnyrch  =  "Caledwedd" ORDER BY pris_cynnyrch ASC	cwsmeriaid_ac_archebion
SELECT cod_math_cynnyrch ,  count(*) FROM cynhyrchion GROUP BY cod_math_cynnyrch	cwsmeriaid_ac_archebion
SELECT cod_math_cynnyrch ,  count(*) FROM cynhyrchion GROUP BY cod_math_cynnyrch	cwsmeriaid_ac_archebion
SELECT cod_math_cynnyrch ,  avg(pris_cynnyrch) FROM cynhyrchion GROUP BY cod_math_cynnyrch	cwsmeriaid_ac_archebion
SELECT cod_math_cynnyrch ,  avg(pris_cynnyrch) FROM cynhyrchion GROUP BY cod_math_cynnyrch	cwsmeriaid_ac_archebion
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch HAVING count(*)  >=  2	cwsmeriaid_ac_archebion
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch HAVING count(*)  >=  2	cwsmeriaid_ac_archebion
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY count(*) DESC LIMIT 1	cwsmeriaid_ac_archebion
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY count(*) DESC LIMIT 1	cwsmeriaid_ac_archebion
SELECT count(*) FROM cwsmeriaid	cwsmeriaid_ac_archebion
SELECT count(*) FROM cwsmeriaid	cwsmeriaid_ac_archebion
SELECT id_cwsmer ,  enw_cwsmer FROM cwsmeriaid	cwsmeriaid_ac_archebion
SELECT id_cwsmer ,  enw_cwsmer FROM cwsmeriaid	cwsmeriaid_ac_archebion
SELECT cyfeiriad_cwsmer ,  ffon_cwsmer ,  e_bost_cwsmer FROM cwsmeriaid WHERE enw_cwsmer  =  "Jeromy"	cwsmeriaid_ac_archebion
SELECT cyfeiriad_cwsmer ,  ffon_cwsmer ,  e_bost_cwsmer FROM cwsmeriaid WHERE enw_cwsmer  =  "Jeromy"	cwsmeriaid_ac_archebion
SELECT cod_dull_talu ,  count(*) FROM cwsmeriaid GROUP BY cod_dull_talu	cwsmeriaid_ac_archebion
SELECT cod_dull_talu ,  count(*) FROM cwsmeriaid GROUP BY cod_dull_talu	cwsmeriaid_ac_archebion
SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY count(*) DESC LIMIT 1	cwsmeriaid_ac_archebion
SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY count(*) DESC LIMIT 1	cwsmeriaid_ac_archebion
SELECT enw_cwsmer FROM cwsmeriaid WHERE cod_dull_talu  =  ( SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY count(*) ASC LIMIT 1)	cwsmeriaid_ac_archebion
SELECT enw_cwsmer FROM cwsmeriaid WHERE cod_dull_talu  =  ( SELECT cod_dull_talu FROM cwsmeriaid GROUP BY cod_dull_talu ORDER BY count(*) ASC LIMIT 1)	cwsmeriaid_ac_archebion
SELECT cod_dull_talu ,  rhif_cwsmer FROM cwsmeriaid WHERE enw_cwsmer  =  "Jeromy"	cwsmeriaid_ac_archebion
SELECT cod_dull_talu ,  rhif_cwsmer FROM cwsmeriaid WHERE enw_cwsmer  =  "Jeromy"	cwsmeriaid_ac_archebion
SELECT DISTINCT cod_dull_talu FROM cwsmeriaid	cwsmeriaid_ac_archebion
SELECT DISTINCT cod_dull_talu FROM cwsmeriaid	cwsmeriaid_ac_archebion
SELECT id_cynnyrch ,  cod_math_cynnyrch FROM cynhyrchion ORDER BY enw_cynnyrch	cwsmeriaid_ac_archebion
SELECT id_cynnyrch ,  cod_math_cynnyrch FROM cynhyrchion ORDER BY enw_cynnyrch	cwsmeriaid_ac_archebion
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY count(*) ASC LIMIT 1	cwsmeriaid_ac_archebion
SELECT cod_math_cynnyrch FROM cynhyrchion GROUP BY cod_math_cynnyrch ORDER BY count(*) ASC LIMIT 1	cwsmeriaid_ac_archebion
SELECT count(*) FROM archebion_cwsmeriaid	cwsmeriaid_ac_archebion
SELECT count(*) FROM archebion_cwsmeriaid	cwsmeriaid_ac_archebion
SELECT id_archeb ,  dyddiad_archeb ,  cod_statws_archeb FROM archebion_cwsmeriaid AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer WHERE T2.enw_cwsmer  =  "Jeromy"	cwsmeriaid_ac_archebion
SELECT id_archeb ,  dyddiad_archeb ,  cod_statws_archeb FROM archebion_cwsmeriaid AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer WHERE T2.enw_cwsmer  =  "Jeromy"	cwsmeriaid_ac_archebion
SELECT T2.enw_cwsmer ,  T1.id_cwsmer ,  count(*) FROM archebion_cwsmeriaid AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer GROUP BY T1.id_cwsmer	cwsmeriaid_ac_archebion
SELECT T2.enw_cwsmer ,  T1.id_cwsmer ,  count(*) FROM archebion_cwsmeriaid AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer GROUP BY T1.id_cwsmer	cwsmeriaid_ac_archebion
SELECT T1.id_cwsmer ,  T2.enw_cwsmer ,  T2.ffon_cwsmer ,  T2.e_bost_cwsmer FROM archebion_cwsmeriaid AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer GROUP BY T1.id_cwsmer ORDER BY count(*) DESC LIMIT 1	cwsmeriaid_ac_archebion
SELECT T1.id_cwsmer ,  T2.enw_cwsmer ,  T2.ffon_cwsmer ,  T2.e_bost_cwsmer FROM archebion_cwsmeriaid AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer GROUP BY T1.id_cwsmer ORDER BY count(*) DESC LIMIT 1	cwsmeriaid_ac_archebion
SELECT cod_statws_archeb ,  count(*) FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb	cwsmeriaid_ac_archebion
SELECT cod_statws_archeb ,  count(*) FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb	cwsmeriaid_ac_archebion
SELECT cod_statws_archeb FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY count(*) DESC LIMIT 1	cwsmeriaid_ac_archebion
SELECT cod_statws_archeb FROM archebion_cwsmeriaid GROUP BY cod_statws_archeb ORDER BY count(*) DESC LIMIT 1	cwsmeriaid_ac_archebion
SELECT count(*) FROM cwsmeriaid WHERE id_cwsmer NOT IN  ( SELECT id_cwsmer FROM archebion_cwsmeriaid)	cwsmeriaid_ac_archebion
SELECT count(*) FROM cwsmeriaid WHERE id_cwsmer NOT IN  ( SELECT id_cwsmer FROM archebion_cwsmeriaid)	cwsmeriaid_ac_archebion
SELECT enw_cynnyrch FROM cynhyrchion EXCEPT SELECT T1.enw_cynnyrch FROM cynhyrchion AS t1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch  =  T2.id_cynnyrch	cwsmeriaid_ac_archebion
SELECT enw_cynnyrch FROM cynhyrchion EXCEPT SELECT T1.enw_cynnyrch FROM cynhyrchion AS t1 JOIN eitemau_archeb AS T2 ON T1.id_cynnyrch  =  T2.id_cynnyrch	cwsmeriaid_ac_archebion
SELECT sum(maint_archeb) FROM eitemau_archeb AS T1 JOIN cynhyrchion AS T2 ON T1.id_cynnyrch  =  T2.id_cynnyrch WHERE T2.enw_cynnyrch  =  "Monitor"	cwsmeriaid_ac_archebion
SELECT sum(maint_archeb) FROM eitemau_archeb AS T1 JOIN cynhyrchion AS T2 ON T1.id_cynnyrch  =  T2.id_cynnyrch WHERE T2.enw_cynnyrch  =  "Monitor"	cwsmeriaid_ac_archebion
SELECT count(DISTINCT T3.id_cwsmer) FROM eitemau_archeb AS T1 JOIN cynhyrchion AS T2 ON T1.id_cynnyrch  =  T2.id_cynnyrch JOIN archebion_cwsmeriaid AS T3 ON T3.id_archeb  =  T1.id_archeb WHERE T2.enw_cynnyrch  =  "Monitor"	cwsmeriaid_ac_archebion
SELECT count(DISTINCT T3.id_cwsmer) FROM eitemau_archeb AS T1 JOIN cynhyrchion AS T2 ON T1.id_cynnyrch  =  T2.id_cynnyrch JOIN archebion_cwsmeriaid AS T3 ON T3.id_archeb  =  T1.id_archeb WHERE T2.enw_cynnyrch  =  "Monitor"	cwsmeriaid_ac_archebion
SELECT count(DISTINCT id_cwsmer) FROM archebion_cwsmeriaid	cwsmeriaid_ac_archebion
SELECT count(DISTINCT id_cwsmer) FROM archebion_cwsmeriaid	cwsmeriaid_ac_archebion
SELECT id_cwsmer FROM cwsmeriaid EXCEPT SELECT id_cwsmer FROM archebion_cwsmeriaid	cwsmeriaid_ac_archebion
SELECT id_cwsmer FROM cwsmeriaid EXCEPT SELECT id_cwsmer FROM archebion_cwsmeriaid	cwsmeriaid_ac_archebion
SELECT T1.dyddiad_archeb ,  T1.id_archeb FROM archebion_cwsmeriaid AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb  =  T2.id_archeb WHERE T2.maint_archeb  >  6 UNION SELECT T1.dyddiad_archeb ,  T1.id_archeb FROM archebion_cwsmeriaid AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb  =  T2.id_archeb GROUP BY T1.id_archeb HAVING count(*)  >  3;	cwsmeriaid_ac_archebion
SELECT T1.dyddiad_archeb ,  T1.id_archeb FROM archebion_cwsmeriaid AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb  =  T2.id_archeb WHERE T2.maint_archeb  >  6 UNION SELECT T1.dyddiad_archeb ,  T1.id_archeb FROM archebion_cwsmeriaid AS T1 JOIN eitemau_archeb AS T2 ON T1.id_archeb  =  T2.id_archeb GROUP BY T1.id_archeb HAVING count(*)  >  3;	cwsmeriaid_ac_archebion
SELECT count(*) FROM adeilad	adeilad_rhanbarth
SELECT count(*) FROM adeilad	adeilad_rhanbarth
SELECT enw FROM adeilad ORDER BY nifer_lloriau ASC	adeilad_rhanbarth
SELECT enw FROM adeilad ORDER BY nifer_lloriau ASC	adeilad_rhanbarth
SELECT cyfeiriad FROM adeilad ORDER BY blwyddyn_cwblhau DESC	adeilad_rhanbarth
SELECT cyfeiriad FROM adeilad ORDER BY blwyddyn_cwblhau DESC	adeilad_rhanbarth
SELECT max(nifer_lloriau) FROM adeilad WHERE blwyddyn_cwblhau != "1980"	adeilad_rhanbarth
SELECT max(nifer_lloriau) FROM adeilad WHERE blwyddyn_cwblhau != "1980"	adeilad_rhanbarth
SELECT avg(poblogaeth) FROM rhanbarth	adeilad_rhanbarth
SELECT avg(poblogaeth) FROM rhanbarth	adeilad_rhanbarth
SELECT enw FROM rhanbarth ORDER BY enw ASC	adeilad_rhanbarth
SELECT enw FROM rhanbarth ORDER BY enw ASC	adeilad_rhanbarth
SELECT prifddinas FROM rhanbarth WHERE arwynebedd  >  10000	adeilad_rhanbarth
SELECT prifddinas FROM rhanbarth WHERE arwynebedd  >  10000	adeilad_rhanbarth
SELECT prifddinas FROM rhanbarth ORDER BY poblogaeth DESC LIMIT 1	adeilad_rhanbarth
SELECT prifddinas FROM rhanbarth ORDER BY poblogaeth DESC LIMIT 1	adeilad_rhanbarth
SELECT enw FROM rhanbarth ORDER BY arwynebedd DESC LIMIT 5	adeilad_rhanbarth
SELECT enw FROM rhanbarth ORDER BY arwynebedd DESC LIMIT 5	adeilad_rhanbarth
SELECT T1.enw ,  T2.enw FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth  =  T2.id_rhanbarth	adeilad_rhanbarth
SELECT T1.enw ,  T2.enw FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth  =  T2.id_rhanbarth	adeilad_rhanbarth
SELECT T2.enw FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth  =  T2.id_rhanbarth GROUP BY T1.id_rhanbarth HAVING COUNT(*)  >  1	adeilad_rhanbarth
SELECT T2.enw FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth  =  T2.id_rhanbarth GROUP BY T1.id_rhanbarth HAVING COUNT(*)  >  1	adeilad_rhanbarth
SELECT T2.prifddinas FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth  =  T2.id_rhanbarth GROUP BY T1.id_rhanbarth ORDER BY COUNT(*) DESC LIMIT 1	adeilad_rhanbarth
SELECT T2.prifddinas FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth  =  T2.id_rhanbarth GROUP BY T1.id_rhanbarth ORDER BY COUNT(*) DESC LIMIT 1	adeilad_rhanbarth
SELECT T1.cyfeiriad ,  T2.prifddinas FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth  =  T2.id_rhanbarth	adeilad_rhanbarth
SELECT T1.cyfeiriad ,  T2.prifddinas FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth  =  T2.id_rhanbarth	adeilad_rhanbarth
SELECT T1.nifer_lloriau FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth  =  T2.id_rhanbarth WHERE T2.enw  =  "Abruzzo"	adeilad_rhanbarth
SELECT T1.nifer_lloriau FROM adeilad AS T1 JOIN rhanbarth AS T2 ON T1.id_rhanbarth  =  T2.id_rhanbarth WHERE T2.enw  =  "Abruzzo"	adeilad_rhanbarth
SELECT blwyddyn_cwblhau ,  COUNT(*) FROM adeilad GROUP BY blwyddyn_cwblhau	adeilad_rhanbarth
SELECT blwyddyn_cwblhau ,  COUNT(*) FROM adeilad GROUP BY blwyddyn_cwblhau	adeilad_rhanbarth
SELECT blwyddyn_cwblhau FROM adeilad GROUP BY blwyddyn_cwblhau ORDER BY COUNT(*) DESC LIMIT 1	adeilad_rhanbarth
SELECT blwyddyn_cwblhau FROM adeilad GROUP BY blwyddyn_cwblhau ORDER BY COUNT(*) DESC LIMIT 1	adeilad_rhanbarth
SELECT enw FROM rhanbarth WHERE id_rhanbarth NOT IN (SELECT id_rhanbarth FROM adeilad)	adeilad_rhanbarth
SELECT enw FROM rhanbarth WHERE id_rhanbarth NOT IN (SELECT id_rhanbarth FROM adeilad)	adeilad_rhanbarth
SELECT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau  >  20 INTERSECT SELECT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau  <  15	adeilad_rhanbarth
SELECT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau  >  20 INTERSECT SELECT blwyddyn_cwblhau FROM adeilad WHERE nifer_lloriau  <  15	adeilad_rhanbarth
SELECT DISTINCT cyfeiriad FROM adeilad	adeilad_rhanbarth
SELECT DISTINCT cyfeiriad FROM adeilad	adeilad_rhanbarth
SELECT blwyddyn_cwblhau FROM adeilad ORDER BY nifer_lloriau DESC	adeilad_rhanbarth
SELECT blwyddyn_cwblhau FROM adeilad ORDER BY nifer_lloriau DESC	adeilad_rhanbarth
select manylion_sianel from sianeli order by manylion_sianel	shifft_llywodraeth
select manylion_sianel from sianeli order by manylion_sianel	shifft_llywodraeth
SELECT count(*) FROM gwasanaethau	shifft_llywodraeth
SELECT count(*) FROM gwasanaethau	shifft_llywodraeth
SELECT cod_math_haen_ddadansoddol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol ORDER BY count(*) DESC LIMIT 1	shifft_llywodraeth
SELECT cod_math_haen_ddadansoddol FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol ORDER BY count(*) DESC LIMIT 1	shifft_llywodraeth
SELECT t3.manylion_gwasanaeth FROM cwsmeriaid AS t1 JOIN cwsmeriaid_a_gwasanaethau AS t2 ON t1.id_cwsmer  =  t2.id_cwsmer JOIN gwasanaethau AS t3 ON t2.id_gwasanaeth  =  t3.id_gwasanaeth WHERE t1.manylion_cwsmer  =  "Hardy Kutch"	shifft_llywodraeth
SELECT t3.manylion_gwasanaeth FROM cwsmeriaid AS t1 JOIN cwsmeriaid_a_gwasanaethau AS t2 ON t1.id_cwsmer  =  t2.id_cwsmer JOIN gwasanaethau AS t3 ON t2.id_gwasanaeth  =  t3.id_gwasanaeth WHERE t1.manylion_cwsmer  =  "Hardy Kutch"	shifft_llywodraeth
select t1.manylion_gwasanaeth from gwasanaethau as t1 join cwsmeriaid_a_gwasanaethau as t2 on t1.id_gwasanaeth  =  t2.id_gwasanaeth group by t1.manylion_gwasanaeth having count(*)  >  3	shifft_llywodraeth
SELECT t1.manylion_gwasanaeth FROM gwasanaethau AS t1 JOIN cwsmeriaid_a_gwasanaethau AS t2 ON t1.id_gwasanaeth  =  t2.id_gwasanaeth GROUP BY t1.manylion_gwasanaeth HAVING count(*)  >  3	shifft_llywodraeth
SELECT t1.manylion_cwsmer FROM cwsmeriaid AS t1 JOIN cwsmeriaid_a_gwasanaethau AS t2 ON t1.id_cwsmer  =  t2.id_cwsmer GROUP BY t1.manylion_cwsmer ORDER BY count(*) DESC LIMIT 1	shifft_llywodraeth
select t1.manylion_cwsmer from cwsmeriaid as t1 join cwsmeriaid_a_gwasanaethau as t2 on t1.id_cwsmer  =  t2.id_cwsmer group by t1.manylion_cwsmer order by count(*) desc limit 1	shifft_llywodraeth
select t1.manylion_cwsmer from cwsmeriaid as t1 join cwsmeriaid_a_gwasanaethau as t2 on t1.id_cwsmer  =  t2.id_cwsmer group by t1.manylion_cwsmer order by count(*) desc limit 1	shifft_llywodraeth
select t1.manylion_cwsmer from cwsmeriaid as t1 join cwsmeriaid_a_gwasanaethau as t2 on t1.id_cwsmer  =  t2.id_cwsmer group by t1.manylion_cwsmer order by count(*) desc limit 1	shifft_llywodraeth
select manylion_cwsmer from cwsmeriaid where id_cwsmer not in (select id_cwsmer from cwsmeriaid_a_gwasanaethau)	shifft_llywodraeth
select manylion_cwsmer from cwsmeriaid where id_cwsmer not in (select id_cwsmer from cwsmeriaid_a_gwasanaethau)	shifft_llywodraeth
select distinct t1.manylion_cwsmer from cwsmeriaid as t1 join cwsmeriaid_a_gwasanaethau as t2 on t1.id_cwsmer  =  t2.id_cwsmer where t2.id_gwasanaeth  =  (select id_gwasanaeth from gwasanaethau group by id_gwasanaeth order by count(*) asc limit 1)	shifft_llywodraeth
select distinct t1.manylion_cwsmer from cwsmeriaid as t1 join cwsmeriaid_a_gwasanaethau as t2 on t1.id_cwsmer  =  t2.id_cwsmer where t2.id_gwasanaeth  =  (select id_gwasanaeth from gwasanaethau group by id_gwasanaeth order by count(*) asc limit 1)	shifft_llywodraeth
SELECT count(DISTINCT manylion_cwsmeriaid_a_gwasanaethau) FROM cwsmeriaid_a_gwasanaethau	shifft_llywodraeth
SELECT count(DISTINCT manylion_cwsmeriaid_a_gwasanaethau) FROM cwsmeriaid_a_gwasanaethau	shifft_llywodraeth
SELECT manylion_cwsmer FROM cwsmeriaid WHERE manylion_cwsmer LIKE "%Kutch%"	shifft_llywodraeth
SELECT manylion_cwsmer FROM cwsmeriaid WHERE manylion_cwsmer LIKE "%Kutch%"	shifft_llywodraeth
SELECT DISTINCT t3.manylion_gwasanaeth FROM cwsmeriaid AS t1 JOIN cwsmeriaid_a_gwasanaethau AS t2 ON t1.id_cwsmer  =  t2.id_cwsmer JOIN gwasanaethau AS t3 ON t2.id_gwasanaeth  =  t3.id_gwasanaeth JOIN rhyngweithiadau_cwsmer AS t4 ON t3.id_gwasanaeth  =  t4.id_gwasanaeth WHERE t1.manylion_cwsmer  =  "Hardy Kutch" OR t4.manylion_gwasanaethau_a_sianeli  =  "da"	shifft_llywodraeth
SELECT DISTINCT t3.manylion_gwasanaeth FROM cwsmeriaid AS t1 JOIN cwsmeriaid_a_gwasanaethau AS t2 ON t1.id_cwsmer  =  t2.id_cwsmer JOIN gwasanaethau AS t3 ON t2.id_gwasanaeth  =  t3.id_gwasanaeth JOIN rhyngweithiadau_cwsmer AS t4 ON t3.id_gwasanaeth  =  t4.id_gwasanaeth WHERE t1.manylion_cwsmer  =  "Hardy Kutch" OR t4.manylion_gwasanaethau_a_sianeli  =  "da"	shifft_llywodraeth
SELECT DISTINCT t3.manylion_gwasanaeth FROM cwsmeriaid AS t1 JOIN cwsmeriaid_a_gwasanaethau AS t2 ON t1.id_cwsmer  =  t2.id_cwsmer JOIN gwasanaethau AS t3 ON t2.id_gwasanaeth  =  t3.id_gwasanaeth JOIN rhyngweithiadau_cwsmer AS t4 ON t3.id_gwasanaeth  =  t4.id_gwasanaeth WHERE t1.manylion_cwsmer  =  "Hardy Kutch" AND t4.manylion_gwasanaethau_a_sianeli  =  "gwael"	shifft_llywodraeth
SELECT DISTINCT t3.manylion_gwasanaeth FROM cwsmeriaid AS t1 JOIN cwsmeriaid_a_gwasanaethau AS t2 ON t1.id_cwsmer  =  t2.id_cwsmer JOIN gwasanaethau AS t3 ON t2.id_gwasanaeth  =  t3.id_gwasanaeth JOIN rhyngweithiadau_cwsmer AS t4 ON t3.id_gwasanaeth  =  t4.id_gwasanaeth WHERE t1.manylion_cwsmer  =  "Hardy Kutch" AND t4.manylion_gwasanaethau_a_sianeli  =  "gwael"	shifft_llywodraeth
select distinct t1.manylion_gwasanaeth from gwasanaethau as t1 join rhyngweithiadau_cwsmer as t2 on t1.id_gwasanaeth  =  t2.id_gwasanaeth join sianeli as t3 on t2.id_sianel  =  t3.id_sianel where t3.manylion_sianel  =  "15 ij"	shifft_llywodraeth
SELECT DISTINCT t1.manylion_gwasanaeth FROM gwasanaethau AS t1 JOIN rhyngweithiadau_cwsmer AS t2 ON t1.id_gwasanaeth  =  t2.id_gwasanaeth JOIN sianeli AS t3 ON t2.id_sianel  =  t3.id_sianel WHERE t3.manylion_sianel  =  "15 ij"	shifft_llywodraeth
select t1.manylion_cwsmer from cwsmeriaid as t1 join rhyngweithiadau_cwsmer as t2 on t1.id_cwsmer  =  t2.id_cwsmer where t2.cod_statws  =  "sownd" and manylion_gwasanaethau_a_sianeli  =  "gwael"	shifft_llywodraeth
SELECT t1.manylion_cwsmer FROM cwsmeriaid AS t1 JOIN rhyngweithiadau_cwsmer AS t2 ON t1.id_cwsmer  =  t2.id_cwsmer WHERE t2.cod_statws  =  "Sownd" AND manylion_gwasanaethau_a_sianeli  =  "gwael"	shifft_llywodraeth
SELECT count(*) FROM platfform_integreiddio WHERE manylion_platfform_integreiddio  =  "Llwyddiant"	shifft_llywodraeth
SELECT count(*) FROM platfform_integreiddio WHERE manylion_platfform_integreiddio  =  "Llwyddiant"	shifft_llywodraeth
select distinct t1.manylion_cwsmer from cwsmeriaid as t1 join rhyngweithiadau_cwsmer as t2 on t1.id_cwsmer  =  t2.id_cwsmer join platfform_integreiddio as t3 where t3.manylion_platfform_integreiddio  =  "methu"	shifft_llywodraeth
SELECT DISTINCT t1.manylion_cwsmer FROM cwsmeriaid AS t1 JOIN rhyngweithiadau_cwsmer AS t2 ON t1.id_cwsmer  =  t2.id_cwsmer JOIN platfform_integreiddio AS t3 WHERE t3.manylion_platfform_integreiddio  =  "Methu"	shifft_llywodraeth
select manylion_gwasanaeth from gwasanaethau except select t2.manylion_gwasanaeth from cwsmeriaid_a_gwasanaethau as t1 join gwasanaethau as t2 on t1.id_gwasanaeth  =  t2.id_gwasanaeth	shifft_llywodraeth
select manylion_gwasanaeth from gwasanaethau except select t2.manylion_gwasanaeth from cwsmeriaid_a_gwasanaethau as t1 join gwasanaethau as t2 on t1.id_gwasanaeth  =  t2.id_gwasanaeth	shifft_llywodraeth
SELECT cod_math_haen_ddadansoddol ,  count(*) FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol	shifft_llywodraeth
SELECT cod_math_haen_ddadansoddol ,  count(*) FROM haen_ddadansoddol GROUP BY cod_math_haen_ddadansoddol	shifft_llywodraeth
select distinct t1.manylion_gwasanaeth from gwasanaethau as t1 join cwsmeriaid_a_gwasanaethau as t2 on t1.id_gwasanaeth  =  t2.id_gwasanaeth where t2.manylion_cwsmeriaid_a_gwasanaethau  =  "anfodlon"	shifft_llywodraeth
SELECT DISTINCT t1.manylion_gwasanaeth FROM gwasanaethau AS t1 JOIN cwsmeriaid_a_gwasanaethau AS t2 ON t1.id_gwasanaeth  =  t2.id_gwasanaeth WHERE t2.manylion_cwsmeriaid_a_gwasanaethau  =  "Anfodlon"	shifft_llywodraeth
SELECT count(*) FROM cerbydau	rhentu_cerbyd
SELECT count(*) FROM cerbydau	rhentu_cerbyd
SELECT enw FROM cerbydau ORDER BY blwyddyn_model DESC	rhentu_cerbyd
SELECT enw FROM cerbydau ORDER BY blwyddyn_model DESC	rhentu_cerbyd
SELECT DISTINCT math_o_system_yriant FROM cerbydau	rhentu_cerbyd
SELECT DISTINCT math_o_system_yriant FROM cerbydau	rhentu_cerbyd
SELECT enw ,  math_o_system_yriant ,  cost_flynyddol_tanwydd FROM cerbydau WHERE blwyddyn_model  =  2013 OR blwyddyn_model  =  2014	rhentu_cerbyd
SELECT enw ,  math_o_system_yriant ,  cost_flynyddol_tanwydd FROM cerbydau WHERE blwyddyn_model  =  2013 OR blwyddyn_model  =  2014	rhentu_cerbyd
SELECT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model  =  2014 INTERSECT SELECT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model  =  2013	rhentu_cerbyd
SELECT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model  =  2014 INTERSECT SELECT math_o_system_yriant FROM cerbydau WHERE blwyddyn_model  =  2013	rhentu_cerbyd
SELECT math_o_system_yriant ,  count(*) FROM cerbydau GROUP BY math_o_system_yriant	rhentu_cerbyd
SELECT math_o_system_yriant ,  count(*) FROM cerbydau GROUP BY math_o_system_yriant	rhentu_cerbyd
SELECT math_o_system_yriant FROM cerbydau GROUP BY math_o_system_yriant ORDER BY count(*) DESC LIMIT 1	rhentu_cerbyd
SELECT math_o_system_yriant FROM cerbydau GROUP BY math_o_system_yriant ORDER BY count(*) DESC LIMIT 1	rhentu_cerbyd
SELECT min(cost_flynyddol_tanwydd) ,  max(cost_flynyddol_tanwydd) ,  avg(cost_flynyddol_tanwydd) FROM cerbydau	rhentu_cerbyd
SELECT min(cost_flynyddol_tanwydd) ,  max(cost_flynyddol_tanwydd) ,  avg(cost_flynyddol_tanwydd) FROM cerbydau	rhentu_cerbyd
SELECT enw ,  blwyddyn_model FROM cerbydau WHERE cyfradd_economi_tanwydd_dinas  <=  cyfradd_economi_tanwydd_priffordd	rhentu_cerbyd
SELECT enw ,  blwyddyn_model FROM cerbydau WHERE cyfradd_economi_tanwydd_dinas  <=  cyfradd_economi_tanwydd_priffordd	rhentu_cerbyd
SELECT math_o_system_yriant ,  avg(cost_flynyddol_tanwydd) FROM cerbydau GROUP BY math_o_system_yriant HAVING count(*)  >=  2	rhentu_cerbyd
SELECT math_o_system_yriant ,  avg(cost_flynyddol_tanwydd) FROM cerbydau GROUP BY math_o_system_yriant HAVING count(*)  >=  2	rhentu_cerbyd
SELECT enw ,  oedran ,  credyd_aelodaeth FROM cwsmeriaid	rhentu_cerbyd
SELECT enw ,  oedran ,  credyd_aelodaeth FROM cwsmeriaid	rhentu_cerbyd
SELECT enw ,  oedran FROM cwsmeriaid ORDER BY credyd_aelodaeth DESC LIMIT 1	rhentu_cerbyd
SELECT enw ,  oedran FROM cwsmeriaid ORDER BY credyd_aelodaeth DESC LIMIT 1	rhentu_cerbyd
SELECT avg(oedran) FROM cwsmeriaid WHERE credyd_aelodaeth  >  (SELECT avg(credyd_aelodaeth) FROM cwsmeriaid)	rhentu_cerbyd
SELECT avg(oedran) FROM cwsmeriaid WHERE credyd_aelodaeth  >  (SELECT avg(credyd_aelodaeth) FROM cwsmeriaid)	rhentu_cerbyd
SELECT * FROM gostyngiad	rhentu_cerbyd
SELECT * FROM gostyngiad	rhentu_cerbyd
SELECT T2.enw ,  sum(T1.cyfanswm_oriau) FROM hanes_rhentu AS T1 JOIN cerbydau AS T2 ON T1.id_cerbydau  =  T2.id GROUP BY T2.id	rhentu_cerbyd
SELECT T2.enw ,  sum(T1.cyfanswm_oriau) FROM hanes_rhentu AS T1 JOIN cerbydau AS T2 ON T1.id_cerbydau  =  T2.id GROUP BY T2.id	rhentu_cerbyd
SELECT enw FROM cerbydau WHERE id NOT IN (SELECT id_cerbydau FROM hanes_rhentu)	rhentu_cerbyd
SELECT enw FROM cerbydau WHERE id NOT IN (SELECT id_cerbydau FROM hanes_rhentu)	rhentu_cerbyd
SELECT T2.enw FROM hanes_rhentu AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer  =  T2.id GROUP BY T2.id HAVING count(*)  >=  2	rhentu_cerbyd
SELECT T2.enw FROM hanes_rhentu AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer  =  T2.id GROUP BY T2.id HAVING count(*)  >=  2	rhentu_cerbyd
SELECT T2.enw ,  T2.blwyddyn_model FROM hanes_rhentu AS T1 JOIN cerbydau AS T2 ON T1.id_cerbydau  =  T2.id GROUP BY T2.id ORDER BY count(*) DESC LIMIT 1	rhentu_cerbyd
SELECT T2.enw ,  T2.blwyddyn_model FROM hanes_rhentu AS T1 JOIN cerbydau AS T2 ON T1.id_cerbydau  =  T2.id GROUP BY T2.id ORDER BY count(*) DESC LIMIT 1	rhentu_cerbyd
SELECT T2.enw FROM hanes_rhentu AS T1 JOIN cerbydau AS T2 ON T1.id_cerbydau  =  T2.id GROUP BY T2.id ORDER BY sum(T1.cyfanswm_oriau) DESC	rhentu_cerbyd
SELECT T2.enw FROM hanes_rhentu AS T1 JOIN cerbydau AS T2 ON T1.id_cerbydau  =  T2.id GROUP BY T2.id ORDER BY sum(T1.cyfanswm_oriau) DESC	rhentu_cerbyd
SELECT T2.enw FROM hanes_rhentu AS T1 JOIN gostyngiad AS T2 ON T1.id_gostyngiad  =  T2.id GROUP BY T2.id ORDER BY count(*) DESC LIMIT 1	rhentu_cerbyd
SELECT T2.enw FROM hanes_rhentu AS T1 JOIN gostyngiad AS T2 ON T1.id_gostyngiad  =  T2.id GROUP BY T2.id ORDER BY count(*) DESC LIMIT 1	rhentu_cerbyd
SELECT T2.enw ,  T2.math_o_system_yriant FROM hanes_rhentu AS T1 JOIN cerbydau AS T2 ON T1.id_cerbydau  =  T2.id GROUP BY T1.id_cerbydau HAVING sum(T1.cyfanswm_oriau)  >  30	rhentu_cerbyd
SELECT T2.enw ,  T2.math_o_system_yriant FROM hanes_rhentu AS T1 JOIN cerbydau AS T2 ON T1.id_cerbydau  =  T2.id GROUP BY T1.id_cerbydau HAVING sum(T1.cyfanswm_oriau)  >  30	rhentu_cerbyd
SELECT avg(cyfradd_economi_tanwydd_dinas) ,  avg(cyfradd_economi_tanwydd_priffordd) , math_o_system_yriant FROM cerbydau GROUP BY math_o_system_yriant	rhentu_cerbyd
SELECT avg(cyfradd_economi_tanwydd_dinas) ,  avg(cyfradd_economi_tanwydd_priffordd) , math_o_system_yriant FROM cerbydau GROUP BY math_o_system_yriant	rhentu_cerbyd
SELECT avg(swm_benthyciad) FROM benthyciadau_myfyriwr	cre_systemau_gwybodaeth_myfyrwyr
SELECT avg(swm_benthyciad) FROM benthyciadau_myfyriwr	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.data_bywgraffyddol ,  T1.id_myfyriwr FROM myfyrwyr AS T1 JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*)  >=  2 UNION SELECT T1.data_bywgraffyddol ,  T1.id_myfyriwr FROM myfyrwyr AS T1 JOIN cadwn_ol AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*)  <  2	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.data_bywgraffyddol ,  T1.id_myfyriwr FROM myfyrwyr AS T1 JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*)  >=  2 UNION SELECT T1.data_bywgraffyddol ,  T1.id_myfyriwr FROM myfyrwyr AS T1 JOIN cadwn_ol AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*)  <  2	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.manylion_athro FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro  =  T2.id_athro WHERE T2.manylion_dosbarth LIKE '%data%' EXCEPT SELECT T1.manylion_athro FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro  =  T2.id_athro WHERE T2.manylion_dosbarth LIKE 'rhwyd%'	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.manylion_athro FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro  =  T2.id_athro WHERE T2.manylion_dosbarth LIKE '%data%' EXCEPT SELECT T1.manylion_athro FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro  =  T2.id_athro WHERE T2.manylion_dosbarth LIKE 'rhwyd%'	cre_systemau_gwybodaeth_myfyrwyr
select data_bywgraffyddol from myfyrwyr where id_myfyriwr not in (select t1.id_myfyriwr from myfyrwyr as t1 join cadwn_ol as t2 on t1.id_myfyriwr  =  t2.id_myfyriwr union select t1.id_myfyriwr from myfyrwyr as t1 join benthyciadau_myfyriwr as t2 on t1.id_myfyriwr  =  t2.id_myfyriwr)	cre_systemau_gwybodaeth_myfyrwyr
select data_bywgraffyddol from myfyrwyr where id_myfyriwr not in (select t1.id_myfyriwr from myfyrwyr as t1 join cadwn_ol as t2 on t1.id_myfyriwr  =  t2.id_myfyriwr union select t1.id_myfyriwr from myfyrwyr as t1 join benthyciadau_myfyriwr as t2 on t1.id_myfyriwr  =  t2.id_myfyriwr)	cre_systemau_gwybodaeth_myfyrwyr
SELECT swm_benthyciad ,  dyddiad_benthyciad FROM benthyciadau_myfyriwr WHERE id_myfyriwr IN ( SELECT id_myfyriwr FROM cyflawniadau GROUP BY id_myfyriwr HAVING count(*)  >=  2 )	cre_systemau_gwybodaeth_myfyrwyr
SELECT swm_benthyciad ,  dyddiad_benthyciad FROM benthyciadau_myfyriwr WHERE id_myfyriwr IN ( SELECT id_myfyriwr FROM cyflawniadau GROUP BY id_myfyriwr HAVING count(*)  >=  2 )	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.manylion_athro ,  T1.id_athro FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro  =  T2.id_athro GROUP BY T1.id_athro ORDER BY count(*) DESC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.manylion_athro ,  T1.id_athro FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro  =  T2.id_athro GROUP BY T1.id_athro ORDER BY count(*) DESC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
SELECT distinct(T1.disgrifiad_math_cadwn_ol) FROM math_cadwn_ol_cyfeirio AS T1 JOIN cadwn_ol AS T2 ON T1.cod_math_cadwn_ol  =  T2.cod_math_cadwn_ol	cre_systemau_gwybodaeth_myfyrwyr
SELECT distinct(T1.disgrifiad_math_cadwn_ol) FROM math_cadwn_ol_cyfeirio AS T1 JOIN cadwn_ol AS T2 ON T1.cod_math_cadwn_ol  =  T2.cod_math_cadwn_ol	cre_systemau_gwybodaeth_myfyrwyr
SELECT DISTINCT T1.manylion_myfyriwr ,  T3.disgrifiad_math_cyfeiriad FROM myfyrwyr AS T1 JOIN cyfeiriadau_myfyrwyr AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr JOIN mathau_cyfeiriad_cyfeirio AS T3 ON T2.cod_math_cyfeiriad  =  T3.cod_math_cyfeiriad	cre_systemau_gwybodaeth_myfyrwyr
SELECT DISTINCT T1.manylion_myfyriwr ,  T3.disgrifiad_math_cyfeiriad FROM myfyrwyr AS T1 JOIN cyfeiriadau_myfyrwyr AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr JOIN mathau_cyfeiriad_cyfeirio AS T3 ON T2.cod_math_cyfeiriad  =  T3.cod_math_cyfeiriad	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.manylion_cyfeiriad ,  T3.data_bywgraffyddol FROM cyfeiriadau AS T1 JOIN cyfeiriadau_myfyrwyr AS T2 ON T1.id_cyfeiriad  =  T2.id_cyfeiriad JOIN myfyrwyr AS T3 ON T2.id_myfyriwr  =  T3.id_myfyriwr	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.manylion_cyfeiriad ,  T3.data_bywgraffyddol FROM cyfeiriadau AS T1 JOIN cyfeiriadau_myfyrwyr AS T2 ON T1.id_cyfeiriad  =  T2.id_cyfeiriad JOIN myfyrwyr AS T3 ON T2.id_myfyriwr  =  T3.id_myfyriwr	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.data_bywgraffyddol ,  T2.dyddiad_trawsgrifiad FROM myfyrwyr AS T1 JOIN trawsgrifiadau AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.data_bywgraffyddol ,  T2.dyddiad_trawsgrifiad FROM myfyrwyr AS T1 JOIN trawsgrifiadau AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr	cre_systemau_gwybodaeth_myfyrwyr
SELECT count(DISTINCT id_myfyriwr) ,  manylion_monitro_ymddygiad FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad ORDER BY count(*) DESC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
SELECT count(DISTINCT id_myfyriwr) ,  manylion_monitro_ymddygiad FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad ORDER BY count(*) DESC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.data_bywgraffyddol ,  T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr WHERE T2.manylion_monitro_ymddygiad IN ( SELECT manylion_monitro_ymddygiad FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad ORDER BY count(*) DESC LIMIT 1 ) INTERSECT SELECT T1.data_bywgraffyddol ,  T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr WHERE T2.manylion_monitro_ymddygiad IN ( SELECT manylion_monitro_ymddygiad FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad HAVING count(*)  =  3 )	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.data_bywgraffyddol ,  T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr WHERE T2.manylion_monitro_ymddygiad IN ( SELECT manylion_monitro_ymddygiad FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad ORDER BY count(*) DESC LIMIT 1 ) INTERSECT SELECT T1.data_bywgraffyddol ,  T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr WHERE T2.manylion_monitro_ymddygiad IN ( SELECT manylion_monitro_ymddygiad FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad HAVING count(*)  =  3 )	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr WHERE T2.manylion_monitro_ymddygiad IN ( SELECT manylion_monitro_ymddygiad FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad ORDER BY count(*) DESC LIMIT 1 ) EXCEPT SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN monitro_ymddygiad AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr WHERE T2.manylion_monitro_ymddygiad NOT IN ( SELECT manylion_monitro_ymddygiad FROM monitro_ymddygiad GROUP BY manylion_monitro_ymddygiad ORDER BY count(*) DESC LIMIT 1 )	cre_systemau_gwybodaeth_myfyrwyr
select t1.data_bywgraffyddol from myfyrwyr as t1 join monitro_ymddygiad as t2 on t1.id_myfyriwr  =  t2.id_myfyriwr where t2.manylion_monitro_ymddygiad in ( select manylion_monitro_ymddygiad from monitro_ymddygiad group by manylion_monitro_ymddygiad order by count(*) desc limit 1 ) except select t1.data_bywgraffyddol from myfyrwyr as t1 join monitro_ymddygiad as t2 on t1.id_myfyriwr  =  t2.id_myfyriwr where t2.manylion_monitro_ymddygiad not in ( select manylion_monitro_ymddygiad from monitro_ymddygiad group by manylion_monitro_ymddygiad order by count(*) desc limit 1 )	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.data_bywgraffyddol ,  T2.dyddiad_digwyddiad FROM myfyrwyr AS T1 JOIN digwyddiadau_myfyriwr AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.data_bywgraffyddol ,  T2.dyddiad_digwyddiad FROM myfyrwyr AS T1 JOIN digwyddiadau_myfyriwr AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr	cre_systemau_gwybodaeth_myfyrwyr
SELECT count(*) ,  T2.cod_math_digwyddiad ,  T3.disgrifiad_math_digwyddiad FROM myfyrwyr AS T1 JOIN digwyddiadau_myfyriwr AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr JOIN mathau_digwyddiad_cyfeirio AS T3 ON T2.cod_math_digwyddiad  =  T3.cod_math_digwyddiad GROUP BY T2.cod_math_digwyddiad ORDER BY count(*) DESC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
SELECT count(*) ,  T2.cod_math_digwyddiad ,  T3.disgrifiad_math_digwyddiad FROM myfyrwyr AS T1 JOIN digwyddiadau_myfyriwr AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr JOIN mathau_digwyddiad_cyfeirio AS T3 ON T2.cod_math_digwyddiad  =  T3.cod_math_digwyddiad GROUP BY T2.cod_math_digwyddiad ORDER BY count(*) DESC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.manylion_cyflawniad ,  T2.disgrifiad_math_cyflawniad FROM cyflawniadau AS T1 JOIN math_cyflawniad_cyfeirio AS T2 ON T1.cod_math_cyflawniad  =  T2.cod_math_cyflawniad	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.manylion_cyflawniad ,  T2.disgrifiad_math_cyflawniad FROM cyflawniadau AS T1 JOIN math_cyflawniad_cyfeirio AS T2 ON T1.cod_math_cyflawniad  =  T2.cod_math_cyflawniad	cre_systemau_gwybodaeth_myfyrwyr
SELECT count(DISTINCT T1.id_athro) FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro  =  T2.id_athro WHERE T2.id_myfyriwr NOT IN ( SELECT id_myfyriwr FROM cyflawniadau )	cre_systemau_gwybodaeth_myfyrwyr
SELECT count(DISTINCT T1.id_athro) FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro  =  T2.id_athro WHERE T2.id_myfyriwr NOT IN ( SELECT id_myfyriwr FROM cyflawniadau )	cre_systemau_gwybodaeth_myfyrwyr
SELECT dyddiad_trawsgrifiad ,  manylion_trawsgrifiad FROM trawsgrifiadau	cre_systemau_gwybodaeth_myfyrwyr
SELECT dyddiad_trawsgrifiad ,  manylion_trawsgrifiad FROM trawsgrifiadau	cre_systemau_gwybodaeth_myfyrwyr
SELECT cod_math_cyflawniad ,  manylion_cyflawniad ,  dyddiad_cyflawniad FROM cyflawniadau	cre_systemau_gwybodaeth_myfyrwyr
SELECT cod_math_cyflawniad ,  manylion_cyflawniad ,  dyddiad_cyflawniad FROM cyflawniadau	cre_systemau_gwybodaeth_myfyrwyr
SELECT dyddiad_ac_amser_dechrau_cadwn_ol ,  dyddiad_ac_amser_gorffen_cadwn_ol FROM cadwn_ol	cre_systemau_gwybodaeth_myfyrwyr
SELECT dyddiad_ac_amser_dechrau_cadwn_ol ,  dyddiad_ac_amser_gorffen_cadwn_ol FROM cadwn_ol	cre_systemau_gwybodaeth_myfyrwyr
SELECT data_bywgraffyddol FROM myfyrwyr WHERE manylion_myfyriwr LIKE '%Suite%'	cre_systemau_gwybodaeth_myfyrwyr
SELECT data_bywgraffyddol FROM myfyrwyr WHERE manylion_myfyriwr LIKE '%Suite%'	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.manylion_athro ,  T3.manylion_myfyriwr FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro  =  T2.id_athro JOIN myfyrwyr AS T3 ON T2.id_myfyriwr  =  T3.id_myfyriwr	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.manylion_athro ,  T3.manylion_myfyriwr FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro  =  T2.id_athro JOIN myfyrwyr AS T3 ON T2.id_myfyriwr  =  T3.id_myfyriwr	cre_systemau_gwybodaeth_myfyrwyr
SELECT count(*) ,  id_athro FROM dosbarthiadau GROUP BY id_athro ORDER BY count(*) DESC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
SELECT count(*) ,  id_athro FROM dosbarthiadau GROUP BY id_athro ORDER BY count(*) DESC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
SELECT count(*) ,  id_myfyriwr FROM dosbarthiadau GROUP BY id_myfyriwr ORDER BY count(*) DESC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
SELECT count(*) ,  id_myfyriwr FROM dosbarthiadau GROUP BY id_myfyriwr ORDER BY count(*) DESC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.id_myfyriwr ,  T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*)  =  2	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.id_myfyriwr ,  T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr GROUP BY T1.id_myfyriwr HAVING count(*)  =  2	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.cod_math_cadwn_ol ,  T2.disgrifiad_math_cadwn_ol FROM cadwn_ol AS T1 JOIN math_cadwn_ol_cyfeirio AS T2 ON T1.cod_math_cadwn_ol  =  T2.cod_math_cadwn_ol GROUP BY T1.cod_math_cadwn_ol ORDER BY count(*) ASC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.cod_math_cadwn_ol ,  T2.disgrifiad_math_cadwn_ol FROM cadwn_ol AS T1 JOIN math_cadwn_ol_cyfeirio AS T2 ON T1.cod_math_cadwn_ol  =  T2.cod_math_cadwn_ol GROUP BY T1.cod_math_cadwn_ol ORDER BY count(*) ASC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.data_bywgraffyddol ,  T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr WHERE T2.swm_benthyciad  >  ( SELECT avg(swm_benthyciad) FROM benthyciadau_myfyriwr )	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.data_bywgraffyddol ,  T1.manylion_myfyriwr FROM myfyrwyr AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr WHERE T2.swm_benthyciad  >  ( SELECT avg(swm_benthyciad) FROM benthyciadau_myfyriwr )	cre_systemau_gwybodaeth_myfyrwyr
SELECT dyddiad_benthyciad FROM benthyciadau_myfyriwr ORDER BY dyddiad_benthyciad ASC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
SELECT dyddiad_benthyciad FROM benthyciadau_myfyriwr ORDER BY dyddiad_benthyciad ASC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr ORDER BY T2.swm_benthyciad ASC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr ORDER BY T2.swm_benthyciad ASC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.dyddiad_trawsgrifiad FROM trawsgrifiadau AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr ORDER BY T2.swm_benthyciad DESC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.dyddiad_trawsgrifiad FROM trawsgrifiadau AS T1 JOIN benthyciadau_myfyriwr AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr ORDER BY T2.swm_benthyciad DESC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.manylion_athro FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro  =  T2.id_athro JOIN trawsgrifiadau AS T3 ON T2.id_myfyriwr  =  T3.id_myfyriwr ORDER BY T3.dyddiad_trawsgrifiad ASC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.manylion_athro FROM athrawon AS T1 JOIN dosbarthiadau AS T2 ON T1.id_athro  =  T2.id_athro JOIN trawsgrifiadau AS T3 ON T2.id_myfyriwr  =  T3.id_myfyriwr ORDER BY T3.dyddiad_trawsgrifiad ASC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
select id_myfyriwr ,  sum(swm_benthyciad) from benthyciadau_myfyriwr group by id_myfyriwr	cre_systemau_gwybodaeth_myfyrwyr
SELECT id_myfyriwr ,  sum(swm_benthyciad) FROM benthyciadau_myfyriwr GROUP BY id_myfyriwr	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.id_myfyriwr ,  T1.data_bywgraffyddol ,  count(*) FROM myfyrwyr AS T1 JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr GROUP BY T1.id_myfyriwr	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.id_myfyriwr ,  T1.data_bywgraffyddol ,  count(*) FROM myfyrwyr AS T1 JOIN dosbarthiadau AS T2 ON T1.id_myfyriwr  =  T2.id_myfyriwr GROUP BY T1.id_myfyriwr	cre_systemau_gwybodaeth_myfyrwyr
SELECT count(DISTINCT id_myfyriwr) FROM cadwn_ol	cre_systemau_gwybodaeth_myfyrwyr
SELECT count(DISTINCT id_myfyriwr) FROM cadwn_ol	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.cod_math_cyfeiriad ,  T2.disgrifiad_math_cyfeiriad FROM cyfeiriadau_myfyrwyr AS T1 JOIN mathau_cyfeiriad_cyfeirio AS T2 WHERE T1.cod_math_cyfeiriad  =  T2.cod_math_cyfeiriad GROUP BY T1.cod_math_cyfeiriad ORDER BY count(*) DESC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.cod_math_cyfeiriad ,  T2.disgrifiad_math_cyfeiriad FROM cyfeiriadau_myfyrwyr AS T1 JOIN mathau_cyfeiriad_cyfeirio AS T2 WHERE T1.cod_math_cyfeiriad  =  T2.cod_math_cyfeiriad GROUP BY T1.cod_math_cyfeiriad ORDER BY count(*) DESC LIMIT 1	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN digwyddiadau_myfyriwr AS T2 WHERE T1.id_myfyriwr  =  T2.id_myfyriwr EXCEPT SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN benthyciadau_myfyriwr AS T2 WHERE T1.id_myfyriwr  =  T2.id_myfyriwr	cre_systemau_gwybodaeth_myfyrwyr
SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN digwyddiadau_myfyriwr AS T2 WHERE T1.id_myfyriwr  =  T2.id_myfyriwr EXCEPT SELECT T1.data_bywgraffyddol FROM myfyrwyr AS T1 JOIN benthyciadau_myfyriwr AS T2 WHERE T1.id_myfyriwr  =  T2.id_myfyriwr	cre_systemau_gwybodaeth_myfyrwyr
SELECT dyddiad_o ,  dyddiad_tan FROM cyfeiriadau_myfyrwyr WHERE id_myfyriwr IN ( SELECT id_myfyriwr FROM trawsgrifiadau GROUP BY id_myfyriwr HAVING count(*)  =  2 )	cre_systemau_gwybodaeth_myfyrwyr
SELECT dyddiad_o ,  dyddiad_tan FROM cyfeiriadau_myfyrwyr WHERE id_myfyriwr IN ( SELECT id_myfyriwr FROM trawsgrifiadau GROUP BY id_myfyriwr HAVING count(*)  =  2 )	cre_systemau_gwybodaeth_myfyrwyr
SELECT dyddiad_ac_amser_dechrau_cadwn_ol FROM cadwn_ol	cre_systemau_gwybodaeth_myfyrwyr
SELECT dyddiad_ac_amser_dechrau_cadwn_ol FROM cadwn_ol	cre_systemau_gwybodaeth_myfyrwyr
SELECT enw FROM awdur	llyfr_1
SELECT enw FROM awdur	llyfr_1
SELECT enw ,  cyfeiriad FROM cleient	llyfr_1
SELECT enw ,  cyfeiriad FROM cleient	llyfr_1
SELECT teitl ,  isbn ,  pris_gwerthu FROM llyfr	llyfr_1
SELECT teitl ,  isbn ,  pris_gwerthu FROM llyfr	llyfr_1
SELECT count(*) FROM llyfr	llyfr_1
SELECT count(*) FROM llyfr	llyfr_1
SELECT count(*) FROM awdur	llyfr_1
SELECT count(*) FROM awdur	llyfr_1
SELECT count(*) FROM cleient	llyfr_1
SELECT count(*) FROM cleient	llyfr_1
SELECT enw ,  cyfeiriad FROM cleient ORDER BY enw	llyfr_1
SELECT enw ,  cyfeiriad FROM cleient ORDER BY enw	llyfr_1
SELECT T3.teitl ,  T1.enw FROM awdur AS T1 JOIN llyfr_awdur AS T2 ON T2.awdur  =  T1.id_awdur JOIN llyfr AS T3 ON T2.isbn  =  T3.isbn	llyfr_1
SELECT T3.teitl ,  T1.enw FROM awdur AS T1 JOIN llyfr_awdur AS T2 ON T2.awdur  =  T1.id_awdur JOIN llyfr AS T3 ON T2.isbn  =  T3.isbn	llyfr_1
SELECT T1.id_archeb ,  T2.enw FROM archebion AS T1 JOIN cleient AS T2 ON T1.id_cleient  =  T2.id_cleient	llyfr_1
SELECT T1.id_archeb ,  T2.enw FROM archebion AS T1 JOIN cleient AS T2 ON T1.id_cleient  =  T2.id_cleient	llyfr_1
SELECT T1.enw ,  count(*) FROM awdur AS T1 JOIN llyfr_awdur AS T2 ON T1.id_awdur  =  T2.awdur GROUP BY T1.id_awdur	llyfr_1
SELECT T1.enw ,  count(*) FROM awdur AS T1 JOIN llyfr_awdur AS T2 ON T1.id_awdur  =  T2.awdur GROUP BY T1.id_awdur	llyfr_1
SELECT isbn ,  count(*) FROM archeb_lyfrau GROUP BY isbn	llyfr_1
SELECT isbn ,  count(*) FROM archeb_lyfrau GROUP BY isbn	llyfr_1
SELECT isbn ,  sum(swm) FROM archeb_lyfrau GROUP BY isbn	llyfr_1
SELECT isbn ,  sum(swm) FROM archeb_lyfrau GROUP BY isbn	llyfr_1
SELECT T2.teitl FROM archeb_lyfrau AS T1 JOIN llyfr AS T2 ON T1.isbn  =  T2.isbn GROUP BY T1.isbn ORDER BY count(*) DESC LIMIT 1	llyfr_1
SELECT T2.teitl FROM archeb_lyfrau AS T1 JOIN llyfr AS T2 ON T1.isbn  =  T2.isbn GROUP BY T1.isbn ORDER BY count(*) DESC LIMIT 1	llyfr_1
SELECT T2.teitl ,  T2.pris_prynu FROM archeb_lyfrau AS T1 JOIN llyfr AS T2 ON T1.isbn  =  T2.isbn GROUP BY T1.isbn ORDER BY sum(swm) DESC LIMIT 1	llyfr_1
SELECT T2.teitl ,  T2.pris_prynu FROM archeb_lyfrau AS T1 JOIN llyfr AS T2 ON T1.isbn  =  T2.isbn GROUP BY T1.isbn ORDER BY sum(swm) DESC LIMIT 1	llyfr_1
SELECT DISTINCT T1.teitl FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn  =  T2.isbn	llyfr_1
SELECT DISTINCT T1.teitl FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn  =  T2.isbn	llyfr_1
SELECT DISTINCT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient  =  T2.id_cleient	llyfr_1
SELECT DISTINCT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient  =  T2.id_cleient	llyfr_1
SELECT T2.enw ,  count(*) FROM archebion AS T1 JOIN cleient AS T2 ON T1.id_cleient  =  T2.id_cleient GROUP BY T1.id_cleient	llyfr_1
SELECT T2.enw ,  count(*) FROM archebion AS T1 JOIN cleient AS T2 ON T1.id_cleient  =  T2.id_cleient GROUP BY T1.id_cleient	llyfr_1
SELECT T2.enw FROM archebion AS T1 JOIN cleient AS T2 ON T1.id_cleient  =  T2.id_cleient GROUP BY T1.id_cleient ORDER BY count(*) DESC LIMIT 1	llyfr_1
SELECT T2.enw FROM archebion AS T1 JOIN cleient AS T2 ON T1.id_cleient  =  T2.id_cleient GROUP BY T1.id_cleient ORDER BY count(*) DESC LIMIT 1	llyfr_1
SELECT T2.enw ,  sum(T3.swm) FROM archebion AS T1 JOIN cleient AS T2 ON T1.id_cleient  =  T2.id_cleient JOIN archeb_lyfrau AS T3 ON T3.id_archeb  =  T1.id_archeb GROUP BY T1.id_cleient	llyfr_1
SELECT T2.enw ,  sum(T3.swm) FROM archebion AS T1 JOIN cleient AS T2 ON T1.id_cleient  =  T2.id_cleient JOIN archeb_lyfrau AS T3 ON T3.id_archeb  =  T1.id_archeb GROUP BY T1.id_cleient	llyfr_1
SELECT T2.enw FROM archebion AS T1 JOIN cleient AS T2 ON T1.id_cleient  =  T2.id_cleient JOIN archeb_lyfrau AS T3 ON T3.id_archeb  =  T1.id_archeb GROUP BY T1.id_cleient ORDER BY sum(T3.swm) DESC LIMIT 1	llyfr_1
SELECT T2.enw FROM archebion AS T1 JOIN cleient AS T2 ON T1.id_cleient  =  T2.id_cleient JOIN archeb_lyfrau AS T3 ON T3.id_archeb  =  T1.id_archeb GROUP BY T1.id_cleient ORDER BY sum(T3.swm) DESC LIMIT 1	llyfr_1
SELECT teitl FROM llyfr EXCEPT SELECT T1.teitl FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn  =  T2.isbn	llyfr_1
SELECT teitl FROM llyfr EXCEPT SELECT T1.teitl FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn  =  T2.isbn	llyfr_1
SELECT enw FROM cleient EXCEPT SELECT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient  =  T2.id_cleient	llyfr_1
SELECT enw FROM cleient EXCEPT SELECT T1.enw FROM cleient AS T1 JOIN archebion AS T2 ON T1.id_cleient  =  T2.id_cleient	llyfr_1
SELECT max(pris_gwerthu) ,  min(pris_gwerthu) FROM llyfr	llyfr_1
SELECT max(pris_gwerthu) ,  min(pris_gwerthu) FROM llyfr	llyfr_1
SELECT avg(pris_prynu) ,  avg(pris_gwerthu) FROM llyfr	llyfr_1
SELECT avg(pris_prynu) ,  avg(pris_gwerthu) FROM llyfr	llyfr_1
SELECT max(pris_gwerthu - pris_prynu) FROM llyfr	llyfr_1
SELECT max(pris_gwerthu - pris_prynu) FROM llyfr	llyfr_1
SELECT teitl FROM llyfr WHERE pris_gwerthu  >  (SELECT avg(pris_gwerthu) FROM llyfr)	llyfr_1
SELECT teitl FROM llyfr WHERE pris_gwerthu  >  (SELECT avg(pris_gwerthu) FROM llyfr)	llyfr_1
select teitl from llyfr order by pris_gwerthu asc limit 1	llyfr_1
select teitl from llyfr order by pris_gwerthu asc limit 1	llyfr_1
select teitl from llyfr order by pris_prynu  desc limit 1	llyfr_1
select teitl from llyfr order by pris_prynu  desc limit 1	llyfr_1
SELECT avg(pris_gwerthu) FROM llyfr AS T1 JOIN llyfr_awdur AS T2 ON T1.isbn  =  T2.isbn JOIN awdur AS T3 ON T2.awdur  =  T3.id_awdur WHERE T3.enw  =  "George Orwell"	llyfr_1
SELECT avg(pris_gwerthu) FROM llyfr AS T1 JOIN llyfr_awdur AS T2 ON T1.isbn  =  T2.isbn JOIN awdur AS T3 ON T2.awdur  =  T3.id_awdur WHERE T3.enw  =  "George Orwell"	llyfr_1
SELECT pris_gwerthu FROM llyfr AS T1 JOIN llyfr_awdur AS T2 ON T1.isbn  =  T2.isbn JOIN awdur AS T3 ON T2.awdur  =  T3.id_awdur WHERE T3.enw  =  "Plato"	llyfr_1
SELECT pris_gwerthu FROM llyfr AS T1 JOIN llyfr_awdur AS T2 ON T1.isbn  =  T2.isbn JOIN awdur AS T3 ON T2.awdur  =  T3.id_awdur WHERE T3.enw  =  "Plato"	llyfr_1
SELECT T1.teitl FROM llyfr AS T1 JOIN llyfr_awdur AS T2 ON T1.isbn  =  T2.isbn JOIN awdur AS T3 ON T2.awdur  =  T3.id_awdur WHERE T3.enw  =  "George Orwell" ORDER BY T1.pris_gwerthu LIMIT 1	llyfr_1
SELECT T1.teitl FROM llyfr AS T1 JOIN llyfr_awdur AS T2 ON T1.isbn  =  T2.isbn JOIN awdur AS T3 ON T2.awdur  =  T3.id_awdur WHERE T3.enw  =  "George Orwell" ORDER BY T1.pris_gwerthu LIMIT 1	llyfr_1
SELECT T1.teitl FROM llyfr AS T1 JOIN llyfr_awdur AS T2 ON T1.isbn  =  T2.isbn JOIN awdur AS T3 ON T2.awdur  =  T3.id_awdur WHERE T3.enw  =  "Plato" AND T1.pris_gwerthu  <  (SELECT avg(pris_gwerthu) FROM llyfr)	llyfr_1
SELECT T1.teitl FROM llyfr AS T1 JOIN llyfr_awdur AS T2 ON T1.isbn  =  T2.isbn JOIN awdur AS T3 ON T2.awdur  =  T3.id_awdur WHERE T3.enw  =  "Plato" AND T1.pris_gwerthu  <  (SELECT avg(pris_gwerthu) FROM llyfr)	llyfr_1
SELECT T3.enw FROM llyfr AS T1 JOIN llyfr_awdur AS T2 ON T1.isbn  =  T2.isbn JOIN awdur AS T3 ON T2.awdur  =  T3.id_awdur WHERE T1.teitl  =  "Balchder a Rhagfarn"	llyfr_1
SELECT T3.enw FROM llyfr AS T1 JOIN llyfr_awdur AS T2 ON T1.isbn  =  T2.isbn JOIN awdur AS T3 ON T2.awdur  =  T3.id_awdur WHERE T1.teitl  =  "Balchder a Rhagfarn"	llyfr_1
SELECT T1.teitl FROM llyfr AS T1 JOIN llyfr_awdur AS T2 ON T1.isbn  =  T2.isbn JOIN awdur AS T3 ON T2.awdur  =  T3.id_awdur WHERE T3.enw LIKE "%Plato%"	llyfr_1
SELECT T1.teitl FROM llyfr AS T1 JOIN llyfr_awdur AS T2 ON T1.isbn  =  T2.isbn JOIN awdur AS T3 ON T2.awdur  =  T3.id_awdur WHERE T3.enw LIKE "%Plato%"	llyfr_1
SELECT count(*) FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn  =  T2.isbn WHERE T1.teitl  =  "Balchder a Rhagfarn"	llyfr_1
SELECT count(*) FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn  =  T2.isbn WHERE T1.teitl  =  "Balchder a Rhagfarn"	llyfr_1
SELECT id_archeb FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn  =  T2.isbn WHERE T1.teitl  =  "Balchder a Rhagfarn" INTERSECT SELECT id_archeb FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn  =  T2.isbn WHERE T1.teitl  =  "Y Tywysog Bach"	llyfr_1
SELECT id_archeb FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn  =  T2.isbn WHERE T1.teitl  =  "Balchder a Rhagfarn" INTERSECT SELECT id_archeb FROM llyfr AS T1 JOIN archeb_lyfrau AS T2 ON T1.isbn  =  T2.isbn WHERE T1.teitl  =  "Y Tywysog Bach"	llyfr_1
SELECT T2.isbn FROM archebion AS T1 JOIN archeb_lyfrau AS T2 ON T1.id_archeb  =  T2.id_archeb JOIN cleient AS T3 ON T1.id_cleient  =  T3.id_cleient WHERE T3.enw  =  "Peter Doe" INTERSECT SELECT T2.isbn FROM archebion AS T1 JOIN archeb_lyfrau AS T2 ON T1.id_archeb  =  T2.id_archeb JOIN cleient AS T3 ON T1.id_cleient  =  T3.id_cleient WHERE T3.enw  =  "James Smith"	llyfr_1
SELECT T2.isbn FROM archebion AS T1 JOIN archeb_lyfrau AS T2 ON T1.id_archeb  =  T2.id_archeb JOIN cleient AS T3 ON T1.id_cleient  =  T3.id_cleient WHERE T3.enw  =  "Peter Doe" INTERSECT SELECT T2.isbn FROM archebion AS T1 JOIN archeb_lyfrau AS T2 ON T1.id_archeb  =  T2.id_archeb JOIN cleient AS T3 ON T1.id_cleient  =  T3.id_cleient WHERE T3.enw  =  "James Smith"	llyfr_1
SELECT T4.teitl FROM archebion AS T1 JOIN archeb_lyfrau AS T2 ON T1.id_archeb  =  T2.id_archeb JOIN cleient AS T3 ON T1.id_cleient  =  T3.id_cleient JOIN llyfr AS T4 ON T2.isbn  =  T4.isbn WHERE T3.enw  =  "Peter Doe" EXCEPT SELECT T4.teitl FROM archebion AS T1 JOIN archeb_lyfrau AS T2 ON T1.id_archeb  =  T2.id_archeb JOIN cleient AS T3 ON T1.id_cleient  =  T3.id_cleient JOIN llyfr AS T4 ON T2.isbn  =  T4.isbn WHERE T3.enw  =  "James Smith"	llyfr_1
SELECT T4.teitl FROM archebion AS T1 JOIN archeb_lyfrau AS T2 ON T1.id_archeb  =  T2.id_archeb JOIN cleient AS T3 ON T1.id_cleient  =  T3.id_cleient JOIN llyfr AS T4 ON T2.isbn  =  T4.isbn WHERE T3.enw  =  "Peter Doe" EXCEPT SELECT T4.teitl FROM archebion AS T1 JOIN archeb_lyfrau AS T2 ON T1.id_archeb  =  T2.id_archeb JOIN cleient AS T3 ON T1.id_cleient  =  T3.id_cleient JOIN llyfr AS T4 ON T2.isbn  =  T4.isbn WHERE T3.enw  =  "James Smith"	llyfr_1
SELECT T3.enw FROM archebion AS T1 JOIN archeb_lyfrau AS T2 ON T1.id_archeb  =  T2.id_archeb JOIN cleient AS T3 ON T1.id_cleient  =  T3.id_cleient JOIN llyfr AS T4 ON T4.isbn  =  T2.isbn WHERE T4.teitl  =  "Balchder a Rhagfarn"	llyfr_1
SELECT T3.enw FROM archebion AS T1 JOIN archeb_lyfrau AS T2 ON T1.id_archeb  =  T2.id_archeb JOIN cleient AS T3 ON T1.id_cleient  =  T3.id_cleient JOIN llyfr AS T4 ON T4.isbn  =  T2.isbn WHERE T4.teitl  =  "Balchder a Rhagfarn"	llyfr_1
SELECT count(*) FROM llyfr	adolygiad_llyfrau
SELECT teitl FROM llyfr ORDER BY teitl ASC	adolygiad_llyfrau
SELECT teitl FROM llyfr ORDER BY tudalennau DESC	adolygiad_llyfrau
SELECT math ,  rhyddhau FROM llyfr	adolygiad_llyfrau
SELECT max(penodau) ,  min(penodau) FROM llyfr	adolygiad_llyfrau
SELECT teitl FROM llyfr WHERE math != "Bardd"	adolygiad_llyfrau
SELECT avg(sgor) FROM adolygiad	adolygiad_llyfrau
SELECT T1.teitl ,  T2.sgor FROM llyfr AS T1 JOIN adolygiad AS T2 ON T1.id_llyfr  =  T2.id_llyfr	adolygiad_llyfrau
SELECT T2.sgor FROM llyfr AS T1 JOIN adolygiad AS T2 ON T1.id_llyfr  =  T2.id_llyfr ORDER BY T1.penodau DESC LIMIT 1	adolygiad_llyfrau
SELECT T2.safle FROM llyfr AS T1 JOIN adolygiad AS T2 ON T1.id_llyfr  =  T2.id_llyfr ORDER BY T1.tudalennau ASC LIMIT 1	adolygiad_llyfrau
SELECT T1.teitl FROM llyfr AS T1 JOIN adolygiad AS T2 ON T1.id_llyfr  =  T2.id_llyfr ORDER BY T2.safle LIMIT 1	adolygiad_llyfrau
SELECT avg(T2.darllenwyr_mewn_miliynau) FROM llyfr AS T1 JOIN adolygiad AS T2 ON T1.id_llyfr  =  T2.id_llyfr WHERE T1.math  =  "Nofel"	adolygiad_llyfrau
SELECT math ,  COUNT(*) FROM llyfr GROUP BY math	adolygiad_llyfrau
SELECT math FROM llyfr GROUP BY math ORDER BY COUNT(*) DESC LIMIT 1	adolygiad_llyfrau
SELECT math FROM llyfr GROUP BY math HAVING COUNT(*)  >=  3	adolygiad_llyfrau
SELECT T1.teitl FROM llyfr AS T1 JOIN adolygiad AS T2 ON T1.id_llyfr  =  T2.id_llyfr ORDER BY T2.sgor ASC	adolygiad_llyfrau
SELECT T1.teitl ,  T1.sain FROM llyfr AS T1 JOIN adolygiad AS T2 ON T1.id_llyfr  =  T2.id_llyfr ORDER BY T2.darllenwyr_mewn_miliynau DESC	adolygiad_llyfrau
SELECT count(*) FROM llyfr WHERE id_llyfr NOT IN (SELECT id_llyfr FROM adolygiad)	adolygiad_llyfrau
SELECT math FROM llyfr WHERE penodau  >  75 INTERSECT SELECT math FROM llyfr WHERE penodau  <  50	adolygiad_llyfrau
SELECT count(DISTINCT math) FROM llyfr	adolygiad_llyfrau
SELECT math ,  teitl FROM llyfr EXCEPT SELECT T1.math ,  T1.teitl FROM llyfr AS T1 JOIN adolygiad AS T2 ON T1.id_llyfr  =  T2.id_llyfr;	adolygiad_llyfrau
SELECT count(*) FROM cwsmer	biliau_bwyty
SELECT count(*) FROM cwsmer	biliau_bwyty
SELECT enw FROM cwsmer ORDER BY lefel_aelodaeth ASC	biliau_bwyty
SELECT enw FROM cwsmer ORDER BY lefel_aelodaeth ASC	biliau_bwyty
SELECT cenedligrwydd ,  credyd_cerdyn FROM cwsmer	biliau_bwyty
SELECT cenedligrwydd ,  credyd_cerdyn FROM cwsmer	biliau_bwyty
SELECT enw FROM cwsmer WHERE cenedligrwydd  =  "Lloegr" OR cenedligrwydd  =  "Awstralia"	biliau_bwyty
SELECT enw FROM cwsmer WHERE cenedligrwydd  =  "Lloegr" OR cenedligrwydd  =  "Awstralia"	biliau_bwyty
SELECT avg(credyd_cerdyn) FROM cwsmer WHERE lefel_aelodaeth  >  1	biliau_bwyty
SELECT avg(credyd_cerdyn) FROM cwsmer WHERE lefel_aelodaeth  >  1	biliau_bwyty
SELECT credyd_cerdyn FROM cwsmer ORDER BY lefel_aelodaeth DESC LIMIT 1	biliau_bwyty
SELECT credyd_cerdyn FROM cwsmer ORDER BY lefel_aelodaeth DESC LIMIT 1	biliau_bwyty
SELECT cenedligrwydd ,  COUNT(*) FROM cwsmer GROUP BY cenedligrwydd	biliau_bwyty
SELECT cenedligrwydd ,  COUNT(*) FROM cwsmer GROUP BY cenedligrwydd	biliau_bwyty
SELECT cenedligrwydd FROM cwsmer GROUP BY cenedligrwydd ORDER BY COUNT(*) DESC LIMIT 1	biliau_bwyty
SELECT cenedligrwydd FROM cwsmer GROUP BY cenedligrwydd ORDER BY COUNT(*) DESC LIMIT 1	biliau_bwyty
SELECT cenedligrwydd FROM cwsmer WHERE credyd_cerdyn  <  50 INTERSECT SELECT cenedligrwydd FROM cwsmer WHERE credyd_cerdyn  >  75	biliau_bwyty
SELECT cenedligrwydd FROM cwsmer WHERE credyd_cerdyn  <  50 INTERSECT SELECT cenedligrwydd FROM cwsmer WHERE credyd_cerdyn  >  75	biliau_bwyty
SELECT T1.enw ,  T2.enw_saig FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer	biliau_bwyty
SELECT T1.enw ,  T2.enw_saig FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer	biliau_bwyty
SELECT T1.enw ,  T2.enw_saig FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer ORDER BY T2.maint DESC	biliau_bwyty
SELECT T1.enw ,  T2.enw_saig FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer ORDER BY T2.maint DESC	biliau_bwyty
SELECT T1.enw ,  sum(T2.maint) FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer GROUP BY T1.enw	biliau_bwyty
select t1.enw ,  sum(t2.maint) from cwsmer as t1 join archeb_cwsmer as t2 on t1.id_cwsmer  =  t2.id_cwsmer group by t1.enw	biliau_bwyty
SELECT T1.enw FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer GROUP BY T1.enw HAVING sum(T2.maint)  >  1	biliau_bwyty
SELECT T1.enw FROM cwsmer AS T1 JOIN archeb_cwsmer AS T2 ON T1.id_cwsmer  =  T2.id_cwsmer GROUP BY T1.enw HAVING sum(T2.maint)  >  1	biliau_bwyty
SELECT DISTINCT rheolwr FROM cangen	biliau_bwyty
SELECT DISTINCT rheolwr FROM cangen	biliau_bwyty
SELECT enw FROM cwsmer WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archeb_cwsmer)	biliau_bwyty
SELECT enw FROM cwsmer WHERE id_cwsmer NOT IN (SELECT id_cwsmer FROM archeb_cwsmer)	biliau_bwyty
SELECT count(*) FROM aelod	arweinydd_clwb
SELECT enw FROM aelod ORDER BY oedran ASC	arweinydd_clwb
SELECT enw ,  cenedligrwydd FROM aelod	arweinydd_clwb
select enw from aelod where cenedligrwydd != "england"	arweinydd_clwb
SELECT enw FROM aelod WHERE oedran  =  19 OR oedran  =  20	arweinydd_clwb
SELECT enw FROM aelod ORDER BY oedran DESC LIMIT 1	arweinydd_clwb
SELECT cenedligrwydd ,  COUNT(*) FROM aelod GROUP BY cenedligrwydd	arweinydd_clwb
SELECT cenedligrwydd ,  COUNT(*) FROM aelod GROUP BY cenedligrwydd ORDER BY COUNT(*) DESC LIMIT 1	arweinydd_clwb
SELECT cenedligrwydd FROM aelod GROUP BY cenedligrwydd HAVING COUNT(*)  >=  2	arweinydd_clwb
SELECT T3.enw ,  T2.enw_clwb FROM arweinydd_clwb AS T1 JOIN clwb AS T2 ON T1.id_clwb  =  T2.id_clwb JOIN aelod AS T3 ON T1.id_aelod  =  T3.id_aelod	arweinydd_clwb
SELECT T3.enw ,  T2.enw_clwb FROM arweinydd_clwb AS T1 JOIN clwb AS T2 ON T1.id_clwb  =  T2.id_clwb JOIN aelod AS T3 ON T1.id_aelod  =  T3.id_aelod WHERE T2.safle_cyffredinol  <  100	arweinydd_clwb
SELECT T3.enw ,  T2.enw_clwb FROM arweinydd_clwb AS T1 JOIN clwb AS T2 ON T1.id_clwb  =  T2.id_clwb JOIN aelod AS T3 ON T1.id_aelod  =  T3.id_aelod WHERE T1.blwyddyn_ymuno  <  2018	arweinydd_clwb
SELECT T3.enw FROM arweinydd_clwb AS T1 JOIN clwb AS T2 ON T1.id_clwb  =  T2.id_clwb JOIN aelod AS T3 ON T1.id_aelod  =  T3.id_aelod WHERE T2.enw_clwb  =  "Houston"	arweinydd_clwb
SELECT enw FROM aelod WHERE id_aelod NOT IN (SELECT id_aelod FROM arweinydd_clwb)	arweinydd_clwb
SELECT cenedligrwydd FROM aelod WHERE oedran  >  22 INTERSECT SELECT cenedligrwydd FROM aelod WHERE oedran  <  19	arweinydd_clwb
SELECT avg(T2.oedran) FROM arweinydd_clwb AS T1 JOIN aelod AS T2 ON T1.id_aelod  =  T2.id_aelod	arweinydd_clwb
SELECT enw_clwb FROM clwb WHERE enw_clwb LIKE '%state%'	arweinydd_clwb
SELECT enw_is_set_casgliad FROM is_setiau_casgliad;	cre_dogfen_a_chasgliadau
SELECT enw_is_set_casgliad FROM is_setiau_casgliad;	cre_dogfen_a_chasgliadau
SELECT manylion_is_set_casgliad FROM is_setiau_casgliad WHERE enw_is_set_casgliad = "Prif gasgliad";	cre_dogfen_a_chasgliadau
SELECT manylion_is_set_casgliad FROM is_setiau_casgliad WHERE enw_is_set_casgliad = "Prif gasgliad";	cre_dogfen_a_chasgliadau
SELECT enw_is_set_dogfen FROM is_setiau_dogfen;	cre_dogfen_a_chasgliadau
SELECT enw_is_set_dogfen FROM is_setiau_dogfen;	cre_dogfen_a_chasgliadau
SELECT manylion_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = "Gorau ar gyfer 2000";	cre_dogfen_a_chasgliadau
SELECT manylion_is_set_dogfen FROM is_setiau_dogfen WHERE enw_is_set_dogfen = "Gorau ar gyfer 2000";	cre_dogfen_a_chasgliadau
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen;	cre_dogfen_a_chasgliadau
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen;	cre_dogfen_a_chasgliadau
SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE perchennog  =  'Marlin'	cre_dogfen_a_chasgliadau
SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen WHERE perchennog  =  'Marlin'	cre_dogfen_a_chasgliadau
SELECT perchennog FROM gwrthrychau_dogfen WHERE disgrifiad  =  'Casgliad Braeden'	cre_dogfen_a_chasgliadau
SELECT perchennog FROM gwrthrychau_dogfen WHERE disgrifiad  =  'Casgliad Braeden'	cre_dogfen_a_chasgliadau
SELECT T2.perchennog FROM gwrthrychau_dogfen AS T1 JOIN gwrthrychau_dogfen AS T2 ON T1.id_gwrthrych_dogfen_rhiant = T2.id_gwrthrych_dogfen WHERE T1.perchennog  =  'Marlin'	cre_dogfen_a_chasgliadau
SELECT T2.perchennog FROM gwrthrychau_dogfen AS T1 JOIN gwrthrychau_dogfen AS T2 ON T1.id_gwrthrych_dogfen_rhiant = T2.id_gwrthrych_dogfen WHERE T1.perchennog  =  'Marlin'	cre_dogfen_a_chasgliadau
SELECT DISTINCT T2.disgrifiad FROM gwrthrychau_dogfen AS T1 JOIN gwrthrychau_dogfen AS T2 ON T1.id_gwrthrych_dogfen_rhiant = T2.id_gwrthrych_dogfen	cre_dogfen_a_chasgliadau
SELECT DISTINCT T2.disgrifiad FROM gwrthrychau_dogfen AS T1 JOIN gwrthrychau_dogfen AS T2 ON T1.id_gwrthrych_dogfen_rhiant = T2.id_gwrthrych_dogfen	cre_dogfen_a_chasgliadau
SELECT count(*) FROM gwrthrychau_dogfen WHERE perchennog = "Marlin";	cre_dogfen_a_chasgliadau
SELECT count(*) FROM gwrthrychau_dogfen WHERE perchennog = "Marlin";	cre_dogfen_a_chasgliadau
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen EXCEPT SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen	cre_dogfen_a_chasgliadau
SELECT id_gwrthrych_dogfen FROM gwrthrychau_dogfen EXCEPT SELECT id_gwrthrych_dogfen_rhiant FROM gwrthrychau_dogfen	cre_dogfen_a_chasgliadau
SELECT T2.id_gwrthrych_dogfen ,  count(*) FROM gwrthrychau_dogfen AS T1 JOIN gwrthrychau_dogfen AS T2 ON T1.id_gwrthrych_dogfen_rhiant = T2.id_gwrthrych_dogfen GROUP BY T2.id_gwrthrych_dogfen;	cre_dogfen_a_chasgliadau
SELECT T2.id_gwrthrych_dogfen ,  count(*) FROM gwrthrychau_dogfen AS T1 JOIN gwrthrychau_dogfen AS T2 ON T1.id_gwrthrych_dogfen_rhiant = T2.id_gwrthrych_dogfen GROUP BY T2.id_gwrthrych_dogfen;	cre_dogfen_a_chasgliadau
SELECT enw_casgliad FROM casgliadau;	cre_dogfen_a_chasgliadau
SELECT enw_casgliad FROM casgliadau;	cre_dogfen_a_chasgliadau
SELECT disgrifiad_casgliad FROM casgliadau WHERE enw_casgliad = "Gorau";	cre_dogfen_a_chasgliadau
SELECT disgrifiad_casgliad FROM casgliadau WHERE enw_casgliad = "Gorau";	cre_dogfen_a_chasgliadau
SELECT T2.enw_casgliad FROM casgliadau AS T1 JOIN casgliadau AS T2 ON T1.id_casgliad_rhiant = T2.id_casgliad WHERE T1.enw_casgliad = "Braf";	cre_dogfen_a_chasgliadau
SELECT T2.enw_casgliad FROM casgliadau AS T1 JOIN casgliadau AS T2 ON T1.id_casgliad_rhiant = T2.id_casgliad WHERE T1.enw_casgliad = "Braf";	cre_dogfen_a_chasgliadau
SELECT enw_casgliad FROM casgliadau EXCEPT SELECT T2.enw_casgliad FROM casgliadau AS T1 JOIN casgliadau AS T2 ON T1.id_casgliad_rhiant = T2.id_casgliad;	cre_dogfen_a_chasgliadau
SELECT enw_casgliad FROM casgliadau EXCEPT SELECT T2.enw_casgliad FROM casgliadau AS T1 JOIN casgliadau AS T2 ON T1.id_casgliad_rhiant = T2.id_casgliad;	cre_dogfen_a_chasgliadau
SELECT T2.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T1 JOIN gwrthrychau_dogfen AS T2 ON T1.id_gwrthrych_dogfen_rhiant = T2.id_gwrthrych_dogfen GROUP BY T2.id_gwrthrych_dogfen HAVING count(*)  >  1;	cre_dogfen_a_chasgliadau
SELECT T2.id_gwrthrych_dogfen FROM gwrthrychau_dogfen AS T1 JOIN gwrthrychau_dogfen AS T2 ON T1.id_gwrthrych_dogfen_rhiant = T2.id_gwrthrych_dogfen GROUP BY T2.id_gwrthrych_dogfen HAVING count(*)  >  1;	cre_dogfen_a_chasgliadau
SELECT count(*) FROM casgliadau AS T1 JOIN casgliadau AS T2 ON T1.id_casgliad_rhiant = T2.id_casgliad WHERE T2.enw_casgliad = "Gorau";	cre_dogfen_a_chasgliadau
SELECT count(*) FROM casgliadau AS T1 JOIN casgliadau AS T2 ON T1.id_casgliad_rhiant = T2.id_casgliad WHERE T2.enw_casgliad = "Gorau";	cre_dogfen_a_chasgliadau
select t1.id_gwrthrych_dogfen from aelodau_is_set_dogfen as t1 join gwrthrychau_dogfen as t2 on t1.id_gwrthrych_dogfen  =  t2.id_gwrthrych_dogfen where t2.perchennog  =  'ransom'	cre_dogfen_a_chasgliadau
select t1.id_gwrthrych_dogfen from aelodau_is_set_dogfen as t1 join gwrthrychau_dogfen as t2 on t1.id_gwrthrych_dogfen  =  t2.id_gwrthrych_dogfen where t2.perchennog  =  'ransom'	cre_dogfen_a_chasgliadau
SELECT T2.id_is_set_casgliad ,  T1.enw_is_set_casgliad ,  count(*) FROM is_setiau_casgliad AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T1.id_is_set_casgliad =  T2.id_is_set_casgliad GROUP BY T2.id_is_set_casgliad;	cre_dogfen_a_chasgliadau
SELECT T2.id_is_set_casgliad ,  T1.enw_is_set_casgliad ,  count(*) FROM is_setiau_casgliad AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T1.id_is_set_casgliad =  T2.id_is_set_casgliad GROUP BY T2.id_is_set_casgliad;	cre_dogfen_a_chasgliadau
SELECT T2.id_gwrthrych_dogfen ,  count(*) FROM gwrthrychau_dogfen AS T1 JOIN gwrthrychau_dogfen AS T2 ON T1.id_gwrthrych_dogfen_rhiant = T2.id_gwrthrych_dogfen GROUP BY T2.id_gwrthrych_dogfen ORDER BY count(*) DESC LIMIT 1;	cre_dogfen_a_chasgliadau
SELECT T2.id_gwrthrych_dogfen ,  count(*) FROM gwrthrychau_dogfen AS T1 JOIN gwrthrychau_dogfen AS T2 ON T1.id_gwrthrych_dogfen_rhiant = T2.id_gwrthrych_dogfen GROUP BY T2.id_gwrthrych_dogfen ORDER BY count(*) DESC LIMIT 1;	cre_dogfen_a_chasgliadau
SELECT id_gwrthrych_dogfen , count(*) FROM aelodau_is_set_dogfen GROUP BY id_gwrthrych_dogfen ORDER BY count(*) ASC LIMIT 1;	cre_dogfen_a_chasgliadau
select id_gwrthrych_dogfen , count(*) from aelodau_is_set_dogfen group by id_gwrthrych_dogfen order by count(*) asc limit 1;	cre_dogfen_a_chasgliadau
select id_gwrthrych_dogfen , count(*) from aelodau_is_set_dogfen group by id_gwrthrych_dogfen having count(*) between 2 and 4;	cre_dogfen_a_chasgliadau
SELECT id_gwrthrych_dogfen , count(*) FROM aelodau_is_set_dogfen GROUP BY id_gwrthrych_dogfen HAVING count(*) BETWEEN 2 AND 4;	cre_dogfen_a_chasgliadau
SELECT DISTINCT perchennog FROM aelodau_is_set_dogfen AS T1 JOIN gwrthrychau_dogfen AS T2 ON T1.id_gwrthrych_dogfen_cysylltiedig  =  T2.id_gwrthrych_dogfen WHERE T2.perchennog  =  'Braeden';	cre_dogfen_a_chasgliadau
SELECT DISTINCT perchennog FROM aelodau_is_set_dogfen AS T1 JOIN gwrthrychau_dogfen AS T2 ON T1.id_gwrthrych_dogfen_cysylltiedig  =  T2.id_gwrthrych_dogfen WHERE T2.perchennog  =  'Braeden';	cre_dogfen_a_chasgliadau
SELECT DISTINCT T1.enw_is_set_dogfen FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen =  T2.id_is_set_dogfen JOIN gwrthrychau_dogfen AS T3 ON T2.id_gwrthrych_dogfen  =  T3.id_gwrthrych_dogfen WHERE T3.perchennog  =  'Braeden'	cre_dogfen_a_chasgliadau
SELECT DISTINCT T1.enw_is_set_dogfen FROM is_setiau_dogfen AS T1 JOIN aelodau_is_set_dogfen AS T2 ON T1.id_is_set_dogfen =  T2.id_is_set_dogfen JOIN gwrthrychau_dogfen AS T3 ON T2.id_gwrthrych_dogfen  =  T3.id_gwrthrych_dogfen WHERE T3.perchennog  =  'Braeden'	cre_dogfen_a_chasgliadau
SELECT T1.id_is_set_dogfen ,  T2.enw_is_set_dogfen , count(DISTINCT T1.id_gwrthrych_dogfen) FROM aelodau_is_set_dogfen AS T1 JOIN is_setiau_dogfen AS T2 ON T1.id_is_set_dogfen =  T2.id_is_set_dogfen GROUP BY T1.id_is_set_dogfen;	cre_dogfen_a_chasgliadau
SELECT T1.id_is_set_dogfen ,  T2.enw_is_set_dogfen , count(DISTINCT T1.id_gwrthrych_dogfen) FROM aelodau_is_set_dogfen AS T1 JOIN is_setiau_dogfen AS T2 ON T1.id_is_set_dogfen =  T2.id_is_set_dogfen GROUP BY T1.id_is_set_dogfen;	cre_dogfen_a_chasgliadau
select t1.id_is_set_dogfen ,  t2.enw_is_set_dogfen , count(distinct t1.id_gwrthrych_dogfen) from aelodau_is_set_dogfen as t1 join is_setiau_dogfen as t2 on t1.id_is_set_dogfen =  t2.id_is_set_dogfen group by t1.id_is_set_dogfen order by count(*) desc limit 1;	cre_dogfen_a_chasgliadau
select t1.id_is_set_dogfen ,  t2.enw_is_set_dogfen , count(distinct t1.id_gwrthrych_dogfen) from aelodau_is_set_dogfen as t1 join is_setiau_dogfen as t2 on t1.id_is_set_dogfen =  t2.id_is_set_dogfen group by t1.id_is_set_dogfen order by count(*) desc limit 1;	cre_dogfen_a_chasgliadau
SELECT DISTINCT T1.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen AS T1 JOIN is_setiau_dogfen AS T2 ON T1.id_is_set_dogfen =  T2.id_is_set_dogfen WHERE T2.enw_is_set_dogfen = "Gorau ar gyfer 2000";	cre_dogfen_a_chasgliadau
SELECT DISTINCT T1.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen AS T1 JOIN is_setiau_dogfen AS T2 ON T1.id_is_set_dogfen =  T2.id_is_set_dogfen WHERE T2.enw_is_set_dogfen = "Gorau ar gyfer 2000";	cre_dogfen_a_chasgliadau
SELECT DISTINCT T3.enw_is_set_dogfen ,  T1.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen AS T1 JOIN aelodau_is_set_dogfen  AS T2 ON T1.id_gwrthrych_dogfen_cysylltiedig = T2.id_gwrthrych_dogfen JOIN is_setiau_dogfen AS T3 ON T2.id_is_set_dogfen =  T3.id_is_set_dogfen	cre_dogfen_a_chasgliadau
select distinct t3.enw_is_set_dogfen ,  t1.id_gwrthrych_dogfen from aelodau_is_set_dogfen as t1 join aelodau_is_set_dogfen  as t2 on t1.id_gwrthrych_dogfen_cysylltiedig = t2.id_gwrthrych_dogfen join is_setiau_dogfen as t3 on t2.id_is_set_dogfen =  t3.id_is_set_dogfen	cre_dogfen_a_chasgliadau
select t1.enw_casgliad from casgliadau as t1 join dogfennau_mewn_casgliadau as t2 on t1.id_casgliad = t2.id_casgliad join gwrthrychau_dogfen as t3 on t2.id_gwrthrych_dogfen  =  t3.id_gwrthrych_dogfen where t3.perchennog  =  'ransom'	cre_dogfen_a_chasgliadau
SELECT T1.enw_casgliad FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad JOIN gwrthrychau_dogfen AS T3 ON T2.id_gwrthrych_dogfen  =  T3.id_gwrthrych_dogfen WHERE T3.perchennog  =  'Ransom'	cre_dogfen_a_chasgliadau
SELECT count(*) ,  T2.id_gwrthrych_dogfen FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad GROUP BY T2.id_gwrthrych_dogfen	cre_dogfen_a_chasgliadau
SELECT count(*) ,  T2.id_gwrthrych_dogfen FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad GROUP BY T2.id_gwrthrych_dogfen	cre_dogfen_a_chasgliadau
SELECT count(*) FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = "Gorau";	cre_dogfen_a_chasgliadau
SELECT count(*) FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = "Gorau";	cre_dogfen_a_chasgliadau
SELECT T2.id_gwrthrych_dogfen FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = "Gorau";	cre_dogfen_a_chasgliadau
SELECT T2.id_gwrthrych_dogfen FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = "Gorau";	cre_dogfen_a_chasgliadau
SELECT T1.enw_casgliad ,  T1.id_casgliad ,  count(*) FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = "Gorau" GROUP BY T1.id_casgliad ORDER BY count(*) DESC LIMIT 1;	cre_dogfen_a_chasgliadau
SELECT T1.enw_casgliad ,  T1.id_casgliad ,  count(*) FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = "Gorau" GROUP BY T1.id_casgliad ORDER BY count(*) DESC LIMIT 1;	cre_dogfen_a_chasgliadau
SELECT DISTINCT T1.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen AS T1 JOIN is_setiau_dogfen AS T2 ON T1.id_is_set_dogfen =  T2.id_is_set_dogfen JOIN dogfennau_mewn_casgliadau AS T3 ON T1.id_gwrthrych_dogfen  =  T3.id_gwrthrych_dogfen JOIN casgliadau AS T4 ON T3.id_casgliad  =  T4.id_casgliad WHERE T2.enw_is_set_dogfen = "Gorau ar gyfer 2000" AND T4.enw_casgliad = "Gorau";	cre_dogfen_a_chasgliadau
SELECT DISTINCT T1.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen AS T1 JOIN is_setiau_dogfen AS T2 ON T1.id_is_set_dogfen =  T2.id_is_set_dogfen JOIN dogfennau_mewn_casgliadau AS T3 ON T1.id_gwrthrych_dogfen  =  T3.id_gwrthrych_dogfen JOIN casgliadau AS T4 ON T3.id_casgliad  =  T4.id_casgliad WHERE T2.enw_is_set_dogfen = "Gorau ar gyfer 2000" AND T4.enw_casgliad = "Gorau";	cre_dogfen_a_chasgliadau
SELECT DISTINCT T2.id_gwrthrych_dogfen FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = "Gorau" EXCEPT SELECT DISTINCT T3.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen AS T3 JOIN is_setiau_dogfen AS T4 ON T3.id_is_set_dogfen =  T4.id_is_set_dogfen WHERE T4.enw_is_set_dogfen = "Gorau ar gyfer 2000"	cre_dogfen_a_chasgliadau
SELECT DISTINCT T2.id_gwrthrych_dogfen FROM casgliadau AS T1 JOIN dogfennau_mewn_casgliadau AS T2 ON T1.id_casgliad = T2.id_casgliad WHERE T1.enw_casgliad = "Gorau" EXCEPT SELECT DISTINCT T3.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen AS T3 JOIN is_setiau_dogfen AS T4 ON T3.id_is_set_dogfen =  T4.id_is_set_dogfen WHERE T4.enw_is_set_dogfen = "Gorau ar gyfer 2000"	cre_dogfen_a_chasgliadau
SELECT DISTINCT T1.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen AS T1 JOIN is_setiau_dogfen AS T2 ON T1.id_is_set_dogfen =  T2.id_is_set_dogfen JOIN dogfennau_mewn_casgliadau AS T3 ON T1.id_gwrthrych_dogfen  =  T3.id_gwrthrych_dogfen JOIN casgliadau AS T4 ON T3.id_casgliad  =  T4.id_casgliad WHERE T2.enw_is_set_dogfen = "Gorau ar gyfer 2000" OR T4.enw_casgliad = "Gorau";	cre_dogfen_a_chasgliadau
SELECT DISTINCT T1.id_gwrthrych_dogfen FROM aelodau_is_set_dogfen AS T1 JOIN is_setiau_dogfen AS T2 ON T1.id_is_set_dogfen =  T2.id_is_set_dogfen JOIN dogfennau_mewn_casgliadau AS T3 ON T1.id_gwrthrych_dogfen  =  T3.id_gwrthrych_dogfen JOIN casgliadau AS T4 ON T3.id_casgliad  =  T4.id_casgliad WHERE T2.enw_is_set_dogfen = "Gorau ar gyfer 2000" OR T4.enw_casgliad = "Gorau";	cre_dogfen_a_chasgliadau
SELECT DISTINCT T4.enw_casgliad FROM aelodau_is_set_casgliad AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T1.id_casgliad_cysylltiedig = T2.id_casgliad JOIN casgliadau AS T3 ON T1.id_casgliad = T3.id_casgliad JOIN casgliadau AS T4 ON T2.id_casgliad = T4.id_casgliad WHERE T3.enw_casgliad = "Gorau";	cre_dogfen_a_chasgliadau
SELECT DISTINCT T4.enw_casgliad FROM aelodau_is_set_casgliad AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T1.id_casgliad_cysylltiedig = T2.id_casgliad JOIN casgliadau AS T3 ON T1.id_casgliad = T3.id_casgliad JOIN casgliadau AS T4 ON T2.id_casgliad = T4.id_casgliad WHERE T3.enw_casgliad = "Gorau";	cre_dogfen_a_chasgliadau
SELECT count(DISTINCT T1.id_casgliad_cysylltiedig) FROM aelodau_is_set_casgliad AS T1 JOIN casgliadau AS T2 ON T1.id_casgliad  =  T2.id_casgliad WHERE T2.enw_casgliad = "Gorau";	cre_dogfen_a_chasgliadau
SELECT count(DISTINCT T1.id_casgliad_cysylltiedig) FROM aelodau_is_set_casgliad AS T1 JOIN casgliadau AS T2 ON T1.id_casgliad  =  T2.id_casgliad WHERE T2.enw_casgliad = "Gorau";	cre_dogfen_a_chasgliadau
SELECT DISTINCT T1.enw_is_set_casgliad FROM is_setiau_casgliad AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T1.id_is_set_casgliad =  T2.id_is_set_casgliad JOIN casgliadau AS T3 ON T2.id_casgliad =  T3.id_casgliad WHERE T3.enw_casgliad = "Gorau";	cre_dogfen_a_chasgliadau
SELECT DISTINCT T1.enw_is_set_casgliad FROM is_setiau_casgliad AS T1 JOIN aelodau_is_set_casgliad AS T2 ON T1.id_is_set_casgliad =  T2.id_is_set_casgliad JOIN casgliadau AS T3 ON T2.id_casgliad =  T3.id_casgliad WHERE T3.enw_casgliad = "Gorau";	cre_dogfen_a_chasgliadau
SELECT count(*) FROM caneuon WHERE enw LIKE "%Cariad%"	cystadleuaeth_canu
SELECT enw FROM caneuon ORDER BY enw	cystadleuaeth_canu
select enw , iaith from caneuon	cystadleuaeth_canu
SELECT max(ansawdd_sain_llais) ,  min(ansawdd_sain_llais) FROM sgor_perfformiad	cystadleuaeth_canu
SELECT T1.ansawdd_sain_llais ,  T1.tempo_rhythm ,  T1.presenoldeb_llwyfan FROM sgor_perfformiad AS T1 JOIN cyfranogwyr AS T2 ON T1.id_cyfranogwr  =  T2.id WHERE T2.enw  =  'Freeway'	cystadleuaeth_canu
SELECT id ,  iaith ,  artist_gwreiddiol FROM caneuon WHERE enw != 'Love'	cystadleuaeth_canu
SELECT enw ,  artist_gwreiddiol FROM caneuon WHERE cyfieithiad_saesneg  =  'All the streets of love'	cystadleuaeth_canu
SELECT DISTINCT T2.presenoldeb_llwyfan FROM caneuon AS T1 JOIN sgor_perfformiad AS T2 ON T1.id  =  T2.id_caneuon WHERE T1.iaith  =  'Saesneg'	cystadleuaeth_canu
SELECT T1.id ,  T1.enw FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T2.id_cyfranogwr  =  T1.id GROUP BY T1.id HAVING count(*)  >=  2	cystadleuaeth_canu
SELECT T1.id ,  T1.enw ,  T1.poblogrwydd FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T2.id_cyfranogwr  =  T1.id GROUP BY T1.id ORDER BY count(*)	cystadleuaeth_canu
SELECT T1.id ,  T1.enw FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T2.id_cyfranogwr  =  T1.id WHERE T2.ansawdd_sain_llais  =  5 OR T2.tempo_rhythm  =  5	cystadleuaeth_canu
SELECT T1.ansawdd_sain_llais FROM sgor_perfformiad AS T1 JOIN caneuon AS T2 ON T1.id_caneuon  =  T2.id WHERE T2.enw  =  ' Merched y Balcanau ' AND T2.iaith  =  'Saesneg'	cystadleuaeth_canu
SELECT T1.id ,  T1.enw FROM caneuon AS T1 JOIN sgor_perfformiad AS T2 ON T1.id  =  T2.id_caneuon GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1	cystadleuaeth_canu
SELECT count(*) FROM sgor_perfformiad WHERE presenoldeb_llwyfan  <  7 OR presenoldeb_llwyfan  >  9	cystadleuaeth_canu
SELECT count(*) FROM caneuon WHERE id NOT IN ( SELECT id_caneuon FROM sgor_perfformiad );	cystadleuaeth_canu
SELECT avg(T2.tempo_rhythm) ,  T1.iaith FROM caneuon AS T1 JOIN sgor_perfformiad AS T2 ON T2.id_caneuon  =  T1.id GROUP BY T1.iaith	cystadleuaeth_canu
SELECT DISTINCT T1.enw FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T2.id_cyfranogwr  =  T1.id JOIN caneuon AS T3 ON T3.id  =  T2.id_caneuon WHERE T3.iaith  =  'Saesneg'	cystadleuaeth_canu
SELECT T1.enw ,  T1.poblogrwydd FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T2.id_cyfranogwr  =  T1.id JOIN caneuon AS T3 ON T3.id  =  T2.id_caneuon WHERE T3.iaith  =  'Croateg' INTERSECT SELECT T1.enw ,  T1.poblogrwydd FROM cyfranogwyr AS T1 JOIN sgor_perfformiad AS T2 ON T2.id_cyfranogwr  =  T1.id JOIN caneuon AS T3 ON T3.id  =  T2.id_caneuon WHERE T3.iaith  =  'Saesneg'	cystadleuaeth_canu
SELECT enw FROM caneuon WHERE enw LIKE "%Yw%"	cystadleuaeth_canu
select t2.artist_gwreiddiol from sgor_perfformiad as t1 join caneuon as t2 on t2.id  =  t1.id_caneuon where t1.tempo_rhythm  >  5 order by t1.ansawdd_sain_llais desc	cystadleuaeth_canu
SELECT count(*) FROM dinas	cyfeiriad_1
SELECT count(*) FROM dinas	cyfeiriad_1
select distinct talaith from dinas	cyfeiriad_1
SELECT DISTINCT talaith FROM dinas	cyfeiriad_1
SELECT count(DISTINCT gwlad) FROM dinas	cyfeiriad_1
SELECT count(DISTINCT gwlad) FROM dinas	cyfeiriad_1
SELECT enw_dinas ,  cod_dinas ,  talaith ,  gwlad FROM dinas	cyfeiriad_1
SELECT enw_dinas ,  cod_dinas ,  talaith ,  gwlad FROM dinas	cyfeiriad_1
SELECT lledred ,  hydred FROM dinas WHERE enw_dinas  =  "Baltimore"	cyfeiriad_1
SELECT lledred ,  hydred FROM dinas WHERE enw_dinas  =  "Baltimore"	cyfeiriad_1
SELECT enw_dinas FROM dinas WHERE talaith  =  "PA"	cyfeiriad_1
SELECT enw_dinas FROM dinas WHERE talaith  =  "PA"	cyfeiriad_1
SELECT count(*) FROM dinas WHERE gwlad  =  "CANADA"	cyfeiriad_1
SELECT count(*) FROM dinas WHERE gwlad  =  "CANADA"	cyfeiriad_1
SELECT enw_dinas FROM dinas WHERE gwlad  =  "UDA" ORDER BY lledred	cyfeiriad_1
SELECT enw_dinas FROM dinas WHERE gwlad  =  "UDA" ORDER BY lledred	cyfeiriad_1
SELECT talaith ,  count(*) FROM dinas GROUP BY talaith	cyfeiriad_1
SELECT talaith ,  count(*) FROM dinas GROUP BY talaith	cyfeiriad_1
select gwlad ,  count(*) from dinas group by gwlad	cyfeiriad_1
SELECT gwlad ,  count(*) FROM dinas GROUP BY gwlad	cyfeiriad_1
SELECT talaith FROM dinas GROUP BY talaith HAVING count(*)  >=  2	cyfeiriad_1
SELECT talaith FROM dinas GROUP BY talaith HAVING count(*)  >=  2	cyfeiriad_1
SELECT talaith FROM dinas GROUP BY talaith ORDER BY count(*) DESC LIMIT 1	cyfeiriad_1
SELECT talaith FROM dinas GROUP BY talaith ORDER BY count(*) DESC LIMIT 1	cyfeiriad_1
SELECT gwlad FROM dinas GROUP BY gwlad ORDER BY count(*) ASC LIMIT 1	cyfeiriad_1
SELECT gwlad FROM dinas GROUP BY gwlad ORDER BY count(*) ASC LIMIT 1	cyfeiriad_1
SELECT T2.enw_cyntaf ,  T2.cyfenw FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas WHERE T1.talaith  =  "MD"	cyfeiriad_1
SELECT T2.enw_cyntaf ,  T2.cyfenw FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas WHERE T1.talaith  =  "MD"	cyfeiriad_1
SELECT count(*) FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas WHERE T1.gwlad  =  "CHINA"	cyfeiriad_1
SELECT count(*) FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas WHERE T1.gwlad  =  "CHINA"	cyfeiriad_1
SELECT T2.enw_cyntaf ,  T2.prif_bwnc FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas WHERE T1.enw_dinas  =  "Baltimore"	cyfeiriad_1
SELECT T2.enw_cyntaf ,  T2.prif_bwnc FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas WHERE T1.enw_dinas  =  "Baltimore"	cyfeiriad_1
SELECT T1.gwlad ,  count(*) FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas GROUP BY T1.gwlad	cyfeiriad_1
SELECT T1.gwlad ,  count(*) FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas GROUP BY T1.gwlad	cyfeiriad_1
SELECT T1.enw_dinas ,  count(*) FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas GROUP BY T1.cod_dinas	cyfeiriad_1
SELECT T1.enw_dinas ,  count(*) FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas GROUP BY T1.cod_dinas	cyfeiriad_1
SELECT T1.talaith FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas GROUP BY T1.talaith ORDER BY count(*) DESC LIMIT 1	cyfeiriad_1
SELECT T1.talaith FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas GROUP BY T1.talaith ORDER BY count(*) DESC LIMIT 1	cyfeiriad_1
SELECT T1.gwlad FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas GROUP BY T1.gwlad ORDER BY count(*) LIMIT 1	cyfeiriad_1
SELECT T1.gwlad FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas GROUP BY T1.gwlad ORDER BY count(*) LIMIT 1	cyfeiriad_1
SELECT T1.enw_dinas FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas GROUP BY T1.cod_dinas HAVING count(*)  >=  3	cyfeiriad_1
SELECT T1.enw_dinas FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas GROUP BY T1.cod_dinas HAVING count(*)  >=  3	cyfeiriad_1
SELECT T1.talaith FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas GROUP BY T1.talaith HAVING count(*)  >  5	cyfeiriad_1
SELECT T1.talaith FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas GROUP BY T1.talaith HAVING count(*)  >  5	cyfeiriad_1
SELECT id_myfyriwr FROM myfyriwr EXCEPT SELECT id_myfyriwr FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas WHERE gwlad  =  "UDA"	cyfeiriad_1
SELECT id_myfyriwr FROM myfyriwr EXCEPT SELECT id_myfyriwr FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas WHERE gwlad  =  "UDA"	cyfeiriad_1
SELECT id_myfyriwr FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas WHERE T1.talaith  =  "PA"  AND T2.rhyw  =  'F'	cyfeiriad_1
SELECT id_myfyriwr FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas WHERE T1.talaith  =  "PA"  AND T2.rhyw  =  'F'	cyfeiriad_1
SELECT id_myfyriwr FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas WHERE T2.rhyw  =  'M' AND T1.gwlad != "UDA"	cyfeiriad_1
SELECT id_myfyriwr FROM dinas AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas  =  T2.cod_dinas WHERE T2.rhyw  =  'M' AND T1.gwlad != "UDA"	cyfeiriad_1
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1  =  "BAL" AND cod_dinas2  =  "CHI"	cyfeiriad_1
SELECT pellter FROM pellter_uniongyrchol WHERE cod_dinas1  =  "BAL" AND cod_dinas2  =  "CHI"	cyfeiriad_1
SELECT pellter FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1  =  T2.cod_dinas JOIN dinas AS T3 ON T1.cod_dinas2  =  T3.cod_dinas WHERE T2.enw_dinas  =  "Boston" AND T3.enw_dinas  =  "Newark"	cyfeiriad_1
SELECT pellter FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1  =  T2.cod_dinas JOIN dinas AS T3 ON T1.cod_dinas2  =  T3.cod_dinas WHERE T2.enw_dinas  =  "Boston" AND T3.enw_dinas  =  "Newark"	cyfeiriad_1
SELECT avg(pellter) ,  min(pellter) ,  max(pellter) FROM pellter_uniongyrchol	cyfeiriad_1
SELECT avg(pellter) ,  min(pellter) ,  max(pellter) FROM pellter_uniongyrchol	cyfeiriad_1
SELECT cod_dinas1 ,  cod_dinas2 FROM pellter_uniongyrchol ORDER BY pellter DESC LIMIT 1	cyfeiriad_1
SELECT cod_dinas1 ,  cod_dinas2 FROM pellter_uniongyrchol ORDER BY pellter DESC LIMIT 1	cyfeiriad_1
SELECT cod_dinas1 ,  cod_dinas2 FROM pellter_uniongyrchol WHERE pellter  >  (SELECT avg(pellter) FROM pellter_uniongyrchol)	cyfeiriad_1
SELECT cod_dinas1 ,  cod_dinas2 FROM pellter_uniongyrchol WHERE pellter  >  (SELECT avg(pellter) FROM pellter_uniongyrchol)	cyfeiriad_1
SELECT cod_dinas1 ,  cod_dinas2 FROM pellter_uniongyrchol WHERE pellter  <  1000	cyfeiriad_1
SELECT cod_dinas1 ,  cod_dinas2 FROM pellter_uniongyrchol WHERE pellter  <  1000	cyfeiriad_1
SELECT sum(pellter) FROM pellter_uniongyrchol WHERE cod_dinas1  =  "BAL"	cyfeiriad_1
SELECT sum(pellter) FROM pellter_uniongyrchol WHERE cod_dinas1  =  "BAL"	cyfeiriad_1
SELECT avg(pellter) FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1  =  T2.cod_dinas WHERE T2.enw_dinas  =  "Boston"	cyfeiriad_1
SELECT avg(pellter) FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1  =  T2.cod_dinas WHERE T2.enw_dinas  =  "Boston"	cyfeiriad_1
SELECT T3.enw_dinas FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1  =  T2.cod_dinas JOIN dinas AS T3 ON T1.cod_dinas2  =  T3.cod_dinas WHERE T2.enw_dinas  =  "Chicago" ORDER BY pellter LIMIT 1	cyfeiriad_1
SELECT T3.enw_dinas FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1  =  T2.cod_dinas JOIN dinas AS T3 ON T1.cod_dinas2  =  T3.cod_dinas WHERE T2.enw_dinas  =  "Chicago" ORDER BY pellter LIMIT 1	cyfeiriad_1
SELECT T3.enw_dinas FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1  =  T2.cod_dinas JOIN dinas AS T3 ON T1.cod_dinas2  =  T3.cod_dinas WHERE T2.enw_dinas  =  "Boston" ORDER BY pellter DESC LIMIT 1	cyfeiriad_1
SELECT T3.enw_dinas FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1  =  T2.cod_dinas JOIN dinas AS T3 ON T1.cod_dinas2  =  T3.cod_dinas WHERE T2.enw_dinas  =  "Boston" ORDER BY pellter DESC LIMIT 1	cyfeiriad_1
SELECT cod_dinas1 ,  sum(pellter) FROM pellter_uniongyrchol GROUP BY cod_dinas1	cyfeiriad_1
SELECT cod_dinas1 ,  sum(pellter) FROM pellter_uniongyrchol GROUP BY cod_dinas1	cyfeiriad_1
SELECT T2.enw_dinas ,  avg(pellter) FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1  =  T2.cod_dinas GROUP BY T1.cod_dinas1	cyfeiriad_1
SELECT T2.enw_dinas ,  avg(pellter) FROM pellter_uniongyrchol AS T1 JOIN dinas AS T2 ON T1.cod_dinas1  =  T2.cod_dinas GROUP BY T1.cod_dinas1	cyfeiriad_1
SELECT pellter FROM pellter_uniongyrchol AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas1  =  T2.cod_dinas JOIN myfyriwr AS T3 ON T1.cod_dinas2  =  T3.cod_dinas WHERE T2.enw_cyntaf  =  "Linda" AND T2.cyfenw  =  "Smith" AND T3.enw_cyntaf  =  "Tracy" AND T3.cyfenw  =  "Kim"	cyfeiriad_1
SELECT pellter FROM pellter_uniongyrchol AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas1  =  T2.cod_dinas JOIN myfyriwr AS T3 ON T1.cod_dinas2  =  T3.cod_dinas WHERE T2.enw_cyntaf  =  "Linda" AND T2.cyfenw  =  "Smith" AND T3.enw_cyntaf  =  "Tracy" AND T3.cyfenw  =  "Kim"	cyfeiriad_1
SELECT T3.enw_cyntaf ,  T3.cyfenw FROM pellter_uniongyrchol AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas1  =  T2.cod_dinas JOIN myfyriwr AS T3 ON T1.cod_dinas2  =  T3.cod_dinas WHERE T2.enw_cyntaf  =  "Linda" AND T2.cyfenw  =  "Smith" ORDER BY pellter DESC LIMIT 1	cyfeiriad_1
SELECT T3.enw_cyntaf ,  T3.cyfenw FROM pellter_uniongyrchol AS T1 JOIN myfyriwr AS T2 ON T1.cod_dinas1  =  T2.cod_dinas JOIN myfyriwr AS T3 ON T1.cod_dinas2  =  T3.cod_dinas WHERE T2.enw_cyntaf  =  "Linda" AND T2.cyfenw  =  "Smith" ORDER BY pellter DESC LIMIT 1	cyfeiriad_1
SELECT talaith FROM myfyriwr AS T1 JOIN dinas AS T2 ON T1.cod_dinas  =  T2.cod_dinas WHERE T1.enw_cyntaf  =  "Linda"	cyfeiriad_1
SELECT talaith FROM myfyriwr AS T1 JOIN dinas AS T2 ON T1.cod_dinas  =  T2.cod_dinas WHERE T1.enw_cyntaf  =  "Linda"	cyfeiriad_1
SELECT * FROM morwyr WHERE oedran  >  30	cwch_1
SELECT * FROM morwyr WHERE oedran  >  30	cwch_1
SELECT enw ,  oedran FROM morwyr WHERE oedran  <  30	cwch_1
SELECT enw ,  oedran FROM morwyr WHERE oedran  <  30	cwch_1
SELECT DISTINCT id_cwch FROM archebion WHERE id_morwr = 1	cwch_1
SELECT DISTINCT id_cwch FROM archebion WHERE id_morwr = 1	cwch_1
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr  =  T2.id_morwr WHERE T2.id_cwch  =  102	cwch_1
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr  =  T2.id_morwr WHERE T2.id_cwch  =  102	cwch_1
SELECT DISTINCT id_cwch FROM archebion	cwch_1
SELECT DISTINCT id_cwch FROM archebion	cwch_1
SELECT enw FROM morwyr WHERE enw LIKE '%e%'	cwch_1
SELECT enw FROM morwyr WHERE enw LIKE '%e%'	cwch_1
SELECT DISTINCT id_morwr FROM morwyr WHERE oedran  >  (SELECT min(oedran) FROM morwyr);	cwch_1
SELECT DISTINCT id_morwr FROM morwyr WHERE oedran  >  (SELECT min(oedran) FROM morwyr);	cwch_1
SELECT DISTINCT enw FROM morwyr WHERE oedran  >  (SELECT min(oedran) FROM morwyr WHERE sgor  >  7);	cwch_1
SELECT DISTINCT enw FROM morwyr WHERE oedran  >  (SELECT min(oedran) FROM morwyr WHERE sgor  >  7);	cwch_1
SELECT DISTINCT T1.enw ,  T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr  =  T2.id_morwr	cwch_1
SELECT DISTINCT T1.enw ,  T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr  =  T2.id_morwr	cwch_1
SELECT DISTINCT T1.enw ,  T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr  =  T2.id_morwr GROUP BY T2.id_morwr HAVING COUNT(*)  >  1	cwch_1
select distinct t1.enw ,  t1.id_morwr from morwyr as t1 join archebion as t2 on t1.id_morwr  =  t2.id_morwr group by t2.id_morwr having count(*)  >=  2	cwch_1
SELECT DISTINCT T2.id_morwr FROM cychod AS T1 JOIN archebion AS T2 ON  T1.id_cwch  =  T2.id_cwch WHERE T1.lliw  =  'coch' OR T1.lliw  =  "glas"	cwch_1
SELECT DISTINCT T2.id_morwr FROM cychod AS T1 JOIN archebion AS T2 ON  T1.id_cwch  =  T2.id_cwch WHERE T1.lliw  =  'coch' OR T1.lliw  =  "glas"	cwch_1
SELECT DISTINCT T2.id_morwr ,  T3.enw FROM cychod AS T1 JOIN archebion AS T2 ON  T1.id_cwch  =  T2.id_cwch JOIN morwyr AS T3 ON T2.id_morwr  =  T3.id_morwr WHERE T1.lliw  =  'coch' OR T1.lliw  =  "glas"	cwch_1
SELECT DISTINCT T2.id_morwr ,  T3.enw FROM cychod AS T1 JOIN archebion AS T2 ON  T1.id_cwch  =  T2.id_cwch JOIN morwyr AS T3 ON T2.id_morwr  =  T3.id_morwr WHERE T1.lliw  =  'coch' OR T1.lliw  =  "glas"	cwch_1
SELECT DISTINCT T2.id_morwr FROM cychod AS T1 JOIN archebion AS T2 ON  T1.id_cwch  =  T2.id_cwch WHERE T1.lliw  =  'coch' INTERSECT SELECT DISTINCT T2.id_morwr FROM cychod AS T1 JOIN archebion AS T2 ON  T1.id_cwch  =  T2.id_cwch WHERE T1.lliw  =  "glas"	cwch_1
SELECT DISTINCT T2.id_morwr FROM cychod AS T1 JOIN archebion AS T2 ON  T1.id_cwch  =  T2.id_cwch WHERE T1.lliw  =  'coch' INTERSECT SELECT DISTINCT T2.id_morwr FROM cychod AS T1 JOIN archebion AS T2 ON  T1.id_cwch  =  T2.id_cwch WHERE T1.lliw  =  "glas"	cwch_1
SELECT DISTINCT T2.id_morwr ,  T3.enw FROM cychod AS T1 JOIN archebion AS T2 ON  T1.id_cwch  =  T2.id_cwch JOIN morwyr AS T3 ON T2.id_morwr  =  T3.id_morwr WHERE T1.lliw  =  'coch' INTERSECT SELECT DISTINCT T2.id_morwr ,  T3.enw FROM cychod AS T1 JOIN archebion AS T2 ON  T1.id_cwch  =  T2.id_cwch JOIN morwyr AS T3 ON T2.id_morwr  =  T3.id_morwr WHERE T1.lliw  =  "glas"	cwch_1
SELECT DISTINCT T2.id_morwr ,  T3.enw FROM cychod AS T1 JOIN archebion AS T2 ON  T1.id_cwch  =  T2.id_cwch JOIN morwyr AS T3 ON T2.id_morwr  =  T3.id_morwr WHERE T1.lliw  =  'coch' INTERSECT SELECT DISTINCT T2.id_morwr ,  T3.enw FROM cychod AS T1 JOIN archebion AS T2 ON  T1.id_cwch  =  T2.id_cwch JOIN morwyr AS T3 ON T2.id_morwr  =  T3.id_morwr WHERE T1.lliw  =  "glas"	cwch_1
SELECT id_morwr FROM morwyr EXCEPT SELECT id_morwr FROM archebion	cwch_1
SELECT id_morwr FROM morwyr EXCEPT SELECT id_morwr FROM archebion	cwch_1
SELECT id_morwr ,  enw FROM morwyr EXCEPT SELECT T1.id_morwr ,  T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr  =  T2.id_morwr	cwch_1
SELECT id_morwr ,  enw FROM morwyr EXCEPT SELECT T1.id_morwr ,  T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr  =  T2.id_morwr	cwch_1
SELECT id_morwr FROM morwyr EXCEPT SELECT T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr  =  T2.id_morwr	cwch_1
SELECT id_morwr FROM morwyr EXCEPT SELECT T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr  =  T2.id_morwr	cwch_1
SELECT DISTINCT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr  =  T2.id_morwr WHERE  T2.id_cwch  =  103	cwch_1
SELECT DISTINCT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr  =  T2.id_morwr WHERE  T2.id_cwch  =  103	cwch_1
SELECT enw FROM morwyr WHERE sgor  >  (SELECT min(sgor) FROM morwyr WHERE enw  =  'Luis')	cwch_1
SELECT enw FROM morwyr WHERE sgor  >  (SELECT min(sgor) FROM morwyr WHERE enw  =  'Luis')	cwch_1
SELECT enw FROM morwyr WHERE sgor  >  (SELECT max(sgor) FROM morwyr WHERE enw  =  'Luis')	cwch_1
SELECT enw FROM morwyr WHERE sgor  >  (SELECT max(sgor) FROM morwyr WHERE enw  =  'Luis')	cwch_1
SELECT DISTINCT T1.enw ,  T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr  =  T2.id_morwr WHERE  T1.sgor  >  2	cwch_1
SELECT DISTINCT T1.enw ,  T1.id_morwr FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr  =  T2.id_morwr WHERE  T1.sgor  >  2	cwch_1
SELECT enw ,  oedran FROM morwyr WHERE oedran  =  ( SELECT max(oedran) FROM morwyr )	cwch_1
SELECT enw ,  oedran FROM morwyr WHERE oedran  =  ( SELECT max(oedran) FROM morwyr )	cwch_1
SELECT COUNT(*) FROM morwyr	cwch_1
SELECT COUNT(*) FROM morwyr	cwch_1
SELECT AVG(oedran) FROM morwyr WHERE sgor  =  7	cwch_1
SELECT AVG(oedran) FROM morwyr WHERE sgor  =  7	cwch_1
select count(*) from morwyr where enw like 'd%'	cwch_1
select count(*) from morwyr where enw like 'd%'	cwch_1
SELECT AVG(sgor) ,  MAX(oedran) FROM morwyr	cwch_1
SELECT AVG(sgor) ,  MAX(oedran) FROM morwyr	cwch_1
SELECT id_cwch ,  count(*) FROM archebion GROUP BY id_cwch	cwch_1
SELECT id_cwch ,  count(*) FROM archebion GROUP BY id_cwch	cwch_1
SELECT id_cwch ,  count(*) FROM archebion GROUP BY id_cwch HAVING id_cwch  >  50	cwch_1
SELECT id_cwch ,  count(*) FROM archebion GROUP BY id_cwch HAVING id_cwch  >  50	cwch_1
SELECT id_cwch ,  count(*) FROM archebion GROUP BY id_cwch HAVING count(*)  >  1	cwch_1
SELECT id_cwch ,  count(*) FROM archebion GROUP BY id_cwch HAVING count(*)  >  1	cwch_1
SELECT id_cwch ,  count(*) FROM archebion WHERE id_morwr  >  1 GROUP BY id_cwch	cwch_1
SELECT id_cwch ,  count(*) FROM archebion WHERE id_morwr  >  1 GROUP BY id_cwch	cwch_1
SELECT T1.sgor ,  avg(T1.oedran) FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr  =  T2.id_morwr JOIN cychod AS T3 ON T3.id_cwch  =  T2.id_cwch WHERE T3.lliw  =  'coch' GROUP BY T1.sgor	cwch_1
SELECT T1.sgor ,  avg(T1.oedran) FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr  =  T2.id_morwr JOIN cychod AS T3 ON T3.id_cwch  =  T2.id_cwch WHERE T3.lliw  =  'coch' GROUP BY T1.sgor	cwch_1
SELECT enw ,  sgor ,  oedran FROM morwyr ORDER BY sgor ,  oedran	cwch_1
SELECT enw ,  sgor ,  oedran FROM morwyr ORDER BY sgor ,  oedran	cwch_1
SELECT count(*) FROM cychod	cwch_1
SELECT count(*) FROM cychod	cwch_1
SELECT count(*) FROM cychod WHERE lliw  =  'coch'	cwch_1
SELECT count(*) FROM cychod WHERE lliw  =  'coch'	cwch_1
SELECT T3.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr  =  T2.id_morwr JOIN cychod AS T3 ON T3.id_cwch  =  T2.id_cwch WHERE T1.oedran BETWEEN 20 AND 30	cwch_1
SELECT T3.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr  =  T2.id_morwr JOIN cychod AS T3 ON T3.id_cwch  =  T2.id_cwch WHERE T1.oedran BETWEEN 20 AND 30	cwch_1
SELECT enw FROM morwyr WHERE sgor  >  (SELECT max(T1.sgor) FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr  =  T2.id_morwr JOIN cychod AS T3 ON T3.id_cwch  =  T2.id_cwch WHERE T3.lliw  =  'coch')	cwch_1
SELECT enw FROM morwyr WHERE sgor  >  (SELECT max(T1.sgor) FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr  =  T2.id_morwr JOIN cychod AS T3 ON T3.id_cwch  =  T2.id_cwch WHERE T3.lliw  =  'coch')	cwch_1
SELECT max(sgor) FROM morwyr	cwch_1
SELECT max(sgor) FROM morwyr	cwch_1
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr  =  T2.id_morwr JOIN cychod AS T3 ON T3.id_cwch  =  T2.id_cwch WHERE T3.enw  =  'Melon'	cwch_1
SELECT T1.enw FROM morwyr AS T1 JOIN archebion AS T2 ON T1.id_morwr  =  T2.id_morwr JOIN cychod AS T3 ON T3.id_cwch  =  T2.id_cwch WHERE T3.enw  =  'Melon'	cwch_1
SELECT enw ,  oedran FROM morwyr ORDER BY sgor DESC	cwch_1
SELECT enw ,  oedran FROM morwyr ORDER BY sgor DESC	cwch_1
SELECT model FROM clustffon ORDER BY pris DESC LIMIT 1	siop_glustffonau
SELECT model FROM clustffon ORDER BY pris DESC LIMIT 1	siop_glustffonau
SELECT DISTINCT model FROM clustffon ORDER BY model	siop_glustffonau
SELECT DISTINCT model FROM clustffon ORDER BY model	siop_glustffonau
SELECT dosbarth FROM clustffon GROUP BY dosbarth ORDER BY count(*) DESC LIMIT 1	siop_glustffonau
SELECT dosbarth FROM clustffon GROUP BY dosbarth ORDER BY count(*) DESC LIMIT 1	siop_glustffonau
SELECT dosbarth FROM clustffon GROUP BY dosbarth HAVING count(*)  >  2	siop_glustffonau
SELECT dosbarth FROM clustffon GROUP BY dosbarth HAVING count(*)  >  2	siop_glustffonau
SELECT count(*) ,  dosbarth FROM clustffon WHERE pris  >  200 GROUP BY dosbarth	siop_glustffonau
SELECT count(*) ,  dosbarth FROM clustffon WHERE pris  >  200 GROUP BY dosbarth	siop_glustffonau
SELECT count(DISTINCT padiau_clust) FROM clustffon	siop_glustffonau
SELECT count(DISTINCT padiau_clust) FROM clustffon	siop_glustffonau
SELECT padiau_clust FROM clustffon GROUP BY padiau_clust ORDER BY count(*) DESC LIMIT 2	siop_glustffonau
SELECT padiau_clust FROM clustffon GROUP BY padiau_clust ORDER BY count(*) DESC LIMIT 2	siop_glustffonau
SELECT model ,  dosbarth ,  gwneuthuriad FROM clustffon ORDER BY pris LIMIT 1	siop_glustffonau
SELECT model ,  dosbarth ,  gwneuthuriad FROM clustffon ORDER BY pris LIMIT 1	siop_glustffonau
SELECT gwneuthuriad ,  avg(pris) FROM clustffon GROUP BY gwneuthuriad	siop_glustffonau
SELECT gwneuthuriad ,  avg(pris) FROM clustffon GROUP BY gwneuthuriad	siop_glustffonau
SELECT dosbarth FROM clustffon WHERE padiau_clust  =  'Powlenni' INTERSECT SELECT dosbarth FROM clustffon WHERE padiau_clust  =  'Padiau Cysur'	siop_glustffonau
SELECT dosbarth FROM clustffon WHERE padiau_clust  =  'Powlenni' INTERSECT SELECT dosbarth FROM clustffon WHERE padiau_clust  =  'Padiau Cysur'	siop_glustffonau
SELECT padiau_clust FROM clustffon EXCEPT SELECT padiau_clust FROM clustffon WHERE gwneuthuriad  =  'Plastig'	siop_glustffonau
SELECT padiau_clust FROM clustffon EXCEPT SELECT padiau_clust FROM clustffon WHERE gwneuthuriad  =  'Plastig'	siop_glustffonau
SELECT model FROM clustffon WHERE pris  <  (SELECT avg(pris) FROM clustffon)	siop_glustffonau
SELECT model FROM clustffon WHERE pris  <  (SELECT avg(pris) FROM clustffon)	siop_glustffonau
SELECT enw FROM siop ORDER BY dyddiad_agor	siop_glustffonau
SELECT enw FROM siop ORDER BY dyddiad_agor	siop_glustffonau
SELECT enw ,  parcio FROM siop WHERE cymdogaeth  =  'Tarzana'	siop_glustffonau
SELECT enw ,  parcio FROM siop WHERE cymdogaeth  =  'Tarzana'	siop_glustffonau
SELECT count(DISTINCT cymdogaeth) FROM siop	siop_glustffonau
SELECT count(DISTINCT cymdogaeth) FROM siop	siop_glustffonau
SELECT count(*) ,  cymdogaeth FROM siop GROUP BY cymdogaeth	siop_glustffonau
SELECT count(*) ,  cymdogaeth FROM siop GROUP BY cymdogaeth	siop_glustffonau
SELECT t1.enw ,  sum(t2.nifer) FROM siop AS t1 JOIN stoc AS t2 ON t1.id_siop  =  t2.id_siop GROUP BY t2.id_siop ORDER BY sum(t2.nifer) DESC LIMIT 1	siop_glustffonau
SELECT t1.enw ,  sum(t2.nifer) FROM siop AS t1 JOIN stoc AS t2 ON t1.id_siop  =  t2.id_siop GROUP BY t2.id_siop ORDER BY sum(t2.nifer) DESC LIMIT 1	siop_glustffonau
SELECT enw FROM siop WHERE id_siop NOT IN (SELECT id_siop FROM stoc)	siop_glustffonau
SELECT enw FROM siop WHERE id_siop NOT IN (SELECT id_siop FROM stoc)	siop_glustffonau
SELECT model FROM clustffon WHERE id_clustffon NOT IN (SELECT id_clustffon FROM stoc)	siop_glustffonau
SELECT model FROM clustffon WHERE id_clustffon NOT IN (SELECT id_clustffon FROM stoc)	siop_glustffonau
SELECT t1.model FROM clustffon AS t1 JOIN stoc AS t2 ON t1.id_clustffon  =  t2.id_clustffon GROUP BY t1.model ORDER BY sum(t2.nifer) DESC LIMIT 1	siop_glustffonau
SELECT t1.model FROM clustffon AS t1 JOIN stoc AS t2 ON t1.id_clustffon  =  t2.id_clustffon GROUP BY t1.model ORDER BY sum(t2.nifer) DESC LIMIT 1	siop_glustffonau
SELECT sum(t2.nifer) FROM siop AS t1 JOIN stoc AS t2 ON t1.id_siop  =  t2.id_siop WHERE t1.enw  =  'Woodman'	siop_glustffonau
SELECT sum(t2.nifer) FROM siop AS t1 JOIN stoc AS t2 ON t1.id_siop  =  t2.id_siop WHERE t1.enw  =  'Woodman'	siop_glustffonau
SELECT cymdogaeth FROM siop EXCEPT SELECT t1.cymdogaeth FROM siop AS t1 JOIN stoc AS t2 ON t1.id_siop  =  t2.id_siop	siop_glustffonau
SELECT cymdogaeth FROM siop EXCEPT SELECT t1.cymdogaeth FROM siop AS t1 JOIN stoc AS t2 ON t1.id_siop  =  t2.id_siop	siop_glustffonau
SELECT count(*) FROM cynhadledd	cynhadledd
SELECT count(*) FROM cynhadledd	cynhadledd
SELECT DISTINCT enw_cynhadledd FROM cynhadledd	cynhadledd
SELECT DISTINCT enw_cynhadledd FROM cynhadledd	cynhadledd
SELECT enw_cynhadledd ,  blwyddyn ,  lleoliad FROM cynhadledd	cynhadledd
SELECT enw_cynhadledd ,  blwyddyn ,  lleoliad FROM cynhadledd	cynhadledd
SELECT enw_cynhadledd ,  count(*) FROM cynhadledd GROUP BY enw_cynhadledd	cynhadledd
SELECT enw_cynhadledd ,  count(*) FROM cynhadledd GROUP BY enw_cynhadledd	cynhadledd
SELECT blwyddyn ,  count(*) FROM cynhadledd GROUP BY blwyddyn	cynhadledd
SELECT blwyddyn ,  count(*) FROM cynhadledd GROUP BY blwyddyn	cynhadledd
SELECT blwyddyn FROM cynhadledd GROUP BY blwyddyn ORDER BY count(*) LIMIT 1	cynhadledd
SELECT blwyddyn FROM cynhadledd GROUP BY blwyddyn ORDER BY count(*) LIMIT 1	cynhadledd
SELECT lleoliad FROM cynhadledd GROUP BY lleoliad HAVING count(*)  >=  2	cynhadledd
SELECT lleoliad FROM cynhadledd GROUP BY lleoliad HAVING count(*)  >=  2	cynhadledd
SELECT enw_sefydliad ,  lleoliad ,  sefydlwyd FROM sefydliad	cynhadledd
SELECT enw_sefydliad ,  lleoliad ,  sefydlwyd FROM sefydliad	cynhadledd
SELECT count(*) FROM sefydliad WHERE sefydlwyd BETWEEN 1850 AND 1900	cynhadledd
SELECT count(*) FROM sefydliad WHERE sefydlwyd BETWEEN 1850 AND 1900	cynhadledd
SELECT enw_sefydliad ,  lleoliad FROM sefydliad ORDER BY sefydlwyd DESC LIMIT 1	cynhadledd
SELECT enw_sefydliad ,  lleoliad FROM sefydliad ORDER BY sefydlwyd DESC LIMIT 1	cynhadledd
SELECT T1.enw_sefydliad ,  count(*) FROM sefydliad AS T1 JOIN staff AS T2 ON T1.id_sefydliad  =  T2.id_sefydliad WHERE T1.sefydlwyd  >  1800 GROUP BY T2.id_sefydliad	cynhadledd
select t1.enw_sefydliad ,  count(*) from sefydliad as t1 join staff as t2 on t1.id_sefydliad  =  t2.id_sefydliad where t1.sefydlwyd  >  1800 group by t2.id_sefydliad	cynhadledd
SELECT enw_sefydliad FROM sefydliad WHERE id_sefydliad NOT IN (SELECT id_sefydliad FROM staff)	cynhadledd
SELECT enw_sefydliad FROM sefydliad WHERE id_sefydliad NOT IN (SELECT id_sefydliad FROM staff)	cynhadledd
SELECT enw FROM staff WHERE oedran  >  (SELECT avg(oedran) FROM staff)	cynhadledd
SELECT enw FROM staff WHERE oedran  >  (SELECT avg(oedran) FROM staff)	cynhadledd
SELECT max(oedran) ,  min(oedran) FROM staff	cynhadledd
SELECT max(oedran) ,  min(oedran) FROM staff	cynhadledd
SELECT T1.enw_cynhadledd FROM cynhadledd AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd = T2.id_cynhadledd JOIN staff AS T3 ON T2.id_staff  =  T3.id_staff WHERE T3.cenedligrwydd  =  "Canada"	cynhadledd
SELECT T1.enw_cynhadledd FROM cynhadledd AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd = T2.id_cynhadledd JOIN staff AS T3 ON T2.id_staff  =  T3.id_staff WHERE T3.cenedligrwydd  =  "Canada"	cynhadledd
SELECT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff  =  T2.id_staff WHERE T2.rol  =  'Siaradwr' INTERSECT SELECT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff  =  T2.id_staff WHERE T2.rol  =  'Noddwr'	cynhadledd
SELECT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff  =  T2.id_staff WHERE T2.rol  =  'Siaradwr' INTERSECT SELECT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_staff  =  T2.id_staff WHERE T2.rol  =  'Noddwr'	cynhadledd
SELECT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 JOIN cynhadledd AS T3 ON T1.id_staff  =  T2.id_staff AND T2.id_cynhadledd  =  T3.id_cynhadledd WHERE T3.enw_cynhadledd  =  'ACL' INTERSECT SELECT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 JOIN cynhadledd AS T3 ON T1.id_staff  =  T2.id_staff AND T2.id_cynhadledd  =  T3.id_cynhadledd WHERE T3.enw_cynhadledd  =  'Naccl'	cynhadledd
SELECT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 JOIN cynhadledd AS T3 ON T1.id_staff  =  T2.id_staff AND T2.id_cynhadledd  =  T3.id_cynhadledd WHERE T3.enw_cynhadledd  =  'ACL' INTERSECT SELECT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 JOIN cynhadledd AS T3 ON T1.id_staff  =  T2.id_staff AND T2.id_cynhadledd  =  T3.id_cynhadledd WHERE T3.enw_cynhadledd  =  'Naccl'	cynhadledd
SELECT DISTINCT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 JOIN cynhadledd AS T3 ON T1.id_staff  =  T2.id_staff AND T2.id_cynhadledd  =  T3.id_cynhadledd WHERE T3.blwyddyn  =  2003 OR T3.blwyddyn  =  2004	cynhadledd
SELECT DISTINCT T1.enw FROM staff AS T1 JOIN cyfranogiad_cynhadledd AS T2 JOIN cynhadledd AS T3 ON T1.id_staff  =  T2.id_staff AND T2.id_cynhadledd  =  T3.id_cynhadledd WHERE T3.blwyddyn  =  2003 OR T3.blwyddyn  =  2004	cynhadledd
SELECT T1.enw_cynhadledd ,  T1.blwyddyn ,  count(*) FROM cynhadledd AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd  =  T2.id_cynhadledd GROUP BY T2.id_cynhadledd	cynhadledd
SELECT T1.enw_cynhadledd ,  T1.blwyddyn ,  count(*) FROM cynhadledd AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd  =  T2.id_cynhadledd GROUP BY T2.id_cynhadledd	cynhadledd
SELECT T1.enw_cynhadledd FROM cynhadledd AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd  =  T2.id_cynhadledd GROUP BY T2.id_cynhadledd ORDER BY count(*) DESC LIMIT 2	cynhadledd
SELECT T1.enw_cynhadledd FROM cynhadledd AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd  =  T2.id_cynhadledd GROUP BY T2.id_cynhadledd ORDER BY count(*) DESC LIMIT 2	cynhadledd
SELECT enw ,  cenedligrwydd FROM staff WHERE id_staff NOT IN (SELECT T2.id_staff FROM cynhadledd AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd  =  T2.id_cynhadledd WHERE T1.enw_cynhadledd  =  "ACL")	cynhadledd
SELECT enw ,  cenedligrwydd FROM staff WHERE id_staff NOT IN (SELECT T2.id_staff FROM cynhadledd AS T1 JOIN cyfranogiad_cynhadledd AS T2 ON T1.id_cynhadledd  =  T2.id_cynhadledd WHERE T1.enw_cynhadledd  =  "ACL")	cynhadledd
SELECT T1.enw_sefydliad ,  T1.lleoliad FROM sefydliad AS T1 JOIN staff AS T2 ON T1.id_sefydliad  =  T2.id_sefydliad WHERE T2.id_staff NOT IN (SELECT T4.id_staff FROM cynhadledd AS T3 JOIN cyfranogiad_cynhadledd AS T4 ON T3.id_cynhadledd  =  T4.id_cynhadledd WHERE T3.blwyddyn  =  2004)	cynhadledd
SELECT T1.enw_sefydliad ,  T1.lleoliad FROM sefydliad AS T1 JOIN staff AS T2 ON T1.id_sefydliad  =  T2.id_sefydliad WHERE T2.id_staff NOT IN (SELECT T4.id_staff FROM cynhadledd AS T3 JOIN cyfranogiad_cynhadledd AS T4 ON T3.id_cynhadledd  =  T4.id_cynhadledd WHERE T3.blwyddyn  =  2004)	cynhadledd
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC LIMIT 1	peilot_1
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC LIMIT 1	peilot_1
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran  <  (SELECT avg(oedran) FROM sgiliau_peilot) ORDER BY oedran	peilot_1
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran  <  (SELECT avg(oedran) FROM sgiliau_peilot) ORDER BY oedran	peilot_1
SELECT * FROM sgiliau_peilot WHERE oedran  <  30	peilot_1
select * from sgiliau_peilot where oedran  <  30	peilot_1
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran  <  35 AND enw_awyren  =  'Piper Cub'	peilot_1
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran  <  35 AND enw_awyren  =  'Piper Cub'	peilot_1
SELECT lleoliad FROM awyrendy WHERE enw_awyren  =  'F-14 Fighter'	peilot_1
SELECT lleoliad FROM awyrendy WHERE enw_awyren  =  'F-14 Fighter'	peilot_1
SELECT count(DISTINCT lleoliad) FROM awyrendy	peilot_1
SELECT count(DISTINCT lleoliad) FROM awyrendy	peilot_1
SELECT enw_awyren FROM sgiliau_peilot WHERE enw_peilot  =  'Jones'  AND oedran  =  32	peilot_1
SELECT enw_awyren FROM sgiliau_peilot WHERE enw_peilot  =  'Jones'  AND oedran  =  32	peilot_1
SELECT count(*) FROM sgiliau_peilot WHERE oedran  >  40	peilot_1
SELECT count(*) FROM sgiliau_peilot WHERE oedran  >  40	peilot_1
SELECT count(*) FROM sgiliau_peilot WHERE oedran  <  35 AND enw_awyren  =  'B-52 Bomber'	peilot_1
SELECT count(*) FROM sgiliau_peilot WHERE oedran  <  35 AND enw_awyren  =  'B-52 Bomber'	peilot_1
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren  =  'Piper Cub' ORDER BY oedran LIMIT 1	peilot_1
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren  =  'Piper Cub' ORDER BY oedran LIMIT 1	peilot_1
SELECT enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren ORDER BY count(*) DESC LIMIT 1	peilot_1
SELECT enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren ORDER BY count(*) DESC LIMIT 1	peilot_1
SELECT enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren ORDER BY count(*) LIMIT 1	peilot_1
SELECT enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren ORDER BY count(*) LIMIT 1	peilot_1
SELECT 	count(DISTINCT T1.enw_peilot) FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren  =  T2.enw_awyren WHERE T2.lleoliad  =  'Chicago'	peilot_1
SELECT 	count(DISTINCT T1.enw_peilot) FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren  =  T2.enw_awyren WHERE T2.lleoliad  =  'Chicago'	peilot_1
SELECT enw_awyren FROM sgiliau_peilot WHERE enw_peilot  =  'Smith' AND oedran  =  41	peilot_1
SELECT enw_awyren FROM sgiliau_peilot WHERE enw_peilot  =  'Smith' AND oedran  =  41	peilot_1
SELECT count(DISTINCT enw_awyren) FROM sgiliau_peilot	peilot_1
SELECT count(DISTINCT enw_awyren) FROM sgiliau_peilot	peilot_1
SELECT count(enw_awyren) FROM sgiliau_peilot WHERE enw_peilot  =  'Smith'	peilot_1
SELECT count(enw_awyren) FROM sgiliau_peilot WHERE enw_peilot  =  'Smith'	peilot_1
SELECT count(enw_awyren) FROM sgiliau_peilot WHERE oedran  >  40	peilot_1
SELECT count(enw_awyren) FROM sgiliau_peilot WHERE oedran  >  40	peilot_1
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran BETWEEN 30 AND 40 ORDER BY oedran	peilot_1
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran BETWEEN 30 AND 40 ORDER BY oedran	peilot_1
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC	peilot_1
SELECT enw_peilot FROM sgiliau_peilot ORDER BY oedran DESC	peilot_1
SELECT lleoliad FROM awyrendy ORDER BY enw_awyren	peilot_1
SELECT lleoliad FROM awyrendy ORDER BY enw_awyren	peilot_1
SELECT DISTINCT enw_awyren FROM sgiliau_peilot ORDER BY enw_awyren	peilot_1
SELECT DISTINCT enw_awyren FROM sgiliau_peilot ORDER BY enw_awyren	peilot_1
SELECT count(enw_peilot) FROM sgiliau_peilot ORDER BY oedran  >  40 OR oedran  <  30	peilot_1
SELECT count(enw_peilot) FROM sgiliau_peilot ORDER BY oedran  >  40 OR oedran  <  30	peilot_1
SELECT enw_peilot ,  oedran FROM sgiliau_peilot WHERE enw_awyren  =  'Piper Cub' AND oedran  >  35 UNION SELECT enw_peilot ,  oedran FROM sgiliau_peilot WHERE enw_awyren  =  'F-14 Fighter' AND oedran  <  30	peilot_1
SELECT enw_peilot ,  oedran FROM sgiliau_peilot WHERE enw_awyren  =  'Piper Cub' AND oedran  >  35 UNION SELECT enw_peilot ,  oedran FROM sgiliau_peilot WHERE enw_awyren  =  'F-14 Fighter' AND oedran  <  30	peilot_1
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren  =  'Piper Cub' EXCEPT SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren  =  'B-52 Bomber'	peilot_1
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren  =  'Piper Cub' EXCEPT SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren  =  'B-52 Bomber'	peilot_1
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren  =  'Piper Cub' INTERSECT SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren  =  'B-52 Bomber'	peilot_1
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren  =  'Piper Cub' INTERSECT SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren  =  'B-52 Bomber'	peilot_1
SELECT avg(oedran) ,  min(oedran) FROM sgiliau_peilot	peilot_1
SELECT avg(oedran) ,  min(oedran) FROM sgiliau_peilot	peilot_1
SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren  =  T2.enw_awyren WHERE T2.lleoliad  =  "Austin" INTERSECT SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren  =  T2.enw_awyren WHERE T2.lleoliad  =  "Boston"	peilot_1
SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren  =  T2.enw_awyren WHERE T2.lleoliad  =  "Austin" INTERSECT SELECT T1.enw_peilot FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren  =  T2.enw_awyren WHERE T2.lleoliad  =  "Boston"	peilot_1
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren  =  'Piper Cub' OR enw_awyren  =  'F-14 Fighter'	peilot_1
SELECT enw_peilot FROM sgiliau_peilot WHERE enw_awyren  =  'Piper Cub' OR enw_awyren  =  'F-14 Fighter'	peilot_1
SELECT avg(oedran) ,  enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren	peilot_1
SELECT avg(oedran) ,  enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren	peilot_1
SELECT count(*) ,  enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren	peilot_1
SELECT count(*) ,  enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren	peilot_1
SELECT enw_peilot ,  enw_awyren ,  max(oedran) FROM sgiliau_peilot GROUP BY enw_awyren ORDER BY enw_awyren	peilot_1
SELECT enw_peilot ,  enw_awyren ,  max(oedran) FROM sgiliau_peilot GROUP BY enw_awyren ORDER BY enw_awyren	peilot_1
SELECT enw_peilot ,  enw_awyren ,  max(oedran) FROM sgiliau_peilot GROUP BY enw_awyren	peilot_1
SELECT enw_peilot ,  enw_awyren ,  max(oedran) FROM sgiliau_peilot GROUP BY enw_awyren	peilot_1
SELECT max(oedran) ,  enw_peilot FROM sgiliau_peilot GROUP BY enw_peilot	peilot_1
SELECT max(oedran) ,  enw_peilot FROM sgiliau_peilot GROUP BY enw_peilot	peilot_1
SELECT count(T1.enw_peilot) ,  avg(T1.oedran) ,  T2.lleoliad FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren  =  T2.enw_awyren GROUP BY T2.lleoliad	peilot_1
SELECT count(T1.enw_peilot) ,  avg(T1.oedran) ,  T2.lleoliad FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren  =  T2.enw_awyren GROUP BY T2.lleoliad	peilot_1
SELECT count(*) ,  enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren HAVING avg(oedran)  <  35	peilot_1
SELECT count(*) ,  enw_awyren FROM sgiliau_peilot GROUP BY enw_awyren HAVING avg(oedran)  <  35	peilot_1
SELECT T2.lleoliad FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren  =  T2.enw_awyren WHERE T1.oedran  =  (SELECT min(oedran) FROM sgiliau_peilot)	peilot_1
SELECT T2.lleoliad FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren  =  T2.enw_awyren WHERE T1.oedran  =  (SELECT min(oedran) FROM sgiliau_peilot)	peilot_1
SELECT T1.enw_peilot ,  T1.oedran FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren  =  T2.enw_awyren WHERE T2.lleoliad  =  "Austin"	peilot_1
SELECT T1.enw_peilot ,  T1.oedran FROM sgiliau_peilot AS T1 JOIN awyrendy AS T2 ON T1.enw_awyren  =  T2.enw_awyren WHERE T2.lleoliad  =  "Austin"	peilot_1
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran  >  (SELECT min(oedran) FROM sgiliau_peilot WHERE enw_awyren  =  'Piper Cub') ORDER BY enw_peilot	peilot_1
SELECT enw_peilot FROM sgiliau_peilot WHERE oedran  >  (SELECT min(oedran) FROM sgiliau_peilot WHERE enw_awyren  =  'Piper Cub') ORDER BY enw_peilot	peilot_1
SELECT count(*) FROM sgiliau_peilot WHERE oedran  <  (SELECT min(oedran) FROM sgiliau_peilot WHERE enw_awyren  =  'F-14 Fighter')	peilot_1
SELECT count(*) FROM sgiliau_peilot WHERE oedran  <  (SELECT min(oedran) FROM sgiliau_peilot WHERE enw_awyren  =  'F-14 Fighter')	peilot_1
SELECT DISTINCT enw_awyren FROM sgiliau_peilot WHERE enw_awyren LIKE '%Bomber%'	peilot_1
SELECT DISTINCT enw_awyren FROM sgiliau_peilot WHERE enw_awyren LIKE '%Bomber%'	peilot_1
SELECT count(enw_peilot) FROM sgiliau_peilot WHERE oedran  >  (SELECT min(oedran) FROM sgiliau_peilot WHERE enw_awyren  =  'Piper Cub')	peilot_1
SELECT count(enw_peilot) FROM sgiliau_peilot WHERE oedran  >  (SELECT min(oedran) FROM sgiliau_peilot WHERE enw_awyren  =  'Piper Cub')	peilot_1
SELECT enw FROM dosbarth ORDER BY arwynebedd_km DESC LIMIT 1	llefarydd_dosbarth
SELECT arwynebedd_km ,  gwefan_llywodraeth FROM dosbarth ORDER BY poblogaeth LIMIT 1	llefarydd_dosbarth
SELECT enw ,  poblogaeth FROM dosbarth WHERE arwynebedd_km  >  (SELECT avg(arwynebedd_km) FROM dosbarth)	llefarydd_dosbarth
SELECT max(arwynebedd_km) ,  avg(arwynebedd_km) FROM dosbarth	llefarydd_dosbarth
SELECT sum(poblogaeth) FROM dosbarth ORDER BY arwynebedd_km DESC LIMIT 3	llefarydd_dosbarth
SELECT enw ,  gwefan_llywodraeth ,  id_dosbarth FROM dosbarth ORDER BY poblogaeth	llefarydd_dosbarth
SELECT enw FROM dosbarth WHERE gwefan_llywodraeth LIKE "%gov%"	llefarydd_dosbarth
SELECT id_dosbarth ,  enw FROM dosbarth WHERE arwynebedd_km  >  3000 OR poblogaeth  >  4000	llefarydd_dosbarth
SELECT enw ,  teitl_araith FROM llefarydd	llefarydd_dosbarth
SELECT avg(pwyntiau) ,  avg(oedran) FROM llefarydd WHERE safle  =  1	llefarydd_dosbarth
SELECT enw ,  pwyntiau FROM llefarydd WHERE oedran  <  40	llefarydd_dosbarth
SELECT enw FROM llefarydd ORDER BY oedran DESC LIMIT 1	llefarydd_dosbarth
SELECT enw FROM llefarydd WHERE pwyntiau  <  (SELECT avg(pwyntiau) FROM llefarydd)	llefarydd_dosbarth
SELECT t1.enw FROM dosbarth AS t1 JOIN dosbarth_llefarydd AS t2 ON t1.id_dosbarth  =  t2.id_dosbarth GROUP BY t2.id_dosbarth ORDER BY count(*) DESC LIMIT 1	llefarydd_dosbarth
SELECT t1.enw FROM llefarydd AS t1 JOIN dosbarth_llefarydd AS t2 ON t1.id_llefarydd  =  t2.id_llefarydd WHERE t2.blwyddyn_dechrau  <  2004	llefarydd_dosbarth
SELECT t1.enw ,  count(*) FROM dosbarth AS t1 JOIN dosbarth_llefarydd AS t2 ON t1.id_dosbarth  =  t2.id_dosbarth GROUP BY t2.id_dosbarth	llefarydd_dosbarth
SELECT t3.enw FROM llefarydd AS t1 JOIN dosbarth_llefarydd AS t2 ON t1.id_llefarydd  =  t2.id_llefarydd JOIN dosbarth AS t3 ON t3.id_dosbarth  =  t2.id_dosbarth WHERE t1.safle  =  1 INTERSECT SELECT t3.enw FROM llefarydd AS t1 JOIN dosbarth_llefarydd AS t2 ON t1.id_llefarydd  =  t2.id_llefarydd JOIN dosbarth AS t3 ON t3.id_dosbarth  =  t2.id_dosbarth WHERE t1.safle  =  2	llefarydd_dosbarth
SELECT t1.enw FROM dosbarth AS t1 JOIN dosbarth_llefarydd AS t2 ON t1.id_dosbarth  =  t2.id_dosbarth GROUP BY t2.id_dosbarth HAVING count(*)  >  1	llefarydd_dosbarth
SELECT count(*) FROM dosbarth WHERE id_dosbarth NOT IN (SELECT id_dosbarth FROM dosbarth_llefarydd)	llefarydd_dosbarth
SELECT enw FROM llefarydd WHERE id_llefarydd NOT IN (SELECT id_llefarydd FROM dosbarth_llefarydd)	llefarydd_dosbarth
SELECT sum(poblogaeth) ,  avg(poblogaeth) FROM dosbarth WHERE id_dosbarth IN (SELECT id_dosbarth FROM dosbarth_llefarydd)	llefarydd_dosbarth
select teitl from cerfluniau order by blwyddyn desc limit 1	celf_1
select teitl from cerfluniau order by blwyddyn desc limit 1	celf_1
select teitl ,  lleoliad from paentiadau order by blwyddyn limit 1	celf_1
SELECT teitl ,  lleoliad ,  blwyddyn FROM paentiadau ORDER BY blwyddyn LIMIT 1	celf_1
SELECT teitl FROM cerfluniau WHERE lleoliad  =  "Oriel 226"	celf_1
SELECT teitl FROM cerfluniau WHERE lleoliad  =  "Oriel 226"	celf_1
SELECT teitl ,  lleoliad FROM paentiadau	celf_1
SELECT teitl ,  lleoliad FROM paentiadau	celf_1
SELECT teitl ,  lleoliad FROM cerfluniau	celf_1
SELECT teitl ,  lleoliad FROM cerfluniau	celf_1
SELECT cyfrwng FROM paentiadau WHERE id_paentiad  =  80	celf_1
select cyfrwng from paentiadau where id_paentiad  =  80	celf_1
SELECT cyfenw ,  enw_cyntaf FROM artistiaid WHERE blwyddyn_geni  >  1850	celf_1
SELECT cyfenw ,  enw_cyntaf FROM artistiaid WHERE blwyddyn_geni  >  1850	celf_1
SELECT teitl ,  blwyddyn FROM cerfluniau WHERE lleoliad != "Oriel 226"	celf_1
SELECT teitl ,  blwyddyn FROM cerfluniau WHERE lleoliad != "Oriel 226"	celf_1
SELECT DISTINCT T1.cyfenw ,  T1.enw_cyntaf FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist  =  T2.id_cerflunydd WHERE T2.blwyddyn  <  1900	celf_1
SELECT DISTINCT T1.cyfenw ,  T1.enw_cyntaf FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist  =  T2.id_cerflunydd WHERE T2.blwyddyn  <  1900	celf_1
SELECT DISTINCT T1.blwyddyn_geni FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist  =  T2.id_cerflunydd WHERE T2.blwyddyn  >  1920	celf_1
SELECT DISTINCT T1.blwyddyn_geni FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist  =  T2.id_cerflunydd WHERE T2.blwyddyn  >  1920	celf_1
SELECT cyfenw ,  enw_cyntaf FROM artistiaid ORDER BY blwyddyn_marwolaeth - blwyddyn_geni DESC LIMIT 1	celf_1
SELECT cyfenw ,  enw_cyntaf FROM artistiaid ORDER BY blwyddyn_marwolaeth - blwyddyn_geni DESC LIMIT 1	celf_1
SELECT blwyddyn_marwolaeth - blwyddyn_geni FROM artistiaid ORDER BY blwyddyn_marwolaeth - blwyddyn_geni LIMIT 1	celf_1
SELECT blwyddyn_marwolaeth - blwyddyn_geni FROM artistiaid ORDER BY blwyddyn_marwolaeth - blwyddyn_geni LIMIT 1	celf_1
SELECT enw_cyntaf  ,  blwyddyn_marwolaeth - blwyddyn_geni FROM artistiaid ORDER BY blwyddyn_marwolaeth - blwyddyn_geni DESC LIMIT 1	celf_1
SELECT enw_cyntaf  ,  blwyddyn_marwolaeth - blwyddyn_geni FROM artistiaid ORDER BY blwyddyn_marwolaeth - blwyddyn_geni DESC LIMIT 1	celf_1
SELECT count(*) FROM paentiadau WHERE lleoliad  =  "Oriel 240"	celf_1
SELECT count(*) FROM paentiadau WHERE lleoliad  =  "Oriel 240"	celf_1
select count(*) from artistiaid as t1 join paentiadau as t2 on t1.id_artist  =  t2.id_peintiwr group by t2.id_peintiwr order by t1.blwyddyn_marwolaeth - t1.blwyddyn_geni desc limit 1	celf_1
select count(*) from artistiaid as t1 join paentiadau as t2 on t1.id_artist  =  t2.id_peintiwr group by t2.id_peintiwr order by t1.blwyddyn_marwolaeth - t1.blwyddyn_geni desc limit 1	celf_1
SELECT T2.teitl ,   T2.blwyddyn FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr WHERE T1.enw_cyntaf  =  "Mary"	celf_1
SELECT T2.teitl ,   T2.blwyddyn FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr WHERE T1.enw_cyntaf  =  "Mary"	celf_1
SELECT T2.lled_mm FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr WHERE T1.blwyddyn_geni  <  1850	celf_1
SELECT T2.lled_mm FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr WHERE T1.blwyddyn_geni  <  1850	celf_1
SELECT T2.lleoliad ,   T2.cyfrwng FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr WHERE T1.enw_cyntaf  =  "Pablo"	celf_1
SELECT T2.lleoliad ,   T2.cyfrwng FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr WHERE T1.enw_cyntaf  =  "Pablo"	celf_1
SELECT T1.cyfenw ,  T1.enw_cyntaf FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist  =  T2.id_cerflunydd INTERSECT SELECT T3.cyfenw ,  T3.enw_cyntaf FROM artistiaid AS T3 JOIN paentiadau AS T4 ON T3.id_artist  =  T4.id_peintiwr	celf_1
SELECT T1.cyfenw ,  T1.enw_cyntaf FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist  =  T2.id_cerflunydd INTERSECT SELECT T3.cyfenw ,  T3.enw_cyntaf FROM artistiaid AS T3 JOIN paentiadau AS T4 ON T3.id_artist  =  T4.id_peintiwr	celf_1
SELECT T1.cyfenw ,  T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr WHERE T2.cyfrwng  =  "olew" INTERSECT SELECT T3.cyfenw ,  T3.enw_cyntaf FROM artistiaid AS T3 JOIN paentiadau AS T4 ON T3.id_artist  =  T4.id_peintiwr WHERE T4.cyfrwng  =  "lithograff"	celf_1
SELECT T1.cyfenw ,  T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr WHERE T2.cyfrwng  =  "olew" INTERSECT SELECT T3.cyfenw ,  T3.enw_cyntaf FROM artistiaid AS T3 JOIN paentiadau AS T4 ON T3.id_artist  =  T4.id_peintiwr WHERE T4.cyfrwng  =  "lithograff"	celf_1
SELECT T1.blwyddyn_geni FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr WHERE T2.blwyddyn  =  1884 AND cyfrwng_ar  =  "cynfas"	celf_1
SELECT T1.blwyddyn_geni FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr WHERE T2.blwyddyn  =  1884 AND cyfrwng_ar  =  "cynfas"	celf_1
SELECT DISTINCT T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr WHERE T2.cyfrwng  =  "olew" AND lleoliad  =  "Oriel 241"	celf_1
SELECT DISTINCT T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr WHERE T2.cyfrwng  =  "olew" AND lleoliad  =  "Oriel 241"	celf_1
SELECT count(*) ,  cyfrwng FROM paentiadau GROUP BY cyfrwng	celf_1
SELECT count(*) ,  cyfrwng FROM paentiadau GROUP BY cyfrwng	celf_1
SELECT avg(uchder_mm) ,  cyfrwng FROM paentiadau GROUP BY cyfrwng	celf_1
SELECT avg(uchder_mm) ,  cyfrwng FROM paentiadau GROUP BY cyfrwng	celf_1
SELECT count(*) ,  lleoliad FROM paentiadau WHERE blwyddyn  <  1900 GROUP BY lleoliad	celf_1
SELECT count(*) ,  lleoliad FROM paentiadau WHERE blwyddyn  <  1900 GROUP BY lleoliad	celf_1
SELECT teitl FROM paentiadau WHERE blwyddyn  >  1910 AND cyfrwng  =  "olew"	celf_1
SELECT teitl FROM paentiadau WHERE blwyddyn  >  1910 AND cyfrwng  =  "olew"	celf_1
SELECT DISTINCT id_peintiwr FROM paentiadau WHERE cyfrwng  =  "olew" AND lleoliad  =  "Oriel 240"	celf_1
SELECT DISTINCT id_peintiwr FROM paentiadau WHERE cyfrwng  =  "olew" AND lleoliad  =  "Oriel 240"	celf_1
SELECT DISTINCT teitl FROM paentiadau WHERE uchder_mm  >  (SELECT min(uchder_mm) FROM paentiadau WHERE cyfrwng_ar  =  "cynfas")	celf_1
SELECT DISTINCT teitl FROM paentiadau WHERE uchder_mm  >  (SELECT min(uchder_mm) FROM paentiadau WHERE cyfrwng_ar  =  "cynfas")	celf_1
SELECT id_paentiad FROM paentiadau WHERE blwyddyn  <  (SELECT max(blwyddyn) FROM paentiadau WHERE lleoliad  =  "Oriel 240")	celf_1
SELECT id_paentiad FROM paentiadau WHERE blwyddyn  <  (SELECT max(blwyddyn) FROM paentiadau WHERE lleoliad  =  "Oriel 240")	celf_1
SELECT id_paentiad FROM paentiadau ORDER BY blwyddyn LIMIT 1	celf_1
SELECT id_paentiad FROM paentiadau ORDER BY blwyddyn LIMIT 1	celf_1
SELECT T1.cyfenw ,  T1.enw_cyntaf FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist  =  T2.id_cerflunydd WHERE T2.teitl LIKE "%benyw%"	celf_1
SELECT T1.cyfenw ,  T1.enw_cyntaf FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist  =  T2.id_cerflunydd WHERE T2.teitl LIKE "%benyw%"	celf_1
SELECT DISTINCT teitl FROM paentiadau ORDER BY teitl	celf_1
SELECT DISTINCT teitl FROM paentiadau ORDER BY teitl	celf_1
SELECT DISTINCT teitl FROM paentiadau ORDER BY uchder_mm	celf_1
SELECT DISTINCT teitl FROM paentiadau ORDER BY uchder_mm	celf_1
SELECT teitl FROM paentiadau WHERE blwyddyn BETWEEN 1900 AND 1950 UNION SELECT teitl FROM cerfluniau WHERE blwyddyn BETWEEN 1900 AND 1950	celf_1
SELECT teitl FROM paentiadau WHERE blwyddyn BETWEEN 1900 AND 1950 UNION SELECT teitl FROM cerfluniau WHERE blwyddyn BETWEEN 1900 AND 1950	celf_1
SELECT T2.teitl FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr WHERE T1.id_artist  =  222 UNION SELECT T4.teitl FROM artistiaid AS T3 JOIN cerfluniau AS T4 ON T3.id_artist  =  T4.id_cerflunydd WHERE T3.id_artist  =  222	celf_1
SELECT T2.teitl FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr WHERE T1.id_artist  =  222 UNION SELECT T4.teitl FROM artistiaid AS T3 JOIN cerfluniau AS T4 ON T3.id_artist  =  T4.id_cerflunydd WHERE T3.id_artist  =  222	celf_1
SELECT T1.id_artist FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr WHERE T2.blwyddyn  <  1900 GROUP BY T1.id_artist ORDER BY count(*) DESC LIMIT 1	celf_1
SELECT T1.id_artist FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr WHERE T2.blwyddyn  <  1900 GROUP BY T1.id_artist ORDER BY count(*) DESC LIMIT 1	celf_1
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist  =  T2.id_cerflunydd GROUP BY T2.id_cerflunydd ORDER BY count(*) DESC LIMIT 1	celf_1
SELECT T1.enw_cyntaf FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist  =  T2.id_cerflunydd GROUP BY T2.id_cerflunydd ORDER BY count(*) DESC LIMIT 1	celf_1
SELECT teitl FROM paentiadau WHERE lled_mm  <  600 OR uchder_mm  >  800	celf_1
SELECT teitl FROM paentiadau WHERE lled_mm  <  600 OR uchder_mm  >  800	celf_1
SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn  < 1885 OR blwyddyn  >  1930	celf_1
SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn  < 1885 OR blwyddyn  >  1930	celf_1
SELECT id_paentiad FROM paentiadau WHERE uchder_mm  >  500 AND uchder_mm  <  2000	celf_1
SELECT id_paentiad FROM paentiadau WHERE uchder_mm  >  500 AND uchder_mm  <  2000	celf_1
SELECT DISTINCT lleoliad FROM paentiadau WHERE cyfrwng_ar  =  "panel" INTERSECT SELECT DISTINCT lleoliad FROM paentiadau WHERE cyfrwng_ar  =  "cynfas"	celf_1
SELECT DISTINCT lleoliad FROM paentiadau WHERE cyfrwng_ar  =  "panel" INTERSECT SELECT DISTINCT lleoliad FROM paentiadau WHERE cyfrwng_ar  =  "cynfas"	celf_1
SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn  <  1885 INTERSECT SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn  >  1930	celf_1
SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn  <  1885 INTERSECT SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn  >  1930	celf_1
SELECT avg(uchder_mm) ,  avg(lled_mm) FROM paentiadau WHERE cyfrwng  =  "olew" AND lleoliad  =  "Oriel 241"	celf_1
SELECT avg(uchder_mm) ,  avg(lled_mm) FROM paentiadau WHERE cyfrwng  =  "olew" AND lleoliad  =  "Oriel 241"	celf_1
SELECT max(uchder_mm) ,  id_paentiad FROM paentiadau WHERE blwyddyn  <  1900	celf_1
SELECT max(uchder_mm) ,  id_paentiad FROM paentiadau WHERE blwyddyn  <  1900	celf_1
SELECT max(uchder_mm) ,  max(lled_mm) ,  blwyddyn FROM paentiadau GROUP BY blwyddyn ORDER BY blwyddyn	celf_1
SELECT max(uchder_mm) ,  max(lled_mm) ,  blwyddyn FROM paentiadau GROUP BY blwyddyn ORDER BY blwyddyn	celf_1
SELECT avg(uchder_mm) ,  avg(lled_mm) ,  id_peintiwr FROM paentiadau GROUP BY id_peintiwr ORDER BY teitl	celf_1
SELECT avg(uchder_mm) ,  avg(lled_mm) ,  id_peintiwr FROM paentiadau GROUP BY id_peintiwr ORDER BY teitl	celf_1
SELECT T1.enw_cyntaf ,  count(*) FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr GROUP BY T2.id_peintiwr HAVING count(*)  >=  2	celf_1
SELECT T1.enw_cyntaf ,  count(*) FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr GROUP BY T2.id_peintiwr HAVING count(*)  >=  2	celf_1
SELECT T1.blwyddyn_marwolaeth FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr GROUP BY T2.id_peintiwr HAVING count(*)  <=  3	celf_1
select t1.blwyddyn_marwolaeth from artistiaid as t1 join paentiadau as t2 on t1.id_artist  =  t2.id_peintiwr group by t2.id_peintiwr having count(*)  <  4	celf_1
SELECT T1.blwyddyn_marwolaeth FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist  =  T2.id_cerflunydd GROUP BY T2.id_cerflunydd ORDER BY count(*) LIMIT 1	celf_1
SELECT T1.blwyddyn_marwolaeth FROM artistiaid AS T1 JOIN cerfluniau AS T2 ON T1.id_artist  =  T2.id_cerflunydd GROUP BY T2.id_cerflunydd ORDER BY count(*) LIMIT 1	celf_1
SELECT id_paentiad ,  uchder_mm FROM paentiadau WHERE lleoliad  =  'Oriel 240' ORDER BY lled_mm DESC LIMIT 1	celf_1
SELECT id_paentiad ,  uchder_mm FROM paentiadau WHERE lleoliad  =  'Oriel 240' ORDER BY lled_mm DESC LIMIT 1	celf_1
SELECT id_paentiad FROM paentiadau WHERE blwyddyn  <   (SELECT min(blwyddyn) FROM paentiadau WHERE lleoliad  =  'Oriel 240')	celf_1
SELECT id_paentiad FROM paentiadau WHERE blwyddyn  <   (SELECT min(blwyddyn) FROM paentiadau WHERE lleoliad  =  'Oriel 240')	celf_1
SELECT id_paentiad FROM paentiadau WHERE uchder_mm  >   (SELECT max(uchder_mm) FROM paentiadau WHERE blwyddyn  >  1900)	celf_1
SELECT id_paentiad FROM paentiadau WHERE uchder_mm  >   (SELECT max(uchder_mm) FROM paentiadau WHERE blwyddyn  >  1900)	celf_1
SELECT T1.cyfenw ,  T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr WHERE T2.cyfrwng  =  "olew" GROUP BY T2.id_peintiwr ORDER BY count(*) DESC LIMIT 3	celf_1
SELECT T1.cyfenw ,  T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr WHERE T2.cyfrwng  =  "olew" GROUP BY T2.id_peintiwr ORDER BY count(*) DESC LIMIT 3	celf_1
SELECT id_paentiad ,  teitl ,  lleoliad FROM paentiadau WHERE cyfrwng  =  "olew" ORDER BY blwyddyn	celf_1
SELECT id_paentiad ,  teitl ,  lleoliad FROM paentiadau WHERE cyfrwng  =  "olew" ORDER BY blwyddyn	celf_1
SELECT teitl ,  lleoliad ,  blwyddyn FROM paentiadau WHERE uchder_mm  >  1000 ORDER BY teitl	celf_1
SELECT teitl ,  lleoliad ,  blwyddyn FROM paentiadau WHERE uchder_mm  >  1000 ORDER BY teitl	celf_1
SELECT T1.cyfenw ,  T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr EXCEPT SELECT T3.cyfenw ,  T3.enw_cyntaf FROM artistiaid AS T3 JOIN cerfluniau AS T4 ON T3.id_artist  =  T4.id_cerflunydd	celf_1
SELECT T1.cyfenw ,  T1.enw_cyntaf FROM artistiaid AS T1 JOIN paentiadau AS T2 ON T1.id_artist  =  T2.id_peintiwr EXCEPT SELECT T3.cyfenw ,  T3.enw_cyntaf FROM artistiaid AS T3 JOIN cerfluniau AS T4 ON T3.id_artist  =  T4.id_cerflunydd	celf_1
SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn  <  1885 AND cyfrwng_ar != "cynfas"	celf_1
SELECT DISTINCT lleoliad FROM paentiadau WHERE blwyddyn  <  1885 AND cyfrwng_ar != "cynfas"	celf_1
SELECT count(*) FROM ras	ras_ffordd_ceir
SELECT count(*) FROM ras	ras_ffordd_ceir
SELECT gyrrwr_buddugol ,  tim_buddugol FROM ras ORDER BY tim_buddugol ASC	ras_ffordd_ceir
SELECT gyrrwr_buddugol ,  tim_buddugol FROM ras ORDER BY tim_buddugol ASC	ras_ffordd_ceir
SELECT gyrrwr_buddugol FROM ras WHERE safle_blaen != 'Junior Strous'	ras_ffordd_ceir
SELECT gyrrwr_buddugol FROM ras WHERE safle_blaen != 'Junior Strous'	ras_ffordd_ceir
SELECT DISTINCT gwneuthurwr FROM gyrrwr ORDER BY oedran ASC	ras_ffordd_ceir
SELECT DISTINCT gwneuthurwr FROM gyrrwr ORDER BY oedran ASC	ras_ffordd_ceir
SELECT DISTINCT cystadleuydd FROM gyrrwr WHERE oedran  >=  20	ras_ffordd_ceir
SELECT DISTINCT cystadleuydd FROM gyrrwr WHERE oedran  >=  20	ras_ffordd_ceir
SELECT max(oedran) ,  min(oedran) FROM gyrrwr	ras_ffordd_ceir
SELECT max(oedran) ,  min(oedran) FROM gyrrwr	ras_ffordd_ceir
SELECT count(DISTINCT peiriant) FROM gyrrwr WHERE oedran  >  30 OR oedran  <  20	ras_ffordd_ceir
SELECT count(DISTINCT peiriant) FROM gyrrwr WHERE oedran  >  30 OR oedran  <  20	ras_ffordd_ceir
SELECT enw_gyrrwr FROM gyrrwr ORDER BY enw_gyrrwr DESC	ras_ffordd_ceir
SELECT enw_gyrrwr FROM gyrrwr ORDER BY enw_gyrrwr DESC	ras_ffordd_ceir
SELECT T1.enw_gyrrwr ,  T2.enw_ras FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr  =  T2.id_gyrrwr	ras_ffordd_ceir
SELECT T1.enw_gyrrwr ,  T2.enw_ras FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr  =  T2.id_gyrrwr	ras_ffordd_ceir
SELECT T1.enw_gyrrwr ,  COUNT(*) FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr  =  T2.id_gyrrwr GROUP BY T1.id_gyrrwr	ras_ffordd_ceir
SELECT T1.enw_gyrrwr ,  COUNT(*) FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr  =  T2.id_gyrrwr GROUP BY T1.id_gyrrwr	ras_ffordd_ceir
SELECT T1.oedran FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr  =  T2.id_gyrrwr GROUP BY T1.id_gyrrwr ORDER BY COUNT(*) DESC LIMIT 1	ras_ffordd_ceir
SELECT T1.oedran FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr  =  T2.id_gyrrwr GROUP BY T1.id_gyrrwr ORDER BY COUNT(*) DESC LIMIT 1	ras_ffordd_ceir
SELECT T1.enw_gyrrwr ,  T1.oedran FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr  =  T2.id_gyrrwr GROUP BY T1.id_gyrrwr HAVING COUNT(*)  >=  2	ras_ffordd_ceir
SELECT T1.enw_gyrrwr ,  T1.oedran FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr  =  T2.id_gyrrwr GROUP BY T1.id_gyrrwr HAVING COUNT(*)  >=  2	ras_ffordd_ceir
SELECT T2.enw_ras FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr  =  T2.id_gyrrwr WHERE T1.oedran  >=  26	ras_ffordd_ceir
SELECT T2.enw_ras FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr  =  T2.id_gyrrwr WHERE T1.oedran  >=  26	ras_ffordd_ceir
SELECT enw_gyrrwr FROM gyrrwr WHERE gwneuthurwr != "Bugatti"	ras_ffordd_ceir
SELECT enw_gyrrwr FROM gyrrwr WHERE gwneuthurwr != "Bugatti"	ras_ffordd_ceir
SELECT gwneuthurwr ,  COUNT(*) FROM gyrrwr GROUP BY gwneuthurwr	ras_ffordd_ceir
SELECT gwneuthurwr ,  COUNT(*) FROM gyrrwr GROUP BY gwneuthurwr	ras_ffordd_ceir
SELECT peiriant FROM gyrrwr GROUP BY peiriant ORDER BY COUNT(*) DESC LIMIT 1	ras_ffordd_ceir
SELECT peiriant FROM gyrrwr GROUP BY peiriant ORDER BY COUNT(*) DESC LIMIT 1	ras_ffordd_ceir
SELECT peiriant FROM gyrrwr GROUP BY peiriant HAVING COUNT(*)  >=  2	ras_ffordd_ceir
SELECT peiriant FROM gyrrwr GROUP BY peiriant HAVING COUNT(*)  >=  2	ras_ffordd_ceir
SELECT enw_gyrrwr FROM gyrrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM ras)	ras_ffordd_ceir
SELECT enw_gyrrwr FROM gyrrwr WHERE id_gyrrwr NOT IN (SELECT id_gyrrwr FROM ras)	ras_ffordd_ceir
SELECT gwneuthurwr FROM gyrrwr WHERE oedran  <  20 INTERSECT SELECT gwneuthurwr FROM gyrrwr WHERE oedran  >  30	ras_ffordd_ceir
SELECT gwneuthurwr FROM gyrrwr WHERE oedran  <  20 INTERSECT SELECT gwneuthurwr FROM gyrrwr WHERE oedran  >  30	ras_ffordd_ceir
SELECT tim_buddugol FROM ras GROUP BY tim_buddugol HAVING count(*)  >  1	ras_ffordd_ceir
SELECT tim_buddugol FROM ras GROUP BY tim_buddugol HAVING count(*)  >  1	ras_ffordd_ceir
SELECT T1.enw_gyrrwr FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr  =  T2.id_gyrrwr WHERE safle_blaen  =  "Carl Skerlong" INTERSECT SELECT T1.enw_gyrrwr FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr  =  T2.id_gyrrwr WHERE safle_blaen  =  "James Hinchcliffe"	ras_ffordd_ceir
SELECT T1.enw_gyrrwr FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr  =  T2.id_gyrrwr WHERE safle_blaen  =  "Carl Skerlong" INTERSECT SELECT T1.enw_gyrrwr FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr  =  T2.id_gyrrwr WHERE safle_blaen  =  "James Hinchcliffe"	ras_ffordd_ceir
SELECT enw_gyrrwr FROM gyrrwr EXCEPT SELECT T1.enw_gyrrwr FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr  =  T2.id_gyrrwr WHERE safle_blaen  =  "James Hinchcliffe"	ras_ffordd_ceir
SELECT enw_gyrrwr FROM gyrrwr EXCEPT SELECT T1.enw_gyrrwr FROM gyrrwr AS T1 JOIN ras AS T2 ON T1.id_gyrrwr  =  T2.id_gyrrwr WHERE safle_blaen  =  "James Hinchcliffe"	ras_ffordd_ceir
SELECT count(*) FROM ieithoedd	gwlad_iaith
SELECT count(*) FROM ieithoedd	gwlad_iaith
SELECT enw FROM ieithoedd ORDER BY enw ASC	gwlad_iaith
SELECT enw FROM ieithoedd ORDER BY enw ASC	gwlad_iaith
SELECT enw FROM ieithoedd WHERE enw LIKE "%eg%"	gwlad_iaith
SELECT enw FROM ieithoedd WHERE enw LIKE "%eg%"	gwlad_iaith
SELECT enw FROM gwledydd ORDER BY sgor_gyffredinol DESC	gwlad_iaith
SELECT enw FROM gwledydd ORDER BY sgor_gyffredinol DESC	gwlad_iaith
SELECT avg(sgor_cyfiawnder) FROM gwledydd	gwlad_iaith
SELECT avg(sgor_cyfiawnder) FROM gwledydd	gwlad_iaith
SELECT max(sgor_iechyd) ,  min(sgor_iechyd) FROM gwledydd WHERE enw != "Norwy"	gwlad_iaith
SELECT max(sgor_iechyd) ,  min(sgor_iechyd) FROM gwledydd WHERE enw != "Norwy"	gwlad_iaith
SELECT count(DISTINCT id_iaith) FROM ieithoedd_swyddogol	gwlad_iaith
SELECT count(DISTINCT id_iaith) FROM ieithoedd_swyddogol	gwlad_iaith
SELECT enw FROM gwledydd ORDER BY sgor_addysg DESC	gwlad_iaith
SELECT enw FROM gwledydd ORDER BY sgor_addysg DESC	gwlad_iaith
SELECT enw FROM gwledydd ORDER BY sgor_gwleidyddiaeth DESC LIMIT 1	gwlad_iaith
SELECT enw FROM gwledydd ORDER BY sgor_gwleidyddiaeth DESC LIMIT 1	gwlad_iaith
SELECT T1.enw ,  T3.enw FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id  =  T2.id_gwlad JOIN ieithoedd AS T3 ON T2.id_iaith  =  T3.id	gwlad_iaith
SELECT T1.enw ,  T3.enw FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id  =  T2.id_gwlad JOIN ieithoedd AS T3 ON T2.id_iaith  =  T3.id	gwlad_iaith
SELECT T2.enw ,  COUNT(*) FROM ieithoedd_swyddogol AS T1 JOIN ieithoedd AS T2 ON T1.id_iaith  =  T2.id GROUP BY T2.enw	gwlad_iaith
SELECT T2.enw ,  COUNT(*) FROM ieithoedd_swyddogol AS T1 JOIN ieithoedd AS T2 ON T1.id_iaith  =  T2.id GROUP BY T2.enw	gwlad_iaith
SELECT T2.enw FROM ieithoedd_swyddogol AS T1 JOIN ieithoedd AS T2 ON T1.id_iaith  =  T2.id GROUP BY T2.id ORDER BY COUNT(*) DESC LIMIT 1	gwlad_iaith
SELECT T2.enw FROM ieithoedd_swyddogol AS T1 JOIN ieithoedd AS T2 ON T1.id_iaith  =  T2.id GROUP BY T2.id ORDER BY COUNT(*) DESC LIMIT 1	gwlad_iaith
SELECT T2.enw FROM ieithoedd_swyddogol AS T1 JOIN ieithoedd AS T2 ON T1.id_iaith  =  T2.id GROUP BY T2.id HAVING COUNT(*)  >=  2	gwlad_iaith
SELECT T2.enw FROM ieithoedd_swyddogol AS T1 JOIN ieithoedd AS T2 ON T1.id_iaith  =  T2.id GROUP BY T2.id HAVING COUNT(*)  >=  2	gwlad_iaith
SELECT avg(T1.sgor_gyffredinol) FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id  =  T2.id_gwlad JOIN ieithoedd AS T3 ON T2.id_iaith  =  T3.id WHERE T3.enw  =  "Saesneg"	gwlad_iaith
SELECT avg(T1.sgor_gyffredinol) FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id  =  T2.id_gwlad JOIN ieithoedd AS T3 ON T2.id_iaith  =  T3.id WHERE T3.enw  =  "Saesneg"	gwlad_iaith
SELECT T2.enw FROM ieithoedd_swyddogol AS T1 JOIN ieithoedd AS T2 ON T1.id_iaith  =  T2.id GROUP BY T2.id ORDER BY COUNT(*) DESC LIMIT 3	gwlad_iaith
SELECT T2.enw FROM ieithoedd_swyddogol AS T1 JOIN ieithoedd AS T2 ON T1.id_iaith  =  T2.id GROUP BY T2.id ORDER BY COUNT(*) DESC LIMIT 3	gwlad_iaith
SELECT T3.enw FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id  =  T2.id_gwlad JOIN ieithoedd AS T3 ON T2.id_iaith  =  T3.id GROUP BY T3.id ORDER BY avg(T1.sgor_gyffredinol) DESC	gwlad_iaith
SELECT T3.enw FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id  =  T2.id_gwlad JOIN ieithoedd AS T3 ON T2.id_iaith  =  T3.id GROUP BY T3.id ORDER BY avg(T1.sgor_gyffredinol) DESC	gwlad_iaith
SELECT T1.enw FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id  =  T2.id_gwlad GROUP BY T1.id ORDER BY COUNT(*) DESC LIMIT 1	gwlad_iaith
SELECT T1.enw FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id  =  T2.id_gwlad GROUP BY T1.id ORDER BY COUNT(*) DESC LIMIT 1	gwlad_iaith
SELECT enw FROM ieithoedd WHERE id NOT IN (SELECT id_iaith FROM ieithoedd_swyddogol)	gwlad_iaith
SELECT enw FROM ieithoedd WHERE id NOT IN (SELECT id_iaith FROM ieithoedd_swyddogol)	gwlad_iaith
SELECT enw FROM gwledydd WHERE id NOT IN (SELECT id_gwlad FROM ieithoedd_swyddogol)	gwlad_iaith
SELECT enw FROM gwledydd WHERE id NOT IN (SELECT id_gwlad FROM ieithoedd_swyddogol)	gwlad_iaith
SELECT T3.enw FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id  =  T2.id_gwlad JOIN ieithoedd AS T3 ON T2.id_iaith  =  T3.id WHERE T1.sgor_gyffredinol  >  95 INTERSECT SELECT T3.enw FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id  =  T2.id_gwlad JOIN ieithoedd AS T3 ON T2.id_iaith  =  T3.id WHERE T1.sgor_gyffredinol  <  90	gwlad_iaith
SELECT T3.enw FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id  =  T2.id_gwlad JOIN ieithoedd AS T3 ON T2.id_iaith  =  T3.id WHERE T1.sgor_gyffredinol  >  95 INTERSECT SELECT T3.enw FROM gwledydd AS T1 JOIN ieithoedd_swyddogol AS T2 ON T1.id  =  T2.id_gwlad JOIN ieithoedd AS T3 ON T2.id_iaith  =  T3.id WHERE T1.sgor_gyffredinol  <  90	gwlad_iaith
SELECT gwlad ,  tref_dinas FROM cyfeiriadau;	rhentu_eiddo
SELECT gwlad ,  tref_dinas FROM cyfeiriadau;	rhentu_eiddo
SELECT DISTINCT T1.sir_talaith_rhanbarth FROM cyfeiriadau AS T1 JOIN eiddo AS T2 ON T1.id_cyfeiriad  =  T2.id_cyfeiriad_eiddo;	rhentu_eiddo
SELECT DISTINCT T1.sir_talaith_rhanbarth FROM cyfeiriadau AS T1 JOIN eiddo AS T2 ON T1.id_cyfeiriad  =  T2.id_cyfeiriad_eiddo;	rhentu_eiddo
SELECT disgrifiad_nodwedd FROM nodweddion WHERE enw_nodwedd  =  'pen to';	rhentu_eiddo
SELECT disgrifiad_nodwedd FROM nodweddion WHERE enw_nodwedd  =  'pen to';	rhentu_eiddo
SELECT T1.enw_nodwedd ,  T1.disgrifiad_nodwedd FROM nodweddion AS T1 JOIN nodweddion_eiddo AS T2 ON T1.id_nodwedd  =  T2.id_nodwedd GROUP BY T1.enw_nodwedd ORDER BY count(*) DESC LIMIT 1;	rhentu_eiddo
SELECT T1.enw_nodwedd ,  T1.disgrifiad_nodwedd FROM nodweddion AS T1 JOIN nodweddion_eiddo AS T2 ON T1.id_nodwedd  =  T2.id_nodwedd GROUP BY T1.enw_nodwedd ORDER BY count(*) DESC LIMIT 1;	rhentu_eiddo
SELECT min(nifer_ystafelloedd) FROM eiddo;	rhentu_eiddo
SELECT min(nifer_ystafelloedd) FROM eiddo;	rhentu_eiddo
SELECT count(*) FROM eiddo WHERE mannau_parcio  =  1 OR garej_ie_na  =  1;	rhentu_eiddo
SELECT count(*) FROM eiddo WHERE mannau_parcio  =  1 OR garej_ie_na  =  1;	rhentu_eiddo
SELECT T2.cod_categori_oedran FROM categoriau_defnyddiwr_cyf AS T1 JOIN defnyddwyr AS T2 ON T1.cod_categori_defnyddiwr  =  T2.cod_categori_defnyddiwr WHERE T1.disgrifiad_categori_defnyddiwr LIKE "Mam%";	rhentu_eiddo
SELECT T2.cod_categori_oedran FROM categoriau_defnyddiwr_cyf AS T1 JOIN defnyddwyr AS T2 ON T1.cod_categori_defnyddiwr  =  T2.cod_categori_defnyddiwr WHERE T1.disgrifiad_categori_defnyddiwr LIKE "Mam%";	rhentu_eiddo
SELECT T1.enw_cyntaf FROM defnyddwyr AS T1 JOIN eiddo AS T2 ON T2.id_defnyddiwr_perchennog  =  T1.id_defnyddiwr GROUP BY T1.id_defnyddiwr ORDER BY count(*) DESC LIMIT 1;	rhentu_eiddo
SELECT T1.enw_cyntaf FROM defnyddwyr AS T1 JOIN eiddo AS T2 ON T2.id_defnyddiwr_perchennog  =  T1.id_defnyddiwr GROUP BY T1.id_defnyddiwr ORDER BY count(*) DESC LIMIT 1;	rhentu_eiddo
SELECT avg(T3.nifer_ystafelloedd) FROM nodweddion_eiddo AS T1 JOIN nodweddion AS T2 ON T1.id_nodwedd  =  T2.id_nodwedd JOIN eiddo AS T3 ON T1.id_eiddo  =  T3.id_eiddo WHERE T2.enw_nodwedd  =  'gardd';	rhentu_eiddo
SELECT avg(T3.nifer_ystafelloedd) FROM nodweddion_eiddo AS T1 JOIN nodweddion AS T2 ON T1.id_nodwedd  =  T2.id_nodwedd JOIN eiddo AS T3 ON T1.id_eiddo  =  T3.id_eiddo WHERE T2.enw_nodwedd  =  'gardd';	rhentu_eiddo
SELECT T2.tref_dinas FROM eiddo AS T1 JOIN cyfeiriadau AS T2 ON T1.id_cyfeiriad_eiddo  =  T2.id_cyfeiriad JOIN nodweddion_eiddo AS T3 ON T1.id_eiddo  =  T3.id_eiddo JOIN nodweddion AS T4 ON T4.id_nodwedd  =  T3.id_nodwedd WHERE T4.enw_nodwedd  =  'pwll nofio';	rhentu_eiddo
SELECT T2.tref_dinas FROM eiddo AS T1 JOIN cyfeiriadau AS T2 ON T1.id_cyfeiriad_eiddo  =  T2.id_cyfeiriad JOIN nodweddion_eiddo AS T3 ON T1.id_eiddo  =  T3.id_eiddo JOIN nodweddion AS T4 ON T4.id_nodwedd  =  T3.id_nodwedd WHERE T4.enw_nodwedd  =  'pwll nofio';	rhentu_eiddo
SELECT id_eiddo ,  pris_gofynnol_gwerthwr FROM eiddo ORDER BY pris_gofynnol_gwerthwr LIMIT 1;	rhentu_eiddo
SELECT id_eiddo ,  pris_gofynnol_gwerthwr FROM eiddo ORDER BY pris_gofynnol_gwerthwr LIMIT 1;	rhentu_eiddo
SELECT avg(nifer_ystafelloedd) FROM eiddo;	rhentu_eiddo
SELECT avg(nifer_ystafelloedd) FROM eiddo;	rhentu_eiddo
SELECT count(DISTINCT maint_ystafell) FROM ystafelloedd;	rhentu_eiddo
SELECT count(DISTINCT maint_ystafell) FROM ystafelloedd;	rhentu_eiddo
SELECT dilyniant_chwilio ,  id_defnyddiwr FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING count(*) >= 2;	rhentu_eiddo
SELECT dilyniant_chwilio ,  id_defnyddiwr FROM chwiliadau_defnyddiwr GROUP BY id_defnyddiwr HAVING count(*) >= 2;	rhentu_eiddo
SELECT max(dyddiad_ac_amser_chwilio) FROM chwiliadau_defnyddiwr;	rhentu_eiddo
SELECT max(dyddiad_ac_amser_chwilio) FROM chwiliadau_defnyddiwr;	rhentu_eiddo
SELECT dyddiad_ac_amser_chwilio ,  llinyn_chwilio FROM chwiliadau_defnyddiwr ORDER BY llinyn_chwilio DESC;	rhentu_eiddo
SELECT dyddiad_ac_amser_chwilio ,  llinyn_chwilio FROM chwiliadau_defnyddiwr ORDER BY llinyn_chwilio DESC;	rhentu_eiddo
SELECT T1.cod_post_zip FROM cyfeiriadau AS T1 JOIN eiddo AS T2 ON T1.id_cyfeiriad  =  T2.id_cyfeiriad_eiddo WHERE T2.id_defnyddiwr_perchennog NOT IN ( SELECT id_defnyddiwr_perchennog FROM eiddo GROUP BY id_defnyddiwr_perchennog HAVING count(*)  <=  2 );	rhentu_eiddo
SELECT T1.cod_post_zip FROM cyfeiriadau AS T1 JOIN eiddo AS T2 ON T1.id_cyfeiriad  =  T2.id_cyfeiriad_eiddo WHERE T2.id_defnyddiwr_perchennog NOT IN ( SELECT id_defnyddiwr_perchennog FROM eiddo GROUP BY id_defnyddiwr_perchennog HAVING count(*)  <=  2 );	rhentu_eiddo
SELECT T1.cod_categori_defnyddiwr ,  T1.id_defnyddiwr FROM defnyddwyr AS T1 JOIN chwiliadau_defnyddiwr AS T2 ON T1.id_defnyddiwr  =  T2.id_defnyddiwr GROUP BY T1.id_defnyddiwr HAVING count(*)  =  1;	rhentu_eiddo
SELECT T1.cod_categori_defnyddiwr ,  T1.id_defnyddiwr FROM defnyddwyr AS T1 JOIN chwiliadau_defnyddiwr AS T2 ON T1.id_defnyddiwr  =  T2.id_defnyddiwr GROUP BY T1.id_defnyddiwr HAVING count(*)  =  1;	rhentu_eiddo
SELECT T1.cod_categori_oedran FROM defnyddwyr AS T1 JOIN chwiliadau_defnyddiwr AS T2 ON T1.id_defnyddiwr  =  T2.id_defnyddiwr ORDER BY T2.dyddiad_ac_amser_chwilio LIMIT 1;	rhentu_eiddo
SELECT T1.cod_categori_oedran FROM defnyddwyr AS T1 JOIN chwiliadau_defnyddiwr AS T2 ON T1.id_defnyddiwr  =  T2.id_defnyddiwr ORDER BY T2.dyddiad_ac_amser_chwilio LIMIT 1;	rhentu_eiddo
SELECT enw_mewngofnodi FROM defnyddwyr WHERE cod_categori_defnyddiwr  =  'Dinesydd Hŷn' ORDER BY enw_cyntaf	rhentu_eiddo
SELECT enw_mewngofnodi FROM defnyddwyr WHERE cod_categori_defnyddiwr  =  'Dinesydd Hŷn' ORDER BY enw_cyntaf	rhentu_eiddo
SELECT count(*) FROM defnyddwyr AS T1 JOIN chwiliadau_defnyddiwr AS T2 ON T1.id_defnyddiwr  =  T2.id_defnyddiwr WHERE T1.yn_brynwr  =  1;	rhentu_eiddo
SELECT count(*) FROM defnyddwyr AS T1 JOIN chwiliadau_defnyddiwr AS T2 ON T1.id_defnyddiwr  =  T2.id_defnyddiwr WHERE T1.yn_brynwr  =  1;	rhentu_eiddo
SELECT dyddiad_cofrestru FROM defnyddwyr WHERE enw_mewngofnodi  =  'ratione';	rhentu_eiddo
SELECT dyddiad_cofrestru FROM defnyddwyr WHERE enw_mewngofnodi  =  'ratione';	rhentu_eiddo
SELECT enw_cyntaf ,  enw_canol ,  cyfenw ,  enw_mewngofnodi FROM defnyddwyr WHERE yn_werthwr  =  1;	rhentu_eiddo
SELECT enw_cyntaf ,  enw_canol ,  cyfenw ,  enw_mewngofnodi FROM defnyddwyr WHERE yn_werthwr  =  1;	rhentu_eiddo
SELECT T1.llinell_1_rhif_adeilad ,  T1.llinell_2_rhif_stryd ,  T1.tref_dinas FROM cyfeiriadau AS T1 JOIN defnyddwyr AS T2 ON T1.id_cyfeiriad  =  T2.id_cyfeiriad_defnyddiwr WHERE T2.cod_categori_defnyddiwr  =  'Dinesydd Hŷn';	rhentu_eiddo
SELECT T1.llinell_1_rhif_adeilad ,  T1.llinell_2_rhif_stryd ,  T1.tref_dinas FROM cyfeiriadau AS T1 JOIN defnyddwyr AS T2 ON T1.id_cyfeiriad  =  T2.id_cyfeiriad_defnyddiwr WHERE T2.cod_categori_defnyddiwr  =  'Dinesydd Hŷn';	rhentu_eiddo
SELECT count(*) FROM eiddo GROUP BY id_eiddo HAVING count(*)  >= 2;	rhentu_eiddo
SELECT count(*) FROM eiddo GROUP BY id_eiddo HAVING count(*)  >= 2;	rhentu_eiddo
SELECT count(*) ,  id_eiddo FROM lluniau_eiddo GROUP BY id_eiddo;	rhentu_eiddo
SELECT count(*) ,  id_eiddo FROM lluniau_eiddo GROUP BY id_eiddo;	rhentu_eiddo
SELECT T1.id_defnyddiwr_perchennog ,  count(*) FROM eiddo AS T1 JOIN lluniau_eiddo AS T2 ON T1.id_eiddo  =  T2.id_eiddo GROUP BY T1.id_defnyddiwr_perchennog;	rhentu_eiddo
SELECT T1.id_defnyddiwr_perchennog ,  count(*) FROM eiddo AS T1 JOIN lluniau_eiddo AS T2 ON T1.id_eiddo  =  T2.id_eiddo GROUP BY T1.id_defnyddiwr_perchennog;	rhentu_eiddo
SELECT sum(T1.pris_uchaf) FROM eiddo AS T1 JOIN defnyddwyr AS T2 ON T1.id_defnyddiwr_perchennog  =  T2.id_defnyddiwr WHERE T2.cod_categori_defnyddiwr  =  'Mam Sengl' OR T2.cod_categori_defnyddiwr  =  'Myfyriwr';	rhentu_eiddo
SELECT sum(T1.pris_uchaf) FROM eiddo AS T1 JOIN defnyddwyr AS T2 ON T1.id_defnyddiwr_perchennog  =  T2.id_defnyddiwr WHERE T2.cod_categori_defnyddiwr  =  'Mam Sengl' OR T2.cod_categori_defnyddiwr  =  'Myfyriwr';	rhentu_eiddo
SELECT T1.stamp_dyddiad ,  T2.enw_eiddo FROM hanes_eiddo_defnyddiwr AS T1 JOIN eiddo AS T2 ON T1.id_eiddo  =  T2.id_eiddo ORDER BY stamp_dyddiad;	rhentu_eiddo
SELECT T1.stamp_dyddiad ,  T2.enw_eiddo FROM hanes_eiddo_defnyddiwr AS T1 JOIN eiddo AS T2 ON T1.id_eiddo  =  T2.id_eiddo ORDER BY stamp_dyddiad;	rhentu_eiddo
SELECT T1.disgrifiad_math_eiddo ,  T1.cod_math_eiddo FROM mathau_eiddo_cyf AS T1 JOIN eiddo AS T2 ON T1.cod_math_eiddo  =  T2.cod_math_eiddo GROUP BY T1.cod_math_eiddo ORDER BY count(*) DESC LIMIT 1;	rhentu_eiddo
SELECT T1.disgrifiad_math_eiddo ,  T1.cod_math_eiddo FROM mathau_eiddo_cyf AS T1 JOIN eiddo AS T2 ON T1.cod_math_eiddo  =  T2.cod_math_eiddo GROUP BY T1.cod_math_eiddo ORDER BY count(*) DESC LIMIT 1;	rhentu_eiddo
SELECT disgrifiad_categori_oedran FROM categoriau_oedran_cyf WHERE cod_categori_oedran  =  'Dros 60';	rhentu_eiddo
SELECT disgrifiad_categori_oedran FROM categoriau_oedran_cyf WHERE cod_categori_oedran  =  'Dros 60';	rhentu_eiddo
SELECT maint_ystafell ,  count(*) FROM ystafelloedd GROUP BY maint_ystafell	rhentu_eiddo
SELECT maint_ystafell ,  count(*) FROM ystafelloedd GROUP BY maint_ystafell	rhentu_eiddo
SELECT T1.gwlad FROM cyfeiriadau AS T1 JOIN defnyddwyr AS T2 ON T1.id_cyfeiriad  =  T2.id_cyfeiriad_defnyddiwr WHERE T2.enw_cyntaf  =  'Robbie';	rhentu_eiddo
SELECT T1.gwlad FROM cyfeiriadau AS T1 JOIN defnyddwyr AS T2 ON T1.id_cyfeiriad  =  T2.id_cyfeiriad_defnyddiwr WHERE T2.enw_cyntaf  =  'Robbie';	rhentu_eiddo
SELECT enw_cyntaf ,  enw_canol ,  cyfenw FROM eiddo AS T1 JOIN defnyddwyr AS T2 ON T1.id_defnyddiwr_perchennog  =  T2.id_defnyddiwr WHERE T1.id_cyfeiriad_eiddo  =  T2.id_cyfeiriad_defnyddiwr;	rhentu_eiddo
SELECT enw_cyntaf ,  enw_canol ,  cyfenw FROM eiddo AS T1 JOIN defnyddwyr AS T2 ON T1.id_defnyddiwr_perchennog  =  T2.id_defnyddiwr WHERE T1.id_cyfeiriad_eiddo  =  T2.id_cyfeiriad_defnyddiwr;	rhentu_eiddo
SELECT llinyn_chwilio FROM chwiliadau_defnyddiwr EXCEPT SELECT T1.llinyn_chwilio FROM chwiliadau_defnyddiwr AS T1 JOIN eiddo AS T2 ON T1.id_defnyddiwr  =  T2.id_defnyddiwr_perchennog;	rhentu_eiddo
SELECT llinyn_chwilio FROM chwiliadau_defnyddiwr EXCEPT SELECT T1.llinyn_chwilio FROM chwiliadau_defnyddiwr AS T1 JOIN eiddo AS T2 ON T1.id_defnyddiwr  =  T2.id_defnyddiwr_perchennog;	rhentu_eiddo
SELECT T1.cyfenw ,  T1.id_defnyddiwr FROM defnyddwyr AS T1 JOIN chwiliadau_defnyddiwr AS T2 ON T1.id_defnyddiwr  =  T2.id_defnyddiwr GROUP BY T1.id_defnyddiwr HAVING count(*)  <=  2 INTERSECT SELECT T3.cyfenw ,  T3.id_defnyddiwr FROM defnyddwyr AS T3 JOIN eiddo AS T4 ON T3.id_defnyddiwr  =  T4.id_defnyddiwr_perchennog GROUP BY T3.id_defnyddiwr HAVING count(*)  >=  2;	rhentu_eiddo
SELECT T1.cyfenw ,  T1.id_defnyddiwr FROM defnyddwyr AS T1 JOIN chwiliadau_defnyddiwr AS T2 ON T1.id_defnyddiwr  =  T2.id_defnyddiwr GROUP BY T1.id_defnyddiwr HAVING count(*)  <=  2 INTERSECT SELECT T3.cyfenw ,  T3.id_defnyddiwr FROM defnyddwyr AS T3 JOIN eiddo AS T4 ON T3.id_defnyddiwr  =  T4.id_defnyddiwr_perchennog GROUP BY T3.id_defnyddiwr HAVING count(*)  >=  2;	rhentu_eiddo
SELECT count(*) FROM beic WHERE pwysau  >  780	rasio_beiciau
SELECT enw_cynnyrch ,  pwysau FROM beic ORDER BY pris ASC	rasio_beiciau
SELECT rhagras ,  enw ,  cenedl FROM beiciwr	rasio_beiciau
SELECT max(pwysau) ,  min(pwysau) FROM beic	rasio_beiciau
SELECT avg(pris) FROM beic WHERE deunydd  =  'Carbon CC'	rasio_beiciau
SELECT enw ,  canlyniad FROM beiciwr WHERE cenedl != 'Rwsia'	rasio_beiciau
SELECT DISTINCT T1.id ,  T1.enw_cynnyrch FROM beic AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T1.id  =  T2.id_beic WHERE T2.blwyddyn_brynu  >  2015	rasio_beiciau
SELECT T1.id ,  T1.enw_cynnyrch FROM beic AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T1.id  =  T2.id_beic GROUP BY T1.id HAVING count(*)  >=  4	rasio_beiciau
SELECT T1.id ,  T1.enw FROM beiciwr AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T1.id  =  T2.id_beiciwr GROUP BY T1.id ORDER BY count(*) DESC LIMIT 1	rasio_beiciau
SELECT DISTINCT T3.enw_cynnyrch FROM beiciwr AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T1.id  =  T2.id_beiciwr JOIN beic AS T3 ON T2.id_beic  =  T3.id WHERE T1.cenedl  =  'Rwsia' OR T1.cenedl  =  'Prydain Fawr'	rasio_beiciau
SELECT count(DISTINCT rhagras) FROM beiciwr	rasio_beiciau
SELECT count(*) FROM beiciwr WHERE id NOT IN ( SELECT id_beiciwr FROM beicwyr_yn_berchen_ar_feiciau WHERE blwyddyn_brynu  >  2015 )	rasio_beiciau
SELECT DISTINCT T3.enw_cynnyrch FROM beiciwr AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T1.id  =  T2.id_beiciwr JOIN beic AS T3 ON T2.id_beic  =  T3.id WHERE T1.canlyniad  <  '4:21.558'	rasio_beiciau
SELECT T3.enw_cynnyrch ,  T3.pris FROM beiciwr AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T1.id  =  T2.id_beiciwr JOIN beic AS T3 ON T2.id_beic  =  T3.id WHERE T1.enw  =  'Bradley Wiggins' INTERSECT SELECT T3.enw_cynnyrch ,  T3.pris FROM beiciwr AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T1.id  =  T2.id_beiciwr JOIN beic AS T3 ON T2.id_beic  =  T3.id WHERE T1.enw  =  'Antonio Tauler'	rasio_beiciau
SELECT enw ,  cenedl ,  canlyniad FROM beiciwr EXCEPT SELECT T1.enw ,  T1.cenedl ,  T1.canlyniad FROM beiciwr AS T1 JOIN beicwyr_yn_berchen_ar_feiciau AS T2 ON T1.id  =  T2.id_beiciwr	rasio_beiciau
SELECT enw_cynnyrch FROM beic WHERE deunydd LIKE "%ffibr%"	rasio_beiciau
SELECT id_beiciwr ,  count(*) FROM beicwyr_yn_berchen_ar_feiciau GROUP BY id_beiciwr ORDER BY id_beiciwr	rasio_beiciau
SELECT id ,  blas FROM nwyddau WHERE bwyd  =  "Cacen" ORDER BY pris DESC LIMIT 1	becws_1
SELECT id ,  blas FROM nwyddau WHERE bwyd  =  "Cacen" ORDER BY pris DESC LIMIT 1	becws_1
SELECT id ,  blas FROM nwyddau WHERE bwyd  =  "Cwci" ORDER BY pris LIMIT 1	becws_1
SELECT id ,  blas FROM nwyddau WHERE bwyd  =  "Cwci" ORDER BY pris LIMIT 1	becws_1
SELECT id FROM nwyddau WHERE blas  =  "Afal"	becws_1
SELECT id FROM nwyddau WHERE blas  =  "Afal"	becws_1
SELECT id FROM nwyddau WHERE pris  <  3	becws_1
SELECT id FROM nwyddau WHERE pris  <  3	becws_1
SELECT DISTINCT T3.id_cwsmer FROM nwyddau AS T1 JOIN eitemau AS T2 ON T1.id  =  T2.eitem JOIN derbynebau AS T3 ON T2.derbynneb  =  T3.rhif_derbynneb WHERE T1.blas  =  "Lemwn" AND T1.bwyd  =  "Cacen"	becws_1
SELECT DISTINCT T3.id_cwsmer FROM nwyddau AS T1 JOIN eitemau AS T2 ON T1.id  =  T2.eitem JOIN derbynebau AS T3 ON T2.derbynneb  =  T3.rhif_derbynneb WHERE T1.blas  =  "Lemwn" AND T1.bwyd  =  "Cacen"	becws_1
SELECT T1.bwyd ,  count(DISTINCT T3.id_cwsmer) FROM nwyddau AS T1 JOIN eitemau AS T2 ON T1.id  =  T2.eitem JOIN derbynebau AS T3 ON T2.derbynneb  =  T3.rhif_derbynneb GROUP BY T1.bwyd	becws_1
SELECT T1.bwyd ,  count(DISTINCT T3.id_cwsmer) FROM nwyddau AS T1 JOIN eitemau AS T2 ON T1.id  =  T2.eitem JOIN derbynebau AS T3 ON T2.derbynneb  =  T3.rhif_derbynneb GROUP BY T1.bwyd	becws_1
SELECT id_cwsmer FROM derbynebau GROUP BY id_cwsmer HAVING count(*)  >=  15	becws_1
SELECT id_cwsmer FROM derbynebau GROUP BY id_cwsmer HAVING count(*)  >=  15	becws_1
SELECT T2.cyfenw FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer  =  T2.id GROUP BY T2.id HAVING count(*)  >  10	becws_1
SELECT T2.cyfenw FROM derbynebau AS T1 JOIN cwsmeriaid AS T2 ON T1.id_cwsmer  =  T2.id GROUP BY T2.id HAVING count(*)  >  10	becws_1
SELECT count(*) FROM nwyddau WHERE bwyd  =  "Cacen"	becws_1
SELECT count(*) FROM nwyddau WHERE bwyd  =  "Cacen"	becws_1
SELECT blas FROM nwyddau WHERE bwyd  =  "Croissant"	becws_1
SELECT blas FROM nwyddau WHERE bwyd  =  "Croissant"	becws_1
SELECT DISTINCT T1.eitem FROM eitemau AS T1 JOIN derbynebau AS T2 ON T1.derbynneb  =  T2.rhif_derbynneb WHERE T2.id_cwsmer  =  15	becws_1
SELECT DISTINCT T1.eitem FROM eitemau AS T1 JOIN derbynebau AS T2 ON T1.derbynneb  =  T2.rhif_derbynneb WHERE T2.id_cwsmer  =  15	becws_1
SELECT bwyd ,  avg(pris) ,  max(pris) ,  min(pris) FROM nwyddau GROUP BY bwyd	becws_1
SELECT bwyd ,  avg(pris) ,  max(pris) ,  min(pris) FROM nwyddau GROUP BY bwyd	becws_1
SELECT T1.derbynneb FROM eitemau AS T1 JOIN nwyddau AS T2 ON T1.eitem  =  T2.id WHERE T2.bwyd  =  "Cacen" INTERSECT SELECT T1.derbynneb FROM eitemau AS T1 JOIN nwyddau AS T2 ON T1.eitem  =  T2.id WHERE T2.bwyd  =  "Cwci"	becws_1
SELECT T1.derbynneb FROM eitemau AS T1 JOIN nwyddau AS T2 ON T1.eitem  =  T2.id WHERE T2.bwyd  =  "Cacen" INTERSECT SELECT T1.derbynneb FROM eitemau AS T1 JOIN nwyddau AS T2 ON T1.eitem  =  T2.id WHERE T2.bwyd  =  "Cwci"	becws_1
SELECT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb  =  T2.derbynneb JOIN nwyddau AS T3 ON T2.eitem  =  T3.id JOIN cwsmeriaid AS T4 ON T4.id  =  T1.id_cwsmer WHERE T3.bwyd  =  "Croissant" AND T4.cyfenw  =  'LOGAN'	becws_1
SELECT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb  =  T2.derbynneb JOIN nwyddau AS T3 ON T2.eitem  =  T3.id JOIN cwsmeriaid AS T4 ON T4.id  =  T1.id_cwsmer WHERE T3.bwyd  =  "Croissant" AND T4.cyfenw  =  'LOGAN'	becws_1
SELECT T1.rhif_derbynneb ,  T1.dyddiad FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb  =  T2.derbynneb JOIN nwyddau AS T3 ON T2.eitem  =  T3.id ORDER BY T3.pris DESC LIMIT 1	becws_1
SELECT T1.rhif_derbynneb ,  T1.dyddiad FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb  =  T2.derbynneb JOIN nwyddau AS T3 ON T2.eitem  =  T3.id ORDER BY T3.pris DESC LIMIT 1	becws_1
SELECT eitem FROM eitemau GROUP BY eitem ORDER BY count(*) LIMIT 1	becws_1
SELECT eitem FROM eitemau GROUP BY eitem ORDER BY count(*) LIMIT 1	becws_1
SELECT count(*) ,  bwyd FROM nwyddau GROUP BY bwyd	becws_1
SELECT count(*) ,  bwyd FROM nwyddau GROUP BY bwyd	becws_1
SELECT avg(pris) ,  bwyd FROM nwyddau GROUP BY bwyd	becws_1
SELECT avg(pris) ,  bwyd FROM nwyddau GROUP BY bwyd	becws_1
SELECT id FROM nwyddau WHERE blas  =  "Bricyllen" AND pris  <  5	becws_1
SELECT id FROM nwyddau WHERE blas  =  "Bricyllen" AND pris  <  5	becws_1
SELECT blas FROM nwyddau WHERE bwyd  =  "Cacen" AND pris  >  10	becws_1
SELECT blas FROM nwyddau WHERE bwyd  =  "Cacen" AND pris  >  10	becws_1
SELECT DISTINCT id ,  pris FROM nwyddau WHERE pris  <  (SELECT avg(pris) FROM nwyddau)	becws_1
SELECT DISTINCT id ,  pris FROM nwyddau WHERE pris  <  (SELECT avg(pris) FROM nwyddau)	becws_1
SELECT DISTINCT id FROM nwyddau WHERE pris  <  (SELECT max(pris) FROM nwyddau WHERE bwyd  =  "Tarten")	becws_1
SELECT DISTINCT id FROM nwyddau WHERE pris  <  (SELECT max(pris) FROM nwyddau WHERE bwyd  =  "Tarten")	becws_1
SELECT DISTINCT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb  =  T2.derbynneb JOIN nwyddau AS T3 ON T2.eitem  =  T3.id WHERE T3.pris  >  13	becws_1
SELECT DISTINCT T1.rhif_derbynneb FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb  =  T2.derbynneb JOIN nwyddau AS T3 ON T2.eitem  =  T3.id WHERE T3.pris  >  13	becws_1
SELECT DISTINCT T1.dyddiad FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb  =  T2.derbynneb JOIN nwyddau AS T3 ON T2.eitem  =  T3.id WHERE T3.pris  >  15	becws_1
SELECT DISTINCT T1.dyddiad FROM derbynebau AS T1 JOIN eitemau AS T2 ON T1.rhif_derbynneb  =  T2.derbynneb JOIN nwyddau AS T3 ON T2.eitem  =  T3.id WHERE T3.pris  >  15	becws_1
SELECT id FROM nwyddau WHERE id LIKE "%APP%"	becws_1
SELECT id FROM nwyddau WHERE id LIKE "%APP%"	becws_1
SELECT id ,  pris FROM nwyddau WHERE id LIKE "%70%"	becws_1
SELECT id ,  pris FROM nwyddau WHERE id LIKE "%70%"	becws_1
SELECT DISTINCT cyfenw FROM cwsmeriaid ORDER BY cyfenw	becws_1
SELECT DISTINCT cyfenw FROM cwsmeriaid ORDER BY cyfenw	becws_1
SELECT DISTINCT id FROM nwyddau ORDER BY id	becws_1
SELECT DISTINCT id FROM nwyddau ORDER BY id	becws_1
SELECT T1.derbynneb FROM eitemau AS T1 JOIN nwyddau AS T2 ON T1.eitem  =  T2.id WHERE T2.blas  =  "Afal" AND T2.bwyd  =  "Pastai" UNION SELECT rhif_derbynneb FROM derbynebau WHERE id_cwsmer  =  12	becws_1
SELECT T1.derbynneb FROM eitemau AS T1 JOIN nwyddau AS T2 ON T1.eitem  =  T2.id WHERE T2.blas  =  "Afal" AND T2.bwyd  =  "Pastai" UNION SELECT rhif_derbynneb FROM derbynebau WHERE id_cwsmer  =  12	becws_1
SELECT rhif_derbynneb ,  dyddiad FROM derbynebau WHERE dyddiad  =  (SELECT dyddiad FROM derbynebau ORDER BY dyddiad DESC LIMIT 1)	becws_1
SELECT rhif_derbynneb ,  dyddiad FROM derbynebau WHERE dyddiad  =  (SELECT dyddiad FROM derbynebau ORDER BY dyddiad DESC LIMIT 1)	becws_1
SELECT T1.derbynneb FROM eitemau AS T1 JOIN nwyddau AS T2 ON T1.eitem  =  T2.id WHERE T2.pris  >  10 UNION SELECT rhif_derbynneb FROM derbynebau WHERE dyddiad  =  (SELECT dyddiad FROM derbynebau ORDER BY dyddiad LIMIT 1)	becws_1
SELECT T1.derbynneb FROM eitemau AS T1 JOIN nwyddau AS T2 ON T1.eitem  =  T2.id WHERE T2.pris  >  10 UNION SELECT rhif_derbynneb FROM derbynebau WHERE dyddiad  =  (SELECT dyddiad FROM derbynebau ORDER BY dyddiad LIMIT 1)	becws_1
SELECT id FROM nwyddau WHERE bwyd  =  "Cwci" OR bwyd  =  "Cacen" AND pris BETWEEN 3 AND 7	becws_1
SELECT id FROM nwyddau WHERE bwyd  =  "Cwci" OR bwyd  =  "Cacen" AND pris BETWEEN 3 AND 7	becws_1
SELECT T1.enw_cyntaf ,  T1.cyfenw FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id  =  T2.id_cwsmer ORDER BY T2.dyddiad LIMIT 1	becws_1
SELECT T1.enw_cyntaf ,  T1.cyfenw FROM cwsmeriaid AS T1 JOIN derbynebau AS T2 ON T1.id  =  T2.id_cwsmer ORDER BY T2.dyddiad LIMIT 1	becws_1
SELECT avg(pris) FROM nwyddau WHERE blas  =  "Mwyaren Ddu" OR blas  =  "Llusen"	becws_1
SELECT avg(pris) FROM nwyddau WHERE blas  =  "Mwyaren Ddu" OR blas  =  "Llusen"	becws_1
SELECT min(pris) FROM nwyddau WHERE blas  =  "Caws"	becws_1
SELECT min(pris) FROM nwyddau WHERE blas  =  "Caws"	becws_1
SELECT max(pris) ,  min(pris) ,  avg(pris) ,  blas FROM nwyddau GROUP BY blas ORDER BY blas	becws_1
SELECT max(pris) ,  min(pris) ,  avg(pris) ,  blas FROM nwyddau GROUP BY blas ORDER BY blas	becws_1
SELECT min(pris) ,  max(pris) ,  bwyd FROM nwyddau GROUP BY bwyd ORDER BY bwyd	becws_1
SELECT min(pris) ,  max(pris) ,  bwyd FROM nwyddau GROUP BY bwyd ORDER BY bwyd	becws_1
SELECT dyddiad FROM derbynebau GROUP BY dyddiad ORDER BY count(*) DESC LIMIT 3	becws_1
SELECT dyddiad FROM derbynebau GROUP BY dyddiad ORDER BY count(*) DESC LIMIT 3	becws_1
SELECT id_cwsmer ,  count(*) FROM derbynebau GROUP BY id_cwsmer ORDER BY count(*) DESC LIMIT 1	becws_1
SELECT id_cwsmer ,  count(*) FROM derbynebau GROUP BY id_cwsmer ORDER BY count(*) DESC LIMIT 1	becws_1
SELECT dyddiad ,  COUNT (DISTINCT id_cwsmer) FROM derbynebau GROUP BY dyddiad	becws_1
SELECT dyddiad ,  COUNT (DISTINCT id_cwsmer) FROM derbynebau GROUP BY dyddiad	becws_1
SELECT DISTINCT T4.enw_cyntaf ,  T4.cyfenw FROM nwyddau AS T1 JOIN eitemau AS T2 ON T1.id  =  T2.eitem JOIN derbynebau AS T3 ON T2.derbynneb  =  T3.rhif_derbynneb JOIN cwsmeriaid AS T4 ON T3.id_cwsmer  =  T4.id WHERE T1.blas  =  "Afal" AND T1.bwyd  =  "Tarten"	becws_1
SELECT DISTINCT T4.enw_cyntaf ,  T4.cyfenw FROM nwyddau AS T1 JOIN eitemau AS T2 ON T1.id  =  T2.eitem JOIN derbynebau AS T3 ON T2.derbynneb  =  T3.rhif_derbynneb JOIN cwsmeriaid AS T4 ON T3.id_cwsmer  =  T4.id WHERE T1.blas  =  "Afal" AND T1.bwyd  =  "Tarten"	becws_1
SELECT id FROM nwyddau WHERE bwyd  =  "Cwci" AND pris  <  (SELECT min(pris) FROM nwyddau WHERE bwyd  =  'Croissant')	becws_1
SELECT id FROM nwyddau WHERE bwyd  =  "Cwci" AND pris  <  (SELECT min(pris) FROM nwyddau WHERE bwyd  =  'Croissant')	becws_1
SELECT id FROM nwyddau WHERE bwyd  =  "Cacen" AND pris  >=  (SELECT avg(pris) FROM nwyddau WHERE bwyd  =  "Tarten")	becws_1
SELECT id FROM nwyddau WHERE bwyd  =  "Cacen" AND pris  >=  (SELECT avg(pris) FROM nwyddau WHERE bwyd  =  "Tarten")	becws_1
SELECT id FROM nwyddau WHERE pris  >  (SELECT avg(pris) FROM nwyddau)	becws_1
SELECT id FROM nwyddau WHERE pris  >  (SELECT avg(pris) FROM nwyddau)	becws_1
SELECT id ,  blas ,  bwyd FROM nwyddau ORDER BY pris	becws_1
SELECT id ,  blas ,  bwyd FROM nwyddau ORDER BY pris	becws_1
SELECT id ,  blas FROM nwyddau WHERE bwyd  =  "Cacen" ORDER BY blas	becws_1
SELECT id ,  blas FROM nwyddau WHERE bwyd  =  "Cacen" ORDER BY blas	becws_1
SELECT DISTINCT T1.eitem FROM eitemau AS T1 JOIN nwyddau AS T2 ON T1.eitem  =  T2.id WHERE T2.blas  =  "Siocled" GROUP BY eitem HAVING count(*)  <=  10	becws_1
SELECT DISTINCT T1.eitem FROM eitemau AS T1 JOIN nwyddau AS T2 ON T1.eitem  =  T2.id WHERE T2.blas  =  "Siocled" GROUP BY eitem HAVING count(*)  <=  10	becws_1
SELECT DISTINCT blas FROM nwyddau WHERE bwyd  =  "Cacen" EXCEPT SELECT DISTINCT blas FROM nwyddau WHERE bwyd  =  "Tarten"	becws_1
SELECT DISTINCT blas FROM nwyddau WHERE bwyd  =  "Cacen" EXCEPT SELECT DISTINCT blas FROM nwyddau WHERE bwyd  =  "Tarten"	becws_1
SELECT eitem FROM eitemau GROUP BY eitem ORDER BY COUNT (*) DESC LIMIT 3	becws_1
SELECT eitem FROM eitemau GROUP BY eitem ORDER BY COUNT (*) DESC LIMIT 3	becws_1
SELECT T3.id_cwsmer FROM nwyddau AS T1 JOIN eitemau AS T2 ON T1.id  =  T2.eitem JOIN derbynebau AS T3 ON T2.derbynneb  =  T3.rhif_derbynneb GROUP BY T3.id_cwsmer HAVING sum(T1.pris)  >  150	becws_1
SELECT T3.id_cwsmer FROM nwyddau AS T1 JOIN eitemau AS T2 ON T1.id  =  T2.eitem JOIN derbynebau AS T3 ON T2.derbynneb  =  T3.rhif_derbynneb GROUP BY T3.id_cwsmer HAVING sum(T1.pris)  >  150	becws_1
SELECT T3.id_cwsmer FROM nwyddau AS T1 JOIN eitemau AS T2 ON T1.id  =  T2.eitem JOIN derbynebau AS T3 ON T2.derbynneb  =  T3.rhif_derbynneb GROUP BY T3.id_cwsmer HAVING avg(T1.pris)  >  5	becws_1
SELECT T3.id_cwsmer FROM nwyddau AS T1 JOIN eitemau AS T2 ON T1.id  =  T2.eitem JOIN derbynebau AS T3 ON T2.derbynneb  =  T3.rhif_derbynneb GROUP BY T3.id_cwsmer HAVING avg(T1.pris)  >  5	becws_1
SELECT T3.dyddiad FROM nwyddau AS T1 JOIN eitemau AS T2 ON T1.id  =  T2.eitem JOIN derbynebau AS T3 ON T2.derbynneb  =  T3.rhif_derbynneb GROUP BY T3.dyddiad HAVING sum(T1.pris)  >  100	becws_1
SELECT T3.dyddiad FROM nwyddau AS T1 JOIN eitemau AS T2 ON T1.id  =  T2.eitem JOIN derbynebau AS T3 ON T2.derbynneb  =  T3.rhif_derbynneb GROUP BY T3.dyddiad HAVING sum(T1.pris)  >  100	becws_1
SELECT count(*) FROM gyrrwr	rasio_ceir
SELECT count(*) FROM gyrrwr	rasio_ceir
SELECT gwneuthuriad ,  count(*) FROM gyrrwr WHERE pwyntiau  >  150 GROUP BY gwneuthuriad	rasio_ceir
SELECT gwneuthuriad ,  count(*) FROM gyrrwr WHERE pwyntiau  >  150 GROUP BY gwneuthuriad	rasio_ceir
SELECT avg(oedran) ,  gwneuthuriad FROM gyrrwr GROUP BY gwneuthuriad	rasio_ceir
SELECT avg(oedran) ,  gwneuthuriad FROM gyrrwr GROUP BY gwneuthuriad	rasio_ceir
SELECT avg(lapiau) FROM gyrrwr WHERE oedran  <  20	rasio_ceir
SELECT avg(lapiau) FROM gyrrwr WHERE oedran  <  20	rasio_ceir
SELECT rheolwr ,  noddwr FROM tim ORDER BY perchennog_car	rasio_ceir
SELECT rheolwr ,  noddwr FROM tim ORDER BY perchennog_car	rasio_ceir
SELECT gwneuthuriad FROM tim GROUP BY tim HAVING count(*)  >  1	rasio_ceir
SELECT gwneuthuriad FROM tim GROUP BY tim HAVING count(*)  >  1	rasio_ceir
SELECT gwneuthuriad FROM tim WHERE perchennog_car  =  "Buddy Arrington"	rasio_ceir
SELECT gwneuthuriad FROM tim WHERE perchennog_car  =  "Buddy Arrington"	rasio_ceir
SELECT max(pwyntiau) ,  min(pwyntiau) FROM gyrrwr	rasio_ceir
SELECT max(pwyntiau) ,  min(pwyntiau) FROM gyrrwr	rasio_ceir
SELECT count(*) FROM gyrrwr WHERE pwyntiau  <  150	rasio_ceir
SELECT count(*) FROM gyrrwr WHERE pwyntiau  <  150	rasio_ceir
SELECT gyrrwr FROM gyrrwr ORDER BY oedran ASC	rasio_ceir
SELECT gyrrwr FROM gyrrwr ORDER BY oedran ASC	rasio_ceir
SELECT gyrrwr FROM gyrrwr ORDER BY pwyntiau DESC	rasio_ceir
SELECT gyrrwr FROM gyrrwr ORDER BY pwyntiau DESC	rasio_ceir
SELECT T2.gyrrwr ,  T1.gwlad FROM gwlad AS T1 JOIN gyrrwr AS T2 ON T1.id_gwlad  =  T2.gwlad	rasio_ceir
SELECT T2.gyrrwr ,  T1.gwlad FROM gwlad AS T1 JOIN gyrrwr AS T2 ON T1.id_gwlad  =  T2.gwlad	rasio_ceir
SELECT max(T2.pwyntiau) FROM gwlad AS T1 JOIN gyrrwr AS T2 ON T1.id_gwlad  =  T2.gwlad WHERE T1.prifddinas  =  "Dulyn"	rasio_ceir
SELECT max(T2.pwyntiau) FROM gwlad AS T1 JOIN gyrrwr AS T2 ON T1.id_gwlad  =  T2.gwlad WHERE T1.prifddinas  =  "Dulyn"	rasio_ceir
SELECT avg(T2.oedran) FROM gwlad AS T1 JOIN gyrrwr AS T2 ON T1.id_gwlad  =  T2.gwlad WHERE T1.iaith_frodorol_swyddogol  =  "Saesneg"	rasio_ceir
SELECT avg(T2.oedran) FROM gwlad AS T1 JOIN gyrrwr AS T2 ON T1.id_gwlad  =  T2.gwlad WHERE T1.iaith_frodorol_swyddogol  =  "Saesneg"	rasio_ceir
SELECT T1.gwlad FROM gwlad AS T1 JOIN gyrrwr AS T2 ON T1.id_gwlad  =  T2.gwlad WHERE T2.pwyntiau  >  150	rasio_ceir
SELECT T1.gwlad FROM gwlad AS T1 JOIN gyrrwr AS T2 ON T1.id_gwlad  =  T2.gwlad WHERE T2.pwyntiau  >  150	rasio_ceir
SELECT T1.prifddinas FROM gwlad AS T1 JOIN gyrrwr AS T2 ON T1.id_gwlad  =  T2.gwlad ORDER BY T2.pwyntiau DESC LIMIT 1	rasio_ceir
SELECT T1.prifddinas FROM gwlad AS T1 JOIN gyrrwr AS T2 ON T1.id_gwlad  =  T2.gwlad ORDER BY T2.pwyntiau DESC LIMIT 1	rasio_ceir
SELECT gwneuthuriad ,  COUNT(*) FROM gyrrwr GROUP BY gwneuthuriad	rasio_ceir
SELECT gwneuthuriad ,  COUNT(*) FROM gyrrwr GROUP BY gwneuthuriad	rasio_ceir
SELECT gwneuthuriad FROM gyrrwr GROUP BY gwneuthuriad ORDER BY COUNT(*) DESC LIMIT 1	rasio_ceir
SELECT gwneuthuriad FROM gyrrwr GROUP BY gwneuthuriad ORDER BY COUNT(*) DESC LIMIT 1	rasio_ceir
SELECT gwneuthuriad FROM gyrrwr GROUP BY gwneuthuriad HAVING COUNT(*)  >=  3	rasio_ceir
SELECT gwneuthuriad FROM gyrrwr GROUP BY gwneuthuriad HAVING COUNT(*)  >=  3	rasio_ceir
SELECT tim FROM tim WHERE id_tim NOT IN (SELECT id_tim FROM gyrrwr_tim)	rasio_ceir
SELECT tim FROM tim WHERE id_tim NOT IN (SELECT id_tim FROM gyrrwr_tim)	rasio_ceir
SELECT t2.gwlad FROM gyrrwr AS t1 JOIN gwlad AS t2 ON t1.gwlad  =  t2.id_gwlad WHERE t1.gwneuthuriad  =  "Dodge" INTERSECT SELECT t2.gwlad FROM gyrrwr AS t1 JOIN gwlad AS t2 ON t1.gwlad  =  t2.id_gwlad WHERE t1.gwneuthuriad  =  "Chevrolet"	rasio_ceir
SELECT t2.gwlad FROM gyrrwr AS t1 JOIN gwlad AS t2 ON t1.gwlad  =  t2.id_gwlad WHERE t1.gwneuthuriad  =  "Dodge" INTERSECT SELECT t2.gwlad FROM gyrrwr AS t1 JOIN gwlad AS t2 ON t1.gwlad  =  t2.id_gwlad WHERE t1.gwneuthuriad  =  "Chevrolet"	rasio_ceir
SELECT sum(pwyntiau) ,  avg(pwyntiau) FROM gyrrwr	rasio_ceir
SELECT sum(pwyntiau) ,  avg(pwyntiau) FROM gyrrwr	rasio_ceir
SELECT gwlad FROM gwlad WHERE id_gwlad NOT IN (SELECT gwlad FROM gyrrwr)	rasio_ceir
SELECT gwlad FROM gwlad WHERE id_gwlad NOT IN (SELECT gwlad FROM gyrrwr)	rasio_ceir
SELECT t1.rheolwr ,  t1.noddwr FROM tim AS t1 JOIN gyrrwr_tim AS t2 ON t1.id_tim  =  t2.id_tim GROUP BY t2.id_tim ORDER BY count(*) DESC LIMIT 1	rasio_ceir
SELECT t1.rheolwr ,  t1.noddwr FROM tim AS t1 JOIN gyrrwr_tim AS t2 ON t1.id_tim  =  t2.id_tim GROUP BY t2.id_tim ORDER BY count(*) DESC LIMIT 1	rasio_ceir
SELECT t1.rheolwr ,  t1.perchennog_car FROM tim AS t1 JOIN gyrrwr_tim AS t2 ON t1.id_tim  =  t2.id_tim GROUP BY t2.id_tim HAVING count(*)  >=  2	rasio_ceir
SELECT t1.rheolwr ,  t1.perchennog_car FROM tim AS t1 JOIN gyrrwr_tim AS t2 ON t1.id_tim  =  t2.id_tim GROUP BY t2.id_tim HAVING count(*)  >=  2	rasio_ceir
SELECT count(*) FROM sefydliad	chwaraeon_sefydliad
SELECT count(*) FROM sefydliad	chwaraeon_sefydliad
SELECT enw FROM sefydliad ORDER BY enw ASC	chwaraeon_sefydliad
SELECT enw FROM sefydliad ORDER BY enw ASC	chwaraeon_sefydliad
SELECT enw FROM sefydliad ORDER BY sefydlwyd ASC	chwaraeon_sefydliad
SELECT enw FROM sefydliad ORDER BY sefydlwyd ASC	chwaraeon_sefydliad
SELECT dinas ,  talaith FROM sefydliad	chwaraeon_sefydliad
SELECT dinas ,  talaith FROM sefydliad	chwaraeon_sefydliad
SELECT max(cofrestriad) ,  min(cofrestriad) FROM sefydliad	chwaraeon_sefydliad
SELECT max(cofrestriad) ,  min(cofrestriad) FROM sefydliad	chwaraeon_sefydliad
SELECT cysylltiad FROM sefydliad WHERE dinas != "Vancouver"	chwaraeon_sefydliad
SELECT cysylltiad FROM sefydliad WHERE dinas != "Vancouver"	chwaraeon_sefydliad
SELECT stadiwm FROM sefydliad ORDER BY capasiti DESC	chwaraeon_sefydliad
SELECT stadiwm FROM sefydliad ORDER BY capasiti DESC	chwaraeon_sefydliad
SELECT stadiwm FROM sefydliad ORDER BY cofrestriad DESC LIMIT 1	chwaraeon_sefydliad
SELECT stadiwm FROM sefydliad ORDER BY cofrestriad DESC LIMIT 1	chwaraeon_sefydliad
SELECT T2.enw ,  T1.llysenw FROM pencampwriaeth AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad  =  T2.id_sefydliad	chwaraeon_sefydliad
SELECT T2.enw ,  T1.llysenw FROM pencampwriaeth AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad  =  T2.id_sefydliad	chwaraeon_sefydliad
SELECT T1.llysenw FROM pencampwriaeth AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad  =  T2.id_sefydliad ORDER BY T2.cofrestriad ASC LIMIT 1	chwaraeon_sefydliad
SELECT T1.llysenw FROM pencampwriaeth AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad  =  T2.id_sefydliad ORDER BY T2.cofrestriad ASC LIMIT 1	chwaraeon_sefydliad
SELECT T2.enw FROM pencampwriaeth AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad  =  T2.id_sefydliad ORDER BY T1.nifer_pencampwriaethau DESC	chwaraeon_sefydliad
SELECT T2.enw FROM pencampwriaeth AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad  =  T2.id_sefydliad ORDER BY T1.nifer_pencampwriaethau DESC	chwaraeon_sefydliad
SELECT T2.enw FROM pencampwriaeth AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad  =  T2.id_sefydliad WHERE T1.nifer_pencampwriaethau  >=  1	chwaraeon_sefydliad
SELECT T2.enw FROM pencampwriaeth AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad  =  T2.id_sefydliad WHERE T1.nifer_pencampwriaethau  >=  1	chwaraeon_sefydliad
SELECT sum(T1.nifer_pencampwriaethau) FROM pencampwriaeth AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad  =  T2.id_sefydliad WHERE T2.cysylltiad  =  "Cyhoeddus"	chwaraeon_sefydliad
SELECT sum(T1.nifer_pencampwriaethau) FROM pencampwriaeth AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad  =  T2.id_sefydliad WHERE T2.cysylltiad  =  "Cyhoeddus"	chwaraeon_sefydliad
SELECT cysylltiad ,  COUNT(*) FROM sefydliad GROUP BY cysylltiad	chwaraeon_sefydliad
SELECT cysylltiad ,  COUNT(*) FROM sefydliad GROUP BY cysylltiad	chwaraeon_sefydliad
SELECT cysylltiad FROM sefydliad GROUP BY cysylltiad ORDER BY COUNT(*) DESC LIMIT 1	chwaraeon_sefydliad
SELECT cysylltiad FROM sefydliad GROUP BY cysylltiad ORDER BY COUNT(*) DESC LIMIT 1	chwaraeon_sefydliad
SELECT sefydlwyd ,  COUNT(*) FROM sefydliad GROUP BY sefydlwyd HAVING COUNT(*)  >  1	chwaraeon_sefydliad
SELECT sefydlwyd ,  COUNT(*) FROM sefydliad GROUP BY sefydlwyd HAVING COUNT(*)  >  1	chwaraeon_sefydliad
SELECT T1.llysenw FROM pencampwriaeth AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad  =  T2.id_sefydliad ORDER BY T2.capasiti DESC	chwaraeon_sefydliad
SELECT T1.llysenw FROM pencampwriaeth AS T1 JOIN sefydliad AS T2 ON T1.id_sefydliad  =  T2.id_sefydliad ORDER BY T2.capasiti DESC	chwaraeon_sefydliad
select sum(cofrestriad) from sefydliad where dinas  =  "vancouver" or dinas  =  "calgary"	chwaraeon_sefydliad
select sum(cofrestriad) from sefydliad where dinas  =  "vancouver" or dinas  =  "calgary"	chwaraeon_sefydliad
SELECT talaith FROM sefydliad WHERE sefydlwyd  <  1920 INTERSECT SELECT talaith FROM sefydliad WHERE sefydlwyd  >  1950	chwaraeon_sefydliad
SELECT talaith FROM sefydliad WHERE sefydlwyd  <  1920 INTERSECT SELECT talaith FROM sefydliad WHERE sefydlwyd  >  1950	chwaraeon_sefydliad
SELECT count(DISTINCT talaith) FROM sefydliad	chwaraeon_sefydliad
SELECT count(DISTINCT talaith) FROM sefydliad	chwaraeon_sefydliad
SELECT * FROM warysau	warws_1
SELECT * FROM warysau	warws_1
SELECT DISTINCT T1.cynnwys FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE lleoliad  =  'Efrog Newydd'	warws_1
SELECT DISTINCT T1.cynnwys FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE lleoliad  =  'Efrog Newydd'	warws_1
SELECT cynnwys FROM bocsys WHERE gwerth  >  150	warws_1
SELECT cynnwys FROM bocsys WHERE gwerth  >  150	warws_1
SELECT warws ,  avg(gwerth) FROM bocsys GROUP BY warws	warws_1
SELECT warws ,  avg(gwerth) FROM bocsys GROUP BY warws	warws_1
SELECT avg(gwerth) ,  sum(gwerth) FROM bocsys	warws_1
SELECT avg(gwerth) ,  sum(gwerth) FROM bocsys	warws_1
SELECT avg(capasiti) ,  sum(capasiti) FROM warysau	warws_1
SELECT avg(capasiti) ,  sum(capasiti) FROM warysau	warws_1
SELECT avg(gwerth) ,  max(gwerth) ,  cynnwys FROM bocsys GROUP BY cynnwys	warws_1
SELECT avg(gwerth) ,  max(gwerth) ,  cynnwys FROM bocsys GROUP BY cynnwys	warws_1
SELECT cynnwys FROM bocsys ORDER BY gwerth DESC LIMIT 1	warws_1
SELECT cynnwys FROM bocsys ORDER BY gwerth DESC LIMIT 1	warws_1
SELECT avg(gwerth) FROM bocsys	warws_1
SELECT avg(gwerth) FROM bocsys	warws_1
SELECT DISTINCT cynnwys FROM bocsys	warws_1
SELECT DISTINCT cynnwys FROM bocsys	warws_1
SELECT count(DISTINCT cynnwys) FROM bocsys	warws_1
SELECT count(DISTINCT cynnwys) FROM bocsys	warws_1
SELECT count(DISTINCT lleoliad) FROM warysau	warws_1
SELECT count(DISTINCT lleoliad) FROM warysau	warws_1
SELECT T1.cod FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T2.lleoliad  =  'Chicago' OR T2.lleoliad  =  'Efrog Newydd'	warws_1
SELECT T1.cod FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T2.lleoliad  =  'Chicago' OR T2.lleoliad  =  'Efrog Newydd'	warws_1
SELECT sum(T1.gwerth) FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T2.lleoliad  =  'Chicago' OR T2.lleoliad  =  'Efrog Newydd'	warws_1
SELECT sum(T1.gwerth) FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T2.lleoliad  =  'Chicago' OR T2.lleoliad  =  'Efrog Newydd'	warws_1
SELECT T1.cynnwys FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T2.lleoliad  =  'Chicago' INTERSECT SELECT T1.cynnwys FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T2.lleoliad  =  'Efrog Newydd'	warws_1
SELECT T1.cynnwys FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T2.lleoliad  =  'Chicago' INTERSECT SELECT T1.cynnwys FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T2.lleoliad  =  'Efrog Newydd'	warws_1
SELECT cynnwys FROM bocsys EXCEPT SELECT T1.cynnwys FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T2.lleoliad  =  'Efrog Newydd'	warws_1
SELECT cynnwys FROM bocsys EXCEPT SELECT T1.cynnwys FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T2.lleoliad  =  'Efrog Newydd'	warws_1
SELECT T2.lleoliad FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T1.cynnwys  =  'Cerrig' EXCEPT SELECT T2.lleoliad FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T1.cynnwys  =  'Siswrn'	warws_1
SELECT T2.lleoliad FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T1.cynnwys  =  'Cerrig' EXCEPT SELECT T2.lleoliad FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T1.cynnwys  =  'Siswrn'	warws_1
SELECT DISTINCT warws FROM bocsys WHERE cynnwys  =  'Cerrig' OR cynnwys  =  'Siswrn'	warws_1
SELECT DISTINCT warws FROM bocsys WHERE cynnwys  =  'Cerrig' OR cynnwys  =  'Siswrn'	warws_1
SELECT T2.lleoliad FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T1.cynnwys  =  'Cerrig' INTERSECT SELECT T2.lleoliad FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T1.cynnwys  =  'Siswrn'	warws_1
SELECT T2.lleoliad FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T1.cynnwys  =  'Cerrig' INTERSECT SELECT T2.lleoliad FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T1.cynnwys  =  'Siswrn'	warws_1
SELECT cod ,  cynnwys FROM bocsys ORDER BY gwerth	warws_1
SELECT cod ,  cynnwys FROM bocsys ORDER BY gwerth	warws_1
SELECT cod ,  cynnwys FROM bocsys ORDER BY gwerth LIMIT 1	warws_1
SELECT cod ,  cynnwys FROM bocsys ORDER BY gwerth LIMIT 1	warws_1
SELECT DISTINCT cynnwys FROM bocsys WHERE gwerth  >  (SELECT avg(gwerth) FROM bocsys)	warws_1
SELECT DISTINCT cynnwys FROM bocsys WHERE gwerth  >  (SELECT avg(gwerth) FROM bocsys)	warws_1
SELECT DISTINCT cynnwys FROM bocsys ORDER BY cynnwys	warws_1
SELECT DISTINCT cynnwys FROM bocsys ORDER BY cynnwys	warws_1
SELECT cod FROM bocsys WHERE gwerth  >  (SELECT min(gwerth) FROM bocsys WHERE cynnwys  =  'Cerrig')	warws_1
SELECT cod FROM bocsys WHERE gwerth  >  (SELECT min(gwerth) FROM bocsys WHERE cynnwys  =  'Cerrig')	warws_1
SELECT cod ,  cynnwys FROM bocsys WHERE gwerth  >  (SELECT max(gwerth) FROM bocsys WHERE cynnwys  =  'Siswrn')	warws_1
SELECT cod ,  cynnwys FROM bocsys WHERE gwerth  >  (SELECT max(gwerth) FROM bocsys WHERE cynnwys  =  'Siswrn')	warws_1
SELECT sum(T1.gwerth) FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod ORDER BY T2.capasiti DESC LIMIT 1	warws_1
SELECT sum(T1.gwerth) FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod ORDER BY T2.capasiti DESC LIMIT 1	warws_1
SELECT warws ,  avg(gwerth) FROM bocsys GROUP BY warws HAVING avg(gwerth)  >  150	warws_1
SELECT warws ,  avg(gwerth) FROM bocsys GROUP BY warws HAVING avg(gwerth)  >  150	warws_1
SELECT sum(gwerth) ,  count(*) ,  cynnwys FROM bocsys GROUP BY cynnwys	warws_1
SELECT sum(gwerth) ,  count(*) ,  cynnwys FROM bocsys GROUP BY cynnwys	warws_1
SELECT sum(capasiti) ,  avg(capasiti) ,  max(capasiti) ,  lleoliad FROM warysau GROUP BY lleoliad	warws_1
SELECT sum(capasiti) ,  avg(capasiti) ,  max(capasiti) ,  lleoliad FROM warysau GROUP BY lleoliad	warws_1
SELECT sum(capasiti) FROM warysau	warws_1
SELECT sum(capasiti) FROM warysau	warws_1
SELECT max(T1.gwerth) ,  T2.lleoliad FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod GROUP BY T2.lleoliad	warws_1
SELECT max(T1.gwerth) ,  T2.lleoliad FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod GROUP BY T2.lleoliad	warws_1
SELECT warws ,  count(*) FROM bocsys GROUP BY warws	warws_1
select warws ,  count(*) from bocsys group by warws	warws_1
SELECT count(DISTINCT lleoliad) FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T1.cynnwys  =  'Cerrig'	warws_1
SELECT count(DISTINCT lleoliad) FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T1.cynnwys  =  'Cerrig'	warws_1
SELECT T1.cod ,  T2.lleoliad FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod	warws_1
SELECT T1.cod ,  T2.lleoliad FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod	warws_1
SELECT T1.cod FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T2.lleoliad  =  'Chicago'	warws_1
SELECT T1.cod FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T2.lleoliad  =  'Chicago'	warws_1
SELECT count(*) ,  warws FROM bocsys GROUP BY warws	warws_1
SELECT count(*) ,  warws FROM bocsys GROUP BY warws	warws_1
SELECT count(DISTINCT cynnwys) ,  warws FROM bocsys GROUP BY warws	warws_1
SELECT count(DISTINCT cynnwys) ,  warws FROM bocsys GROUP BY warws	warws_1
SELECT T2.cod FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod GROUP BY T2.cod HAVING count(*)  >  T2.capasiti	warws_1
SELECT T2.cod FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod GROUP BY T2.cod HAVING count(*)  >  T2.capasiti	warws_1
SELECT sum(T1.gwerth) FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T2.lleoliad != 'Chicago'	warws_1
SELECT sum(T1.gwerth) FROM bocsys AS T1 JOIN warysau AS T2 ON T1.warws  =  T2.cod WHERE T2.lleoliad != 'Chicago'	warws_1
SELECT enw_prifysgol ,  dinas ,  talaith FROM prifysgol ORDER BY enw_prifysgol	safle_prifysgol
SELECT enw_prifysgol ,  dinas ,  talaith FROM prifysgol ORDER BY enw_prifysgol	safle_prifysgol
SELECT count(*) FROM prifysgol WHERE talaith  =  'Illinois' OR talaith  =  'Ohio'	safle_prifysgol
SELECT count(*) FROM prifysgol WHERE talaith  =  'Illinois' OR talaith  =  'Ohio'	safle_prifysgol
SELECT max(cofrestriad) ,  avg(cofrestriad) ,  min(cofrestriad) FROM prifysgol	safle_prifysgol
SELECT max(cofrestriad) ,  avg(cofrestriad) ,  min(cofrestriad) FROM prifysgol	safle_prifysgol
SELECT enw_tim FROM prifysgol WHERE cofrestriad  >  (SELECT avg(cofrestriad) FROM prifysgol)	safle_prifysgol
select enw_tim from prifysgol where cofrestriad  >  (select avg(cofrestriad) from prifysgol)	safle_prifysgol
SELECT DISTINCT cynhadledd_gartref FROM prifysgol	safle_prifysgol
SELECT DISTINCT cynhadledd_gartref FROM prifysgol	safle_prifysgol
SELECT cynhadledd_gartref ,  count(*) FROM prifysgol GROUP BY cynhadledd_gartref	safle_prifysgol
SELECT cynhadledd_gartref ,  count(*) FROM prifysgol GROUP BY cynhadledd_gartref	safle_prifysgol
SELECT talaith FROM prifysgol GROUP BY talaith ORDER BY count(*) DESC LIMIT 1	safle_prifysgol
SELECT talaith FROM prifysgol GROUP BY talaith ORDER BY count(*) DESC LIMIT 1	safle_prifysgol
SELECT cynhadledd_gartref FROM prifysgol GROUP BY cynhadledd_gartref HAVING avg(cofrestriad)  >  2000	safle_prifysgol
SELECT cynhadledd_gartref FROM prifysgol GROUP BY cynhadledd_gartref HAVING avg(cofrestriad)  >  2000	safle_prifysgol
SELECT cynhadledd_gartref FROM prifysgol GROUP BY cynhadledd_gartref ORDER BY sum(cofrestriad) LIMIT 1	safle_prifysgol
SELECT cynhadledd_gartref FROM prifysgol GROUP BY cynhadledd_gartref ORDER BY sum(cofrestriad) LIMIT 1	safle_prifysgol
SELECT enw_prif_bwnc ,  cod_prif_bwnc FROM prif_bwnc ORDER BY cod_prif_bwnc	safle_prifysgol
SELECT enw_prif_bwnc ,  cod_prif_bwnc FROM prif_bwnc ORDER BY cod_prif_bwnc	safle_prifysgol
SELECT T1.safle ,  T3.enw_prif_bwnc FROM safle_prif_bwnc AS T1 JOIN prifysgol AS T2 JOIN prif_bwnc AS T3 ON T1.id_prifysgol  =  T2.id_prifysgol AND T1.id_prif_bwnc  =  T3.id_prif_bwnc WHERE T2.enw_prifysgol  =  'Augustana College'	safle_prifysgol
SELECT T1.safle ,  T3.enw_prif_bwnc FROM safle_prif_bwnc AS T1 JOIN prifysgol AS T2 JOIN prif_bwnc AS T3 ON T1.id_prifysgol  =  T2.id_prifysgol AND T1.id_prif_bwnc  =  T3.id_prif_bwnc WHERE T2.enw_prifysgol  =  'Augustana College'	safle_prifysgol
SELECT T2.enw_prifysgol ,  T2.dinas ,  T2.talaith FROM safle_prif_bwnc AS T1 JOIN prifysgol AS T2 JOIN prif_bwnc AS T3 ON T1.id_prifysgol  =  T2.id_prifysgol AND T1.id_prif_bwnc  =  T3.id_prif_bwnc WHERE T1.safle  =  1 AND T3.enw_prif_bwnc  =  'Cyfrifeg'	safle_prifysgol
SELECT T2.enw_prifysgol ,  T2.dinas ,  T2.talaith FROM safle_prif_bwnc AS T1 JOIN prifysgol AS T2 JOIN prif_bwnc AS T3 ON T1.id_prifysgol  =  T2.id_prifysgol AND T1.id_prif_bwnc  =  T3.id_prif_bwnc WHERE T1.safle  =  1 AND T3.enw_prif_bwnc  =  'Cyfrifeg'	safle_prifysgol
SELECT T2.enw_prifysgol FROM safle_prif_bwnc AS T1 JOIN prifysgol AS T2 ON T1.id_prifysgol  =  T2.id_prifysgol WHERE T1.safle  =  1 GROUP BY T2.enw_prifysgol ORDER BY count(*) DESC LIMIT 1	safle_prifysgol
SELECT T2.enw_prifysgol FROM safle_prif_bwnc AS T1 JOIN prifysgol AS T2 ON T1.id_prifysgol  =  T2.id_prifysgol WHERE T1.safle  =  1 GROUP BY T2.enw_prifysgol ORDER BY count(*) DESC LIMIT 1	safle_prifysgol
SELECT enw_prifysgol FROM prifysgol EXCEPT SELECT T2.enw_prifysgol FROM safle_prif_bwnc AS T1 JOIN prifysgol AS T2 ON T1.id_prifysgol  =  T2.id_prifysgol WHERE T1.safle  =  1	safle_prifysgol
SELECT enw_prifysgol FROM prifysgol EXCEPT SELECT T2.enw_prifysgol FROM safle_prif_bwnc AS T1 JOIN prifysgol AS T2 ON T1.id_prifysgol  =  T2.id_prifysgol WHERE T1.safle  =  1	safle_prifysgol
SELECT T2.enw_prifysgol FROM safle_prif_bwnc AS T1 JOIN prifysgol AS T2 JOIN prif_bwnc AS T3 ON T1.id_prifysgol  =  T2.id_prifysgol AND T1.id_prif_bwnc  =  T3.id_prif_bwnc WHERE T3.enw_prif_bwnc  =  'Cyfrifeg' INTERSECT SELECT T2.enw_prifysgol FROM safle_prif_bwnc AS T1 JOIN prifysgol AS T2 JOIN prif_bwnc AS T3 ON T1.id_prifysgol  =  T2.id_prifysgol AND T1.id_prif_bwnc  =  T3.id_prif_bwnc WHERE T3.enw_prif_bwnc  =  'Addysg Drefol'	safle_prifysgol
SELECT T2.enw_prifysgol FROM safle_prif_bwnc AS T1 JOIN prifysgol AS T2 JOIN prif_bwnc AS T3 ON T1.id_prifysgol  =  T2.id_prifysgol AND T1.id_prif_bwnc  =  T3.id_prif_bwnc WHERE T3.enw_prif_bwnc  =  'Cyfrifeg' INTERSECT SELECT T2.enw_prifysgol FROM safle_prif_bwnc AS T1 JOIN prifysgol AS T2 JOIN prif_bwnc AS T3 ON T1.id_prifysgol  =  T2.id_prifysgol AND T1.id_prif_bwnc  =  T3.id_prif_bwnc WHERE T3.enw_prif_bwnc  =  'Addysg Drefol'	safle_prifysgol
SELECT T1.enw_prifysgol ,  T2.safle FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol  =  T2.id_prifysgol WHERE T1.talaith  =  'Wisconsin'	safle_prifysgol
SELECT T1.enw_prifysgol ,  T2.safle FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol  =  T2.id_prifysgol WHERE T1.talaith  =  'Wisconsin'	safle_prifysgol
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol  =  T2.id_prifysgol ORDER BY T2.pwynt_ymchwil DESC LIMIT 1	safle_prifysgol
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol  =  T2.id_prifysgol ORDER BY T2.pwynt_ymchwil DESC LIMIT 1	safle_prifysgol
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol  =  T2.id_prifysgol ORDER BY T2.pwynt_enw_da	safle_prifysgol
SELECT T1.enw_prifysgol FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol  =  T2.id_prifysgol ORDER BY T2.pwynt_enw_da	safle_prifysgol
SELECT T2.enw_prifysgol FROM safle_prif_bwnc AS T1 JOIN prifysgol AS T2 JOIN prif_bwnc AS T3 ON T1.id_prifysgol  =  T2.id_prifysgol AND T1.id_prif_bwnc  =  T3.id_prif_bwnc WHERE T1.safle  <=  3 AND T3.enw_prif_bwnc  =  "Cyfrifeg"	safle_prifysgol
SELECT T2.enw_prifysgol FROM safle_prif_bwnc AS T1 JOIN prifysgol AS T2 JOIN prif_bwnc AS T3 ON T1.id_prifysgol  =  T2.id_prifysgol AND T1.id_prif_bwnc  =  T3.id_prif_bwnc WHERE T1.safle  <=  3 AND T3.enw_prif_bwnc  =  "Cyfrifeg"	safle_prifysgol
SELECT sum(cofrestriad) FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol  =  T2.id_prifysgol WHERE T2.safle  >=  5	safle_prifysgol
SELECT sum(cofrestriad) FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol  =  T2.id_prifysgol WHERE T2.safle  >=  5	safle_prifysgol
SELECT T1.enw_prifysgol ,  T2.pwynt_dyfynnu FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol  =  T2.id_prifysgol ORDER BY T2.pwynt_enw_da DESC LIMIT 3	safle_prifysgol
SELECT T1.enw_prifysgol ,  T2.pwynt_dyfynnu FROM prifysgol AS T1 JOIN safle_cyffredinol AS T2 ON T1.id_prifysgol  =  T2.id_prifysgol ORDER BY T2.pwynt_enw_da DESC LIMIT 3	safle_prifysgol
SELECT talaith FROM prifysgol WHERE cofrestriad  <  3000 GROUP BY talaith HAVING count(*)  >  2	safle_prifysgol
SELECT talaith FROM prifysgol WHERE cofrestriad  <  3000 GROUP BY talaith HAVING count(*)  >  2	safle_prifysgol
SELECT teitl FROM ffilmiau WHERE gradd  =  'null'	ffilm_2
SELECT teitl FROM ffilmiau WHERE gradd  =  'null'	ffilm_2
SELECT teitl FROM ffilmiau WHERE gradd  =  'G'	ffilm_2
SELECT teitl FROM ffilmiau WHERE gradd  =  'G'	ffilm_2
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod  =  T2.ffilm WHERE T2.enw  =  'Odeon'	ffilm_2
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod  =  T2.ffilm WHERE T2.enw  =  'Odeon'	ffilm_2
SELECT T1.teitl ,  T2.enw FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod  =  T2.ffilm	ffilm_2
SELECT T1.teitl ,  T2.enw FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod  =  T2.ffilm	ffilm_2
SELECT count(*) FROM ffilmiau WHERE gradd  =  'G'	ffilm_2
SELECT count(*) FROM ffilmiau WHERE gradd  =  'G'	ffilm_2
SELECT count(*) FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod  =  T2.ffilm	ffilm_2
SELECT count(*) FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod  =  T2.ffilm	ffilm_2
SELECT count(DISTINCT T1.cod) FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod  =  T2.ffilm	ffilm_2
SELECT count(DISTINCT T1.cod) FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod  =  T2.ffilm	ffilm_2
SELECT count(DISTINCT enw) FROM sinemau	ffilm_2
SELECT count(DISTINCT enw) FROM sinemau	ffilm_2
SELECT gradd FROM ffilmiau WHERE teitl LIKE '%Dinesydd%'	ffilm_2
SELECT gradd FROM ffilmiau WHERE teitl LIKE '%Dinesydd%'	ffilm_2
SELECT teitl FROM ffilmiau WHERE gradd  =  'G' OR gradd  =  'PG'	ffilm_2
SELECT teitl FROM ffilmiau WHERE gradd  =  'G' OR gradd  =  'PG'	ffilm_2
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod  =  T2.ffilm WHERE T2.enw  =  'Odeon' OR T2.enw  =  'Imperial'	ffilm_2
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod  =  T2.ffilm WHERE T2.enw  =  'Odeon' OR T2.enw  =  'Imperial'	ffilm_2
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod  =  T2.ffilm WHERE T2.enw  =  'Odeon' INTERSECT SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod  =  T2.ffilm WHERE T2.enw  =  'Imperial'	ffilm_2
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod  =  T2.ffilm WHERE T2.enw  =  'Odeon' INTERSECT SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod  =  T2.ffilm WHERE T2.enw  =  'Imperial'	ffilm_2
SELECT teitl FROM ffilmiau EXCEPT SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod  =  T2.ffilm WHERE T2.enw  =  'Odeon'	ffilm_2
SELECT teitl FROM ffilmiau EXCEPT SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod  =  T2.ffilm WHERE T2.enw  =  'Odeon'	ffilm_2
SELECT teitl FROM ffilmiau ORDER BY teitl	ffilm_2
SELECT teitl FROM ffilmiau ORDER BY teitl	ffilm_2
SELECT teitl FROM ffilmiau ORDER BY gradd	ffilm_2
SELECT teitl FROM ffilmiau ORDER BY gradd	ffilm_2
SELECT enw FROM sinemau GROUP BY enw ORDER BY count(*) DESC LIMIT 1	ffilm_2
SELECT enw FROM sinemau GROUP BY enw ORDER BY count(*) DESC LIMIT 1	ffilm_2
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod  =  T2.ffilm GROUP BY T1.teitl ORDER BY count(*) DESC LIMIT 1	ffilm_2
SELECT T1.teitl FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod  =  T2.ffilm GROUP BY T1.teitl ORDER BY count(*) DESC LIMIT 1	ffilm_2
SELECT count(*) ,  gradd FROM ffilmiau GROUP BY gradd	ffilm_2
SELECT count(*) ,  gradd FROM ffilmiau GROUP BY gradd	ffilm_2
SELECT count(*) ,  gradd FROM ffilmiau WHERE gradd != 'null' GROUP BY gradd	ffilm_2
SELECT count(*) ,  gradd FROM ffilmiau WHERE gradd != 'null' GROUP BY gradd	ffilm_2
SELECT enw FROM sinemau GROUP BY enw HAVING count(*)  >=  1	ffilm_2
SELECT enw FROM sinemau GROUP BY enw HAVING count(*)  >=  1	ffilm_2
SELECT DISTINCT enw FROM sinemau WHERE ffilm  =  'null'	ffilm_2
SELECT DISTINCT enw FROM sinemau WHERE ffilm  =  'null'	ffilm_2
SELECT T2.enw FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod  =  T2.ffilm WHERE T1.gradd  =  'G'	ffilm_2
SELECT T2.enw FROM ffilmiau AS T1 JOIN sinemau AS T2 ON T1.cod  =  T2.ffilm WHERE T1.gradd  =  'G'	ffilm_2
SELECT teitl FROM ffilmiau	ffilm_2
SELECT teitl FROM ffilmiau	ffilm_2
SELECT DISTINCT gradd FROM ffilmiau	ffilm_2
SELECT DISTINCT gradd FROM ffilmiau	ffilm_2
SELECT * FROM ffilmiau WHERE gradd  =  'null'	ffilm_2
SELECT * FROM ffilmiau WHERE gradd  =  'null'	ffilm_2
SELECT teitl FROM ffilmiau WHERE cod NOT IN (SELECT ffilm FROM sinemau WHERE ffilm != 'null')	ffilm_2
SELECT teitl FROM ffilmiau WHERE cod NOT IN (SELECT ffilm FROM sinemau WHERE ffilm != 'null')	ffilm_2
SELECT T2.enw FROM pecyn AS T1 JOIN cleient AS T2 ON T1.derbynnydd  =  T2.rhif_cyfrif ORDER BY T1.pwysau DESC LIMIT 1	planed_1
SELECT T2.enw FROM pecyn AS T1 JOIN cleient AS T2 ON T1.derbynnydd  =  T2.rhif_cyfrif ORDER BY T1.pwysau DESC LIMIT 1	planed_1
SELECT sum(T1.pwysau) FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr  =  T2.rhif_cyfrif WHERE T2.enw  =  "Leo Wong";	planed_1
SELECT sum(T1.pwysau) FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr  =  T2.rhif_cyfrif WHERE T2.enw  =  "Leo Wong";	planed_1
SELECT swydd FROM gweithiwr WHERE enw  =  "Amy Wong";	planed_1
SELECT swydd FROM gweithiwr WHERE enw  =  "Amy Wong";	planed_1
SELECT cyflog ,  swydd FROM gweithiwr WHERE enw  =  "Turanga Leela";	planed_1
SELECT cyflog ,  swydd FROM gweithiwr WHERE enw  =  "Turanga Leela";	planed_1
SELECT avg(cyflog) FROM gweithiwr WHERE swydd  =  "Intern";	planed_1
SELECT avg(cyflog) FROM gweithiwr WHERE swydd  =  "Intern";	planed_1
SELECT T1.lefel FROM a_chliriad AS T1 JOIN gweithiwr AS T2 ON T1.gweithiwr = T2.id_gweithiwr WHERE T2.swydd  =  "Meddyg";	planed_1
SELECT T1.lefel FROM a_chliriad AS T1 JOIN gweithiwr AS T2 ON T1.gweithiwr = T2.id_gweithiwr WHERE T2.swydd  =  "Meddyg";	planed_1
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr  =  T2.rhif_cyfrif WHERE T2.enw  =  "Leo Wong";	planed_1
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr  =  T2.rhif_cyfrif WHERE T2.enw  =  "Leo Wong";	planed_1
select t1.rhif_pecyn from pecyn as t1 join cleient as t2 on t1.derbynnydd  =  t2.rhif_cyfrif where t2.enw = "leo wong";	planed_1
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN cleient AS T2 ON T1.derbynnydd  =  T2.rhif_cyfrif WHERE T2.enw = "Leo Wong";	planed_1
SELECT DISTINCT T1.rhif_pecyn FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr  =  T2.rhif_cyfrif OR T1.derbynnydd  =  T2.rhif_cyfrif WHERE T2.enw = "Leo Wong"	planed_1
SELECT DISTINCT T1.rhif_pecyn FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr  =  T2.rhif_cyfrif OR T1.derbynnydd  =  T2.rhif_cyfrif WHERE T2.enw = "Leo Wong"	planed_1
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr  =  T2.rhif_cyfrif WHERE T2.enw = "Ogden Wernstrom" INTERSECT SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN cleient AS T2 ON T1.derbynnydd  =  T2.rhif_cyfrif WHERE T2.enw = "Leo Wong"	planed_1
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr  =  T2.rhif_cyfrif WHERE T2.enw = "Ogden Wernstrom" INTERSECT SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN cleient AS T2 ON T1.derbynnydd  =  T2.rhif_cyfrif WHERE T2.enw = "Leo Wong"	planed_1
SELECT T1.cynnwys FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr  =  T2.rhif_cyfrif WHERE T2.enw  =  "John Zoidfarb";	planed_1
SELECT T1.cynnwys FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr  =  T2.rhif_cyfrif WHERE T2.enw  =  "John Zoidfarb";	planed_1
SELECT T1.rhif_pecyn ,  max(T1.pwysau) FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr  =  T2.rhif_cyfrif WHERE T2.enw LIKE "John";	planed_1
SELECT T1.rhif_pecyn ,  max(T1.pwysau) FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr  =  T2.rhif_cyfrif WHERE T2.enw LIKE "John";	planed_1
SELECT rhif_pecyn ,  pwysau FROM pecyn ORDER BY pwysau ASC LIMIT 3;	planed_1
SELECT rhif_pecyn ,  pwysau FROM pecyn ORDER BY pwysau ASC LIMIT 3;	planed_1
SELECT T2.enw ,  count(*) FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr  =  T2.rhif_cyfrif GROUP BY T1.anfonwr ORDER BY count(*) DESC LIMIT 1;	planed_1
SELECT T2.enw ,  count(*) FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr  =  T2.rhif_cyfrif GROUP BY T1.anfonwr ORDER BY count(*) DESC LIMIT 1;	planed_1
select t2.enw ,  count(*) from pecyn as t1 join cleient as t2 on t1.derbynnydd  =  t2.rhif_cyfrif group by t1.derbynnydd order by count(*) limit 1;	planed_1
select t2.enw ,  count(*) from pecyn as t1 join cleient as t2 on t1.derbynnydd  =  t2.rhif_cyfrif group by t1.derbynnydd order by count(*) limit 1;	planed_1
SELECT T2.enw ,  count(*) FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr  =  T2.rhif_cyfrif GROUP BY T1.anfonwr HAVING count(*)  >  1;	planed_1
SELECT T2.enw ,  count(*) FROM pecyn AS T1 JOIN cleient AS T2 ON T1.anfonwr  =  T2.rhif_cyfrif GROUP BY T1.anfonwr HAVING count(*)  >  1;	planed_1
SELECT cyfesurynnau FROM planed WHERE enw  =  "Mars";	planed_1
SELECT cyfesurynnau FROM planed WHERE enw  =  "Mars";	planed_1
SELECT enw ,  cyfesurynnau FROM planed ORDER BY enw	planed_1
SELECT enw ,  cyfesurynnau FROM planed ORDER BY enw	planed_1
SELECT T1.id_llwyth FROM llwyth AS T1 JOIN gweithiwr AS T2 ON T1.rheolwr = T2.id_gweithiwr WHERE T2.enw = "Phillip J. Fry";	planed_1
SELECT T1.id_llwyth FROM llwyth AS T1 JOIN gweithiwr AS T2 ON T1.rheolwr = T2.id_gweithiwr WHERE T2.enw = "Phillip J. Fry";	planed_1
SELECT dyddiad FROM llwyth;	planed_1
SELECT dyddiad FROM llwyth;	planed_1
SELECT T1.id_llwyth FROM llwyth AS T1 JOIN planed AS T2 ON T1.planed = T2.id_planed WHERE T2.enw  =  "Mars";	planed_1
SELECT T1.id_llwyth FROM llwyth AS T1 JOIN planed AS T2 ON T1.planed = T2.id_planed WHERE T2.enw  =  "Mars";	planed_1
SELECT T1.id_llwyth FROM llwyth AS T1 JOIN planed AS T2 ON T1.planed = T2.id_planed JOIN gweithiwr AS T3 ON T3.id_gweithiwr = T1.rheolwr WHERE T2.enw = "Mars" AND T3.enw = "Turanga Leela";	planed_1
SELECT T1.id_llwyth FROM llwyth AS T1 JOIN planed AS T2 ON T1.planed = T2.id_planed JOIN gweithiwr AS T3 ON T3.id_gweithiwr = T1.rheolwr WHERE T2.enw = "Mars" AND T3.enw = "Turanga Leela";	planed_1
SELECT T1.id_llwyth FROM llwyth AS T1 JOIN planed AS T2 ON T1.planed = T2.id_planed JOIN gweithiwr AS T3 ON T3.id_gweithiwr = T1.rheolwr WHERE T2.enw = "Mars" OR T3.enw = "Turanga Leela";	planed_1
SELECT T1.id_llwyth FROM llwyth AS T1 JOIN planed AS T2 ON T1.planed = T2.id_planed JOIN gweithiwr AS T3 ON T3.id_gweithiwr = T1.rheolwr WHERE T2.enw = "Mars" OR T3.enw = "Turanga Leela";	planed_1
SELECT T2.enw ,  count(*) FROM llwyth AS T1 JOIN planed AS T2 ON T1.planed = T2.id_planed GROUP BY T1.planed;	planed_1
SELECT T2.enw ,  count(*) FROM llwyth AS T1 JOIN planed AS T2 ON T1.planed = T2.id_planed GROUP BY T1.planed;	planed_1
SELECT T2.enw FROM llwyth AS T1 JOIN planed AS T2 ON T1.planed = T2.id_planed GROUP BY T1.planed ORDER BY count(*) DESC LIMIT 1;	planed_1
SELECT T2.enw FROM llwyth AS T1 JOIN planed AS T2 ON T1.planed = T2.id_planed GROUP BY T1.planed ORDER BY count(*) DESC LIMIT 1;	planed_1
SELECT T2.enw ,  count(*) FROM llwyth AS T1 JOIN gweithiwr AS T2 ON T1.rheolwr = T2.id_gweithiwr GROUP BY T1.rheolwr;	planed_1
SELECT T2.enw ,  count(*) FROM llwyth AS T1 JOIN gweithiwr AS T2 ON T1.rheolwr = T2.id_gweithiwr GROUP BY T1.rheolwr;	planed_1
SELECT sum(T1.pwysau) FROM pecyn AS T1 JOIN llwyth AS T2 ON T1.llwyth = T2.id_llwyth JOIN planed AS T3 ON T2.planed = T3.id_planed WHERE T3.enw = "Mars";	planed_1
SELECT sum(T1.pwysau) FROM pecyn AS T1 JOIN llwyth AS T2 ON T1.llwyth = T2.id_llwyth JOIN planed AS T3 ON T2.planed = T3.id_planed WHERE T3.enw = "Mars";	planed_1
select t3.enw ,  sum(t1.pwysau) from pecyn as t1 join llwyth as t2 on t1.llwyth = t2.id_llwyth join planed as t3 on t2.planed = t3.id_planed group by t2.planed;	planed_1
select t3.enw ,  sum(t1.pwysau) from pecyn as t1 join llwyth as t2 on t1.llwyth = t2.id_llwyth join planed as t3 on t2.planed = t3.id_planed group by t2.planed;	planed_1
SELECT T3.enw FROM pecyn AS T1 JOIN llwyth AS T2 ON T1.llwyth = T2.id_llwyth JOIN planed AS T3 ON T2.planed = T3.id_planed GROUP BY T2.planed HAVING sum(T1.pwysau)  >  30;	planed_1
SELECT T3.enw FROM pecyn AS T1 JOIN llwyth AS T2 ON T1.llwyth = T2.id_llwyth JOIN planed AS T3 ON T2.planed = T3.id_planed GROUP BY T2.planed HAVING sum(T1.pwysau)  >  30;	planed_1
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN cleient AS T2 ON  T1.anfonwr = T2.rhif_cyfrif JOIN llwyth AS T3 ON T1.llwyth = T3.id_llwyth JOIN planed AS T4 ON T3.planed = T4.id_planed WHERE T2.enw = "Zapp Brannigan" AND T4.enw = "Omicron Persei 8";	planed_1
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN cleient AS T2 ON  T1.anfonwr = T2.rhif_cyfrif JOIN llwyth AS T3 ON T1.llwyth = T3.id_llwyth JOIN planed AS T4 ON T3.planed = T4.id_planed WHERE T2.enw = "Zapp Brannigan" AND T4.enw = "Omicron Persei 8";	planed_1
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN cleient AS T2 ON  T1.anfonwr = T2.rhif_cyfrif JOIN llwyth AS T3 ON T1.llwyth = T3.id_llwyth JOIN planed AS T4 ON T3.planed = T4.id_planed WHERE T2.enw  =  "Zapp Brannigan" OR T4.enw  =  "Omicron Persei 8";	planed_1
SELECT T1.rhif_pecyn FROM pecyn AS T1 JOIN cleient AS T2 ON  T1.anfonwr = T2.rhif_cyfrif JOIN llwyth AS T3 ON T1.llwyth = T3.id_llwyth JOIN planed AS T4 ON T3.planed = T4.id_planed WHERE T2.enw  =  "Zapp Brannigan" OR T4.enw  =  "Omicron Persei 8";	planed_1
SELECT rhif_pecyn ,  pwysau FROM pecyn WHERE pwysau BETWEEN 10 AND 30;	planed_1
SELECT rhif_pecyn ,  pwysau FROM pecyn WHERE pwysau BETWEEN 10 AND 30;	planed_1
SELECT enw FROM gweithiwr EXCEPT SELECT T2.enw FROM a_chliriad AS T1 JOIN gweithiwr AS T2 ON T1.gweithiwr = T2.id_gweithiwr JOIN planed AS T3 ON T1.planed = T3.id_planed WHERE T3.enw = "Mars";	planed_1
SELECT enw FROM gweithiwr EXCEPT SELECT T2.enw FROM a_chliriad AS T1 JOIN gweithiwr AS T2 ON T1.gweithiwr = T2.id_gweithiwr JOIN planed AS T3 ON T1.planed = T3.id_planed WHERE T3.enw = "Mars";	planed_1
SELECT T2.enw FROM a_chliriad AS T1 JOIN gweithiwr AS T2 ON T1.gweithiwr = T2.id_gweithiwr JOIN planed AS T3 ON T1.planed = T3.id_planed WHERE T3.enw  =  "Omega III";	planed_1
SELECT T2.enw FROM a_chliriad AS T1 JOIN gweithiwr AS T2 ON T1.gweithiwr = T2.id_gweithiwr JOIN planed AS T3 ON T1.planed = T3.id_planed WHERE T3.enw  =  "Omega III";	planed_1
SELECT T3.enw FROM a_chliriad AS T1 JOIN gweithiwr AS T2 ON T1.gweithiwr = T2.id_gweithiwr JOIN planed AS T3 ON T1.planed = T3.id_planed GROUP BY T1.planed HAVING count(*)  =  1;	planed_1
SELECT T3.enw FROM a_chliriad AS T1 JOIN gweithiwr AS T2 ON T1.gweithiwr = T2.id_gweithiwr JOIN planed AS T3 ON T1.planed = T3.id_planed GROUP BY T1.planed HAVING count(*)  =  1;	planed_1
SELECT enw FROM gweithiwr WHERE cyflog BETWEEN 5000 AND 10000	planed_1
SELECT enw FROM gweithiwr WHERE cyflog BETWEEN 5000 AND 10000	planed_1
SELECT enw FROM gweithiwr WHERE cyflog  >  5000 OR cyflog  >  (SELECT avg(cyflog) FROM gweithiwr)	planed_1
SELECT enw FROM gweithiwr WHERE cyflog  >  5000 OR cyflog  >  (SELECT avg(cyflog) FROM gweithiwr)	planed_1
select count(*) from gweithiwr where id_gweithiwr not in ( select t2.id_gweithiwr from a_chliriad as t1 join gweithiwr as t2 on t1.gweithiwr = t2.id_gweithiwr join planed as t3 on t1.planed = t3.id_planed where t3.enw = "mars" );	planed_1
select count(*) from gweithiwr where id_gweithiwr not in ( select t2.id_gweithiwr from a_chliriad as t1 join gweithiwr as t2 on t1.gweithiwr = t2.id_gweithiwr join planed as t3 on t1.planed = t3.id_planed where t3.enw = "mars" );	planed_1
SELECT count(*) FROM gem	gem_fideo
SELECT count(*) FROM gem	gem_fideo
SELECT teitl ,  datblygwyr FROM gem ORDER BY unedau_a_werthwyd_mewn_miliynau DESC	gem_fideo
SELECT teitl ,  datblygwyr FROM gem ORDER BY unedau_a_werthwyd_mewn_miliynau DESC	gem_fideo
SELECT avg(unedau_a_werthwyd_mewn_miliynau) FROM gem WHERE datblygwyr != 'Nintendo'	gem_fideo
SELECT avg(unedau_a_werthwyd_mewn_miliynau) FROM gem WHERE datblygwyr != 'Nintendo'	gem_fideo
SELECT enw_platfform ,  ardal_farchnad FROM platfform	gem_fideo
SELECT enw_platfform ,  ardal_farchnad FROM platfform	gem_fideo
SELECT enw_platfform ,  id_platfform FROM platfform WHERE safle_lawrlwytho  =  1	gem_fideo
SELECT enw_platfform ,  id_platfform FROM platfform WHERE safle_lawrlwytho  =  1	gem_fideo
SELECT max(safler_flwyddyn) ,  min(safler_flwyddyn) FROM chwaraewr	gem_fideo
SELECT max(safler_flwyddyn) ,  min(safler_flwyddyn) FROM chwaraewr	gem_fideo
SELECT count(*) FROM chwaraewr WHERE safler_flwyddyn  <=  3	gem_fideo
SELECT count(*) FROM chwaraewr WHERE safler_flwyddyn  <=  3	gem_fideo
SELECT enw_chwaraewr FROM chwaraewr ORDER BY enw_chwaraewr ASC	gem_fideo
SELECT enw_chwaraewr FROM chwaraewr ORDER BY enw_chwaraewr ASC	gem_fideo
SELECT enw_chwaraewr ,  coleg FROM chwaraewr ORDER BY safler_flwyddyn DESC	gem_fideo
SELECT enw_chwaraewr ,  coleg FROM chwaraewr ORDER BY safler_flwyddyn DESC	gem_fideo
SELECT T3.enw_chwaraewr ,  T3.safler_flwyddyn FROM gem AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_gem  =  T2.id_gem JOIN chwaraewr AS T3 ON T2.id_chwaraewr  =  T3.id_chwaraewr WHERE T1.teitl  =  "Byd Super Mario"	gem_fideo
SELECT T3.enw_chwaraewr ,  T3.safler_flwyddyn FROM gem AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_gem  =  T2.id_gem JOIN chwaraewr AS T3 ON T2.id_chwaraewr  =  T3.id_chwaraewr WHERE T1.teitl  =  "Byd Super Mario"	gem_fideo
SELECT DISTINCT T1.datblygwyr FROM gem AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_gem  =  T2.id_gem JOIN chwaraewr AS T3 ON T2.id_chwaraewr  =  T3.id_chwaraewr WHERE T3.coleg  =  "Auburn"	gem_fideo
SELECT DISTINCT T1.datblygwyr FROM gem AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_gem  =  T2.id_gem JOIN chwaraewr AS T3 ON T2.id_chwaraewr  =  T3.id_chwaraewr WHERE T3.coleg  =  "Auburn"	gem_fideo
SELECT avg(unedau_a_werthwyd_mewn_miliynau) FROM gem AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_gem  =  T2.id_gem JOIN chwaraewr AS T3 ON T2.id_chwaraewr  =  T3.id_chwaraewr WHERE T3.safle  =  "Gard"	gem_fideo
SELECT avg(unedau_a_werthwyd_mewn_miliynau) FROM gem AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_gem  =  T2.id_gem JOIN chwaraewr AS T3 ON T2.id_chwaraewr  =  T3.id_chwaraewr WHERE T3.safle  =  "Gard"	gem_fideo
SELECT T1.teitl ,  T2.enw_platfform FROM gem AS T1 JOIN platfform AS T2 ON T1.id_platfform  =  T2.id_platfform	gem_fideo
SELECT T1.teitl ,  T2.enw_platfform FROM gem AS T1 JOIN platfform AS T2 ON T1.id_platfform  =  T2.id_platfform	gem_fideo
SELECT T1.teitl FROM gem AS T1 JOIN platfform AS T2 ON T1.id_platfform  =  T2.id_platfform WHERE T2.ardal_farchnad  =  "Asia" OR T2.ardal_farchnad  =  "UDA"	gem_fideo
SELECT T1.teitl FROM gem AS T1 JOIN platfform AS T2 ON T1.id_platfform  =  T2.id_platfform WHERE T2.ardal_farchnad  =  "Asia" OR T2.ardal_farchnad  =  "UDA"	gem_fideo
SELECT masnachfraint ,  COUNT(*) FROM gem GROUP BY masnachfraint	gem_fideo
SELECT masnachfraint ,  COUNT(*) FROM gem GROUP BY masnachfraint	gem_fideo
SELECT masnachfraint FROM gem GROUP BY masnachfraint ORDER BY COUNT(*) DESC LIMIT 1	gem_fideo
SELECT masnachfraint FROM gem GROUP BY masnachfraint ORDER BY COUNT(*) DESC LIMIT 1	gem_fideo
SELECT masnachfraint FROM gem GROUP BY masnachfraint HAVING COUNT(*)  >=  2	gem_fideo
SELECT masnachfraint FROM gem GROUP BY masnachfraint HAVING COUNT(*)  >=  2	gem_fideo
SELECT enw_chwaraewr FROM chwaraewr WHERE id_chwaraewr NOT IN (SELECT id_chwaraewr FROM chwaraewr_gem)	gem_fideo
SELECT enw_chwaraewr FROM chwaraewr WHERE id_chwaraewr NOT IN (SELECT id_chwaraewr FROM chwaraewr_gem)	gem_fideo
SELECT T1.teitl FROM gem AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_gem  =  T2.id_gem JOIN chwaraewr AS T3 ON T2.id_chwaraewr  =  T3.id_chwaraewr WHERE T3.coleg  =  "Oklahoma" INTERSECT SELECT T1.teitl FROM gem AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_gem  =  T2.id_gem JOIN chwaraewr AS T3 ON T2.id_chwaraewr  =  T3.id_chwaraewr WHERE T3.coleg  =  "Auburn"	gem_fideo
SELECT T1.teitl FROM gem AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_gem  =  T2.id_gem JOIN chwaraewr AS T3 ON T2.id_chwaraewr  =  T3.id_chwaraewr WHERE T3.coleg  =  "Oklahoma" INTERSECT SELECT T1.teitl FROM gem AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_gem  =  T2.id_gem JOIN chwaraewr AS T3 ON T2.id_chwaraewr  =  T3.id_chwaraewr WHERE T3.coleg  =  "Auburn"	gem_fideo
SELECT DISTINCT masnachfraint FROM gem	gem_fideo
SELECT DISTINCT masnachfraint FROM gem	gem_fideo
SELECT teitl FROM gem EXCEPT SELECT T1.teitl FROM gem AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_gem  =  T2.id_gem JOIN chwaraewr AS T3 ON T2.id_chwaraewr  =  T3.id_chwaraewr WHERE T3.safle  =  "Gard"	gem_fideo
SELECT teitl FROM gem EXCEPT SELECT T1.teitl FROM gem AS T1 JOIN chwaraewr_gem AS T2 ON T1.id_gem  =  T2.id_gem JOIN chwaraewr AS T3 ON T2.id_chwaraewr  =  T3.id_chwaraewr WHERE T3.safle  =  "Gard"	gem_fideo
SELECT enw FROM gwasg ORDER BY elw_blynyddol_biliwn DESC	gwasg_lyfrau
SELECT enw FROM gwasg ORDER BY elw_blynyddol_biliwn DESC	gwasg_lyfrau
SELECT enw FROM gwasg WHERE elw_blynyddol_biliwn  >  15 OR elw_misol_biliwn  >  1	gwasg_lyfrau
SELECT enw FROM gwasg WHERE elw_blynyddol_biliwn  >  15 OR elw_misol_biliwn  >  1	gwasg_lyfrau
SELECT avg(elw_blynyddol_biliwn) ,  max(elw_blynyddol_biliwn) FROM gwasg	gwasg_lyfrau
SELECT avg(elw_blynyddol_biliwn) ,  max(elw_blynyddol_biliwn) FROM gwasg	gwasg_lyfrau
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1	gwasg_lyfrau
SELECT enw FROM gwasg ORDER BY elw_misol_biliwn DESC LIMIT 1	gwasg_lyfrau
SELECT enw FROM gwasg WHERE elw_misol_biliwn  =  (SELECT min(elw_misol_biliwn) FROM gwasg) OR elw_misol_biliwn  =  (SELECT max(elw_misol_biliwn) FROM gwasg)	gwasg_lyfrau
SELECT enw FROM gwasg WHERE elw_misol_biliwn  =  (SELECT min(elw_misol_biliwn) FROM gwasg) OR elw_misol_biliwn  =  (SELECT max(elw_misol_biliwn) FROM gwasg)	gwasg_lyfrau
SELECT count(*) FROM awdur WHERE oedran  <  30	gwasg_lyfrau
SELECT count(*) FROM awdur WHERE oedran  <  30	gwasg_lyfrau
SELECT avg(oedran) ,  rhyw FROM awdur GROUP BY rhyw	gwasg_lyfrau
SELECT avg(oedran) ,  rhyw FROM awdur GROUP BY rhyw	gwasg_lyfrau
SELECT count(*) ,  rhyw FROM awdur WHERE oedran  >  30 GROUP BY rhyw	gwasg_lyfrau
SELECT count(*) ,  rhyw FROM awdur WHERE oedran  >  30 GROUP BY rhyw	gwasg_lyfrau
SELECT teitl FROM llyfr ORDER BY dyddiad_rhyddhau DESC	gwasg_lyfrau
SELECT teitl FROM llyfr ORDER BY dyddiad_rhyddhau DESC	gwasg_lyfrau
SELECT count(*) ,  cyfres_lyfrau FROM llyfr GROUP BY cyfres_lyfrau	gwasg_lyfrau
SELECT count(*) ,  cyfres_lyfrau FROM llyfr GROUP BY cyfres_lyfrau	gwasg_lyfrau
SELECT teitl ,  dyddiad_rhyddhau FROM llyfr ORDER BY swm_gwerthiant DESC LIMIT 5	gwasg_lyfrau
SELECT teitl ,  dyddiad_rhyddhau FROM llyfr ORDER BY swm_gwerthiant DESC LIMIT 5	gwasg_lyfrau
SELECT cyfres_lyfrau FROM llyfr WHERE swm_gwerthiant  >  1000 INTERSECT SELECT cyfres_lyfrau FROM llyfr WHERE swm_gwerthiant  <  500	gwasg_lyfrau
SELECT cyfres_lyfrau FROM llyfr WHERE swm_gwerthiant  >  1000 INTERSECT SELECT cyfres_lyfrau FROM llyfr WHERE swm_gwerthiant  <  500	gwasg_lyfrau
SELECT t1.enw FROM awdur AS t1 JOIN llyfr AS t2 ON t1.id_awdur  =  t2.id_awdur WHERE t2.cyfres_lyfrau  =  'MM' INTERSECT SELECT t1.enw FROM awdur AS t1 JOIN llyfr AS t2 ON t1.id_awdur  =  t2.id_awdur WHERE t2.cyfres_lyfrau  =  'LT'	gwasg_lyfrau
SELECT t1.enw FROM awdur AS t1 JOIN llyfr AS t2 ON t1.id_awdur  =  t2.id_awdur WHERE t2.cyfres_lyfrau  =  'MM' INTERSECT SELECT t1.enw FROM awdur AS t1 JOIN llyfr AS t2 ON t1.id_awdur  =  t2.id_awdur WHERE t2.cyfres_lyfrau  =  'LT'	gwasg_lyfrau
SELECT enw ,  oedran FROM awdur WHERE id_awdur NOT IN (SELECT id_awdur FROM llyfr)	gwasg_lyfrau
select enw from awdur where id_awdur not in (select id_awdur from llyfr)	gwasg_lyfrau
SELECT t1.enw FROM awdur AS t1 JOIN llyfr AS t2 ON t1.id_awdur  =  t2.id_awdur GROUP BY t2.id_awdur HAVING count(*)  >  1	gwasg_lyfrau
SELECT t1.enw FROM awdur AS t1 JOIN llyfr AS t2 ON t1.id_awdur  =  t2.id_awdur GROUP BY t2.id_awdur HAVING count(*)  >  1	gwasg_lyfrau
SELECT t1.enw ,  t2.teitl ,  t3.enw FROM awdur AS t1 JOIN llyfr AS t2 ON t1.id_awdur  =  t2.id_awdur JOIN gwasg AS t3 ON t2.id_gwasg  =  t3.id_gwasg ORDER BY t2.swm_gwerthiant DESC LIMIT 3	gwasg_lyfrau
SELECT t1.enw ,  t2.teitl ,  t3.enw FROM awdur AS t1 JOIN llyfr AS t2 ON t1.id_awdur  =  t2.id_awdur JOIN gwasg AS t3 ON t2.id_gwasg  =  t3.id_gwasg ORDER BY t2.swm_gwerthiant DESC LIMIT 3	gwasg_lyfrau
SELECT sum(t1.swm_gwerthiant) ,  t2.enw FROM llyfr AS t1 JOIN gwasg AS t2 ON t1.id_gwasg  =  t2.id_gwasg GROUP BY t1.id_gwasg	gwasg_lyfrau
SELECT sum(t1.swm_gwerthiant) ,  t2.enw FROM llyfr AS t1 JOIN gwasg AS t2 ON t1.id_gwasg  =  t2.id_gwasg GROUP BY t1.id_gwasg	gwasg_lyfrau
SELECT count(*) ,  t2.enw FROM llyfr AS t1 JOIN gwasg AS t2 ON t1.id_gwasg  =  t2.id_gwasg WHERE swm_gwerthiant  >  1000 GROUP BY t2.enw	gwasg_lyfrau
SELECT count(*) ,  t2.enw FROM llyfr AS t1 JOIN gwasg AS t2 ON t1.id_gwasg  =  t2.id_gwasg WHERE swm_gwerthiant  >  1000 GROUP BY t2.enw	gwasg_lyfrau
SELECT t1.enw FROM awdur AS t1 JOIN llyfr AS t2 ON t1.id_awdur  =  t2.id_awdur ORDER BY t2.swm_gwerthiant DESC LIMIT 1	gwasg_lyfrau
SELECT t1.enw FROM awdur AS t1 JOIN llyfr AS t2 ON t1.id_awdur  =  t2.id_awdur ORDER BY t2.swm_gwerthiant DESC LIMIT 1	gwasg_lyfrau
SELECT t1.enw ,  t1.rhyw FROM awdur AS t1 JOIN llyfr AS t2 ON t1.id_awdur  =  t2.id_awdur GROUP BY t2.id_awdur ORDER BY count(*) DESC LIMIT 1	gwasg_lyfrau
SELECT t1.enw ,  t1.rhyw FROM awdur AS t1 JOIN llyfr AS t2 ON t1.id_awdur  =  t2.id_awdur GROUP BY t2.id_awdur ORDER BY count(*) DESC LIMIT 1	gwasg_lyfrau
SELECT enw FROM awdur EXCEPT SELECT t1.enw FROM awdur AS t1 JOIN llyfr AS t2 ON t1.id_awdur  =  t2.id_awdur JOIN gwasg AS t3 ON t2.id_gwasg  =  t3.id_gwasg WHERE t3.enw  =  'Accor'	gwasg_lyfrau
SELECT enw FROM awdur EXCEPT SELECT t1.enw FROM awdur AS t1 JOIN llyfr AS t2 ON t1.id_awdur  =  t2.id_awdur JOIN gwasg AS t3 ON t2.id_gwasg  =  t3.id_gwasg WHERE t3.enw  =  'Accor'	gwasg_lyfrau
SELECT t2.enw ,  t2.elw_blynyddol_biliwn FROM llyfr AS t1 JOIN gwasg AS t2 ON t1.id_gwasg  =  t2.id_gwasg GROUP BY t2.id_gwasg HAVING count(*)  >  2	gwasg_lyfrau
SELECT t2.enw ,  t2.elw_blynyddol_biliwn FROM llyfr AS t1 JOIN gwasg AS t2 ON t1.id_gwasg  =  t2.id_gwasg GROUP BY t2.id_gwasg HAVING count(*)  >  2	gwasg_lyfrau
SELECT count(*) FROM awduron	cre_llif_gwaith_dogfen
SELECT enw_awdur FROM awduron	cre_llif_gwaith_dogfen
SELECT enw_awdur ,  manylion_eraill FROM awduron	cre_llif_gwaith_dogfen
SELECT manylion_eraill FROM awduron WHERE enw_awdur  =  "Addison Denesik"	cre_llif_gwaith_dogfen
SELECT count(*) FROM dogfennau	cre_llif_gwaith_dogfen
SELECT enw_awdur FROM dogfennau WHERE id_dogfen  =  4	cre_llif_gwaith_dogfen
SELECT enw_awdur FROM dogfennau WHERE enw_dogfen  =  "Teithio i Frasil"	cre_llif_gwaith_dogfen
SELECT count(*) FROM dogfennau WHERE enw_awdur  =  "Era Kerluke"	cre_llif_gwaith_dogfen
SELECT enw_dogfen ,  disgrifiad_dogfen FROM dogfennau	cre_llif_gwaith_dogfen
SELECT id_dogfen ,  enw_dogfen FROM dogfennau WHERE enw_awdur  =  "Bianka Cummings"	cre_llif_gwaith_dogfen
SELECT T2.enw_awdur ,  T2.manylion_eraill FROM dogfennau AS T1 JOIN awduron AS T2 ON T1.enw_awdur  =  T2.enw_awdur WHERE enw_dogfen  =  "Teithio i Tsieina"	cre_llif_gwaith_dogfen
SELECT enw_awdur ,  count(*) FROM dogfennau GROUP BY enw_awdur	cre_llif_gwaith_dogfen
SELECT enw_awdur FROM dogfennau GROUP BY enw_awdur ORDER BY count(*) DESC LIMIT 1	cre_llif_gwaith_dogfen
SELECT enw_awdur FROM dogfennau GROUP BY enw_awdur HAVING count(*)  >=  2	cre_llif_gwaith_dogfen
SELECT count(*) FROM prosesau_busnes	cre_llif_gwaith_dogfen
SELECT id_proses_nesaf ,  enw_proses ,  disgrifiad_proses FROM prosesau_busnes WHERE id_proses  =  9	cre_llif_gwaith_dogfen
SELECT enw_proses FROM prosesau_busnes WHERE id_proses  =  (SELECT id_proses_nesaf FROM prosesau_busnes WHERE id_proses  =  9)	cre_llif_gwaith_dogfen
SELECT count(*) FROM canlyniadau_proses	cre_llif_gwaith_dogfen
SELECT cod_canlyniad_proses ,  disgrifiad_canlyniad_proses FROM canlyniadau_proses	cre_llif_gwaith_dogfen
SELECT disgrifiad_canlyniad_proses FROM canlyniadau_proses WHERE cod_canlyniad_proses  =  "gweithio"	cre_llif_gwaith_dogfen
SELECT count(*) FROM statws_proses	cre_llif_gwaith_dogfen
SELECT cod_statws_proses ,  disgrifiad_statws_proses FROM statws_proses	cre_llif_gwaith_dogfen
SELECT disgrifiad_statws_proses FROM statws_proses WHERE cod_statws_proses  =  "ct"	cre_llif_gwaith_dogfen
SELECT count(*) FROM staff	cre_llif_gwaith_dogfen
SELECT id_staff ,  manylion_staff FROM staff	cre_llif_gwaith_dogfen
SELECT manylion_staff FROM staff WHERE id_staff  =  100	cre_llif_gwaith_dogfen
SELECT count(*) FROM rolau_staff_cyfeirio	cre_llif_gwaith_dogfen
SELECT cod_rol_staff ,  disgrifiad_rol_staff FROM rolau_staff_cyfeirio	cre_llif_gwaith_dogfen
SELECT disgrifiad_rol_staff FROM rolau_staff_cyfeirio WHERE cod_rol_staff  =  "HR"	cre_llif_gwaith_dogfen
SELECT count(DISTINCT id_dogfen) FROM prosesau_dogfennau	cre_llif_gwaith_dogfen
SELECT DISTINCT id_proses FROM prosesau_dogfennau	cre_llif_gwaith_dogfen
SELECT id_dogfen FROM dogfennau EXCEPT SELECT id_dogfen FROM prosesau_dogfennau	cre_llif_gwaith_dogfen
SELECT id_proses FROM prosesau_busnes EXCEPT SELECT id_proses FROM prosesau_dogfennau	cre_llif_gwaith_dogfen
SELECT T2.disgrifiad_canlyniad_proses ,  T3.disgrifiad_statws_proses FROM prosesau_dogfennau AS T1 JOIN canlyniadau_proses AS T2 ON T1.cod_canlyniad_proses  =  T2.cod_canlyniad_proses JOIN statws_proses AS T3 ON T1.cod_statws_proses  =  T3.cod_statws_proses WHERE T1.id_dogfen  =  0	cre_llif_gwaith_dogfen
SELECT T3.enw_proses FROM prosesau_dogfennau AS T1 JOIN dogfennau AS T2 ON T1.id_dogfen  =  T2.id_dogfen JOIN prosesau_busnes AS T3 ON T1.id_proses  =  T3.id_proses WHERE T2.enw_dogfen  =  "Teithio i Frasil"	cre_llif_gwaith_dogfen
SELECT id_proses ,  count(*) FROM prosesau_dogfennau GROUP BY id_proses	cre_llif_gwaith_dogfen
SELECT count(*) FROM staff_mewn_prosesau WHERE id_dogfen  =  0 AND id_proses  =  9	cre_llif_gwaith_dogfen
SELECT id_staff ,  count(*) FROM staff_mewn_prosesau GROUP BY id_staff	cre_llif_gwaith_dogfen
SELECT cod_rol_staff ,  count(*) FROM staff_mewn_prosesau GROUP BY cod_rol_staff	cre_llif_gwaith_dogfen
SELECT count(DISTINCT cod_rol_staff) FROM staff_mewn_prosesau WHERE id_staff  =  3	cre_llif_gwaith_dogfen
SELECT count(*) FROM asiantaethau	asiantaethau_hysbysebu
SELECT count(*) FROM asiantaethau	asiantaethau_hysbysebu
SELECT id_asiantaeth ,  manylion_asiantaeth FROM asiantaethau	asiantaethau_hysbysebu
SELECT id_asiantaeth ,  manylion_asiantaeth FROM asiantaethau	asiantaethau_hysbysebu
SELECT count(*) FROM cleientiaid	asiantaethau_hysbysebu
SELECT count(*) FROM cleientiaid	asiantaethau_hysbysebu
SELECT id_cleient ,  manylion_cleient FROM cleientiaid	asiantaethau_hysbysebu
SELECT id_cleient ,  manylion_cleient FROM cleientiaid	asiantaethau_hysbysebu
SELECT id_asiantaeth ,  count(*) FROM cleientiaid GROUP BY id_asiantaeth	asiantaethau_hysbysebu
SELECT id_asiantaeth ,  count(*) FROM cleientiaid GROUP BY id_asiantaeth	asiantaethau_hysbysebu
SELECT T1.id_asiantaeth ,  T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN cleientiaid AS T2 ON T1.id_asiantaeth  =  T2.id_asiantaeth GROUP BY T1.id_asiantaeth ORDER BY count(*) DESC LIMIT 1	asiantaethau_hysbysebu
SELECT T1.id_asiantaeth ,  T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN cleientiaid AS T2 ON T1.id_asiantaeth  =  T2.id_asiantaeth GROUP BY T1.id_asiantaeth ORDER BY count(*) DESC LIMIT 1	asiantaethau_hysbysebu
SELECT T1.id_asiantaeth ,  T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN cleientiaid AS T2 ON T1.id_asiantaeth  =  T2.id_asiantaeth GROUP BY T1.id_asiantaeth HAVING count(*)  >=  2	asiantaethau_hysbysebu
SELECT T1.id_asiantaeth ,  T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN cleientiaid AS T2 ON T1.id_asiantaeth  =  T2.id_asiantaeth GROUP BY T1.id_asiantaeth HAVING count(*)  >=  2	asiantaethau_hysbysebu
SELECT T2.manylion_asiantaeth FROM cleientiaid AS T1 JOIN asiantaethau AS T2 ON T1.id_asiantaeth  =  T2.id_asiantaeth WHERE T1.manylion_cleient  =  'Mac'	asiantaethau_hysbysebu
SELECT T2.manylion_asiantaeth FROM cleientiaid AS T1 JOIN asiantaethau AS T2 ON T1.id_asiantaeth  =  T2.id_asiantaeth WHERE T1.manylion_cleient  =  'Mac'	asiantaethau_hysbysebu
SELECT T1.manylion_cleient ,  T2.manylion_asiantaeth FROM cleientiaid AS T1 JOIN asiantaethau AS T2 ON T1.id_asiantaeth  =  T2.id_asiantaeth	asiantaethau_hysbysebu
SELECT T1.manylion_cleient ,  T2.manylion_asiantaeth FROM cleientiaid AS T1 JOIN asiantaethau AS T2 ON T1.id_asiantaeth  =  T2.id_asiantaeth	asiantaethau_hysbysebu
SELECT cod_sic ,  count(*) FROM cleientiaid GROUP BY cod_sic	asiantaethau_hysbysebu
SELECT cod_sic ,  count(*) FROM cleientiaid GROUP BY cod_sic	asiantaethau_hysbysebu
SELECT id_cleient ,  manylion_cleient FROM cleientiaid WHERE cod_sic  =  "Gwael";	asiantaethau_hysbysebu
SELECT id_cleient ,  manylion_cleient FROM cleientiaid WHERE cod_sic  =  "Gwael";	asiantaethau_hysbysebu
SELECT T1.id_asiantaeth ,  T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN cleientiaid AS T2 ON T1.id_asiantaeth  =  T2.id_asiantaeth	asiantaethau_hysbysebu
SELECT T1.id_asiantaeth ,  T1.manylion_asiantaeth FROM asiantaethau AS T1 JOIN cleientiaid AS T2 ON T1.id_asiantaeth  =  T2.id_asiantaeth	asiantaethau_hysbysebu
SELECT id_asiantaeth FROM asiantaethau EXCEPT SELECT id_asiantaeth FROM cleientiaid	asiantaethau_hysbysebu
SELECT id_asiantaeth FROM asiantaethau EXCEPT SELECT id_asiantaeth FROM cleientiaid	asiantaethau_hysbysebu
SELECT count(*) FROM anfonebau	asiantaethau_hysbysebu
SELECT count(*) FROM anfonebau	asiantaethau_hysbysebu
SELECT id_anfoneb ,  statws_anfoneb ,  manylion_anfoneb FROM anfonebau	asiantaethau_hysbysebu
SELECT id_anfoneb ,  statws_anfoneb ,  manylion_anfoneb FROM anfonebau	asiantaethau_hysbysebu
SELECT id_cleient ,  count(*) FROM anfonebau GROUP BY id_cleient	asiantaethau_hysbysebu
SELECT id_cleient ,  count(*) FROM anfonebau GROUP BY id_cleient	asiantaethau_hysbysebu
SELECT T1.id_cleient ,  T2.manylion_cleient FROM anfonebau AS T1 JOIN cleientiaid AS T2 ON T1.id_cleient  =  T2.id_cleient GROUP BY T1.id_cleient ORDER BY count(*) DESC LIMIT 1	asiantaethau_hysbysebu
SELECT T1.id_cleient ,  T2.manylion_cleient FROM anfonebau AS T1 JOIN cleientiaid AS T2 ON T1.id_cleient  =  T2.id_cleient GROUP BY T1.id_cleient ORDER BY count(*) DESC LIMIT 1	asiantaethau_hysbysebu
SELECT id_cleient FROM anfonebau GROUP BY id_cleient HAVING count(*)  >=  2	asiantaethau_hysbysebu
SELECT id_cleient FROM anfonebau GROUP BY id_cleient HAVING count(*)  >=  2	asiantaethau_hysbysebu
SELECT statws_anfoneb ,  count(*) FROM anfonebau GROUP BY statws_anfoneb	asiantaethau_hysbysebu
SELECT statws_anfoneb ,  count(*) FROM anfonebau GROUP BY statws_anfoneb	asiantaethau_hysbysebu
SELECT statws_anfoneb FROM anfonebau GROUP BY statws_anfoneb ORDER BY count(*) DESC LIMIT 1	asiantaethau_hysbysebu
SELECT statws_anfoneb FROM anfonebau GROUP BY statws_anfoneb ORDER BY count(*) DESC LIMIT 1	asiantaethau_hysbysebu
SELECT T1.statws_anfoneb ,  T1.manylion_anfoneb ,  T2.id_cleient ,  T2.manylion_cleient ,  T3.id_asiantaeth ,  T3.manylion_asiantaeth FROM anfonebau AS T1 JOIN cleientiaid AS T2 ON T1.id_cleient  =  T2.id_cleient JOIN asiantaethau AS T3 ON T2.id_asiantaeth  =  T3.id_asiantaeth	asiantaethau_hysbysebu
SELECT T1.statws_anfoneb ,  T1.manylion_anfoneb ,  T2.id_cleient ,  T2.manylion_cleient ,  T3.id_asiantaeth ,  T3.manylion_asiantaeth FROM anfonebau AS T1 JOIN cleientiaid AS T2 ON T1.id_cleient  =  T2.id_cleient JOIN asiantaethau AS T3 ON T2.id_asiantaeth  =  T3.id_asiantaeth	asiantaethau_hysbysebu
SELECT math_cyfarfod ,  manylion_eraill FROM cyfarfodydd	asiantaethau_hysbysebu
SELECT math_cyfarfod ,  manylion_eraill FROM cyfarfodydd	asiantaethau_hysbysebu
SELECT canlyniad_cyfarfod ,  pwrpas_cyfarfod FROM cyfarfodydd	asiantaethau_hysbysebu
SELECT canlyniad_cyfarfod ,  pwrpas_cyfarfod FROM cyfarfodydd	asiantaethau_hysbysebu
SELECT T1.id_taliad ,  T1.manylion_taliad FROM taliadau AS T1 JOIN anfonebau AS T2 ON T1.id_anfoneb  =  T2.id_anfoneb WHERE T2.statws_anfoneb  =  'Gweithio'	asiantaethau_hysbysebu
SELECT T1.id_taliad ,  T1.manylion_taliad FROM taliadau AS T1 JOIN anfonebau AS T2 ON T1.id_anfoneb  =  T2.id_anfoneb WHERE T2.statws_anfoneb  =  'Gweithio'	asiantaethau_hysbysebu
SELECT id_anfoneb ,  statws_anfoneb FROM anfonebau EXCEPT SELECT T1.id_anfoneb ,  T1.statws_anfoneb FROM anfonebau AS T1 JOIN taliadau AS T2 ON T1.id_anfoneb  =  T2.id_anfoneb	asiantaethau_hysbysebu
SELECT id_anfoneb ,  statws_anfoneb FROM anfonebau EXCEPT SELECT T1.id_anfoneb ,  T1.statws_anfoneb FROM anfonebau AS T1 JOIN taliadau AS T2 ON T1.id_anfoneb  =  T2.id_anfoneb	asiantaethau_hysbysebu
SELECT count(*) FROM taliadau	asiantaethau_hysbysebu
SELECT count(*) FROM taliadau	asiantaethau_hysbysebu
SELECT id_taliad ,  id_anfoneb ,  manylion_taliad FROM taliadau	asiantaethau_hysbysebu
SELECT id_taliad ,  id_anfoneb ,  manylion_taliad FROM taliadau	asiantaethau_hysbysebu
SELECT DISTINCT T1.id_anfoneb ,  T1.statws_anfoneb FROM anfonebau AS T1 JOIN taliadau AS T2 ON T1.id_anfoneb  =  T2.id_anfoneb	asiantaethau_hysbysebu
SELECT DISTINCT T1.id_anfoneb ,  T1.statws_anfoneb FROM anfonebau AS T1 JOIN taliadau AS T2 ON T1.id_anfoneb  =  T2.id_anfoneb	asiantaethau_hysbysebu
SELECT id_anfoneb ,  count(*) FROM taliadau GROUP BY id_anfoneb	asiantaethau_hysbysebu
SELECT id_anfoneb ,  count(*) FROM taliadau GROUP BY id_anfoneb	asiantaethau_hysbysebu
SELECT T1.id_anfoneb ,  T2.statws_anfoneb ,  T2.manylion_anfoneb FROM taliadau AS T1 JOIN anfonebau AS T2 ON T1.id_anfoneb  =  T2.id_anfoneb GROUP BY T1.id_anfoneb ORDER BY count(*) DESC LIMIT 1	asiantaethau_hysbysebu
SELECT T1.id_anfoneb ,  T2.statws_anfoneb ,  T2.manylion_anfoneb FROM taliadau AS T1 JOIN anfonebau AS T2 ON T1.id_anfoneb  =  T2.id_anfoneb GROUP BY T1.id_anfoneb ORDER BY count(*) DESC LIMIT 1	asiantaethau_hysbysebu
SELECT count(*) FROM staff	asiantaethau_hysbysebu
SELECT count(*) FROM staff	asiantaethau_hysbysebu
SELECT id_asiantaeth ,  count(*) FROM staff GROUP BY id_asiantaeth	asiantaethau_hysbysebu
SELECT id_asiantaeth ,  count(*) FROM staff GROUP BY id_asiantaeth	asiantaethau_hysbysebu
SELECT T1.id_asiantaeth ,  T2.manylion_asiantaeth FROM staff AS T1 JOIN asiantaethau AS T2 ON T1.id_asiantaeth  =  T2.id_asiantaeth GROUP BY T1.id_asiantaeth ORDER BY count(*) DESC LIMIT 1	asiantaethau_hysbysebu
SELECT T1.id_asiantaeth ,  T2.manylion_asiantaeth FROM staff AS T1 JOIN asiantaethau AS T2 ON T1.id_asiantaeth  =  T2.id_asiantaeth GROUP BY T1.id_asiantaeth ORDER BY count(*) DESC LIMIT 1	asiantaethau_hysbysebu
SELECT canlyniad_cyfarfod ,  count(*) FROM cyfarfodydd GROUP BY canlyniad_cyfarfod	asiantaethau_hysbysebu
SELECT canlyniad_cyfarfod ,  count(*) FROM cyfarfodydd GROUP BY canlyniad_cyfarfod	asiantaethau_hysbysebu
SELECT id_cleient ,  count(*) FROM cyfarfodydd GROUP BY id_cleient	asiantaethau_hysbysebu
SELECT id_cleient ,  count(*) FROM cyfarfodydd GROUP BY id_cleient	asiantaethau_hysbysebu
SELECT math_cyfarfod ,  count(*) FROM cyfarfodydd GROUP BY math_cyfarfod	asiantaethau_hysbysebu
SELECT math_cyfarfod ,  count(*) FROM cyfarfodydd GROUP BY math_cyfarfod	asiantaethau_hysbysebu
SELECT T1.id_cyfarfod ,  T1.canlyniad_cyfarfod ,  T1.math_cyfarfod ,  T2.manylion_cleient FROM cyfarfodydd AS T1 JOIN cleientiaid AS T2 ON T1.id_cleient  =  T2.id_cleient	asiantaethau_hysbysebu
SELECT T1.id_cyfarfod ,  T1.canlyniad_cyfarfod ,  T1.math_cyfarfod ,  T2.manylion_cleient FROM cyfarfodydd AS T1 JOIN cleientiaid AS T2 ON T1.id_cleient  =  T2.id_cleient	asiantaethau_hysbysebu
SELECT id_cyfarfod ,  count(*) FROM staff_mewn_cyfarfodydd GROUP BY id_cyfarfod	asiantaethau_hysbysebu
SELECT id_cyfarfod ,  count(*) FROM staff_mewn_cyfarfodydd GROUP BY id_cyfarfod	asiantaethau_hysbysebu
SELECT id_staff ,  count(*) FROM staff_mewn_cyfarfodydd GROUP BY id_staff ORDER BY count(*) ASC LIMIT 1;	asiantaethau_hysbysebu
SELECT id_staff ,  count(*) FROM staff_mewn_cyfarfodydd GROUP BY id_staff ORDER BY count(*) ASC LIMIT 1;	asiantaethau_hysbysebu
SELECT count(DISTINCT id_staff) FROM staff_mewn_cyfarfodydd	asiantaethau_hysbysebu
SELECT count(DISTINCT id_staff) FROM staff_mewn_cyfarfodydd	asiantaethau_hysbysebu
SELECT count(*) FROM staff WHERE id_staff NOT IN ( SELECT id_staff FROM staff_mewn_cyfarfodydd )	asiantaethau_hysbysebu
SELECT count(*) FROM staff WHERE id_staff NOT IN ( SELECT id_staff FROM staff_mewn_cyfarfodydd )	asiantaethau_hysbysebu
SELECT T1.id_cleient ,  T1.manylion_cleient FROM cleientiaid AS T1 JOIN cyfarfodydd AS T2 ON T1.id_cleient  =  T2.id_cleient UNION SELECT T1.id_cleient ,  T1.manylion_cleient FROM cleientiaid AS T1 JOIN anfonebau AS T2 ON T1.id_cleient  =  T2.id_cleient	asiantaethau_hysbysebu
SELECT T1.id_cleient ,  T1.manylion_cleient FROM cleientiaid AS T1 JOIN cyfarfodydd AS T2 ON T1.id_cleient  =  T2.id_cleient UNION SELECT T1.id_cleient ,  T1.manylion_cleient FROM cleientiaid AS T1 JOIN anfonebau AS T2 ON T1.id_cleient  =  T2.id_cleient	asiantaethau_hysbysebu
SELECT id_staff ,  manylion_staff FROM staff WHERE manylion_staff LIKE "%s%" GROUP BY id_staff HAVING count(*)  >=  1	asiantaethau_hysbysebu
SELECT id_staff ,  manylion_staff FROM staff WHERE manylion_staff LIKE "%s%" GROUP BY id_staff HAVING count(*)  >=  1	asiantaethau_hysbysebu
SELECT T1.id_cleient ,  T1.cod_sic ,  T1.id_asiantaeth FROM cleientiaid AS T1 JOIN cyfarfodydd AS T2 ON T1.id_cleient  =  T2.id_cleient GROUP BY T1.id_cleient HAVING count(*)  =  1 INTERSECT SELECT T1.id_cleient ,  T1.cod_sic ,  T1.id_asiantaeth FROM cleientiaid AS T1 JOIN anfonebau AS T2 ON T1.id_cleient  =  T2.id_cleient	asiantaethau_hysbysebu
SELECT T1.id_cleient ,  T1.cod_sic ,  T1.id_asiantaeth FROM cleientiaid AS T1 JOIN cyfarfodydd AS T2 ON T1.id_cleient  =  T2.id_cleient GROUP BY T1.id_cleient HAVING count(*)  =  1 INTERSECT SELECT T1.id_cleient ,  T1.cod_sic ,  T1.id_asiantaeth FROM cleientiaid AS T1 JOIN anfonebau AS T2 ON T1.id_cleient  =  T2.id_cleient	asiantaethau_hysbysebu
SELECT T1.dyddiad_ac_amser_dechrau ,  T1.dyddiad_ac_amser_gorffen ,  T2.manylion_cleient ,  T4.manylion_staff FROM cyfarfodydd AS T1 JOIN cleientiaid AS T2 ON T1.id_cleient  =  T2.id_cleient JOIN staff_mewn_cyfarfodydd AS T3 ON T1.id_cyfarfod  =  T3.id_cyfarfod JOIN staff AS T4 ON T3.id_staff  =  T4.id_staff	asiantaethau_hysbysebu
SELECT T1.dyddiad_ac_amser_dechrau ,  T1.dyddiad_ac_amser_gorffen ,  T2.manylion_cleient ,  T4.manylion_staff FROM cyfarfodydd AS T1 JOIN cleientiaid AS T2 ON T1.id_cleient  =  T2.id_cleient JOIN staff_mewn_cyfarfodydd AS T3 ON T1.id_cyfarfod  =  T3.id_cyfarfod JOIN staff AS T4 ON T3.id_staff  =  T4.id_staff	asiantaethau_hysbysebu
