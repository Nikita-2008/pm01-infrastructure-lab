-- S2-02 · Вариант 2.3, LT-23 (LogiTrans / Склад №3)

CREATE SCHEMA IF NOT EXISTS s2_lt;

CREATE TABLE IF NOT EXISTS s2_lt.shipments (
    id SERIAL PRIMARY KEY,
    tracking TEXT NOT NULL,
    destination TEXT NOT NULL
);

DO $$
BEGIN
   IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 's2_reader') THEN
      CREATE ROLE s2_reader LOGIN;
   END IF;
   IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 's2_editor') THEN
      CREATE ROLE s2_editor LOGIN;
   END IF;
END
$$;

GRANT USAGE ON SCHEMA s2_lt TO s2_reader, s2_editor;
GRANT SELECT ON s2_lt.shipments TO s2_reader, s2_editor;
GRANT INSERT, UPDATE ON s2_lt.shipments TO s2_editor;
GRANT USAGE, SELECT ON SEQUENCE s2_lt.shipments_id_seq TO s2_editor;