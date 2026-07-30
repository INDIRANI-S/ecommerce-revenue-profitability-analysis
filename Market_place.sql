--products_v2 table

select * from products_v2;

select * from products_v2
where cost_price <=0
  or cost_price >mrp;

delete from products_v2
where cost_price <=0
   or cost_price >mrp;
   
set sql_safe_updates = 0;

delete from discounts_v2
where order_id in (
  select order_id
  from orders_v2
  where product_id in (
      select product_id
      from products_v2
      where cost_price <=0
        or cost_price >mrp
	)
);

delete from returns_v2
where order_id in (
  select order_id
  from orders_v2
  where product_id in (
      select product_id
      from products_v2
      where cost_price <=0
        or cost_price >mrp
	)
);

delete from logistics_costs_v2
where order_id in (
  select order_id
  from orders_v2
  where product_id in (
      select product_id
      from products_v2
      where cost_price <=0
        or cost_price >mrp
	)
);

delete from orders_v2
  where product_id in (
      select product_id
      from products_v2
      where cost_price <=0
        or cost_price >mrp
);

delete from products_v2
where cost_price <=0
  or cost_price >mrp;
  

select count(*)
from products_v2
where cost_price <=0
  or cost_price >mrp;
  
  select product_id, category
  from products_v2
  where category is null;
  
  select product_id, weight_kg
  from products_v2
  where weight_kg is null
   or weight_kg <=0;
   
   select * from products_v2;
   
   select product_id, brand 
   from products_v2
   where brand = '';
   
   update products_v2
   set brand ='UNKNOWN'
   where brand ='';
   
   select * from products_v2;
   
   update products_v2
   set brand = 'UNKNOWN'
   where brand = 'UNKOWN';
   
   update products_v2
   set category ='UNKNOWN'
   where category ='';
   
   
   --payment_fees_v2 table
   select * from payment_fees_v2;
   
   
   --returns_v2 table
   select * from returns_v2;
   
   select order_id, return_reason
   from returns_v2
   where return_reason = '';
   
   update returns_v2
   set return_reason ='UNKNOWN'
   where return_reason =''
   and order_id is not null;

     update returns_v2
   set refund_mode ='UNKNOWN'
   where refund_mode =''
   and order_id is not null;
   
       update returns_v2
   set refund_status ='pending'
   where refund_status =''
   and order_id is not null;

          update returns_v2
   set customer_fault_flag ='N'
   where customer_fault_flag =''
   and order_id is not null;
   
   --discounts_v2 table
   select * from discounts_v2;
   
   
            update discounts_v2
   set discount_type ='UNKNOWN'
   where discount_type =''
   and order_id is not null;
   
               update discounts_v2
   set coupon_code ='UNKNOWN'
   where coupon_code =''
   and order_id is not null;
   
               update discounts_v2
   set is_stackable ='N'
   where is_stackable =''
   and order_id is not null;
   
   
--logistics_costs_v2 table
select *  from logistics_costs_v2;


               update logistics_costs_v2
   set delivery_status ='UNKNOWN'
   where delivery_status =''
   and order_id is not null;
   
--orders_v2 table
select * from orders_v2;

               update orders_v2
   set order_status ='UNKNOWN'
   where order_status =''
   and order_id >0;
   
                 update orders_v2
   set order_channel ='UNKNOWN'
   where order_channel =''
   and order_id >0;
