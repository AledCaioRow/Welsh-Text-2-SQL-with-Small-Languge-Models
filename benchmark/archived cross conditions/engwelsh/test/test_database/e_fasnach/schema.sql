CREATE TABLE "cynhyrchion" (
"id_cynnyrch" INTEGER PRIMARY KEY ,
"id_cynnyrch_rhiant" INTEGER,
"enw_cynnyrch" VARCHAR(80),
"pris_cynnyrch" DECIMAL(19,4) DEFAULT 0,
"lliw_cynnyrch" VARCHAR(50),
"maint_cynnyrch" VARCHAR(50),
"disgrifiad_cynnyrch" VARCHAR(255)
);
CREATE TABLE "cwsmeriaid" (
"id_cwsmer" INTEGER PRIMARY KEY,
"cod_rhyw" VARCHAR(1) NOT NULL,
"enw_cyntaf_cwsmer" VARCHAR(50),
"llythyren_ganol_cwsmer" VARCHAR(1),
"cyfenw_cwsmer" VARCHAR(50),
"cyfeiriad_e_bost" VARCHAR(255),
"enw_mewngofnodi" VARCHAR(80),
"cyfrinair_mewngofnodi" VARCHAR(20),
"rhif_ffon" VARCHAR(255),
"llinell_gyfeiriad_1" VARCHAR(255),
"tref_dinas" VARCHAR(50),
"sir" VARCHAR(50),
"gwlad" VARCHAR(50)
);
CREATE TABLE "dulliau_talu_cwsmer" (
"id_cwsmer" INTEGER NOT NULL,
"cod_dull_talu" VARCHAR(10) NOT NULL,
FOREIGN KEY ("id_cwsmer" ) REFERENCES "cwsmeriaid"("id_cwsmer" )
);
CREATE TABLE "anfonebau" (
"rhif_anfoneb" INTEGER PRIMARY KEY,
"cod_statws_anfoneb" VARCHAR(10) NOT NULL,
"dyddiad_anfoneb" DATETIME
);
CREATE TABLE "archebion" (
"id_archeb" INTEGER PRIMARY KEY,
"id_cwsmer" INTEGER NOT NULL,
"cod_statws_archeb" VARCHAR(10) NOT NULL,
"dyddiad_gosod_archeb" DATETIME NOT NULL,
FOREIGN KEY ("id_cwsmer" ) REFERENCES "cwsmeriaid"("id_cwsmer" )
);
CREATE TABLE "eitemau_archeb" (
"id_eitem_archeb" INTEGER PRIMARY KEY ,
"id_cynnyrch" INTEGER NOT NULL,
"id_archeb" INTEGER NOT NULL,
"cod_statws_eitem_archeb" VARCHAR(10) NOT NULL,
FOREIGN KEY ("id_cynnyrch" ) REFERENCES "cynhyrchion"("id_cynnyrch" ),
FOREIGN KEY ("id_archeb" ) REFERENCES "archebion"("id_archeb" )
);
CREATE TABLE "llwythi" (
"id_llwyth" INTEGER PRIMARY KEY,
"id_archeb" INTEGER NOT NULL,
"rhif_anfoneb" INTEGER NOT NULL,
"rhif_olrhain_llwyth" VARCHAR(80),
"dyddiad_llwyth" DATETIME,
FOREIGN KEY ("rhif_anfoneb" ) REFERENCES "anfonebau"("rhif_anfoneb" ),
FOREIGN KEY ("id_archeb" ) REFERENCES "archebion"("id_archeb" )
);
CREATE TABLE "eitemau_llwyth" (
"id_llwyth" INTEGER NOT NULL,
"id_eitem_archeb" INTEGER NOT NULL,
PRIMARY KEY ("id_llwyth","id_eitem_archeb"),
FOREIGN KEY ("id_llwyth" ) REFERENCES "llwythi"("id_llwyth" ),
FOREIGN KEY ("id_eitem_archeb" ) REFERENCES "eitemau_archeb"("id_eitem_archeb" )
);
