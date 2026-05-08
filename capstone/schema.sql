-- Capstone schema
-- Replace with actual DDL during Day 18-19.

-- Example star-schema skeleton:
-- CREATE TABLE dim_date   (date_key DATE PRIMARY KEY, year INT, quarter INT, month INT, ...);
-- CREATE TABLE dim_geo    (geo_id   INT  PRIMARY KEY, county TEXT, state TEXT, ...);
-- CREATE TABLE fact_event (event_id BIGSERIAL PRIMARY KEY, date_key DATE REFERENCES dim_date(date_key), geo_id INT REFERENCES dim_geo(geo_id), measure NUMERIC);
