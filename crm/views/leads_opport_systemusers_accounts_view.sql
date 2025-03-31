CREATE VIEW crm.leads_opport_systemusers_accounts_view
(

    `lead_id` Nullable(String),

    `lead_createdon` Nullable(Date),

    `lead_source_enlarged` Nullable(String),

    `lead_qualification` Nullable(String),

    `lead_status` Nullable(String),

    `lead_subject` Nullable(String),

    `lead_description` Nullable(String),

    `lead_reason_refusal` Nullable(String),

    `lead_url` Nullable(String),

    `project_id` Nullable(String),

    `project_createdon` Nullable(Date),

    `project_name` Nullable(String),

    `project_description` Nullable(String),

    `project_stepname` Nullable(String),

    `kc_inn` Nullable(String),

    `kc_fullname` Nullable(String),

    `kc_source_sign` Nullable(String),

    `lead_manager_id` Nullable(String),

    `lead_manager` Nullable(String),

    `lead_manager_department` Nullable(String),

    `actual_manager_id` Nullable(String),

    `actual_manager` Nullable(String),

    `actual_department` Nullable(String)
)
AS SELECT
    lv.leadid AS lead_id,

    lv.createdon AS lead_createdon,

    lv.source_enlarged AS lead_source_enlarged,

    lv.state1 AS lead_qualification,

    lv.status_lead2 AS lead_status,

    lv.subject AS lead_subject,

    lv.description AS lead_description,

    lv.reason_refusal AS lead_reason_refusal,

    lv.url AS lead_url,

    ov.opportunityid AS project_id,

    ov.createdon AS project_createdon,

    ov.name AS project_name,

    ov.description AS project_description,

    ov.stepname AS project_stepname,

    ac.kc_inn AS kc_inn,

    ac.kc_fullname AS kc_fullname,

    ac.rn_accountsource AS kc_source_sign,

    sv.systemuserid AS lead_manager_id,

    sv.fullname AS lead_manager,

    sv.department_segmentation AS lead_manager_department,

    ac._owninguser_value AS actual_manager_id,

    sv2.fullname AS actual_manager,

    sv2.department_segmentation AS actual_department
FROM crm.leads_view AS lv
LEFT JOIN crm.opportunities_view AS ov ON lv.leadid = ov._originatingleadid_value
LEFT JOIN crm.accounts AS ac ON (lv._parentaccountid_value = ac.accountid) AND (ac.statecode = 0) AND ((ac.rn_uid IS NOT NULL) OR ((ac.rn_uid IS NULL) AND (ac.kc_kpp IS NOT NULL)))
LEFT JOIN crm.systemusers_view AS sv ON lv._owninguser_value = sv.systemuserid
LEFT JOIN crm.systemusers_view AS sv2 ON ac._owninguser_value = sv2.systemuserid;