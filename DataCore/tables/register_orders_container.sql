CREATE TABLE IF NOT EXISTS DataCore.register_orders_container
(
    `key_id` String,

    `uuid` DEFAULT generateUUIDv4(),

    `order_number` Nullable(String),

    `container_number` Nullable(String),

    `container_type` Nullable(String),

    `consignment` Nullable(String),

    `container_owner` Nullable(String),

    `original_file_parsed_on` Nullable(String),

    `sign` Int8,

    `is_obsolete_date` Nullable(String)
)
ENGINE = CollapsingMergeTree(sign)
ORDER BY (key_id, uuid)