CREATE TABLE "cleient"
("id_cleient" CHAR(10) PRIMARY KEY,
 "enw" VARCHAR(25) NOT NULL,
 "cyfeiriad" VARCHAR(60) NOT NULL,
 "numcc" CHAR(16) NOT NULL);
CREATE TABLE "archebion"
("id_archeb" CHAR(10) PRIMARY KEY,
 "id_cleient" CHAR(10) NOT NULL REFERENCES "cleient" on delete cascade,
 "dyddiad_archeb" DATE,
 "dyddiad_dod_i_ben" DATE);
CREATE TABLE "awdur"
( "id_awdur" NUMBER PRIMARY KEY,
  "enw" VARCHAR(25));
CREATE TABLE "llyfr"
("isbn" CHAR(15) PRIMARY KEY,
"teitl" VARCHAR(60) NOT NULL,
"awdur" CHAR(4) NOT NULL,
"pris_prynu" NUMBER(6,2) DEFAULT 0,
"pris_gwerthu" NUMBER(6,2) DEFAULT 0);
CREATE TABLE "llyfr_awdur"
("isbn" CHAR(15),
"awdur" NUMBER,
CONSTRAINT al_PK PRIMARY KEY ("isbn", "awdur"),
CONSTRAINT BookA_FK FOREIGN KEY ("isbn") REFERENCES "llyfr"("isbn") on delete cascade,
CONSTRAINT Author_FK FOREIGN KEY ("awdur") REFERENCES "awdur"(idAuthorA));
CREATE TABLE "archeb_lyfrau"(
"isbn" CHAR(15),
"id_archeb" CHAR(10),
"swm" NUMBER(3) CHECK ("swm" >0),
CONSTRAINT lp_PK PRIMARY KEY ("isbn", "id_archeb"),
CONSTRAINT Book_FK FOREIGN KEY ("isbn") REFERENCES "llyfr"("isbn") on delete cascade,
CONSTRAINT pedido_FK FOREIGN KEY ("id_archeb") REFERENCES "archebion"("id_archeb") on delete cascade);
