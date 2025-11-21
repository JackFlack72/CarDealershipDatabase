use cardealershipdatabase;

# 2. Find all vehicles for a specific dealership
select *
from inventory
join vehicles on inventory.VIN = vehicles.VIN;