CREATE VIEW crm.last_sale_more_year_ago
(

    `kc_fullname` Nullable(String),

    `kc_inn` Nullable(String),

    `rn_lastsalesorderdate` Nullable(Date),

    `emailaddress1` Nullable(String),

    `telephone1` Nullable(String),

    `fullname` Nullable(String),

    `department_segmentation` Nullable(String),

    `last_sale_days_dif` Nullable(Int64)
)
AS SELECT
    a.kc_fullname,

    a.kc_inn,

    a.rn_lastsalesorderdate,

    a.emailaddress1,

    a.telephone1,

    sv.fullname,

    sv.department_segmentation,

    dateDiff('day',
 a.rn_lastsalesorderdate,
 dateTrunc('day',
 now())) AS last_sale_days_dif
FROM crm.accounts AS a
LEFT JOIN crm.systemusers_view AS sv ON a._ownerid_value = sv.ownerid
WHERE last_sale_days_dif > 365;