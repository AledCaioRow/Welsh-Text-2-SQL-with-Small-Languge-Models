CREATE TABLE "ieithoedd" (
"id" integer,
"enw" text,
PRIMARY KEY ("id")
);
CREATE TABLE "gwledydd" (
"id" integer,
"enw" text,
"sgor_gyffredinol" real,
"sgor_cyfiawnder" real,
"sgor_iechyd" real,
"sgor_addysg" real,
"sgor_economeg" real,
"sgor_gwleidyddiaeth" real,
PRIMARY KEY ("id")
);
CREATE TABLE "ieithoedd_swyddogol" (
"id_iaith" integer,
"id_gwlad" integer,
PRIMARY KEY ("id_iaith", "id_gwlad"),
FOREIGN KEY ("id_iaith") REFERENCES "ieithoedd"("id"),
FOREIGN KEY ("id_gwlad") REFERENCES "gwledydd"("id")
);
