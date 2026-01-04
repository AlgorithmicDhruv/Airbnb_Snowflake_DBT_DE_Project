# 🏠 Airbnb End-to-End Data Engineering Pipeline

## 📌 Project Overview

This project demonstrates a **production-grade end-to-end data engineering pipeline** built using modern cloud and analytics tools. It processes Airbnb listings, bookings, and hosts data using a **medallion architecture (Bronze → Silver → Gold)** to deliver analytics-ready datasets.

The pipeline follows industry best practices such as:

* Incremental data loading
* Slowly Changing Dimensions (SCD Type 2)
* Modular transformations with dbt
* Cloud-native data warehousing with Snowflake

**Tech Stack:** Snowflake · dbt · AWS (S3) · Python · Git

---

## 🏗️ Architecture

### Data Flow

```
CSV Source Data
      ↓
AWS S3
      ↓
Snowflake (Staging)
      ↓
Bronze → Silver → Gold
      ↓
Analytics / BI / Reporting
```

### Technology Stack

| Layer           | Tools        |
| --------------- | ------------ |
| Storage         | AWS S3       |
| Data Warehouse  | Snowflake    |
| Transformation  | dbt          |
| Language        | Python 3.11+ |
| Version Control | Git          |

---

## 🧱 Data Modeling Approach

### Medallion Architecture

#### 🥉 Bronze Layer (Raw)

Minimal transformation, schema-aligned with source data:

* `bronze_bookings`
* `bronze_hosts`
* `bronze_listings`

#### 🥈 Silver Layer (Cleaned)

Validated and standardized datasets:

* `silver_bookings`
* `silver_hosts`
* `silver_listings`

#### 🥇 Gold Layer (Analytics Ready)

Optimized for BI and reporting:

* `fact` – Core fact table
* `obt` – One Big Table (denormalized)
* Ephemeral models for intermediate transformations

---

## 🕒 Slowly Changing Dimensions (SCD Type 2)

Snapshots are used to track historical changes:

* `dim_bookings`
* `dim_hosts`
* `dim_listings`

**Key Capabilities**

* Valid-from / valid-to timestamps
* Historical data preservation
* Point-in-time analysis support

---

## 📁 Project Structure

```
Airbnb_Snowflake_DBT_DE_Project/
├── README.md
├── pyproject.toml
├── main.py
│
└── aws_dbt_snowflake_project/
    ├── dbt_project.yml
    ├── analyses/
    ├── macros/
    ├── models/
    │   ├── sources/
    │   ├── bronze/
    │   ├── silver/
    │   └── gold/
    │       └── ephemeral/
    ├── seeds/
    ├── snapshots/
    └── tests/
```

---

## 🚀 Getting Started

### Prerequisites

* Snowflake account
* AWS account (for S3)
* Python 3.11+

---

### Setup Instructions

```bash
git clone <repository-url>
cd Airbnb_Snowflake_DBT_DE_Project
python -m venv .venv
source .venv/bin/activate   # Linux/Mac
pip install -e .
```

Configure dbt profile at `~/.dbt/profiles.yml` for Snowflake connectivity.

---

## ⚙️ Running the Pipeline

```bash
dbt debug
dbt deps
dbt run
dbt test
dbt snapshot
dbt build
```

**Run by Layer**

```bash
dbt run --select bronze.*
dbt run --select silver.*
dbt run --select gold.*
```

---

## ✨ Key Features

### Incremental Models

Efficient processing of only new or updated records.

```sql
{% if is_incremental() %}
WHERE created_at > (SELECT MAX(created_at) FROM {{ this }})
{% endif %}
```

### Custom Macros

Reusable business logic for classification and metrics.

### Dynamic SQL with Jinja

Scalable joins and transformations using loops and templates.

### Layered Schemas

* `AIRBNB.BRONZE.*`
* `AIRBNB.SILVER.*`
* `AIRBNB.GOLD.*`

---

## ✅ Data Quality & Governance

* Source validation tests
* Uniqueness and null checks
* Referential integrity
* Business rule validation

dbt lineage provides full source-to-consumption visibility.

---

## 🔐 Best Practices

* Secrets excluded from version control
* Role-based access control in Snowflake
* Incremental and ephemeral models for performance
* Modular, reusable dbt design

---

## 🔮 Future Enhancements

* CI/CD with GitHub Actions
* BI integration (Tableau / Power BI)
* Data quality dashboards
* Monitoring and alerting
* PII masking and governance

---

## 👤 Author

**Project:** Airbnb Data Engineering Pipeline 
**Focus:** Cloud & Analytics Engineering

---

