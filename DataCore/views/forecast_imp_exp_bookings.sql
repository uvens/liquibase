CREATE VIEW DataCore.forecast_imp_exp_bookings
AS SELECT
    fv.direction AS direction,
    fv.year_parsed_on AS year,
    fv.month_parsed_on AS month,
    ie.line,
    fv.port_bay AS port_bay,
    fv.container_count_plan AS container_count_plan,
    ie.container_count_fact AS container_count_fact,
    fv.teu_plan AS teu_plan,
    ie.teu_fact AS teu_fact
FROM
(
    SELECT
        direction,
        port_bay,
        year_parsed_on,
        month_parsed_on,
        sum(container_count) AS container_count_plan,
        sum(teu) AS teu_plan
    FROM DataCore.forecast_view
    GROUP BY
        year_parsed_on,
        month_parsed_on,
        direction,
        port_bay
) AS fv
LEFT JOIN
(
    SELECT
        'IMPORT' AS direction,
        toYear(booking_date) AS booking_year,
        toMonth(booking_date) AS booking_month,
        line,
        discharge_port_bay AS port_bay,
        sum(container_count) AS container_count_fact,
        sum(round(container_size / 20, 1) * container_count) AS teu_fact
    FROM DataCore.import_bookings_view
    WHERE line = 'CSTAR'
    GROUP BY
        booking_year,
        booking_month,
        line,
        port_bay
    UNION ALL
    SELECT
        'EXPORT' AS direction,
        toYear(booking_date) AS booking_year,
        toMonth(booking_date) AS booking_month,
        line,
        load_port_bay AS port_bay,
        sum(container_count) AS container_count_fact,
        sum(round(container_size / 20, 1) * container_count) AS teu_fact
    FROM DataCore.export_bookings_view
    WHERE line = 'CSTAR'
    GROUP BY
        booking_year,
        booking_month,
        line,
        port_bay
) AS ie ON (fv.direction = ie.direction) AND (fv.year_parsed_on = ie.booking_year) AND (fv.month_parsed_on = ie.booking_month) AND (fv.port_bay = ie.port_bay);