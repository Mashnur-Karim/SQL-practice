SELECT * FROM sakila.expo_products;

insert into sakila.expo_products values (1, "Iphone","Electronics", 8264.23, 5648.52);
insert into sakila.expo_products values (2,	"Pen","Stationeries", 8536.12, 5124.55);
insert into sakila.expo_products values (3,	"Dell_Laptop","Electronics", 9011.65, 5234.65);
insert into sakila.expo_products values (4,	"Book",	"Carry On", 8124.99, 5378.95);
insert into sakila.expo_products values (5,	"Mouse","Electronics", 8238.68, 5467.89);
insert into sakila.expo_products values (6,	"Pages","Carry On", 8437.12, 5591.21);
insert into sakila.expo_products values (7,	"Bag","Carry On",  8812.21, 5728.37);
insert into sakila.expo_products values (8,	 "Speaker","Electronics", 8790.55, 5892.22);
insert into sakila.expo_products values (9,	"Eraser","Stationeries", 8634.92, 6875.07);
insert into sakila.expo_products values (10,"Pencil","Stationeries", 9000.26, 6969.69);

alter table sakila.expo_products
add Profit decimal(6,2);

update sakila.expo_products
set Profit= round(Sales-Expense,2);

alter table sakila.expo_products
add ESOP float after Sales;

update sakila.expo_products
set ESOP = round(5/100*Profit,3);

select Type, sum(Profit) as "Total Profit By Type"
from sakila.expo_products
group by Type
order by "Total Profit By Type" ;
