select
    t.date,
    lower(t.token_address) as token_address,
    s.type,
    s.symbol,
    sum(
        try_to_number(t.value::varchar, 38, 0)
        / power(10, s.decimals)::number(38, 0)
    )::number(38, 6) as total_token_amount
from {{ ref('stg_token_transfers') }} as t
inner join {{ ref('stablecoins') }} as s
    on lower(t.token_address) = lower(s.contract_address)
group by
    t.date,
    lower(t.token_address),
    s.type,
    s.symbol