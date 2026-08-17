CREATE TABLE "categoriau_oedran_cyf" (
"cod_categori_oedran" VARCHAR(15) PRIMARY KEY,
"disgrifiad_categori_oedran" VARCHAR(80)
);
CREATE TABLE "mathau_eiddo_cyf" (
"cod_math_eiddo" VARCHAR(15) PRIMARY KEY,
"disgrifiad_math_eiddo" VARCHAR(80)
);
CREATE TABLE "mathau_ystafell_cyf" (
"cod_math_ystafell" VARCHAR(15) PRIMARY KEY,
"disgrifiad_math_ystafell" VARCHAR(80)
);
CREATE TABLE "categoriau_defnyddiwr_cyf" (
"cod_categori_defnyddiwr" VARCHAR(15) PRIMARY KEY,
"disgrifiad_categori_defnyddiwr" VARCHAR(80)
);
CREATE TABLE "cyfeiriadau" (
"id_cyfeiriad" INTEGER PRIMARY KEY,
"llinell_1_rhif_adeilad" VARCHAR(80),
"llinell_2_rhif_stryd" VARCHAR(80),
"llinell_3_ardal_lleoliad" VARCHAR(80),
"tref_dinas" VARCHAR(80),
"cod_post_zip" VARCHAR(20),
"sir_talaith_rhanbarth" VARCHAR(80),
"gwlad" VARCHAR(50),
"manylion_cyfeiriad_eraill" VARCHAR(255)
);
CREATE TABLE "nodweddion" (
"id_nodwedd" INTEGER PRIMARY KEY,
"enw_nodwedd" VARCHAR(80),
"disgrifiad_nodwedd" VARCHAR(80)
);
CREATE TABLE "defnyddwyr" (
"id_defnyddiwr" INTEGER PRIMARY KEY,
"cod_categori_oedran" VARCHAR(15),
"cod_categori_defnyddiwr" VARCHAR(15),
"id_cyfeiriad_defnyddiwr" INTEGER NOT NULL,
"yn_brynwr" VARCHAR(1),
"yn_werthwr" VARCHAR(1),
"enw_mewngofnodi" VARCHAR(25),
"cyfrinair" VARCHAR(8),
"dyddiad_cofrestru" DATETIME,
"enw_cyntaf" VARCHAR(80),
"enw_canol" VARCHAR(80),
"cyfenw" VARCHAR(80),
"manylion_defnyddiwr_eraill" VARCHAR(255)
);
CREATE TABLE "eiddo" (
"id_eiddo" INTEGER PRIMARY KEY,
"id_cyfeiriad_eiddo" INTEGER NOT NULL,
"id_defnyddiwr_perchennog" INTEGER NOT NULL,
"cod_math_eiddo" VARCHAR(15) NOT NULL,
"dyddiad_ar_y_farchnad" DATETIME,
"dyddiad_oddi_ar_y_farchnad" DATETIME,
"enw_eiddo" VARCHAR(80),
"disgrifiad_eiddo" VARCHAR(255),
"garej_ie_na" VARCHAR(1),
"mannau_parcio" VARCHAR(1),
"nifer_ystafelloedd" VARCHAR(10),
"pris_gofynnol_gwerthwr" DOUBLE NULL,
"pris_isaf" DOUBLE NULL,
"pris_uchaf" DOUBLE NULL,
"manylion_eiddo_eraill" VARCHAR(255),
FOREIGN KEY ("id_defnyddiwr_perchennog" ) REFERENCES "defnyddwyr"("id_defnyddiwr" ),
FOREIGN KEY ("id_cyfeiriad_eiddo" ) REFERENCES "cyfeiriadau"("id_cyfeiriad" ),
FOREIGN KEY ("cod_math_eiddo" ) REFERENCES "mathau_eiddo_cyf"("cod_math_eiddo" )
);
CREATE TABLE "nodweddion_eiddo" (
"id_eiddo" INTEGER NOT NULL,
"id_nodwedd" INTEGER NOT NULL,
"gwerth_nodwedd" VARCHAR(80),
"disgrifiad_nodwedd_eiddo" VARCHAR(80),
FOREIGN KEY ("id_nodwedd" ) REFERENCES "nodweddion"("id_nodwedd" ),
FOREIGN KEY ("id_eiddo" ) REFERENCES "eiddo"("id_eiddo" )
);
CREATE TABLE "lluniau_eiddo" (
"id_eiddo" INTEGER NOT NULL,
"dilyniant_llun" INTEGER NOT NULL,
"teitl_llun" VARCHAR(30),
"disgrifiad_llun" VARCHAR(255),
"enw_ffeil_llun" VARCHAR(255),
FOREIGN KEY ("id_eiddo" ) REFERENCES "eiddo"("id_eiddo" )
);
CREATE TABLE "ystafelloedd" (
"id_eiddo" INTEGER NOT NULL,
"rhif_ystafell" VARCHAR(10) NOT NULL,
"cod_math_ystafell" VARCHAR(15) NOT NULL,
"maint_ystafell" VARCHAR(20),
"manylion_ystafell_eraill" VARCHAR(255),
FOREIGN KEY ("id_eiddo" ) REFERENCES "eiddo"("id_eiddo" ),
FOREIGN KEY ("cod_math_ystafell" ) REFERENCES "mathau_ystafell_cyf"("cod_math_ystafell" )
);
CREATE TABLE "hanes_eiddo_defnyddiwr" (
"id_defnyddiwr" INTEGER NOT NULL,
"id_eiddo" INTEGER NOT NULL,
"stamp_dyddiad" DATETIME NOT NULL,
FOREIGN KEY ("id_defnyddiwr" ) REFERENCES "defnyddwyr"("id_defnyddiwr" ),
FOREIGN KEY ("id_eiddo" ) REFERENCES "eiddo"("id_eiddo" )
);
CREATE TABLE "chwiliadau_defnyddiwr" (
"id_defnyddiwr" INTEGER NOT NULL,
"dilyniant_chwilio" INTEGER NOT NULL,
"dyddiad_ac_amser_chwilio" DATETIME,
"llinyn_chwilio" VARCHAR(80),
FOREIGN KEY ("id_defnyddiwr" ) REFERENCES "defnyddwyr"("id_defnyddiwr" )
);
