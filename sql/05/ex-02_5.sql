SET
    search_path TO w03;

START TRANSACTION;

UPDATE characters
SET
    job = CASE
        WHEN job = 'Fighter' THEN 'Monk'
        WHEN job = 'Monk' THEN 'Samurai'
        WHEN job = 'Samurai' THEN 'Ninja'
        WHEN job = 'Ninja' THEN 'Fighter'
        ELSE job
    END
WHERE
    job IN ('Wizard', 'Priest');

SELECT
    id,
    name,
    job
FROM
    characters
ORDER BY
    id;

ROLLBACK;