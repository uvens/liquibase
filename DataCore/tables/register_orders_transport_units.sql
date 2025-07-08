CREATE TABLE IF NOT EXISTS DataCore.register_orders_transport_units
(
    `key_id` String,

    `uuid` DEFAULT generateUUIDv4(),

    `order_number` Nullable(String),

    `transport_units_number` Nullable(String),

    `transport_units_type` Nullable(String),

    `transport_units_owner` Nullable(String),

    `transport_units_view` Nullable(String),

    `transport_units_redistration` Nullable(String),

    `transport_units_documents` Nullable(String),

    `original_file_parsed_on` Nullable(String),

    `sign` Int8,

    `is_obsolete_date` Nullable(String)
)
ENGINE = CollapsingMergeTree(sign)
ORDER BY (key_id, uuid)