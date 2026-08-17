CREATE TABLE "cwsmeriaid" (
"id" int,
"enw" text,
"oedran" int,
"credyd_aelodaeth" int,
PRIMARY KEY ("id")
);
CREATE TABLE "gostyngiad" (
"id" int,
"enw" text,
"credyd_aelodaeth" int,
PRIMARY KEY ("id")
);
CREATE TABLE "cerbydau" (
"id" int,
"enw" text,
"blwyddyn_model" int,
"math_o_system_yriant" text,
"cyfradd_economi_tanwydd_gyfunol" int,
"cyfradd_economi_tanwydd_dinas" int,
"cyfradd_economi_tanwydd_priffordd" int,
"cost_fesul_25_milltir" real,
"cost_flynyddol_tanwydd" real,
"nodiadau" text,
PRIMARY KEY ("id")
);
CREATE TABLE "hanes_rhentu" (
"id" int,
"id_cwsmer" int,
"id_gostyngiad" int,
"id_cerbydau" int,
"cyfanswm_oriau" int,
PRIMARY KEY ("id"),
FOREIGN KEY ("id_cwsmer") REFERENCES "cwsmeriaid"("id"),
FOREIGN KEY ("id_cerbydau") REFERENCES "cerbydau"("id"),
FOREIGN KEY ("id_gostyngiad") REFERENCES "gostyngiad"("id")
);
