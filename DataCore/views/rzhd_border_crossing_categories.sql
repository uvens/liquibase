-- DataCore.rzhd_border_crossing_categories source

CREATE VIEW DataCore.rzhd_border_crossing_categories
(

    `order_number` Nullable(String),

    `container_number` Nullable(String),

    `destination` Array(String),

    `departure` Array(String),

    `border_crossing_category` String
)
AS SELECT
    order_number,

    container_number,

    groupArrayDistinct(destination_point_type) AS destination,

    groupArrayDistinct(departure_point_type) AS departure,

    multiIf((length(destination) = 1) AND (length(departure) = 1) AND (hasAll(destination,
 ['Порт']) = 1) AND (hasAll(departure,
 ['Порт']) = 1),
 'Порт - Порт',
 (length(destination) = 1) AND (length(departure) = 0) AND (hasAll(destination,
 ['Ж.Д. станция']) = 1),
 'null - ЖД',
 (length(destination) = 0) AND (length(departure) = 1) AND (hasAll(departure,
 ['Ж.Д. станция']) = 1),
 'ЖД - null',
 (length(destination) = 1) AND (length(departure) = 1) AND (hasAll(destination,
 ['Ж.Д. станция']) = 1) AND (hasAll(departure,
 ['Ж.Д. станция']) = 1),
 'Прямой ЖД',
 (length(destination) = 1) AND (length(departure) = 2) AND (hasAll(destination,
 ['Ж.Д. станция']) = 1) AND (hasAll(departure,
 ['Населенный пункт',
 'Ж.Д. станция']) = 1),
 'Прямой ЖД',
 (length(destination) = 2) AND (length(departure) = 1) AND (hasAll(destination,
 ['Ж.Д. станция',
 'Населенный пункт']) = 1) AND (hasAll(departure,
 ['Ж.Д. станция']) = 1),
 'Прямой ЖД',
 (length(destination) = 2) AND (length(departure) = 2) AND (hasAll(destination,
 ['Ж.Д. станция',
 'Населенный пункт']) = 1) AND (hasAll(departure,
 ['Ж.Д. станция',
 'Населенный пункт']) = 1),
 'Прямой ЖД',
 (length(destination) = 1) AND (length(departure) = 1) AND (hasAll(destination,
 ['Контейнерный терминал']) = 1) AND (hasAll(departure,
 ['Ж.Д. станция']) = 1),
 'ЖД - Контейнерный терминал',
 (length(destination) IN (1,
 2)) AND (length(departure) = 1) AND (hasAll(destination,
 ['Порт']) = 1) AND (hasAll(departure,
 ['Ж.Д. станция']) = 1),
 'ЖД - Порт',
 (length(destination) = 1) AND (length(departure) = 1) AND (hasAll(destination,
 ['Населенный пункт']) = 1) AND (hasAll(departure,
 ['Ж.Д. станция']) = 1),
 'ЖД - Населенный пункт',
 (length(destination) = 1) AND (length(departure) = 1) AND (hasAll(destination,
 ['Ж.Д. станция']) = 1) AND (hasAll(departure,
 ['Населенный пункт']) = 1),
 'Населенный пункт - ЖД',
 (length(destination) = 1) AND (length(departure) IN (1,
 2)) AND (hasAll(destination,
 ['Ж.Д. станция']) = 1) AND (hasAll(departure,
 ['Порт']) = 1),
 'Порт - ЖД',
 (length(destination) = 1) AND (length(departure) = 1) AND (hasAll(destination,
 ['Населенный пункт']) = 1) AND (hasAll(departure,
 ['Порт']) = 1),
 'Порт - Населенный пункт',
 (length(destination) IN (1,
 2)) AND (length(departure) IN (1,
 2)) AND (hasAll(destination,
 ['Ж.Д. станция']) = 1) AND (hasAll(departure,
 ['Порт']) = 1),
 'Порт - ЖД',
 'Остальное') AS border_crossing_category
FROM DataCore.rzhd_by_operations_report_view AS rborv
WHERE (is_border_crossing_point = true) AND (type_of_relation = 'Третьи стороны') AND (service IN ('Ж/д перевозка',
 'КОМПЛЕКСНАЯ СТАВКА')) AND (operation_year >= 2024)
GROUP BY
    order_number,

    container_number;