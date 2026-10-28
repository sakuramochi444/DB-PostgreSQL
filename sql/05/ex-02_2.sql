SET
    search_path TO w03;

START TRANSACTION;

UPDATE characters
SET
    job = 'Mage'
WHERE
    job = 'Wizard';

SELECT
    id,
    name,
    job
FROM
    characters
ORDER BY
    id;

ROLLBACK;