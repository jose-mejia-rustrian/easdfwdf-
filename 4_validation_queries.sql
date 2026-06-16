-- 4) Validation queries
USE video_games_eda;

SELECT COUNT(*) AS total_games FROM games;
SELECT COUNT(*) AS total_developers FROM developers;
SELECT COUNT(*) AS total_publishers FROM publishers;
SELECT COUNT(*) AS total_releases FROM game_releases;

SELECT g.title, d.developer_name, p.publisher_name
FROM games g
JOIN developers d ON g.developer_id = d.developer_id
JOIN publishers p ON g.publisher_id = p.publisher_id
LIMIT 10;

SELECT g.title, r.region_name, gr.release_datetime, gr.release_status
FROM game_releases gr
JOIN games g ON gr.game_id = g.game_id
JOIN regions r ON gr.region_id = r.region_id
ORDER BY g.game_id, r.region_id
LIMIT 15;

SHOW TABLES;
