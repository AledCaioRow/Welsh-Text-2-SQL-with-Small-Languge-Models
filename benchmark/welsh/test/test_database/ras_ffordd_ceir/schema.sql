CREATE TABLE "gyrrwr" (
"id_gyrrwr" int,
"enw_gyrrwr" text,
"cystadleuydd" text,
"gwneuthurwr" text,
"siasi" text,
"peiriant" text,
"oedran" int,
PRIMARY KEY ("id_gyrrwr")
);
CREATE TABLE "ras" (
"ffordd" int,
"id_gyrrwr" int,
"enw_ras" text,
"safle_blaen" text,
"lap_gyflymaf" text,
"gyrrwr_buddugol" text,
"tim_buddugol" text,
"adroddiad" text,
PRIMARY KEY ("ffordd"),
FOREIGN KEY ("id_gyrrwr") REFERENCES "gyrrwr"("id_gyrrwr")
);
