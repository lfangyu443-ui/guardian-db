-- Consent coverage by school and modality
SELECT
    sc.name AS school_name,
    COUNT(s.student_id) AS total_students,
    SUM(s.active_consent) AS consented,
    ROUND(SUM(s.active_consent) / COUNT(*) * 100, 1) AS consent_rate_pct
FROM student s
JOIN school sc ON s.school_id = sc.school_id
GROUP BY sc.name;
