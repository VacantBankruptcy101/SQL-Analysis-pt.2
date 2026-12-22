# Analysis Notes — Competency 3 Milestone Activity

Four SQL inquiries against the `Invoice` table, from `Competency3MilestoneActivity` (Daniel Fowler, August 9–10, 2026). Each query is documented in the source document as typed text plus a screenshot of the query and its result grid.

## Findings by query

1. **First 10 invoices (`LIMIT 10`).** Invoices 1–10, dated January 1 to February 3, 2009, billed in Germany (3), France (2), Norway, Belgium, Canada, the USA, and Ireland. Totals run $0.99–$13.86 (sum $49.50, mean $4.95). BillingState is NULL in 7 of 10 rows — expected for non-U.S./Canadian addresses, but worth noting before any state-level grouping.
2. **Invoices ranked by total (`ORDER BY Total DESC`).** The top row is an extreme outlier: Invoice 413 (November 1, 2011) totals **$1,000.86** with billing city, state, and country all NULL. The next largest is $25.86 (Invoice 404, Prague), so the maximum is 38.7 times the runner-up. The rest of the visible top six are $23.86 (Fort Worth), $21.86 (Budapest), $21.86 (Dublin), and $18.86 (Vienna). Only six rows are visible in the screenshot.
3. **Count of $0.99 invoices (`COUNT(*)` with `WHERE`).** **55 invoices** total exactly $0.99 — the single-item purchase is a common transaction, not an edge case.
4. **Maximum USA invoice (`MAX(Total)` with `WHERE`).** **$23.86**, which matches Invoice 299 (Fort Worth, TX) in the ranked list — a useful cross-check that the two queries agree.

## Data-quality observations

- Invoice 413 ($1,000.86, no billing location) should be investigated before any revenue reporting: it is either a bulk/wholesale order, a test row, or a data-entry error, and it would dominate any average or total it is included in.
- NULL billing states are the norm outside North America, so `BillingState` cannot be used as a required field or a grouping key without handling NULLs.
- Query 1 uses `LIMIT 10` without `ORDER BY`, so which 10 rows return is not guaranteed by the query itself; adding `ORDER BY InvoiceID` would make the result deterministic.
- Minor documentation inconsistencies: the typed header is dated 08/09/2026 while the screenshots read 08/10/2026, and Query 2 has no terminating semicolon in the document (added in `queries/02-invoices-by-total-desc.sql`).

## Limitations

Results are transcribed from screenshots; the full table was not available, so table-wide statistics (row count, overall mean, revenue by country) cannot be computed from the document alone, and Query 2's full ranking is truncated at six visible rows. Totals are treated as currency amounts as displayed; the document does not state a currency.

Full write-up: `../research-paper.md` / `../dataAnalysis.docx` (APA 7th edition).
