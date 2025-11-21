drop database if exists cardealershipdatabase;
create database cardealershipdatabase;

use cardealershipdatabase;

drop table if exists dealerships;
drop table if exists vehicles;
drop table if exists inventory;
drop table if exists sales_contracts;

create table dealerships (
dealership_id int primary key auto_increment, 
name varchar(45) not null, 
address varchar(80), 
phone varchar(12)
);

create table vehicles (
VIN varchar(18) primary key, 
make varchar(30), 
model varchar(30), 
year varchar(10), 
color varchar(20), 
price decimal(10, 2), 
SOLD tinyint(1)
);

create table inventory (
dealership_id int, 
VIN varchar(18), 
primary key (dealership_id, VIN), 
foreign key (dealership_id) references dealerships(dealership_id), 
foreign key (VIN) references vehicles(VIN)
);

create table sales_contracts (
id int primary key auto_increment, 
VIN varchar(18) not null, 
sale_date varchar(10), 
customer_name varchar(50), 
foreign key (VIN) references vehicles(VIN)
);

-- Populate Star Wars themed dealerships (Planets/Factions)
insert into dealerships (name, address, phone) 
values('Coruscant Hyperdrive Emporium', 'Level 500, Galactic City', '800-JDI-4404'),
	  ('Mos Eisley Speeder & Parts', 'Docking Bay 94, Tatooine', '800-SND-0001'), 
	  ('Alderaan Royal Fleet Sales', 'Senate District, Alderaan', '800-ALD-0000'), 
	  ('Kessel Run Certified Pre-Owned', 'Spice Sector, Kessel', '800-KSS-1212'),
	  ('The Black Market Annex', 'Sector B, Nar Shaddaa', '800-ILL-001'),
	  ('Mon Calamari Shipyards', 'Deep Orbit, Mon Cala', '800-MON-555'),
	  ('The First Order Motor Pool', 'Star Destroyer Hangar 7', '800-KIL-666'),
	  ('Ewok Vehicle Rentals', 'Village Tree, Endor Moon', '800-YUB-NUB7'), 
	  ('Hoth Repair & Towing', 'Echo Base Hangar', '800-CLD-9000'),
      ('Mandalore Defense Depot', 'Orbital Platform 4', '800-THS-WAY'),
      ('Outer Rim Salvage Co.', 'Junk Pit, Jakku', '800-RIM-0001'),
      ('Geonosis Droid Factory', 'Hive Prime', '800-BUG-101');

-- Populate Star Wars themed vehicles (Starships)
insert into vehicles (VIN, make, model, year, color, price, SOLD) 
values('MFALC19770525HFLX', 'Corellian Eng.', 'Millennium Falcon', '10BBY', 'Heavily Modified', 250000.00, 1),
	  ('CR90C20050519PRCS', 'Corellian Eng.', 'CR90 Corvette', '20BBY', 'White', 300000.00, 0),
	  ('AALC20201117AHSOK', 'Kuati Drives', 'Ahsoka T-6 Shuttle', '9 ABY', 'Blue/White', 75000.00, 0),
  	  ('SWEEPY19991208R2D2', 'Astromech', 'R2-series Droid', '32 BBY', 'Blue/White', 5000.00, 1), 
	  ('T65XW20241011RED5', 'Incom Corp', 'T-65B X-wing', '0 ABY', 'Red/Gray', 140000.00, 0),
	  ('VENA20020516CLONW', 'Kuati Drives', 'Venator-Class Star Destroyer', '22 BBY', 'Red/Gray', 5000000.00, 0),
	  ('ATST19830525WALKR', 'Kuat Drive Yd', 'AT-ST Walker', '3 ABY', 'Gray', 75000.00, 0),
	  ('STARF19800521BOBA', 'Kuat Systems', 'Firespray-31 (Slave I)', '3 BBY', 'Green/Red', 200000.00, 0),
	  ('PODR19990519ANAKN', 'Custom Built', 'Anakin''s Podracer', '32 BBY', 'Yellow/Gray', 15000.00, 0), 
      ('TIEFI19770525LORDV', 'Sienar Fleet Sys', 'TIE Fighter', '0 BBY', 'Gray/Black', 85000.00, 0),
      ('SLAYR20201030MANDL', 'Kuat Systems', 'Razor Crest', '9 ABY', 'Beskar/Silver', 180000.00, 1),
      ('TRNSP19990519FEDER', 'Trade Fed', 'MTT (Multi-Troop Trans.)', '32 BBY', 'Yellow/Tan', 95000.00, 0),
      ('LANDS19770525LUKE', 'SoroSuub', 'X-34 Landspeeder', '0 BBY', 'White/Rust', 12000.00, 1), 
      ('SLKST20050519OBI', 'Slayn & Korpil', 'Jedi Starfighter (Eta-2)', '19 BBY', 'Yellow/White', 110000.00, 0),
      ('STARD19800521EXECU', 'Kuat Drive Yd', 'Super Star Destroyer', '3 ABY', 'Gray', 9999999.00, 0),
      ('MILLF20151218RES', 'Corellian Eng.', 'Resistance Transport', '34 ABY', 'White', 150000.00, 0);
      
-- Populate inventory
insert into inventory (dealership_id, VIN) 
values(4, 'AALC20201117AHSOK'),
      (1, 'MFALC19770525HFLX'),
      (5, 'STARF19800521BOBA'),
      (6, 'T65XW20241011RED5'),
      (6, 'VENA20020516CLONW'),
      (7, 'ATST19830525WALKR'),
      (8, 'PODR19990519ANAKN'),
      (5, 'SWEEPY19991208R2D2'),
      (7, 'TIEFI19770525LORDV'),
      (11, 'SLAYR20201030MANDL'),
      (12, 'TRNSP19990519FEDER'),
      (2, 'LANDS19770525LUKE'),  
      (9, 'SLKST20050519OBI'),    
      (1, 'STARD19800521EXECU'),   
      (10, 'CR90C20050519PRCS'),   
      (3, 'MILLF20151218RES');

-- Populate sales_contracts
insert into sales_contracts (VIN, sale_date, customer_name)
values('MFALC19770525HFLX', '0 BBY', 'Han Solo & Chewbacca'),
      ('SLAYR20201030MANDL', '9 ABY', 'Din Djarin'),
      ('LANDS19770525LUKE', '0 BBY', 'Luke Skywalker');
