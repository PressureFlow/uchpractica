--create view vw_OrderInformation AS 
--select 
--o.order_id,
--c.last_name + N' ' + c.first_name as client_name,
--d.last_name + N' ' + d.first_name as designer_name,
--ls.style_name as landscape_status,
--os.status_name as order_status,
--o.order_date,
--o.development_time,
--o.order_cost
--from orders o 
--join Clients c on o.client_id = c.client_id
--join Designers d on o.designer_id = d.designer_id
--join Landscape_Styles ls on o.style_id = ls.style_id
--join Order_Status os on o.status_id = os.status_id;

--create view vw_PlantCatalog as 
--select 
--p.plant_id,
--p.plant_name as plant_name,
--s.seasonality_name as seosanality,
--p.stock_quantity
--from Plants p
--join Seasonality s on p.seasonality_id = s.seasonality_id

--create view vw_LandscapeStyles as 
--select 
--ls.style_id,
--ls.style_name as style_name,
--ls.description,
--cl.complexity_name,
--ls.development_time
--from Landscape_Styles ls
--join Complexity cl on ls.complexity_id = cl.complexity_id;

--select * from vw_OrderInformation;

--select * from vw_OrderInformation where Order_Status = N'Выполнен';

--select * from vw_PlantCatalog where price_per_seedling < 1000;

--select * from vw_PlantCatalog where stock_quantity = 0;

--select * from vw_LandscapeStyles where complexity_name = N'Высокая';