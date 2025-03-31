-- DataCore.terminals_ruscon source

CREATE VIEW DataCore.terminals_ruscon
(

    `container_count` Nullable(Int32),

    `container_size` Nullable(Int32),

    `teu` Nullable(Int32),

    `date` Nullable(Date32),

    `terminal` Nullable(String),

    `direction` Nullable(String),

    `original_file_parsed_on` Nullable(String),

    `plan_fact` Nullable(String)
)
AS SELECT
    1 AS container_count,

    votca.container_size,

    if(votca.container_size = 20,
 1,
 2) AS teu,

    votca.date_arrival AS date,

    arrayJoin(['ORLOVKA']) AS terminal,

    arrayJoin(['Прибытие']) AS direction,

    votca.original_file_parsed_on,

    arrayJoin(['факт']) AS plan_fact
FROM DataCore.volumes_orlovka_terminal_containers_arrival AS votca
UNION ALL
SELECT
    1 AS container_count,

    votcd.container_size,

    if(votcd.container_size = 20,
 1,
 2) AS teu,

    votcd.date_departure,

    arrayJoin(['ORLOVKA']) AS terminal,

    arrayJoin(['Отправление']) AS direction,

    votcd.original_file_parsed_on,

    arrayJoin(['факт']) AS plan_fact
FROM DataCore.volumes_orlovka_terminal_containers_departure AS votcd
UNION ALL
SELECT
    niorradv.container_count,

    niorradv.container_size,

    niorradv.teu,

    niorradv.date,

    niorradv.terminal,

    if(niorradv.operation = 'Принято по ЖД',
 'Прибытие',
 'Отправление'),

    niorradv.is_obsolete_date,

    arrayJoin(['факт']) AS plan_fact
FROM DataCore.natural_indicators_of_railway_reception_and_dispatch_view AS niorradv
WHERE niorradv.terminal NOT IN ('NUTEP',
 'T-RUSCON1',
 'T-RUSCON2',
 'T-RUSCON4')
UNION ALL
SELECT
    import_container_count,

    if(import_teu = 1,
 20,
 40) AS container_size,

    import_teu,

    repacking_date,

    terminal,

    arrayJoin(['Прибытие']) AS direction,

    is_obsolete_date,

    arrayJoin(['факт']) AS plan_fact
FROM DataCore.completed_repackages_report_view
WHERE (terminal IN ('T-RUSCON1',
 'T-RUSCON2',
 'T-RUSCON3')) AND (import_container_count IS NOT NULL)
UNION ALL
SELECT
    export_container_count,

    if(export_teu = 1,
 20,
 40) AS container_size,

    export_teu,

    repacking_date,

    terminal,

    arrayJoin(['Отправление']) AS direction,

    is_obsolete_date,

    arrayJoin(['факт']) AS plan_fact
FROM DataCore.completed_repackages_report_view
WHERE (terminal IN ('T-RUSCON1',
 'T-RUSCON2',
 'T-RUSCON3')) AND (export_container_count IS NOT NULL)
UNION ALL
SELECT
    x.container_count,

    x.container_size,

    x.teu,

    x.date,

    x.terminal,

    direction,

    original_file_parsed_on,

    arrayJoin(['план']) AS plan_fact
FROM DataCore.terminals_plans_orlovka_manp AS x
WHERE (x.cargo IN ('прием груженого контейнера',
 'прием груженого контейнера ММО',
 'отправка груженого контейнера',
 'отправка порожнего контейнера')) OR (x.terminal = 'orlovka')
UNION ALL
SELECT
    container_count,

    container_size,

    teu,

    toDate(makeDate(year,
 month,
 1)) AS date,

    co_executors,

    direction,

    original_file_parsed_on,

    arrayJoin(['план']) AS plan_fact
FROM DataCore.terminals_plans_p1_p4
UNION ALL
SELECT
    if(dsv.container_number IS NOT NULL,
 1,
 NULL) AS container_count,

    dsv.container_size,

    if(dsv.container_size = 40,
 container_count * 2,
 1) AS teu,

    dsv.motion_date,

    dsv.terminal,

    if(dsv.direction = 'EXPORT',
 'Отправление',
 if(dsv.direction = 'IMPORT',
 'Прибытие',
 NULL)) AS direction,

    dsv.is_obsolete_date,

    arrayJoin(['факт']) AS plan_fact
FROM DataCore.daily_summary_view AS dsv
WHERE (dsv.terminal = 'T-RUSCON4') AND (dsv.transport_type = 'Ж/Д') AND (dsv.direction IN ('EXPORT',
 'IMPORT'));