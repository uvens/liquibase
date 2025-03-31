CREATE VIEW DataCore.bookings_seaports_check
AS SELECT
    seaport,
    NULL AS seaport_unified,
    NULL AS country,
    NULL AS region
FROM
(
    SELECT load_port AS seaport
    FROM DataCore.import_bookings_view AS ibv
    WHERE load_port NOT IN (
        SELECT seaport
        FROM default.reference_region
    )
    UNION DISTINCT
    SELECT discharge_port AS seaport
    FROM DataCore.export_bookings_view AS ebv
    WHERE discharge_port NOT IN (
        SELECT seaport
        FROM default.reference_region
    )
) AS t;