CREATE TABLE "llyfr" (
"id_llyfr" int,
"teitl" text,
"math" text,
"tudalennau" int,
"penodau" int,
"sain" text,
"rhyddhau" text,
PRIMARY KEY ("id_llyfr")
);
CREATE TABLE "adolygiad" (
"id_adolygiad" int,
"id_llyfr" int,
"sgor" real,
"darllenwyr_mewn_miliynau" real,
"safle" int,
PRIMARY KEY ("id_adolygiad"),
FOREIGN KEY ("id_llyfr") REFERENCES "llyfr"("id_llyfr")
);
