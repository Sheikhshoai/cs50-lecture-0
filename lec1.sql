SELECT "id" FROM "publishers" WHERE "publisher" = 'MacLehose Press';
SELECT "title" FROM "books" WHERE "publisher_id" = 12;

SELECT "title"
FROM "books"
WHERE "publisher_id" = (
    SELECT "id"
    FROM "publishers"
    WHERE "publisher" = 'MacLehose Press'
);

SELECT "title"
FROM "books"
WHERE "publisher_id" = (
    SELECT "id"
    FROM "publishers"
    WHERE "publisher" = 'Fitzcarraldo Editions'
);

SELECT "id" FROM "books" WHERE "title" = 'In Memory of Memory';
SELECT "rating" FROM "ratings" WHERE "book_id" = 33;

SELECT "rating"
FROM "ratings"
WHERE "book_id" = (
    SELECT "id"
    FROM "books"
    WHERE "title" = 'In Memory of Memory'
);

SELECT AVG("rating")
FROM "ratings"
WHERE "book_id" = (
    SELECT "id"
    FROM "books"
    WHERE "title" = 'In Memory of Memory'
);

SELECT "name"
FROM "authors"
WHERE "id" = (
    SELECT "author_id"
    FROM "authored"
    WHERE "book_id" = (
        SELECT "id"
        FROM "books"
        WHERE "title" = 'Flights'
    )
);


// IN

SELECT "title"
FROM "books"
WHERE "id" IN (
    SELECT "book_id"
    FROM "authored"
    WHERE "author_id" = (
        SELECT "id"
        FROM "authors"
        WHERE "name" = 'Fernanda Melchor'
    )
);


// Joins

SELECT *
FROM "sea_lions"
JOIN "migrations" ON "migrations"."id" = "sea_lions"."id";

SELECT *
FROM "sea_lions"
LEFT JOIN "migrations" ON "migrations"."id" = "sea_lions"."id";

SELECT *
FROM "sea_lions"
NATURAL JOIN "migrations";


// SETS

SELECT "name" FROM "translators"
INTERSECT
SELECT "name" FROM "authors";

SELECT "name" FROM "translators"
UNION
SELECT "name" FROM "authors";

SELECT 'author' AS "profession", "name"
FROM "authors"
UNION
SELECT 'translator' AS "profession", "name"
FROM "translators";

SELECT "name" FROM "authors"
EXCEPT
SELECT "name" FROM "translators";

SELECT "book_id" FROM "translated"
WHERE "translator_id" = (
    SELECT "id" FROM "translators"
    WHERE "name" = 'Sophie Hughes'
)
INTERSECT
SELECT "book_id" FROM "translated"
WHERE "translator_id" = (
    SELECT "id" FROM "translators"
    WHERE "name" = 'Margaret Jull Costa'
);

// Group

SELECT "book_id", AVG("rating") AS "average rating"
FROM "ratings"
GROUP BY "book_id";

SELECT "book_id", ROUND(AVG("rating"), 2) AS "average rating"
FROM "ratings"
GROUP BY "book_id"
HAVING "average rating" > 4.0;

SELECT "book_id", COUNT("rating")
FROM "ratings"
GROUP BY "book_id";

SELECT "book_id", ROUND(AVG("rating"), 2) AS "average rating"
FROM "ratings"
GROUP BY "book_id"
HAVING "average rating" > 4.0
ORDER BY "average rating" DESC;
