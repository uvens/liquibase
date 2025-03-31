CREATE VIEW DataCore.plan_fact
AS SELECT
    month_sale,
    year_sale,
    department,
    container_size,
    direction,
    sign_sale,
    client,
    client_uid,
    if(d.client_uid IS NOT NULL, true, false) AS sign_development,
    count_container,
    teu
FROM
(
    SELECT
        toMonth(operation_date) AS month_sale,
        toYear(operation_date) AS year_sale,
        department,
        client,
        client_uid,
        container_size,
        direction,
        'факт' AS sign_sale,
        sum(container_count) AS count_container,
        sum(teu) AS teu
    FROM DataCore.natural_indicators_by_transaction_fact_date_view
    WHERE is_full = true
    GROUP BY
        month_sale,
        year_sale,
        department,
        client,
        client_uid,
        container_size,
        direction,
        sign_sale
    UNION ALL
    SELECT
        month AS month_sale,
        year AS year_sale,
        department,
        client,
        client_uid,
        container_size,
        direction,
        'план' AS sign_sale,
        sum(container_count) AS count_container,
        sum(teu) AS teu
    FROM DataCore.sales_plan_view AS sp
    GROUP BY
        month_sale,
        year_sale,
        department,
        client,
        client_uid,
        container_size,
        direction,
        sign_sale
) AS pf
LEFT JOIN DataCore.development_counterparty_by_department_view AS d ON d.client_uid = pf.client_uid;