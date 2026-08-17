CREATE TABLE "beic" (
    "id" int,
    "enw_cynnyrch" text,
    "pwysau" int,
    "pris" real,
    "deunydd" text,
    primary key("id")
);
CREATE TABLE "beiciwr" (
    "id" int,
    "rhagras" int,
    "enw" text,
    "cenedl" text,
    "canlyniad" real,
    primary key("id")
);
CREATE TABLE "beicwyr_yn_berchen_ar_feiciau" (
    "id_beiciwr" int,
    "id_beic" int,
    "blwyddyn_brynu" int,
    primary key("id_beiciwr", "id_beic"),
    foreign key("id_beiciwr") references "beiciwr"("id"),
    foreign key("id_beic") references "beic"("id")
);
