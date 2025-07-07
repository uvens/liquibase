CREATE TABLE IF NOT EXISTS DO.staff
(
    `key_id` String,

    `uuid` DEFAULT generateUUIDv4(),

    `manager_fullname` Nullable(String),

    `manager_email` Nullable(String),

    `manager_position_name` Nullable(String),

    `manager_position_id` Nullable(String),

    `pluralist` Nullable(Bool),

    `manager_division_name` Nullable(String),

    `manager_division_id` Nullable(String),

    `manager_department_name` Nullable(String),

    `manager_department_id` Nullable(String),

    `manager_status` Nullable(String),

    `original_file_parsed_on` Nullable(String),

    `sign` Int8,

    `is_obsolete_date` Nullable(String)
)
ENGINE = CollapsingMergeTree(sign)
ORDER BY (key_id, uuid)