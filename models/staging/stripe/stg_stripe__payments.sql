select 
     id as payment_id,
     orderid as payment_order_id,
     paymentmethod as payment_method,
     status,
     amount,
     created,
     _batched_at
from raw.stripe.payment