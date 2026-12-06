# Sales & Profit Margin Executive Dashboard (Power BI, DAX & SQL)

**Author:** Asif Ali | [Portfolio](https://github.com/muhammadAsif00001) | `Asifkhan07600@gmail.com`

## 1. Business Objective
Executive leadership observed flat net profit margins despite steady top-line revenue growth across four commercial regions (**North, West, South, East**). This project builds a star-schema Power BI semantic model backed by SQL reconciliation queries to isolate **discount leakage**, **product-mix profitability**, and **regional margin variance**.

## 2. Dataset & KPI Summary (`retail_sales_dataset.csv`)
- **Records Analyzed:** 1,200 B2B/commercial transactions across 4 product lines (`Enterprise Software`, `Cloud Analytics`, `IT Hardware`, `Advisory Services`).
- **Total Net Revenue:** ₹196,529,290.00
- **Total Gross Profit:** ₹105,411,850.00
- **Company-Wide Gross Margin:** **53.64%**

## 3. Key Analytical Findings
1. **West Region Discount Erosion:** The West region recorded a **48.98%** gross margin compared to **55.48%** across the remaining regions—driven by unapproved discounting above 15% on `IT Hardware` and `Cloud Analytics`.
2. **Product Mix Leverage:** `Enterprise Software` generates the highest gross margin (~63%+), whereas `IT Hardware` requires strict discount caps (<10%) to protect contribution margin.
3. **Actionable Recommendation:** Enforcing a 15% approval threshold on regional discounts recovers an estimated **3.8%–4.5%** in regional gross margin without reducing order volume.

## 4. Repository Structure
- `retail_sales_dataset.csv` — Clean transaction-level dataset ready for Power BI Desktop import.
- `dax_measures.dax` — Production DAX measures for time intelligence (`YoY Growth %`), `Gross Margin %`, and `Discount Leakage`.
- `sql_kpi_validation.sql` — MySQL validation queries reconciling Power BI visual cards against raw source tables.
