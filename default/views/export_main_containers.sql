CREATE OR REPLACE VIEW default.export_main_containers AS
WITH ranked_data AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY container_number, shipment_date, ship_name_unified
               ORDER BY consignment, goods_weight_with_package DESC
           ) AS rn
    FROM (
        SELECT *,
               MIN(consignment) OVER (PARTITION BY container_number, shipment_date, ship_name_unified) AS min_consignment
        FROM (
            SELECT *,
                   COUNT(*) OVER (PARTITION BY container_number, shipment_date, ship_name_unified) AS count_dupl_cont_num
            FROM default.export_enriched
            WHERE export_enriched.order_status IN ('Выпущен', 'Закрыт частично') OR export_enriched.order_status IS NULL
        ) AS t
        WHERE t.count_dupl_cont_num > 1 AND terminal = 'НУТЭП'
    ) AS t2
)
SELECT
    *,
    toInt32(container_size / 20) AS teu_main,
    toInt32(1) AS container_count_main
FROM ranked_data
WHERE rn = 1;