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

    `container_count` Nullable(Decimal(38, 12)),

    `teu` Nullable(Decimal(38, 12)),

    `profit_plan_thousand_rub` Nullable(Decimal(38, 12)),

    `costs_plan_thousand_rub` Nullable(Decimal(38, 12)),

    `margin_plan_thousand_rub` Nullable(Decimal(38, 12)),

    `co_executor_rate_per_unite_marine` Nullable(Decimal(38, 12)),

    `co_executor_rate_per_unite_port` Nullable(Decimal(38, 12)),

    `co_executor_rate_per_unite_terminal1` Nullable(Decimal(38, 12)),

    `co_executor_rate_per_unite_terminal2` Nullable(Decimal(38, 12)),

    `co_executor_rate_per_unite_other_terminal` Nullable(Decimal(38, 12)),

    `co_executor_rate_per_unite_avto1` Nullable(Decimal(38, 12)),

    `co_executor_rate_per_unite_avto2` Nullable(Decimal(38, 12)),

    `co_executor_rate_per_unite_avto3` Nullable(Decimal(38, 12)),

    `co_executor_rate_per_unite_rzhd1` Nullable(Decimal(38, 12)),

    `co_executor_rate_per_unite_rzhd2` Nullable(Decimal(38, 12)),

    `co_executor_rate_per_unite_custom` Nullable(Decimal(38, 12)),

    `co_executor_rate_per_unite_demurrage` Nullable(Decimal(38, 12)),

    `co_executor_rate_per_unite_storage` Nullable(Decimal(38, 12)),

    `co_executor_rate_per_unite_other1` Nullable(Decimal(38, 12)),

    `co_executor_rate_per_unite_other2` Nullable(Decimal(38, 12)),

    `co_executor_rate_per_unite_separation` Nullable(Decimal(38, 12)),

    `co_executor_rate_per_unite_fee` Nullable(Decimal(38, 12)),

    `co_executor_rate_per_unite_value_money` Nullable(Decimal(38, 12)),

    `co_executor_rate_per_unite_tax` Nullable(Decimal(38, 12)),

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

    `unit_margin_income_separation` Nullable(Decimal(38, 12)),

    `unit_margin_income_fee` Nullable(Decimal(38, 12)),

    `unit_margin_income_value_money` Nullable(Decimal(38, 12)),

    `unit_margin_income_tax` Nullable(Decimal(38, 12)),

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

    `service_separation` Nullable(String),

    `service_fee` Nullable(String),

    `service_value_money` Nullable(String),

    `service_tax` Nullable(String),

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

    `co_executor_separation` Nullable(String),

    `co_executor_fee` Nullable(String),

    `co_executor_value_money` Nullable(String),

    `co_executor_tax` Nullable(String),

    `reimbursable_sign_76_marine` Nullable(Bool),

    `reimbursable_sign_76_port` Nullable(Bool),

    `reimbursable_sign_76_terminal1` Nullable(Bool),

    `reimbursable_sign_76_terminal2` Nullable(Bool),

    `reimbursable_sign_76_other_terminal` Nullable(Bool),

    `reimbursable_sign_76_avto1` Nullable(Bool),

    `reimbursable_sign_76_avto2` Nullable(Bool),

    `reimbursable_sign_76_avto3` Nullable(Bool),

    `reimbursable_sign_76_rzhd1` Nullable(Bool),

    `reimbursable_sign_76_rzhd2` Nullable(Bool),

    `reimbursable_sign_76_custom` Nullable(Bool),

    `reimbursable_sign_76_demurrage` Nullable(Bool),

    `reimbursable_sign_76_storage` Nullable(Bool),

    `reimbursable_sign_76_other1` Nullable(Bool),

    `reimbursable_sign_76_other2` Nullable(Bool),

    `reimbursable_sign_76_separation` Nullable(Bool),

    `reimbursable_sign_76_fee` Nullable(Bool),

    `reimbursable_sign_76_value_money` Nullable(Bool),

    `reimbursable_sign_76_tax` Nullable(Bool),

    `original_file_name` String,

    `original_file_parsed_on` Nullable(String)
)
ENGINE = MergeTree
ORDER BY original_file_name;