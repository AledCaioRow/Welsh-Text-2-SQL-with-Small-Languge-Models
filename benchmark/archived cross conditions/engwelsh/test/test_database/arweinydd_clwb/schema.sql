CREATE TABLE "aelod" (
"id_aelod" int,
"enw" text,
"cenedligrwydd" text,
"oedran" int,
PRIMARY KEY ("id_aelod")
);
CREATE TABLE "clwb" (
"id_clwb" int,
"safle_cyffredinol" int,
"arweinydd_tim" text,
"enw_clwb" text,
PRIMARY KEY ("id_clwb")
);
CREATE TABLE "arweinydd_clwb" (
"id_clwb" int,
"id_aelod" int,
"blwyddyn_ymuno" text,
PRIMARY KEY ("id_clwb","id_aelod"),
FOREIGN KEY ("id_clwb") REFERENCES "clwb"("id_clwb"),
FOREIGN KEY ("id_aelod") REFERENCES "aelod"("id_aelod")
);
