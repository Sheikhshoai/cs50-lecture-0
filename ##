/// SELECT

SELECT * FROM "longlist";
SELECT "title" FROM "longlist";
SELECT "title", "author" FROM "longlist";
select "title" from "longlist";


/// LIMIT

SELECT "title" FROM "longlist" LIMIT 10;
SELECT "title" FROM "longlist" LIMIT 5;


/// WHERE

SELECT "title", "author" FROM "longlist" WHERE "year" = 2023;
SELECT "title", "author" FROM "longlist" WHERE "year" = 2022;
SELECT "title", "author" FROM "longlist" WHERE "year" = 2021;


/// Not equal, NOT, AND/OR

SELECT "title", "format" FROM "longlist" WHERE "format" != 'hardcover';
SELECT "title", "format" FROM "longlist" WHERE "format" <> 'hardcover';
SELECT "title", "format" FROM "longlist" WHERE NOT "format" = 'hardcover';

SELECT "title", "author" FROM "longlist"
WHERE "year" = 2022 OR "year" = 2023;

SELECT "title", "format" FROM "longlist"
WHERE ("year" = 2022 OR "year" = 2023)
AND "format" != 'hardcover';


/// NULL

SELECT "title", "translator" FROM "longlist" WHERE "translator" IS NULL;
SELECT "title", "translator" FROM "longlist" WHERE "translator" IS NOT NULL;


// LIKE

SELECT "title", "translator" FROM "longlist" WHERE "translator" IS NULL;
SELECT "title", "translator" FROM "longlist" WHERE "translator" IS NOT NULL;
