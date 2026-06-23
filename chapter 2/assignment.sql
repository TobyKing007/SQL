USE cape_codd;
SELECT SKU, SKU_Description
FROM INVENTORY;

SELECT SKU_Description, SKU
FROM INVENTORY;

SELECT WarehouseID
FROM INVENTORY;

SELECT distinct WarehouseID
FROM INVENTORY;

Select WarehouseID, SKU, SKU_Description, QuantityOnHand, QuantityOnOrder
from INVENTORY;

select * From INVENTORY;

select QuantityOnHand 
from INVENTORY;

select SKU, SKU_Description
from INVENTORY
where QuantityOnHand = 0;

select SKU, SKU_Description,WarehouseID
from INVENTORY
where QuantityOnHand =0
order by WarehouseID;

select SKU, SKU_Description, WarehouseID 
from INVENTORY 
where QuantityOnHand > 0 
order by WarehouseID desc, 
SKU asc;
 
select SKU, SKU_Description, WarehouseID 
from INVENTORY 
where QuantityOnHand = 0 
and QuantityOnOrder > 0 
order by WarehouseID desc, 
SKU asc;

select SKU, SKU_Description,WarehouseID 
from INVENTORY
where QuantityOnHand =0 
or QuantityOnOrder =0
order by WarehouseID desc, SKU asc;

select SKU, SKU_Description, WareHouseID
from INVENTORY
where QuantityOnHand >1 
and QuantityOnHand < 10;

select SKU, SKU_Description, WarehouseID
from INVENTORY
where QuantityOnHand between 1 and 10;

select SKU, SKU_Description, WarehouseID
from INVENTORY
where QuantityOnHand
between 2 and 9;


select distinct SKU,SKU_Description 
from INVENTORY
where SKU_Description
like "Half-Dome%";

select distinct SKU,SKU_Description 
from INVENTORY
where SKU_Description
like "%Climb%";


select distinct SKU,SKU_Description 
from INVENTORY
where SKU_Description
like "__d%"