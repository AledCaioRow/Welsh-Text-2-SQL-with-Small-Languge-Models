CREATE TABLE "sianel" (
"id_sianel" int,
"enw" text,
"sianel_ddaearol_analog" text,
"sianel_ddaearol_ddigidol" text,
"rhyngrwyd" text,
PRIMARY KEY ("id_sianel")
);
CREATE TABLE "cyfarwyddwr" (
"id_cyfarwyddwr" int,
"enw" text,
"oedran" int,
PRIMARY KEY ("id_cyfarwyddwr")
);
CREATE TABLE "rhaglen" (
"id_rhaglen" int,
"blwyddyn_dechrau" real,
"teitl" text,
"id_cyfarwyddwr" int,
"id_sianel" int,
PRIMARY KEY ("id_rhaglen"),
FOREIGN KEY ("id_cyfarwyddwr") REFERENCES "cyfarwyddwr"("id_cyfarwyddwr"),
FOREIGN KEY ("id_sianel") REFERENCES "sianel"("id_sianel")
);
CREATE TABLE "gweinyddiaeth_cyfarwyddwr" (
"id_cyfarwyddwr" int,
"id_sianel" int,
"air_cyfarwyddwr_cyntaf" bool,
PRIMARY KEY ("id_cyfarwyddwr","id_sianel"),
FOREIGN KEY ("id_cyfarwyddwr") REFERENCES "cyfarwyddwr"("id_cyfarwyddwr"),
FOREIGN KEY ("id_sianel") REFERENCES "sianel"("id_sianel")
);
