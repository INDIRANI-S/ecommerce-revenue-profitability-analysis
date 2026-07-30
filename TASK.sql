--task1
select
  sum(o.selling_price) as total_sales_revenue,
  sum(p.cost_price) as total_cost,
  sum(o.selling_price - p.cost_price) as total_profit
from orders_v2 o
join products_v2 p
on o.product_id = p.product_id;


--task2
select
   p.category,
   sum(o.selling_price) as total_sales,
   sum(p.cost_price) as total_cost,
   sum(o.selling_price - p.cost_price) as total_profit
from orders_v2 o
join products_v2 p
on o.product_id = p.product_id
group by p.category;

--task3
select
   p.category,
   sum(o.selling_price) as total_sales,
   sum(p.cost_price) as total_cost,
   sum(o.selling_price - p.cost_price) as total_profit
from orders_v2 o
join products_v2 p
on o.product_id = p.product_id
group by p.category
having sum(o.selling_price - p.cost_price) <0;

--task4
select
    count(distinct order_id) as orders_with_discount,
    sum(discount_amount) as total_discount_amount
from discounts_v2
where discount_amount >0;

--task5
select
     payment_method,
     sum(selling_price) as total_sales
from orders_v2
group by payment_method;

--task6
select
   case
     when d.discount_amount >0 then 'Discounted orders'
     else 'Non-Discounted orders'
	end as order_type,
	
    avg(o.selling_price - p.cost_price) as avg_profit_per_order
from orders_v2 o
join products_v2 p
on o.product_id = p.product_id

left join discounts_v2 d
on o.order_id = d.order_id
group by order_type;

--task7
select
   sum(o.selling_price) as revenue_loss_due_to_returns,
   sum(o.selling_price - p.cost_price) as profit_loss_due_to_returns
from orders_v2 o
join products_v2 p
on o.product_id = p.product_id

join returns_v2 r
on o.order_id = r.order_id
where r.return_flag ='y';

describe orders_v2;

--task8
select
   r.return_reason,
   count(*) as total_returns
from returns_v2 r
join orders_v2 o
    on r.order_id = o.order_id
group by r.return_reason
order by total_returns desc;

--task9
select
  p.category,
  count(o.order_id) as affected_orders
from orders_v2 o

join products_v2 p
on o.product_id = p.product_id

join logistics_costs_v2 l
on o.order_id = l.order_id
where (l.shipping_cost + l.reverse_shipping_cost) > 0.20 * o.selling_price

group by p.category
order by affected_orders desc;

--task10
select
   pr.payment_method,
   sum(o.selling_price) as total_sales,
   sum(p.cost_price) as total_cost,
   sum(o.selling_price - p.cost_price) as net_profit
from orders_v2 o

join payment_fees_v2 pr
on o.payment_method = pr.payment_method

join products_v2 p
on o.product_id = p.product_id

group by pr.payment_method
order by net_profit desc;

--task11
select
   sum(d.discount_amount) as total_discount_loss,
   sum(l.shipping_cost + l.reverse_shipping_cost) as total_logistics_loss,
   sum((o.selling_price * p.fee_percentage)/100) as total_payment_fee_loss,
   sum(o.selling_price) as return_revenue_loss,
   (   sum(d.discount_amount) 
   +sum(l.shipping_cost + l.reverse_shipping_cost) 
   +sum((o.selling_price * p.fee_percentage)/100) 
   +sum(o.selling_price) 
   ) as total_value_lost
from orders_v2 o

join discounts_v2 d
on o.order_id = d.order_id

join logistics_costs_v2 l
on o.order_id = l.order_id

join payment_fees_v2 p
on o.payment_method = p.payment_method

join returns_v2 r
on o.order_id = r.order_id
where r.return_flag ='y';

--task12
select
   p.category,
   sum(o.selling_price - p.cost_price) as net_profit,
   rank() over(
        order by sum(o.selling_price - p.cost_price) desc
        ) as profit_rank
from orders_v2 o

join products_v2 p
on o.product_id = p.product_id
 group by p.category;
 
--task13
select
   p.category,
   STDDEV(
      (o.selling_price - p.cost_price)/o.selling_price) as profit_margin_variation
from orders_v2 o

join products_v2 p
on o.product_id = p.product_id

group by p.category
order by profit_margin_variation desc;

--task14
select
    o.customer_id,
    count(r.order_id)*100 / count(o.order_id) as customer_return_rate
from orders_v2 o

left join returns_v2 r
on o.order_id = r.order_id
and r.return_flag ='y'

group by o.customer_id
having customer_return_rate >
(select
     count(case when return_flag ='y' then 1 end)*100 / count(*)
from returns_v2)
order by customer_return_rate desc
limit 10;

--task15
select
   sum(o.selling_price) as total_sales,
   sum(o.selling_price - pr.cost_price) as total_profit,
   sum(d.discount_amount) as total_discounts,
   sum(case
         when r.return_flag='y'
         then o.selling_price
         else 0
		end) as total_return_loss,
	sum(l.shipping_cost + l.reverse_shipping_cost) as total_logistics_cost,
    sum((o.selling_price * p.fee_percentage) / 100) as total_payment_fees
from orders_v2 o

join products_v2 pr
on o.product_id = pr.product_id

join discounts_v2 d
on o.order_id = d.order_id

join logistics_costs_v2 l
on o.order_id = l.order_id

join payment_fees_v2 p
on o.payment_method = p.payment_method

left join returns_v2 r
on o.order_id = r.order_id;