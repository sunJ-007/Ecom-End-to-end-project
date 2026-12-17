select * from orders;
-- total orders
select count(*) as Total_orders from orders;
-- total sales
select sum(Net_Amount) as Total_Sales from orders;
-- top product
select sum(Net_Amount) as sales, Product from orders
group by Product
order by sales desc;
-- top cities
select City, sum(Net_Amount) as Sales from orders
group by City
order by Sales desc;
-- monthly sales
select Order_Month, sum(Net_Amount) as Sales
from orders
group by Order_Month
order by Sales desc;
-- Highest profit product
select Product, sum(Profit) as Total_Profit from orders
group by Product
order by Total_Profit desc;
-- payment mode distribution
select payment_mode, count(*) as Total_orders
from orders
group by payment_mode
order by Total_orders desc;

-- cancelled orders
select * from orders
where order_status = 'Cancelled';