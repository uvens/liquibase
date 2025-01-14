CREATE TABLE IF NOT EXISTS crm.rn_tenderplatforms
    (
    `odata.etag` Nullable(String),
    `_owningbusinessunit_value` Nullable(String),
    `statecode` Nullable(Bigint),
    `statuscode` Nullable(Bigint),
    `_createdby_value` Nullable(String),
    `rn_name` Nullable(String),
    `_ownerid_value` Nullable(String),
    `rn_tenderplatformid` Nullable(String),
    `_modifiedby_value` Nullable(String),
    `_owninguser_value` Nullable(String),
    `createdon` Nullable(Date),
    `versionnumber` Integer,
    `modifiedon` Nullable(Date),
    `timezoneruleversionnumber` Nullable(Bigint),
    `overriddencreatedon` Nullable(String),
    `_modifiedonbehalfby_value` Nullable(String),
    `importsequencenumber` Nullable(String),
    `utcconversiontimezonecode` Nullable(String),
    `_owningteam_value` Nullable(String),
    `_createdonbehalfby_value` Nullable(String)
    )
ENGINE = MergeTree()
ORDER BY versionnumber;