with line_items as (

    select * from {{ ref('stg_tpch_now__lineitem') }}

),

orders as (

    select * from {{ ref('stg_tpch_now__orders') }}

)

select
    line_items.l_orderkey,
    line_items.l_linenumber,
    line_items.l_partkey,
    line_items.l_suppkey,
    line_items.l_quantity,
    line_items.l_extendedprice,
    line_items.l_discount,
    line_items.l_tax,
    line_items.l_returnflag,
    line_items.l_linestatus,
    line_items.l_shipdate,
    line_items.l_commitdate,
    line_items.l_receiptdate,
    line_items.l_shipinstruct,
    line_items.l_shipmode,
    line_items.l_comment,
    orders.o_orderdate,
    orders.o_ordertime,
    orders.o_custkey,
    orders.o_orderstatus,
    -- Order-level total repeats on each line item.
    orders.o_totalprice,
    orders.o_orderpriority,
    orders.o_clerk,
    orders.o_shippriority,
    orders.o_comment
from line_items
left join orders on line_items.l_orderkey = orders.o_orderkey
