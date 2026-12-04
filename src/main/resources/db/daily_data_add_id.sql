-- daily_data: use a generated id as the primary key instead of (loom_id, data_date).
-- loom_id and data_date become normal columns, indexed for the dashboard and API lookups.
-- Run once per database (spring.jpa.hibernate.ddl-auto=none, so Hibernate will not do it).
ALTER TABLE daily_data
    DROP PRIMARY KEY,
    ADD COLUMN id INT NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST,
    ADD INDEX idx_daily_data_date (data_date),
    ADD INDEX idx_daily_data_loom (loom_id);
