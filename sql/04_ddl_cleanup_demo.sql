CREATE TABLE temp_demo_log (
    log_id       INTEGER GENERATED ALWAYS AS IDENTITY,
    action_name  VARCHAR(100) NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    created_at   TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_temp_demo_log PRIMARY KEY (log_id)
);

INSERT INTO temp_demo_log (action_name, performed_by) VALUES
    ('SCHEMA_VERIFICATION', 'admin_user'),
    ('SEED_DATA_AUDIT', 'db_instructor'),
    ('CLEANUP_DEMO_PREP', 'admin_user');

SELECT
    log_id,
    action_name,
    performed_by,
    created_at
FROM temp_demo_log
ORDER BY log_id ASC;

ALTER TABLE temp_demo_log
    RENAME COLUMN performed_by TO executed_by;

SELECT
    log_id,
    action_name,
    executed_by,
    created_at
FROM temp_demo_log
ORDER BY log_id ASC;

ALTER TABLE temp_demo_log
    RENAME TO temp_demo_log_renamed;

SELECT
    log_id,
    action_name,
    executed_by,
    created_at
FROM temp_demo_log_renamed
ORDER BY log_id ASC;

TRUNCATE TABLE temp_demo_log_renamed;

SELECT COUNT(*) AS remaining_rows
FROM temp_demo_log_renamed;

DROP TABLE temp_demo_log_renamed;
