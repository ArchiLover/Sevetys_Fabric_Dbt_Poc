-- Ce test échoue s'il trouve des ventes avec un montant négatif
SELECT 
    transaction_id,
    amount_ht
FROM {{ ref('fact_sales') }}
WHERE amount_ht < 0