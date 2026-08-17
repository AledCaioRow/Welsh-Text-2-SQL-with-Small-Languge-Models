CREATE TABLE "dosbarth" (
"id_dosbarth" int,
"enw" text,
"arwynebedd_km" real,
"poblogaeth" real,
"dwysedd_km" real,
"gwefan_llywodraeth" text,
PRIMARY KEY ("id_dosbarth")
);
CREATE TABLE "llefarydd" (
"id_llefarydd" int,
"enw" text,
"oedran" int,
"teitl_araith" text,
"safle" real,
"pwyntiau" real,
PRIMARY KEY ("id_llefarydd")
);
CREATE TABLE "dosbarth_llefarydd" (
"id_llefarydd" int,
"id_dosbarth" int,
"blwyddyn_dechrau" text,
PRIMARY KEY ("id_llefarydd"),
FOREIGN KEY ("id_llefarydd") REFERENCES "llefarydd"("id_llefarydd"),
FOREIGN KEY ("id_dosbarth") REFERENCES "dosbarth"("id_dosbarth")
);
