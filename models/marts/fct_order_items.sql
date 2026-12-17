with order_items as (

    select * from {{ ref('order_items') }}

),

part_suppliers as (

    select * from {{ ref('part_suppliers') }}

)

select
    order_items.l_orderkey,
    order_items.l_linenumber,
    order_items.l_partkey,
    order_items.l_suppkey,
    order_items.l_quantity,
    order_items.l_extendedprice,
    order_items.l_discount,
    order_items.l_tax,
    order_items.l_returnflag,
    order_items.l_linestatus,
    order_items.l_shipdate,
    order_items.l_commitdate,
    order_items.l_receiptdate,
    order_items.l_shipinstruct,
    order_items.l_shipmode,
    order_items.l_comment,
    order_items.o_orderdate,
    order_items.o_ordertime,
    order_items.o_custkey,
    order_items.o_orderstatus,
    -- Order-level total repeats on each line item.
    order_items.o_totalprice,
    order_items.o_orderpriority,
    order_items.o_clerk,
    order_items.o_shippriority,
    order_items.o_comment,
    part_suppliers.ps_availqty,
    part_suppliers.ps_supplycost,
    part_suppliers.ps_comment,
    part_suppliers.p_name,
    part_suppliers.p_mfgr,
    part_suppliers.p_brand,
    part_suppliers.p_type,
    part_suppliers.p_size,
    part_suppliers.p_container,
    part_suppliers.p_retailprice,
    part_suppliers.p_comment,
    part_suppliers.s_name,
    part_suppliers.s_address,
    part_suppliers.s_nationkey,
    part_suppliers.s_phone,
    part_suppliers.s_acctbal,
    part_suppliers.s_comment
from order_items
left join part_suppliers
    on order_items.l_partkey = part_suppliers.ps_partkey
    and order_items.l_suppkey = part_suppliers.ps_suppkey
