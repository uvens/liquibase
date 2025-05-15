CREATE OR REPLACE VIEW DO.reference_contracts_view
AS
    SELECT *
    FROM DO.reference_contracts
    WHERE uuid IN (
        SELECT uuid
        FROM DO.reference_contracts
        GROUP BY uuid
        HAVING SUM(sign) > 0
    );