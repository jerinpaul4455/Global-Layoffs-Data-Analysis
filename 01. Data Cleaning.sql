-- Data Cleaning

SELECT*FROM layoffs;

-- remove duplicates
-- standardize the data
-- null value or blank values
-- remove columns

CREATE table layoffs_stagings
like layoffs;

SELECT *FROM layoffs_stagings;

INSERT layoffs_stagings
select*from layoffs;

-- remove duplicates

SELECT *,
row_number() over(partition by company,industry,total_laid_off,percentage_laid_off,'date') as row_num
FROM layoffs_stagings;

with duplicates_cte as
(SELECT *,
row_number()over(
partition by 
company,location,industry,total_laid_off,percentage_laid_off,'date',stage, country, funds_raised_millions) as row_num
FROM layoffs_stagings
)
select*from duplicates_cte
WHERE row_num>1;

SELECT *FROM layoffs_stagings
where company='Oda';


with duplicates_cte as
(
SELECT *,
row_number()over(
partition by 
company,location,industry,total_laid_off,percentage_laid_off,'date',stage, country, funds_raised_millions) as row_num
FROM layoffs_stagings
)
DELETE from duplicates_cte
WHERE row_num>1;


CREATE TABLE `layoffs_stagings2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
   `row_num`int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SELECT *FROM layoffs_stagings2;


insert into layoffs_stagings2
SELECT *,
row_number()over(
partition by 
company,location,industry,total_laid_off,percentage_laid_off,'date',stage, country, funds_raised_millions) as row_num
FROM layoffs_stagings;

SELECT *FROM layoffs_stagings2
where row_num>1;

DELETE
FROM layoffs_stagings2
where row_num>1;

SELECT *FROM layoffs_stagings2;


-- standardize the data

select distinct trim(company)
from layoffs_stagings2;

select company, trim(company)
from layoffs_stagings2;

update layoffs_stagings2
set company = trim(company);


select distinct industry
from layoffs_stagings2;

select distinct industry
from layoffs_stagings2
order by 1;


select *from layoffs_stagings2
where industry like 'crypto%';

update layoffs_stagings2
set industry = 'crypto'
where industry like 'crypto%';

select distinct location
from layoffs_stagings2;

select distinct location
from layoffs_stagings2
order by 1;

select distinct country
from layoffs_stagings2;

select distinct country
from layoffs_stagings2
order by 1;

select *from layoffs_stagings2
where country like 'united states%';

select distinct country, trim(trailing '.' from country)
from layoffs_stagings2
order by 1;

update layoffs_stagings2
set country = trim(trailing '.' from country)
where country like 'united states%';


select `date`,
str_to_date(`date`,'%m/%d/%Y')
from layoffs_stagings2;

update layoffs_stagings2
set `date` = str_to_date(`date`,'%m/%d/%Y');

select `date`
from layoffs_stagings2;

alter table layoffs_stagings2
modify column `date` date;

select *
from layoffs_stagings2
where total_laid_off  is  null
and percentage_laid_off is null;

select distinct industry
from layoffs_stagings2;

select *
from layoffs_stagings2
where industry is null
or industry = '';

select *
from layoffs_stagings2
where company = 'airbnb';

select*
from layoffs_stagings2 t1
join layoffs_stagings2 t2
   on t1.company = t2.company 
   and t1.location = t2.location
where (t1.industry is null or t1.industry = '')
and t2. industry is not null ;

update layoffs_stagings2 t1
join layoffs_stagings2 t2
on t1.company = t2.company 
set t1.industry = t2.industry
where (t1.industry is null )
and t2. industry is not null ;

update layoffs_stagings2
set industry = null
where industry = '';

select*from layoffs_stagings2;

select *
from layoffs_stagings2
where total_laid_off  is  null
and percentage_laid_off is null;

delete
from layoffs_stagings2
where total_laid_off  is  null
and percentage_laid_off is null;

alter table layoffs_stagings2
drop column row_num;








