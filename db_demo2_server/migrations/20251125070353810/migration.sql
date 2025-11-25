BEGIN;

--
-- ACTION DROP TABLE
--
DROP TABLE "company" CASCADE;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "company" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "foundedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "company_name_xxxx_unique_idx" ON "company" USING btree ("name", "foundedAt");


--
-- MIGRATION VERSION FOR db_demo2
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('db_demo2', '20251125070353810', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251125070353810', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20240516151843329', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20240516151843329', "timestamp" = now();


COMMIT;
