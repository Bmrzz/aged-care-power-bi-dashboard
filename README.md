# Aged Care Services in the Northern Territory

![Power BI dashboard](dashboard.png)

**Interactive version:** https://bmrzz.github.io/aged-care-power-bi-dashboard/

A Power BI dashboard analysing aged care services in the Northern Territory, built from public Australian Government data.

## Project question

How many aged care services and places are there in the NT, where are they located, which care types are biggest, and which providers run the most services?

## Key findings

- The NT has **71 aged care services** and **1,464 places**.
- Places by type: **728 residential**, **642 home care**, and **94 restorative care**.
- **Home Care** is the biggest care type by number of services, with **35 services**, followed by the National Aboriginal and Torres Strait Islander Aged Care Program with **21**.
- **Australian Regional and Remote Community Services Limited** is the biggest provider in the NT, with **14 services**.
- **Alice Springs** has the most services for one suburb/town label, with **10**. Darwin services are split across suburb names, so a suburb chart is not a whole-of-Darwin total.
- For context, Australia has **5,378 services** in the dataset, so the NT accounts for about **1.32%** of services.

## Data source

- AIHW GEN Aged Care Service List, 30 June 2025
- https://www.gen-agedcaredata.gov.au/resources/access-data/2025/october/aged-care-service-list-30-june-2025
- Public dataset with 5,378 service records across Australia.

## Tools used

- **SQL (SQLite / DB Browser)** — imported the raw CSV, removed title/blank/header rows, created a clean table, and answered the project questions.
- **Power Query** — fixed a text column containing empty strings so restorative care places could be converted to Whole number and summed.
- **Power BI** — state slicer, KPI cards, bar charts, Top 5 visual filters, data labels, and a findings panel.

## Method

1. Imported the raw CSV without treating the first row as headings, because the file begins with a title row and a blank row before the real headings.
2. Used SQL to create a clean table, `sl2025`, with the 11 columns needed for the dashboard.
3. Used basic SQL only: `SELECT`, `WHERE`, `COUNT`, `SUM`, `GROUP BY`, `ORDER BY`, and `LIMIT`.
4. Exported the clean table as `clean_sl2025.csv` and loaded it into Power BI.
5. Filtered the dashboard to NT and built KPI cards and charts for care type, provider, and suburb/town.
6. Checked every dashboard number back against the SQL results.

The SQL used for cleaning and analysis is in [`queries.sql`](queries.sql).

## Dashboard

The dashboard includes:

- KPI cards: NT services, residential places, home care places, restorative places
- NT services by care type
- Top providers by NT services
- Top suburbs/towns by NT services
- Key findings and data source

> Note: Top 5 charts can show six bars when providers or suburbs tie for fifth place, because Power BI Top N filters include ties.

## What I learned

- Raw data often needs cleaning before analysis: title rows, blank rows, and empty text values can break imports and calculations.
- A **service** is one service listing; a **provider** is the organisation running services. One provider can run many services.
- SQL is useful for getting, cleaning, filtering, and summarising data, while Power BI is useful for showing the results clearly.
- Location results depend on grouping: suburb labels split Darwin services across multiple suburbs.

## Author

Bimarsh Subedi — Darwin, Northern Territory.
