# WH Mart Data Engineering Project

A SQL-based data warehouse project built with **DuckDB** to transform
job-posting data into analytical data marts for exploring job trends,
skill demand, and role priorities.

## Architecture

``` mermaid
flowchart TD
    A[CSV files on Google Cloud Storage] --> B[DuckDB Data Warehouse]
    B --> C[Company Dimension]
    B --> D[Skills Dimension]
    B --> E[Job Postings Fact]
    B --> F[Skills-Job Bridge]
    C --> G[Flat Mart]
    D --> G
    E --> G
    F --> G
    B --> H[Skills Mart]
    B --> I[Priority Mart]
    H --> J[Monthly Skill Demand Analysis]
    I --> K[Prioritized Job Snapshot]
```

## Problem Statement: Why This Data Warehouse?

Job-posting data is useful for understanding the employment market, but
the information is not immediately analysis-ready when it is stored
across separate CSV files and spread across job, company, and skill
records. Answering questions such as *which skills are appearing more
often, how demand changes month by month, and which job roles should
receive attention* requires repeatedly combining and cleaning related
data.

Working directly with the source files for every analysis can lead to
duplicated SQL logic, inconsistent joins or calculations, and slow,
difficult-to-maintain queries. It also makes it harder to reuse the same
trusted data for different analytical questions.

This warehouse addresses that problem by bringing the source data into a
structured DuckDB warehouse. Its dimensional tables and relationships
provide a consistent foundation, while the flat, skills, and priority
marts shape the data for specific analyses. The result is a repeatable
SQL pipeline that makes job-market information easier to query, compare,
and extend.

**In short:** the warehouse is needed to turn separate raw job-market
files into organized, reusable, analysis-ready data, rather than
rebuilding the same joins and transformations every time a new question
is asked.

## What It Does

-   **Builds a star-schema warehouse** with job postings, company, and
    skill tables.
-   **Loads source data** from CSV files hosted on Google Cloud Storage.
-   **Creates a flat mart** by joining job, company, and skill
    information.
-   **Builds a skills mart** with monthly skill-demand metrics,
    including remote postings, health-insurance availability, and degree
    mentions.
-   **Builds a priority mart** to classify selected job roles and
    maintain a job snapshot with SQL `MERGE` operations.

## Tech Stack

-   **Database:** DuckDB
-   **Language:** SQL
-   **Source data:** CSV files hosted on Google Cloud Storage

## Project Structure

  ---------------------------------------------------------------------
  File                               Purpose
  ---------------------------------- ----------------------------------
  `01_creating_tables_DW.sql`        Creates the core warehouse tables
                                     and relationships.

  `02_load_schema_dw.sql`            Loads company, skill, job-posting,
                                     and skill-job CSV data.

  `03_create_flat_mart.sql`          Builds a denormalized job-postings
                                     mart.

  `04_create_skills_mart.sql`        Creates date and skill dimensions
                                     plus monthly skill-demand facts.

  `05_create_priority_mart.sql`      Creates role-priority rules and
                                     the initial job snapshot.

  `06_update_priority_mart.sql`      Updates role priorities and
                                     synchronizes the snapshot using
                                     `MERGE`.

  `build_dw_marts.sql`               Runs the scripts in pipeline
                                     order.

  `.gitignore`                       Excludes DuckDB database and
                                     write-ahead log files.
  ---------------------------------------------------------------------

## Run the Project

1.  Install [DuckDB](https://duckdb.org/docs/installation/).

2.  Clone the repository:

    ``` bash
    git clone https://github.com/BikitSuwal/data-engineering-project-WH_mart_built-.git
    cd data-engineering-project-WH_mart_built-
    ```

3.  Ensure the `.read` command in `build_dw_marts.sql` matches the exact
    filename casing. The repository file is named
    `01_creating_tables_DW.sql`, while the current build script
    references `01_creating_tables_dw.sql`. Update the reference to:

    ``` sql
    .read 01_creating_tables_DW.sql
    ```

4.  Run the pipeline from the repository root:

    ``` bash
    duckdb dw_marts.duckdb -c ".read build_dw_marts.sql"
    ```

The loading scripts read CSV files from Google Cloud Storage, so an
internet connection is required.

## Notes

-   The pipeline creates or replaces warehouse and mart schemas as part
    of its execution.
-   The source CSV files are read directly from their hosted locations;
    they are not stored in this repository.
-   This repository focuses on SQL-based warehouse construction and data
    marts. It does not currently include a dashboard or visualization
    application.
