CREATE TABLE IF NOT EXISTS DataCore.register_orders
(
    `key_id` String,

    `uuid` DEFAULT generateUUIDv4(),

    `order_number` Nullable(String),

    `order_date` Nullable(Date32),

    `last_update_order` Nullable(Date32),

    `prepared_name` Nullable(String),

    `sales_name` Nullable(String),

    `sales_uid` Nullable(String),

    `sales_start_date` Nullable(Date32),

    `sales_end_date` Nullable(Date32),

    `prepared_cfo` Nullable(String),

    `prepared_uid` Nullable(String),

    `order_cfo` Nullable(String),

    `organisation_name` Nullable(String),

    `organisation_inn` Nullable(String),

    `organisation_uid` Nullable(String),

    `project_crm` Nullable(String),

    `project_crm_uid` Nullable(String),

    `transport_units_plan` Nullable(String),

    `container_dc_plan` Nullable(String),

    `container_hc_plan` Nullable(String),

    `is_multimodality` Nullable(Bool),

    `original_date_string` Nullable(String),

    `original_file_parsed_on` Nullable(String),

    `sign` Int8,

    `is_obsolete_date` Nullable(String)
)
ENGINE = CollapsingMergeTree(sign)
ORDER BY (key_id, uuid)