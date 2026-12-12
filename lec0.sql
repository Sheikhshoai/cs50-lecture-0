
SELECT * FROM "longlist";
SELECT "title" FROM "longlist";
SELECT "title", "author" FROM "longlist";
select "title" from "longlist";


SELECT "title" FROM "longlist" LIMIT 10;
SELECT "title" FROM "longlist" LIMIT 5;



SELECT "title", "author" FROM "longlist" WHERE "year" = 2023;
SELECT "title", "author" FROM "longlist" WHERE "year" = 2022;
SELECT "title", "author" FROM "longlist" WHERE "year" = 2021;



SELECT "title", "format" FROM "longlist" WHERE "format" != 'hardcover';
SELECT "title", "format" FROM "longlist" WHERE "format" <> 'hardcover';
SELECT "title", "format" FROM "longlist" WHERE NOT "format" = 'hardcover';

SELECT "title", "author" FROM "longlist"
WHERE "year" = 2022 OR "year" = 2023;

SELECT "title", "format" FROM "longlist"
WHERE ("year" = 2022 OR "year" = 2023)
AND "format" != 'hardcover';



SELECT "title", "translator" FROM "longlist" WHERE "translator" IS NULL;
SELECT "title", "translator" FROM "longlist" WHERE "translator" IS NOT NULL;



SELECT "title", "translator" FROM "longlist" WHERE "translator" IS NULL;
SELECT "title", "translator" FROM "longlist" WHERE "translator" IS NOT NULL;
