-- Read-only role for the Grafana "Postgres" datasource.
-- Roles are not in pg_dump backups, we gotta run this once on every new server as the superuser.
-- Then set the password: \password grafana_ro  (value = GF_POSTGRES_PASSWORD in .env)

CREATE ROLE grafana_ro LOGIN CONNECTION LIMIT 3;
ALTER ROLE grafana_ro SET statement_timeout = '30s';
ALTER ROLE grafana_ro SET temp_file_limit = '2GB';

GRANT USAGE ON SCHEMA public TO grafana_ro;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO grafana_ro;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO grafana_ro;
GRANT pg_monitor TO grafana_ro;

REVOKE CREATE ON SCHEMA public FROM PUBLIC;
REVOKE TEMP ON DATABASE "wise-old-man" FROM PUBLIC;

-- To omit a table from this role, do:
-- REVOKE SELECT ON some_table FROM grafana_ro;