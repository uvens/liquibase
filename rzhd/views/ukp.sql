-- rzhd.ukp исходный текст

CREATE VIEW rzhd.ukp
(

    `departure_date` Date,

    `train_number_whith_prefix` String,

    `departure_station_of_the_rf` Nullable(String),

    `rf_destination_station` Nullable(String),

    `payer_of_the_railway_tariff` Nullable(String),

    `shipper_by_puzt` Nullable(String),

    `consignee_by_puzt` Nullable(String),

    `name_of_cargo` Nullable(String),

    `type_of_transportation` Nullable(String),

    `container_tonnage_unified` Nullable(Int32),

    `container_count_by_tonnage` Nullable(Int64)
)
AS WITH
    count_container_by_size AS
    (
        SELECT
            departure_date,

            departure_station_of_the_rf,

            rf_destination_station,

            shipper_by_puzt,

            consignee_by_puzt,

            name_of_cargo,

            type_of_transportation,

            payer_of_the_railway_tariff,

            container_tonnage_unified,

            sum(quantity_of_containers) AS container_count_by_tonnage
        FROM rzhd.rzhd_ktk_view AS rkv
        WHERE park_type = 'груженые'
        GROUP BY
            departure_date,

            departure_station_of_the_rf,

            rf_destination_station,

            shipper_by_puzt,

            consignee_by_puzt,

            name_of_cargo,

            type_of_transportation,

            payer_of_the_railway_tariff,

            container_tonnage_unified
    ),

    ukp_priznak AS
    (
        SELECT
            departure_date,

            dense_rank() OVER (PARTITION BY toYear(departure_date) ORDER BY departure_date ASC,
 departure_station_of_the_rf ASC,
 rf_destination_station ASC,
 payer_of_the_railway_tariff ASC) AS train_number,

            departure_station_of_the_rf,

            rf_destination_station,

            payer_of_the_railway_tariff,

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

                departure_station_of_the_rf,

                rf_destination_station,

                payer_of_the_railway_tariff,

                sum(teu) AS count_teu,

                multiIf(sum(teu) < 36,
 0,
 sum(teu) <= 152,
 1,
 intDiv(sum(teu),
 152)) AS count_trains_from_36_to_152,

                sum(teu) - (count_trains_from_36_to_152 * 152) AS ostatok_teu
            FROM rzhd.rzhd_ktk_view AS rkv
            WHERE park_type = 'груженые'
            GROUP BY
                departure_date,

                departure_station_of_the_rf,

                rf_destination_station,

                payer_of_the_railway_tariff
        )
        WHERE count_trains_total > 0
    )
SELECT
    up.departure_date,

    concat('Поезд_№_',
 CAST(up.train_number,
 'text'),
 '_',
 CAST(toYear(up.departure_date),
 'text')) AS train_number_whith_prefix,

    up.departure_station_of_the_rf,

    up.rf_destination_station,

    up.payer_of_the_railway_tariff,

    ccs.shipper_by_puzt,

    ccs.consignee_by_puzt,

    ccs.name_of_cargo,

    ccs.type_of_transportation,

    ccs.container_tonnage_unified,

    ccs.container_count_by_tonnage
FROM ukp_priznak AS up
LEFT JOIN count_container_by_size AS ccs ON (up.departure_date = ccs.departure_date) AND (up.departure_station_of_the_rf = ccs.departure_station_of_the_rf) AND (up.rf_destination_station = ccs.rf_destination_station) AND (up.payer_of_the_railway_tariff = ccs.payer_of_the_railway_tariff)
WHERE ccs.container_tonnage_unified IN (20,
 40);