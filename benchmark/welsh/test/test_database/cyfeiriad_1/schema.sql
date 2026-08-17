CREATE TABLE "myfyriwr" (
        "id_myfyriwr"        INTEGER PRIMARY KEY,
        "cyfenw"        VARCHAR(12),
        "enw_cyntaf"        VARCHAR(12),
        "oedran"      INTEGER,
        "rhyw"      VARCHAR(1),
        "prif_bwnc"        INTEGER,
        "cynghorydd"      INTEGER,
        "cod_dinas"    VARCHAR(3),
        FOREIGN KEY("cod_dinas") REFERENCES "dinas"("cod_dinas")
 );
CREATE TABLE "pellter_uniongyrchol" (
  "cod_dinas1" varchar(3) ,
  "cod_dinas2" varchar(3) ,
  "pellter" INTEGER,
  FOREIGN KEY("cod_dinas1") REFERENCES "dinas"("cod_dinas"),
  FOREIGN KEY("cod_dinas2") REFERENCES "dinas"("cod_dinas")
  
);
CREATE TABLE "dinas" (
       "cod_dinas"  	VARCHAR(3) PRIMARY KEY,
       "enw_dinas"  	VARCHAR(25),
       "talaith"		VARCHAR(2),
       "gwlad"		VARCHAR(25),
       "lledred"		FLOAT,
       "hydred"	FLOAT
);
