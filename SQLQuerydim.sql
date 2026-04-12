use dim
select* from dim_customer
select* from dim_date
select* from dim_plan
alter table dim_customer alter column join_date date
exec sp_pkeys 'dim_customer'
exec sp_pkeys 'dim_date'
exec sp_pkeys 'dim_plan'
alter table dim_date
add constraint datee primary key (date);

SELECT date, COUNT(*) 
FROM dim_customer
GROUP BY date
HAVING COUNT(*) > 1;
exec sp_rename'dim_customer.join_date','date','column';
alter table dim_customer
add constraint date_1 foreign key (date)references dim_date(date);
alter table dim_customer
alter column plan_id int

alter table dim_customer
add constraint plane foreign key (plan_id) references dim_plan(plan_id);

select count(gender),gender,segment from dim_customer group by gender,segment order by gender
select count(gender),gender,device_type from dim_customer group by gender, device_type order by gender
select count(customer_id) , governorate,contract_type from dim_customer group by governorate,contract_type order by governorate

select count(plan_name)as plan1,plan_name,data_gb 
from dim_customer c,dim_plan p ,dim_date d
where c.plan_id=p.plan_id and c.date=d.date 
group by plan_name,data_gb
order by count(plan_name) desc;

select count(plan_name)as plan1,plan_name,data_gb 
from dim_customer c,dim_plan p ,dim_date d
where c.plan_id=p.plan_id and c.date=d.date and is_weekend=0
group by plan_name,data_gb
order by count(plan_name) desc;

select count(plan_name)as plan1,plan_name,data_gb 
from dim_customer c,dim_plan p ,dim_date d
where c.plan_id=p.plan_id and c.date=d.date and is_weekend=1
group by plan_name,data_gb
order by count(plan_name) desc;


select count(plan_name)as plan1,plan_name 
from dim_customer c,dim_plan p ,dim_date d
where c.plan_id=p.plan_id and c.date=d.date and year=2021
group by plan_name 
order by count(plan_name) desc;

select count(plan_name)as plan1,plan_name 
from dim_customer c,dim_plan p ,dim_date d
where c.plan_id=p.plan_id and c.date=d.date and year=2022
group by plan_name 
order by count(plan_name) desc;

select count(plan_name)as plan1,plan_name 
from dim_customer c,dim_plan p ,dim_date d
where c.plan_id=p.plan_id and c.date=d.date and year=2023
group by plan_name 
order by count(plan_name) desc;

select count(plan_name)as plan1,plan_name 
from dim_customer c,dim_plan p ,dim_date d
where c.plan_id=p.plan_id and c.date=d.date and year=2024
group by plan_name 
order by count(plan_name) desc;

select count(plan_name)as plan1,plan_name 
from dim_customer c,dim_plan p ,dim_date d
where c.plan_id=p.plan_id and c.date=d.date and year=2025
group by plan_name 
order by count(plan_name) desc;

select count(plan_name)as plan1,plan_name,governorate 
from dim_customer c,dim_plan p ,dim_date d
where c.plan_id=p.plan_id and c.date=d.date AND plan_name='Bundle_Standard'
group by plan_name,governorate
order by count(plan_name) desc;

select count(plan_name)as plan1,plan_name,sum(monthly_fee)as fee 
from dim_customer c,dim_plan p ,dim_date d
where c.plan_id=p.plan_id and c.date=d.date and year=2021
group by plan_name 
order by count(plan_name) desc;

select count(plan_name)as plan1,plan_name,sum(monthly_fee)as fee 
from dim_customer c,dim_plan p ,dim_date d
where c.plan_id=p.plan_id and c.date=d.date and year=2022
group by plan_name 
order by count(plan_name) desc;

select count(plan_name)as plan1,plan_name,sum(monthly_fee)as fee 
from dim_customer c,dim_plan p ,dim_date d
where c.plan_id=p.plan_id and c.date=d.date and year=2023
group by plan_name 
order by count(plan_name) desc;

select count(plan_name)as plan1,plan_name,sum(monthly_fee)as fee 
from dim_customer c,dim_plan p ,dim_date d
where c.plan_id=p.plan_id and c.date=d.date and year=2024
group by plan_name 
order by count(plan_name) desc;


select count(plan_name)as plan1,plan_name,sum(monthly_fee)as fee 
from dim_customer c,dim_plan p ,dim_date d
where c.plan_id=p.plan_id and c.date=d.date and year=2025
group by plan_name 
order by count(plan_name) desc;

select count(plan_name)as plan1,plan_name,sum(monthly_fee)as fee,segment 
from dim_customer c,dim_plan p ,dim_date d
where c.plan_id=p.plan_id and c.date=d.date and plan_name='Bundle_Standard'
group by plan_name,segment 
order by count(plan_name) desc;

select distinct segment from dim_customer

select AVG(monthly_fee)as avg_fee,segment
from dim_customer c,dim_plan p ,dim_date d
where c.plan_id=p.plan_id and c.date=d.date 
group by segment 
order by count(plan_name) desc;

select distinct age from dim_customer order by age desc

alter table dim_customer
alter column age_s varchar(50);

update dim_customer
set age_s=
case
     when age between 18and 30 then 'young'
     when age between 31 and 45then 'Middle-aged'
     when age>=46 then 'old'
     else 'unknow'
end;

select top 3 count(customer_id)as customer,age_s,plan_name
from dim_customer c,dim_plan p ,dim_date d
where c.plan_id=p.plan_id and c.date=d.date and age_s='young'
group by age_s,plan_name
order by count(plan_name) desc;

select top 3 count(customer_id)as customer,age_s,plan_name
from dim_customer c,dim_plan p ,dim_date d
where c.plan_id=p.plan_id and c.date=d.date and age_s='Middle-aged'
group by age_s,plan_name
order by count(plan_name) desc;

select top 3 count(customer_id)as customer,age_s,plan_name
from dim_customer c,dim_plan p ,dim_date d
where c.plan_id=p.plan_id and c.date=d.date and age_s='Old'
group by age_s,plan_name
order by count(plan_name) desc;

select top 5 count(customer_id)as customer,governorate,plan_name
from dim_customer c,dim_plan p ,dim_date d
where c.plan_id=p.plan_id and c.date=d.date 
group by governorate,plan_name
order by count(plan_name) desc;


select top 5 count(customer_id)as customer,governorate,city,plan_name
from dim_customer c,dim_plan p ,dim_date d
where c.plan_id=p.plan_id and c.date=d.date 
group by governorate,plan_name,city
order by count(plan_name) desc;


