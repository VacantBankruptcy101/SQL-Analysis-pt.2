# SQL Analysis Pt. 2 — Competency 3 Milestone Activity

Portfolio showcase by **Daniel Fowler**, part two of the SQL analysis series.

This repository showcases the Competency 3 Milestone Activity: four SQL inquiries against an `Invoice` table, documented with the query text and a screenshot of each result grid, plus an APA 7th edition research paper documenting the key findings.

Source document: [Competency3MilestoneActivity](https://docs.google.com/document/d/1L6-cwZUL7urWQsizNP1EQ15W8ezJeUVSy6jFKtveKYU/edit?usp=sharing) (created August 9–10, 2026).

## Key findings

| # | Inquiry | Technique | Result |
| --- | --- | --- | --- |
| 1 | Show invoice details for 10 invoices | `SELECT … LIMIT 10` | Invoices 1–10 (Jan.–Feb. 2009), totals $0.99–$13.86, mean $4.95; billing state is NULL in 7 of 10 rows |
| 2 | Rank invoices by total, largest first | `ORDER BY Total DESC` | Largest total is **$1,000.86** (Invoice 413, billing city/state/country all NULL) — 38.7× the next largest, $25.86 (Prague) |
| 3 | How many invoices total exactly $0.99? | `COUNT(*) … WHERE Total = 0.99` | **55 invoices** |
| 4 | Largest invoice billed in the USA | `MAX(Total) … WHERE BillingCountry = 'USA'` | **$23.86** (Invoice 299, Fort Worth, TX) |

The headline finding is a data-quality one: the single largest invoice in the table, $1,000.86, is an extreme outlier with no billing location at all, while every other invoice shown totals $25.86 or less. At the other end, the $0.99 single-item invoice is common — 55 of them — so the table's typical transaction is small, and its maximum is not representative.

## Contents

- `queries/` — the four SQL inquiries as runnable `.sql` files
- `data/` — the result grids transcribed to CSV
- `docs/analysis.md` — analysis notes, including limitations and data-quality observations
- `research-paper.md` — APA 7th edition research paper documenting the key findings
- `dataAnalysis.docx` — the same paper as a formatted Word document

## Method

Each inquiry selects from the `Invoice` table (InvoiceID, InvoiceDate, BillingCity, BillingState, BillingCountry, Total). The four queries progress from row retrieval (`LIMIT`), through sorting (`ORDER BY … DESC`), to aggregation with filtering (`COUNT(*)` and `MAX(Total)` with `WHERE`). Results below are transcribed from the document's screenshots; the second query's screenshot shows only the top six rows.
