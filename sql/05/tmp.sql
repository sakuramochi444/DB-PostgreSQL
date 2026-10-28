SET
    search_path TO w03;

START TRANSACTION;

DELETE FROM characters
WHERE
    last_login_at IS NULL OR
    last_login_at < DATE '2025-08-01';

-- 確認
SELECT
    id,
    name,
    last_login_at
FROM
    characters
ORDER BY
    last_login_at;

ROLLBACK;