CREATE TABLE "prifysgol" (
"id_prifysgol" int,
"enw_prifysgol" text,
"dinas" text,
"talaith" text,
"enw_tim" text,
"cysylltiad" text,
"cofrestriad" int,
"cynhadledd_gartref" text,
PRIMARY KEY ("id_prifysgol")
);
CREATE TABLE "safle_cyffredinol" (
"safle" int,
"id_prifysgol" int,
"pwynt_enw_da" int,
"pwynt_ymchwil" int,
"pwynt_dyfynnu" int,
"cyfanswm" int,
PRIMARY KEY ("id_prifysgol"),
FOREIGN KEY ("id_prifysgol") REFERENCES "prifysgol"("id_prifysgol")
);
CREATE TABLE "prif_bwnc" (
"id_prif_bwnc" int,
"enw_prif_bwnc" text,
"cod_prif_bwnc" int,
PRIMARY KEY ("id_prif_bwnc")
);
CREATE TABLE "safle_prif_bwnc" (
"safle" int,
"id_prifysgol" int,
"id_prif_bwnc" int,
PRIMARY KEY ("safle","id_prif_bwnc","id_prifysgol"),
FOREIGN KEY ("id_prifysgol") REFERENCES "prifysgol"("id_prifysgol"),
FOREIGN KEY ("id_prif_bwnc") REFERENCES "prif_bwnc"("id_prif_bwnc")
);
