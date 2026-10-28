SET
    search_path TO w03;

START TRANSACTION;

DELETE FROM characters
WHERE
    last_login_at IS NULL AND
    created_on < DATE '2026-01-01';

SELECT
    id,
    name,
    last_login_at
FROM
    characters
ORDER BY
    last_login_at;

ROLLBACK;