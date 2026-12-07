# Uber Ride Analytics — Delhi NCR

An end-to-end ride-booking analytics project using Python, PostgreSQL, SQL, and Power BI. The project explores booking outcomes, demand, revenue, cancellations, locations, vehicles, and operational measures.

## Project overview

- **Dataset:** Delhi NCR Uber ride bookings
- **Period:** 2024
- **Source rows:** 150,000
- **Tools:** Python, Pandas, Jupyter, PostgreSQL, SQL, Power BI
- **Dashboard:** `powerbi/Uber_Ride_Analytics.pbix`

## Project structure

```text
Uber-Ride-Analytics/
├── data/
│   ├── raw/
│   └── processed/
├── notebooks/
│   ├── 01_data_understanding.ipynb
│   ├── 02_data_cleaning.ipynb
│   ├── 03_exploratory_data_analysis.ipynb
│   └── 04_export_sql_results.ipynb
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_basic_analysis.sql
│   ├── 03_advanced_analysis.sql
│   ├── 04_ctes_window_functions.sql
│   └── 05_views_and_indexes.sql
├── powerbi/
│   ├── Uber_Ride_Analytics.pbix
│   └── dashboard_screenshots/
├── reports/
│   ├── sql_exports/
│   └── business_insights.md
├── requirements.txt
└── README.md
```

## Analysis workflow

1. Profile the source data in `01_data_understanding.ipynb`.
2. Clean and validate a working copy in `02_data_cleaning.ipynb`.
3. Explore booking, time, location, vehicle, and cancellation patterns in `03_exploratory_data_analysis.ipynb`.
4. Load the cleaned data into PostgreSQL and run the scripts in `sql/`.
5. Build and refresh the Power BI report using the PostgreSQL data.
6. Review measured findings in `reports/business_insights.md`.

## Setup

Create and activate a Python virtual environment, then install the dependencies:

```bash
python -m venv .venv
```

Windows PowerShell:

```powershell
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

Place the source CSV at:

```text
data/raw/ncr_ride_bookings.csv
```

Run the notebooks in order. Configure PostgreSQL locally, create the `uber_analytics` database, and load the cleaned CSV into `uber_bookings`. Run the SQL scripts against that database.

Do not rerun the CSV import if the records are already loaded. Verify the database row count before refreshing Power BI.

## Dashboard

The Power BI report is intended to include:

- Executive Overview
- Booking & Revenue
- Cancellation Analysis
- Operational Performance
- Location & Vehicle Analysis

Screenshots are stored in `powerbi/dashboard_screenshots/`.

## Business insights

See [`reports/business_insights.md`](reports/business_insights.md) for findings, evidence, implications, and recommendations from the dashboard.

## Data notes and limitations

- Keep the original CSV unchanged; perform cleaning on a separate copy.
- Missing values can be meaningful. Fare, distance, ratings, payment, and reason fields may be unavailable for cancelled or incomplete bookings. Do not blindly replace them with zero or remove those rows.
- Booking value is a recorded dataset measure and should not be described as confirmed cash collected.
- Patterns in this dataset are descriptive and do not establish causation.
- Confirm that database and dashboard totals agree before sharing results.

## Credentials

Never commit database passwords, connection strings containing credentials, or other secrets. Use local environment variables or an untracked configuration file for credentials.