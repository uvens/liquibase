CREATE VIEW DataCore.modal_types
AS SELECT
    ord.date AS order_date,
    ord.order_number AS order_number,
    ord.container_number AS container_number,
    tu.owner AS owner,
    rzhd_segment,
    freight_segment,
    auto_segment,
    port_services_segment,
    terminal_warehouse_services_segment,
    agency_segment,
    air_delivery_segment,
    sum((((((rzhd_segment + freight_segment) + auto_segment) + port_services_segment) + terminal_warehouse_services_segment) + agency_segment) + air_delivery_segment) OVER (PARTITION BY ord.date,
        ord.order_number,
        ord.container_number
    ) AS count_segments,
    multiIf(
        (freight_segment = 1) AND ((auto_segment = 1) OR (rzhd_segment = 1)),
        'Мультимодальная',
        (freight_segment = 1) AND (auto_segment IS NULL) AND (rzhd_segment IS NULL),
        'Морская перевозка',
        (auto_segment = 1) AND (rzhd_segment = 1) AND (port_services_segment IS NULL),
        'Интермодальная',
        (auto_segment = 1) AND (port_services_segment = 1),
        'Мультимодальная',
        (auto_segment = 1) AND (rzhd_segment IS NULL) AND (port_services_segment IS NULL),
        'Прямое авто',
        (rzhd_segment = 1) AND (port_services_segment = 1),
        'Мультимодальная',
        (rzhd_segment = 1) AND (port_services_segment IS NULL),
        'Прямое ЖД',
        port_services_segment = 1,
        'Портовые услуги',
        terminal_warehouse_services_segment = 1,
        'Терминальные и складские услуги',
        'прочее'
    ) AS modal_type
FROM DataCore.natural_indicators_by_contracts_segments_view AS ord
LEFT JOIN
(
    SELECT
        date,
        order_number,
        container_number,
        CAST('1', 'Nullable(Int64)') AS rzhd_segment
    FROM DataCore.natural_indicators_by_contracts_segments_view AS nibcs
    WHERE segment = 'Железнодорожная перевозка'
    GROUP BY
        date,
        order_number,
        container_number,
        rzhd_segment
) AS r ON (ord.date = r.date) AND (ord.order_number = r.order_number) AND (ord.container_number = r.container_number)
LEFT JOIN
(
    SELECT
        date,
        order_number,
        container_number,
        CAST('1', 'Nullable(Int64)') AS freight_segment
    FROM DataCore.natural_indicators_by_contracts_segments_view AS nibcs
    WHERE segment = 'Морская перевозка'
    GROUP BY
        date,
        order_number,
        container_number,
        freight_segment
) AS f ON (ord.date = f.date) AND (ord.order_number = f.order_number) AND (ord.container_number = f.container_number)
LEFT JOIN
(
    SELECT
        date,
        order_number,
        container_number,
        CAST('1', 'Nullable(Int64)') AS auto_segment
    FROM DataCore.natural_indicators_by_contracts_segments_view AS nibcs
    WHERE segment IN ('Автоперевозка',
 'Автоперевозка (внутригород)')
    GROUP BY
        date,
        order_number,
        container_number,
        auto_segment
) AS a ON (ord.date = a.date) AND (ord.order_number = a.order_number) AND (ord.container_number = a.container_number)
LEFT JOIN
(
    SELECT
        date,
        order_number,
        container_number,
        CAST('1', 'Nullable(Int64)') AS port_services_segment
    FROM DataCore.natural_indicators_by_contracts_segments_view AS nibcs
    WHERE segment = 'Портовые услуги'
    GROUP BY
        date,
        order_number,
        container_number,
        port_services_segment
) AS p ON (ord.date = p.date) AND (ord.order_number = p.order_number) AND (ord.container_number = p.container_number)
LEFT JOIN
(
    SELECT
        date,
        order_number,
        container_number,
        CAST('1', 'Nullable(Int64)') AS terminal_warehouse_services_segment
    FROM DataCore.natural_indicators_by_contracts_segments_view AS nibcs
    WHERE segment = 'Терминальные и складские услуги'
    GROUP BY
        date,
        order_number,
        container_number,
        terminal_warehouse_services_segment
) AS tw ON (ord.date = tw.date) AND (ord.order_number = tw.order_number) AND (ord.container_number = tw.container_number)
LEFT JOIN
(
    SELECT
        date,
        order_number,
        container_number,
        CAST('1',v'Nullable(Int64)') AS agency_segment
    FROM DataCore.natural_indicators_by_contracts_segments_view AS nibcs
    WHERE segment = 'Агентирование'
    GROUP BY
        date,
        order_number,
        container_number,
        agency_segment
) AS ag ON (ord.date = ag.date) AND (ord.order_number = ag.order_number) AND (ord.container_number = ag.container_number)
LEFT JOIN
(
    SELECT
        date,
        order_number,
        container_number,
        CAST('1', 'Nullable(Int64)') AS air_delivery_segment
    FROM DataCore.natural_indicators_by_contracts_segments_view AS nibcs
    WHERE segment = 'Авиадоставка'
    GROUP BY
        date,
        order_number,
        container_number,
        air_delivery_segment
) AS ad ON (ord.date = ad.date) AND (ord.order_number = ad.order_number) AND (ord.container_number = ad.container_number)
LEFT JOIN DataCore.transport_units_view AS tu ON tu.container_number = ord.container_number
WHERE ord.segment NOT IN ('Таможенное оформление')
GROUP BY
    ord.date,
    ord.order_number,
    ord.container_number,
    tu.owner,
    r.rzhd_segment,
    f.freight_segment,
    a.auto_segment,
    p.port_services_segment,
    tw.terminal_warehouse_services_segment,
    ag.agency_segment,
    ad.air_delivery_segment
ORDER BY
    ord.date ASC,
    ord.order_number ASC,
    ord.container_number ASC;