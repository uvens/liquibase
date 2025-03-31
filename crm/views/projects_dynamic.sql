CREATE VIEW crm.projects_dynamic
(

    `lead_create_date` Nullable(Date),

    `project_create_date` Nullable(Date),

    `project` Nullable(String),

    `project_id` Nullable(String),

    `lead_id` Nullable(String),

    `step_3_day` Nullable(Int64),

    `step_4_day` Nullable(Int64),

    `step_5_day` Nullable(Int64),

    `step_6_day` Nullable(Int64),

    `step_7_day` Nullable(Int64),

    `step_8_day` Nullable(Int64)
)
AS SELECT
    ps.lead_createdon AS lead_create_date,

    ps.project_createdon AS project_create_date,

    ps.project_name AS project,

    ps.project_id AS project_id,

    ps.id AS lead_id,

    if((s3.step_3_day IS NULL) AND (s4.step_4_day IS NULL) AND (s5.step_5_day IS NULL) AND (s6.step_6_day IS NULL) AND (s7.step_7_day IS NULL),
 dateDiff('day',
 ps.project_createdon,
 today()),
 s3.step_3_day) AS step_3_day,

    multiIf((s3.step_3_day IS NOT NULL) AND (s4.step_4_day IS NOT NULL),
 s4.step_4_day - s3.step_3_day,
 (s3.step_3_day IS NULL) AND (s4.step_4_day IS NOT NULL),
 s4.step_4_day,
 (s3.step_3_day IS NOT NULL) AND (s4.step_4_day IS NULL),
 dateDiff('day',
 ps.project_createdon,
 today()) - s3.step_3_day,
 NULL) AS step_4_day,

    multiIf((s4.step_4_day IS NOT NULL) AND (s5.step_5_day IS NOT NULL),
 s5.step_5_day - s4.step_4_day,
 (s4.step_4_day IS NULL) AND (s5.step_5_day IS NOT NULL),
 s5.step_5_day,
 (s4.step_4_day IS NOT NULL) AND (s5.step_5_day IS NULL),
 dateDiff('day',
 ps.project_createdon,
 today()) - s4.step_4_day,
 NULL) AS step_5_day,

    multiIf((s5.step_5_day IS NOT NULL) AND (s6.step_6_day IS NOT NULL),
 s6.step_6_day - s5.step_5_day,
 (s5.step_5_day IS NULL) AND (s6.step_6_day IS NOT NULL),
 s6.step_6_day,
 (s5.step_5_day IS NOT NULL) AND (s6.step_6_day IS NULL),
 dateDiff('day',
 ps.project_createdon,
 today()) - s5.step_5_day,
 NULL) AS step_6_day,

    multiIf((s6.step_6_day IS NOT NULL) AND (s7.step_7_day IS NOT NULL),
 s7.step_7_day - s6.step_6_day,
 (s6.step_6_day IS NULL) AND (s7.step_7_day IS NOT NULL),
 s7.step_7_day,
 (s6.step_6_day IS NOT NULL) AND (s7.step_7_day IS NULL),
 dateDiff('day',
 ps.project_createdon,
 today()) - s6.step_6_day,
 NULL) AS step_7_day,

    if(s7.step_7_day IS NOT NULL,
 dateDiff('day',
 ps.project_createdon,
 today()) - s7.step_7_day,
 NULL) AS step_8_day
FROM crm.projects_stagesteps_union AS ps
LEFT JOIN
(
    SELECT
        project_name,

        project_id,

        dateDiff('day',
 project_createdon,
 min(event_date)) AS step_3_day
    FROM crm.projects_stagesteps_union
    WHERE stagestep = 3
    GROUP BY
        project_name,

        project_id,

        project_createdon
) AS s3 ON ps.project_id = s3.project_id
LEFT JOIN
(
    SELECT
        project_name,

        project_id,

        dateDiff('day',
 project_createdon,
 min(event_date)) AS step_4_day
    FROM crm.projects_stagesteps_union
    WHERE stagestep = 4
    GROUP BY
        project_name,

        project_id,

        project_createdon
) AS s4 ON ps.project_id = s4.project_id
LEFT JOIN
(
    SELECT
        project_name,

        project_id,

        dateDiff('day',
 project_createdon,
 min(event_date)) AS step_5_day
    FROM crm.projects_stagesteps_union
    WHERE stagestep = 5
    GROUP BY
        project_name,

        project_id,

        project_createdon
) AS s5 ON ps.project_id = s5.project_id
LEFT JOIN
(
    SELECT
        project_name,

        project_id,

        dateDiff('day',
 project_createdon,
 min(event_date)) AS step_6_day
    FROM crm.projects_stagesteps_union
    WHERE stagestep = 6
    GROUP BY
        project_name,

        project_id,

        project_createdon
) AS s6 ON ps.project_id = s6.project_id
LEFT JOIN
(
    SELECT
        project_name,

        project_id,

        dateDiff('day',
 project_createdon,
 min(event_date)) AS step_7_day
    FROM crm.projects_stagesteps_union
    WHERE stagestep = 7
    GROUP BY
        project_name,

        project_id,

        project_createdon
) AS s7 ON ps.project_id = s7.project_id
WHERE lead_create_date >= '2023-01-01'
GROUP BY
    ps.lead_createdon,

    ps.project_createdon,

    ps.project_name,

    ps.project_id,

    ps.id,

    step_3_day,

    step_4_day,

    step_5_day,

    step_6_day,

    step_7_day,

    step_8_day;