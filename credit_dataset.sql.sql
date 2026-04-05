select *
from german_credit_data;

create table german_staging
like german_credit_data;

insert into german_staging
select * 
from german_credit_data;

select * , 
row_number() over(partition by myunknowncolumn,age,sex,job,housing,`Saving accounts`,`Checking account`,`Credit amount`,duration,purpose
) as row_num
from german_staging;

With duplicate_cte as (select * , 
row_number() over(partition by myunknowncolumn,age,sex,job,housing,`Saving accounts`,`Checking account`,`Credit amount`,duration,purpose
) as row_num
from german_staging) 

Select *
from duplicate_cte
where row_num>1;

create table german_cleaned
as select * , 
row_number() over(partition by myunknowncolumn,age,sex,job,housing,`Saving accounts`,`Checking account`,`Credit amount`,duration,purpose
) as row_num
from german_staging;

delete from german_cleaned
where row_num > 1;

update german_cleaned
set `Saving accounts` =
CASE
	when `Saving accounts` is null or
	`Saving accounts` like '%NA%' THEN 'None'
    when `Saving accounts` like '%quite rich' then 'Very High'
    when `Saving accounts` like '%little%' then 'Low'
    when `Saving accounts` like '%rich%' then 'High'
    when `Saving accounts` like '%moderate%' then 'Normal'
    else `Saving accounts`
    end;

update german_cleaned
set `Checking account` = 
case 
when `Checking account` is null or
	`Checking account` like '%NA%' THEN 'None'
    when `Checking account` like '%little%' then 'Low'
    when `Checking account` like '%rich%' then 'High'
    when `Checking account` like '%moderate%' then 'Normal'
    else `Checking account`
end; 

with normalized_cte as (select * , Round(`Credit amount` / max(`credit amount`) over() ,2) as credit_amount_norm,
round(duration/max(duration) over() ,2) as duration_norm,
round(1-age/max(age) over() ,2 )as age_norm
from german_cleaned),

risk_cte as(
 select * , round((credit_amount_norm * 0.5 +
 duration_norm * 0.3 + 
 age_norm * 0.2) ,2 )as risk_score
 from normalized_cte)
 
 select *,
 case 
 when risk_score >= 0.6 then 'High Risk'
 else 'Low Risk'
 end as risk_category 
 from risk_cte;

 Create Table german_credit_final as
with normalized_cte as 
(select * , Round(`Credit amount` / max(`credit amount`) over() ,2) as credit_amount_norm,
round(duration/max(duration) over() ,2) as duration_norm,
round(1-age/max(age) over() ,2 )as age_norm
from german_cleaned),
risk_cte as 
(select * , round((credit_amount_norm * 0.5 +
 duration_norm * 0.3 + 
 age_norm * 0.2) ,2 )as risk_score
 from normalized_cte)
 SELECT *,
    CASE 
        WHEN risk_score >= 0.6 THEN 'High Risk'
        ELSE 'Low Risk'
    END AS risk_category
FROM risk_cte;

ALTER TABLE german_credit_final
ADD COLUMN duration_years FLOAT;
UPDATE german_credit_final
SET duration_years = ROUND(duration / 12, 1);

select risk_category, count(*) no_of_loan_takers
 from german_credit_final
 group by risk_category;
 
select risk_category, round(avg(`Credit amount`),2) as average_loan_amount
from german_credit_final
group by risk_category;

select risk_category, round(avg(duration_years),1) as avearge_loan_years
from german_credit_final
group by risk_category;

 
 ALTER TABLE german_credit_final
ADD COLUMN age_group VARCHAR(20);

UPDATE german_credit_final
SET age_group = CASE 
    WHEN age < 30 THEN 'Young'
    WHEN age < 50 THEN 'Middle'
    ELSE 'Senior'
END;

ALTER TABLE german_credit_final
ADD COLUMN loan_size VARCHAR(20);

UPDATE german_credit_final
SET loan_size = CASE 
    WHEN `Credit amount` > 5000 THEN 'Large'
    WHEN `Credit amount` > 2000 THEN 'Medium'
    ELSE 'Small'
END;

