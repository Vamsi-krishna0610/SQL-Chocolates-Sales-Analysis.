-- joins 
select * from sales;
select * from people;
select * from  products ;
select * from geo;

select s.SaleDate,s.amount,p.salesperson,s.SPID,p.SPID from 
sales s join people p on s.SPID = p.SPID ;

select s.SaleDate, s.Amount, pr.product, from 
sales s  left join products pr on s.PID = pr.PID ;

-- Multiple Table Join

select s.SaleDate, s.Amount, pr.product,p.Salesperson, p.Team from 
sales s  left join products pr on s.PID = pr.PID
 join people p on p.SPID = s.SPID ;

-- Delish Team 

select s.SaleDate, s.Amount, pr.product,p.Salesperson, p.Team from 
sales s  left join products pr on s.PID = pr.PID
 join people p on p.SPID = s.SPID 
 where Amount > 1000
 and Team = 'Delish' ;
 
 -- Geographical Shippment to ind,Nz
 
select s.SaleDate, s.Amount, pr.product,p.Salesperson, p.Team, g.Geo from 
sales s  left join products pr on s.PID = pr.PID
 join people p on p.SPID = s.SPID 
 join geo g on g.GeoID = s.GeoID
 where Amount > 1000
 and Team = 'Delish'
 and g.Geo in ('India','New Zeland')
 order by SaleDate;
 
 
