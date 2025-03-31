CREATE VIEW DataCore.exp_imp_bookings_fact
AS SELECT
    department,
    direction,
    multiIf(direction = 'EXPORT', load_port_bay, direction = 'IMPORT', discharge_port_bay, NULL) AS bay,
    toMonth(sob) AS sob_month,
    toYear(sob) AS sob_year,
    container_size,
    sum(teu) AS sum_teu,
    sum(container_count) AS sum_container_count
FROM DataCore.exp_imp_bookings AS eib
WHERE (booking_status IN (
           'В работе',
           'Доработан',
           'Доработка',
           'Погружен',
           'Размещение подтверждено',
           'Создан'
       )) AND (sob IS NOT NULL)
GROUP BY
    department,
    direction,
    bay,
    sob_month,
    sob_year,
    container_size
ORDER BY
    department ASC,
    direction ASC,
    bay ASC,
    sob_month ASC,
    sob_year ASC,
    container_size ASC;