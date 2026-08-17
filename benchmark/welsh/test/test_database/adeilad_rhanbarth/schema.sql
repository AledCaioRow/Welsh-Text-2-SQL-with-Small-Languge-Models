CREATE TABLE "adeilad" (
"id_adeilad" int,
"id_rhanbarth" int,
"enw" text,
"cyfeiriad" text,
"nifer_lloriau" int,
"blwyddyn_cwblhau" int,
PRIMARY KEY ("id_adeilad"),
FOREIGN KEY ("id_rhanbarth") REFERENCES "rhanbarth"("id_rhanbarth")
);
CREATE TABLE "rhanbarth" (
"id_rhanbarth" int,
"enw" text,
"prifddinas" text,
"arwynebedd" int,
"poblogaeth" int,
PRIMARY KEY ("id_rhanbarth")
);
