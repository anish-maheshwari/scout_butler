BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "check_result" (
    "id" bigserial PRIMARY KEY,
    "missionId" bigint NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "success" boolean NOT NULL,
    "message" text NOT NULL,
    "data" text
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "condition" (
    "id" bigserial PRIMARY KEY,
    "description" text NOT NULL,
    "type" text NOT NULL,
    "param" text NOT NULL,
    "missionId" bigint NOT NULL,
    "_missionConditionsMissionId" bigint
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "mission" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "url" text NOT NULL,
    "frequency" bigint NOT NULL,
    "isActive" boolean NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "notification_log" (
    "id" bigserial PRIMARY KEY,
    "checkResultId" bigint NOT NULL,
    "sentTo" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "channel" text NOT NULL
);

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "check_result"
    ADD CONSTRAINT "check_result_fk_0"
    FOREIGN KEY("missionId")
    REFERENCES "mission"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "condition"
    ADD CONSTRAINT "condition_fk_0"
    FOREIGN KEY("missionId")
    REFERENCES "mission"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "condition"
    ADD CONSTRAINT "condition_fk_1"
    FOREIGN KEY("_missionConditionsMissionId")
    REFERENCES "mission"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "notification_log"
    ADD CONSTRAINT "notification_log_fk_0"
    FOREIGN KEY("checkResultId")
    REFERENCES "check_result"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR scout_butler
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('scout_butler', '20260128004845017', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260128004845017', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20251208110333922-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251208110333922-v3-0-0', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20260109031533194', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260109031533194', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20251208110412389-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251208110412389-v3-0-0', "timestamp" = now();


COMMIT;
