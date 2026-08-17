CREATE TABLE "cerbyd" (
"id_cerbyd" int,
"model" text,
"blwyddyn_adeiladu" text,
"cyflymder_brig" int,
"pwer" int,
"adeiladwr" text,
"cyfanswm_cynhyrchu" text,
PRIMARY KEY ("id_cerbyd")
);
CREATE TABLE "gyrrwr" (
"id_gyrrwr" int,
"enw" text,
"dinasyddiaeth" text,
"cyfres_rasio" text,
PRIMARY KEY ("id_gyrrwr")
);
CREATE TABLE "gyrrwr_cerbyd" (
"id_gyrrwr" int,
"id_cerbyd" int,
PRIMARY KEY ("id_gyrrwr","id_cerbyd"),
FOREIGN KEY ("id_gyrrwr") REFERENCES "gyrrwr"("id_gyrrwr"),
FOREIGN KEY ("id_cerbyd") REFERENCES "cerbyd"("id_cerbyd")
);
