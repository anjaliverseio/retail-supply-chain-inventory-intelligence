# Retail Supply Chain & Inventory Intelligence

**End-to-End Retail Analytics | Inventory Intelligence | Demand Forecast Evaluation**

An end-to-end Data Analytics project focused on understanding retail sales performance, inventory conditions, demand patterns, potential stock shortages, and forecast accuracy using Python, SQL Server, and Power BI.

---

## Project Overview

Retail businesses need to maintain the right inventory levels while meeting customer demand and minimizing unnecessary stock.

This project analyzes retail store inventory data to understand sales performance, inventory availability, demand patterns, and potential supply chain risks.

The workflow combines data cleaning, exploratory data analysis, business KPI analysis, SQL-based investigation, and demand forecast evaluation to transform raw retail data into meaningful business insights.

The objective is to demonstrate how data analytics can support inventory monitoring, business performance evaluation, and data-driven decision-making.

## Project Objectives

- Analyze historical retail sales and demand patterns.
- Evaluate inventory levels across stores and product categories.
- Identify potential stock shortage and excess inventory conditions.
- Compare sales performance across stores, categories, regions, and seasons.
- Examine monthly sales trends and business performance.
- Analyze inventory coverage and sales-to-inventory relationships.
- Evaluate demand forecast performance using error metrics.
- Identify forecast overestimation and underestimation patterns.
- Perform business analysis using SQL Server.
- Develop an interactive Power BI dashboard for business reporting.

## Dataset

**Dataset:** Retail Store Inventory Forecasting Dataset  
**Source:** Kaggle

The dataset contains retail inventory, sales, demand forecasting, pricing, promotional, weather, and seasonal information.

### Dataset Information

| Metric | Value |
|---|---:|
| Original Records | 73,100 |
| Original Columns | 15 |
| Final Records | 73,100 |
| Final Columns | 16 |
| Date Range | Jan 2022 – Jan 2024 |
| Missing Values | 0 |
| Duplicate Records | 0 |

An additional flag column, `Negative_Forecast_Flag`, was created during data preparation to identify records with negative demand forecast values.

### Key Features

| Feature | Description |
|---|---|
| Date | Date of retail observation |
| Store ID | Store identifier |
| Product ID | Product identifier |
| Category | Product category |
| Region | Store region |
| Inventory Level | Available inventory |
| Units Sold | Actual units sold |
| Units Ordered | Replenishment quantity |
| Demand Forecast | Dataset-provided demand estimate |
| Price | Product selling price |
| Discount | Discount percentage |
| Weather Condition | Weather category |
| Holiday/Promotion | Promotion indicator |
| Competitor Pricing | Competitor price |
| Seasonality | Seasonal category |
| Negative_Forecast_Flag | Identifies negative forecast records |

## Technologies Used

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Jupyter Notebook
- SQL Server
- SQL Server Management Studio (SSMS)
- Power BI
- Git
- GitHub

## Project Workflow

Raw Dataset  
↓  
Data Quality Assessment  
↓  
Data Cleaning & Validation  
↓  
Exploratory Data Analysis (EDA)  
↓  
Inventory KPI Analysis  
↓  
Demand Forecast Evaluation  
↓  
SQL Business Analysis  
↓  
Power BI Dashboard  
↓  
Business Insights & Reporting

## Data Cleaning & Preparation

The data preparation process includes:

- Dataset structure and data type validation
- Missing value analysis
- Duplicate record verification
- Date conversion and validation
- Numerical data quality checks
- Negative demand forecast identification
- Creation of additional analytical features
- Preparation of a cleaned dataset for further analysis

Negative demand forecast values were retained in the dataset and flagged for investigation rather than automatically removed.

## Exploratory Data Analysis (EDA)

The EDA stage investigates:

- Store and product distribution
- Product category performance
- Regional sales performance
- Seasonal sales patterns
- Monthly sales trends
- Inventory and demand distributions
- Promotional and non-promotional sales comparison
- Relationships between inventory, sales, discount, and demand forecast

### Key EDA Findings

- Furniture recorded the highest total sales among the five product categories.
- Electronics recorded the lowest total sales.
- Store S003 recorded the highest total units sold.
- East recorded the highest regional sales.
- Autumn recorded the highest seasonal sales.
- July 2023 recorded the highest monthly sales among complete months.
- February 2023 recorded the lowest monthly sales among complete months.
- Average units sold were nearly identical between promotional and non-promotional records.

These findings describe the observed dataset and do not establish causal relationships.

### EDA Visualizations

#### Monthly Sales Trend
![Monthly Sales Trend](assets/eda_charts/monthly_sales_trend.png)

#### Total Units Sold by Category
![Total Units Sold by Category](assets/eda_charts/total_units_sold_by_category.png)

#### Total Units Sold by Store
![Total Units Sold by Store](assets/eda_charts/total_unit_sold_by_store.png)

