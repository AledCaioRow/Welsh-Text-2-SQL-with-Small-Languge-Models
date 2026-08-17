CREATE TABLE "staff" (
"id_staff" INTEGER NOT NULL,
"manylion_staff" VARCHAR(255) NOT NULL,
PRIMARY KEY ("id_staff")
);
CREATE TABLE "rolau_staff_cyfeirio" (
"cod_rol_staff" CHAR(15) NOT NULL,
"disgrifiad_rol_staff" VARCHAR(255) NOT NULL,
PRIMARY KEY ("cod_rol_staff")
);
CREATE TABLE "canlyniadau_proses" (
"cod_canlyniad_proses" CHAR(15) NOT NULL,
"disgrifiad_canlyniad_proses" VARCHAR(255) NOT NULL,
PRIMARY KEY ("cod_canlyniad_proses")
);
CREATE TABLE "statws_proses" (
"cod_statws_proses" CHAR(15) NOT NULL,
"disgrifiad_statws_proses" VARCHAR(255) NOT NULL,
PRIMARY KEY ("cod_statws_proses")
);
CREATE TABLE "awduron" (
"enw_awdur" VARCHAR(255) NOT NULL,
"manylion_eraill" VARCHAR(255) NOT NULL,
PRIMARY KEY ("enw_awdur")
);
CREATE TABLE "dogfennau" (
"id_dogfen" INTEGER NOT NULL,
"enw_awdur" VARCHAR(255) NOT NULL,
"enw_dogfen" VARCHAR(255) NOT NULL,
"disgrifiad_dogfen" VARCHAR(255) NOT NULL,
"manylion_eraill" VARCHAR(255),
PRIMARY KEY ("id_dogfen"),
FOREIGN KEY ("enw_awdur") REFERENCES "awduron" ("enw_awdur")
);
CREATE TABLE "prosesau_busnes" (
"id_proses" INTEGER NOT NULL,
"id_proses_nesaf" INTEGER,
"enw_proses" VARCHAR(255) NOT NULL,
"disgrifiad_proses" VARCHAR(255) NOT NULL,
"manylion_eraill" VARCHAR(255),
PRIMARY KEY ("id_proses")
);
CREATE TABLE "prosesau_dogfennau" (
"id_dogfen" INTEGER NOT NULL,
"id_proses" INTEGER NOT NULL,
"cod_canlyniad_proses" CHAR(15) NOT NULL,
"cod_statws_proses" CHAR(15) NOT NULL,
PRIMARY KEY ("id_dogfen", "id_proses"),
FOREIGN KEY ("id_dogfen") REFERENCES "dogfennau" ("id_dogfen"),
FOREIGN KEY ("id_proses") REFERENCES "prosesau_busnes" ("id_proses"),
FOREIGN KEY ("cod_canlyniad_proses") REFERENCES "canlyniadau_proses" ("cod_canlyniad_proses"),
FOREIGN KEY ("cod_statws_proses") REFERENCES "statws_proses" ("cod_statws_proses")
);
CREATE TABLE "staff_mewn_prosesau" (
"id_dogfen" INTEGER NOT NULL,
"id_proses" INTEGER NOT NULL,
"id_staff" INTEGER NOT NULL,
"cod_rol_staff" CHAR(15) NOT NULL,
"dyddiad_o" DATETIME,
"dyddiad_tan" DATETIME,
"manylion_eraill" VARCHAR(255),
PRIMARY KEY ("id_dogfen", "id_proses", "id_staff"),
FOREIGN KEY ("id_staff") REFERENCES "staff" ("id_staff"),
FOREIGN KEY ("id_dogfen", "id_proses") REFERENCES "prosesau_dogfennau" ("id_dogfen","id_proses"),
FOREIGN KEY ("cod_rol_staff") REFERENCES "rolau_staff_cyfeirio" ("cod_rol_staff")
);
