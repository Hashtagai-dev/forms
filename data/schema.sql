-- forms: PostgreSQL 16 reference schema.
CREATE EXTENSION IF NOT EXISTS citext;

CREATE OR REPLACE FUNCTION gen_uuid_v7() RETURNS uuid AS $$
  SELECT encode(set_bit(set_bit(overlay(uuid_send(gen_random_uuid()) PLACING
    substring(int8send(floor(extract(epoch FROM clock_timestamp()) * 1000)::bigint) FROM 3)
    FROM 1 FOR 6), 52, 1), 53, 1), 'hex')::uuid;
$$ LANGUAGE sql VOLATILE;

CREATE TABLE workspaces (
  id    uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  name  text NOT NULL
);

CREATE TABLE users (
  id     uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  email  citext NOT NULL UNIQUE,
  name   text NOT NULL
);

CREATE TABLE workspace_members (
  workspace_id  uuid NOT NULL REFERENCES workspaces(id) ON DELETE CASCADE,
  user_id       uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  role          text NOT NULL CHECK (role IN ('owner','admin','editor','viewer')),
  PRIMARY KEY (workspace_id, user_id)
);

CREATE TABLE forms (
  id                    uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  workspace_id          uuid NOT NULL REFERENCES workspaces(id) ON DELETE CASCADE,
  title                 text NOT NULL,
  slug                  text NOT NULL UNIQUE DEFAULT substr(md5(random()::text), 1, 10),   -- public URL id
  draft_definition      jsonb NOT NULL DEFAULT '{"questions":[],"logic":[],"hiddenFields":[],"endings":[]}',
  draft_updated_at      timestamptz NOT NULL DEFAULT now(),
  published_version_id  uuid,
  status                text NOT NULL DEFAULT 'draft' CHECK (status IN ('draft','live','closed')),
  close_at              timestamptz,
  max_responses         int CHECK (max_responses > 0),
  settings              jsonb NOT NULL DEFAULT '{}',
  created_by            uuid REFERENCES users(id) ON DELETE SET NULL,
  created_at            timestamptz NOT NULL DEFAULT now(),
  deleted_at            timestamptz
);
CREATE INDEX forms_workspace_idx ON forms (workspace_id, created_at DESC) WHERE deleted_at IS NULL;

CREATE TABLE form_versions (
  id            uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  form_id       uuid NOT NULL REFERENCES forms(id) ON DELETE CASCADE,
  number        int NOT NULL,
  definition    jsonb NOT NULL CHECK (jsonb_typeof(definition -> 'questions') = 'array'),
  published_by  uuid REFERENCES users(id) ON DELETE SET NULL,
  published_at  timestamptz NOT NULL DEFAULT now(),
  UNIQUE (form_id, number),
  UNIQUE (form_id, id)
);
ALTER TABLE forms ADD CONSTRAINT forms_published_version_fk
  FOREIGN KEY (id, published_version_id) REFERENCES form_versions(form_id, id);
ALTER TABLE forms ADD CONSTRAINT forms_live_needs_version CHECK (status = 'draft' OR published_version_id IS NOT NULL);

CREATE OR REPLACE FUNCTION forbid_version_update() RETURNS trigger AS $$
BEGIN RAISE EXCEPTION 'form versions are immutable'; END $$ LANGUAGE plpgsql;
CREATE TRIGGER form_versions_immutable BEFORE UPDATE ON form_versions
  FOR EACH ROW EXECUTE FUNCTION forbid_version_update();

CREATE TABLE responses (
  id                 uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  form_id            uuid NOT NULL,
  version_id         uuid NOT NULL,
  status             text NOT NULL DEFAULT 'in_progress' CHECK (status IN ('in_progress','completed')),
  answers            jsonb NOT NULL DEFAULT '{}',
  path               text[] NOT NULL DEFAULT '{}',      -- question ids shown, in order (replayed by the server)
  hidden             jsonb NOT NULL DEFAULT '{}',       -- hidden fields from the URL
  meta               jsonb NOT NULL DEFAULT '{}',       -- device, language, utm (no IP)
  resume_token_hash  text NOT NULL,
  started_at         timestamptz NOT NULL DEFAULT now(),
  updated_at         timestamptz NOT NULL DEFAULT now(),
  completed_at       timestamptz,
  duration_s         int,
  FOREIGN KEY (form_id, version_id) REFERENCES form_versions(form_id, id) ON DELETE CASCADE,
  CHECK ((status = 'completed') = (completed_at IS NOT NULL))
);
CREATE INDEX responses_form_idx ON responses (form_id, started_at DESC);
CREATE INDEX responses_completed_idx ON responses (form_id, completed_at) WHERE status = 'completed';

CREATE TABLE form_daily_stats (
  form_id  uuid NOT NULL REFERENCES forms(id) ON DELETE CASCADE,
  day      date NOT NULL,
  views    int NOT NULL DEFAULT 0,
  PRIMARY KEY (form_id, day)
);

CREATE TABLE files (
  id           uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  form_id      uuid NOT NULL REFERENCES forms(id) ON DELETE CASCADE,
  storage_key  text NOT NULL UNIQUE,
  name         text NOT NULL,
  mime         text NOT NULL,
  size_bytes   bigint NOT NULL CHECK (size_bytes > 0),
  scan_status  text NOT NULL DEFAULT 'pending' CHECK (scan_status IN ('pending','clean','infected')),
  created_at   timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE response_files (
  response_id  uuid NOT NULL REFERENCES responses(id) ON DELETE CASCADE,
  question_id  text NOT NULL,
  file_id      uuid NOT NULL REFERENCES files(id) ON DELETE CASCADE,
  PRIMARY KEY (response_id, file_id)
);

CREATE TABLE integrations (
  id         uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  form_id    uuid NOT NULL REFERENCES forms(id) ON DELETE CASCADE,
  type       text NOT NULL CHECK (type IN ('webhook','email','slack','google_sheets')),
  config     jsonb NOT NULL,                     -- secrets inside are encrypted by the app
  enabled    boolean NOT NULL DEFAULT true
);

CREATE TABLE integration_deliveries (
  id              uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  integration_id  uuid NOT NULL REFERENCES integrations(id) ON DELETE CASCADE,
  response_id     uuid NOT NULL REFERENCES responses(id) ON DELETE CASCADE,
  status          text NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','succeeded','failed')),
  attempts        int NOT NULL DEFAULT 0,
  last_error      text,
  UNIQUE (integration_id, response_id)
);

-- Drop-off per question for one version: how many responses reached each question on their path.
CREATE OR REPLACE FUNCTION question_reach(p_version uuid)
RETURNS TABLE (question_id text, question_number int, reached bigint, completed bigint) AS $$
  SELECT q.question ->> 'id', q.ord::int,
         count(r.id) FILTER (WHERE (q.question ->> 'id') = ANY(r.path)),
         count(r.id) FILTER (WHERE (q.question ->> 'id') = ANY(r.path) AND r.status = 'completed')
    FROM form_versions v
    CROSS JOIN LATERAL jsonb_array_elements(v.definition -> 'questions') WITH ORDINALITY AS q(question, ord)
    LEFT JOIN responses r ON r.version_id = v.id
   WHERE v.id = p_version
   GROUP BY q.question ->> 'id', q.ord
   ORDER BY q.ord;
$$ LANGUAGE sql STABLE;
