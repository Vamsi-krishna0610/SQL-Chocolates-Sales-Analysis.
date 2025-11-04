-- Subqueries
-- Find the sales where the Amount is greater than the average Amount of all sales

select *
from sales 
where Amount  > (select Avg(Amount) from sales);

-- List all products whose Price is higher than the average price of all products

select * from 
products
where Cost_per_box > (select avg(Cost_per_box) from products);

-- Find sales records where Boxes count is greater than the average boxes sold for that same GeoID

select s1.*
from sales s1 
where Boxes > (select avg(s2.Boxes)
                            from sales s2 
                            where s2.GeoID = s1.GeoID);

-- List all SPIDs (salespeople) whose total Amount is above the overall average sales amount

select SPID, Sum(Amount) as Total_Sales
from sales 
group by SPID
having  Sum(Amount) > 
(
   select Avg(Total_Sales) 
   from  (
   select Sum(Amount) as Total_Sales 
   from sales
   group by SPID
    ) as Sub
);

-- Find the names of salespeople who sold more boxes than the average boxes sold by everyone

select P.Salesperson, Sum(Boxes) as Total_boxes from 
People P join Sales S
on P.SPID = S.SPID
group by P.Salesperson
Having Sum(S.Boxes) > (select avg(BoxesCount) as Total_boxes from
                      (
                        select Sum(Boxes) as BoxesCount
                        from sales 
                        Group by SPID
                      ) as Sub
);






