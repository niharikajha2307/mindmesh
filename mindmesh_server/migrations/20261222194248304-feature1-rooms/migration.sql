BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "game_room" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "missionId" bigint NOT NULL,
    "status" text NOT NULL DEFAULT 'lobby'::text,
    "hostPlayerId" bigint,
    "selectedOptionIndex" bigint,
    "isCorrect" boolean,
    "finishedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "game_room__code__unique_idx" ON "game_room" USING btree ("code");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "mission" (
    "id" bigserial PRIMARY KEY,
    "slug" text NOT NULL,
    "title" text NOT NULL,
    "question" text NOT NULL,
    "options" json NOT NULL,
    "correctOptionIndex" bigint
);

-- Indexes
CREATE UNIQUE INDEX "mission__slug__unique_idx" ON "mission" USING btree ("slug");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "mission_clue" (
    "id" bigserial PRIMARY KEY,
    "missionId" bigint NOT NULL,
    "slotNumber" bigint NOT NULL,
    "text" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "mission_clue_slot_unique_idx" ON "mission_clue" USING btree ("missionId", "slotNumber");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "room_player" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "nickname" text NOT NULL,
    "token" text,
    "isHost" boolean NOT NULL DEFAULT false,
    "joinedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "room_player__token__unique_idx" ON "room_player" USING btree ("token");
CREATE INDEX "room_player_room_idx" ON "room_player" USING btree ("roomId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "game_room"
    ADD CONSTRAINT "game_room_fk_0"
    FOREIGN KEY("missionId")
    REFERENCES "mission"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "mission_clue"
    ADD CONSTRAINT "mission_clue_fk_0"
    FOREIGN KEY("missionId")
    REFERENCES "mission"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "room_player"
    ADD CONSTRAINT "room_player_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "game_room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR mindmesh
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('mindmesh', '20261222194248304-feature1-rooms', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261222194248304-feature1-rooms', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
