-- Print details of shipments (sales) where amounts are > 2,000 and boxes are <100?

select * from sales 
where Amount > 2000 and boxes < 100;

-- How many shipments (sales) each of the sales persons had in the month of January 2022?

select p.Salesperson, year(s.saledate) as Jan_2022, s.Amount
from sales s left join people p on p.SPID = s.SPID
where  year(s.saledate) = '2022-01-01';

-- Which product sells more boxes? Milk Bars or Eclairs?

select pr.Product, sum(s.Boxes) as total_Boxes
from sales s left join products pr on s.PID = pr.PID 
where pr.product in ('Milk Bars', 'Eclairs')
group by pr.Product;

-- Which product sold more boxes in the first 7 days of February 2022? Milk Bars or Eclairs?

select pr.product, sum(boxes) as 'Total_Boxes'
from sales s
join products pr on s.pid = pr.pid
where pr.Product in ('Milk Bars', 'Eclairs')
and s.SaleDate between '2022-02-01' and '2022-02-07'
group by pr.product;

-- Which shipments had under 100 customers & under 100 boxes? Did any of them occur on Wednesday?

select SPID,GeoID,SaleDate,Amount,Customers,Boxes, weekday(SaleDate) as WEd_Sip
from sales 
where  Customers < 100 and Boxes <100
and weekday(SaleDate) = 3 
group by SPID,GeoID,SaleDate,Amount,Customers,Boxes,WEd_Sip
order by SPID;

-- Which shipments had under 100 customers & under 100 boxes? Did any of them occur on Wednesday?

select *,
case when weekday(saledate)=2 then 'Wednesday Shipment'
else ''
end as W_Shipment
from sales
where customers < 100 and boxes < 100;

-- What are the names of salespersons who had at least one shipment (sale) in the first 7 days of January 2022?

select p.Salesperson, s.boxes  
from sales s  left join people p on p.SPID = s.SPID
where weekday(s.SaleDate) between '2022-01-01' and '2022-01-07'
group by p.Salesperson, s.boxes 
having s.boxes  >= 1 ;


