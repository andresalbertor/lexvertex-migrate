-- V6: Descripción con formato, radicación oficial y soporte de contrapartes dinámicas y abogados en expedientes

ALTER TABLE `matter`
  ADD COLUMN `description` TEXT DEFAULT NULL AFTER `title`,
  ADD COLUMN `external_reference` VARCHAR(50) DEFAULT NULL AFTER `court_office_code`,
  ADD COLUMN `docket_url` VARCHAR(500) DEFAULT NULL AFTER `external_reference`;

CREATE TABLE `matter_counterparty` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `version` int NOT NULL DEFAULT '0',
  `created_at` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updated_at` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  `created_by` bigint unsigned NOT NULL DEFAULT '0',
  `updated_by` bigint unsigned NOT NULL DEFAULT '0',
  `matter_id` bigint unsigned NOT NULL,
  `person_type` varchar(20) NOT NULL DEFAULT 'NATURAL',
  `name` varchar(250) DEFAULT NULL,
  `document_type` varchar(20) DEFAULT NULL,
  `document_number` varchar(50) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_counterparty_matter` (`matter_id`),
  CONSTRAINT `fk_counterparty_matter` FOREIGN KEY (`matter_id`) REFERENCES `matter` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `counterparty_lawyer` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `version` int NOT NULL DEFAULT '0',
  `created_at` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updated_at` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  `created_by` bigint unsigned NOT NULL DEFAULT '0',
  `updated_by` bigint unsigned NOT NULL DEFAULT '0',
  `matter_counterparty_id` bigint unsigned NOT NULL,
  `name` varchar(250) DEFAULT NULL,
  `lawyer_card_number` varchar(50) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_lawyer_counterparty` (`matter_counterparty_id`),
  CONSTRAINT `fk_lawyer_counterparty` FOREIGN KEY (`matter_counterparty_id`) REFERENCES `matter_counterparty` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
