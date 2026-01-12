WITH source AS (
    SELECT * FROM {{ source('sevetys_raw', 'bronze_surveys') }}
),

renamed AS (
    SELECT
        survey_id,
        appt_id AS appointment_id,
        CAST(nps_score AS INT) AS nps_score,
        commentaire AS comment,
        -- Classification du NPS (Promoter, Passive, Detractor)
        CASE 
            WHEN CAST(nps_score AS INT) >= 9 THEN 'Promoter'
            WHEN CAST(nps_score AS INT) >= 7 THEN 'Passive'
            ELSE 'Detractor'
        END AS nps_category
    FROM source
)

SELECT * FROM renamed