SELECT
    vet_id AS veterinarian_id,
    nom AS veterinarian_name,
    clinique_id AS clinic_id -- pour savoir où travaille le véto 
FROM {{ source('sevetys_raw', 'bronze_vets') }}