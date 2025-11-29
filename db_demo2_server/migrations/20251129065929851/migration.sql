BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "address5" (
    "id" bigserial PRIMARY KEY,
    "street" text NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user5" (
    "id" bigserial PRIMARY KEY,
    "addressId" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "user5_address5_unique_idx" ON "user5" USING btree ("addressId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user5"
    ADD CONSTRAINT "user5_fk_0"
    FOREIGN KEY("addressId")
    REFERENCES "address5"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR db_demo2
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('db_demo2', '20251129065929851', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251129065929851', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20240516151843329', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20240516151843329', "timestamp" = now();


COMMIT;
