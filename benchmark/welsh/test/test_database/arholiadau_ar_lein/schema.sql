CREATE TABLE "myfyrwyr" (
"id_myfyriwr" INTEGER NOT NULL,
"enw_cyntaf" VARCHAR(255),
"enw_canol" VARCHAR(255),
"cyfenw" VARCHAR(255),
"rhywedd_mfu" CHAR(1),
"cyfeiriad_myfyriwr" VARCHAR(255),
"cyfeiriad_e_bost" VARCHAR(255),
"ffon_symudol" VARCHAR(255),
"ffon_cartref" VARCHAR(255),
PRIMARY KEY ("id_myfyriwr")
);
CREATE TABLE "cwestiynau" (
"id_cwestiwn" INTEGER NOT NULL,
"cod_math_cwestiwn" VARCHAR(15) NOT NULL,
"testun_cwestiwn" VARCHAR(255),
PRIMARY KEY ("id_cwestiwn")
);
CREATE TABLE "arholiadau" (
"id_arholiad" INTEGER NOT NULL,
"cod_pwnc" CHAR(15) NOT NULL,
"dyddiad_arholiad" DATETIME,
"enw_arholiad" VARCHAR(255),
PRIMARY KEY ("id_arholiad")
);
CREATE TABLE "cwestiynau_mewn_arholiadau" (
"id_arholiad" INTEGER NOT NULL,
"id_cwestiwn" INTEGER NOT NULL,
PRIMARY KEY ("id_arholiad", "id_cwestiwn"),
FOREIGN KEY ("id_cwestiwn") REFERENCES "cwestiynau" ("id_cwestiwn"),
FOREIGN KEY ("id_arholiad") REFERENCES "arholiadau" ("id_arholiad")
);
CREATE TABLE "atebion_dilys" (
"id_ateb_dilys" INTEGER NOT NULL,
"id_cwestiwn" INTEGER NOT NULL,
"testun_ateb_dilys" VARCHAR(255),
PRIMARY KEY ("id_ateb_dilys"),
FOREIGN KEY ("id_cwestiwn") REFERENCES "cwestiynau" ("id_cwestiwn")
);
CREATE TABLE "atebion_myfyriwr" (
"id_ateb_myfyriwr" INTEGER NOT NULL,
"id_arholiad" INTEGER NOT NULL,
"id_cwestiwn" INTEGER NOT NULL,
"id_myfyriwr" INTEGER NOT NULL,
"dyddiad_ateb" DATETIME,
"sylwadau" VARCHAR(255),
"boddhaol_yn" VARCHAR(1),
"testun_ateb_myfyriwr" VARCHAR(255),
PRIMARY KEY ("id_ateb_myfyriwr"),
FOREIGN KEY ("id_myfyriwr") REFERENCES "myfyrwyr" ("id_myfyriwr"),
FOREIGN KEY ("id_arholiad", "id_cwestiwn") REFERENCES "cwestiynau_mewn_arholiadau" ("id_arholiad","id_cwestiwn")
);
CREATE TABLE "asesiadau_myfyriwr" (
"id_ateb_myfyriwr" VARCHAR(100) NOT NULL,
"id_ateb_dilys" INTEGER NOT NULL,
"testun_ateb_myfyriwr" VARCHAR(255),
"boddhaol_yn" CHAR(1),
"asesiad" VARCHAR(40),
PRIMARY KEY ("id_ateb_myfyriwr"),
FOREIGN KEY ("id_ateb_dilys") REFERENCES "atebion_dilys" ("id_ateb_dilys")
);
