CREATE VIEW DataCore.freight_rates_booking_view
AS SELECT
    x.freight_rate_uid AS freight_rate_uid,
    im.order_number,
    ex.order_number,
    if(im.freight_rate_uid = x.freight_rate_uid, 'import', 'export') AS direction,
    x.priority AS priority,
    x.pol AS pol,
    x.pod AS pod,
    x.type_pol AS type_pol,
    x.type_pod AS type_pod,
    x.expiration_date AS expiration_date,
    x.start_date AS start_date,
    x.line AS line,
    x.size_and_type AS size_and_type,
    x.rate AS rate,
    x.currency AS currency,
    x.special_rate AS special_rate,
    x.code_special_rate AS code_special_rate,
    x.operator AS operator,
    x.container_owner AS container_owner
FROM DataCore.freight_rates_view AS x
LEFT JOIN
(
    SELECT
        freight_rate_uid,
        order_number
    FROM DataCore.import_bookings
) AS im ON x.freight_rate_uid = im.freight_rate_uid
LEFT JOIN
(
    SELECT
        freight_rate_uid,
        order_number
    FROM DataCore.export_bookings
) AS ex ON x.freight_rate_uid = ex.freight_rate_uid
WHERE (`im.order_number` IS NOT NULL) OR (`ex.order_number` IS NOT NULL);