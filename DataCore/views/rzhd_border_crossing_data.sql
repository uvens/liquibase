-- DataCore.rzhd_border_crossing_data source

CREATE VIEW DataCore.rzhd_border_crossing_data
(

    `key_id` String,

    `uuid` UUID,

    `document_number` Nullable(String),

    `etsng_code_ktk` Nullable(String),

    `etsng_order_base_cargo` Nullable(String),

    `etsng_operation_cargo` Nullable(String),

    `is_border_crossing_point` Nullable(Bool),

    `service` Nullable(String),

    `client_uid` Nullable(String),

    `client` Nullable(String),

    `etsng_name` Nullable(String),

    `container_size` Nullable(Int32),

    `operation_month` Nullable(Int32),

    `operation_date` Nullable(Date32),

    `original_operation_date_string` Nullable(String),

    `direction` Nullable(String),

    `type_of_relation` Nullable(String),

    `department` Nullable(String),

    `container_number` Nullable(String),

    `etsng_code` Nullable(String),

    `destination_point` Nullable(String),

    `destination_station_code` Nullable(String),

    `destination_point_type` Nullable(String),

    `manager` Nullable(String),

    `client_inn` Nullable(String),

    `departure_point` Nullable(String),

    `departure_station_code` Nullable(String),

    `departure_point_type` Nullable(String),

    `order_number` Nullable(String),

    `operation_name` Nullable(String),

    `container_type` Nullable(String),

    `operation_year` Nullable(Int32),

    `original_file_parsed_on` Nullable(String),

    `sign` Int8,

    `is_obsolete_date` Nullable(String),

    `border_point_from_reference_on_destination` Nullable(String),

    `border_point_from_reference_on_departure` Nullable(String)
)
AS WITH border_crossing_points AS
    (
        SELECT DISTINCT concat(seaport,
 ' (',
 type,
 ')') AS point
        FROM DataCore.reference_locations_view AS rlv
        WHERE is_border_crossing = true
    )
SELECT
    rborv.key_id AS key_id,

    rborv.uuid AS uuid,

    rborv.document_number AS document_number,

    rborv.etsng_code_ktk AS etsng_code_ktk,

    rborv.etsng_order_base_cargo AS etsng_order_base_cargo,

    rborv.etsng_operation_cargo AS etsng_operation_cargo,

    rborv.is_border_crossing_point AS is_border_crossing_point,

    rborv.service AS service,

    rborv.client_uid AS client_uid,

    rborv.client AS client,

    rborv.etsng_name AS etsng_name,

    rborv.container_size AS container_size,

    rborv.operation_month AS operation_month,

    rborv.operation_date AS operation_date,

    rborv.original_operation_date_string AS original_operation_date_string,

    rborv.direction AS direction,

    rborv.type_of_relation AS type_of_relation,

    rborv.department AS department,

    rborv.container_number AS container_number,

    rborv.etsng_code AS etsng_code,

    rborv.destination_point AS destination_point,

    rborv.destination_station_code AS destination_station_code,

    rborv.destination_point_type AS destination_point_type,

    rborv.manager AS manager,

    rborv.client_inn AS client_inn,

    rborv.departure_point AS departure_point,

    rborv.departure_station_code AS departure_station_code,

    rborv.departure_point_type AS departure_point_type,

    rborv.order_number AS order_number,

    rborv.operation_name AS operation_name,

    rborv.container_type AS container_type,

    rborv.operation_year AS operation_year,

    rborv.original_file_parsed_on AS original_file_parsed_on,

    rborv.sign AS sign,

    rborv.is_obsolete_date AS is_obsolete_date,

    dest.point AS border_point_from_reference_on_destination,

    dep.point AS border_point_from_reference_on_departure
FROM DataCore.rzhd_by_operations_report_view AS rborv
LEFT JOIN border_crossing_points AS dest ON rborv.destination_point = dest.point
LEFT JOIN border_crossing_points AS dep ON rborv.departure_point = dep.point
WHERE (is_border_crossing_point = true) AND (type_of_relation = 'Третьи стороны') AND (service IN ('Ж/д перевозка',
 'КОМПЛЕКСНАЯ СТАВКА')) AND (operation_year >= 2024);