SELECT
    clinique_id AS clinic_id,
    nom_clinique AS clinic_name,
    region
FROM {{ source('sevetys_raw', 'bronze_clinics') }}