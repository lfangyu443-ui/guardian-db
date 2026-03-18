-- High risk students with their top SHAP features
SELECT 
    s.student_id,
    s.age,
    s.gender,
    s.ethnicity,
    sc.name AS school_name,
    r.final_risk_level,
    r.tier1_score,
    r.tier2_score,
    r.tier3_7day_forecast,
    f.sentiment_polarity,
    f.sleep_hours_avg,
    f.screen_time_hrs
FROM student s
JOIN school sc ON s.school_id = sc.school_id
JOIN risk_output r ON s.student_id = r.student_id
JOIN feature_snapshot f ON r.snapshot_id = f.snapshot_id
WHERE r.final_risk_level IN ('high', 'moderate')
ORDER BY r.tier2_score DESC;
