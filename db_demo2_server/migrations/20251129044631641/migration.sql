BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user4" (
    "id" bigserial PRIMARY KEY,
    "customIdField" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "user_address_unique_idx" ON "user4" USING btree ("customIdField");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user4"
    ADD CONSTRAINT "user4_fk_0"
    FOREIGN KEY("customIdField")
    REFERENCES "address"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR db_demo2
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('db_demo2', '20251129044631641', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251129044631641', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20240516151843329', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20240516151843329', "timestamp" = now();


COMMIT;
