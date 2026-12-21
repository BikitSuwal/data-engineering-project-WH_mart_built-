--step 3: Mart - Create a flat mart table
DROP SCHEMA IF EXISTS flat_mart CASCADE;
CREATE SCHEMA flat_mart;

SELECT '===loading Flat Mart === ' as info;
CREATE OR REPLACE TABLE flat_mart.job_postings AS
SELECT 
jpf.job_id,
jpf.company_id, 
jpf.job_title_short, 
jpf.job_title, 
jpf.job_location, 
jpf.job_via, 
jpf.job_schedule_type, 
jpf.job_work_from_home, 
jpf.search_location, 
jpf.job_posted_date, 
jpf.job_no_degree_mention, 
jpf.job_health_insurance, 
jpf.job_country, 
jpf.salary_rate, 
jpf.salary_year_avg, 
jpf.salary_hour_avg,

-- company dimension fields
cd.company_id, 
cd.name as company_name,
ARRAY_AGG(
    struct_pack(
        type := sd.type,
        name := sd.skills
    )
) as skills_and_types
 FROM 
    job_postings_fact As jpf
LEFT JOIN
    company_dim AS cd  
    on jpf.company_id = cd.company_id
LEFT JOIN
    skills_job_dim AS sjd
    on jpf.job_id = sjd.job_id
LEFT JOIN
    skills_dim AS sd 
    on  sjd.skill_id = sd.skill_id
GROUP BY ALL;

select 'Flat mart job postings' as table_name, count(*) AS records_count from flat_mart.job_postings;

select '===Flat Mart Sample===' as info;

select * from flat_mart.job_postings 
limit 10;