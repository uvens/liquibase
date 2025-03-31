CREATE VIEW crm.projects_stagesteps_union
(

    `lead_createdon` Nullable(Date),

    `project_createdon` Nullable(Date),

    `id` Nullable(String),

    `project_name` Nullable(String),

    `project_id` Nullable(String),

    `stagestep` Nullable(Int64),

    `event_date` Nullable(Date)
)
AS SELECT
    lv.createdon AS lead_createdon,

    ov.createdon AS project_createdon,

    lv.leadid AS id,

    ov.name AS project_name,

    ov.opportunityid AS project_id,

    rs.rn_stagestep AS stagestep,

    rs.rn_eventdate AS event_date
FROM crm.leads_view AS lv
RIGHT JOIN crm.opportunities_view AS ov ON lv.leadid = ov._originatingleadid_value
LEFT JOIN crm.rn_stagehistories AS rs ON ov.opportunityid = rs._rn_opportunityid_value
GROUP BY
    lead_createdon,

    project_createdon,

    id,

    project_name,

    project_id,

    stagestep,

    event_date;