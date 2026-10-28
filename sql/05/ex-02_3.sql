SET
    search_path TO w03;

START TRANSACTION;

UPDATE characters
SET
    buff = buff + 0.25
WHERE
    guild IS NULL AND
    job IN ('Fighter', 'Monk', 'Samurai', 'Ninja');

SELECT
    id,
    name,
    guild,
    job,
    buff
FROM
    characters
WHERE
    guild IS NULL
ORDER BY
    id;

ROLLBACK;