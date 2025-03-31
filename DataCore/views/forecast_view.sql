CREATE VIEW DataCore.forecast_view
AS SELECT
    if(load_port IN ('Novorossiysk', 'Saint-Petersburg', 'Vostochniy'), 'EXPORT', 'IMPORT') AS direction,
    year_parsed_on,
    month_parsed_on,
    multiIf(
        (load_port = 'Novorossiysk') OR (discharge_port = 'Novorossiysk'),
        'Азово-Черноморский бассейн',
        (load_port = 'Saint-Petersburg') OR (discharge_port = 'Saint-Petersburg'),
        'Балтийский бассейн',
        (load_port = 'Vostochniy') OR (discharge_port = 'Vostochniy'),
        'Дальневосточный бассейн',
        NULL
    ) AS port_bay,
    load_port,
    discharge_port,
    container_size,
    container_type,
    container_count,
    teu
FROM DataCore.forecast
WHERE container_count != 0;