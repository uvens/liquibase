-- rzhd.Bagulnaya исходный текст

CREATE VIEW rzhd.Bagulnaya
(

    `type_of_transportation` Nullable(String),

    `rf_destination_station` Nullable(String),

    `state_of_destination` Nullable(String),

    `container_tonnage_unified` Nullable(String),

    `wagon_owner` Nullable(String),

    `wagon_owner_group` Nullable(String),

    `container_owner` Nullable(String),

    `container_owner_group` Nullable(String),

    `droup` Nullable(String),

    `teu` Nullable(String)
)
AS SELECT
    type_of_transportation,

    rf_destination_station,

    state_of_destination,

    container_tonnage_unified,

    wagon_owner,

    multiIf(wagon_owner = 'ПАО "ТРАНСКОНТЕЙНЕР"',
 'ТК',
 'СОБ') AS wagon_owner_group,

    container_owner,

    multiIf(container_owner IS NULL,
 'СОБ',
 'ТК') AS container_owner_group,

    multiIf((wagon_owner_group = 'ТК') AND (container_owner_group = 'ТК'),
 'ТК/ТК',
 (wagon_owner_group = 'СОБ') AND (container_owner_group = 'ТК'),
 'СОБ/ТК',
 (wagon_owner_group = 'ТК') AND (container_owner_group = 'СОБ'),
 'ТК/СОБ',
 (wagon_owner_group = 'СОБ') AND (container_owner_group = 'СОБ'),
 'СОБ/СОБ',
 'нет данных') AS droup,

    teu
FROM
(
    SELECT
        rkv.type_of_transportation AS type_of_transportation,

        rkv.rf_destination_station AS rf_destination_station,

        rkv.state_of_destination AS state_of_destination,

        rkv.container_tonnage_unified AS container_tonnage_unified,

        rkv.wagon_owner_according_to_egrpo AS wagon_owner,

        tu.owner AS container_owner,

        sum(rkv.teu) AS teu
    FROM rzhd.rzhd_ktk_view AS rkv
    LEFT JOIN DataCore.transport_units AS tu ON rkv.container_no = tu.container_number
    WHERE departure_station_of_the_rf IN ('БАГУЛЬНАЯ')
    GROUP BY
        type_of_transportation,

        rf_destination_station,

        state_of_destination,

        container_tonnage_unified,

        wagon_owner,

        container_owner
);