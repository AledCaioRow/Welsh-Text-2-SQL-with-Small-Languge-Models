CREATE TABLE "awdur" (
"id_awdur" int,
"enw" text,
"oedran" int,
"rhyw" text,
PRIMARY KEY ("id_awdur")
);
CREATE TABLE "gwasg" (
"id_gwasg" int,
"enw" text,
"elw_misol_biliwn" real,
"elw_blynyddol_biliwn" real,
PRIMARY KEY ("id_gwasg")
);
CREATE TABLE "llyfr" (
"id_llyfr" int,
"teitl" text,
"cyfres_lyfrau" text,
"id_awdur" int,
"id_gwasg" int,
"swm_gwerthiant" text,
"dyddiad_rhyddhau" text,
PRIMARY KEY ("id_llyfr"),
FOREIGN KEY ("id_awdur") REFERENCES "awdur"("id_awdur"),
FOREIGN KEY ("id_gwasg") REFERENCES "gwasg"("id_gwasg")
);
