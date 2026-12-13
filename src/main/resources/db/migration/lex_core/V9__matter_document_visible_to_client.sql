-- V9: Visibilidad de documentos de expediente para clientes

ALTER TABLE `matter_document`
  ADD COLUMN `visible_to_client` tinyint(1) NOT NULL DEFAULT 0 AFTER `sha256`;
