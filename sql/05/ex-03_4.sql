SET
    search_path TO w03;

SELECT
    COUNT(*) AS "前衛職人数",
    ROUND(AVG(level), 2) AS "前衛職平均Lv "
FROM
    characters
WHERE
    job NOT IN ('Wizard', 'Priest');

SET
    search_path TO w03;

SELECT
    COUNT(*) AS "後衛職人数",
    ROUND(AVG(level), 2) AS "後衛職平均Lv "
FROM
    characters
WHERE
    job IN ('Wizard', 'Priest')