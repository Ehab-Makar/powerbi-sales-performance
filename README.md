# Sales Performance - Power BI Dashboard

A five-page Power BI report for a UAE B2B distribution business: executive summary,
product & category Pareto, customers & regions, pipeline funnel, and target variance.
Star-schema model, staged Power Query (M), and a DAX library covering time
intelligence, Pareto, win-rate analytics and RAG formatting.

> **All data is synthetic**, generated to be statistically realistic (UAE seasonality
> with Ramadan and year-end peaks, category margin structures, return rates).
> No real customer or company data.

**Live interactive preview of this dashboard concept:**
[Ehab Makar - Data & BI Portfolio](https://files.instinct.com/8iy8crf1acr3-ehab-makar-data-bi-portfolio)

## The report (5 pages)
1. **Executive Summary** - revenue, margin, orders, YoY, target attainment
2. **Product & Category** - Pareto 80/20, margin scatter, decomposition tree
3. **Customers & Regions** - top customers, segment mix, cohort retention matrix
4. **Pipeline & Funnel** - stage funnel, win rate by source/rep, sales cycle
5. **Targets & Variance** - variance waterfall, attainment matrix, YTD vs PY

Full visual-by-visual spec: [`docs/report-pages.md`](docs/report-pages.md)

## Repository layout
```
data/            Synthetic datasets (CSV): order lines, pipeline, 3 dimensions, targets
powerquery/      Staged M scripts: parameters -> Date table -> dimensions -> facts
dax/             measures.dax - the full measure library with comments
docs/            data-model.md (star schema), report-pages.md (build guide), analysis.md
```

## Key numbers (from the synthetic data)
| KPI | Value |
|---|---|
| Net revenue (24 months) | AED 57.9M |
| Gross margin | 19.2% |
| Best month | Nov 2026 (AED 3.55M) |
| 2026 Jan-Nov vs FY2025 | 28.4M vs 26.6M (~16% run-rate) |
| Pipeline win rate | 48.3% |
| Avg won deal | AED 250.6K |

Written analysis: [`docs/analysis.md`](docs/analysis.md)

## Rebuild in Power BI Desktop (~30 minutes)
1. Clone; open Power BI Desktop; paste each script from `powerquery/` (set
   `pDataFolder` to your local `/data` path or the repo's raw GitHub data URL).
2. Reference-split the dimension/fact queries; disable load on staging queries.
3. Mark `Date` as a date table; wire relationships per `docs/data-model.md`
   (keep the pipeline close-date relationship inactive).
4. Add measures from `dax/measures.dax` into a `_Measures` table.
5. Build the five pages per `docs/report-pages.md` (theme colors included).

## Techniques showcased
`SAMEPERIODLASTYEAR` / `TOTALYTD` / `DATESINPERIOD` time intelligence - Pareto
cumulative measure - returns-aware additive columns - `RANKX` - win-rate and
sales-cycle measures over a separate pipeline fact - conditional-formatting color
measures - dynamic titles - staged M ETL with strict typing.
