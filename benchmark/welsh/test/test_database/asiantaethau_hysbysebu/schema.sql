CREATE TABLE "asiantaethau" (
"id_asiantaeth" INTEGER PRIMARY KEY,
"manylion_asiantaeth" VARCHAR(255) NOT NULL
);
CREATE TABLE "staff" (
"id_staff" INTEGER PRIMARY KEY,
"id_asiantaeth" INTEGER NOT NULL,
"manylion_staff" VARCHAR(255) NOT NULL
);
CREATE TABLE "cleientiaid" (
"id_cleient" INTEGER PRIMARY KEY,
"id_asiantaeth" INTEGER NOT NULL,
"cod_sic" VARCHAR(10) NOT NULL,
"manylion_cleient" VARCHAR(255) NOT NULL,
FOREIGN KEY ("id_asiantaeth" ) REFERENCES "asiantaethau"("id_asiantaeth" )
);
CREATE TABLE "anfonebau" (
"id_anfoneb" INTEGER PRIMARY KEY,
"id_cleient" INTEGER NOT NULL,
"statws_anfoneb" VARCHAR(10) NOT NULL,
"manylion_anfoneb" VARCHAR(255) NOT NULL,
FOREIGN KEY ("id_cleient" ) REFERENCES "cleientiaid"("id_cleient" )
);
CREATE TABLE "cyfarfodydd" (
"id_cyfarfod" INTEGER PRIMARY KEY,
"id_cleient" INTEGER NOT NULL,
"canlyniad_cyfarfod" VARCHAR(10) NOT NULL,
"math_cyfarfod" VARCHAR(10) NOT NULL,
"biladwy_ie_na" VARCHAR(1),
"dyddiad_ac_amser_dechrau" DATETIME,
"dyddiad_ac_amser_gorffen" DATETIME,
"pwrpas_cyfarfod" VARCHAR(255),
"manylion_eraill" VARCHAR(255) NOT NULL,
FOREIGN KEY ("id_cleient" ) REFERENCES "cleientiaid"("id_cleient" )
);
CREATE TABLE "taliadau" (
"id_taliad" INTEGER NOT NULL ,
"id_anfoneb" INTEGER NOT NULL,
"manylion_taliad" VARCHAR(255) NOT NULL,
FOREIGN KEY ("id_anfoneb" ) REFERENCES "anfonebau"("id_anfoneb" )
);
CREATE TABLE "staff_mewn_cyfarfodydd" (
"id_cyfarfod" INTEGER NOT NULL,
"id_staff" INTEGER NOT NULL,
FOREIGN KEY ("id_cyfarfod" ) REFERENCES "cyfarfodydd"("id_cyfarfod" ),
FOREIGN KEY ("id_staff" ) REFERENCES "staff"("id_staff" )
);
