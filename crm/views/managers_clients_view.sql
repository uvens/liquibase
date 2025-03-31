CREATE VIEW crm.managers_clients_view
(

    `kc_inn` Nullable(String),

    `name` Nullable(String),

    `_ownerid_value` Nullable(String),

    `manager` Nullable(String),

    `_owninguser_value` Nullable(String),

    `department` Nullable(String),

    `emailaddress1` Nullable(String),

    `telephone1` Nullable(String),

    `accountid` Nullable(String),

    `_originatingleadid_value` Nullable(String),

    `rn_lastsalesorderdate` Nullable(String)
)
AS SELECT
    kc_inn,

    name,

    _ownerid_value,

    m.manager_name AS manager,

    _owninguser_value,

    s.department_segmentation AS department,

    emailaddress1,

    telephone1,

    accountid,

    _originatingleadid_value,

    rn_lastsalesorderdate
FROM crm.accounts AS ca
LEFT JOIN crm.managers_view AS m ON ca._ownerid_value = m.id
LEFT JOIN crm.systemusers_view AS s ON ca._owninguser_value = s.systemuserid
WHERE statecode = 0
GROUP BY
    kc_inn,

    name,

    _ownerid_value,

    manager,

    _owninguser_value,

    department,

    emailaddress1,

    telephone1,

    accountid,

    _originatingleadid_value,

    rn_lastsalesorderdate;