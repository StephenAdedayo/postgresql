-- db -> schema -> table -> rows

-- if not exists is going to prevent an error if the schema is created already
CREATE SCHEMA IF NOT EXISTS basics;

-- to create uuid primary keys
CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- query
-- thi gets the view of all the schemas in the databse
SELECT schema_name
FROM information_schema.schemata
ORDER BY schema_name;