-- V12: Incorporar estados Nuevo (NEW) y Aprobado (APPROVED) al tablero y tareas
-- 1. Actualizar la columna inicial a estado por defecto NEW y permitir NEW,TODO
UPDATE `organization_board_column`
SET `allowed_statuses` = 'NEW,TODO',
    `default_status` = 'NEW'
WHERE `is_initial` = 1;

-- 2. Actualizar columnas de aprobación y verificación
UPDATE `organization_board_column`
SET `allowed_statuses` = 'UNDER_VERIFICATION,APPROVED,IN_PROGRESS,BLOCKED',
    `default_status` = 'APPROVED'
WHERE `name` LIKE '%aprobar%' OR `name` LIKE '%aprobado%';

UPDATE `organization_board_column`
SET `allowed_statuses` = 'UNDER_VERIFICATION,APPROVED,IN_PROGRESS,BLOCKED',
    `default_status` = 'UNDER_VERIFICATION'
WHERE `name` LIKE '%verificaci%' AND `is_initial` = 0 AND `is_closing` = 0;

-- 3. Permitir estados operativos ampliados en columnas intermedias
UPDATE `organization_board_column`
SET `allowed_statuses` = 'NEW,TODO,PENDING,IN_PROGRESS,UNDER_VERIFICATION,APPROVED,BLOCKED'
WHERE `is_initial` = 0 
  AND `is_closing` = 0 
  AND `name` NOT LIKE '%aprobar%' 
  AND `name` NOT LIKE '%aprobado%' 
  AND `name` NOT LIKE '%verificaci%';

-- 4. Actualizar estado de tareas existentes en el tablero
-- Tareas en la columna inicial con estado nulo o TODO se marcan como NEW
UPDATE `work_item`
SET `status` = 'NEW'
WHERE (`status` IS NULL OR `status` = 'TODO')
  AND `board_column_id` IN (SELECT `id` FROM `organization_board_column` WHERE `is_initial` = 1);

-- Tareas en columnas de cliente pendientes
UPDATE `work_item`
SET `status` = 'PENDING'
WHERE `status` IS NULL
  AND `board_column_id` IN (SELECT `id` FROM `organization_board_column` WHERE `name` LIKE '%cliente%' OR `default_status` = 'PENDING');

-- Cualquier otra tarea sin estado asignado adopta el valor por defecto TODO
UPDATE `work_item`
SET `status` = 'TODO'
WHERE `status` IS NULL;
