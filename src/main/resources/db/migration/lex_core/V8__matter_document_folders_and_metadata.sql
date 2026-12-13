-- V8: Carpetas lógicas, categorías jurídicas, hash SHA-256 y borrado lógico auditado para documentos de expedientes

ALTER TABLE `matter_document`
  ADD COLUMN `public_id` char(36) DEFAULT NULL AFTER `id`,
  ADD COLUMN `folder_path` varchar(255) NOT NULL DEFAULT '/01_Principal/' AFTER `work_item_id`,
  ADD COLUMN `category` varchar(50) NOT NULL DEFAULT 'OTHER' AFTER `folder_path`,
  ADD COLUMN `description` text DEFAULT NULL AFTER `file_name`,
  ADD COLUMN `document_date` date DEFAULT NULL AFTER `description`,
  ADD COLUMN `sha256` varchar(64) NOT NULL DEFAULT '' AFTER `size_bytes`,
  ADD COLUMN `deleted_at` datetime(6) DEFAULT NULL AFTER `uploaded_at`,
  ADD COLUMN `deleted_by` bigint unsigned DEFAULT NULL AFTER `deleted_at`;

UPDATE `matter_document` SET `public_id` = UUID() WHERE `public_id` IS NULL;

ALTER TABLE `matter_document`
  MODIFY COLUMN `public_id` char(36) NOT NULL,
  ADD UNIQUE KEY `uk_matter_document_public_id` (`public_id`),
  ADD KEY `idx_matter_document_folder` (`matter_id`, `folder_path`),
  ADD KEY `idx_matter_document_deleted` (`deleted_at`);
