CREATE TABLE "clwb" (
"id_clwb" int,
"enw" text,
"rheolwr" text,
"capten" text,
"gwneuthurwr" text,
"noddwr" text,
PRIMARY KEY ("id_clwb")
);
CREATE TABLE "chwaraewr" (
"id_chwaraewr" real,
"enw" text,
"gwlad" text,
"enillion" real,
"nifer_digwyddiadau" int,
"nifer_buddugoliaethau" int,
"id_clwb" int,
PRIMARY KEY ("id_chwaraewr"),
FOREIGN KEY ("id_clwb") REFERENCES "clwb"("id_clwb")
);
