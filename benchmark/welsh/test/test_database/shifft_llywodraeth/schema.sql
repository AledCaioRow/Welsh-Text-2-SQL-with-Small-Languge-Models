CREATE TABLE "gwasanaethau" (
"id_gwasanaeth" INTEGER NOT NULL,
"manylion_gwasanaeth" VARCHAR(255),
PRIMARY KEY ("id_gwasanaeth")
);
CREATE TABLE "cwsmeriaid" (
"id_cwsmer" INTEGER NOT NULL,
"manylion_cwsmer" VARCHAR(255) NOT NULL,
PRIMARY KEY ("id_cwsmer")
);
CREATE TABLE "sianeli" (
"id_sianel" INTEGER NOT NULL,
"manylion_sianel" VARCHAR(255) NOT NULL,
PRIMARY KEY ("id_sianel")
);
CREATE TABLE "cwsmeriaid_a_gwasanaethau" (
"id_cwsmeriaid_a_gwasanaethau" INTEGER NOT NULL,
"id_cwsmer" INTEGER,
"id_gwasanaeth" INTEGER,
"manylion_cwsmeriaid_a_gwasanaethau" CHAR(15) NOT NULL,
PRIMARY KEY ("id_cwsmeriaid_a_gwasanaethau"),
FOREIGN KEY ("id_gwasanaeth") REFERENCES "gwasanaethau" ("id_gwasanaeth"),
FOREIGN KEY ("id_cwsmer") REFERENCES "cwsmeriaid" ("id_cwsmer")
);
CREATE TABLE "rhyngweithiadau_cwsmer" (
"id_rhyngweithiad_cwsmer" INTEGER NOT NULL,
"id_sianel" INTEGER,
"id_cwsmer" INTEGER,
"id_gwasanaeth" INTEGER,
"cod_statws" CHAR(15),
"manylion_gwasanaethau_a_sianeli" VARCHAR(255),
PRIMARY KEY ("id_rhyngweithiad_cwsmer"),
FOREIGN KEY ("id_gwasanaeth") REFERENCES "gwasanaethau" ("id_gwasanaeth"),
FOREIGN KEY ("id_sianel") REFERENCES "sianeli" ("id_sianel"),
FOREIGN KEY ("id_cwsmer") REFERENCES "cwsmeriaid" ("id_cwsmer")
);
CREATE TABLE "platfform_integreiddio" (
"id_platfform_integreiddio" INTEGER NOT NULL,
"id_rhyngweithiad_cwsmer" INTEGER NOT NULL,
"manylion_platfform_integreiddio" VARCHAR(255) NOT NULL,
PRIMARY KEY ("id_platfform_integreiddio"),
FOREIGN KEY ("id_rhyngweithiad_cwsmer") REFERENCES "rhyngweithiadau_cwsmer" ("id_rhyngweithiad_cwsmer")
);
CREATE TABLE "haen_ddadansoddol" (
"id_dadansoddol" INTEGER NOT NULL,
"id_cwsmeriaid_a_gwasanaethau" VARCHAR(40) NOT NULL,
"adnabod_patrymau" VARCHAR(255) NOT NULL,
"cod_math_haen_ddadansoddol" CHAR(15),
PRIMARY KEY ("id_dadansoddol"),
FOREIGN KEY ("id_cwsmeriaid_a_gwasanaethau") REFERENCES "cwsmeriaid_a_gwasanaethau" ("id_cwsmeriaid_a_gwasanaethau")
);
