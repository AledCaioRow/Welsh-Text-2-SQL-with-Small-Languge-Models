CREATE TABLE "cyfranogwyr" (
"id" int,
"enw" text,
"poblogrwydd" real,
primary key ("id")
);
CREATE TABLE "caneuon" (
"id" int,
"iaith" text,
"artist_gwreiddiol" text,
"enw" text,
"cyfieithiad_saesneg" text,
primary key ("id")
);
CREATE TABLE "sgor_perfformiad" (
"id_cyfranogwr" int,
"id_caneuon" int,
"ansawdd_sain_llais" real,
"tempo_rhythm" real,
"presenoldeb_llwyfan" real,
primary key ("id_cyfranogwr", "id_caneuon"),
foreign key("id_cyfranogwr") references "cyfranogwyr"("id"),
foreign key("id_caneuon") references "caneuon"("id")
);
