CREATE MATERIALIZED VIEW fts.bay_terminal_fts
REFRESH AFTER 1 DAY
(

    `warehouse_area` Nullable(String),

    `warehouse_city` Nullable(String),

    `warehouse_street` Nullable(String),

    `port_terminal_fts` String,

    `bay_fts` Nullable(String)
)
ENGINE = MergeTree
ORDER BY port_terminal_fts
SETTINGS index_granularity = 8192
AS SELECT
    warehouse_area,
    warehouse_city,
    warehouse_street,
    multiIf(((warehouse_area ILIKE '%новорос%') OR (warehouse_area ILIKE '%краснод%')) AND ((warehouse_street ILIKE '%Сухум%') OR (warehouse_street ILIKE '%НУТЭП%')),
 'НУТЭП',
 ((warehouse_area ILIKE '%новорос%') OR (warehouse_area ILIKE '%краснод%')) AND ((warehouse_street ILIKE '% мира%') OR (warehouse_street ILIKE '%мира %') OR (warehouse_street ILIKE '%НЛЭ%') OR (warehouse_street ILIKE '%НОВОРОСЛЕСЭКСПОРТ%')),
 'НЛЭ',
 ((warehouse_area ILIKE '%новорос%') OR (warehouse_area ILIKE '%краснод%')) AND (((warehouse_street ILIKE '%портовая%') AND (warehouse_street ILIKE '%14%')) OR (warehouse_street ILIKE '%НМТП%')),
 'НМТП',
 ((warehouse_city ILIKE '%петербург%') OR (warehouse_city ILIKE '%спб%')) AND (((warehouse_street ILIKE '%межевой%') AND (warehouse_street ILIKE '%5%')) OR (warehouse_street ILIKE '%ПКТ%') OR ((warehouse_street ILIKE '%первый%') AND (warehouse_street ILIKE '%конт%'))),
 'ПКТ',
 ((warehouse_city ILIKE '%петербург%') OR (warehouse_city ILIKE '%спб%')) AND ((warehouse_street ILIKE '%гладкий%') OR (warehouse_street ILIKE '%ПЕТРОЛЕСПОРТ%') OR (warehouse_street ILIKE '%плп%') OR (warehouse_street ILIKE '%лесной%')),
 'ПЛП',
 (warehouse_area ILIKE '%ленинград%') AND (warehouse_street ILIKE '%усть-лу%'),
 'УЛКТ',
 ((warehouse_city ILIKE '%петербург%') OR (warehouse_city ILIKE '%спб%')) AND (((warehouse_street ILIKE '%угольн%') AND (warehouse_street ILIKE '%гавань%') AND (warehouse_street ILIKE '%элеваторн%') AND (warehouse_street ILIKE '%22%')) OR (warehouse_street ILIKE '%ктсп%')),
 'КТСП',
 ((warehouse_city ILIKE '%петербург%') OR (warehouse_city ILIKE '%спб%')) AND (warehouse_street ILIKE '%ТУРУХТАННЫЕ%') AND (warehouse_street ILIKE '%17%'),
 'НЕВА-МЕТАЛЛ',
 ((warehouse_city ILIKE '%петербург%') OR (warehouse_city ILIKE '%спб%')) AND (((warehouse_street ILIKE '%ТУРУХТАННЫЕ%') AND (warehouse_street ILIKE '%26%')) OR (warehouse_street ILIKE '%мгс%')),
 'МГС-Терминал',
 ((warehouse_city ILIKE '%петербург%') OR (warehouse_city ILIKE '%спб%')) AND ((warehouse_street ILIKE '%РЫБНЫЙ%') OR ((warehouse_street ILIKE '%элеваторн%') AND (warehouse_street ILIKE '%10%')) OR (warehouse_street ILIKE '%тмрп%')),
 'ТМРП',
 ((warehouse_city ILIKE '%петербург%') OR (warehouse_city ILIKE '%спб%')) AND (((warehouse_street ILIKE '%КАНОНЕРСКИЙ%') AND (warehouse_street ILIKE '%41%')) OR (warehouse_street ILIKE '% свят%') OR (warehouse_street ILIKE '%св.%')),
 'Терминал Святого Петра',
 ((warehouse_city ILIKE '%петербург%') OR (warehouse_city ILIKE '%спб%') OR (warehouse_city ILIKE '%ломоносов%')) AND (((warehouse_street ILIKE '%краснофлотск%') AND (warehouse_street ILIKE '%49%')) OR (warehouse_street ILIKE '%феникс%') OR (warehouse_street ILIKE '%бронка%')),
 'Феникс (Бронка)',
 (warehouse_area ILIKE '%КАЛИНИНГРАД%') AND (warehouse_city ILIKE '%КАЛИНИНГРАД%') AND (warehouse_street ILIKE '%ПОРТОВ%'),
 'КМТП',
 (warehouse_area ILIKE '%КАЛИНИНГРАД%') AND (warehouse_city ILIKE '%БАЛТИЙСК%') AND ((warehouse_street ILIKE '%НИЖН%') OR (warehouse_street ILIKE '%бск%')),
 'БСК',
 (warehouse_area ILIKE '%приморск%') AND (((warehouse_street ILIKE '%БЕРЕЗОВ%') AND (warehouse_street ILIKE '%25%')) OR (warehouse_street ILIKE '%ВМРП%') OR ((warehouse_street ILIKE '%БЕРЁЗОВ%') AND (warehouse_street ILIKE '%25%')) OR ((warehouse_street ILIKE '%РЫБНЫЙ%') AND (warehouse_city ILIKE '%Владивосток%'))),
 'ВМРП/ВМКТ',
 (warehouse_area ILIKE '%приморск%') AND (((warehouse_street ILIKE '%42%') AND (warehouse_street ILIKE '%причал%')) OR ((warehouse_street ILIKE '%полтавск%') AND (warehouse_street ILIKE '%18%')) OR (warehouse_street ILIKE '%первомайск%')),
 'ВМПП',
 (warehouse_area ILIKE '%приморск%') AND (((warehouse_street ILIKE '%СТРЕЛЬНИКОВ%') AND (warehouse_street ILIKE '%9%')) OR (warehouse_street ILIKE '%вмтп%')),
 'ВМТП',
 (warehouse_area ILIKE '%приморск%') AND ((warehouse_street ILIKE '%ДАЛЬЗАВОДСКАЯ%') OR (warehouse_street ILIKE '%пасифик%')),
 'ПЛ',
 (warehouse_area ILIKE '%приморск%') AND (((warehouse_street ILIKE '%ВОСТОЧНАЯ%') AND (warehouse_street ILIKE '%СТИВИДОРНАЯ%')) OR (warehouse_street ILIKE '% ВСК%') OR (warehouse_street ILIKE '%"ВСК%') OR ((warehouse_street ILIKE '%ВНУТРИПОРТОВАЯ%') AND (warehouse_street ILIKE '%14%')) OR (warehouse_street ILIKE 'ВСК')),
 'ВСК',
 NULL) AS port_terminal_fts,
    multiIf((port_terminal_fts = 'НУТЭП') OR (port_terminal_fts = 'НЛЭ') OR (port_terminal_fts = 'НМТП'),
 'Азово-Черноморский',
 (port_terminal_fts = 'ПКТ') OR (port_terminal_fts = 'ПЛП') OR (port_terminal_fts = 'УЛКТ') OR (port_terminal_fts = 'КТСП') OR (port_terminal_fts = 'НЕВА-МЕТАЛЛ') OR (port_terminal_fts = 'МГС-Терминал') OR (port_terminal_fts = 'ТМРП') OR (port_terminal_fts = 'Терминал Святого Петра') OR (port_terminal_fts = 'Феникс (Бронка)') OR (port_terminal_fts = 'КМТП') OR (port_terminal_fts = 'БСК'),
 'Балтийский',
 (port_terminal_fts = 'ВМРП/ВМКТ') OR (port_terminal_fts = 'ВМПП') OR (port_terminal_fts = 'ВМТП') OR (port_terminal_fts = 'ПЛ') OR (port_terminal_fts = 'ВСК'),
 'Дальневосточный',
 NULL) AS bay_fts
FROM fts.fts_view AS fv
WHERE (port_terminal_fts IS NOT NULL) AND (year = 2023)
GROUP BY
    1,
    2,
    3,
    4,
    5
SETTINGS allow_experimental_refreshable_materialized_view = 1;