#### Total Units Sold by Region
![Total Units Sold by Region](assets/eda_charts/total_units_sold_by_region.png)

#### Total Units Sold by Season
![Total Units Sold by Season](assets/eda_charts/total_unit_sold_by_season.png)

#### Demand Forecast vs Actual Units Sold
![Demand Forecast vs Actual Units Sold](assets/eda_charts/demand_forcast_vs_actual_units_sold.png)

## Inventory KPI Analysis

Inventory-related business indicators were created to evaluate stock conditions and inventory performance.

### Key KPIs

| KPI | Business Purpose |
|---|---|
| Inventory Gap | Compare available inventory with forecast demand |
| Inventory Coverage | Evaluate inventory relative to positive forecast demand |
| Sales-to-Inventory Ratio | Explore the relationship between sales and inventory |
| Potential Stock Shortage | Identify records where inventory is below forecast demand |
| Potential Excess Inventory | Identify records where inventory exceeds forecast demand |
| Inventory Performance by Store | Compare inventory-related indicators across stores |
| Inventory Performance by Category | Evaluate stock conditions across product categories |

### Key Inventory Findings

- 2,585 records were identified as potential stock shortage cases.
- 70,512 records showed inventory above forecast demand.
- Potential shortage cases represented approximately 3.54% of all records.
- Inventory levels and actual sales showed a moderate positive relationship.
- Inventory levels and demand forecast also showed a moderate positive relationship.

These are analytical inventory indicators, not confirmed real-world stockouts or optimized replenishment decisions.

### Inventory KPI Visualizations

#### Store-wise Potential Stock Shortage
![Store-wise Potential Stock Shortage](assets/inventory_charts/store_wise_potential_stock_shortage.png)

#### Category-wise Average Inventory vs Units Sold
![Category-wise Average Inventory vs Units Sold](assets/inventory_charts/category_wise_avg_inventory_vs_unit_sold.png)

#### Store-wise Sales to Inventory Ratio
![Store-wise Sales to Inventory Ratio](assets/inventory_charts/store_wise_sales_to_inventory_ratio.png)

#### Inventory Coverage Status Distribution
![Inventory Coverage Status Distribution](assets/inventory_charts/inventory_coverage_status_distribution.png)

#### Inventory Status by Product Category
![Inventory Status by Product Category](assets/inventory_charts/inventory_status_by_product_category.png)

#### Inventory Status Distribution
![Inventory Status Distribution](assets/inventory_charts/inventory_status_distribution.png)

## Demand Forecast Evaluation

The demand forecast evaluation compares actual sales with the dataset-provided demand forecast.

### Demand Forecasting Evaluation Visualizations

#### Forecast Error Distribution
![Forecast Error Distribution](assets/forecast_charts/distribution_forecast_error.png)

#### Monthly Average Actual Sales vs Demand Forecast
![Monthly Average Actual Sales vs Demand Forecast](assets/forecast_charts/monthly_avg_actual_sales_vs_demand_forecast.png)

#### Actual Sales vs Demand Forecast
![Actual Sales vs Demand Forecast](assets/forecast_charts/actual_sales_vs_demand_forecast.png)

### Evaluation Metrics

- Mean Forecast Error
- Mean Absolute Error (MAE)
- Root Mean Squared Error (RMSE)
- Forecast Error Distribution
- Monthly Actual vs Forecast Comparison
- Category-wise Forecast Error
- Store-wise Forecast Error

### Forecast Performance

| Metric | Result |
|---|---:|
| Mean Forecast Error | -5.03 |
| MAE | 8.34 |
| RMSE | 10.02 |

The negative mean forecast error indicates that the dataset-provided forecast tends to overestimate actual sales on average.

The forecast error analysis also shows relatively similar error levels across stores and product categories.

Forecast evaluation is performed using the supplied forecast column. No independent machine learning model is trained in this project.

## SQL Business Analysis

SQL Server was used to perform business-focused analysis and validate key findings from the Python workflow.

The SQL analysis includes:

- Total units sold by store
- Total sales by product category
- Average inventory by store
- Potential stock shortage records by store
- Potential stock shortage records by category
- Actual sales vs demand forecast by category
- Monthly sales trend analysis
- Promotion vs non-promotion sales comparison

These queries demonstrate how SQL can be used to extract business insights from structured retail data.

## Analysis Outputs

The project includes exported CSV files containing summary tables and analytical results generated during Python-based inventory KPI analysis and demand forecast evaluation.

These outputs provide structured results that can be reviewed independently of the Jupyter Notebooks and reused for reporting and visualization.

### Summary Tables

The `outputs/summary_tables/` directory contains:

- Inventory status distribution
- Store-wise inventory summary
- Category-wise inventory summary
- Inventory coverage status
- Category inventory KPI summary
- Category-wise forecast summary
- Store-wise forecast summary

