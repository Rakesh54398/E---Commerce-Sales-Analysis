with Base_data as(
select 
cc.customer_id,
cc.acquisition_channel,
cc.signup_date,
oic.product_id,
oic.order_id,
oc.discount_code,
oc.order_date,
oc.status,
p.category,
oic.unit_price,
p.unit_cost,
oic.quantity,
cc.state,
p.product_name,
oic.discount_amount,
sum(quantity) over (partition by state order by order_date) as quantity_by_state,
sum (quantity) over (partition by  cc.customer_id order by order_date) as quantity_by_customer
from [customers cleaned] as cc
inner join [orders cleaned] as oc
on cc.customer_id = oc.customer_id
inner join [order items cleaned] as oic
on oc.order_id = oic.order_id
inner join [products cleaned] as p
on oic.product_id = p.product_id
),

category_profit as
(
select 
category ,
sum ((unit_price - unit_cost)*quantity) as Total_profit_by_category,
sum (unit_price* quantity ) as total_revenue_by_category,
sum (unit_cost * quantity) as total_cost_by_category
from Base_data
group by category
)

select bd.*,
cp.total_cost_by_category,
cp.Total_profit_by_category,
cp.total_revenue_by_category
from Base_data as bd
left Join category_profit as cp
on bd.category = cp.category







