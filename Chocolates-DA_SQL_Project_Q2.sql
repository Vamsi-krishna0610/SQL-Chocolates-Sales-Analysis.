select g.Geo, sum(s.amount) as Total_income, Avg (s.Amount) as Average, sum(s.Boxes) as Total_boxes
from sales s join  geo g on s.geoID = g.geoID
group by g.Geo ;

-- 

select s. SaleDate, s. Amount, pr. Category, p. Team, g.Region, 
sum(s.Amount) as Total_sales, Avg (s.Amount) as Average_sales
from sales s join  people p on s.SPID = p.SPID
join products pr on pr. PID = s. PID
join geo g on  g.GeoID = s. GeoID
where p. Team != ' ' 
group by s. SaleDate, s. Amount, pr. Category, p. Team, g.Region 
having Amount< 500;

-- Top 10 selling Products by Revenue

select pr. product, sum(s.Amount) as Total_Amount 
from sales s  join products pr on pr.PID = s. PID
group by pr. Product
order by Total_Amount desc
Limit 10 ;
