-- Setup and timing
sqlite3 movies.db
.schema
.timer on
SELECT * FROM "movies" LIMIT 5;
SELECT * FROM "movies" WHERE "title" = 'Cars';

-- Single-column index
CREATE INDEX "title_index" ON "movies" ("title");
EXPLAIN QUERY PLAN SELECT * FROM "movies" WHERE "title" = 'Cars';
DROP INDEX "title_index";

-- Multi-table query (Tom Hanks)
SELECT "title" FROM "movies"
WHERE "id" IN (
    SELECT "movie_id" FROM "stars"
    WHERE "person_id" = (
        SELECT "id" FROM "people" WHERE "name" = 'Tom Hanks'
    )
);

SELECT "title" FROM "movies"
WHERE "id" IN (
    SELECT "movie_id" FROM "stars"
    WHERE "person_id" = (
        SELECT "id" FROM "people" WHERE "name" = 'Tom Hanks'
    )
);

-- Indexes for that query
CREATE INDEX "person_index" ON "stars" ("person_id");
CREATE INDEX "name_index" ON "people" ("name");

-- Covering index
DROP INDEX "person_index";
CREATE INDEX "person_index" ON "stars" ("person_id", "movie_id");

-- Partial index
CREATE INDEX "recents" ON "movies" ("title") WHERE "year" = 2023;
EXPLAIN QUERY PLAN SELECT "title" FROM "movies" WHERE "year" = 2023;

-- Vacuum
VACUUM;

-- Accounts table
CREATE TABLE "accounts" (
    "id" INTEGER,
    "name" TEXT NOT NULL,
    "balance" INTEGER NOT NULL CHECK("balance" >= 0),
    PRIMARY KEY("id")
);
SELECT * FROM "accounts";

-- Transfer without a transaction
UPDATE "accounts" SET "balance" = "balance" + 10 WHERE "id" = 2;
UPDATE "accounts" SET "balance" = "balance" - 10 WHERE "id" = 1;

-- Transaction with commit
BEGIN TRANSACTION;
UPDATE "accounts" SET "balance" = "balance" + 10 WHERE "id" = 2;
UPDATE "accounts" SET "balance" = "balance" - 10 WHERE "id" = 1;
COMMIT;

-- Transaction with rollback
BEGIN TRANSACTION;
UPDATE "accounts" SET "balance" = "balance" + 10 WHERE "id" = 2;
ROLLBACK;

-- Exclusive lock (Terminal 1)
BEGIN EXCLUSIVE TRANSACTION;

-- Terminal 2 (fails: "database is locked")
SELECT * FROM "accounts";
