WITH source AS (
    SELECT * FROM {{ source('sevetys_raw', 'bronze_appointments') }}
),

renamed AS (
    SELECT
        appt_id AS appointment_id,
        clinique_id AS clinic_id,
        vet_id AS veterinarian_id,
        -- On garde le typage précis pour éviter l'erreur Fabric
        CAST(date_prevue AS DATETIME2(6)) AS scheduled_time,
        CAST(date_reelle_debut AS DATETIME2(6)) AS actual_start_time,
        duree_minutes AS duration_minutes,
        statut AS status,
        DATEDIFF(minute, date_prevue, date_reelle_debut) AS wait_time_minutes
    FROM source
),

deduplicated AS (
    SELECT 
        *,
        -- Partitionner par ID de RDV pour repérer les doublons
        ROW_NUMBER() OVER (PARTITION BY appointment_id ORDER BY scheduled_time) as rn
    FROM renamed
)

SELECT 
    appointment_id,
    clinic_id,
    veterinarian_id,
    scheduled_time,
    actual_start_time,
    duration_minutes,
    status,
    wait_time_minutes
FROM deduplicated
WHERE rn = 1 -- On ne garde que l'unique