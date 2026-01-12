WITH source AS (
    SELECT * FROM {{ source('sevetys_raw', 'bronze_transactions') }}
),

renamed AS (
    SELECT
        trans_id AS transaction_id,
        appt_id AS appointment_id,
        clinique_id AS clinic_id,
        CAST(date_transaction AS DATE) AS transaction_date,
        montant_ht AS amount_ht,
        {{ calculate_vat('montant_ht') }} AS vat_amount,
        (montant_ht + {{ calculate_vat('montant_ht') }}) AS amount_ttc,
        categorie AS category,
        type_acte AS service_type
    FROM source
),

deduplicated AS (
    SELECT 
        *,
        -- On numérote les lignes par ID de transaction.
        -- S'il y a des doublons, l'un aura rn=1, l'autre rn=2
        ROW_NUMBER() OVER (PARTITION BY transaction_id ORDER BY transaction_date) as rn
    FROM renamed
)

SELECT 
    transaction_id,
    appointment_id,
    clinic_id,
    transaction_date,
    amount_ht,
    vat_amount,
    amount_ttc,
    category,
    service_type
FROM deduplicated
WHERE rn = 1 -- On ne garde que l'unique