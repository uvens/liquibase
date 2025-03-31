CREATE VIEW DataCore.freight_rzhd_auto_information
AS SELECT
    df.order_number,
    df.direction,
    df.client_inn,
    df.client,
    df.department,
    df.operation_date,
    df.booking_discharge_port AS departure_point,
    df.booking_load_port AS destination_point,
    false AS sign_border_crossing_point,
    df.is_freight AS sing_freight,
    df.operation_segment AS freight_segment,
    multiIf(
        discharge_load_port = 'NOVOROSSIYSK',
        'Азово-Черноморский',
        discharge_load_port = 'SAINT-PETERSBURG',
        'Балтийский',
        discharge_load_port = 'VOSTOCHNYY',
        'Дальневосточный',
        NULL
    ) AS bay_freight,
    if(count(df.container) IS NULL, NULL, count(df.container)) AS count_containers,
    if(sum(df.container_size) IS NULL, NULL, round(sum(df.container_size) / 20, 1)) AS teu,
    'фрахт' AS sign_type
FROM DataCore.datacore_freight_view AS df
GROUP BY
    df.order_number,
    df.direction,
    df.client_inn,
    df.client,
    df.department,
    df.operation_date,
    df.booking_discharge_port,
    df.booking_load_port,
    sign_border_crossing_point,
    sing_freight,
    freight_segment,
    bay_freight,
    sign_type
UNION ALL
SELECT
    order_number,
    direction,
    client_inn,
    client,
    department,
    operation_date,
    departure_point,
    destination_point,
    is_border_crossing_point AS sign_border_crossing_point,
    false AS sing_freight,
    NULL AS freight_segment,
    NULL AS bay_freight,
    if(count(container_number) IS NULL, NULL, count(container_number)) AS count_containers,
    multiIf(sum(container_size) IS NULL, NULL, round(sum(container_size) / 20, 1)) AS teu,
    'ржд' AS sign_type
FROM DataCore.rzhd_by_operations_report_view AS rbor
GROUP BY
    order_number,
    direction,
    client_inn,
    client,
    department,
    operation_date,
    departure_point,
    destination_point,
    sign_border_crossing_point,
    sing_freight,
    freight_segment,
    bay_freight,
    sign_type
UNION ALL
SELECT
    order_number,
    direction,
    'нет данных' AS client_inn,
    client,
    department,
    date_delivery_fact AS operation_date,
    departure_point,
    destination_point,
    false AS sign_border_crossing_point,
    false AS sing_freight,
    NULL AS freight_segment,
    NULL AS bay_freight,
    if(count(container_number) IS NULL, NULL, count(container_number)) AS count_containers,
    multiIf(sum(container_size) IS NULL, NULL, round(sum(container_size) / 20, 1)) AS teu,
    'авто' AS sign_type
FROM DataCore.auto_pickup_general_report_view AS apgr
GROUP BY
    order_number,
    direction,
    client_inn,
    client,
    department,
    operation_date,
    departure_point,
    destination_point,
    sign_border_crossing_point,
    sing_freight,
    freight_segment,
    bay_freight,
    sign_type;