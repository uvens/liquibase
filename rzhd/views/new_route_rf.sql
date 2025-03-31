-- rzhd.new_route_rf исходный текст

CREATE VIEW rzhd.new_route_rf
(

    `type_of_transportation` Nullable(String),

    `text_route_number` Nullable(String),

    `text_route_number_count` Nullable(String),

    `route_min_date` Date,

    `route_month` Nullable(String),

    `route_year` Nullable(String),

    `departure_station_code_of_rf` Nullable(String),

    `departure_station_of_the_rf` Nullable(String),

    `departure_region` Nullable(String),

    `destination_station_code_of_rf` Nullable(String),

    `rf_destination_station` Nullable(String),

    `destination_region` Nullable(String),

    `payer_of_the_railway_tariff_unified` Nullable(String),

    `shipper_okpo` Nullable(String),

    `shipper_by_puzt` Nullable(String),

    `consignee_okpo` Nullable(String),

    `consignee_by_puzt` Nullable(String),

    `teu` Nullable(Int64)
)
AS WITH
    name_route AS
    (
        SELECT
            type_of_transportation,

            departure_station_code_of_rf,

            departure_station_of_the_rf,

            departure_region,

            destination_station_code_of_rf,

            rf_destination_station,

            destination_region,

            shipper_okpo,

            shipper_by_puzt,

            consignee_okpo,

            consignee_by_puzt,

            payer_of_the_railway_tariff_unified
        FROM rzhd.rzhd_ktk_view AS rkv
        WHERE park_type = 'груженые'
        GROUP BY
            type_of_transportation,

            departure_station_code_of_rf,

            departure_station_of_the_rf,

            departure_region,

            destination_station_code_of_rf,

            rf_destination_station,

            destination_region,

            shipper_okpo,

            shipper_by_puzt,

            consignee_okpo,

            consignee_by_puzt,

            payer_of_the_railway_tariff_unified
    ),

    count_teu AS
    (
        SELECT
            type_of_transportation,

            departure_station_code_of_rf,

            destination_station_code_of_rf,

            shipper_okpo,

            consignee_okpo,

            payer_of_the_railway_tariff_unified,

            sum(teu) AS teu
        FROM rzhd.rzhd_ktk_view AS rkv
        WHERE park_type = 'груженые'
        GROUP BY
            type_of_transportation,

            departure_station_code_of_rf,

            destination_station_code_of_rf,

            shipper_okpo,

            consignee_okpo,

            payer_of_the_railway_tariff_unified
    ),

    ukp_priznak AS
    (
        SELECT
            route_number,

            min(departure_date) OVER (PARTITION BY route_number) AS route_min_date,

            concat('М_',
 CAST(route_number,
 'text')) AS text_route_number,

            CAST(toMonth(route_min_date),
 'text') AS route_month,

            CAST(toYear(route_min_date),
 'text') AS route_year,

            type_of_transportation,

            departure_station_code_of_rf,

            destination_station_code_of_rf,

            shipper_okpo,

            consignee_okpo,

            payer_of_the_railway_tariff_unified,

            count_teu
        FROM
        (
            SELECT
                departure_date,

                type_of_transportation,

                dense_rank() OVER (ORDER BY type_of_transportation ASC,
 departure_station_code_of_rf ASC,
 destination_station_code_of_rf ASC,
 shipper_okpo ASC,
 consignee_okpo ASC,
 payer_of_the_railway_tariff_unified ASC) AS route_number,

                departure_station_code_of_rf,

                destination_station_code_of_rf,

                shipper_okpo,

                consignee_okpo,

                payer_of_the_railway_tariff_unified,

                count_teu,

                count_trains_from_36_to_152,

                multiIf(ostatok_teu < 36,
 0,
 1) AS count_trains_from_ostatok,

                count_trains_from_36_to_152 + count_trains_from_ostatok AS count_trains_total
            FROM
            (
                SELECT
                    departure_date,

                    type_of_transportation,

                    departure_station_code_of_rf,

                    destination_station_code_of_rf,

                    shipper_okpo,

                    consignee_okpo,

                    payer_of_the_railway_tariff_unified,

                    sum(teu) AS count_teu,

                    multiIf(sum(teu) < 36,
 0,
 sum(teu) <= 152,
 1,
 intDiv(sum(teu),
 152)) AS count_trains_from_36_to_152,

                    sum(teu) - (count_trains_from_36_to_152 * 152) AS ostatok_teu
                FROM rzhd.rzhd_ktk_view AS rkv
                WHERE (park_type = 'груженые') AND ((shipper_okpo NOT IN ('0',
 '000000000000',
 '00000',
 '000000',
 '0000000',
 '00000000')) AND (consignee_okpo NOT IN ('0',
 '000000000000',
 '00000',
 '000000',
 '0000000',
 '00000000')))
                GROUP BY
                    departure_date,

                    type_of_transportation,

                    departure_station_code_of_rf,

                    destination_station_code_of_rf,

                    shipper_okpo,

                    consignee_okpo,

                    payer_of_the_railway_tariff_unified
            )
            WHERE count_trains_total > 0
        )
    )
