CREATE DATABASE iot_dw;
USE iot_dw;
CREATE TABLE dim_device (
    device_id INT AUTO_INCREMENT PRIMARY KEY,
    device_code VARCHAR(50) UNIQUE
);
CREATE TABLE dim_time (
    time_id INT AUTO_INCREMENT PRIMARY KEY,
    ts BIGINT,
    date DATE,
    hour INT,
    day INT,
    month INT,
    year INT
);
CREATE TABLE fact_iot_readings (
    reading_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    device_id INT,
    time_id INT,
    co DECIMAL(10,6),
    humidity DECIMAL(6,2),
    lpg DECIMAL(10,6),
    smoke DECIMAL(10,6),
    temp DECIMAL(5,2),
    light BOOLEAN,
    motion BOOLEAN,
    FOREIGN KEY (device_id) REFERENCES dim_device(device_id),
    FOREIGN KEY (time_id) REFERENCES dim_time(time_id)
);
CREATE TABLE staging_iot (
    ts BIGINT,
    device VARCHAR(50),
    co DECIMAL(10,6),
    humidity DECIMAL(6,2),
    light BOOLEAN,
    lpg DECIMAL(10,6),
    motion BOOLEAN,
    smoke DECIMAL(10,6),
    temp DECIMAL(5,2)
);


INSERT INTO dim_device (device_code) VALUES
('DEVICE_A'),
('DEVICE_B'),
('DEVICE_C');


SELECT * FROM dim_device;

INSERT INTO dim_time (ts, date, hour, day, month, year) VALUES
(1704067200, '2024-01-01', 10, 1, 1, 2024),
(1704070800, '2024-01-01', 11, 1, 1, 2024),
(1704074400, '2024-01-01', 12, 1, 1, 2024),
(1704153600, '2024-01-02', 10, 2, 1, 2024);


SELECT * FROM dim_time;

INSERT INTO fact_iot_readings
(device_id, time_id, co, humidity, lpg, smoke, temp, light, motion)
VALUES
(1, 1, 0.0049, 51.0, 0.0076, 0.0204, 22.7, FALSE, FALSE),
(1, 2, 0.0051, 50.5, 0.0077, 0.0205, 22.9, FALSE, FALSE),
(2, 2, 0.0032, 75.8, 0.0052, 0.0135, 19.7, FALSE, FALSE),
(3, 3, 0.0044, 77.9, 0.0070, 0.0186, 27.0, TRUE, TRUE),
(2, 4, 0.0030, 76.0, 0.0051, 0.0133, 20.0, FALSE, FALSE);


SELECT * FROM fact_iot_readings;

SELECT d.device_code, AVG(f.temp) AS avg_temperature
FROM fact_iot_readings f
JOIN dim_device d ON f.device_id = d.device_id
GROUP BY d.device_code;

SELECT t.hour, AVG(f.temp) AS avg_temperature
FROM fact_iot_readings f
JOIN dim_time t ON f.time_id = t.time_id
GROUP BY t.hour
ORDER BY t.hour;

SELECT d.device_code, COUNT(*) AS motion_events
FROM fact_iot_readings f
JOIN dim_device d ON f.device_id = d.device_id
WHERE f.motion = TRUE
GROUP BY d.device_code;


SELECT t.date,
       AVG(f.co) AS avg_co,
       AVG(f.lpg) AS avg_lpg,
       AVG(f.smoke) AS avg_smoke
FROM fact_iot_readings f
JOIN dim_time t ON f.time_id = t.time_id
GROUP BY t.date;



