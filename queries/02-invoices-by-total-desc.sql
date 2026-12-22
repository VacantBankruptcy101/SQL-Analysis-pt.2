SELECT
        InvoiceID,
        InvoiceDate,
        BillingCity,
        BillingState,
        BillingCountry,
        Total
FROM
        Invoice
ORDER BY
        Total
DESC;
