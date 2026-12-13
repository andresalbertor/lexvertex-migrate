-- V10: Metadatos de parametros economicos (SMLMV y auxilio de transporte) y semillas oficiales

ALTER TABLE `economic_parameter`
  ADD COLUMN `transport_allowance_cop` decimal(18,2) DEFAULT NULL AFTER `value_cop`,
  ADD COLUMN `decree_number` varchar(120) DEFAULT NULL AFTER `transport_allowance_cop`,
  ADD COLUMN `notes` varchar(500) DEFAULT NULL AFTER `decree_number`;

-- Actualizar salario minimo del ano 2026 (fijacion Decreto 1735 de 2025)
UPDATE `economic_parameter`
SET `value_cop` = 1423500.00,
    `transport_allowance_cop` = 200000.00,
    `decree_number` = 'Decreto 1735 de 2025',
    `notes` = 'Fijacion por concertacion tripartita de la Comision Permanente de Politicas Salariales.',
    `valid_from` = '2026-01-01'
WHERE `param_year` = 2026;

-- Semillas historicas oficiales Republica de Colombia
INSERT INTO `economic_parameter` (`version`, `created_at`, `updated_at`, `created_by`, `updated_by`, `param_year`, `value_cop`, `transport_allowance_cop`, `decree_number`, `notes`, `valid_from`)
VALUES
  (0, NOW(6), NOW(6), 0, 0, 2025, 1300000.00, 162000.00, 'Decreto 2292 de 2024', 'Ajuste segun IPC y productividad DANE.', '2025-01-01'),
  (0, NOW(6), NOW(6), 0, 0, 2024, 1300000.00, 162000.00, 'Decreto 2292 de 2023', 'Fijacion de salario minimo legal mensual.', '2024-01-01'),
  (0, NOW(6), NOW(6), 0, 0, 2023, 1160000.00, 140606.00, 'Decreto 2613 de 2022', 'Acuerdo unanime gremios y centrales obreras.', '2023-01-01'),
  (0, NOW(6), NOW(6), 0, 0, 2022, 1000000.00, 117172.00, 'Decreto 1724 de 2021', 'Ajuste concertado de incremento salarial.', '2022-01-01'),
  (0, NOW(6), NOW(6), 0, 0, 2021, 908526.00, 106454.00, 'Decreto 1785 de 2020', 'Decreto de fijacion salarial del Gobierno Nacional.', '2021-01-01'),
  (0, NOW(6), NOW(6), 0, 0, 2020, 877803.00, 102854.00, 'Decreto 2360 de 2019', 'Parametro base de cuantias y obligaciones.', '2020-01-01')
ON DUPLICATE KEY UPDATE
  `value_cop` = VALUES(`value_cop`),
  `transport_allowance_cop` = VALUES(`transport_allowance_cop`),
  `decree_number` = VALUES(`decree_number`),
  `notes` = VALUES(`notes`),
  `valid_from` = VALUES(`valid_from`);
