-- DataCore.plan_fact_with_prev_month source

CREATE VIEW DataCore.plan_fact_with_prev_month
(

    `sign_sale` String,

    `department` Nullable(String),

    `first_day_of_month` Nullable(Date),

    `year` Nullable(Int32),

    `month` Nullable(Int32),

    `direction` Nullable(String),

    `conteiner_count_without_VGO` Nullable(Int64),

    `teu_without_VGO` Nullable(Int64),

    `count_KTK_previos_month_without_VGO` Nullable(Int64),

    `teu_previos_month_without_VGO` Nullable(Int64),

    `conteiner_count_VGO` Nullable(Int64),

    `teu_VGO` Nullable(Int64),

    `count_KTK_previos_month_VGO` Nullable(Int64),

    `teu_previos_month_VGO` Nullable(Int64)
)
AS SELECT
    'факт' AS sign_sale,

    department,

    date AS first_day_of_month,

    toYear(date) AS year,

    toMonth(date) AS month,

    direction,

    SUMIf(container_count,
 client_or_VGO NOT ILIKE 'ВГО') AS conteiner_count_without_VGO,

    SUMIf(teu,
 client_or_VGO NOT ILIKE 'ВГО') AS teu_without_VGO,

    lagInFrame(conteiner_count_without_VGO) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC) AS count_KTK_previos_month_without_VGO,

    lagInFrame(teu_without_VGO) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC) AS teu_previos_month_without_VGO,

    SUMIf(container_count,
 client_or_VGO ILIKE 'ВГО') AS conteiner_count_VGO,

    SUMIf(teu,
 client_or_VGO ILIKE 'ВГО') AS teu_VGO,

    lagInFrame(conteiner_count_VGO) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC) AS count_KTK_previos_month_VGO,

    lagInFrame(teu_VGO) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC) AS teu_previos_month_VGO
FROM
(
    SELECT
        date,

        department,

        direction
    FROM
    (
        SELECT
            date,

            department
        FROM
        (
            SELECT toDate(first_date) + toIntervalMonth(arrayJoin(range(CAST(dateDiff('month',
 first_date,
 last_date),
 'UInt32')))) AS date
            FROM
            (
                SELECT
                    toDate('2022-01-01') AS first_date,

                    max(operation_date) AS last_date
                FROM DataCore.natural_indicators_by_transaction_fact_date_view AS nibtfd
                WHERE is_full = true
            )
        )
        LEFT ARRAY JOIN (
                SELECT groupArrayDistinct(department)
                FROM DataCore.natural_indicators_by_transaction_fact_date_view
            ) AS department
    )
    LEFT ARRAY JOIN (
            SELECT groupArrayDistinct(direction)
            FROM DataCore.natural_indicators_by_transaction_fact_date_view
        ) AS direction
) AS t
LEFT JOIN
(
    SELECT
        dateTrunc('month',
 CAST(operation_date,
 'date')) AS first_day_month,

        department,

        direction,

        teu,

        container_count,

        toYear(operation_date) AS year_sale,

        toMonth(operation_date) AS month_sale,

        multiIf(client ILIKE '%дкп%',
 'ВГО',
 client ILIKE '%манп%',
 'ВГО',
 client ILIKE '%смарт%',
 'ВГО',
 client ILIKE '%псг%',
 'ВГО',
 client ILIKE '%волгоград%',
 'ВГО',
 client ILIKE '%ruscon (shanghai)%',
 'ВГО',
 client ILIKE '%рускон%',
 'ВГО',
 client) AS client_or_VGO
    FROM DataCore.natural_indicators_by_transaction_fact_date_view AS nibtfd
    WHERE is_full = true
) AS t1 ON (t.date = t1.first_day_month) AND (t.department = t1.department) AND (t.direction = t1.direction)
GROUP BY
    date,

    toYear(date),

    toMonth(date),

    department,

    direction
UNION ALL
SELECT
    'план',

    department,

    toDate(concat(toString(year),
 '-',
 toString(month),
 '-01')),

    year,

    month,

    direction,

    SUMIf(container_count,
 client_or_VGO NOT ILIKE 'ВГО') AS conteiner_count_without_VGO,

    SUMIf(teu,
 client_or_VGO NOT ILIKE 'ВГО') AS teu_without_VGO,

    multiIf((((month - lagInFrame(month) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC)) = 1) AND (year = lagInFrame(year) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC))) OR (((month - lagInFrame(month) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC)) = -11) AND ((year - lagInFrame(year) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC)) = 1)),
 lagInFrame(conteiner_count_without_VGO) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC),
 0) AS count_KTK_previos_month_without_VGO,

    multiIf((((month - lagInFrame(month) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC)) = 1) AND (year = lagInFrame(year) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC))) OR (((month - lagInFrame(month) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC)) = -11) AND ((year - lagInFrame(year) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC)) = 1)),
 lagInFrame(teu_without_VGO) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC),
 0) AS teu_previos_month_without_VGO,

    SUMIf(container_count,
 client_or_VGO ILIKE 'ВГО') AS conteiner_count_VGO,

    SUMIf(teu,
 client_or_VGO ILIKE 'ВГО') AS teu_VGO,

    multiIf((((month - lagInFrame(month) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC)) = 1) AND (year = lagInFrame(year) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC))) OR (((month - lagInFrame(month) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC)) = -11) AND ((year - lagInFrame(year) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC)) = 1)),
 lagInFrame(conteiner_count_VGO) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC),
 0) AS count_KTK_previos_month_VGO,

    multiIf((((month - lagInFrame(month) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC)) = 1) AND (year = lagInFrame(year) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC))) OR (((month - lagInFrame(month) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC)) = -11) AND ((year - lagInFrame(year) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC)) = 1)),
 lagInFrame(teu_VGO) OVER (PARTITION BY department,
 direction ORDER BY year ASC,
 month ASC),
 0) AS teu_previos_month_VGO
FROM
(
    SELECT
        *,

        multiIf(client ILIKE '%дкп%',
 'ВГО',
 client ILIKE '%манп%',
 'ВГО',
 client ILIKE '%смарт%',
 'ВГО',
 client ILIKE '%псг%',
 'ВГО',
 client ILIKE '%волгоград%',
 'ВГО',
 client ILIKE '%shanghai%',
 'ВГО',
 client) AS client_or_VGO
    FROM DataCore.sales_plan_view
) AS t1
GROUP BY
    department,

    year,

    month,

    direction;