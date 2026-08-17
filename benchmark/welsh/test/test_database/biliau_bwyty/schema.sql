CREATE TABLE "cwsmer" (
"id_cwsmer" int,
"enw" text,
"cenedligrwydd" text,
"credyd_cerdyn" real,
"lefel_aelodaeth" int,
PRIMARY KEY ("id_cwsmer")
);
CREATE TABLE "cangen" (
"id_cangen" int,
"rheolwr" text,
"blynyddoedd_ar_agor" int,
"lleoliad_y_swyddfa" text,
PRIMARY KEY ("id_cangen")
);
CREATE TABLE "archeb_cwsmer" (
"id_cwsmer" int,
"id_cangen" int,
"enw_saig" text,
"maint" int,
PRIMARY KEY ("id_cwsmer","id_cangen","enw_saig"),
FOREIGN KEY ("id_cwsmer") REFERENCES "cwsmer"("id_cwsmer"),
FOREIGN KEY ("id_cangen") REFERENCES "cangen"("id_cangen")
);
