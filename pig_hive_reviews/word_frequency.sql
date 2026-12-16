-- Typed out from the report screenshots; not the original script.

CREATE EXTERNAL TABLE word_frequency (word STRING, count INT)
ROW FORMAT DELIMITED FIELDS TERMINATED BY '\t'
STORED AS TEXTFILE
LOCATION '/user/zinya/output/word_frequency';

CREATE VIEW top10_words AS
SELECT word, count FROM word_frequency ORDER BY count DESC LIMIT 10;
