SET
    search_path TO w03;

START TRANSACTION;

DELETE FROM characters
WHERE
    id IN (3, 5, 8, 9, 10, 14);

SELECT
    id,
    name,
    last_login_at
FROM
    characters
ORDER BY
    last_login_at;

ROLLBACK;