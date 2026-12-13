-- V13: Metadatos de documentos del cliente homologados con matter_document
-- (descripción, fecha del documento, usuario que carga y borrado lógico auditado)

ALTER TABLE `person_file`
  ADD COLUMN `description` text DEFAULT NULL AFTER `purpose`,
  ADD COLUMN `document_date` date DEFAULT NULL AFTER `description`,
  ADD COLUMN `uploaded_by_public_id` varchar(36) DEFAULT NULL AFTER `document_date`,
  ADD COLUMN `deleted_at` datetime(6) DEFAULT NULL AFTER `uploaded_by_public_id`,
  ADD COLUMN `deleted_by_public_id` varchar(36) DEFAULT NULL AFTER `deleted_at`;

UPDATE `person_file`
   SET `document_date` = DATE(`created_at`)
 WHERE `document_date` IS NULL;
