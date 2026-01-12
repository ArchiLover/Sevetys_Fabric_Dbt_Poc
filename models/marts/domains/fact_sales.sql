SELECT    
    transaction_id,
    clinic_id, -- Clé étrangère vers dim_clinics
    transaction_date,
    amount_ht,
    vat_amount,
    amount_ttc,
    category,
    service_type
FROM {{ ref('stg_transactions') }} 