### Analysis Results

The `outputs/analysis_results/` directory contains:

- Inventory gap statistical analysis
- Inventory coverage analysis
- Sales-to-inventory ratio analysis
- Potential shortage severity analysis
- Potential shortages by store and category
- Seasonal inventory analysis
- Weather-based inventory analysis
- Forecast error statistical analysis
- Category-wise Mean Absolute Error (MAE)
- Store-wise Mean Absolute Error (MAE)

These exported results support further business analysis, reporting, and future Power BI dashboard development.

## 📄 Project Documentation

- [Business Requirement Document (BRD)](docs/Retail_Supply_Chain_Inventory_Intelligence_BRD.pdf)
- [Project Report](docs/Retail_Supply_Chain_Inventory_Intelligence_Project_Report.pdf)
- [Project Presentation](docs/Retail_Supply_Chain_Inventory_Intelligence_Presentation.pptx)


## Power BI Dashboard

An interactive Power BI dashboard is planned to present key project findings in a business-friendly format.

### Planned Dashboard Pages

**1. Executive Overview**
- Total Units Sold
- Average Inventory
- Total Demand Forecast
- Potential Shortage Records
- Sales by Category
- Sales by Store
- Monthly Sales Trend

**2. Sales Performance Analysis**
- Store-wise sales comparison
- Category-wise sales performance
- Regional sales distribution
- Seasonal sales patterns
- Monthly sales analysis

**3. Inventory & Stock Intelligence**
- Inventory Gap
- Potential Stock Shortage
- Potential Excess Inventory
- Inventory Coverage
- Store-wise inventory analysis
- Category-wise inventory risk

**4. Demand Forecast & Accuracy**
- Actual Sales vs Demand Forecast
- Forecast Error Analysis
- MAE and RMSE
- Category-wise forecast accuracy
- Store-wise forecast accuracy
- Forecast overestimation and underestimation

Dashboard screenshots and the Power BI file will be added after dashboard completion.

## Repository Structure

```text
retail-supply-chain-inventory-intelligence/
│
├── assets/
│   ├── eda_charts/
│   ├── inventory_charts/
│   ├── forecast_charts/
│   └── dashboard_screenshots/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── notebooks/
│   ├── 01_Data_Inspection.ipynb
│   ├── 02_Data_Cleaning.ipynb
│   ├── 03_EDA.ipynb
│   ├── 04_Inventory_KPI_Analysis.ipynb
│   └── 05_Demand_Forecasting.ipynb
│
├── sql/
│   └── 06_SQL_Analysis.sql
│
├── outputs/
│   ├── summary_tables/
│   │   ├── inventory_status_summary.csv
│   │   ├── store_inventory_summary.csv
│   │   ├── category_inventory_summary.csv
│   │   ├── inventory_coverage_summary.csv
│   │   ├── category_inventory_kpi.csv
│   │   ├── category_forecast_summary.csv
│   │   └── store_forecast_summary.csv
│   │
│   └── analysis_results/
│       ├── inventory_gap_analysis.csv
│       ├── inventory_coverage_analysis.csv
│       ├── sales_inventory_ratio_analysis.csv
│       ├── shortage_severity_analysis.csv
│       ├── shortage_by_store.csv
│       ├── shortage_by_category.csv
│       ├── seasonal_inventory_analysis.csv
│       ├── weather_inventory_analysis.csv
│       ├── forecast_error_analysis.csv
│       ├── category_wise_mae.csv
│       └── store_wise_mae.csv
│
├── powerbi/
│
├── docs/
│
├── README.md
├── requirements.txt
└── .gitignore
```

## Business Value

This project demonstrates how retail analytics can help businesses:

- Monitor sales and inventory performance.
- Identify potential inventory shortage situations.
- Compare store and category performance.
- Understand demand patterns and seasonal variation.
- Evaluate the performance of existing demand forecasts.
- Support inventory monitoring and business reporting.
- Convert raw retail data into actionable analytical insights.

## Limitations

- The analysis is based on the provided dataset and may not represent actual retail business operations.
- The demand forecast generation methodology is undocumented.
- Inventory shortage and excess inventory classifications are analytical estimates.
- Supplier lead time, holding cost, ordering cost, and minimum order quantities are not available.
- Forecast evaluation does not establish causality or guarantee future demand accuracy.
- Inventory decisions require additional business context and operational validation.

## Future Improvements

- Complete an interactive Power BI dashboard.
- Add inventory monitoring and business reporting visuals.
- Develop advanced inventory optimization analysis.
- Incorporate supplier lead time and replenishment constraints.
- Extend the project with additional forecasting techniques after appropriate validation.

## Author

**Anjali**

Data Analytics Portfolio Project

## Disclaimer

This project is intended for educational and analytical demonstration purposes. The results should not be interpreted as guaranteed real-world retail performance or used directly for operational inventory decisions without further validation.
