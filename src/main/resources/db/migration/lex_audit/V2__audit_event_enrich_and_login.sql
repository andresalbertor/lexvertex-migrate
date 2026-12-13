-- Enriches audit_event for Hibernate/AOP payloads and creates audit_login (auth cycle).
-- Append-only: application user retains SELECT, INSERT only.

ALTER TABLE audit_event
    ADD COLUMN event_id VARCHAR(36) NULL AFTER id,
    ADD COLUMN event_version INT NOT NULL DEFAULT 1 AFTER event_id,
    ADD COLUMN category VARCHAR(40) NULL AFTER event_type,
    ADD COLUMN action VARCHAR(40) NULL AFTER category,
    ADD COLUMN occurred_at DATETIME(6) NULL AFTER outcome,
    ADD COLUMN source VARCHAR(80) NULL AFTER occurred_at,
    ADD COLUMN user_agent VARCHAR(255) NULL AFTER ip,
    ADD COLUMN trace_id VARCHAR(64) NULL AFTER user_agent,
    ADD COLUMN entity_type VARCHAR(80) NULL AFTER trace_id,
    ADD COLUMN entity_id VARCHAR(64) NULL AFTER entity_type,
    ADD COLUMN http_method VARCHAR(10) NULL AFTER entity_id,
    ADD COLUMN path VARCHAR(255) NULL AFTER http_method,
    ADD COLUMN http_status INT NULL AFTER path,
    ADD COLUMN error_code VARCHAR(60) NULL AFTER http_status,
    ADD COLUMN file_name VARCHAR(255) NULL AFTER error_code,
    ADD COLUMN before_json JSON NULL AFTER details,
    ADD COLUMN after_json JSON NULL AFTER before_json;

UPDATE audit_event
SET event_id = UUID(),
    occurred_at = COALESCE(occurred_at, created_at),
    category = COALESCE(category, 'DATA_CHANGE')
WHERE event_id IS NULL;

ALTER TABLE audit_event
    MODIFY COLUMN event_id VARCHAR(36) NOT NULL,
    ADD UNIQUE KEY uk_audit_event_event_id (event_id),
    ADD KEY idx_audit_event_category_occurred (category, occurred_at),
    ADD KEY idx_audit_event_entity (entity_type, entity_id),
    ADD KEY idx_audit_event_actor_occurred (actor_user_id, occurred_at),
    ADD KEY idx_audit_event_trace (trace_id);

CREATE TABLE IF NOT EXISTS audit_login (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    event_id VARCHAR(36) NOT NULL,
    event_type VARCHAR(60) NOT NULL,
    outcome VARCHAR(20) NOT NULL,
    subject_email VARCHAR(254) NULL,
    actor_user_id BIGINT UNSIGNED NULL,
    ip VARCHAR(45) NULL,
    user_agent VARCHAR(255) NULL,
    error_code VARCHAR(60) NULL,
    details VARCHAR(500) NULL,
    trace_id VARCHAR(64) NULL,
    occurred_at DATETIME(6) NOT NULL,
    source VARCHAR(80) NULL,
    version INT NOT NULL DEFAULT 0,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    created_by BIGINT UNSIGNED NOT NULL DEFAULT 0,
    PRIMARY KEY (id),
    UNIQUE KEY uk_audit_login_event_id (event_id),
    KEY idx_audit_login_type_occurred (event_type, occurred_at),
    KEY idx_audit_login_outcome_occurred (outcome, occurred_at),
    KEY idx_audit_login_email_occurred (subject_email, occurred_at),
    KEY idx_audit_login_ip_occurred (ip, occurred_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
