-- setting up oltp database
CREATE DATABASE IF NOT EXISTS olist_database
DEFAULT CHARACTER SET utf8mb4
DEFAULT COLLATE utf8mb4_unicode_ci;


-- create access for data analyst
CREATE USER 'data_analyst'@'%'
IDENTIFIED BY 'password';

GRANT SELECT ON olist_database.*
TO 'data_analyst'@'%';
	