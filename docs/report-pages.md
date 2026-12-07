# Report Build Guide - Contact Center Operations (5 pages)

**Theme: "Dark Ops Center".** Background `#0E1626`, panels `#16233B` with 8px radius,
accent cyan `#22D3EE`, blue `#3B82F6`, positive `#34D399`, warning `#FBBF24`,
negative `#F87171`, text `#E5EDF7`. Font: Segoe UI Semibold for titles, Segoe UI for body.
Every page has a top filter bar: Date range slicer, Queue, Team, Site. KPI cards show
the dynamic title from `Overview Title`.

## Page 1 - Executive Overview
| Visual | Fields | Notes |
|---|---|---|
| KPI card row (6) | Service Level %, Abandon Rate %, AHT Min, ASA Sec, Occupancy %, CSAT Avg | Conditional color via `SL Color` / `Abandon Color` |
| Area chart | Date x Calls Offered, Calls Handled | Cyan/blue, 7-day avg overlay line |
| Donut | Queue x Calls Handled | Show % of total in labels |
| Bar (horizontal) | Queue x Service Level % + target marker 80% | Data colors from `SL Color` |
| Line | Month x CSAT Avg (secondary axis: FCR %) | Dual axis, thin gridlines |

## Page 2 - Queue Performance
| Visual | Fields | Notes |
|---|---|---|
| Matrix | Queue rows; Offered, Handled, SL %, ASA, AHT, Abandon % | Conditional background per KPI vs `dim_queue` targets |
| Stacked column | Date x Handled vs Abandoned by queue | Abandoned in red, handled in blue |
| Scatter | AHT Min (x) vs Abandon Rate % (y), bubble = Offered, legend = Queue | Quadrant lines at targets |
| Waterfall | Month delta of Abandon Rate % | Drives the "what changed" story |

## Page 3 - Agent Performance
| Visual | Fields | Notes |
|---|---|---|
| Scatter | AHT Min (x) vs CSAT Avg (y), bubble = Calls Handled, legend = Team | Play axis on Date for demos |
| Table | Agent, Team, Handled, AHT, FCR %, CSAT, `Agent AHT Rank` | Conditional icons on rank |
| Column | Agent x `Agent Handled Pareto %` | 80% reference line - Pareto staffing story |
| Decomposition tree | Calls Handled split by Team > Agent > Skill Level | Root-cause drill |

## Page 4 - Interval & Staffing Heatmap
| Visual | Fields | Notes |
|---|---|---|
| Matrix heatmap | Day of Week (rows) x interval_start (cols), value = Calls Offered | Color scale white -> cyan -> red; this is the signature visual |
| Line (48 points) | interval_start x avg Calls Offered vs avg Handled | Shade the gap |
| Gauge | Occupancy % vs 85% max, target 75% | |
| Column | Hour x ASA Sec, target line 20s | Peak-hour bottleneck view |

## Page 5 - Customer Experience
| Visual | Fields | Notes |
|---|---|---|
| Ribbon chart | Month x CSAT band by Queue | Movement between queues pops |
| Line + column combo | Date x FCR % (column) and CSAT Avg (line) | |
| Key influencers | CSAT Avg explained by Queue, Team, Tenure Band, Skill Level | Built-in AI visual - strong talking point |
| Card row | FCR %, CSAT Avg, CSAT responses count | |

**Interactions:** enable cross-filtering everywhere; add a "Reset filters" bookmark
button; sync slicers across pages for Date and Queue.
