CREATE OR REPLACE VIEW default.export_main_duplicate_containers
AS SELECT
    month_parsed_on, year_parsed_on, direction, terminal, line_unified, ship_name_unified, voyage, shipment_date, container_number, container_size, container_type_unified, teu_main, container_count_main, is_empty, goods_name, tnved, tnved_group_name, goods_weight_with_package, shipper_name, shipper_inn, shipper_name_unified, expeditor, tracking_country_unified, tracking_seaport_unified, region, lat_port, long_port, order_status, rn
FROM
    (SELECT *
    FROM default.export_main_containers
    UNION ALL
    SELECT *
    FROM default.export_duplicate_containers
    UNION ALL
    SELECT *
    FROM default.export_containers
    ) AS query1
UNION ALL
SELECT
    month_parsed_on, year_parsed_on, direction, terminal, line_unified, ship_name_unified, voyage, shipment_date, container_number, container_size, container_type_unified, teu, container_count, is_empty, goods_name, tnved, tnved_group_name, goods_weight_with_package, shipper_name, shipper_inn, shipper_name_unified, expeditor, tracking_country_unified, tracking_seaport_unified, region, lat_port, long_port, order_status, 1 AS rows_number
FROM default.export_enriched
WHERE terminal = 'НЛЭ'