SELECT
    up.text_route_number AS text_route_number,

    up.route_min_date AS route_min_date,

    row_number() OVER (PARTITION BY text_route_number) AS text_route_number_count,

    up.type_of_transportation AS type_of_transportation,

    up.route_month AS route_month,

    up.route_year AS route_year,

    up.departure_station_code_of_rf AS departure_station_code_of_rf,

    ccs.departure_station_of_the_rf AS departure_station_of_the_rf,

    ccs.departure_region AS departure_region,

    up.destination_station_code_of_rf AS destination_station_code_of_rf,

    ccs.rf_destination_station AS rf_destination_station,

    ccs.destination_region AS destination_region,

    up.payer_of_the_railway_tariff_unified AS payer_of_the_railway_tariff_unified,

    up.shipper_okpo AS shipper_okpo,

    ccs.shipper_by_puzt AS shipper_by_puzt,

    up.consignee_okpo AS consignee_okpo,

    ccs.consignee_by_puzt AS consignee_by_puzt,

    ct.teu AS teu
FROM ukp_priznak AS up
LEFT JOIN name_route AS ccs ON (up.type_of_transportation = ccs.type_of_transportation) AND (up.departure_station_code_of_rf = ccs.departure_station_code_of_rf) AND (up.destination_station_code_of_rf = ccs.destination_station_code_of_rf) AND (up.shipper_okpo = ccs.shipper_okpo) AND (up.consignee_okpo = ccs.consignee_okpo) AND (up.payer_of_the_railway_tariff_unified = ccs.payer_of_the_railway_tariff_unified)
LEFT JOIN count_teu AS ct ON (up.type_of_transportation = ct.type_of_transportation) AND (up.departure_station_code_of_rf = ct.departure_station_code_of_rf) AND (up.destination_station_code_of_rf = ct.destination_station_code_of_rf) AND (up.shipper_okpo = ct.shipper_okpo) AND (up.consignee_okpo = ct.consignee_okpo) AND (up.payer_of_the_railway_tariff_unified = ct.payer_of_the_railway_tariff_unified)
WHERE (payer_of_the_railway_tariff_unified IS NOT NULL) AND (payer_of_the_railway_tariff_unified NOT IN ('0',
 '#Н/Д')) AND ((shipper_by_puzt NOT IN ('неизвестен',
 'НЕИЗВЕСТЕН')) AND (consignee_by_puzt NOT IN ('неизвестен',
 'НЕИЗВЕСТЕН')))
GROUP BY
    text_route_number,

    route_min_date,

    type_of_transportation,

    route_month,

    route_year,

    departure_station_code_of_rf,

    departure_station_of_the_rf,

    departure_region,

    destination_station_code_of_rf,

    rf_destination_station,

    destination_region,

    payer_of_the_railway_tariff_unified,

    shipper_okpo,

    shipper_by_puzt,

    consignee_okpo,

    consignee_by_puzt,

    teu;