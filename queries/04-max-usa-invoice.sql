SELECT
        MAX(Total)
AS
        USA_Max_Invoice
FROM
        Invoice
WHERE
        BillingCountry='USA';
