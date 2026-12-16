create database UNHCR;
use UNHCR;
show tables;

-- Importing the dataset
select count(*) as total_rows from unhcr_population_stats_official; -- 4364 rows

rename table unhcr_population_stats_official to unhcr_dataset; -- Renaming table

describe unhcr_dataset;  -- Checking datatypes

select * from unhcr_dataset limit 50;

-- Checking for duplicates
select time_period,time_period_format,time_period_format_label,pop_type,pop_type_label,pop_type_O,
ref_area_region_unhcr,ref_area_region_unhcr_label,ref_area_adm0,ref_area_adm0_label,
ref_area_adm1,ref_area_adm1_label,ref_area_adm2,ref_area_adm2_label,ref_area_place,
ref_area_place_label,area_ori_region_unhcr,area_ori_region_unhcr_label,area_ori_adm0,
area_ori_adm0_label,sex,sex_label,age,age_label,urbanisation,urbanisation_label,
setting,setting_label,area_ori_adm1,area_ori_adm1_label,area_ori_adm2,area_ori_adm2_label,
area_ori_place,area_ori_place_label,nationality,nationality_label,disability,
disability_label,other_disag,other_disag_label,other_disag_O,unit_measure,
unit_measure_label,unit_mult,unit_mult_label,unit_comp,unit_comp_label,obs_value,
nature,nature_label,reporting_type,reporting_type_label,deviations,deviations_label,
obs_footnotes_public,_lastEditTime,annotations,area_ori_O,compiling_org,compiling_org_label,
data_series,data_series_label,data_source,data_source_label,date_coverage_end,date_coverage_start,
record_id,ref_area_O, count(*) as duplicates from unhcr_dataset
group by 
time_period,time_period_format,time_period_format_label,pop_type,pop_type_label,pop_type_O,
ref_area_region_unhcr,ref_area_region_unhcr_label,ref_area_adm0,ref_area_adm0_label,
ref_area_adm1,ref_area_adm1_label,ref_area_adm2,ref_area_adm2_label,ref_area_place,
ref_area_place_label,area_ori_region_unhcr,area_ori_region_unhcr_label,area_ori_adm0,
area_ori_adm0_label,sex,sex_label,age,age_label,urbanisation,urbanisation_label,
setting,setting_label,area_ori_adm1,area_ori_adm1_label,area_ori_adm2,area_ori_adm2_label,
area_ori_place,area_ori_place_label,nationality,nationality_label,disability,
disability_label,other_disag,other_disag_label,other_disag_O,unit_measure,
unit_measure_label,unit_mult,unit_mult_label,unit_comp,unit_comp_label,obs_value,
nature,nature_label,reporting_type,reporting_type_label,deviations,deviations_label,
obs_footnotes_public,_lastEditTime,annotations,area_ori_O,compiling_org,compiling_org_label,
data_series,data_series_label,data_source,data_source_label,date_coverage_end,date_coverage_start,
record_id,ref_area_O
having duplicates>1;   -- No duplicates

-- Now, we make a duplicate table and work with it
create table Unhcr_copy as (select * from unhcr_dataset);

select * from unhcr_copy limit 20;

