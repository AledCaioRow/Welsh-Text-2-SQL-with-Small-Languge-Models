CREATE TABLE "cynhadledd" (
"id_cynhadledd" int,
"enw_cynhadledd" text,
"blwyddyn" int,
"lleoliad" text,
PRIMARY KEY ("id_cynhadledd")
);
CREATE TABLE "sefydliad" (
"id_sefydliad" int,
"enw_sefydliad" text,
"lleoliad" text,
"sefydlwyd" int,
PRIMARY KEY ("id_sefydliad")
);
CREATE TABLE "staff" (
"id_staff" int,
"enw" text,
"oedran" int,
"cenedligrwydd" text,
"id_sefydliad" int,
PRIMARY KEY ("id_staff"),
FOREIGN KEY ("id_sefydliad") REFERENCES "sefydliad"("id_sefydliad")
);
CREATE TABLE "cyfranogiad_cynhadledd" (
"id_cynhadledd" int,
"id_staff" int,
"rol" text,
PRIMARY KEY ("id_staff","id_cynhadledd"),
FOREIGN KEY ("id_staff") REFERENCES "staff"("id_staff"),
FOREIGN KEY ("id_cynhadledd") REFERENCES "cynhadledd"("id_cynhadledd")
);
