with customers as (
    select * from {{ ref('stg_jaffle_shop__customers') }}
),

payments as (
    select * from {{ ref('stg_stripe__payments') }} 
),

orders as (
    select * from {{ ref('stg_jaffle_shop__orders') }}
),

renamed as (
      select
           payments.payment_id,
           orders.order_id,
           customers.customer_id,
           payments.amount
        from customers
           right join orders on customers.customer_id = orders.customer_id
           left join payments on orders.order_id = payments.order_id
),

final as (
        select
             order_id,
             customer_id,
             sum(coalesce(amount, 0)) as amount
        from renamed
    group by 
           customer_id,
           order_id
)

select * from final
