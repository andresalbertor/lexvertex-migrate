-- RabbitMQ for catalog-service audit publisher (Hibernate/AOP → lex.events).
INSERT INTO `PROPERTIES` (`APPLICATION`, `PROFILE`, `LABEL`, `KEY`, `VALUE`)
SELECT 'catalog-service', 'default', 'master', 'spring.rabbitmq.host', '${RABBITMQ_HOST:localhost}'
WHERE NOT EXISTS (
    SELECT 1 FROM `PROPERTIES`
    WHERE `APPLICATION` = 'catalog-service' AND `PROFILE` = 'default' AND `LABEL` = 'master'
      AND `KEY` = 'spring.rabbitmq.host'
);

INSERT INTO `PROPERTIES` (`APPLICATION`, `PROFILE`, `LABEL`, `KEY`, `VALUE`)
SELECT 'catalog-service', 'default', 'master', 'spring.rabbitmq.port', '${RABBITMQ_PORT:5672}'
WHERE NOT EXISTS (
    SELECT 1 FROM `PROPERTIES`
    WHERE `APPLICATION` = 'catalog-service' AND `PROFILE` = 'default' AND `LABEL` = 'master'
      AND `KEY` = 'spring.rabbitmq.port'
);

INSERT INTO `PROPERTIES` (`APPLICATION`, `PROFILE`, `LABEL`, `KEY`, `VALUE`)
SELECT 'catalog-service', 'default', 'master', 'spring.rabbitmq.username', '${RABBITMQ_USER:}'
WHERE NOT EXISTS (
    SELECT 1 FROM `PROPERTIES`
    WHERE `APPLICATION` = 'catalog-service' AND `PROFILE` = 'default' AND `LABEL` = 'master'
      AND `KEY` = 'spring.rabbitmq.username'
);

INSERT INTO `PROPERTIES` (`APPLICATION`, `PROFILE`, `LABEL`, `KEY`, `VALUE`)
SELECT 'catalog-service', 'default', 'master', 'spring.rabbitmq.password', '${RABBITMQ_PASSWORD:}'
WHERE NOT EXISTS (
    SELECT 1 FROM `PROPERTIES`
    WHERE `APPLICATION` = 'catalog-service' AND `PROFILE` = 'default' AND `LABEL` = 'master'
      AND `KEY` = 'spring.rabbitmq.password'
);
