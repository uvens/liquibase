CREATE VIEW crm.managers_view
(

    `id` Nullable(String),

    `manager_name` Nullable(String)
)
AS SELECT
    ownerid AS id,

    fullname AS manager_name
FROM crm.systemusers_view AS sv
GROUP BY
    id,

    manager_name
UNION ALL
SELECT
    ownerid AS id,

    name AS manager_name
FROM crm.teams AS t
GROUP BY
    id,

    manager_name;