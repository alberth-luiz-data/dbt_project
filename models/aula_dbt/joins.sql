WITH prod as (SELECT 
ctg.category_name, 
sp.company_name as suppliers,
pd.product_name,
pd.unit_price,
pd.product_id
FROM {{source('sources','products')}} as pd 
LEFT JOIN  {{source('sources','suppliers')}} as sp ON pd.supplier_id = sp.supplier_id
LEFT JOIN  {{source('sources','categories')}} as ctg on pd.category_id = ctg.category_id
),
orderdetails as (
    select pd.*,
    od.order_id,
    od.quantity,
    od.discount
    from {{ref('order_details')}} as od
    left join prod pd on pd.product_id = od.product_id
)
,orders as(
    SELECT ord.order_date,ord.order_id,cs.company_name as customer,
    em.full_name as employee, em.age, em.lengthofservice
    FROM {{source('sources','orders')}} as ord
    LEFT JOIN {{ref('customers')}} as cs ON cs.customer_id = ord.customer_id 
    LEFT JOIN {{ref('employees')}} as em ON em.employee_id  = ord.employee_id
    LEFT JOIN {{source('sources','shippers')}} as sh on (ord.ship_via = sh.shipper_id)
)
,final_join as (
SELECT od.*, ord.order_date, ord.customer,ord.employee, ord.age, ord.lengthofservice
    from orderdetails as od
    inner join orders as ord on (od.order_id  = ord.order_id)
)
Select * from final_join