-- Checking unique values per columns
select distinct pop_type from unhcr_copy;
select distinct pop_type_label from unhcr_copy;
select distinct pop_type_O from unhcr_copy;
select distinct ref_area_region_unhcr from unhcr_copy;
select distinct ref_area_region_unhcr_label from unhcr_copy;
select distinct ref_area_adm0 from unhcr_copy;
select distinct ref_area_adm0_label from unhcr_copy;
select distinct ref_area_adm1 from unhcr_copy;
select distinct ref_area_adm1_label from unhcr_copy;
select distinct ref_area_adm2 from unhcr_copy;
select distinct ref_area_adm2_label from unhcr_copy;
select distinct ref_area_place from unhcr_copy;
select distinct ref_area_place_label from unhcr_copy;
select distinct area_ori_region_unhcr from unhcr_copy;
select distinct area_ori_region_unhcr_label from unhcr_copy;
select distinct area_ori_adm0 from unhcr_copy;
select distinct area_ori_adm0_label from unhcr_copy;
select distinct sex from unhcr_copy;
select distinct sex_label from unhcr_copy;
select distinct age from unhcr_copy;
select distinct age_label from unhcr_copy;
select distinct urbanisation from unhcr_copy;
select distinct urbanisation_label from unhcr_copy;
select distinct setting from unhcr_copy;
select distinct setting_label from unhcr_copy;
select distinct area_ori_adm1 from unhcr_copy;
select distinct area_ori_adm1_label from unhcr_copy;
select distinct area_ori_adm2 from unhcr_copy;
select distinct area_ori_adm2_label from unhcr_copy;
select distinct area_ori_place from unhcr_copy;
select distinct area_ori_place_label from unhcr_copy;
select distinct nationality from unhcr_copy;
select distinct nationality_label from unhcr_copy;
select distinct disability from unhcr_copy;
select distinct disability_label from unhcr_copy;
select distinct other_disag from unhcr_copy;
select distinct other_disag_label from unhcr_copy;
select distinct other_disag_O from unhcr_copy;
select distinct unit_measure from unhcr_copy;
select distinct unit_measure_label from unhcr_copy;
select distinct unit_mult from unhcr_copy;
select distinct unit_mult_label from unhcr_copy;
select distinct unit_comp from unhcr_copy;
select distinct unit_comp_label from unhcr_copy;
select distinct obs_value from unhcr_copy;
select distinct nature from unhcr_copy;
select distinct nature_label from unhcr_copy;
select distinct reporting_type from unhcr_copy;
select distinct reporting_type_label from unhcr_copy;
select distinct deviations from unhcr_copy;
select distinct deviations_label from unhcr_copy;
select distinct obs_footnotes_public from unhcr_copy;
select distinct _lastEditTime from unhcr_copy;
select distinct annotations from unhcr_copy;
select distinct area_ori_O from unhcr_copy;
select distinct compiling_org from unhcr_copy;
select distinct compiling_org_label from unhcr_copy;
select distinct data_series from unhcr_copy;
select distinct data_series_label from unhcr_copy;
select distinct data_source from unhcr_copy;
select distinct data_source_label from unhcr_copy;
select distinct date_coverage_end from unhcr_copy;
select distinct date_coverage_start from unhcr_copy;
select distinct record_id from unhcr_copy;
select distinct ref_area_O from unhcr_copy;


/* Tasks
1. Columns to be dropped:
time period, time period format, time period format label, pop_type, pop_type_O,ref_area_region_unhcr,ref_area_adm0, ref_area_adm1, ref_area_adm1_label,
ref_area_adm2, ref_area_adm2_label, ref_area_place, ref_area_place_label, area_ori_region_unhcr, area_ori_adm0, sex, age, urbanisation, setting,
area_ori_adm1, area_ori_adm1_label, area_ori_adm2, area_ori_adm2_label, area_ori_place, area_ori_place_label, nationality, nationality_label,
disability, disability_label, other_disag, other_disag_label, other_disag_O, unit_measure, unit_measure_label, unit_mult, unit_mult_label, unit_comp,
unit_comp_label, nature, nature_label, reporting_type, reporting_type_label, deviations, obs_footnotes_public, _lastEditTime, annotations, area_ori_O,
compiling_org, data_series, data_series_label, data_source, ref_area_O 

2. Rename 'CÃ´te d''Ivoire' to Cote d voire, 'Netherlands (Kingdom of the)' to Netherlands, 'TÃ¼rkiye' to Turkiye,
'Serbia*' to serbia in the ref_area_adm0_label column

3. Replace 'Stateless/Unspecified' with unspecified and investigate Total in area_ori_region_unhcr_label column

4. Rename 'CÃ´te d''Ivoire' to cote d ivore, 'TÃ¼rkiye' to Turkiye, 'Serbia*' to serbia, 'Netherlands (Kingdom of the)' to Netherlands,
 Total to Unspecified, in area_ori_adm0_label
 
5. Address Total in sex_label column, Urbanisation_label column, setting_label column

6. Split age_label column with respect to “ for age */

