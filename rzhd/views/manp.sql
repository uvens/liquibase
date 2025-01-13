CREATE MATERIALIZED VIEW rzhd.manp
REFRESH AFTER 1 DAY
(

    `departure_date` Date,

    `departure_road` Nullable(String),

    `departure_station_of_the_rf` Nullable(String),

    `destination_road` Nullable(String),

    `rf_destination_station` Nullable(String),

    `common_shipper` Nullable(String),

    `common_consignee` Nullable(String),

    `payer_of_the_railway_tariff_unified` Nullable(String),

    `cargo_group` Nullable(String),

    `quantity_of_containers` Nullable(Int64),

    `teu` Nullable(Float64),

    `departure_month` UInt8,

    `departure_year` UInt16,

    `departure_month_year` String
)
ENGINE = MergeTree
ORDER BY departure_date
SETTINGS index_granularity = 8192
AS SELECT
    departure_date,
    departure_road,
    departure_station_of_the_rf,
    destination_road,
    rf_destination_station,
    common_shipper,
    common_consignee,
    payer_of_the_railway_tariff_unified,
    cargo_group,
    quantity_of_containers,
    teu,
    departure_month,
    departure_year,
    concat(CAST(departure_month,
 'text'),
 '-',
 CAST(departure_year,
 'text')) AS departure_month_year
FROM rzhd.rzhd_ktk_view
SETTINGS allow_experimental_refreshable_materialized_view = 1;