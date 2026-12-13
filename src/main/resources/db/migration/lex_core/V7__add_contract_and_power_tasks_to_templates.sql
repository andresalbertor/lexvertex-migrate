-- V7: Incorpora universalmente la tarea 'Redactar contrato de prestación de servicios'
-- en todas las plantillas (IDs 1-24) y 'Elaborar poder de representación' en las plantillas
-- correspondientes a procesos judiciales, jurisdiccionales, administrativos y trámites con apoderamiento.

-- 1. Desplazar tareas preexistentes en plantillas de procesos (+2 posiciones)
--    Plantillas: 1, 2, 3, 4, 5, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19
UPDATE task_list_template_item
SET sort_order = sort_order + 2
WHERE template_id IN (1, 2, 3, 4, 5, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19)
  AND NOT EXISTS (
      SELECT 1 FROM (SELECT * FROM task_list_template_item) AS existing
      WHERE existing.template_id = task_list_template_item.template_id
        AND existing.title = 'Redactar contrato de prestación de servicios'
  );

-- 2. Desplazar tareas preexistentes en plantillas sin poder (+1 posición)
--    Plantillas: 6, 8, 20, 21, 22, 23, 24
UPDATE task_list_template_item
SET sort_order = sort_order + 1
WHERE template_id IN (6, 8, 20, 21, 22, 23, 24)
  AND NOT EXISTS (
      SELECT 1 FROM (SELECT * FROM task_list_template_item) AS existing
      WHERE existing.template_id = task_list_template_item.template_id
        AND existing.title = 'Redactar contrato de prestación de servicios'
  );

-- 3. Insertar tarea 'Redactar contrato de prestación de servicios' (sort_order = 1) en todas las plantillas (1-24)
INSERT INTO task_list_template_item (
    version, created_at, updated_at, created_by, updated_by, template_id, sort_order, title
)
SELECT 0, CURRENT_TIMESTAMP(6), CURRENT_TIMESTAMP(6), 0, 0, t.id, 1, 'Redactar contrato de prestación de servicios'
FROM task_list_template t
WHERE t.id BETWEEN 1 AND 24
  AND NOT EXISTS (
      SELECT 1 FROM task_list_template_item i
      WHERE i.template_id = t.id AND i.title = 'Redactar contrato de prestación de servicios'
  );

-- 4. Insertar tarea 'Elaborar poder de representación' (sort_order = 2) en plantillas de procesos y apoderamiento
INSERT INTO task_list_template_item (
    version, created_at, updated_at, created_by, updated_by, template_id, sort_order, title
)
SELECT 0, CURRENT_TIMESTAMP(6), CURRENT_TIMESTAMP(6), 0, 0, t.id, 2, 'Elaborar poder de representación'
FROM task_list_template t
WHERE t.id IN (1, 2, 3, 4, 5, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19)
  AND NOT EXISTS (
      SELECT 1 FROM task_list_template_item i
      WHERE i.template_id = t.id AND i.title = 'Elaborar poder de representación'
  );

-- 5. Checklist para 'Redactar contrato de prestación de servicios' (orden 1)
-- 5.1 Ítem 1: Definir alcance
INSERT INTO task_list_template_item_checklist (
    version, created_at, updated_at, created_by, updated_by, template_item_id, sort_order, text, is_perform, is_validate
)
SELECT 0, CURRENT_TIMESTAMP(6), CURRENT_TIMESTAMP(6), 0, 0, i.id, 1, 'Definir alcance, objeto y condiciones del encargo profesional', 1, 0
FROM task_list_template_item i
WHERE i.sort_order = 1 AND i.title = 'Redactar contrato de prestación de servicios'
  AND NOT EXISTS (
      SELECT 1 FROM task_list_template_item_checklist c
      WHERE c.template_item_id = i.id AND c.sort_order = 1
  );

-- 5.2 Ítem 2: Pactar honorarios
INSERT INTO task_list_template_item_checklist (
    version, created_at, updated_at, created_by, updated_by, template_item_id, sort_order, text, is_perform, is_validate
)
SELECT 0, CURRENT_TIMESTAMP(6), CURRENT_TIMESTAMP(6), 0, 0, i.id, 2, 'Pactar honorarios, forma de pago y gastos del trámite o proceso', 1, 0
FROM task_list_template_item i
WHERE i.sort_order = 1 AND i.title = 'Redactar contrato de prestación de servicios'
  AND NOT EXISTS (
      SELECT 1 FROM task_list_template_item_checklist c
      WHERE c.template_item_id = i.id AND c.sort_order = 2
  );

