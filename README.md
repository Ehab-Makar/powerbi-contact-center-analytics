# Contact Center Operations - Power BI Dashboard

A senior-level, five-page Power BI report for a multi-queue contact center: executive
overview, queue performance, agent performance, interval staffing heatmap, and customer
experience. Built with a star-schema model, staged Power Query (M) ETL, and a full DAX
measure library (weighted rates, time intelligence, Pareto, RANKX, conditional formatting).

> **All data is synthetic**, generated to be statistically realistic (intraday arrival
> curves, UAE Sun-Thu workweek, growth trend, skill-based AHT). No real customer or
> company data.

**Live interactive preview of this dashboard concept:**
[Ehab Makar - Data & BI Portfolio](https://files.instinct.com/8iy8crf1acr3-ehab-makar-data-bi-portfolio)

## The report (5 pages)
1. **Executive Overview** - SL, abandon, AHT, ASA, occupancy, CSAT with RAG formatting
2. **Queue Performance** - target-driven matrix, scatter quadrants, abandon waterfall
3. **Agent Performance** - AHT vs CSAT scatter with play axis, Pareto, decomposition tree
4. **Interval & Staffing** - day x interval heatmap, intraday offered-vs-handled, occupancy gauge
5. **Customer Experience** - ribbon chart, key influencers, FCR/CSAT trends

Full visual-by-visual spec: [`docs/report-pages.md`](docs/report-pages.md)

## Repository layout
```
data/            Synthetic datasets (CSV): 2 facts + 2 dimensions
powerquery/      Staged M scripts: parameters -> Date table -> dimensions -> facts
dax/             measures.dax - the full measure library with comments
docs/            data-model.md (star schema), report-pages.md (build guide), analysis.md
```

## Data model at a glance
Star schema: `fact_queue_interval` (queue x day x half-hour) and `fact_agent_day`
(agent x day), conformed `Date`, `dim_queue` (with SLA targets), `dim_agent`.
Details and ERD: [`docs/data-model.md`](docs/data-model.md)

## Key numbers (from the synthetic data)
| KPI | Value | Target |
|---|---|---|
| Calls offered (6 months) | 467,619 | - |
| Service level | 78.2% | 80% |
| Abandon rate | 4.5% | < 5% |
| Avg speed to answer | 15.9s | 20s |
| Occupancy | 73% | 75-85% |
| CSAT | 4.25 / 5 | >= 4.2 |
| First-contact resolution | 78% | - |

The written analysis with findings and recommendations:
[`docs/analysis.md`](docs/analysis.md)

## Rebuild in Power BI Desktop (~30 minutes)
1. Clone the repo; open Power BI Desktop.
2. Home -> Get data -> Blank query; paste each script from `powerquery/` in order
   (set `pDataFolder` in `01_Parameters.pq` to your local `/data` path, or the repo's
   raw GitHub data URL).
3. Split `03_Dimensions.pq` and `04_Facts.pq` into one query per table via
   right-click -> Reference; disable load on the staging queries.
4. Mark `Date` as a date table; create the relationships from `docs/data-model.md`.
5. Create a `_Measures` table (Enter Data) and paste measures from `dax/measures.dax`.
6. Build the five pages from `docs/report-pages.md` (theme colors included).

## Techniques showcased
`SUMX` weighted rates (no average-of-averages) - `DIVIDE` safety - `PREVIOUSMONTH` /
`DATESINPERIOD` time intelligence - `RANKX` DENSE - Pareto cumulative measure -
conditional-formatting color measures - dynamic titles - staged M with strict typing
and `try/otherwise` - date table in pure M - targets-as-data on the queue dimension.
