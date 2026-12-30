
-- duckdb dw_marts.duckdb -c ".read build_dw_marts.sql"

--step 1: DW- Create star schema tables
.read 01_creating_tables_dw.sql

--step 2: DW - Load data from CSV files into tables
.read 02_load_schema_dw.sql

--step 3: Mart - Create a flat mart  
.read 03_create_flat_mart.sql

--step 4: Mart - Create skills demand mart
.read 04_create_skills_mart.sql

--step 5: Mart - Create priority jobs mart
.read 05_create_priority_mart.sql 

--step 6: Mart - Update priority mart
.read 06_update_priority_mart.sql