# Report Build Guide - Sales Performance (5 pages)

**Theme: "Light Corporate BI".** Background `#F7F9FC`, white cards with soft shadow,
primary blue `#2878B5`, navy `#172B4D` for headers, green `#269B70`, amber `#E5A000`,
red `#D64545`. Font: Segoe UI. Filter bar on every page: Date, Emirate, Segment,
Channel, Rep.

## Page 1 - Executive Summary
| Visual | Fields | Notes |
|---|---|---|
| KPI cards (5) | Net Revenue, Gross Margin %, Orders, Avg Order Value, Revenue YoY % | YoY as small green/red delta under the number |
| Line + area | Month x Net Revenue + Revenue PY (dashed) | 3M Rolling as a smoothed second series |
| Donut | Category x Net Revenue | Labels outside, % + value |
| Gauge | Attainment % vs 100% | Monthly target context |
| Bar | Emirate x Net Revenue, sorted desc | Navy bars, top-1 highlighted |

## Page 2 - Product & Category
| Visual | Fields | Notes |
|---|---|---|
| Column + line (Pareto) | Product x Net Revenue (column) + `Product Revenue Pareto %` (line, 80% mark) | The classic 80/20 view |
| Matrix | Category > Brand rows; Revenue, Margin %, Units, Return Rate % | Conditional data bars on Margin % |
| Scatter | Units Sold (x) vs Gross Margin % (y), bubble = Revenue, legend = Category | Find "high volume, low margin" traps |
| Decomposition tree | Net Revenue by Category > Brand > Product | Executive drill |

## Page 3 - Customers & Regions
| Visual | Fields | Notes |
|---|---|---|
| Table (Top N) | Top 15 customers: Revenue, Margin %, Orders, since date | Filter panel Top N on Revenue |
| Donut | Segment x Net Revenue | Retail / Corporate / Government / Wholesale |
| Stacked bar | Emirate x Revenue by Segment | |
| Cohort-style matrix | Customer-since year (rows) x order year (cols), value = Revenue | Retention story without a map |

## Page 4 - Pipeline & Funnel
| Visual | Fields | Notes |
|---|---|---|
| Funnel | stage (stage_order) x COUNT of opportunity_id | Conversion labels between stages |
| Bar | Source x Win Rate % + Pipeline Value (tooltip) | Which sources actually close |
| Column | Rep x Win Rate %, sorted | Add `Rep Revenue Rank` in tooltips |
| Card row | Pipeline Value, Avg Deal Size, Avg Sales Cycle Days | |

## Page 5 - Targets & Variance
| Visual | Fields | Notes |
|---|---|---|
| Waterfall | Month x `Variance to Target` | Cumulative bridge to YTD |
| Matrix | Region x Month; Attainment % | Background color from `Attainment Color` |
| Line | Month x Net Revenue vs Target Revenue | Gap shading between series |
| KPI card | Revenue YTD vs Revenue YTD PY | Full-year trajectory |

**Interactions:** cross-highlight on; sync Date + Emirate slicers; bookmark buttons
"YTD view" / "Full history".
