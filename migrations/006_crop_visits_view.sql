-- 006: a view is a saved SELECT with a name. No data is copied.
CREATE VIEW crop_visits AS
SELECT b.crop, COUNT(l.log_id) AS visits
FROM bed b
LEFT JOIN bed_log l ON l.bed_id = b.bed_id
GROUP BY b.crop;
