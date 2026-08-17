CREATE TABLE "myfyrwyr" (
"id_myfyriwr" INTEGER NOT NULL,
"data_bywgraffyddol" VARCHAR(255) NOT NULL,
"manylion_myfyriwr" VARCHAR(255) NOT NULL,
PRIMARY KEY ("id_myfyriwr")
);
CREATE TABLE "trawsgrifiadau" (
"id_trawsgrifiad" INTEGER NOT NULL,
"id_myfyriwr" INTEGER NOT NULL,
"dyddiad_trawsgrifiad" DATETIME(3),
"manylion_trawsgrifiad" VARCHAR(255) NOT NULL,
PRIMARY KEY ("id_trawsgrifiad"),
FOREIGN KEY ("id_myfyriwr") REFERENCES "myfyrwyr" ("id_myfyriwr")
);
CREATE TABLE "monitro_ymddygiad" (
"id_monitro_ymddygiad" INTEGER NOT NULL,
"id_myfyriwr" INTEGER NOT NULL,
"manylion_monitro_ymddygiad" VARCHAR(255) NOT NULL,
PRIMARY KEY ("id_monitro_ymddygiad"),
FOREIGN KEY ("id_myfyriwr") REFERENCES "myfyrwyr" ("id_myfyriwr")
);
CREATE TABLE "cyfeiriadau" (
"id_cyfeiriad" INTEGER NOT NULL,
"manylion_cyfeiriad" VARCHAR(255) NOT NULL,
PRIMARY KEY ("id_cyfeiriad")
);
CREATE TABLE "mathau_digwyddiad_cyfeirio" (
"cod_math_digwyddiad" CHAR(10) NOT NULL,
"disgrifiad_math_digwyddiad" VARCHAR(255) NOT NULL,
PRIMARY KEY ("cod_math_digwyddiad")
);
CREATE TABLE "math_cyflawniad_cyfeirio" (
"cod_math_cyflawniad" CHAR(15) NOT NULL,
"disgrifiad_math_cyflawniad" VARCHAR(80),
PRIMARY KEY ("cod_math_cyflawniad")
);
CREATE TABLE "mathau_cyfeiriad_cyfeirio" (
"cod_math_cyfeiriad" CHAR(10) NOT NULL,
"disgrifiad_math_cyfeiriad" VARCHAR(255) NOT NULL,
PRIMARY KEY ("cod_math_cyfeiriad")
);
CREATE TABLE "math_cadwn_ol_cyfeirio" (
"cod_math_cadwn_ol" CHAR(10) NOT NULL,
"disgrifiad_math_cadwn_ol" VARCHAR(80),
PRIMARY KEY ("cod_math_cadwn_ol")
);
CREATE TABLE "digwyddiadau_myfyriwr" (
"id_digwyddiad" INTEGER NOT NULL,
"cod_math_digwyddiad" CHAR(10) NOT NULL,
"id_myfyriwr" INTEGER NOT NULL,
"dyddiad_digwyddiad" DATETIME(3),
"manylion_eraill" VARCHAR(255) NOT NULL,
PRIMARY KEY ("id_digwyddiad"),
FOREIGN KEY ("id_myfyriwr") REFERENCES "myfyrwyr" ("id_myfyriwr"),
FOREIGN KEY ("cod_math_digwyddiad") REFERENCES "mathau_digwyddiad_cyfeirio" ("cod_math_digwyddiad")
);
CREATE TABLE "athrawon" (
"id_athro" INTEGER NOT NULL,
"manylion_athro" VARCHAR(255),
PRIMARY KEY ("id_athro")
);
CREATE TABLE "benthyciadau_myfyriwr" (
"id_benthyciad_myfyriwr" INTEGER NOT NULL,
"id_myfyriwr" INTEGER NOT NULL,
"dyddiad_benthyciad" DATETIME(3),
"swm_benthyciad" DECIMAL(15,4),
"manylion_eraill" VARCHAR(255),
PRIMARY KEY ("id_benthyciad_myfyriwr"),
FOREIGN KEY ("id_myfyriwr") REFERENCES "myfyrwyr" ("id_myfyriwr")
);
CREATE TABLE "dosbarthiadau" (
"id_dosbarth" INTEGER NOT NULL,
"id_myfyriwr" INTEGER NOT NULL,
"id_athro" INTEGER NOT NULL,
"manylion_dosbarth" VARCHAR(255) NOT NULL,
PRIMARY KEY ("id_dosbarth"),
FOREIGN KEY ("id_myfyriwr") REFERENCES "myfyrwyr" ("id_myfyriwr"),
FOREIGN KEY ("id_athro") REFERENCES "athrawon" ("id_athro")
);
CREATE TABLE "cyfeiriadau_myfyrwyr" (
"id_cyfeiriad_myfyriwr" INTEGER NOT NULL,
"id_cyfeiriad" INTEGER NOT NULL,
"cod_math_cyfeiriad" CHAR(10) NOT NULL,
"id_myfyriwr" INTEGER NOT NULL,
"dyddiad_o" DATETIME(3),
"dyddiad_tan" DATETIME(3),
PRIMARY KEY ("id_cyfeiriad_myfyriwr"),
FOREIGN KEY ("id_myfyriwr") REFERENCES "myfyrwyr" ("id_myfyriwr"),
FOREIGN KEY ("id_cyfeiriad") REFERENCES "cyfeiriadau" ("id_cyfeiriad"),
FOREIGN KEY ("cod_math_cyfeiriad") REFERENCES "mathau_cyfeiriad_cyfeirio" ("cod_math_cyfeiriad")
);
CREATE TABLE "cadwn_ol" (
"id_cadwn_ol" INTEGER NOT NULL,
"cod_math_cadwn_ol" CHAR(10) NOT NULL,
"id_myfyriwr" INTEGER NOT NULL,
"dyddiad_ac_amser_dechrau_cadwn_ol" DATETIME(3),
"dyddiad_ac_amser_gorffen_cadwn_ol" DATETIME(3),
"crynodeb_cadwn_ol" VARCHAR(255),
"manylion_eraill" VARCHAR(255),
PRIMARY KEY ("id_cadwn_ol"),
FOREIGN KEY ("id_myfyriwr") REFERENCES "myfyrwyr" ("id_myfyriwr"),
FOREIGN KEY ("cod_math_cadwn_ol") REFERENCES "math_cadwn_ol_cyfeirio" ("cod_math_cadwn_ol")
);
CREATE TABLE "cyflawniadau" (
"id_cyflawniad" INTEGER NOT NULL,
"cod_math_cyflawniad" CHAR(15) NOT NULL,
"id_myfyriwr" INTEGER NOT NULL,
"dyddiad_cyflawniad" DATETIME(3),
"manylion_cyflawniad" VARCHAR(255),
"manylion_eraill" VARCHAR(255),
PRIMARY KEY ("id_cyflawniad"),
FOREIGN KEY ("id_myfyriwr") REFERENCES "myfyrwyr" ("id_myfyriwr"),
FOREIGN KEY ("cod_math_cyflawniad") REFERENCES "math_cyflawniad_cyfeirio" ("cod_math_cyflawniad")
);
