CREATE TABLE "artistiaid" (
  "id_artist" INTEGER,
  "cyfenw" TEXT,
  "enw_cyntaf" TEXT,
  "blwyddyn_geni" INTEGER,
  "blwyddyn_marwolaeth" INTEGER,
  PRIMARY KEY ("id_artist")
);
CREATE TABLE "paentiadau" (
  "id_paentiad" INTEGER,
  "teitl" TEXT,
  "blwyddyn" INTEGER,
  "uchder_mm" INTEGER,
  "lled_mm" INTEGER,
  "cyfrwng" TEXT,
  "cyfrwng_ar" TEXT,
  "lleoliad" TEXT,
  "id_peintiwr" INTEGER,
  PRIMARY KEY ("id_paentiad"),
  FOREIGN KEY ("id_peintiwr") REFERENCES "artistiaid" ("id_artist")
);
CREATE TABLE "cerfluniau" (
  "id_cerflun" INTEGER,
  "teitl" TEXT,
  "blwyddyn" INTEGER,
  "cyfrwng" TEXT,
  "lleoliad" TEXT,
  "id_cerflunydd" INTEGER,
  PRIMARY KEY ("id_cerflun"),
  FOREIGN KEY ("id_cerflunydd") REFERENCES "artistiaid" ("id_artist")
);
