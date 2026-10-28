SET
    search_path TO w03;

START TRANSACTION;

UPDATE characters
SET
    buff = 0.0;

SELECT
    id,
    name,
    buff
FROM
    characters
ORDER BY
    id;

ROLLBACK;