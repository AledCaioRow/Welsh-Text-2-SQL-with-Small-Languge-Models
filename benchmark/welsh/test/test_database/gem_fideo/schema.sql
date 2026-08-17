CREATE TABLE "platfform" (
"id_platfform" int,
"enw_platfform" text,
"ardal_farchnad" text,
"safle_lawrlwytho" int,
PRIMARY KEY ("id_platfform")
);
CREATE TABLE "gem" (
"id_gem" int,
"teitl" text,
"dyddiad_rhyddhau" text,
"masnachfraint" text,
"datblygwyr" text,
"id_platfform" int,
"unedau_a_werthwyd_mewn_miliynau" int,
PRIMARY KEY ("id_gem"),
FOREIGN KEY ("id_platfform") REFERENCES "platfform"("id_platfform")
);
CREATE TABLE "chwaraewr" (
"id_chwaraewr" int,
"safler_flwyddyn" int,
"enw_chwaraewr" text,
"safle" text,
"coleg" text,
PRIMARY KEY ("id_chwaraewr")
);
CREATE TABLE "chwaraewr_gem" (
"id_chwaraewr" int,
"id_gem" int,
"a_ywn_weithredol" bool,
PRIMARY KEY ("id_chwaraewr","id_gem"),
FOREIGN KEY ("id_chwaraewr") REFERENCES "chwaraewr"("id_chwaraewr"),
FOREIGN KEY ("id_gem") REFERENCES "gem"("id_gem")
);
