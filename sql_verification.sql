select 'cars' as dataset, count(*) as stored_rows, count(distinct source_key) as unique_rows from fde_250200200.cars
union all
select 'watches' as dataset, count(*) as stored_rows, count(distinct source_key) as unique_rows from fde_250200200.watches
union all
select 'televisions' as dataset, count(*) as stored_rows, count(distinct source_key) as unique_rows from fde_250200200.televisions
union all
select 'phones' as dataset, count(*) as stored_rows, count(distinct source_key) as unique_rows from fde_250200200.phones
union all
select 'movies' as dataset, count(*) as stored_rows, count(distinct source_key) as unique_rows from fde_250200200.movies;

select * from fde_250200200.cars order by source_key limit 3;
select * from fde_250200200.watches order by source_key limit 3;
select * from fde_250200200.televisions order by source_key limit 3;
select * from fde_250200200.phones order by source_key limit 3;
select * from fde_250200200.movies order by source_key limit 3;