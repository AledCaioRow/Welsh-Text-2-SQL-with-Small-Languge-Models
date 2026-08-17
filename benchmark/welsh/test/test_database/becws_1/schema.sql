CREATE TABLE "cwsmeriaid" (
	"id" INTEGER PRIMARY KEY,
	"cyfenw" TEXT,
	"enw_cyntaf" TEXT
);
CREATE TABLE "nwyddau" (
	"id" TEXT PRIMARY KEY,
	"blas" TEXT,
	"bwyd" TEXT,
	"pris" REAL
);
CREATE TABLE "eitemau" (
	"derbynneb" INTEGER,
	"trefnol" INTEGER,
	"eitem" TEXT,
	PRIMARY KEY("derbynneb", "trefnol"),
	FOREIGN KEY ("eitem") REFERENCES "nwyddau"("id")
);
CREATE TABLE "derbynebau" (
	"rhif_derbynneb" INTEGER PRIMARY KEY,
	"dyddiad" TEXT,
	"id_cwsmer" INTEGER,
	FOREIGN KEY("id_cwsmer") REFERENCES "cwsmeriaid"("id")
);
