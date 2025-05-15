CREATE TABLE IF NOT EXISTS DO.reference_contracts
(
    `key_id` String,

    `uuid` DEFAULT generateUUIDv4(),

    `do_uid` Nullable(String),

    `heading` Nullable(String),

    `template_name` Nullable(String),

    `contract_number` Nullable(String),

    `contract_date` Nullable(Date32),

    `type_of_relationship` Nullable(String),

    `additional_agreement` Nullable(Bool),

    `organization_uid` Nullable(String),

    `organization_inn` Nullable(String),

    `organization_name` Nullable(String),

    `counterparty_uid` Nullable(String),

    `counterparty_inn` Nullable(String),

    `counterparty_name` Nullable(String),

    `prepared_uid` Nullable(String),

    `prepared_name` Nullable(String),

    `prepared_cfo` Nullable(String),

    `responsible_uid` Nullable(String),

    `responsible_name` Nullable(String),

    `responsible_cfo` Nullable(String),

    `document_form` Nullable(String),

    `date_of_creation` Nullable(Date32),

    `approval_status` Nullable(String),

    `approvals_date` Nullable(Date32),

    `signing_status` Nullable(String),

    `signing_date` Nullable(Date32),

    `returned_archive` Nullable(Bool),

    `returned_archive_date` Nullable(Date32),

    `date_tripartite_agreement` Nullable(Date32),

    `number_tripartite_agreement` Nullable(String),

    `original_file_parsed_on` Nullable(String),

    `sign` Int8,

    `is_obsolete_date` Nullable(String)
)
ENGINE = CollapsingMergeTree(sign)
ORDER BY (key_id, uuid)