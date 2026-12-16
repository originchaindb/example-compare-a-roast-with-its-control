-- Compare a roast with its control
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.roasts (id TEXT PRIMARY KEY, sample TEXT, seconds BIGINT);

INSERT INTO unishop.roasts VALUES ('Base', NULL, 600), ('Light', 'Base', 540), ('Dark', 'Base', 690);

SELECT id, seconds
FROM unishop.roasts
ORDER BY seconds;

SELECT a.id, a.seconds, b.seconds
FROM unishop.roasts a
JOIN unishop.roasts b ON a.sample = b.id
ORDER BY a.id;
