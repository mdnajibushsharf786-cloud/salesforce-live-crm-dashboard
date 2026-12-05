# Live Salesforce CRM Pipeline Dashboard

An end-to-end cloud analytics pipeline that syncs CRM data from **Salesforce** into **Snowflake** via **Fivetran** and visualizes live sales performance in **Power BI** using **DirectQuery**.

![Live Salesforce CRM Pipeline Dashboard](Project.png)

## Architecture
`Salesforce (Developer Org + Apex)` → `Fivetran (Automated ELT)` → `Snowflake (SALESFORCE_BI SQL Views)` → `Power BI (DirectQuery & DAX)`

## Tech Stack
- **Source CRM:** Salesforce Developer Edition (Accounts, Opportunities, Contacts, Leads generated via Apex)
- **ELT Pipeline:** Fivetran automated cloud connector
- **Data Warehouse:** Snowflake (`PC_FIVETRAN_DB.SALESFORCE_BI` views filtering deleted records and standardizing labels like `Direct Outreach`)
- **BI & Modeling:** Power BI Desktop (`1:*` star-schema relationships, DAX KPI measures, dynamic target tracking)

## Key Metrics & Visuals
- **Executive KPIs:** Total Pipeline (`3.75M`), Win Rate (`50.00%`), Total Deals (`60`), Closed Won Revenue (`600.00K`), Avg Deal Size (`62.50K`)
- **Pipeline by Industry:** Horizontal bar chart with an interactive Industry dropdown slicer
- **Pipeline Trend Over Time:** Close-date trend line paired with a one-click **Clear all slicers** reset button
- **Pipeline by Lead Source:** Column chart with an interactive date range slider
- **Target Performance Gauge:** Tracks actual pipeline (`3.75M`) against a `2.6M` goal (`+44.2%` outperformed)
- **Channel Share Donut Chart:** Percentage breakdown of pipeline contribution by acquisition channel

## Repository Structure
- `Sales force portfolio project.pbix` — Power BI dashboard file
- `snowflake_salesforce_bi.sql` — Snowflake SQL views powering the `SALESFORCE_BI` reporting layer
- `generate_dummy_data.apex` — Apex script used to seed relational Salesforce CRM records
- `Project.png` — Dashboard preview screenshot

## How to Open
1. Download `Sales force portfolio project.pbix` and open it in **Power BI Desktop**.
2. *(Optional)* Review `snowflake_salesforce_bi.sql` to see the view transformations behind the live DirectQuery layer.
