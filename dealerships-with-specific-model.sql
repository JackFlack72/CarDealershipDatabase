use cardealershipdatabase;

# 5. Find all Dealerships that have a certain car type (i.e. Red Ford Mustang)
select *
from dealerships
join inventory on dealerships.dealership_id = inventory.dealership_id
join vehicles on inventory.VIN = vehicles.VIN
where vehicles.make = 'Corellian Eng.' and vehicles.model = 'CR90 Corvette';