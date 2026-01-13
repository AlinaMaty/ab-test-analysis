-- Метрики A/B теста

SELECT 
    group_name,
    COUNT(*) AS users,
    SUM(converted) AS conversions,
    ROUND(AVG(converted), 3) AS conversion_rate,
    ROUND(AVG(revenue), 2) AS arpu
FROM ab_test_data
GROUP BY group_name;
