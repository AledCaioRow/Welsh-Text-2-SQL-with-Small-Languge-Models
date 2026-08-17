CREATE TABLE "cynhyrchion" (
"id_cynnyrch" INTEGER PRIMARY KEY,
"cod_math_cynnyrch" VARCHAR(15),
"enw_cynnyrch" VARCHAR(80),
"pris_cynnyrch" DOUBLE NULL
);
CREATE TABLE "cyfeiriadau" (
"id_cyfeiriad" INTEGER PRIMARY KEY,
"manylion_cyfeiriad" VARCHAR(255)
);
CREATE TABLE "cwsmeriaid" (
"id_cwsmer" INTEGER PRIMARY KEY,
"id_cyfeiriad" INTEGER NOT NULL,
"cod_dull_talu" VARCHAR(15),
"rhif_cwsmer" VARCHAR(20),
"enw_cwsmer" VARCHAR(80),
"cyfeiriad_cwsmer" VARCHAR(255),
"ffon_cwsmer" VARCHAR(80),
"e_bost_cwsmer" VARCHAR(80)
);
CREATE TABLE "archebion_cwsmeriaid" (
"id_archeb" INTEGER PRIMARY KEY,
"id_cwsmer" INTEGER NOT NULL,
"dyddiad_archeb" DATETIME NOT NULL,
"cod_statws_archeb" VARCHAR(15),
FOREIGN KEY ("id_cwsmer" ) REFERENCES "cwsmeriaid"("id_cwsmer" )
);
CREATE TABLE "eitemau_archeb" (
"id_eitem_archeb" INTEGER NOT NULL ,
"id_archeb" INTEGER NOT NULL,
"id_cynnyrch" INTEGER NOT NULL,
"maint_archeb" VARCHAR(80),
FOREIGN KEY ("id_archeb" ) REFERENCES "archebion_cwsmeriaid"("id_archeb" ),
FOREIGN KEY ("id_cynnyrch" ) REFERENCES "cynhyrchion"("id_cynnyrch" )
);
