India Electric Vehicle Sales Dashboard
End-to-End Data Analytics Project | Excel · MySQL · Tableau

Project Overview
This project analyzes Electric Vehicle (EV) sales across India to uncover trends, identify high-performing states, and compare manufacturers. The end-to-end workflow covers data preparation in Excel, structured querying in MySQL, and interactive visualization in Tableau.

Tools & Technologies
ToolPurposeOutputMicrosoft ExcelData cleaning & preparationStructured datasetMySQLData storage & queryingAggregated query resultsTableauData visualizationInteractive dashboard

Workflow
Step 1 — Data Preparation (Excel)

Imported the raw EV sales dataset into Microsoft Excel
Cleaned data by removing duplicates, fixing inconsistent state names, and formatting date columns
Standardized numeric fields and validated totals
Exported the cleaned file as a .csv for database import

Step 2 — Data Storage & Querying (MySQL)

Created a relational database and imported the cleaned .csv into a structured table
Wrote SQL queries to calculate key metrics such as total EV sales, penetration rate, and top states
Aggregated data by month, state, manufacturer, and vehicle category
Exported query results for use in Tableau

Step 3 — Dashboard Development (Tableau)

Connected Tableau to the MySQL database / exported query results
Built 6 KPI cards showing headline metrics at a glance
Created 4 interactive charts: EV Sales Trend, Top States, Vehicle Category Comparison, and Manufacturer Analysis
Assembled all sheets into a unified dashboard with consistent formatting


Dashboard Highlights
KPIValueTotal EV Sales7.64 MillionEV Penetration Rate16.56%Total Vehicle Sales50.83 MillionTop Performing StateWest BengalTop ManufacturerMGStates Covered10
Visualizations included:

EV Sales Trend — Monthly line chart showing peaks in August and October
Top States by EV Sales — Horizontal bar chart ranking 10 states; West Bengal leads
Vehicle Category Comparison — Pie chart across 4 vehicle categories
Manufacturer Analysis — Ranked bar chart with MG as the top manufacturer


Project Structure
EV Sales India/
├── Data/
│   ├── ev_sales_india.csv/               # Original dataset
├── sql/
│   └── ev_sales_india_query.sql          # MySQL queries used for analysis
├── tableau/
│   └── dashboard.twb                     # Tableau workbook
├── Images/                               # Screensorts
└── README.md

How to Use

Open the Excel file from the data folder and review the dataset
Run the SQL scripts in sql/queries.sql against your MySQL instance to reproduce the aggregations
Open the Tableau workbook (.twbx) to explore the interactive dashboard

Key Insights

West Bengal recorded the highest EV sales among all states with 9,57,993 units
EV penetration reached 16.56%, indicating strong and growing adoption
Sales peaked in August (8,26,794) and October (8,28,691), suggesting seasonal demand patterns
MG leads manufacturer sales with over 10.8 lakh units, followed by YC Electric and Olectra
All four vehicle categories show near-equal market share, indicating broad adoption across segments

