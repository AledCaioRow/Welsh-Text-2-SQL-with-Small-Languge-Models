CREATE TABLE "sgiliau_peilot"
  ("enw_peilot" CHAR(15) NOT NULL,
  "enw_awyren" CHAR(15) NOT NULL,
  "oedran" INTEGER,
  PRIMARY KEY ("enw_peilot", "enw_awyren"),
  FOREIGN KEY ("enw_awyren") REFERENCES "awyrendy"("enw_awyren")
  );
CREATE TABLE "awyrendy"
  ("enw_awyren" CHAR(15) NOT NULL PRIMARY KEY,
   "lleoliad" CHAR(15)
  );
