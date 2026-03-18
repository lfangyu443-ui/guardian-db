-- Counsellor response time and workload
SELECT
    counsellor_id,
    COUNT(*) AS total_alerts,
    SUM(CASE WHEN alert_status = 'reviewed' THEN 1 ELSE 0 END) AS reviewed,
    ROUND(AVG(TIMESTAMPDIFF(MINUTE, alert_sent, reviewed_at)), 1) AS avg_response_mins
FROM counsellor_alert
GROUP BY counsellor_id;