-- Task1: Dropping unwanted column
alter table unhcr_copy drop column time_period, drop time_period_format,drop time_period_format_label,drop pop_type,drop pop_type_O,drop ref_area_region_unhcr,
drop ref_area_adm0,drop ref_area_adm1,drop ref_area_adm1_label,drop ref_area_adm2,drop ref_area_adm2_label,drop ref_area_place,drop ref_area_place_label, 
drop area_ori_region_unhcr,drop area_ori_adm0,drop sex,drop age,drop urbanisation,drop setting,drop area_ori_adm1,drop area_ori_adm1_label,drop area_ori_adm2,
drop area_ori_adm2_label,drop area_ori_place,drop area_ori_place_label,drop nationality,drop nationality_label,drop disability,drop disability_label,drop other_disag,
drop other_disag_label,drop other_disag_O,drop unit_measure,drop unit_measure_label,drop unit_mult,drop unit_mult_label,drop unit_comp,
drop unit_comp_label,drop nature,drop nature_label,drop reporting_type,drop reporting_type_label,drop deviations,drop obs_footnotes_public,drop _lastEditTime,
drop annotations,drop area_ori_O,drop compiling_org,drop data_series,drop data_series_label,drop data_source,drop ref_area_O; 

select * from unhcr_copy limit 10;

-- I want to quickly restructure the positions of the columns
alter table unhcr_copy modify column record_id text first, 
modify column date_coverage_start date after record_id,
modify column date_coverage_end date after date_coverage_start;

describe unhcr_copy;
select * from unhcr_copy limit 100;

-- Task2: Working on the ref_area_adm0_label column
select distinct ref_area_adm0_label from unhcr_copy;

set sql_safe_updates = 0;
start transaction;
update unhcr_copy set ref_area_adm0_label = case ref_area_adm0_label
											when 'CÃ´te d''Ivoire' then 'Cote d''Ivore'
                                            when 'Netherlands (Kingdom of the)' then 'Netherlands'
                                            when 'TÃ¼rkiye' then 'Turkiye'
                                            when 'Serbia*' then 'Serbia'
                                            else ref_area_adm0_label
                                            end;
commit;

-- Task3: Working on area_ori_region_unhcr_label column
select distinct area_ori_region_unhcr_label from unhcr_copy;
select * from unhcr_copy where pop_type_label like '%IDP%' ;

/* Quick note, when the pop type label states IDP, then it means the area_ori_region_unhcr_label=ref_area_region_unhcr_label
    and area_ori_adm0_label=ref_area_adm0_label*/
set sql_safe_updates = 0;
start transaction;
update unhcr_copy set area_ori_region_unhcr_label = ref_area_region_unhcr_label where pop_type_label like '%IDP%'; 

start transaction;
update unhcr_copy set area_ori_region_unhcr_label = 'Unspecified' where area_ori_region_unhcr_label = 'Total'; 

start transaction;
update unhcr_copy set area_ori_region_unhcr_label = 'Unspecified' where area_ori_region_unhcr_label = 'Stateless/Unspecified';
commit;

select * from unhcr_copy limit 100;

-- Task4: Working on the area_ori_adm0_label column
select distinct area_ori_adm0_label from unhcr_copy;

