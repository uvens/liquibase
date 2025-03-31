CREATE VIEW DataCore.freight_working_rates_view
(
    `pol` Nullable(String),
    `pod` Nullable(String),
    `type_pol` Nullable(String),
    `type_pod` Nullable(String),
    `line` Nullable(String),
    `size_and_type` Nullable(String),
    `special_rate` Nullable(String),
    `code_special_rate` Nullable(String),
    `expiration_date` Nullable(Date32),
    `status_freight_rate` Nullable(String),
    `usd` Nullable(Decimal(38, 0)),
    `working_rate` Nullable(String),
    `range` Nullable(String),
    `difference` Nullable(String)
)
AS SELECT
    fr.pol AS pol,
    fr.pod AS pod,
    fr.type_pol AS type_pol,
    fr.type_pod AS type_pod,
    fr.line AS line,
    fr.size_and_type AS size_and_type,
    if(fr.special_rate = true, 'Да', 'Нет') AS special_rate,
    fr.code_special_rate AS code_special_rate,
    fr.expiration_date AS expiration_date,
    status_freight_rate,
    round(USD, 1) AS usd,
    working_rate_new AS working_rate,
    range_new AS range,
    difference
FROM
(
    SELECT
        fr.pol,
        fr.pod,
        fr.type_pol,
        fr.type_pod,
        fr.line,
        fr.size_and_type,
        fr.rate,
        fr.currency,
        fr.special_rate,
        fr.code_special_rate,
        fr.expiration_date,
        multiIf(s.freight_rate_uid IS NOT NULL, 'Поехали', 'Не поехали') AS status_freight_rate,
        round(CAST(
            if(fr.currency = 'EUR', fr.rate * CAST('1.1', 'Decimal(20,\n\n\n\n\n 6)'),
            if(fr.currency = 'TRY', fr.rate * CAST('0.029259', 'Decimal(20,\n\n\n\n\n 6)'),
            if(fr.currency = 'RUB', fr.rate * CAST('0.010786', 'Decimal(20,\n6)'),
            fr.rate * CAST('1', 'Decimal(20,\n\n\n\n\n 6)')))), 'float'),
            0
        ) AS USD,
        if(status_freight_rate = 'Поехали', concat(CAST(USD, 'VARCHAR(16)'), '-', CAST(USD + 100, 'VARCHAR(16)')), '-') AS range,
        range_rates.range_b,
        range_rates.USD_up,
        range_rates.USD_down,
        if(USD <= range_rates.USD_up, 'Да', 'Нет') AS working_rate,
        if(working_rate = 'Да', range_rates.range_b, '-') AS range_final,
        if(working_rate = 'Да',
        CAST(round(USD - range_rates.USD_down, 1), 'VARCHAR(16)'), '-') AS difference,
        min(CAST(USD, 'Decimal(20, \n\n\n\n\n 2)'))
            OVER (PARTITION BY (
                fr.pol,
                fr.pod,
                fr.type_pol,
                fr.type_pod,
                fr.size_and_type
            )
        ) AS min_rate,
        if(status_freight_rate = 'Поехали',
 CAST(USD + 100,
 'VARCHAR(16)'),
 '-') AS max_rate,

        max(max_rate) OVER (PARTITION BY (fr.pol,
 fr.pod,
 fr.type_pol,
 fr.type_pod,
 fr.size_and_type)) AS max_rate_all,

        concat(CAST(min_rate,
 'VARCHAR(16)'),
 '-',
 CAST(max_rate_all,
 'VARCHAR(16)')) AS range_new,

        if((CAST(USD,
 'Decimal(20,
\n\n\n\n\n 2)') >= CAST(min_rate,
 'Decimal(20,
\n\n\n\n\n 2)')) AND (CAST(USD,
 'Decimal(20,
\n\n\n\n\n 2)') <= CAST(max_rate_all,
 'Decimal(20,
\n\n\n\n\n 2)')),
 'Да',
 'Нет') AS working_rate_new
    FROM DataCore.freight_rates_view AS fr
    LEFT JOIN DataCore.freight_rates_booking_view AS s ON fr.freight_rate_uid = s.freight_rate_uid
    INNER JOIN DataCore.freight_rates_booking_view AS b ON (fr.pol = b.pol) AND (fr.pod = b.pod) AND (fr.type_pol = b.type_pol) AND (fr.type_pod = b.type_pod) AND (fr.size_and_type = b.size_and_type) AND (fr.special_rate = b.special_rate) AND (fr.container_owner = b.container_owner)
    ASOF LEFT JOIN
    (
        SELECT
            round(CAST(if(br.currency = 'EUR',
 br.rate * CAST('1.1',
 'Decimal(20,
\n\n\n\n\n 6)'),
 if(br.currency = 'TRY',
 br.rate * CAST('0.029259',
 'Decimal(20,
\n\n\n\n\n 6)'),
 if(br.currency = 'RUB',
 br.rate * CAST('0.010786',
 'Decimal(20,
\n6)'),
 br.rate * CAST('1',
 'Decimal(20,
\n\n\n\n\n 6)')))),
 'float'),
 0) AS USD_down,

            round(USD_down + 100,
 1) AS USD_up,

            if(status_freight_rate_b = 'Поехали',
 concat(CAST(USD,
 'VARCHAR(16)'),
 '-',
 CAST(USD + 100,
 'VARCHAR(16)')),
 '-') AS range_b,

            round(CAST(if(br.currency = 'EUR',
 br.rate * CAST('1.1',
 'Decimal(20,
\n\n\n\n\n 6)'),
 if(br.currency = 'TRY',
 br.rate * CAST('0.029259',
 'Decimal(20,
\n\n\n\n\n 6)'),
 if(br.currency = 'RUB',
 br.rate * CAST('0.010786',
 'Decimal(20,
\n6)'),
 br.rate * CAST('1',
 'Decimal(20,
\n\n\n\n\n 6)')))),
 'float'),
 0) AS USD,

            multiIf(o.freight_rate_uid IS NOT NULL,
 'Поехали',
 'Не поехали') AS status_freight_rate_b,

            br.pol,

            br.pod,

            br.type_pol,

            br.type_pod,

            br.size_and_type,

            br.special_rate,

            br.code_special_rate
        FROM DataCore.freight_rates_view AS br
        LEFT JOIN DataCore.freight_rates_booking_view AS o ON br.freight_rate_uid = o.freight_rate_uid
        WHERE (status_freight_rate_b = 'Поехали') AND (br.expiration_date >= now())
        GROUP BY
            USD_down,

            USD_up,

            status_freight_rate_b,

            br.pol,

            br.pod,

            br.type_pol,

            br.type_pod,

            br.size_and_type,

            br.special_rate,

            br.code_special_rate,

            br.expiration_date,

            br.freight_rate_uid,

            USD,

            range_b
        ORDER BY
            USD_down ASC,

            pol ASC,

            pod ASC,

            type_pol ASC,

            type_pod ASC,

            size_and_type ASC,

            special_rate ASC
    ) AS range_rates ON (fr.pol = range_rates.pol) AND (fr.pod = range_rates.pod) AND (fr.type_pol = range_rates.type_pol) AND (fr.type_pod = range_rates.type_pod) AND (fr.size_and_type = range_rates.size_and_type) AND (fr.special_rate = range_rates.special_rate) AND (USD >= range_rates.USD_down)
    WHERE (fr.expiration_date >= now()) AND (b.pol IS NOT NULL) AND (b.pod IS NOT NULL) AND (b.type_pol IS NOT NULL) AND (b.type_pod IS NOT NULL) AND (b.size_and_type IS NOT NULL) AND (b.special_rate IS NOT NULL) AND (b.container_owner IS NOT NULL) AND (b.expiration_date >= now()) AND (fr.pol IN (
        SELECT pol
        FROM
        (
            SELECT
                pol,

                pod,

                type_pol,

                type_pod,

                line,

                size_and_type,

                rate,

                currency,

                special_rate,

                code_special_rate,

                container_owner,

                expiration_date
            FROM DataCore.freight_rates_booking_view AS x
            WHERE expiration_date >= now()
            GROUP BY
                pol,

                pod,

                type_pol,

                type_pod,

                line,

                size_and_type,

                rate,

                currency,

                special_rate,

                code_special_rate,

                container_owner,

                expiration_date
        )
        GROUP BY pol
    )) AND (fr.pod IN (
        SELECT pod
        FROM
        (
            SELECT
                pol,

                pod,

                type_pol,

                type_pod,

                line,

                size_and_type,

                rate,

                currency,

                special_rate,

                code_special_rate,

                container_owner,

                expiration_date
            FROM DataCore.freight_rates_booking_view AS x
            WHERE expiration_date >= now()
            GROUP BY
                pol,

                pod,

                type_pol,

                type_pod,

                line,

                size_and_type,

                rate,

                currency,

                special_rate,

                code_special_rate,

                container_owner,

                expiration_date
        )
        GROUP BY pod
    ))
    GROUP BY
        fr.pol,

        fr.pod,

        fr.type_pol,

        fr.type_pod,

        fr.line,

        fr.size_and_type,

        fr.rate,

        fr.currency,

        fr.special_rate,

        fr.code_special_rate,

        fr.expiration_date,

        status_freight_rate,

        USD,

        range_rates.range_b,

        range_rates.USD_up,

        range_rates.USD_down
    ORDER BY
        fr.pol ASC,

        fr.pod ASC,

        fr.size_and_type ASC
);