SELECT
    s.survey_id,
    a.clinic_id,      -- On récupère l'ID clinique via le RDV
    a.veterinarian_id, -- On récupère l'ID véto via le RDV
    a.actual_start_time AS visit_date,
    s.nps_score,
    s.nps_category,
    s.comment
FROM {{ ref('stg_surveys') }} s
LEFT JOIN {{ ref('stg_appointments') }} a ON s.appointment_id = a.appointment_id