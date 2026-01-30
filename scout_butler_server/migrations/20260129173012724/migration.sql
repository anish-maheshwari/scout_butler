BEGIN;

--
-- ACTION DROP TABLE
--
DROP TABLE "mission" CASCADE;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "mission" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "description" text,
    "url" text NOT NULL,
    "imageUri" text,
    "lastPrice" double precision,
    "lastSize" text,
    "frequency" bigint NOT NULL,
    "isActive" boolean NOT NULL,
    "userInfoId" bigint NOT NULL
);


--
-- MIGRATION VERSION FOR scout_butler
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('scout_butler', '20260129173012724', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260129173012724', "timestamp" = now();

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
