SET
    search_path TO w03;

START TRANSACTION;

DELETE FROM characters
WHERE
    CAST(last_login_at AS DATE) - CAST('2025-10-15' AS DATE) >= 60;

SELECT
    id,
    name,
    last_login_at
FROM
    characters
ORDER BY
    last_login_at;

ROLLBACK;