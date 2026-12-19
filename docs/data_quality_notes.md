# Data Quality and Interpretation Notes

NexaMart is a fictional retail business. All data used in this project is simulated for educational and portfolio purposes.

## 1. Orders Without Order Items

- 4,142 orders have no associated order-item records.
- Payment records exist for the 25,858 orders that have order items.
- Order-level and item-level metrics may therefore represent different populations.

## 2. Cancelled Orders with Successful Payments

- 1,088 cancelled orders have successful payment records.
- These records require payment reconciliation.
- This does not automatically mean refunds are missing.

## 3. Purchase Order Data

- The validated purchase-order table contains 3,000 records.
- All 3,000 records have an actual delivery date populated.
- The receiving status and delivery-date fields are inconsistent.
- Status values include Completed, Partial and Pending.

Purchase-order completion and supplier performance KPIs should not be treated as validated until these inconsistencies are resolved.

## 4. Reporting Guidelines

- Clearly identify the dataset as synthetic.
- Distinguish sales values from profit values.
- Use consistent reporting periods.
- Validate KPI definitions and denominators.
- Disclose data-quality limitations when presenting findings.
