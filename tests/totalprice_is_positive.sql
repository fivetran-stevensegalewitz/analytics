-- totalprice is a positive value
select
    l_orderkey,
    sum(o_totalprice) as totalprice
from {{ ref('order_items') }}
group by 1
having totalprice < 0