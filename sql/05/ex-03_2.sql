SET
    search_path TO w03;

SELECT
    COUNT(*) FILTER (
        WHERE
            guild IS NOT NULL
    ) || '人' AS "ギルド所属",
    COUNT(*) FILTER (
        WHERE
            guild IS NULL
    ) || '人' AS "未所属"
FROM
    characters