BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "road_report" (
    "id" bigserial PRIMARY KEY,
    "category" text NOT NULL,
    "locality" text NOT NULL,
    "description" text NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "road_report_created_at_idx" ON "road_report" USING btree ("createdAt");


--
-- MIGRATION VERSION FOR road_watch
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('road_watch', '20261213102554675', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261213102554675', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
