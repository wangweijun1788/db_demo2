BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user3" (
    "id" bigserial PRIMARY KEY,
    "addressId" bigint
);

-- Indexes
CREATE UNIQUE INDEX "user3_address_unique_index" ON "user3" USING btree ("addressId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user3"
    ADD CONSTRAINT "user3_fk_0"
    FOREIGN KEY("addressId")
    REFERENCES "address"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR db_demo2
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('db_demo2', '20251128071915709', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251128071915709', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20240516151843329', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20240516151843329', "timestamp" = now();


COMMIT;
