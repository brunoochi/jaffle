/*
Some customer names have duplicates. 
Are these genuine different customer? Or a data error?
*/

SELECT 
	string_field_1 as cust_name, 
	string_field_0 as cust_id 
FROM raw_jaffle_shop.raw_customers
WHERE string_field_1 in (
	'Ashley Ross',
	'Sarah Smith',
	'Katherine Martinez',
	'Jennifer Manning'
	)
	
--------

/* Some rows have wrong tax_paid... */
	
SELECT 
	orders.*,
	stores.name,
	stores.tax_rate,
	orders.subtotal * stores.tax_rate as tax_paid_calc,
	(orders.subtotal * stores.tax_rate) - tax_paid as tax_error
FROM raw_jaffle_shop.raw_orders as orders
left join raw_jaffle_shop.raw_stores as stores
on orders.store_id  = stores.id
order by tax_error desc

------

/* there is only two stores in the orders data */

with order_with_store_names AS  (
SELECT 
	orders.*,
	stores.name as store_name,
	stores.tax_rate,
FROM raw_jaffle_shop.raw_orders as orders
left join raw_jaffle_shop.raw_stores as stores
on orders.store_id  = stores.id
)
select 
	store_name,
	count(order_total) as count_order,
	sum(order_total) as sum_order
from order_with_store_names 
group by store_name

----

select 
	sum(order_total)
from raw_jaffle_shop.raw_orders --66,038,193
