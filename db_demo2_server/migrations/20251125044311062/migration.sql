BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "company3" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "employee3" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "companyId" bigint NOT NULL
);

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "employee3"
    ADD CONSTRAINT "employee3_fk_0"
    FOREIGN KEY("companyId")
    REFERENCES "company3"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR db_demo2
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('db_demo2', '20251125044311062', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251125044311062', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20240516151843329', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20240516151843329', "timestamp" = now();


COMMIT;
