use cardealershipdatabase;

# 6. Get all sales information for a specific dealer for a specific date range
select *
from sales_contracts
join vehicles on sales_contracts.VIN = vehicles.VIN
join inventory on vehicles.VIN = inventory.VIN
where inventory.dealership_id = 2 and sales_contracts.sale_date = '0 BBY';