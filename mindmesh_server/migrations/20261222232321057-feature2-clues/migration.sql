BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "assigned_clue" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "clueId" bigint NOT NULL,
    "slotNumber" bigint NOT NULL,
    "assignedPlayerId" bigint NOT NULL,
    "isShared" boolean NOT NULL DEFAULT false,
    "sharedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "assigned_clue_room_slot_unique_idx" ON "assigned_clue" USING btree ("roomId", "slotNumber");
CREATE INDEX "assigned_clue_room_player_idx" ON "assigned_clue" USING btree ("roomId", "assignedPlayerId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "assigned_clue"
    ADD CONSTRAINT "assigned_clue_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "game_room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "assigned_clue"
    ADD CONSTRAINT "assigned_clue_fk_1"
    FOREIGN KEY("clueId")
    REFERENCES "mission_clue"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "assigned_clue"
    ADD CONSTRAINT "assigned_clue_fk_2"
    FOREIGN KEY("assignedPlayerId")
    REFERENCES "room_player"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR mindmesh
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('mindmesh', '20261222232321057-feature2-clues', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261222232321057-feature2-clues', "timestamp" = now();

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
