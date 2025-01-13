CREATE MATERIALIZED VIEW default.vsk_imp_view_cross_rzhd_ktk
REFRESH AFTER 1 DAY
(

    `month` Int32,

    `year` Nullable(Int32),

    `container_number` Nullable(String),

    `goods_name` Nullable(String),

    `tnved` Nullable(String),

    `company_name_unified` Nullable(String),

    `company_inn` Nullable(String),

    `tracking_seaport_unified` Nullable(String),

    `tracking_country_unified` Nullable(String),

    `line_unified` Nullable(String),

    `container_type_unified` Nullable(String),

    `container_size` Nullable(Int32),

    `terminal` Nullable(String),

    `destination_station` Nullable(String),

    `station_ukp` Nullable(String),

    `direction` Nullable(String),

    `departure_month` UInt8,

    `departure_year` UInt16,

    `departure_date` Date,

    `container_no` Nullable(String),

    `cargo_according_to_the_harmonized_nomenclature_of_goods_gng` Nullable(String),

    `cargo_code_according_to_the_harmonized_nomenclature_of_goods_gng` Nullable(String),

    `common_shipper` Nullable(String),

    `common_consignee` Nullable(String),

    `departure_station_of_the_rf` Nullable(String),

    `rf_destination_station` Nullable(String),

    `type_of_transportation` Nullable(String),

    `ktk_container_type_unified` Nullable(String),

    `name_of_cargo` Nullable(String),

    `departure_region` Nullable(String),

    `destination_region` Nullable(String),

    `road` Nullable(String),

    `manager` Nullable(String),

    `department` Nullable(String),

    `phone_number_crm` Nullable(String),

    `email_crm` Nullable(String),

    `telephone_number_compass` Nullable(String),

    `email_compass` Nullable(String)
)
ENGINE = MergeTree
ORDER BY month
SETTINGS index_granularity = 8192
AS SELECT
    vsk.month AS month,
    vsk.year AS year,
    vsk.container_number AS container_number,
    vsk.goods_name AS goods_name,
    vsk.tnved AS tnved,
    vsk.consignee_name_unified AS company_name_unified,
    vsk.consignee_inn AS company_inn,
    vsk.tracking_seaport_unified AS tracking_seaport_unified,
    vsk.tracking_country_unified AS tracking_country_unified,
    vsk.line_unified AS line_unified,
    vsk.container_type_unified AS container_type_unified,
    vsk.container_size AS container_size,
    vsk.terminal AS terminal,
    vsk.destination_station AS destination_station,
    vsk.station_ukp AS station_ukp,
    vsk.direction AS direction,
    ktk.departure_month AS departure_month,
    ktk.departure_year AS departure_year,
    ktk.departure_date AS departure_date,
    ktk.container_no AS container_no,
    ktk.cargo_according_to_the_harmonized_nomenclature_of_goods_gng AS cargo_according_to_the_harmonized_nomenclature_of_goods_gng,
    ktk.cargo_code_according_to_the_harmonized_nomenclature_of_goods_gng AS cargo_code_according_to_the_harmonized_nomenclature_of_goods_gng,
    ktk.common_shipper AS common_shipper,
    ktk.common_consignee AS common_consignee,
    ktk.departure_station_of_the_rf AS departure_station_of_the_rf,
    ktk.rf_destination_station AS rf_destination_station,
    ktk.type_of_transportation AS type_of_transportation,
    ktk.container_type_unified AS ktk_container_type_unified,
    ktk.name_of_cargo AS name_of_cargo,
    ktk.departure_region AS departure_region,
    ktk.destination_region AS destination_region,
    ktk.departure_road AS road,
    mcv.manager AS manager,
    mcv.department AS department,
    mcv.telephone1 AS phone_number_crm,
    mcv.emailaddress1 AS email_crm,
    rc.telephone_number AS telephone_number_compass,
    rc.email AS email_compass
FROM default.import_vsk_enriched AS vsk
INNER JOIN rzhd.rzhd_ktk_view AS ktk ON (vsk.year = ktk.departure_year) AND (vsk.month = ktk.departure_month) AND (vsk.container_number = ktk.container_no) AND (ktk.common_consignee != 'ООО "ВСК"') AND (vsk.is_empty = false) AND (ktk.name_of_cargo NOT IN ('КОНТ УН ПРИВ',
 'КОНТЕЙН СП ПРИВ',
 'КОНТ УН НОВЫЕ'))
LEFT JOIN crm.managers_clients_view AS mcv ON vsk.consignee_inn = mcv.kc_inn
LEFT JOIN default.reference_compass AS rc ON rc.inn = vsk.consignee_inn
WHERE (ktk.departure_station_of_the_rf ILIKE '%НАХОДКА%') AND (vsk.year > 2022) AND (ktk.departure_year > 2022) AND (vsk.direction = 'import')
GROUP BY
    vsk.month,
    vsk.year,
    vsk.container_number,
    vsk.goods_name,
    vsk.tnved,
    vsk.consignee_name_unified,
    vsk.consignee_inn,
    vsk.tracking_seaport_unified,
    vsk.tracking_country_unified,
    vsk.line_unified,
    vsk.container_type_unified,
    vsk.container_size,
    vsk.terminal,
    vsk.destination_station,
    vsk.station_ukp,
    vsk.direction,
    ktk.departure_month,
    ktk.departure_year,
    ktk.departure_date,
    ktk.container_no,
    ktk.cargo_according_to_the_harmonized_nomenclature_of_goods_gng,
    ktk.cargo_code_according_to_the_harmonized_nomenclature_of_goods_gng,
    ktk.name_of_cargo,
    ktk.common_shipper,
    ktk.common_consignee,
    ktk.departure_station_of_the_rf,
    ktk.rf_destination_station,
    ktk.type_of_transportation,
    ktk.container_type_unified,
    ktk.name_of_cargo,
    ktk.departure_region,
    ktk.destination_region,
    ktk.departure_road,
    mcv.manager,
    mcv.department,
    mcv.telephone1,
    mcv.emailaddress1,
    rc.telephone_number,
    rc.email
SETTINGS allow_experimental_refreshable_materialized_view = 1;