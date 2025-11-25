BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "company4" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL
);


--
-- MIGRATION VERSION FOR db_demo2
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('db_demo2', '20251125072705635', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251125072705635', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20240516151843329', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20240516151843329', "timestamp" = now();


COMMIT;
