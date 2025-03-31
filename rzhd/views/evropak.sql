-- rzhd.evropak исходный текст

CREATE VIEW rzhd.evropak
(

    `container_number` Nullable(String),

    `container_tonnage` Nullable(String),

    `departure_station_rf` Nullable(String),

    `destination_station_rf` Nullable(String),

    `departure_state` Nullable(String),

    `destination_state` Nullable(String),

    `sign_departure_station_rf` Nullable(String),

    `sign_destination_station_rf` Nullable(String),

    `cargo_name` Nullable(String),

    `shipper_by_puzt` Nullable(String),

    `consignee_by_puzt` Nullable(String),

    `departure_day_report` Nullable(Date),

    `departure_region` Nullable(String),

    `destination_region` Nullable(String),

    `payer` Nullable(String)
)
AS SELECT
    rzhd_weekly.container_no AS container_number,

    rzhd_weekly.container_tonnage AS container_tonnage,

    rzhd_weekly.departure_station_of_the_rf AS departure_station_rf,

    rzhd_weekly.rf_destination_station AS destination_station_rf,

    rzhd_weekly.state_of_departure AS departure_state,

    rzhd_weekly.state_of_destination AS destination_state,

    rzhd_weekly.sign_of_departure_station_of_the_rf AS sign_departure_station_rf,

    rzhd_weekly.sign_of_destination_station_of_the_rf AS sign_destination_station_rf,

    rzhd_weekly.name_of_cargo AS cargo_name,

    rzhd_weekly.shipper_by_puzt AS shipper_by_puzt,

    rzhd_weekly.consignee_by_puzt AS consignee_by_puzt,

    rzhd_weekly.departure_day_report AS departure_day_report,

    rzhd_weekly.departure_region AS departure_region,

    rzhd_weekly.destination_region AS destination_region,

    rzhd_weekly.payer_of_the_railway_tariff AS payer
FROM rzhd.rzhd_weekly
WHERE shipper_by_puzt = 'ООО "Европак-Юг"';