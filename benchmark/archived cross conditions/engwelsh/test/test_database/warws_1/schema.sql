CREATE TABLE "warysau" (
   "cod" INTEGER NOT NULL,
   "lleoliad" VARCHAR(255) NOT NULL ,
   "capasiti" INTEGER NOT NULL,
   PRIMARY KEY ("cod")
 );
CREATE TABLE "bocsys" (
    "cod" CHAR(4) NOT NULL,
    "cynnwys" VARCHAR(255) NOT NULL ,
    "gwerth" REAL NOT NULL ,
    "warws" INTEGER NOT NULL,
    PRIMARY KEY ("cod"),
    FOREIGN KEY ("warws") REFERENCES "warysau"("cod")
 );