start transaction;
update unhcr_copy set area_ori_adm0_label = case area_ori_adm0_label
											when 'Netherlands (Kingdom of the)' then 'Netherlands'
                                            when 'Serbia*' then 'Serbia'
                                            when 'TÃ¼rkiye' then 'Turkiye'
                                            when 'CÃ´te d''Ivoire' then 'Cote d''Ivore'
                                            else area_ori_adm0_label
                                            end;
                                            
select * from unhcr_copy where area_ori_adm0_label in ('Netherlands (Kingdom of the)','Serbia*','TÃ¼rkiye','CÃ´te d''Ivoire'); -- No more errors
select distinct area_ori_adm0_label from unhcr_copy;
commit;

select * from unhcr_copy where area_ori_adm0_label = 'Total';  
-- We have to make area_ori_adm0_label=ref_area_adm0_label where pop_type_label like IDP and isTotal 

start transaction;
update unhcr_copy set area_ori_adm0_label = ref_area_adm0_label where pop_type_label like '%IDP%' and area_ori_adm0_label = 'Total';

select * from unhcr_copy where area_ori_adm0_label = 'Total'; -- Now we make the last total to be Unspecified since it falls under Naturalized refugees

start transaction;
update unhcr_copy set area_ori_adm0_label = 'Unspecified' where pop_type_label = 'Naturalized refugees' and area_ori_adm0_label = 'Total';
commit;

-- Task5: Working on the sex_label column, Urbanisation_label column, setting_label column
-- Sex label column first
select * from unhcr_copy limit 100;
select distinct sex_label from unhcr_copy;
select count(*) from unhcr_copy where sex_label='Total'; -- 18

start transaction;
update unhcr_copy set sex_label = 'Unspecified' where sex_label='Total';
commit;

-- Urbanisation_label column
select distinct Urbanisation_label from unhcr_copy;
select count(*) from unhcr_copy where Urbanisation_label='Total'; -- 19

start transaction;
update unhcr_copy set Urbanisation_label = 'Unspecified' where Urbanisation_label='Total';
commit;

-- setting_label column
select distinct setting_label from unhcr_copy;
select count(*) from unhcr_copy where setting_label='Total'; -- 24

start transaction;
update unhcr_copy set setting_label = 'Unspecified' where setting_label='Total';
commit;

select * from unhcr_copy limit 200;

-- Task6: Working on the age column
-- First I create a new column for the splitting
alter table unhcr_copy add column age text after age_label;
select * from unhcr_copy limit 50;

select age_label, replace(age_label,'â€“',' - ') as age from unhcr_copy;

start transaction;
update unhcr_copy set age = replace(age_label,'â€“',' - ');
select * from unhcr_copy limit 50;
select distinct age from unhcr_copy;  -- Now there's a total that needs to be addressed as well

select * from unhcr_copy where age='Total';  -- Now we convert to unspecified
start transaction;
update unhcr_copy set age = 'Unspecified ' where age='Total';  -- I used the Unspecified from the column itself because there is a space. Trim afterwards

select distinct age from unhcr_copy;
commit;

select * from unhcr_copy limit 50;

-- Dropping unwanted columns
alter table unhcr_copy drop column age_label, drop column deviations_label, drop column compiling_org_label;
select * from unhcr_copy limit 50;

-- Trimming all columns for space
start transaction;
update unhcr_copy set pop_type_label = trim(pop_type_label);
update unhcr_copy set ref_area_region_unhcr_label = trim(ref_area_region_unhcr_label);
update unhcr_copy set ref_area_adm0_label = trim(ref_area_adm0_label);
update unhcr_copy set area_ori_region_unhcr_label = trim(area_ori_region_unhcr_label);
update unhcr_copy set area_ori_adm0_label = trim(area_ori_adm0_label);
update unhcr_copy set sex_label = trim(sex_label);
update unhcr_copy set age = trim(age);
update unhcr_copy set urbanisation_label = trim(urbanisation_label);
update unhcr_copy set setting_label = trim(setting_label);
update unhcr_copy set data_source_label = trim(data_source_label);
commit;