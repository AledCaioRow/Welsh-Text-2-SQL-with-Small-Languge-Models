CREATE TABLE "sianel_dinas" (
"id" int,
"dinas" text,
"enw_gorsaf" text,
"yn_eiddo_ers" real,
"cysylltiad" text,
PRIMARY KEY ("id")
);
CREATE TABLE "radio" (
"id_radio" int,
"trosglwyddydd" text,
"radio_mhz" text,
"c_2fm_mhz" text,
"rnag_mhz" text,
"lyric_fm_mhz" text,
"erp_kw" text,
PRIMARY KEY ("id_radio")
);
CREATE TABLE "sioe_deledu" (
"id_sioe_deledu" int,
"enw_sioe_deledu" text,
"is_deitl" text,
"enw_sioe_nesaf" text,
"dyddiad_darlledu_gwreiddiol" text,
PRIMARY KEY ("id_sioe_deledu")
);
CREATE TABLE "radio_sianel_dinas" (
"id_sianel_dinas" int,
"id_radio" int,
"ar_lein" bool,
PRIMARY KEY ("id_sianel_dinas","id_radio"),
FOREIGN KEY ("id_sianel_dinas") REFERENCES "sianel_dinas"("id"),
FOREIGN KEY ("id_radio") REFERENCES "radio"("id_radio")
);
CREATE TABLE "sioe_deledu_sianel_dinas" (
"id_sianel_dinas" int,
"id_sioe_deledu" int,
"ar_lein" bool,
"am_ddim" bool,
PRIMARY KEY ("id_sianel_dinas","id_sioe_deledu"),
FOREIGN KEY ("id_sianel_dinas") REFERENCES "sianel_dinas"("id"),
FOREIGN KEY ("id_sioe_deledu") REFERENCES "sioe_deledu"("id_sioe_deledu")
);
