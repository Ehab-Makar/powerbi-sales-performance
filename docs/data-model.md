# Data Model - Sales Performance

Star schema with one sales fact, one pipeline fact, and conformed dimensions.
Targets sit at month x region grain (their own small table, filtered through a
region bridge or used at month level in DAX).

```mermaid
erDiagram
    Date ||--o{ fact_order_line : "order_date"
    Date ||--o{ fact_pipeline : "created_date (close_date: inactive)"
    dim_customer ||--o{ fact_order_line : "customer_id"
    dim_customer ||--o{ fact_pipeline : "customer_id"
    dim_product ||--o{ fact_order_line : "product_id"
    dim_sales_rep ||--o{ fact_order_line : "rep_id"
    dim_sales_rep ||--o{ fact_pipeline : "rep_id"
    targets_monthly }o--|| dim_sales_rep : "region (bridge)"

    dim_product {
        text product_id PK
        text product_name
        text category
        text brand
        number unit_cost_aed
        number list_price_aed
    }
    dim_customer {
        text customer_id PK
        text customer_name
        text segment
        text emirate
        date customer_since
    }
    dim_sales_rep {
        text rep_id PK
        text rep_name
        text region
        date hire_date
    }
    fact_order_line {
        int order_id
        date order_date FK
        text customer_id FK
        text product_id FK
        text rep_id FK
        text channel
        int quantity
        number unit_price_aed
        number unit_cost_aed
        number discount_pct
        text line_status
        number net_revenue_aed
        number cogs_aed
    }
    fact_pipeline {
        text opportunity_id PK
        date created_date FK
        text customer_id FK
        text rep_id FK
        text source
        text stage
        int stage_order
        number amount_aed
        date close_date
    }
    targets_monthly {
        text month
        text region
        number target_revenue_aed
    }
```

## Design notes
- **Returns handled as data, not a filter page.** `net_revenue_aed` and `cogs_aed`
  are zero on returned lines, so every total is returns-aware by default and
  Return Rate % still measures the problem.
- **Pipeline is a separate fact** at opportunity grain with its own date role-play
  (created vs close date, the close relationship inactive by default).
- **Additive columns only** in Power Query; every ratio is a DAX measure.
- **Targets as a small monthly table** keeps attainment honest at month grain -
  the waterfall on page 5 is variance vs these targets.
