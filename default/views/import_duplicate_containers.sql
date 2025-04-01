CREATE OR REPLACE VIEW default.import_duplicate_containers AS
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
            FROM default.import_enriched
        ) AS t
        WHERE t.count_dupl_cont_num > 1 AND terminal = 'НУТЭП'
    ) AS t2
)
SELECT month_parsed_on, year_parsed_on, shipment_month, shipment_year, terminal, line_unified, ship_name_unified, voyage, shipment_date, consignment, min_consignment, direction, container_number, count_dupl_cont_num, container_size, container_type_unified, teu,
       container_count, 0 AS container_count_main, is_empty, goods_name, tnved, tnved_group_name, goods_weight_with_package, shipper_name, consignee_name, consignee_inn, consignee_name_unified, expeditor, tracking_country_unified, tracking_seaport_unified, region, lat_port, long_port
FROM ranked_data
WHERE rn > 1;