use cardealershipdatabase;

# 4. Find the dealership where a certain car is located, by VIN
select *
from dealerships
join inventory on dealerships.dealership_id = inventory.dealership_id
where VIN = 'AALC20201117AHSOK'