CREATE OR REPLACE VIEW default.export_containers AS
WITH ranked_data AS (
    SELECT *,
           MIN(consignment) OVER (PARTITION BY container_number, shipment_date, ship_name_unified) AS min_consignment,
           1 AS rn
    FROM (
        SELECT *,
               COUNT(*) OVER (PARTITION BY container_number, shipment_date, ship_name_unified) AS count_dupl_cont_num
        FROM default.export_enriched
        WHERE export_enriched.order_status IN ('Выпущен', 'Закрыт частично') OR export_enriched.order_status IS NULL
    ) AS t
    WHERE t.count_dupl_cont_num < 2 AND terminal = 'НУТЭП'
)
SELECT
    *,
    toInt32(container_size / 20) AS teu_main,
    toInt32(1) AS container_count_main
FROM ranked_data
WHERE consignment = min_consignment or consignment is NULL;