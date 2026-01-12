-- Ce test échoue si le NPS n'est pas entre 0 et 10
SELECT 
    survey_id,
    nps_score
FROM {{ ref('fact_satisfaction') }}
WHERE nps_score < 0 OR nps_score > 10