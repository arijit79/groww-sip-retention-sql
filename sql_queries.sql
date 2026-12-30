-- Groww Mutual Fund SIP Retention and Step Up Analysis
-- Dialect: SQLite syntax shown, portable to MySQL with date functions adjusted.

-- 01_total_by_fund_category
SELECT fund_category, COUNT(*) AS records, ROUND(SUM(sip_amount_inr),2) AS total_value, ROUND(AVG(sip_amount_inr),2) AS avg_value FROM records GROUP BY fund_category ORDER BY total_value DESC;

-- 02_flag_rate_by_fund_category
SELECT fund_category, ROUND(AVG(sip_continued_next_quarter)*100,2) AS flag_rate_pct FROM records GROUP BY fund_category ORDER BY flag_rate_pct DESC;

-- 03_total_by_investor_segment
SELECT investor_segment, COUNT(*) AS records, ROUND(SUM(sip_amount_inr),2) AS total_value FROM records GROUP BY investor_segment ORDER BY total_value DESC;

-- 04_monthly_trend
SELECT substr(date,1,7) AS month, COUNT(*) AS records, ROUND(SUM(sip_amount_inr),2) AS total_value, ROUND(AVG(sip_continued_next_quarter)*100,2) AS flag_rate_pct FROM records GROUP BY month ORDER BY month;

-- 05_rank_fund_category
SELECT fund_category, ROUND(SUM(sip_amount_inr),2) AS total_value, RANK() OVER (ORDER BY SUM(sip_amount_inr) DESC) AS value_rank FROM records GROUP BY fund_category;

-- 06_secondary_bands
SELECT CASE WHEN sip_months_active < 15.0 THEN 'Low' WHEN sip_months_active < 22.0 THEN 'Mid' ELSE 'High' END AS band, COUNT(*) AS records, ROUND(AVG(sip_continued_next_quarter)*100,2) AS flag_rate_pct, ROUND(AVG(sip_amount_inr),2) AS avg_value FROM records GROUP BY band;