-- 5.3 Ítem 3: Firma del cliente
INSERT INTO task_list_template_item_checklist (
    version, created_at, updated_at, created_by, updated_by, template_item_id, sort_order, text, is_perform, is_validate
)
SELECT 0, CURRENT_TIMESTAMP(6), CURRENT_TIMESTAMP(6), 0, 0, i.id, 3, 'Obtener suscripción y firma del contrato por el cliente', 1, 0
FROM task_list_template_item i
WHERE i.sort_order = 1 AND i.title = 'Redactar contrato de prestación de servicios'
  AND NOT EXISTS (
      SELECT 1 FROM task_list_template_item_checklist c
      WHERE c.template_item_id = i.id AND c.sort_order = 3
  );

-- 5.4 Ítem 4: Validación de archivo
INSERT INTO task_list_template_item_checklist (
    version, created_at, updated_at, created_by, updated_by, template_item_id, sort_order, text, is_perform, is_validate
)
SELECT 0, CURRENT_TIMESTAMP(6), CURRENT_TIMESTAMP(6), 0, 0, i.id, 4, 'Validar contrato firmado y archivado en el expediente', 0, 1
FROM task_list_template_item i
WHERE i.sort_order = 1 AND i.title = 'Redactar contrato de prestación de servicios'
  AND NOT EXISTS (
      SELECT 1 FROM task_list_template_item_checklist c
      WHERE c.template_item_id = i.id AND c.sort_order = 4
  );

-- 6. Checklist para 'Elaborar poder de representación' (orden 2)
-- 6.1 Ítem 1: Facultades y partes
INSERT INTO task_list_template_item_checklist (
    version, created_at, updated_at, created_by, updated_by, template_item_id, sort_order, text, is_perform, is_validate
)
SELECT 0, CURRENT_TIMESTAMP(6), CURRENT_TIMESTAMP(6), 0, 0, i.id, 1, 'Identificar poderdante, apoderado y facultades especiales requeridas', 1, 0
FROM task_list_template_item i
WHERE i.sort_order = 2 AND i.title = 'Elaborar poder de representación'
  AND NOT EXISTS (
      SELECT 1 FROM task_list_template_item_checklist c
      WHERE c.template_item_id = i.id AND c.sort_order = 1
  );

-- 6.2 Ítem 2: Minuta de poder
INSERT INTO task_list_template_item_checklist (
    version, created_at, updated_at, created_by, updated_by, template_item_id, sort_order, text, is_perform, is_validate
)
SELECT 0, CURRENT_TIMESTAMP(6), CURRENT_TIMESTAMP(6), 0, 0, i.id, 2, 'Redactar minuta de poder con individualización del asunto o proceso', 1, 0
FROM task_list_template_item i
WHERE i.sort_order = 2 AND i.title = 'Elaborar poder de representación'
  AND NOT EXISTS (
      SELECT 1 FROM task_list_template_item_checklist c
      WHERE c.template_item_id = i.id AND c.sort_order = 2
  );

-- 6.3 Ítem 3: Firma y presentación personal / digital
INSERT INTO task_list_template_item_checklist (
    version, created_at, updated_at, created_by, updated_by, template_item_id, sort_order, text, is_perform, is_validate
)
SELECT 0, CURRENT_TIMESTAMP(6), CURRENT_TIMESTAMP(6), 0, 0, i.id, 3, 'Gestionar firma y presentación personal o autenticación digital (Ley 2213 de 2022)', 1, 0
FROM task_list_template_item i
WHERE i.sort_order = 2 AND i.title = 'Elaborar poder de representación'
  AND NOT EXISTS (
      SELECT 1 FROM task_list_template_item_checklist c
      WHERE c.template_item_id = i.id AND c.sort_order = 3
  );

-- 6.4 Ítem 4: Validación de poder listo
INSERT INTO task_list_template_item_checklist (
    version, created_at, updated_at, created_by, updated_by, template_item_id, sort_order, text, is_perform, is_validate
)
SELECT 0, CURRENT_TIMESTAMP(6), CURRENT_TIMESTAMP(6), 0, 0, i.id, 4, 'Validar poder conferido y listo para radicación ante la autoridad', 0, 1
FROM task_list_template_item i
WHERE i.sort_order = 2 AND i.title = 'Elaborar poder de representación'
  AND NOT EXISTS (
      SELECT 1 FROM task_list_template_item_checklist c
      WHERE c.template_item_id = i.id AND c.sort_order = 4
  );

-- 7. Ajuste de checklist preexistente en tareas de radicación de demanda para evitar duplicidad de mención de poder
UPDATE task_list_template_item_checklist
SET text = 'Anexos y soportes documentales listos'
WHERE text = 'Anexos y poder listos';

UPDATE task_list_template_item_checklist
SET text = 'Anexos, soportes y agotamiento listos'
WHERE text = 'Anexos, poder y agotamiento listos';
