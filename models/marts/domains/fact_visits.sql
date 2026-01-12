SELECT
    appointment_id,
    clinic_id,      -- Clé étrangère vers dim_clinics
    veterinarian_id, -- Clé étrangère vers dim_vets
    scheduled_time,
    actual_start_time,
    duration_minutes,
    wait_time_minutes,
    status
FROM {{ ref('stg_appointments') }}