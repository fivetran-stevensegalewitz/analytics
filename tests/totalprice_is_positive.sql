select *
from {{ ref('stg_tpch_now__orders') }}
where o_totalprice <= 0
   or o_totalprice is null