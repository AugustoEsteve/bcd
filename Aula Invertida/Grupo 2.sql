CREATE USER 'mafe'@'localhost'
IDENTIFIED BY '1234';

GRANT SELECT, INSERT, UPDATE, DELETE
ON ecommerce.produtos
TO 'mafe'@'localhost';


CREATE USER 'thais'@'localhost'
IDENTIFIED BY '1234';

GRANT SELECT
ON ecommerce.produtos
TO 'thais'@'localhost';

SHOW GRANTS FOR 'mafe'@'localhost';
SHOW GRANTS FOR 'thais'@'localhost';

REVOKE SELECT ON TABLE produtos FROM 'thais'@'localhost';


DROP USER 'thais'@'localhost';
