-- Corrige el hostname de registro en Eureka para account-service en dev y default.
-- En dev debe ser 'localhost' para permitir resolución en el gateway local;
-- en default debe usar el placeholder '${EUREKA_INSTANCE_HOSTNAME:localhost}'.

UPDATE PROPERTIES
SET VALUE = 'localhost'
WHERE LABEL = 'master'
  AND PROFILE = 'dev'
  AND `KEY` = 'eureka.instance.hostname'
  AND APPLICATION = 'account-service';

UPDATE PROPERTIES
SET VALUE = '${EUREKA_INSTANCE_HOSTNAME:localhost}'
WHERE LABEL = 'master'
  AND PROFILE = 'default'
  AND `KEY` = 'eureka.instance.hostname'
  AND APPLICATION = 'account-service';
