CREATE TABLE IF NOT EXISTS DataCore.common_sales_plan
(
    `uuid` UUID DEFAULT generateUUIDv4(),

    `department` Nullable(String),

    `client` Nullable(String),

    `description` Nullable(String),

    `project` Nullable(String),

    `cargo` Nullable(String),

    `direction` Nullable(String),

    `bay` Nullable(String),

    `owner` Nullable(String),

    `container_size` Nullable(Int32),

    `date` Nullable(String),

    `month_string` Nullable(String),

    `month` Nullable(Int32),

    `year` Nullable(Int32),

    `container_count` Nullable(Int32),

    `teu` Nullable(Int32),

    `unit_margin_income_marine` Nullable(Decimal(38, 12)),

    `unit_margin_income_port` Nullable(Decimal(38, 12)),

    `unit_margin_income_terminal1` Nullable(Decimal(38, 12)),

    `unit_margin_income_terminal2` Nullable(Decimal(38, 12)),

    `unit_margin_income_other_terminal` Nullable(Decimal(38, 12)),

    `unit_margin_income_avto1` Nullable(Decimal(38, 12)),

    `unit_margin_income_avto2` Nullable(Decimal(38, 12)),

    `unit_margin_income_avto3` Nullable(Decimal(38, 12)),

    `unit_margin_income_rzhd1` Nullable(Decimal(38, 12)),

    `unit_margin_income_rzhd2` Nullable(Decimal(38, 12)),

    `unit_margin_income_custom` Nullable(Decimal(38, 12)),

    `unit_margin_income_demurrage` Nullable(Decimal(38, 12)),

    `unit_margin_income_storage` Nullable(Decimal(38, 12)),

    `unit_margin_income_other1` Nullable(Decimal(38, 12)),

    `unit_margin_income_other2` Nullable(Decimal(38, 12)),

    `service_marine` Nullable(String),

    `service_port` Nullable(String),

    `service_terminal1` Nullable(String),

    `service_terminal2` Nullable(String),

    `service_other_terminal` Nullable(String),

    `service_avto1` Nullable(String),

    `service_avto2` Nullable(String),

    `service_avto3` Nullable(String),

    `service_rzhd1` Nullable(String),

    `service_rzhd2` Nullable(String),

    `service_custom` Nullable(String),

    `service_demurrage` Nullable(String),

    `service_storage` Nullable(String),

    `service_other1` Nullable(String),

    `service_other2` Nullable(String),

    `co_executor_marine` Nullable(String),

    `co_executor_port` Nullable(String),

    `co_executor_terminal1` Nullable(String),

    `co_executor_terminal2` Nullable(String),

    `co_executor_other_terminal` Nullable(String),

    `co_executor_avto1` Nullable(String),

    `co_executor_avto2` Nullable(String),

    `co_executor_avto3` Nullable(String),

    `co_executor_rzhd1` Nullable(String),

    `co_executor_rzhd2` Nullable(String),

    `co_executor_custom` Nullable(String),

    `co_executor_demurrage` Nullable(String),

    `co_executor_storage` Nullable(String),

    `co_executor_other1` Nullable(String),

    `co_executor_other2` Nullable(String),

    `original_file_name` String,

    `original_file_parsed_on` Nullable(String)
)
ENGINE = MergeTree
ORDER BY original_file_name;