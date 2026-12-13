-- V11: Columnas configurables del tablero y mapeo de estados permitidos
ALTER TABLE `organization_board_column`
  ADD COLUMN `allowed_statuses` varchar(255) DEFAULT NULL AFTER `is_closing`,
  ADD COLUMN `default_status` varchar(40) DEFAULT NULL AFTER `allowed_statuses`,
  ADD COLUMN `wip_limit` int NOT NULL DEFAULT 0 AFTER `default_status`;

-- Asignar estados por defecto a las columnas sembradas
UPDATE `organization_board_column`
SET `allowed_statuses` = 'TODO',
    `default_status` = 'TODO'
WHERE `is_initial` = 1;

UPDATE `organization_board_column`
SET `allowed_statuses` = 'DONE,CANCELLED',
    `default_status` = 'DONE'
WHERE `is_closing` = 1;

UPDATE `organization_board_column`
SET `allowed_statuses` = 'TODO,IN_PROGRESS,BLOCKED',
    `default_status` = 'IN_PROGRESS'
WHERE `is_initial` = 0 AND `is_closing` = 0;
