CREATE VIEW DataCore.calendar
AS SELECT toDate(first_date) + toIntervalDay(arrayJoin(range(365))) AS date
FROM
(
    SELECT toDate('2023-01-01') AS first_date
);