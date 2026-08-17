CREATE TABLE "morwyr" (
"id_morwr" INTEGER primary key,
"enw" TEXT,
"sgor" INTEGER,
"oedran" INTEGER
);
CREATE TABLE "cychod" (
  "id_cwch" INTEGER primary key,
  "enw" TEXT,
  "lliw" TEXT
);
CREATE TABLE "archebion" (
  "id_morwr" INTEGER,
  "id_cwch" INTEGER,
  "diwrnod" TEXT,
  foreign key ("id_morwr") references "morwyr"("id_morwr"),
  foreign key ("id_cwch") references "cychod"("id_cwch")
);
