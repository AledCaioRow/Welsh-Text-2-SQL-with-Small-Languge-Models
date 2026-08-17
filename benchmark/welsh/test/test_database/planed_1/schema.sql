CREATE TABLE "gweithiwr" (
  "id_gweithiwr" INTEGER PRIMARY KEY,
  "enw" VARCHAR(255) NOT NULL,
  "swydd" VARCHAR(255) NOT NULL,
  "cyflog" REAL NOT NULL,
  "sylwadau" VARCHAR(255)
);
CREATE TABLE "planed" (
  "id_planed" INTEGER PRIMARY KEY,
  "enw" VARCHAR(255) NOT NULL,
  "cyfesurynnau" REAL NOT NULL
);
CREATE TABLE "llwyth" (
  "id_llwyth" INTEGER PRIMARY KEY,
  "dyddiad" DATE,
  "rheolwr" INTEGER NOT NULL,
  "planed" INTEGER NOT NULL,
  FOREIGN KEY ("rheolwr") REFERENCES "gweithiwr"("id_gweithiwr"),
  FOREIGN KEY ("planed") REFERENCES "planed"("id_planed")
);
CREATE TABLE "a_chliriad" (
  "gweithiwr" INTEGER NOT NULL,
  "planed" INTEGER NOT NULL,
  "lefel" INTEGER NOT NULL,
  PRIMARY KEY("gweithiwr", "planed"),
  FOREIGN KEY ("gweithiwr") REFERENCES "gweithiwr"("id_gweithiwr"),
  FOREIGN KEY ("planed") REFERENCES "planed"("id_planed")
);
CREATE TABLE "cleient" (
  "rhif_cyfrif" INTEGER PRIMARY KEY,
  "enw" VARCHAR(255) NOT NULL
);
CREATE TABLE "pecyn" (
  "llwyth" INTEGER NOT NULL,
  "rhif_pecyn" INTEGER NOT NULL,
  "cynnwys" VARCHAR(255) NOT NULL,
  "pwysau" REAL NOT NULL,
  "anfonwr" INTEGER NOT NULL,
  "derbynnydd" INTEGER NOT NULL,
  PRIMARY KEY("llwyth", "rhif_pecyn"),
  FOREIGN KEY ("llwyth") REFERENCES "llwyth"("id_llwyth"),
  FOREIGN KEY ("anfonwr") REFERENCES "cleient"("rhif_cyfrif"),
  FOREIGN KEY ("derbynnydd") REFERENCES "cleient"("rhif_cyfrif")
);
