CREATE TABLE "sefydliad" (
"id_sefydliad" int,
"enw" text,
"tim" text,
"dinas" text,
"talaith" text,
"sefydlwyd" real,
"cysylltiad" text,
"cofrestriad" real,
"gwaddol" text,
"stadiwm" text,
"capasiti" real,
PRIMARY KEY ("id_sefydliad")
);
CREATE TABLE "pencampwriaeth" (
"id_sefydliad" int,
"llysenw" text,
"ymunwyd" real,
"nifer_pencampwriaethau" real,
PRIMARY KEY ("id_sefydliad"),
FOREIGN KEY ("id_sefydliad") REFERENCES "sefydliad"("id_sefydliad")
);
