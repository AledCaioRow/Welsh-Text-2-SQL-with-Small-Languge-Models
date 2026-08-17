CREATE TABLE "ffilmiau" (
  "cod" INTEGER PRIMARY KEY,
  "teitl" VARCHAR(255) NOT NULL,
  "gradd" VARCHAR(255) 
);
CREATE TABLE "sinemau" (
  "cod" INTEGER PRIMARY KEY,
  "enw" VARCHAR(255) NOT NULL,
  "ffilm" INTEGER,  
    FOREIGN KEY ("ffilm") REFERENCES "ffilmiau"("cod")
);
