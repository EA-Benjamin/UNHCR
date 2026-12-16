create database UNHCR;
use UNHCR;
show tables;

-- Importing the dataset
select count(*) as total_rows from unhcr_population_stats_official; -- 4364 rows

rename table unhcr_population_stats_official to unhcr_dataset; -- Renaming table

describe unhcr_dataset;

select * from unhcr_dataset;