with part_suppliers as (

    select * from {{ ref('stg_tpch_part_suppliers') }}

),

parts as (

    select * from {{ ref('stg_tpch__parts') }}

),

suppliers as (

    select * from {{ ref('stg_tpch__suppliers') }}

)

select
    part_suppliers.ps_partkey,
    part_suppliers.ps_suppkey,
    part_suppliers.ps_availqty,
    part_suppliers.ps_supplycost,
    part_suppliers.ps_comment,
    parts.p_name,
    parts.p_mfgr,
    parts.p_brand,
    parts.p_type,
    parts.p_size,
    parts.p_container,
    parts.p_retailprice,
    parts.p_comment,
    suppliers.s_name,
    suppliers.s_address,
    suppliers.s_nationkey,
    suppliers.s_phone,
    suppliers.s_acctbal,
    suppliers.s_comment
from part_suppliers
left join parts on part_suppliers.ps_partkey = parts.p_partkey
left join suppliers on part_suppliers.ps_suppkey = suppliers.s_suppkey
