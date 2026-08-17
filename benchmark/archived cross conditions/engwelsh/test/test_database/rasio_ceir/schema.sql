CREATE TABLE "gwlad" (
"id_gwlad" int,
"gwlad" text,
"prifddinas" text,
"iaith_frodorol_swyddogol" text,
"rhanbarth" text,
PRIMARY KEY ("id_gwlad")
);
CREATE TABLE "tim" (
"id_tim" int,
"tim" text,
"gwneuthuriad" text,
"rheolwr" text,
"noddwr" text,
"perchennog_car" text,
PRIMARY KEY ("id_tim")
);
CREATE TABLE "gyrrwr" (
"id_gyrrwr" int,
"gyrrwr" text,
"gwlad" int,
"oedran" int,
"car" real,
"gwneuthuriad" text,
"pwyntiau" text,
"lapiau" real,
"enillion" text,
PRIMARY KEY ("id_gyrrwr"),
FOREIGN KEY ("gwlad") REFERENCES "gwlad"("id_gwlad")
);
CREATE TABLE "gyrrwr_tim" (
"id_tim" int,
"id_gyrrwr" int,
PRIMARY KEY ("id_tim","id_gyrrwr"),
FOREIGN KEY ("id_tim") REFERENCES "tim"("id_tim"),
FOREIGN KEY ("id_gyrrwr") REFERENCES "gyrrwr"("id_gyrrwr")
);
