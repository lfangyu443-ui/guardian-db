-- Risk distribution by school
SELECT
    sc.name AS school_name,
    r.final_risk_level,
    COUNT(*) AS student_count,
    ROUND(AVG(r.tier2_score), 2) AS avg_risk_score
FROM student s
JOIN school sc ON s.school_id = sc.school_id
JOIN risk_output r ON s.student_id = r.student_id
GROUP BY sc.name, r.final_risk_level
ORDER BY sc.name, r.tier2_score DESC;
