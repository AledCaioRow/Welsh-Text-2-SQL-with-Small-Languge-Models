CREATE TABLE "clustffon" (
"id_clustffon" int,
"model" text,
"dosbarth" text,
"db_gyrrwr_gyfatebol" real,
"gwneuthuriad" text,
"padiau_clust" text,
"pris" int,
PRIMARY KEY ("id_clustffon")
);
CREATE TABLE "siop" (
"id_siop" int,
"enw" text,
"cymdogaeth" text,
"parcio" text,
"dyddiad_agor" text,
PRIMARY KEY ("id_siop")
);
CREATE TABLE "stoc" (
"id_siop" int,
"id_clustffon" int,
"nifer" int,
PRIMARY KEY ("id_siop","id_clustffon"),
FOREIGN KEY ("id_siop") REFERENCES "siop"("id_siop"),
FOREIGN KEY ("id_clustffon") REFERENCES "clustffon"("id_clustffon")
);
