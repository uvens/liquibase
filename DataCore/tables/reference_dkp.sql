CREATE TABLE IF NOT EXISTS DataCore.reference_dkp
(

    `block` String,

    `essence` Nullable(String),

    `name` String,

    `unified_name` Nullable(String)
)
ENGINE = MergeTree
ORDER BY block;