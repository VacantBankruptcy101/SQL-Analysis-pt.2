# Small Invoices, One Large Outlier: A SQL Analysis of Invoice Totals, Frequency, and Billing Geography

Daniel Fowler

December 22, 2026

## Abstract

This paper documents a SQL analysis of an invoice table conducted for a Competency 3 Milestone Activity. Four queries were used to inspect the data: a limited row retrieval, a ranking of invoices by total, a count of invoices at a specific price point, and a filtered maximum. The first 10 invoices, dated January to February 2009, totaled between $0.99 and $13.86, with a mean of $4.95, and spanned seven billing countries. Ranking all invoices by total revealed an extreme outlier: a single invoice of $1,000.86 with no billing city, state, or country, which is 38.7 times larger than the next largest invoice of $25.86. At the opposite end of the distribution, 55 invoices totaled exactly $0.99, indicating that the smallest transaction size is also a common one. The largest invoice billed in the United States was $23.86. Together, the results show a transaction table dominated by small purchases, in which one anomalous record would distort any summary statistic that included it uncritically.

*Keywords:* aggregate functions, data quality, invoice analysis, outliers, SQL

## Small Invoices, One Large Outlier: A SQL Analysis of Invoice Totals, Frequency, and Billing Geography

Invoice tables are among the most common objects of business data analysis, and among the easiest to misread. A single summary number, such as a maximum or a mean, can describe a table accurately or can be captured entirely by one unusual record. The Competency 3 Milestone Activity examined here used four SQL queries against an `Invoice` table to move from inspection to summary: first looking at individual rows, then ranking them, then counting and maximizing under filters. The SELECT statement supports each of these moves, returning rows that can be bounded with a LIMIT clause, ordered with ORDER BY, and reduced to single values with aggregate functions such as COUNT and MAX (SQLite Consortium, n.d.). This paper documents what those four inquiries found, and what they imply about the data underneath.

## Method

The source document, *Competency3MilestoneActivity* (Fowler, 2026), records four queries, each as typed text followed by a screenshot of the query and its result grid. All four queries read from a single table, `Invoice`, using the columns InvoiceID, InvoiceDate, BillingCity, BillingState, BillingCountry, and Total. The first query selected those columns with `LIMIT 10`. The second selected the same columns with `ORDER BY Total DESC`. The third counted rows with `COUNT(*)` where the total equaled 0.99. The fourth returned `MAX(Total)`, aliased as USA_Max_Invoice, where the billing country equaled 'USA'. Results were transcribed from the screenshots; the second query's screenshot shows only the top six rows, and the full table was not available for independent recomputation, so table-wide statistics beyond the four reported results cannot be derived from the document alone.

## Results

Table 1 summarizes the four inquiries. The first 10 invoices (IDs 1–10) are dated from January 1 to February 3, 2009, and were billed in Germany (three invoices), France (two), Norway, Belgium, Canada, the United States, and Ireland. Their totals range from $0.99 to $13.86, summing to $49.50 with a mean of $4.95. Billing state is NULL in seven of the ten rows, reflecting that most of these early customers were outside the United States and Canada, where the state field is populated (Edmonton, AB; Boston, MA; and Dublin, Dublin, are the exceptions).

**Table 1**

*Four SQL Inquiries Against the Invoice Table and Their Results*

| Inquiry | Technique | Result |
| --- | --- | --- |
| Show 10 invoices | `SELECT … LIMIT 10` | Invoices 1–10, totals $0.99–$13.86, mean $4.95 |
| Rank invoices by total | `ORDER BY Total DESC` | Largest $1,000.86; next largest $25.86 |
| Count $0.99 invoices | `COUNT(*)`, `WHERE Total = 0.99` | 55 invoices |
| Largest USA invoice | `MAX(Total)`, `WHERE BillingCountry = 'USA'` | $23.86 |

The ranking query produced the analysis's central finding. The largest invoice in the table, Invoice 413, dated November 1, 2011, totals $1,000.86, and its billing city, state, and country are all NULL. The second largest invoice totals $25.86 (Invoice 404, Prague, Czech Republic), followed by $23.86 (Invoice 299, Fort Worth, Texas), $21.86 (Invoice 96, Budapest, Hungary), $21.86 (Invoice 194, Dublin, Ireland), and $18.86 (Invoice 89, Vienna, Austria). The maximum is therefore 38.7 times the runner-up, a gap that marks it as an outlier rather than the top of a smooth distribution.

The two aggregate queries describe the rest of the table. Fifty-five invoices total exactly $0.99, so the smallest observed transaction size is also a frequent one, consistent with single-item purchases. The largest invoice billed in the United States is $23.86, which matches Invoice 299 in the ranked list and thereby cross-validates the two queries against each other.

## Discussion

Read together, the four results describe a table of predominantly small transactions with one anomalous record. Typical invoices, as seen in the first 10 rows and in the 55 invoices at $0.99, are single-digit or low-double-digit amounts. Even the largest ordinary invoices, in Prague, Fort Worth, Budapest, Dublin, and Vienna, fall between $18.86 and $25.86. Against that background, a $1,000.86 invoice with no billing geography cannot be treated as an ordinary sale. It may be a bulk order, a test record, or a data-entry error; the document does not say. What is clear is its statistical leverage: included in a mean or a revenue total, it would outweigh roughly 200 typical invoices, and any report that quoted the table's maximum or average without flagging it would mislead its reader.

The activity also illustrates two query-writing lessons. First, `LIMIT 10` without `ORDER BY` does not guarantee which 10 rows are returned, because row order is undefined without an ordering clause (SQLite Consortium, n.d.); the first query happened to return invoices 1 through 10 in order, but adding `ORDER BY InvoiceID` would make that result deterministic rather than incidental. Second, the filtered maximum and the ranked list corroborate each other: the $23.86 USA maximum appears independently as the third row of the descending ranking, which is the kind of internal consistency check that catches filter errors, such as a misspelled country value, before results are reported.

Limitations should be noted. The analysis rests on screenshots rather than the underlying database, so the full ranking, the total row count, and revenue by country or year cannot be computed, and the proportion represented by the 55 invoices at $0.99 cannot be stated. Currency is not specified in the document and totals are reported as displayed. Finally, the source document contains minor inconsistencies, including a header date of August 9, 2026, in the typed text against August 10, 2026, in the screenshots, which do not affect the results but would matter in a production audit trail.

## Conclusion

Four short queries were sufficient to characterize the invoice table's shape: small typical transactions, a common $0.99 price point occurring 55 times, a largest United States invoice of $23.86, and one $1,000.86 outlier with missing billing information that dwarfs every other record. The broader lesson is procedural. Inspection queries, ranking queries, and aggregate queries answer different questions, and the ranking query in particular earns its place by exposing the record that summary statistics would silently absorb. Before this table is used for revenue reporting, Invoice 413 should be investigated and either explained, corrected, or explicitly excluded, with the decision documented alongside the queries that found it.

## References

Fowler, D. (2026). *Competency3MilestoneActivity* [Unpublished milestone activity document]. https://docs.google.com/document/d/1L6-cwZUL7urWQsizNP1EQ15W8ezJeUVSy6jFKtveKYU/edit?usp=sharing

SQLite Consortium. (n.d.). *SELECT*. https://system.data.sqlite.org/home/doc/8e13c43294410407/Doc/Extra/Core/lang_select.html
