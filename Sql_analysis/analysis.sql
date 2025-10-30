drop table crash_data;
CREATE TABLE crash_data (
    year INT,
    month INT,
    state VARCHAR(50),
    dayweek VARCHAR(20),
    time TIME,
    crash_type VARCHAR(50),
    speed_limit FLOAT,
    bus_involvement VARCHAR(10),
    road_user VARCHAR(50),
    gender VARCHAR(50),
    age INT,
    age_group VARCHAR(20),
    day_of_week VARCHAR(20),
    time_of_day VARCHAR(20),
    christmas_period VARCHAR(10),
    easter_period VARCHAR(10)
);
select * from crash_data;

---------------------------------------
-- Descriptive_Analysis
---------------------------------------

-- Questions :
-- 1️⃣ Do rural areas have more fatalities?
-- 2️⃣ Which age group is most at risk?
-- 3️⃣ Are weekends deadlier?
-- 4️⃣ Which time of day is worst?

-- Solutions:
-- 1️⃣ Do rural areas have more fatalities?
select state,
       count(*) as total_fatalities
from crash_data
group by state
order by  total_fatalities desc;

-- 2️⃣ Which age group is most at risk?
select age_group,
       count(*) as total_fatalities
from crash_data
group by age_group
order by  total_fatalities desc;

-- 3️⃣ Are weekends deadlier?
select day_of_week,
       count(*) as total_fatalities
from crash_data
group by day_of_week
order by  total_fatalities desc;

-- 4️⃣ Which time of day is worst?
SELECT 
    time_of_day,
    COUNT(*) AS total_fatalities
FROM crash_data
GROUP BY time_of_day
ORDER BY total_fatalities DESC;
