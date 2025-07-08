CREATE TABLE IF NOT EXISTS DataCore.register_orders_segment
(
    `key_id` String,

    `uuid` DEFAULT generateUUIDv4(),

    `order_number` Nullable(String),

    `logistics_segment` Nullable(String),

    `point_departure` Nullable(String),

    `point_destination` Nullable(String),

    `planned_start_date` Nullable(Date32),

    `planned_end_date` Nullable(Date32),

    `fact_start_date` Nullable(Date32),

    `fact_end_date` Nullable(Date32),

    `current_state` Nullable(String),

    `condition_status` Nullable(String),

    `original_date_string` Nullable(String),

    `original_file_parsed_on` Nullable(String),

    `sign` Int8,

    `is_obsolete_date` Nullable(String)
)
ENGINE = CollapsingMergeTree(sign)
ORDER BY (key_id, uuid)