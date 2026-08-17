CREATE TABLE "is_setiau_dogfen" (
"id_is_set_dogfen" INTEGER NOT NULL,
"enw_is_set_dogfen" VARCHAR(255) NOT NULL,
"manylion_is_set_dogfen" VARCHAR(255) NOT NULL,
PRIMARY KEY ("id_is_set_dogfen")
);
CREATE TABLE "is_setiau_casgliad" (
"id_is_set_casgliad" INTEGER NOT NULL,
"enw_is_set_casgliad" VARCHAR(255) NOT NULL,
"manylion_is_set_casgliad" VARCHAR(255) NOT NULL,
PRIMARY KEY ("id_is_set_casgliad")
);
CREATE TABLE "gwrthrychau_dogfen" (
"id_gwrthrych_dogfen" INTEGER NOT NULL,
"id_gwrthrych_dogfen_rhiant" INTEGER,
"perchennog" VARCHAR(255),
"disgrifiad" VARCHAR(255),
"manylion_eraill" VARCHAR(255),
PRIMARY KEY ("id_gwrthrych_dogfen")
);
CREATE TABLE "casgliadau" (
"id_casgliad" INTEGER NOT NULL,
"id_casgliad_rhiant" INTEGER,
"enw_casgliad" VARCHAR(255),
"disgrifiad_casgliad" VARCHAR(255),
PRIMARY KEY ("id_casgliad")
);
CREATE TABLE "dogfennau_mewn_casgliadau" (
"id_gwrthrych_dogfen" INTEGER NOT NULL,
"id_casgliad" INTEGER NOT NULL,
PRIMARY KEY ("id_gwrthrych_dogfen", "id_casgliad"),
FOREIGN KEY ("id_gwrthrych_dogfen") REFERENCES "gwrthrychau_dogfen" ("id_gwrthrych_dogfen"),
FOREIGN KEY ("id_casgliad") REFERENCES "casgliadau" ("id_casgliad")
);
CREATE TABLE "aelodau_is_set_dogfen" (
"id_gwrthrych_dogfen" INTEGER NOT NULL,
"id_gwrthrych_dogfen_cysylltiedig" INTEGER NOT NULL,
"id_is_set_dogfen" INTEGER NOT NULL,
PRIMARY KEY ("id_gwrthrych_dogfen", "id_gwrthrych_dogfen_cysylltiedig"),
FOREIGN KEY ("id_gwrthrych_dogfen") REFERENCES "gwrthrychau_dogfen" ("id_gwrthrych_dogfen"),
FOREIGN KEY ("id_gwrthrych_dogfen_cysylltiedig") REFERENCES "gwrthrychau_dogfen"
("id_gwrthrych_dogfen"),
FOREIGN KEY ("id_is_set_dogfen") REFERENCES "is_setiau_dogfen" ("id_is_set_dogfen")
);
CREATE TABLE "aelodau_is_set_casgliad" (
"id_casgliad" INTEGER NOT NULL,
"id_casgliad_cysylltiedig" INTEGER NOT NULL,
"id_is_set_casgliad" INTEGER NOT NULL,
PRIMARY KEY ("id_casgliad", "id_casgliad_cysylltiedig"),
FOREIGN KEY ("id_casgliad") REFERENCES "casgliadau" ("id_casgliad"),
FOREIGN KEY ("id_casgliad_cysylltiedig") REFERENCES "casgliadau" ("id_casgliad"),
FOREIGN KEY ("id_is_set_casgliad") REFERENCES "is_setiau_casgliad" ("id_is_set_casgliad")
);
