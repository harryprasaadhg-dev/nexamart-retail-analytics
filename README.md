
# NexaMart Retail Business Intelligence & Operations Analytics

An end-to-end portfolio project that models a fictional Indian omnichannel retailer and uses data analysis to support sales, profitability, customer, inventory and operations decisions.

> **Data disclaimer:** NexaMart is fictional. All business data used in this project is simulated for educational and portfolio purposes. Dashboard values are generated from this synthetic dataset and do not represent a real company.

## Project objectives
- Build a relational retail database and validate key relationships.
- Analyse revenue, cost, gross profit, margins and sales performance.
- Define reusable business KPIs and their calculation logic.
- Create interactive Power BI dashboards for management analysis.
- Document data-quality findings and analytical limitations.

## Technology stack

| Tool | Role |
|---|---|
| MySQL 8 / MySQL Workbench | Relational database, schema design, SQL validation and analysis |
| Python (Pandas, NumPy) | Synthetic data generation and data preparation |
| Microsoft Excel | Data checks and supporting analysis |
| Power BI Desktop | Interactive business intelligence dashboards |
| GitHub | Project documentation and version control |

## Data model

The project database is named `nexamart_analytics` and contains 13 core tables:

- **Sales and customers:** `customers`, `orders`, `order_items`, `payments`, `returns`
- **Products and locations:** `products`, `stores`, `suppliers`
- **Inventory and procurement:** `inventory_snapshots`, `stock_movements`, `purchase_orders`
- **Fulfilment and time:** `shipments`, `date_dimension`

The date dimension covers 1 January 2024 through 31 December 2026 (1,096 calendar dates). The dataset is synthetic and was generated for analysis and testing.

## Power BI dashboard progress

The current report contains two completed dashboard pages for the LIVEWIRE presentation:

### 1. Executive Overview
Management-level view of total sales, total profit, profit margin, orders, customers, average order value, return rate, monthly sales, regional sales, category sales and customer-segment contribution.

### 2. Sales & Profitability
Focused profitability analysis with:
- Monthly Sales vs Profit Trend
- Profit by Category
- Profit by Region
- Year, Region and Product Category slicers
- Key Business Insights panel

**Planned after the LIVEWIRE presentation:** Customer Analytics, Inventory & Procurement, and Operations & Fulfilment. These pages are planned work and are not represented as completed deliverables.

## Current dashboard metrics

The current Executive Overview displays these values from the synthetic dataset:

| Metric | Displayed value |
|---|---:|
| Total Sales | ₹4.01bn |
| Total Profit | ₹869.67M |
| Profit Margin | 21.69% |
| Total Orders | 30K |
| Total Customers | 5K |
| Average Order Value | ₹133.65K |
| Return Rate | 6.43% |

These are project outputs, not real-world market statistics. Values may be rounded for dashboard display.

### Sales breakdown shown in the Executive Overview

| Region | Sales |
|---|---:|
| South | ₹2.43bn |
| West | ₹0.80bn |
| East | ₹0.40bn |
| North | ₹0.38bn |

| Category | Sales |
|---|---:|
| Grocery | ₹0.86bn |
| Fashion | ₹0.83bn |
| Beauty | ₹0.81bn |
| Home & Kitchen | ₹0.80bn |
| Electronics | ₹0.71bn |

**Note:** The regional and category breakdowns above are sales values. They must not be described as profit values. Page 2's profit charts calculate profit separately from the underlying model.

## Business requirements and KPI definitions

The `business_requirements/` folder contains:
- Business Requirements Document
- Project Charter
- Stakeholder Requirements
- KPI Dictionary

The KPI Dictionary documents calculation intent and business purpose for sales, profitability, inventory, customer and operations measures.

## Data-quality and interpretation notes

The dataset is synthetic. Validation identified issues that need to be considered when interpreting operational results:

- 4,142 orders have no associated order-item rows. Payment records exist for the 25,858 orders that do have items, so order counts and item-based sales measures can have different populations.
- 1,088 cancelled orders have successful payment records. This is a reconciliation follow-up item; it is not proof that refunds are missing.
- The purchase-order data has status/date inconsistencies. All 3,000 purchase orders have an `actual_delivery_date` populated, while none are fully received in the validated status field; statuses include Completed, Partial and Pending. Avoid presenting purchase-order status KPIs as reliable until the data is cleaned or calculation logic is qualified.

See [Data Quality Notes](docs/data_quality_notes.md) for the validation context.

## Repository status

Business-requirements documentation is currently present in the repository. The SQL scripts, Python notebook, dashboard screenshots and presentation files from the working project folder still need to be added.

The Power BI `.pbix` file may exceed GitHub's standard file-size limit. Check its size before uploading; consider Git LFS or a trusted external file link if needed. Do not commit generated raw datasets unless their size and intended sharing have been reviewed.

## Planned next steps
1. Add the SQL database creation, table creation and validation scripts.
2. Add the Python synthetic-data generation notebook and dependency notes.
3. Add approved screenshots of the two completed Power BI pages.
4. Prepare the LIVEWIRE presentation and project walkthrough.
5. Complete the remaining three dashboard pages after the presentation.

## Current repository structure

```text
nexamart-retail-analytics/
├── business_requirements/
│   ├── business_requirements.md
│   ├── kpi_dictionary.md
│   ├── project_charter.md
│   └── stakeholder_requirements.md
├── docs/
│   ├── dashboard_status.md
│   └── data_quality_notes.md
└── README.md
```
## Repository Status

| Component | Status |
|---|---|
| Business Requirements | Completed |
| KPI Dictionary | Completed |
| MySQL Scripts | Uploaded |
| Power BI Dashboard Screenshots | Uploaded |
| Executive Overview | Completed |
| Sales & Profitability | Completed |
| Python Notebook | Pending |
| Power BI Pages 3–5 | Planned |

## Dashboard Screenshots

### Executive Overview
![Executive Overview](powerbi/screenshots/Executive_Overview.png)

### Sales & Profitability
![Sales & Profitability](powerbi/screenshots/Sales_Profitability.png)



nexamart-retail-analytics/
│
├── business_requirements/
│   ├── business_requirements.md
│   ├── kpi_dictionary.md
│   ├── project_charter.md
│   └── stakeholder_requirements.md
│
├── database/
│   ├── README.md
│   └── nexamart_analytics.mwb
│
├── docs/
│   ├── dashboard_status.md
│   └── data_quality_notes.md
│
├── powerbi/
│   └── screenshots/
│       ├── Executive_Overview.png
│       ├── Sales_Profitability.png
│       └── README.md
│
├── sql/
│   ├── README.md
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_validating_database.sql
│   ├── 04 analysis.sql
│   └── 06analasis.sql
│
└── README.md

