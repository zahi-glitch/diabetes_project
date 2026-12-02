-- Final extraction query: one row per patient, valid measurement date only
-- Valid date: 2022-12-13  (2022-12-01 contains corrupted readings, see notebook)

SET search_path TO diabetes;

SELECT
    p.*,                              -- id, "Age", pregnancies, bmi
    bd.measurement_date,
    bd.glucose,
    bd.bloodpressure,
    bd.insulin,
    s.skinthickness,
    po.diabetespedigreefunction,
    po.outcome
FROM patient p
LEFT JOIN blood_metrics    bd ON p.id = bd.patientid   -- join on patientid, NOT bd.id (bd.id is a row number)
LEFT JOIN skin             s  ON p.id = s.patientid
LEFT JOIN pedigree_outcome po ON p.id = po.patientid
WHERE bd.measurement_date = '2022-12-13'
ORDER BY p.id;

-- Notes
-- * "Age" is stored with a capital A, so it must be written in double quotes
--   if you reference it by name (e.g. p."Age"); p.* includes it automatically.
-- * The WHERE on bd removes patients without a 2022-12-13 blood reading.
--   All 768 patients have one, so nothing is lost here. To keep patients
--   without a reading, move the date condition into the ON clause instead.

-- Sanity check: should return rows = patients = 768
-- SELECT COUNT(*) AS rows, COUNT(DISTINCT p.id) AS patients
-- FROM patient p
-- LEFT JOIN blood_metrics bd ON p.id = bd.patientid
-- WHERE bd.measurement_date = '2022-12-13';
