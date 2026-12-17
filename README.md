E-Commerce Order Data Cleaning & Sales Analysis Pipeline (Python • MySQL)

An end-to-end data engineering and analytics project that transforms a messy, real-world e-commerce order dataset (524 raw records) into a cleaned, analysis-ready relational database in MySQL using Python (Pandas, NumPy, SQLAlchemy).

📌 Project Overview & Business Objective

Raw transactional exports frequently contain duplicate entries, mixed date formats, invalid quantities, and unstandardized text that distort revenue reporting. This project builds an automated ETL (Extract, Transform, Load) pipeline to:
• Audit and clean corrupted e-commerce order records across customer, product, geographic, and payment dimensions
• Engineer key financial and temporal metrics (Sales, Net_Amount, Profit, Order_Month, Order_Day)
• Load the standardized table (orders) into MySQL to answer core commercial questions around top-performing products, regional revenue, payment preferences, and order cancellations

🛠️ Tech Stack

• Language: Python 3.10
• Data Wrangling & Cleaning: Pandas, NumPy
• Database & ORM: MySQL, SQLAlchemy, PyMySQL
• Data Source: Excel (Ecom.xlsx) / CSV transactional logs

🔄 Data Cleaning & ETL Pipeline (Pandas)

The raw dataset (524 rows × 15 columns) presented multiple real-world data quality issues resolved systematically in Python:
1. Deduplication: Identified and removed 11 exact duplicate rows (df.drop_duplicates()).
2. Missing & Invalid Token Standardization: Replaced inconsistent null placeholders ('N/A', 'NULL', ' ') with standard np.nan values across Order_ID, Phone, Qty, Unit_Price, Discount, and Delivery_Date.
3. String & Case Normalization: Stripped trailing whitespace across all object columns and standardized Customer_Name, City, and State to Title Case (str.title()).
4. Email Validation: Filtered out malformed customer email records missing the @ symbol (e.g., sneha76gmail.com, amit18gmail.com).
5. Type Casting & Anomaly Filtering:
	• Parsed mixed date formats (DD-MM-YYYY and YYYY/MM/DD, plus invalid dates like 32-13-2025) using pd.to_datetime(..., errors='coerce').
	• Converted Qty, Unit_Price, and Discount to numeric types and filtered out invalid negative quantities (Qty > 0, removing -1 entries).
6. Domain-Specific Imputation:
	• Imputed missing Discount values with 0.
	• Filled missing Delivery_Date entries using the corresponding Order_Date.
	• Labeled missing Phone numbers as 'Unkown' to preserve order records without losing contact visibility.

⚙️ Feature Engineering

Created 6 analytical columns to support downstream SQL reporting:
• Sales: Gross order value calculated as Qty * Unit_Price.
• Net_Amount: Post-discount revenue calculated as Sales - (Sales * Discount / 100).
• Profit: Estimated net margin calculated at a 20% profit rate (Net_Amount * 0.20).
• Temporal Attributes: Extracted Order_Month, Order_Year, and Order_Day (weekday name) from Order_Date for seasonality and day-of-week trend analysis.

📊 SQL Business Analysis (MySQL)

Loaded the cleaned DataFrame into the Ecom_Analysis database (orders table) via SQLAlchemy and executed structured SQL queries to evaluate:
• Overall Volume & Revenue: Total valid order count and net sales (SUM(Net_Amount)).
• Product Performance & Profitability: Ranked products (Laptop, Watch, Chair, Mouse, Bottle, Shoes) by net revenue and total profit contribution.
• Geographic Revenue Breakdown: Aggregated net sales across major Indian metro markets (Delhi, Pune, Mumbai, Bengaluru, Jaipur, Lucknow).
• Monthly Seasonality: Tracked month-over-month net sales trends (Order_Month).
• Payment Mode Distribution: Analyzed checkout preferences across UPI, Card, COD, Wallet, and NetBanking.
• Cancellation Audit: Isolated Cancelled orders to investigate fulfillment drop-offs and lost revenue.
