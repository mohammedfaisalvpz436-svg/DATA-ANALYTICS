create database bba;
use bba;
select * from private_data;
describe private_data;
select * from private_data order by ranks asc limit 5;
select * from private_data order by ranks Desc limit 5;
select count(*)-count(distinct name_of_the_student,
university,
program_name,
specialisation,
semester,
domain,
general_management_score,
domain_specific_score,
total_score,
ranks,
percentile) as duplicates from private_data;
select 
sum(name_of_the_student is null or name_of_the_student = '') as missing_name,
sum(university is null or university ='') as missing_university,
sum(program_name is null or program_name ='') as missing_program_name,
sum(specialisation is null or specialisation ='') as missing_specialisation,
sum(semester is null or semester ='') as missing_semester,
sum(domain is null or domain ='') as missing_domain,
sum(general_management_score is null or general_management_score ='') as missing_general,
sum(domain_specific_score is null or domain_specific_score='') as missing_domain,
sum(total_score is null or total_score='') as missing_total,
sum(ranks is null or ranks='') as missing_rank,
sum(percentile is null or percentile='') as missing_percentile
from private_data;
select distinct program_name
from private_data;
select distinct university
from private_data;
SELECT name_of_the_student AS original_name,
 TRIM(name_of_the_student) AS trim_result,
 LTRIM(name_of_the_student) AS ltrim_result,
 RTRIM(name_of_the_student) AS rtrim_result
FROM private_data;
select specialisation,
replace(specialisation,'International Business','IB')
as specialisation_change
from private_data;
SELECT name_of_the_student,university,program_name,specialisation,semester,domain,general_management_score, domain_specific_score,total_score,ranks,percentile, COUNT(*) AS occurrences
FROM private_data;
GROUP BY name_of_the_student,university,program_name,specialisation,semester,domain,general_management_score_(out of50), domain_specific_score,total_score,ranks,percentile having count(*) > 1;
SELECT COUNT(*) AS total_students 
FROM private_data;
SELECT COUNT(DISTINCT university) AS total_universities 
FROM private_data;
SELECT university, COUNT(*) AS student_count 
FROM private_data
GROUP BY university ORDER BY student_count DESC;
SELECT program_name, COUNT(*) AS count 
FROM private_data 
GROUP BY program_name ORDER BY count DESC;
SELECT semester, COUNT(*) AS count 
FROM private_data 
GROUP BY semester ORDER BY count DESC;
SELECT specialisation, COUNT(*) AS count 
FROM private_data
GROUP BY specialisation ORDER BY count DESC limit 5;
SELECT domain, COUNT(*) AS count, ROUND(AVG(total_score), 2) AS avg_score 
FROM private_data GROUP BY domain ORDER BY avg_score DESC;
SELECT COUNT(*) AS under_perfoming_students
FROM private_data WHERE total_score < 30;
SELECT name_of_the_student, university, program_name, total_score, ranks FROM private_data ORDER BY total_score ASC LIMIT 1;
SELECT name_of_the_student, university, program_name, total_score, ranks FROM private_data ORDER BY total_score desc LIMIT 1;
SELECT university, COUNT(*) AS elite_count 
FROM private_data WHERE total_score >= 95 GROUP BY university ORDER BY elite_count DESC;
SELECT program_name, ROUND(AVG(total_score), 2) AS avg_score 
FROM private_data GROUP BY program_name ORDER BY avg_score DESC;
SELECT domain, COUNT(*) AS count, ROUND(AVG(total_score), 2) AS avg_score 
FROM private_data GROUP BY domain ORDER BY avg_score DESC;
SELECT SUM(CASE WHEN general_management_score  = 50 THEN 1 ELSE 0 END) AS perfect_gen, 
SUM(CASE WHEN domain_specific_score = 50 THEN 1 ELSE 0 END) AS perfect_domain FROM private_data;