--
-- PostgreSQL database dump
--

\restrict YHKpPbCNKJuQHJy0KgeF5zPHgVKrZeEOQCunmfKYBET9VWZMmqHKKrCteNpOSjC

-- Dumped from database version 17.6
-- Dumped by pg_dump version 18.4

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: auth; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA auth;


ALTER SCHEMA auth OWNER TO supabase_admin;

--
-- Name: extensions; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA extensions;


ALTER SCHEMA extensions OWNER TO postgres;

--
-- Name: graphql; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA graphql;


ALTER SCHEMA graphql OWNER TO supabase_admin;

--
-- Name: graphql_public; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA graphql_public;


ALTER SCHEMA graphql_public OWNER TO supabase_admin;

--
-- Name: pgbouncer; Type: SCHEMA; Schema: -; Owner: pgbouncer
--

CREATE SCHEMA pgbouncer;


ALTER SCHEMA pgbouncer OWNER TO pgbouncer;

--
-- Name: realtime; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA realtime;


ALTER SCHEMA realtime OWNER TO supabase_admin;

--
-- Name: storage; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA storage;


ALTER SCHEMA storage OWNER TO supabase_admin;

--
-- Name: vault; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA vault;


ALTER SCHEMA vault OWNER TO supabase_admin;

--
-- Name: pg_stat_statements; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_stat_statements WITH SCHEMA extensions;


--
-- Name: EXTENSION pg_stat_statements; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pg_stat_statements IS 'track planning and execution statistics of all SQL statements executed';


--
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA extensions;


--
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


--
-- Name: supabase_vault; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS supabase_vault WITH SCHEMA vault;


--
-- Name: EXTENSION supabase_vault; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION supabase_vault IS 'Supabase Vault Extension';


--
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA extensions;


--
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


--
-- Name: aal_level; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.aal_level AS ENUM (
    'aal1',
    'aal2',
    'aal3'
);


ALTER TYPE auth.aal_level OWNER TO supabase_auth_admin;

--
-- Name: code_challenge_method; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.code_challenge_method AS ENUM (
    's256',
    'plain'
);


ALTER TYPE auth.code_challenge_method OWNER TO supabase_auth_admin;

--
-- Name: factor_status; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.factor_status AS ENUM (
    'unverified',
    'verified'
);


ALTER TYPE auth.factor_status OWNER TO supabase_auth_admin;

--
-- Name: factor_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.factor_type AS ENUM (
    'totp',
    'webauthn',
    'phone'
);


ALTER TYPE auth.factor_type OWNER TO supabase_auth_admin;

--
-- Name: oauth_authorization_status; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_authorization_status AS ENUM (
    'pending',
    'approved',
    'denied',
    'expired'
);


ALTER TYPE auth.oauth_authorization_status OWNER TO supabase_auth_admin;

--
-- Name: oauth_client_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_client_type AS ENUM (
    'public',
    'confidential'
);


ALTER TYPE auth.oauth_client_type OWNER TO supabase_auth_admin;

--
-- Name: oauth_registration_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_registration_type AS ENUM (
    'dynamic',
    'manual'
);


ALTER TYPE auth.oauth_registration_type OWNER TO supabase_auth_admin;

--
-- Name: oauth_response_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_response_type AS ENUM (
    'code'
);


ALTER TYPE auth.oauth_response_type OWNER TO supabase_auth_admin;

--
-- Name: one_time_token_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.one_time_token_type AS ENUM (
    'confirmation_token',
    'reauthentication_token',
    'recovery_token',
    'email_change_token_new',
    'email_change_token_current',
    'phone_change_token'
);


ALTER TYPE auth.one_time_token_type OWNER TO supabase_auth_admin;

--
-- Name: action; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.action AS ENUM (
    'INSERT',
    'UPDATE',
    'DELETE',
    'TRUNCATE',
    'ERROR'
);


ALTER TYPE realtime.action OWNER TO supabase_admin;

--
-- Name: equality_op; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.equality_op AS ENUM (
    'eq',
    'neq',
    'lt',
    'lte',
    'gt',
    'gte',
    'in',
    'like',
    'ilike',
    'is',
    'match',
    'imatch',
    'isdistinct'
);


ALTER TYPE realtime.equality_op OWNER TO supabase_admin;

--
-- Name: user_defined_filter; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.user_defined_filter AS (
	column_name text,
	op realtime.equality_op,
	value text,
	negate boolean
);


ALTER TYPE realtime.user_defined_filter OWNER TO supabase_admin;

--
-- Name: wal_column; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.wal_column AS (
	name text,
	type_name text,
	type_oid oid,
	value jsonb,
	is_pkey boolean,
	is_selectable boolean
);


ALTER TYPE realtime.wal_column OWNER TO supabase_admin;

--
-- Name: wal_rls; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.wal_rls AS (
	wal jsonb,
	is_rls_enabled boolean,
	subscription_ids uuid[],
	errors text[]
);


ALTER TYPE realtime.wal_rls OWNER TO supabase_admin;

--
-- Name: buckettype; Type: TYPE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TYPE storage.buckettype AS ENUM (
    'STANDARD',
    'ANALYTICS',
    'VECTOR'
);


ALTER TYPE storage.buckettype OWNER TO supabase_storage_admin;

--
-- Name: email(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.email() RETURNS text
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.email', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'email')
  )::text
$$;


ALTER FUNCTION auth.email() OWNER TO supabase_auth_admin;

--
-- Name: FUNCTION email(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.email() IS 'Deprecated. Use auth.jwt() -> ''email'' instead.';


--
-- Name: jwt(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.jwt() RETURNS jsonb
    LANGUAGE sql STABLE
    AS $$
  select 
    coalesce(
        nullif(current_setting('request.jwt.claim', true), ''),
        nullif(current_setting('request.jwt.claims', true), '')
    )::jsonb
$$;


ALTER FUNCTION auth.jwt() OWNER TO supabase_auth_admin;

--
-- Name: role(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.role() RETURNS text
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.role', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'role')
  )::text
$$;


ALTER FUNCTION auth.role() OWNER TO supabase_auth_admin;

--
-- Name: FUNCTION role(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.role() IS 'Deprecated. Use auth.jwt() -> ''role'' instead.';


--
-- Name: uid(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.uid() RETURNS uuid
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.sub', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'sub')
  )::uuid
$$;


ALTER FUNCTION auth.uid() OWNER TO supabase_auth_admin;

--
-- Name: FUNCTION uid(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.uid() IS 'Deprecated. Use auth.jwt() -> ''sub'' instead.';


--
-- Name: grant_pg_cron_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.grant_pg_cron_access() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  IF EXISTS (
    SELECT
    FROM pg_event_trigger_ddl_commands() AS ev
    JOIN pg_extension AS ext
    ON ev.objid = ext.oid
    WHERE ext.extname = 'pg_cron'
  )
  THEN
    grant usage on schema cron to postgres with grant option;

    alter default privileges in schema cron grant all on tables to postgres with grant option;
    alter default privileges in schema cron grant all on functions to postgres with grant option;
    alter default privileges in schema cron grant all on sequences to postgres with grant option;

    alter default privileges for user supabase_admin in schema cron grant all
        on sequences to postgres with grant option;
    alter default privileges for user supabase_admin in schema cron grant all
        on tables to postgres with grant option;
    alter default privileges for user supabase_admin in schema cron grant all
        on functions to postgres with grant option;

    grant all privileges on all tables in schema cron to postgres with grant option;
    revoke all on table cron.job from postgres;
    grant select on table cron.job to postgres with grant option;
  END IF;
END;
$$;


ALTER FUNCTION extensions.grant_pg_cron_access() OWNER TO supabase_admin;

--
-- Name: FUNCTION grant_pg_cron_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_cron_access() IS 'Grants access to pg_cron';


--
-- Name: grant_pg_graphql_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.grant_pg_graphql_access() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $_$
begin
    if not exists (
        select 1
        from pg_event_trigger_ddl_commands() ev
        join pg_catalog.pg_extension e on ev.objid = e.oid
        where e.extname = 'pg_graphql'
    ) then
        return;
    end if;

    drop function if exists graphql_public.graphql;
    create or replace function graphql_public.graphql(
        "operationName" text default null,
        query text default null,
        variables jsonb default null,
        extensions jsonb default null
    )
        returns jsonb
        language sql
    as $$
        select graphql.resolve(
            query := query,
            variables := coalesce(variables, '{}'),
            "operationName" := "operationName",
            extensions := extensions
        );
    $$;

    -- Attach the wrapper to the extension so DROP EXTENSION cascades to it,
    -- which in turn triggers set_graphql_placeholder to reinstall the "not enabled" stub.
    alter extension pg_graphql add function graphql_public.graphql(text, text, jsonb, jsonb);

    grant usage on schema graphql to postgres, anon, authenticated, service_role;
    grant execute on function graphql.resolve to postgres, anon, authenticated, service_role;
    grant usage on schema graphql to postgres with grant option;
    grant usage on schema graphql_public to postgres with grant option;
end;
$_$;


ALTER FUNCTION extensions.grant_pg_graphql_access() OWNER TO supabase_admin;

--
-- Name: FUNCTION grant_pg_graphql_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_graphql_access() IS 'Grants access to pg_graphql';


--
-- Name: grant_pg_net_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.grant_pg_net_access() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  IF EXISTS (
    SELECT 1
    FROM pg_event_trigger_ddl_commands() AS ev
    JOIN pg_extension AS ext
    ON ev.objid = ext.oid
    WHERE ext.extname = 'pg_net'
  )
  THEN
    IF NOT EXISTS (
      SELECT 1
      FROM pg_roles
      WHERE rolname = 'supabase_functions_admin'
    )
    THEN
      CREATE USER supabase_functions_admin NOINHERIT CREATEROLE LOGIN NOREPLICATION;
    END IF;

    GRANT USAGE ON SCHEMA net TO supabase_functions_admin, postgres, anon, authenticated, service_role;

    IF EXISTS (
      SELECT FROM pg_extension
      WHERE extname = 'pg_net'
      -- all versions in use on existing projects as of 2025-02-20
      -- version 0.12.0 onwards don't need these applied
      AND extversion IN ('0.2', '0.6', '0.7', '0.7.1', '0.8', '0.10.0', '0.11.0')
    ) THEN
      ALTER function net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) SECURITY DEFINER;
      ALTER function net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) SECURITY DEFINER;

      ALTER function net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) SET search_path = net;
      ALTER function net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) SET search_path = net;

      REVOKE ALL ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) FROM PUBLIC;
      REVOKE ALL ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) FROM PUBLIC;

      GRANT EXECUTE ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) TO supabase_functions_admin, postgres, anon, authenticated, service_role;
      GRANT EXECUTE ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) TO supabase_functions_admin, postgres, anon, authenticated, service_role;
    END IF;
  END IF;
END;
$$;


ALTER FUNCTION extensions.grant_pg_net_access() OWNER TO supabase_admin;

--
-- Name: FUNCTION grant_pg_net_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_net_access() IS 'Grants access to pg_net';


--
-- Name: pgrst_ddl_watch(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.pgrst_ddl_watch() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
  cmd record;
BEGIN
  FOR cmd IN SELECT * FROM pg_event_trigger_ddl_commands()
  LOOP
    IF cmd.command_tag IN (
      'CREATE SCHEMA', 'ALTER SCHEMA'
    , 'CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO', 'ALTER TABLE'
    , 'CREATE FOREIGN TABLE', 'ALTER FOREIGN TABLE'
    , 'CREATE VIEW', 'ALTER VIEW'
    , 'CREATE MATERIALIZED VIEW', 'ALTER MATERIALIZED VIEW'
    , 'CREATE FUNCTION', 'ALTER FUNCTION'
    , 'CREATE TRIGGER'
    , 'CREATE TYPE', 'ALTER TYPE'
    , 'CREATE RULE'
    , 'COMMENT'
    )
    -- don't notify in case of CREATE TEMP table or other objects created on pg_temp
    AND cmd.schema_name is distinct from 'pg_temp'
    THEN
      NOTIFY pgrst, 'reload schema';
    END IF;
  END LOOP;
END; $$;


ALTER FUNCTION extensions.pgrst_ddl_watch() OWNER TO supabase_admin;

--
-- Name: pgrst_drop_watch(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.pgrst_drop_watch() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
  obj record;
BEGIN
  FOR obj IN SELECT * FROM pg_event_trigger_dropped_objects()
  LOOP
    IF obj.object_type IN (
      'schema'
    , 'table'
    , 'foreign table'
    , 'view'
    , 'materialized view'
    , 'function'
    , 'trigger'
    , 'type'
    , 'rule'
    )
    AND obj.is_temporary IS false -- no pg_temp objects
    THEN
      NOTIFY pgrst, 'reload schema';
    END IF;
  END LOOP;
END; $$;


ALTER FUNCTION extensions.pgrst_drop_watch() OWNER TO supabase_admin;

--
-- Name: set_graphql_placeholder(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.set_graphql_placeholder() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $_$
    DECLARE
    graphql_is_dropped bool;
    BEGIN
    graphql_is_dropped = (
        SELECT ev.schema_name = 'graphql_public'
        FROM pg_event_trigger_dropped_objects() AS ev
        WHERE ev.schema_name = 'graphql_public'
    );

    IF graphql_is_dropped
    THEN
        create or replace function graphql_public.graphql(
            "operationName" text default null,
            query text default null,
            variables jsonb default null,
            extensions jsonb default null
        )
            returns jsonb
            language plpgsql
        as $$
            DECLARE
                server_version float;
            BEGIN
                server_version = (SELECT (SPLIT_PART((select version()), ' ', 2))::float);

                IF server_version >= 14 THEN
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql extension is not enabled.'
                            )
                        )
                    );
                ELSE
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql is only available on projects running Postgres 14 onwards.'
                            )
                        )
                    );
                END IF;
            END;
        $$;
    END IF;

    END;
$_$;


ALTER FUNCTION extensions.set_graphql_placeholder() OWNER TO supabase_admin;

--
-- Name: FUNCTION set_graphql_placeholder(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.set_graphql_placeholder() IS 'Reintroduces placeholder function for graphql_public.graphql';


--
-- Name: graphql(text, text, jsonb, jsonb); Type: FUNCTION; Schema: graphql_public; Owner: supabase_admin
--

CREATE FUNCTION graphql_public.graphql("operationName" text DEFAULT NULL::text, query text DEFAULT NULL::text, variables jsonb DEFAULT NULL::jsonb, extensions jsonb DEFAULT NULL::jsonb) RETURNS jsonb
    LANGUAGE plpgsql
    AS $$
            DECLARE
                server_version float;
            BEGIN
                server_version = (SELECT (SPLIT_PART((select version()), ' ', 2))::float);

                IF server_version >= 14 THEN
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql extension is not enabled.'
                            )
                        )
                    );
                ELSE
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql is only available on projects running Postgres 14 onwards.'
                            )
                        )
                    );
                END IF;
            END;
        $$;


ALTER FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) OWNER TO supabase_admin;

--
-- Name: get_auth(text); Type: FUNCTION; Schema: pgbouncer; Owner: supabase_admin
--

CREATE FUNCTION pgbouncer.get_auth(p_usename text) RETURNS TABLE(username text, password text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $_$
  BEGIN
      RAISE DEBUG 'PgBouncer auth request: %', p_usename;

      RETURN QUERY
      SELECT
          rolname::text,
          CASE WHEN rolvaliduntil < now()
              THEN null
              ELSE rolpassword::text
          END
      FROM pg_authid
      WHERE rolname=$1 and rolcanlogin;
  END;
  $_$;


ALTER FUNCTION pgbouncer.get_auth(p_usename text) OWNER TO supabase_admin;

--
-- Name: check_product_availability(uuid); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.check_product_availability(p_product_id uuid) RETURNS TABLE(available boolean, missing_ingredient character varying, required_qty numeric, available_qty numeric)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        CASE 
            WHEN COALESCE(ing.stock, 0) >= ri.quantity_required THEN true
            ELSE false
        END as available,
        COALESCE(ing.name, 'Unknown') as missing_ingredient,
        ri.quantity_required as required_qty,
        COALESCE(ing.stock, 0) as available_qty
    FROM recipe_ingredients ri
    JOIN recipes r ON ri.recipe_id = r.id
    LEFT JOIN ingredients ing ON ri.ingredient_id = ing.id
    WHERE r.product_id = p_product_id;
END;
$$;


ALTER FUNCTION public.check_product_availability(p_product_id uuid) OWNER TO postgres;

--
-- Name: get_daily_revenue(date); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.get_daily_revenue(p_date date DEFAULT CURRENT_DATE) RETURNS TABLE(total_revenue numeric, order_count integer, avg_ticket numeric)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        COALESCE(SUM(o.total), 0) as total_revenue,
        COUNT(o.id)::INTEGER as order_count,
        CASE 
            WHEN COUNT(o.id) > 0 THEN COALESCE(SUM(o.total), 0) / COUNT(o.id)
            ELSE 0
        END as avg_ticket
    FROM orders o
    WHERE DATE(o.paid_at) = p_date
    AND o.status = 'paid';
END;
$$;


ALTER FUNCTION public.get_daily_revenue(p_date date) OWNER TO postgres;

--
-- Name: apply_rls(jsonb, integer); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer DEFAULT (1024 * 1024)) RETURNS SETOF realtime.wal_rls
    LANGUAGE plpgsql
    AS $$
declare
    -- Regclass of the table e.g. public.notes
    entity_ regclass = (quote_ident(wal ->> 'schema') || '.' || quote_ident(wal ->> 'table'))::regclass;

    -- I, U, D, T: insert, update ...
    action realtime.action = (
        case wal ->> 'action'
            when 'I' then 'INSERT'
            when 'U' then 'UPDATE'
            when 'D' then 'DELETE'
            else 'ERROR'
        end
    );

    -- Is row level security enabled for the table
    is_rls_enabled bool = relrowsecurity from pg_class where oid = entity_;

    subscriptions realtime.subscription[] = array_agg(subs)
        from
            realtime.subscription subs
        where
            subs.entity = entity_
            -- Filter by action early - only get subscriptions interested in this action
            -- action_filter column can be: '*' (all), 'INSERT', 'UPDATE', or 'DELETE'
            and (subs.action_filter = '*' or subs.action_filter = action::text);

    -- Subscription vars
    working_role regrole;
    working_selected_columns text[];
    claimed_role regrole;
    claims jsonb;

    subscription_id uuid;
    subscription_has_access bool;
    visible_to_subscription_ids uuid[] = '{}';

    -- structured info for wal's columns
    columns realtime.wal_column[];
    -- previous identity values for update/delete
    old_columns realtime.wal_column[];

    error_record_exceeds_max_size boolean = octet_length(wal::text) > max_record_bytes;

    -- Primary jsonb output for record
    output jsonb;

    -- Loop record for iterating unique roles (outer loop)
    role_record record;
    -- Loop record for iterating unique selected_columns within a role (inner loop)
    cols_record record;
    -- Subscription ids visible at the role level (before fanning out by selected_columns)
    visible_role_sub_ids uuid[] = '{}';

begin
    perform set_config('role', null, true);

    columns =
        array_agg(
            (
                x->>'name',
                x->>'type',
                x->>'typeoid',
                realtime.cast(
                    (x->'value') #>> '{}',
                    coalesce(
                        (x->>'typeoid')::regtype, -- null when wal2json version <= 2.4
                        (x->>'type')::regtype
                    )
                ),
                (pks ->> 'name') is not null,
                true
            )::realtime.wal_column
        )
        from
            jsonb_array_elements(wal -> 'columns') x
            left join jsonb_array_elements(wal -> 'pk') pks
                on (x ->> 'name') = (pks ->> 'name');

    old_columns =
        array_agg(
            (
                x->>'name',
                x->>'type',
                x->>'typeoid',
                realtime.cast(
                    (x->'value') #>> '{}',
                    coalesce(
                        (x->>'typeoid')::regtype, -- null when wal2json version <= 2.4
                        (x->>'type')::regtype
                    )
                ),
                (pks ->> 'name') is not null,
                true
            )::realtime.wal_column
        )
        from
            jsonb_array_elements(wal -> 'identity') x
            left join jsonb_array_elements(wal -> 'pk') pks
                on (x ->> 'name') = (pks ->> 'name');

    for role_record in
        select claims_role
        from (select distinct claims_role from unnest(subscriptions)) t
        order by claims_role::text
    loop
        working_role := role_record.claims_role;

        -- Update `is_selectable` for columns and old_columns (once per role)
        columns =
            array_agg(
                (
                    c.name,
                    c.type_name,
                    c.type_oid,
                    c.value,
                    c.is_pkey,
                    pg_catalog.has_column_privilege(working_role, entity_, c.name, 'SELECT')
                )::realtime.wal_column
            )
            from
                unnest(columns) c;

        old_columns =
                array_agg(
                    (
                        c.name,
                        c.type_name,
                        c.type_oid,
                        c.value,
                        c.is_pkey,
                        pg_catalog.has_column_privilege(working_role, entity_, c.name, 'SELECT')
                    )::realtime.wal_column
                )
                from
                    unnest(old_columns) c;

        if action <> 'DELETE' and count(1) = 0 from unnest(columns) c where c.is_pkey then
            -- Fan out 400 error per distinct selected_columns for this role
            for cols_record in
                select selected_columns
                from (select distinct selected_columns from unnest(subscriptions) s where s.claims_role = working_role) t
                order by coalesce(array_to_string(selected_columns, ','), '')
            loop
                working_selected_columns := cols_record.selected_columns;
                return next (
                    jsonb_build_object(
                        'schema', wal ->> 'schema',
                        'table', wal ->> 'table',
                        'type', action
                    ),
                    is_rls_enabled,
                    (select array_agg(s.subscription_id) from unnest(subscriptions) as s where s.claims_role = working_role and (s.selected_columns is not distinct from working_selected_columns)),
                    array['Error 400: Bad Request, no primary key']
                )::realtime.wal_rls;
            end loop;

        -- The claims role does not have SELECT permission to the primary key of entity
        elsif action <> 'DELETE' and sum(c.is_selectable::int) <> count(1) from unnest(columns) c where c.is_pkey then
            -- Fan out 401 error per distinct selected_columns for this role
            for cols_record in
                select selected_columns
                from (select distinct selected_columns from unnest(subscriptions) s where s.claims_role = working_role) t
                order by coalesce(array_to_string(selected_columns, ','), '')
            loop
                working_selected_columns := cols_record.selected_columns;
                return next (
                    jsonb_build_object(
                        'schema', wal ->> 'schema',
                        'table', wal ->> 'table',
                        'type', action
                    ),
                    is_rls_enabled,
                    (select array_agg(s.subscription_id) from unnest(subscriptions) as s where s.claims_role = working_role and (s.selected_columns is not distinct from working_selected_columns)),
                    array['Error 401: Unauthorized']
                )::realtime.wal_rls;
            end loop;

        else
            -- Create the prepared statement (once per role)
            if is_rls_enabled and action <> 'DELETE' then
                if (select 1 from pg_prepared_statements where name = 'walrus_rls_stmt' limit 1) > 0 then
                    deallocate walrus_rls_stmt;
                end if;
                execute realtime.build_prepared_statement_sql('walrus_rls_stmt', entity_, columns);
            end if;

            -- Collect all visible subscription IDs for this role (filter check + RLS check)
            visible_role_sub_ids = '{}';

            for subscription_id, claims in (
                    select
                        subs.subscription_id,
                        subs.claims
                    from
                        unnest(subscriptions) subs
                    where
                        subs.entity = entity_
                        and subs.claims_role = working_role
                        and (
                            realtime.is_visible_through_filters(columns, subs.filters)
                            or (
                              action = 'DELETE'
                              and realtime.is_visible_through_filters(old_columns, subs.filters)
                            )
                        )
            ) loop

                if not is_rls_enabled or action = 'DELETE' then
                    visible_role_sub_ids = visible_role_sub_ids || subscription_id;
                else
                    -- Check if RLS allows the role to see the record
                    perform
                        -- Trim leading and trailing quotes from working_role because set_config
                        -- doesn't recognize the role as valid if they are included
                        set_config('role', trim(both '"' from working_role::text), true),
                        set_config('request.jwt.claims', claims::text, true);

                    execute 'execute walrus_rls_stmt' into subscription_has_access;

                    if subscription_has_access then
                        visible_role_sub_ids = visible_role_sub_ids || subscription_id;
                    end if;
                end if;
            end loop;

            perform set_config('role', null, true);

            -- Inner loop: per distinct selected_columns for this role
            for cols_record in
                select selected_columns
                from (select distinct selected_columns from unnest(subscriptions) s where s.claims_role = working_role) t
                order by coalesce(array_to_string(selected_columns, ','), '')
            loop
                working_selected_columns := cols_record.selected_columns;

                output = jsonb_build_object(
                    'schema', wal ->> 'schema',
                    'table', wal ->> 'table',
                    'type', action,
                    'commit_timestamp', to_char(
                        ((wal ->> 'timestamp')::timestamptz at time zone 'utc'),
                        'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'
                    ),
                    'columns', (
                        select
                            jsonb_agg(
                                jsonb_build_object(
                                    'name', pa.attname,
                                    'type', pt.typname
                                )
                                order by pa.attnum asc
                            )
                        from
                            pg_attribute pa
                            join pg_type pt
                                on pa.atttypid = pt.oid
                            left join (
                                select unnest(conkey) as pkey_attnum
                                from pg_constraint
                                where conrelid = entity_ and contype = 'p'
                            ) pk on pk.pkey_attnum = pa.attnum
                        where
                            attrelid = entity_
                            and attnum > 0
                            and pg_catalog.has_column_privilege(working_role, entity_, pa.attname, 'SELECT')
                            and (working_selected_columns is null or pa.attname = any(working_selected_columns) or pk.pkey_attnum is not null)
                    )
                )
                -- Add "record" key for insert and update
                || case
                    when action in ('INSERT', 'UPDATE') then
                        jsonb_build_object(
                            'record',
                            (
                                select
                                    jsonb_object_agg(
                                        -- if unchanged toast, get column name and value from old record
                                        coalesce((c).name, (oc).name),
                                        case
                                            when (c).name is null then (oc).value
                                            else (c).value
                                        end
                                    )
                                from
                                    unnest(columns) c
                                    full outer join unnest(old_columns) oc
                                        on (c).name = (oc).name
                                where
                                    coalesce((c).is_selectable, (oc).is_selectable)
                                    and (working_selected_columns is null or coalesce((c).name, (oc).name) = any(working_selected_columns) or coalesce((c).is_pkey, (oc).is_pkey))
                                    and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                            )
                        )
                    else '{}'::jsonb
                end
                -- Add "old_record" key for update and delete
                || case
                    when action = 'UPDATE' then
                        jsonb_build_object(
                                'old_record',
                                (
                                    select jsonb_object_agg((c).name, (c).value)
                                    from unnest(old_columns) c
                                    where
                                        (c).is_selectable
                                        and (working_selected_columns is null or (c).name = any(working_selected_columns) or (c).is_pkey)
                                        and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                                )
                            )
                    when action = 'DELETE' then
                        jsonb_build_object(
                            'old_record',
                            (
                                select jsonb_object_agg((c).name, (c).value)
                                from unnest(old_columns) c
                                where
                                    (c).is_selectable
                                    and (working_selected_columns is null or (c).name = any(working_selected_columns) or (c).is_pkey)
                                    and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                                    and ( not is_rls_enabled or (c).is_pkey ) -- if RLS enabled, we can't secure deletes so filter to pkey
                            )
                        )
                    else '{}'::jsonb
                end;

                -- Filter visible_role_sub_ids to those matching the current selected_columns group
                visible_to_subscription_ids = coalesce(
                    (
                        select array_agg(s.subscription_id)
                        from unnest(subscriptions) s
                        where s.claims_role = working_role
                          and (s.selected_columns is not distinct from working_selected_columns)
                          and s.subscription_id = any(visible_role_sub_ids)
                    ),
                    '{}'::uuid[]
                );

                return next (
                    output,
                    is_rls_enabled,
                    visible_to_subscription_ids,
                    case
                        when error_record_exceeds_max_size then array['Error 413: Payload Too Large']
                        else '{}'
                    end
                )::realtime.wal_rls;
            end loop;

        end if;
    end loop;

    perform set_config('role', null, true);
end;
$$;


ALTER FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) OWNER TO supabase_admin;

--
-- Name: broadcast_changes(text, text, text, text, text, record, record, text); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text DEFAULT 'ROW'::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
    -- Declare a variable to hold the JSONB representation of the row
    row_data jsonb := '{}'::jsonb;
BEGIN
    IF level = 'STATEMENT' THEN
        RAISE EXCEPTION 'function can only be triggered for each row, not for each statement';
    END IF;
    -- Check the operation type and handle accordingly
    IF operation = 'INSERT' OR operation = 'UPDATE' OR operation = 'DELETE' THEN
        row_data := jsonb_build_object('old_record', OLD, 'record', NEW, 'operation', operation, 'table', table_name, 'schema', table_schema);
        PERFORM realtime.send (row_data, event_name, topic_name);
    ELSE
        RAISE EXCEPTION 'Unexpected operation type: %', operation;
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Failed to process the row: %', SQLERRM;
END;

$$;


ALTER FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) OWNER TO supabase_admin;

--
-- Name: build_prepared_statement_sql(text, regclass, realtime.wal_column[]); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) RETURNS text
    LANGUAGE sql
    AS $$
      /*
      Builds a sql string that, if executed, creates a prepared statement to
      tests retrive a row from *entity* by its primary key columns.
      Example
          select realtime.build_prepared_statement_sql('public.notes', '{"id"}'::text[], '{"bigint"}'::text[])
      */
          select
      'prepare ' || prepared_statement_name || ' as
          select
              exists(
                  select
                      1
                  from
                      ' || entity || '
                  where
                      ' || string_agg(quote_ident(pkc.name) || '=' || quote_nullable(pkc.value #>> '{}') , ' and ') || '
              )'
          from
              unnest(columns) pkc
          where
              pkc.is_pkey
          group by
              entity
      $$;


ALTER FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) OWNER TO supabase_admin;

--
-- Name: cast(text, regtype); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime."cast"(val text, type_ regtype) RETURNS jsonb
    LANGUAGE plpgsql IMMUTABLE
    AS $$
declare
  res jsonb;
begin
  if type_::text = 'bytea' then
    return to_jsonb(val);
  end if;
  execute format('select to_jsonb(%L::'|| type_::text || ')', val) into res;
  return res;
end
$$;


ALTER FUNCTION realtime."cast"(val text, type_ regtype) OWNER TO supabase_admin;

--
-- Name: check_equality_op(realtime.equality_op, regtype, text, text); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) RETURNS boolean
    LANGUAGE plpgsql IMMUTABLE
    AS $$
/*
Casts *val_1* and *val_2* as type *type_* and check the *op* condition for truthiness
*/
declare
    op_symbol text = (
        case
            when op = 'eq' then '='
            when op = 'neq' then '!='
            when op = 'lt' then '<'
            when op = 'lte' then '<='
            when op = 'gt' then '>'
            when op = 'gte' then '>='
            when op = 'in' then '= any'
            else 'UNKNOWN OP'
        end
    );
    res boolean;
begin
    execute format(
        'select %L::'|| type_::text || ' ' || op_symbol
        || ' ( %L::'
        || (
            case
                when op = 'in' then type_::text || '[]'
                else type_::text end
        )
        || ')', val_1, val_2) into res;
    return res;
end;
$$;


ALTER FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) OWNER TO supabase_admin;

--
-- Name: check_equality_op(realtime.equality_op, regtype, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) RETURNS boolean
    LANGUAGE plpgsql STABLE
    AS $$
declare
    op_symbol text;
    res boolean;
begin
    -- IS DISTINCT FROM / IS NOT DISTINCT FROM: infix, both sides typed literals
    if op = 'isdistinct' then
        execute format(
            'select %L::%s %s %L::%s',
            val_1,
            type_::text,
            case when negate then 'IS NOT DISTINCT FROM' else 'IS DISTINCT FROM' end,
            val_2,
            type_::text
        ) into res;
        return res;
    end if;

    -- IS requires a keyword RHS (NULL, TRUE, FALSE, UNKNOWN), not a typed literal
    if op = 'is' then
        if val_2 not in ('null', 'true', 'false', 'unknown') then
            raise exception 'invalid value for is filter: must be null, true, false, or unknown';
        end if;
        execute format(
            'select %L::%s %s %s',
            val_1,
            type_::text,
            case when negate then 'IS NOT' else 'IS' end,
            upper(val_2)
        ) into res;
        return res;
    end if;

    op_symbol = case
        when op = 'eq'    then '='
        when op = 'neq'   then '!='
        when op = 'lt'    then '<'
        when op = 'lte'   then '<='
        when op = 'gt'    then '>'
        when op = 'gte'   then '>='
        when op = 'in'    then '= any'
        when op = 'like'   then 'LIKE'
        when op = 'ilike'  then 'ILIKE'
        when op = 'match'  then '~'
        when op = 'imatch' then '~*'
        else null
    end;

    if op_symbol is null then
        raise exception 'unsupported equality operator: %', op::text;
    end if;

    execute format(
        'select %L::%s %s (%L::%s)',
        val_1,
        type_::text,
        op_symbol,
        val_2,
        case when op = 'in' then type_::text || '[]' else type_::text end
    ) into res;

    return case when negate then not res else res end;
end;
$$;


ALTER FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) OWNER TO supabase_admin;

--
-- Name: is_visible_through_filters(realtime.wal_column[], realtime.user_defined_filter[]); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
    select
        filters is null
        or array_length(filters, 1) is null
        or coalesce(
            count(col.name) = count(1)
            and sum(
                realtime.check_equality_op(
                    op:=f.op,
                    type_:=coalesce(col.type_oid::regtype, col.type_name::regtype),
                    val_1:=col.value #>> '{}',
                    val_2:=f.value,
                    negate:=coalesce(f.negate, false)
                )::int
            ) filter (where col.name is not null) = count(col.name),
            false
        )
    from
        unnest(filters) f
        left join unnest(columns) col
            on f.column_name = col.name;
$$;


ALTER FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) OWNER TO supabase_admin;

--
-- Name: list_changes(name, name, integer, integer); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) RETURNS TABLE(wal jsonb, is_rls_enabled boolean, subscription_ids uuid[], errors text[], slot_changes_count bigint)
    LANGUAGE sql
    SET log_min_messages TO 'fatal'
    AS $$
  WITH pub AS (
    SELECT
      concat_ws(
        ',',
        CASE WHEN bool_or(pubinsert) THEN 'insert' ELSE NULL END,
        CASE WHEN bool_or(pubupdate) THEN 'update' ELSE NULL END,
        CASE WHEN bool_or(pubdelete) THEN 'delete' ELSE NULL END
      ) AS w2j_actions,
      coalesce(
        string_agg(
          realtime.quote_wal2json(format('%I.%I', schemaname, tablename)::regclass),
          ','
        ) filter (WHERE ppt.tablename IS NOT NULL),
        ''
      ) AS w2j_add_tables
    FROM pg_publication pp
    LEFT JOIN pg_publication_tables ppt ON pp.pubname = ppt.pubname
    WHERE pp.pubname = publication
    GROUP BY pp.pubname
    LIMIT 1
  ),
  -- MATERIALIZED ensures pg_logical_slot_get_changes is called exactly once
  w2j AS MATERIALIZED (
    SELECT x.*, pub.w2j_add_tables
    FROM pub,
         pg_logical_slot_get_changes(
           slot_name, null, max_changes,
           'include-pk', 'true',
           'include-transaction', 'false',
           'include-timestamp', 'true',
           'include-type-oids', 'true',
           'format-version', '2',
           'actions', pub.w2j_actions,
           'add-tables', pub.w2j_add_tables
         ) x
  ),
  slot_count AS (
    SELECT count(*)::bigint AS cnt
    FROM w2j
    WHERE w2j.w2j_add_tables <> ''
  ),
  rls_filtered AS (
    SELECT xyz.wal, xyz.is_rls_enabled, xyz.subscription_ids, xyz.errors
    FROM w2j,
         realtime.apply_rls(
           wal := w2j.data::jsonb,
           max_record_bytes := max_record_bytes
         ) xyz(wal, is_rls_enabled, subscription_ids, errors)
    WHERE w2j.w2j_add_tables <> ''
      AND xyz.subscription_ids[1] IS NOT NULL
  )
  SELECT rf.wal, rf.is_rls_enabled, rf.subscription_ids, rf.errors, sc.cnt
  FROM rls_filtered rf, slot_count sc

  UNION ALL

  SELECT null, null, null, null, sc.cnt
  FROM slot_count sc
  WHERE NOT EXISTS (SELECT 1 FROM rls_filtered)
$$;


ALTER FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) OWNER TO supabase_admin;

--
-- Name: quote_wal2json(regclass); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.quote_wal2json(entity regclass) RETURNS text
    LANGUAGE sql IMMUTABLE STRICT
    AS $$
  SELECT
    realtime.wal2json_escape_identifier(nsp.nspname::text)
    || '.'
    || realtime.wal2json_escape_identifier(pc.relname::text)
  FROM pg_class pc
  JOIN pg_namespace nsp ON pc.relnamespace = nsp.oid
  WHERE pc.oid = entity
$$;


ALTER FUNCTION realtime.quote_wal2json(entity regclass) OWNER TO supabase_admin;

--
-- Name: send(jsonb, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean DEFAULT true) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
  generated_id uuid;
  final_payload jsonb;
BEGIN
  BEGIN
    generated_id := gen_random_uuid();

    -- Check if payload has an 'id' key, if not, add the generated UUID
    IF payload ? 'id' THEN
      final_payload := payload;
    ELSE
      final_payload := jsonb_set(payload, '{id}', to_jsonb(generated_id));
    END IF;

    -- Set the topic configuration
    EXECUTE format('SET LOCAL realtime.topic TO %L', topic);

    INSERT INTO realtime.messages (id, payload, event, topic, private, extension)
    VALUES (generated_id, final_payload, event, topic, private, 'broadcast');
  EXCEPTION
    WHEN OTHERS THEN
      RAISE WARNING 'WarnSendingBroadcastMessage: %', SQLERRM;
  END;
END;
$$;


ALTER FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) OWNER TO supabase_admin;

--
-- Name: send_binary(bytea, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean DEFAULT true) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
  generated_id uuid;
BEGIN
  BEGIN
    generated_id := gen_random_uuid();

    EXECUTE format('SET LOCAL realtime.topic TO %L', topic);

    INSERT INTO realtime.messages (id, binary_payload, event, topic, private, extension)
    VALUES (generated_id, payload, event, topic, private, 'broadcast');
  EXCEPTION
    WHEN OTHERS THEN
      RAISE WARNING 'WarnSendingBroadcastMessage: %', SQLERRM;
  END;
END;
$$;


ALTER FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean) OWNER TO supabase_admin;

--
-- Name: subscription_check_filters(); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.subscription_check_filters() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
declare
    col_names text[] = coalesce(
            array_agg(a.attname order by a.attnum),
            '{}'::text[]
        )
        from
            pg_catalog.pg_attribute a
        where
            a.attrelid = new.entity
            and a.attnum > 0
            and not a.attisdropped
            and pg_catalog.has_column_privilege(
                (new.claims ->> 'role'),
                a.attrelid,
                a.attnum,
                'SELECT'
            );
    filter realtime.user_defined_filter;
    col_type regtype;
    in_val jsonb;
    selected_col text;
begin
    for filter in select * from unnest(new.filters) loop
        if not filter.column_name = any(col_names) then
            raise exception 'invalid column for filter %', filter.column_name;
        end if;

        col_type = (
            select atttypid::regtype
            from pg_catalog.pg_attribute
            where attrelid = new.entity
                  and attname = filter.column_name
        );
        if col_type is null then
            raise exception 'failed to lookup type for column %', filter.column_name;
        end if;

        if filter.op = 'in'::realtime.equality_op then
            in_val = realtime.cast(filter.value, (col_type::text || '[]')::regtype);
            if coalesce(jsonb_array_length(in_val), 0) > 100 then
                raise exception 'too many values for `in` filter. Maximum 100';
            end if;
        elsif filter.op = 'is'::realtime.equality_op then
            -- `is` requires a keyword RHS rather than a typed literal
            if filter.value not in ('null', 'true', 'false', 'unknown') then
                raise exception 'invalid value for is filter: must be null, true, false, or unknown';
            end if;
            -- IS NULL works for any type, but IS TRUE/FALSE/UNKNOWN require a boolean
            -- operand. Reject the non-null keywords on non-boolean columns here so they
            -- don't abort apply_rls at WAL time.
            if filter.value <> 'null' and col_type <> 'boolean'::regtype then
                raise exception 'is % filter requires a boolean column, got %', filter.value, col_type::text;
            end if;
        elsif filter.op in ('like'::realtime.equality_op, 'ilike'::realtime.equality_op) then
            -- like/ilike apply the text pattern operator (~~); reject column types that
            -- have no such operator instead of failing at WAL time
            if not exists (
                select 1 from pg_catalog.pg_operator
                where oprname = '~~' and oprleft = col_type
            ) then
                raise exception 'operator % requires a text-compatible column type, got %', filter.op::text, col_type::text;
            end if;
        elsif filter.op in ('match'::realtime.equality_op, 'imatch'::realtime.equality_op) then
            -- match/imatch apply the regex operators ~ / ~*; reject column types that have
            -- no such operator (e.g. integer) instead of failing at WAL time, mirroring the
            -- like/ilike guard above.
            if not exists (
                select 1 from pg_catalog.pg_operator
                where oprname = case when filter.op = 'imatch'::realtime.equality_op then '~*' else '~' end
                  and oprleft = col_type
                  and oprright = col_type
                  and oprresult = 'boolean'::regtype
            ) then
                raise exception 'operator % requires a text-compatible column type, got %', filter.op::text, col_type::text;
            end if;
            -- validate the regex eagerly so a bad pattern is rejected here, not inside
            -- apply_rls where it would abort the WAL stream for the entity
            begin
                perform '' ~ filter.value;
            exception when others then
                raise exception 'invalid regular expression for % filter: %', filter.op::text, sqlerrm;
            end;
        else
            -- eq/neq/lt/lte/gt/gte: value must be coercable to the type
            perform realtime.cast(filter.value, col_type);
        end if;
    end loop;

    if new.selected_columns is not null then
        for selected_col in select * from unnest(new.selected_columns) loop
            if not selected_col = any(col_names) then
                raise exception 'invalid column for select %', selected_col;
            end if;
        end loop;
    end if;

    -- Apply consistent order to filters so the unique constraint can't be tricked by a
    -- different filter order. negate is part of the sort key.
    new.filters = coalesce(
        array_agg(f order by f.column_name, f.op, f.value, f.negate),
        '{}'
    ) from unnest(new.filters) f;

    new.selected_columns = (
        select array_agg(c order by c)
        from unnest(new.selected_columns) c
    );

    return new;
end;
$$;


ALTER FUNCTION realtime.subscription_check_filters() OWNER TO supabase_admin;

--
-- Name: to_regrole(text); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.to_regrole(role_name text) RETURNS regrole
    LANGUAGE sql IMMUTABLE
    AS $$ select role_name::regrole $$;


ALTER FUNCTION realtime.to_regrole(role_name text) OWNER TO supabase_admin;

--
-- Name: topic(); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.topic() RETURNS text
    LANGUAGE sql STABLE
    AS $$
select nullif(current_setting('realtime.topic', true), '')::text;
$$;


ALTER FUNCTION realtime.topic() OWNER TO supabase_realtime_admin;

--
-- Name: wal2json_escape_identifier(text); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.wal2json_escape_identifier(name text) RETURNS text
    LANGUAGE sql IMMUTABLE STRICT
    AS $$
  -- Prefix `\`, `,`, `.`, and any whitespace with `\`
  SELECT regexp_replace(name, '([\\,.[:space:]])', '\\\1', 'g')
$$;


ALTER FUNCTION realtime.wal2json_escape_identifier(name text) OWNER TO supabase_admin;

--
-- Name: allow_any_operation(text[]); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.allow_any_operation(expected_operations text[]) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
  WITH current_operation AS (
    SELECT storage.operation() AS raw_operation
  ),
  normalized AS (
    SELECT CASE
      WHEN raw_operation LIKE 'storage.%' THEN substr(raw_operation, 9)
      ELSE raw_operation
    END AS current_operation
    FROM current_operation
  )
  SELECT EXISTS (
    SELECT 1
    FROM normalized n
    CROSS JOIN LATERAL unnest(expected_operations) AS expected_operation
    WHERE expected_operation IS NOT NULL
      AND expected_operation <> ''
      AND n.current_operation = CASE
        WHEN expected_operation LIKE 'storage.%' THEN substr(expected_operation, 9)
        ELSE expected_operation
      END
  );
$$;


ALTER FUNCTION storage.allow_any_operation(expected_operations text[]) OWNER TO supabase_storage_admin;

--
-- Name: allow_only_operation(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.allow_only_operation(expected_operation text) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
  WITH current_operation AS (
    SELECT storage.operation() AS raw_operation
  ),
  normalized AS (
    SELECT
      CASE
        WHEN raw_operation LIKE 'storage.%' THEN substr(raw_operation, 9)
        ELSE raw_operation
      END AS current_operation,
      CASE
        WHEN expected_operation LIKE 'storage.%' THEN substr(expected_operation, 9)
        ELSE expected_operation
      END AS requested_operation
    FROM current_operation
  )
  SELECT CASE
    WHEN requested_operation IS NULL OR requested_operation = '' THEN FALSE
    ELSE COALESCE(current_operation = requested_operation, FALSE)
  END
  FROM normalized;
$$;


ALTER FUNCTION storage.allow_only_operation(expected_operation text) OWNER TO supabase_storage_admin;

--
-- Name: can_insert_object(text, text, uuid, jsonb); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.can_insert_object(bucketid text, name text, owner uuid, metadata jsonb) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
  INSERT INTO "storage"."objects" ("bucket_id", "name", "owner", "metadata") VALUES (bucketid, name, owner, metadata);
  -- hack to rollback the successful insert
  RAISE sqlstate 'PT200' using
  message = 'ROLLBACK',
  detail = 'rollback successful insert';
END
$$;


ALTER FUNCTION storage.can_insert_object(bucketid text, name text, owner uuid, metadata jsonb) OWNER TO supabase_storage_admin;

--
-- Name: enforce_bucket_name_length(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.enforce_bucket_name_length() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
begin
    if length(new.name) > 100 then
        raise exception 'bucket name "%" is too long (% characters). Max is 100.', new.name, length(new.name);
    end if;
    return new;
end;
$$;


ALTER FUNCTION storage.enforce_bucket_name_length() OWNER TO supabase_storage_admin;

--
-- Name: extension(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.extension(name text) RETURNS text
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
    _filename text;
BEGIN
    -- Split on "/" to get path segments
    SELECT string_to_array(name, '/') INTO _parts;
    -- Get the last path segment (the actual filename)
    SELECT _parts[array_length(_parts, 1)] INTO _filename;
    -- Extract extension: reverse, split on '.', then reverse again
    RETURN reverse(split_part(reverse(_filename), '.', 1));
END
$$;


ALTER FUNCTION storage.extension(name text) OWNER TO supabase_storage_admin;

--
-- Name: filename(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.filename(name text) RETURNS text
    LANGUAGE plpgsql
    AS $$
DECLARE
_parts text[];
BEGIN
	select string_to_array(name, '/') into _parts;
	return _parts[array_length(_parts,1)];
END
$$;


ALTER FUNCTION storage.filename(name text) OWNER TO supabase_storage_admin;

--
-- Name: foldername(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.foldername(name text) RETURNS text[]
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
BEGIN
    -- Split on "/" to get path segments
    SELECT string_to_array(name, '/') INTO _parts;
    -- Return everything except the last segment
    RETURN _parts[1 : array_length(_parts,1) - 1];
END
$$;


ALTER FUNCTION storage.foldername(name text) OWNER TO supabase_storage_admin;

--
-- Name: get_common_prefix(text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.get_common_prefix(p_key text, p_prefix text, p_delimiter text) RETURNS text
    LANGUAGE sql IMMUTABLE
    AS $$
SELECT CASE
    WHEN position(p_delimiter IN substring(p_key FROM length(p_prefix) + 1)) > 0
    THEN left(p_key, length(p_prefix) + position(p_delimiter IN substring(p_key FROM length(p_prefix) + 1)))
    ELSE NULL
END;
$$;


ALTER FUNCTION storage.get_common_prefix(p_key text, p_prefix text, p_delimiter text) OWNER TO supabase_storage_admin;

--
-- Name: get_size_by_bucket(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.get_size_by_bucket() RETURNS TABLE(size bigint, bucket_id text)
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    return query
        select sum((metadata->>'size')::bigint)::bigint as size, obj.bucket_id
        from "storage".objects as obj
        group by obj.bucket_id;
END
$$;


ALTER FUNCTION storage.get_size_by_bucket() OWNER TO supabase_storage_admin;

--
-- Name: list_multipart_uploads_with_delimiter(text, text, text, integer, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.list_multipart_uploads_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer DEFAULT 100, next_key_token text DEFAULT ''::text, next_upload_token text DEFAULT ''::text) RETURNS TABLE(key text, id text, created_at timestamp with time zone)
    LANGUAGE plpgsql
    AS $_$
BEGIN
    RETURN QUERY EXECUTE
        'SELECT DISTINCT ON(key COLLATE "C") * from (
            SELECT
                CASE
                    WHEN position($2 IN substring(key from length($1) + 1)) > 0 THEN
                        substring(key from 1 for length($1) + position($2 IN substring(key from length($1) + 1)))
                    ELSE
                        key
                END AS key, id, created_at
            FROM
                storage.s3_multipart_uploads
            WHERE
                bucket_id = $5 AND
                key ILIKE $1 || ''%'' AND
                CASE
                    WHEN $4 != '''' AND $6 = '''' THEN
                        CASE
                            WHEN position($2 IN substring(key from length($1) + 1)) > 0 THEN
                                substring(key from 1 for length($1) + position($2 IN substring(key from length($1) + 1))) COLLATE "C" > $4
                            ELSE
                                key COLLATE "C" > $4
                            END
                    ELSE
                        true
                END AND
                CASE
                    WHEN $6 != '''' THEN
                        id COLLATE "C" > $6
                    ELSE
                        true
                    END
            ORDER BY
                key COLLATE "C" ASC, created_at ASC) as e order by key COLLATE "C" LIMIT $3'
        USING prefix_param, delimiter_param, max_keys, next_key_token, bucket_id, next_upload_token;
END;
$_$;


ALTER FUNCTION storage.list_multipart_uploads_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer, next_key_token text, next_upload_token text) OWNER TO supabase_storage_admin;

--
-- Name: list_objects_with_delimiter(text, text, text, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.list_objects_with_delimiter(_bucket_id text, prefix_param text, delimiter_param text, max_keys integer DEFAULT 100, start_after text DEFAULT ''::text, next_token text DEFAULT ''::text, sort_order text DEFAULT 'asc'::text) RETURNS TABLE(name text, id uuid, metadata jsonb, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_peek_name TEXT;
    v_current RECORD;
    v_common_prefix TEXT;

    -- Configuration
    v_is_asc BOOLEAN;
    v_prefix TEXT;
    v_start TEXT;
    v_upper_bound TEXT;
    v_file_batch_size INT;

    -- Seek state
    v_next_seek TEXT;
    v_count INT := 0;

    -- Dynamic SQL for batch query only
    v_batch_query TEXT;

BEGIN
    -- ========================================================================
    -- INITIALIZATION
    -- ========================================================================
    v_is_asc := lower(coalesce(sort_order, 'asc')) = 'asc';
    v_prefix := coalesce(prefix_param, '');
    v_start := CASE WHEN coalesce(next_token, '') <> '' THEN next_token ELSE coalesce(start_after, '') END;
    v_file_batch_size := LEAST(GREATEST(max_keys * 2, 100), 1000);

    -- Calculate upper bound for prefix filtering (bytewise, using COLLATE "C")
    IF v_prefix = '' THEN
        v_upper_bound := NULL;
    ELSIF right(v_prefix, 1) = delimiter_param THEN
        v_upper_bound := left(v_prefix, -1) || chr(ascii(delimiter_param) + 1);
    ELSE
        v_upper_bound := left(v_prefix, -1) || chr(ascii(right(v_prefix, 1)) + 1);
    END IF;

    -- Build batch query (dynamic SQL - called infrequently, amortized over many rows)
    IF v_is_asc THEN
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" >= $2 ' ||
                'AND o.name COLLATE "C" < $3 ORDER BY o.name COLLATE "C" ASC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" >= $2 ' ||
                'ORDER BY o.name COLLATE "C" ASC LIMIT $4';
        END IF;
    ELSE
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" < $2 ' ||
                'AND o.name COLLATE "C" >= $3 ORDER BY o.name COLLATE "C" DESC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" < $2 ' ||
                'ORDER BY o.name COLLATE "C" DESC LIMIT $4';
        END IF;
    END IF;

    -- ========================================================================
    -- SEEK INITIALIZATION: Determine starting position
    -- ========================================================================
    IF v_start = '' THEN
        IF v_is_asc THEN
            v_next_seek := v_prefix;
        ELSE
            -- DESC without cursor: find the last item in range
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_next_seek FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_prefix AND o.name COLLATE "C" < v_upper_bound
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSIF v_prefix <> '' THEN
                SELECT o.name INTO v_next_seek FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_prefix
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_next_seek FROM storage.objects o
                WHERE o.bucket_id = _bucket_id
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            END IF;

            IF v_next_seek IS NOT NULL THEN
                v_next_seek := v_next_seek || delimiter_param;
            ELSE
                RETURN;
            END IF;
        END IF;
    ELSE
        -- Cursor provided: determine if it refers to a folder or leaf
        IF EXISTS (
            SELECT 1 FROM storage.objects o
            WHERE o.bucket_id = _bucket_id
              AND o.name COLLATE "C" LIKE v_start || delimiter_param || '%'
            LIMIT 1
        ) THEN
            -- Cursor refers to a folder
            IF v_is_asc THEN
                v_next_seek := v_start || chr(ascii(delimiter_param) + 1);
            ELSE
                v_next_seek := v_start || delimiter_param;
            END IF;
        ELSE
            -- Cursor refers to a leaf object
            IF v_is_asc THEN
                v_next_seek := v_start || delimiter_param;
            ELSE
                v_next_seek := v_start;
            END IF;
        END IF;
    END IF;

    -- ========================================================================
    -- MAIN LOOP: Hybrid peek-then-batch algorithm
    -- Uses STATIC SQL for peek (hot path) and DYNAMIC SQL for batch
    -- ========================================================================
    LOOP
        EXIT WHEN v_count >= max_keys;

        -- STEP 1: PEEK using STATIC SQL (plan cached, very fast)
        IF v_is_asc THEN
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_next_seek AND o.name COLLATE "C" < v_upper_bound
                ORDER BY o.name COLLATE "C" ASC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_next_seek
                ORDER BY o.name COLLATE "C" ASC LIMIT 1;
            END IF;
        ELSE
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek AND o.name COLLATE "C" >= v_prefix
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSIF v_prefix <> '' THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek AND o.name COLLATE "C" >= v_prefix
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            END IF;
        END IF;

        EXIT WHEN v_peek_name IS NULL;

        -- STEP 2: Check if this is a FOLDER or FILE
        v_common_prefix := storage.get_common_prefix(v_peek_name, v_prefix, delimiter_param);

        IF v_common_prefix IS NOT NULL THEN
            -- FOLDER: Emit and skip to next folder (no heap access needed)
            name := rtrim(v_common_prefix, delimiter_param);
            id := NULL;
            updated_at := NULL;
            created_at := NULL;
            last_accessed_at := NULL;
            metadata := NULL;
            RETURN NEXT;
            v_count := v_count + 1;

            -- Advance seek past the folder range
            IF v_is_asc THEN
                v_next_seek := left(v_common_prefix, -1) || chr(ascii(delimiter_param) + 1);
            ELSE
                v_next_seek := v_common_prefix;
            END IF;
        ELSE
            -- FILE: Batch fetch using DYNAMIC SQL (overhead amortized over many rows)
            -- For ASC: upper_bound is the exclusive upper limit (< condition)
            -- For DESC: prefix is the inclusive lower limit (>= condition)
            FOR v_current IN EXECUTE v_batch_query USING _bucket_id, v_next_seek,
                CASE WHEN v_is_asc THEN COALESCE(v_upper_bound, v_prefix) ELSE v_prefix END, v_file_batch_size
            LOOP
                v_common_prefix := storage.get_common_prefix(v_current.name, v_prefix, delimiter_param);

                IF v_common_prefix IS NOT NULL THEN
                    -- Hit a folder: exit batch, let peek handle it
                    v_next_seek := v_current.name;
                    EXIT;
                END IF;

                -- Emit file
                name := v_current.name;
                id := v_current.id;
                updated_at := v_current.updated_at;
                created_at := v_current.created_at;
                last_accessed_at := v_current.last_accessed_at;
                metadata := v_current.metadata;
                RETURN NEXT;
                v_count := v_count + 1;

                -- Advance seek past this file
                IF v_is_asc THEN
                    v_next_seek := v_current.name || delimiter_param;
                ELSE
                    v_next_seek := v_current.name;
                END IF;

                EXIT WHEN v_count >= max_keys;
            END LOOP;
        END IF;
    END LOOP;
END;
$_$;


ALTER FUNCTION storage.list_objects_with_delimiter(_bucket_id text, prefix_param text, delimiter_param text, max_keys integer, start_after text, next_token text, sort_order text) OWNER TO supabase_storage_admin;

--
-- Name: operation(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.operation() RETURNS text
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    RETURN current_setting('storage.operation', true);
END;
$$;


ALTER FUNCTION storage.operation() OWNER TO supabase_storage_admin;

--
-- Name: protect_delete(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.protect_delete() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    -- Check if storage.allow_delete_query is set to 'true'
    IF COALESCE(current_setting('storage.allow_delete_query', true), 'false') != 'true' THEN
        RAISE EXCEPTION 'Direct deletion from storage tables is not allowed. Use the Storage API instead.'
            USING HINT = 'This prevents accidental data loss from orphaned objects.',
                  ERRCODE = '42501';
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION storage.protect_delete() OWNER TO supabase_storage_admin;

--
-- Name: search(text, text, integer, integer, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search(prefix text, bucketname text, limits integer DEFAULT 100, levels integer DEFAULT 1, offsets integer DEFAULT 0, search text DEFAULT ''::text, sortcolumn text DEFAULT 'name'::text, sortorder text DEFAULT 'asc'::text) RETURNS TABLE(name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_peek_name TEXT;
    v_current RECORD;
    v_common_prefix TEXT;
    v_delimiter CONSTANT TEXT := '/';

    -- Configuration
    v_limit INT;
    v_prefix TEXT;
    v_prefix_lower TEXT;
    v_is_asc BOOLEAN;
    v_order_by TEXT;
    v_sort_order TEXT;
    v_upper_bound TEXT;
    v_file_batch_size INT;

    -- Dynamic SQL for batch query only
    v_batch_query TEXT;

    -- Seek state
    v_next_seek TEXT;
    v_count INT := 0;
    v_skipped INT := 0;
BEGIN
    -- ========================================================================
    -- INITIALIZATION
    -- ========================================================================
    v_limit := LEAST(coalesce(limits, 100), 1500);
    v_prefix := coalesce(prefix, '') || coalesce(search, '');
    v_prefix_lower := lower(v_prefix);
    v_is_asc := lower(coalesce(sortorder, 'asc')) = 'asc';
    v_file_batch_size := LEAST(GREATEST(v_limit * 2, 100), 1000);

    -- Validate sort column
    CASE lower(coalesce(sortcolumn, 'name'))
        WHEN 'name' THEN v_order_by := 'name';
        WHEN 'updated_at' THEN v_order_by := 'updated_at';
        WHEN 'created_at' THEN v_order_by := 'created_at';
        WHEN 'last_accessed_at' THEN v_order_by := 'last_accessed_at';
        ELSE v_order_by := 'name';
    END CASE;

    v_sort_order := CASE WHEN v_is_asc THEN 'asc' ELSE 'desc' END;

    -- ========================================================================
    -- NON-NAME SORTING: Use path_tokens approach (unchanged)
    -- ========================================================================
    IF v_order_by != 'name' THEN
        RETURN QUERY EXECUTE format(
            $sql$
            WITH folders AS (
                SELECT path_tokens[$1] AS folder
                FROM storage.objects
                WHERE objects.name ILIKE $2 || '%%'
                  AND bucket_id = $3
                  AND array_length(objects.path_tokens, 1) <> $1
                GROUP BY folder
                ORDER BY folder %s
            )
            (SELECT folder AS "name",
                   NULL::uuid AS id,
                   NULL::timestamptz AS updated_at,
                   NULL::timestamptz AS created_at,
                   NULL::timestamptz AS last_accessed_at,
                   NULL::jsonb AS metadata FROM folders)
            UNION ALL
            (SELECT path_tokens[$1] AS "name",
                   id, updated_at, created_at, last_accessed_at, metadata
             FROM storage.objects
             WHERE objects.name ILIKE $2 || '%%'
               AND bucket_id = $3
               AND array_length(objects.path_tokens, 1) = $1
             ORDER BY %I %s)
            LIMIT $4 OFFSET $5
            $sql$, v_sort_order, v_order_by, v_sort_order
        ) USING levels, v_prefix, bucketname, v_limit, offsets;
        RETURN;
    END IF;

    -- ========================================================================
    -- NAME SORTING: Hybrid skip-scan with batch optimization
    -- ========================================================================

    -- Calculate upper bound for prefix filtering
    IF v_prefix_lower = '' THEN
        v_upper_bound := NULL;
    ELSIF right(v_prefix_lower, 1) = v_delimiter THEN
        v_upper_bound := left(v_prefix_lower, -1) || chr(ascii(v_delimiter) + 1);
    ELSE
        v_upper_bound := left(v_prefix_lower, -1) || chr(ascii(right(v_prefix_lower, 1)) + 1);
    END IF;

    -- Build batch query (dynamic SQL - called infrequently, amortized over many rows)
    IF v_is_asc THEN
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" >= $2 ' ||
                'AND lower(o.name) COLLATE "C" < $3 ORDER BY lower(o.name) COLLATE "C" ASC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" >= $2 ' ||
                'ORDER BY lower(o.name) COLLATE "C" ASC LIMIT $4';
        END IF;
    ELSE
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" < $2 ' ||
                'AND lower(o.name) COLLATE "C" >= $3 ORDER BY lower(o.name) COLLATE "C" DESC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" < $2 ' ||
                'ORDER BY lower(o.name) COLLATE "C" DESC LIMIT $4';
        END IF;
    END IF;

    -- Initialize seek position
    IF v_is_asc THEN
        v_next_seek := v_prefix_lower;
    ELSE
        -- DESC: find the last item in range first (static SQL)
        IF v_upper_bound IS NOT NULL THEN
            SELECT o.name INTO v_peek_name FROM storage.objects o
            WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_prefix_lower AND lower(o.name) COLLATE "C" < v_upper_bound
            ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
        ELSIF v_prefix_lower <> '' THEN
            SELECT o.name INTO v_peek_name FROM storage.objects o
            WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_prefix_lower
            ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
        ELSE
            SELECT o.name INTO v_peek_name FROM storage.objects o
            WHERE o.bucket_id = bucketname
            ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
        END IF;

        IF v_peek_name IS NOT NULL THEN
            v_next_seek := lower(v_peek_name) || v_delimiter;
        ELSE
            RETURN;
        END IF;
    END IF;

    -- ========================================================================
    -- MAIN LOOP: Hybrid peek-then-batch algorithm
    -- Uses STATIC SQL for peek (hot path) and DYNAMIC SQL for batch
    -- ========================================================================
    LOOP
        EXIT WHEN v_count >= v_limit;

        -- STEP 1: PEEK using STATIC SQL (plan cached, very fast)
        IF v_is_asc THEN
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_next_seek AND lower(o.name) COLLATE "C" < v_upper_bound
                ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_next_seek
                ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
            END IF;
        ELSE
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek AND lower(o.name) COLLATE "C" >= v_prefix_lower
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            ELSIF v_prefix_lower <> '' THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek AND lower(o.name) COLLATE "C" >= v_prefix_lower
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            END IF;
        END IF;

        EXIT WHEN v_peek_name IS NULL;

        -- STEP 2: Check if this is a FOLDER or FILE
        v_common_prefix := storage.get_common_prefix(lower(v_peek_name), v_prefix_lower, v_delimiter);

        IF v_common_prefix IS NOT NULL THEN
            -- FOLDER: Handle offset, emit if needed, skip to next folder
            IF v_skipped < offsets THEN
                v_skipped := v_skipped + 1;
            ELSE
                name := split_part(rtrim(storage.get_common_prefix(v_peek_name, v_prefix, v_delimiter), v_delimiter), v_delimiter, levels);
                id := NULL;
                updated_at := NULL;
                created_at := NULL;
                last_accessed_at := NULL;
                metadata := NULL;
                RETURN NEXT;
                v_count := v_count + 1;
            END IF;

            -- Advance seek past the folder range
            IF v_is_asc THEN
                v_next_seek := lower(left(v_common_prefix, -1)) || chr(ascii(v_delimiter) + 1);
            ELSE
                v_next_seek := lower(v_common_prefix);
            END IF;
        ELSE
            -- FILE: Batch fetch using DYNAMIC SQL (overhead amortized over many rows)
            -- For ASC: upper_bound is the exclusive upper limit (< condition)
            -- For DESC: prefix_lower is the inclusive lower limit (>= condition)
            FOR v_current IN EXECUTE v_batch_query
                USING bucketname, v_next_seek,
                    CASE WHEN v_is_asc THEN COALESCE(v_upper_bound, v_prefix_lower) ELSE v_prefix_lower END, v_file_batch_size
            LOOP
                v_common_prefix := storage.get_common_prefix(lower(v_current.name), v_prefix_lower, v_delimiter);

                IF v_common_prefix IS NOT NULL THEN
                    -- Hit a folder: exit batch, let peek handle it
                    v_next_seek := lower(v_current.name);
                    EXIT;
                END IF;

                -- Handle offset skipping
                IF v_skipped < offsets THEN
                    v_skipped := v_skipped + 1;
                ELSE
                    -- Emit file
                    name := split_part(v_current.name, v_delimiter, levels);
                    id := v_current.id;
                    updated_at := v_current.updated_at;
                    created_at := v_current.created_at;
                    last_accessed_at := v_current.last_accessed_at;
                    metadata := v_current.metadata;
                    RETURN NEXT;
                    v_count := v_count + 1;
                END IF;

                -- Advance seek past this file
                IF v_is_asc THEN
                    v_next_seek := lower(v_current.name) || v_delimiter;
                ELSE
                    v_next_seek := lower(v_current.name);
                END IF;

                EXIT WHEN v_count >= v_limit;
            END LOOP;
        END IF;
    END LOOP;
END;
$_$;


ALTER FUNCTION storage.search(prefix text, bucketname text, limits integer, levels integer, offsets integer, search text, sortcolumn text, sortorder text) OWNER TO supabase_storage_admin;

--
-- Name: search_by_timestamp(text, text, integer, integer, text, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search_by_timestamp(p_prefix text, p_bucket_id text, p_limit integer, p_level integer, p_start_after text, p_sort_order text, p_sort_column text, p_sort_column_after text) RETURNS TABLE(key text, name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_cursor_op text;
    v_query text;
    v_prefix text;
BEGIN
    v_prefix := coalesce(p_prefix, '');

    IF p_sort_order = 'asc' THEN
        v_cursor_op := '>';
    ELSE
        v_cursor_op := '<';
    END IF;

    v_query := format($sql$
        WITH raw_objects AS (
            SELECT
                o.name AS obj_name,
                o.id AS obj_id,
                o.updated_at AS obj_updated_at,
                o.created_at AS obj_created_at,
                o.last_accessed_at AS obj_last_accessed_at,
                o.metadata AS obj_metadata,
                storage.get_common_prefix(o.name, $1, '/') AS common_prefix
            FROM storage.objects o
            WHERE o.bucket_id = $2
              AND o.name COLLATE "C" LIKE $1 || '%%'
        ),
        -- Aggregate common prefixes (folders)
        -- Both created_at and updated_at use MIN(obj_created_at) to match the old prefixes table behavior
        aggregated_prefixes AS (
            SELECT
                rtrim(common_prefix, '/') AS name,
                NULL::uuid AS id,
                MIN(obj_created_at) AS updated_at,
                MIN(obj_created_at) AS created_at,
                NULL::timestamptz AS last_accessed_at,
                NULL::jsonb AS metadata,
                TRUE AS is_prefix
            FROM raw_objects
            WHERE common_prefix IS NOT NULL
            GROUP BY common_prefix
        ),
        leaf_objects AS (
            SELECT
                obj_name AS name,
                obj_id AS id,
                obj_updated_at AS updated_at,
                obj_created_at AS created_at,
                obj_last_accessed_at AS last_accessed_at,
                obj_metadata AS metadata,
                FALSE AS is_prefix
            FROM raw_objects
            WHERE common_prefix IS NULL
        ),
        combined AS (
            SELECT * FROM aggregated_prefixes
            UNION ALL
            SELECT * FROM leaf_objects
        ),
        filtered AS (
            SELECT *
            FROM combined
            WHERE (
                $5 = ''
                OR ROW(
                    date_trunc('milliseconds', %I),
                    name COLLATE "C"
                ) %s ROW(
                    COALESCE(NULLIF($6, '')::timestamptz, 'epoch'::timestamptz),
                    $5
                )
            )
        )
        SELECT
            split_part(name, '/', $3) AS key,
            name,
            id,
            updated_at,
            created_at,
            last_accessed_at,
            metadata
        FROM filtered
        ORDER BY
            COALESCE(date_trunc('milliseconds', %I), 'epoch'::timestamptz) %s,
            name COLLATE "C" %s
        LIMIT $4
    $sql$,
        p_sort_column,
        v_cursor_op,
        p_sort_column,
        p_sort_order,
        p_sort_order
    );

    RETURN QUERY EXECUTE v_query
    USING v_prefix, p_bucket_id, p_level, p_limit, p_start_after, p_sort_column_after;
END;
$_$;


ALTER FUNCTION storage.search_by_timestamp(p_prefix text, p_bucket_id text, p_limit integer, p_level integer, p_start_after text, p_sort_order text, p_sort_column text, p_sort_column_after text) OWNER TO supabase_storage_admin;

--
-- Name: search_v2(text, text, integer, integer, text, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search_v2(prefix text, bucket_name text, limits integer DEFAULT 100, levels integer DEFAULT 1, start_after text DEFAULT ''::text, sort_order text DEFAULT 'asc'::text, sort_column text DEFAULT 'name'::text, sort_column_after text DEFAULT ''::text) RETURNS TABLE(key text, name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $$
DECLARE
    v_sort_col text;
    v_sort_ord text;
    v_limit int;
BEGIN
    -- Cap limit to maximum of 1500 records
    v_limit := LEAST(coalesce(limits, 100), 1500);

    -- Validate and normalize sort_order
    v_sort_ord := lower(coalesce(sort_order, 'asc'));
    IF v_sort_ord NOT IN ('asc', 'desc') THEN
        v_sort_ord := 'asc';
    END IF;

    -- Validate and normalize sort_column
    v_sort_col := lower(coalesce(sort_column, 'name'));
    IF v_sort_col NOT IN ('name', 'updated_at', 'created_at') THEN
        v_sort_col := 'name';
    END IF;

    -- Route to appropriate implementation
    IF v_sort_col = 'name' THEN
        -- Use list_objects_with_delimiter for name sorting (most efficient: O(k * log n))
        RETURN QUERY
        SELECT
            split_part(l.name, '/', levels) AS key,
            l.name AS name,
            l.id,
            l.updated_at,
            l.created_at,
            l.last_accessed_at,
            l.metadata
        FROM storage.list_objects_with_delimiter(
            bucket_name,
            coalesce(prefix, ''),
            '/',
            v_limit,
            start_after,
            '',
            v_sort_ord
        ) l;
    ELSE
        -- Use aggregation approach for timestamp sorting
        -- Not efficient for large datasets but supports correct pagination
        RETURN QUERY SELECT * FROM storage.search_by_timestamp(
            prefix, bucket_name, v_limit, levels, start_after,
            v_sort_ord, v_sort_col, sort_column_after
        );
    END IF;
END;
$$;


ALTER FUNCTION storage.search_v2(prefix text, bucket_name text, limits integer, levels integer, start_after text, sort_order text, sort_column text, sort_column_after text) OWNER TO supabase_storage_admin;

--
-- Name: update_updated_at_column(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.update_updated_at_column() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = now();
    RETURN NEW; 
END;
$$;


ALTER FUNCTION storage.update_updated_at_column() OWNER TO supabase_storage_admin;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: audit_log_entries; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.audit_log_entries (
    instance_id uuid,
    id uuid NOT NULL,
    payload json,
    created_at timestamp with time zone,
    ip_address character varying(64) DEFAULT ''::character varying NOT NULL
);


ALTER TABLE auth.audit_log_entries OWNER TO supabase_auth_admin;

--
-- Name: TABLE audit_log_entries; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.audit_log_entries IS 'Auth: Audit trail for user actions.';


--
-- Name: custom_oauth_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.custom_oauth_providers (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    provider_type text NOT NULL,
    identifier text NOT NULL,
    name text NOT NULL,
    client_id text NOT NULL,
    client_secret text NOT NULL,
    acceptable_client_ids text[] DEFAULT '{}'::text[] NOT NULL,
    scopes text[] DEFAULT '{}'::text[] NOT NULL,
    pkce_enabled boolean DEFAULT true NOT NULL,
    attribute_mapping jsonb DEFAULT '{}'::jsonb NOT NULL,
    authorization_params jsonb DEFAULT '{}'::jsonb NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    email_optional boolean DEFAULT false NOT NULL,
    issuer text,
    discovery_url text,
    skip_nonce_check boolean DEFAULT false NOT NULL,
    cached_discovery jsonb,
    discovery_cached_at timestamp with time zone,
    authorization_url text,
    token_url text,
    userinfo_url text,
    jwks_uri text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    custom_claims_allowlist text[] DEFAULT '{}'::text[] NOT NULL,
    CONSTRAINT custom_oauth_providers_authorization_url_https CHECK (((authorization_url IS NULL) OR (authorization_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_authorization_url_length CHECK (((authorization_url IS NULL) OR (char_length(authorization_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_client_id_length CHECK (((char_length(client_id) >= 1) AND (char_length(client_id) <= 512))),
    CONSTRAINT custom_oauth_providers_discovery_url_length CHECK (((discovery_url IS NULL) OR (char_length(discovery_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_identifier_format CHECK ((identifier ~ '^[a-z0-9][a-z0-9:-]{0,48}[a-z0-9]$'::text)),
    CONSTRAINT custom_oauth_providers_issuer_length CHECK (((issuer IS NULL) OR ((char_length(issuer) >= 1) AND (char_length(issuer) <= 2048)))),
    CONSTRAINT custom_oauth_providers_jwks_uri_https CHECK (((jwks_uri IS NULL) OR (jwks_uri ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_jwks_uri_length CHECK (((jwks_uri IS NULL) OR (char_length(jwks_uri) <= 2048))),
    CONSTRAINT custom_oauth_providers_name_length CHECK (((char_length(name) >= 1) AND (char_length(name) <= 100))),
    CONSTRAINT custom_oauth_providers_oauth2_requires_endpoints CHECK (((provider_type <> 'oauth2'::text) OR ((authorization_url IS NOT NULL) AND (token_url IS NOT NULL) AND (userinfo_url IS NOT NULL)))),
    CONSTRAINT custom_oauth_providers_oidc_discovery_url_https CHECK (((provider_type <> 'oidc'::text) OR (discovery_url IS NULL) OR (discovery_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_oidc_issuer_https CHECK (((provider_type <> 'oidc'::text) OR (issuer IS NULL) OR (issuer ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_oidc_requires_issuer CHECK (((provider_type <> 'oidc'::text) OR (issuer IS NOT NULL))),
    CONSTRAINT custom_oauth_providers_provider_type_check CHECK ((provider_type = ANY (ARRAY['oauth2'::text, 'oidc'::text]))),
    CONSTRAINT custom_oauth_providers_token_url_https CHECK (((token_url IS NULL) OR (token_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_token_url_length CHECK (((token_url IS NULL) OR (char_length(token_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_userinfo_url_https CHECK (((userinfo_url IS NULL) OR (userinfo_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_userinfo_url_length CHECK (((userinfo_url IS NULL) OR (char_length(userinfo_url) <= 2048)))
);


ALTER TABLE auth.custom_oauth_providers OWNER TO supabase_auth_admin;

--
-- Name: flow_state; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.flow_state (
    id uuid NOT NULL,
    user_id uuid,
    auth_code text,
    code_challenge_method auth.code_challenge_method,
    code_challenge text,
    provider_type text NOT NULL,
    provider_access_token text,
    provider_refresh_token text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    authentication_method text NOT NULL,
    auth_code_issued_at timestamp with time zone,
    invite_token text,
    referrer text,
    oauth_client_state_id uuid,
    linking_target_id uuid,
    email_optional boolean DEFAULT false NOT NULL
);


ALTER TABLE auth.flow_state OWNER TO supabase_auth_admin;

--
-- Name: TABLE flow_state; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.flow_state IS 'Stores metadata for all OAuth/SSO login flows';


--
-- Name: identities; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.identities (
    provider_id text NOT NULL,
    user_id uuid NOT NULL,
    identity_data jsonb NOT NULL,
    provider text NOT NULL,
    last_sign_in_at timestamp with time zone,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    email text GENERATED ALWAYS AS (lower((identity_data ->> 'email'::text))) STORED,
    id uuid DEFAULT gen_random_uuid() NOT NULL
);


ALTER TABLE auth.identities OWNER TO supabase_auth_admin;

--
-- Name: TABLE identities; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.identities IS 'Auth: Stores identities associated to a user.';


--
-- Name: COLUMN identities.email; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.identities.email IS 'Auth: Email is a generated column that references the optional email property in the identity_data';


--
-- Name: instances; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.instances (
    id uuid NOT NULL,
    uuid uuid,
    raw_base_config text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone
);


ALTER TABLE auth.instances OWNER TO supabase_auth_admin;

--
-- Name: TABLE instances; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.instances IS 'Auth: Manages users across multiple sites.';


--
-- Name: mfa_amr_claims; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_amr_claims (
    session_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    authentication_method text NOT NULL,
    id uuid NOT NULL
);


ALTER TABLE auth.mfa_amr_claims OWNER TO supabase_auth_admin;

--
-- Name: TABLE mfa_amr_claims; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_amr_claims IS 'auth: stores authenticator method reference claims for multi factor authentication';


--
-- Name: mfa_challenges; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_challenges (
    id uuid NOT NULL,
    factor_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    verified_at timestamp with time zone,
    ip_address inet NOT NULL,
    otp_code text,
    web_authn_session_data jsonb
);


ALTER TABLE auth.mfa_challenges OWNER TO supabase_auth_admin;

--
-- Name: TABLE mfa_challenges; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_challenges IS 'auth: stores metadata about challenge requests made';


--
-- Name: mfa_factors; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_factors (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    friendly_name text,
    factor_type auth.factor_type NOT NULL,
    status auth.factor_status NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    secret text,
    phone text,
    last_challenged_at timestamp with time zone,
    web_authn_credential jsonb,
    web_authn_aaguid uuid,
    last_webauthn_challenge_data jsonb
);


ALTER TABLE auth.mfa_factors OWNER TO supabase_auth_admin;

--
-- Name: TABLE mfa_factors; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_factors IS 'auth: stores metadata about factors';


--
-- Name: COLUMN mfa_factors.last_webauthn_challenge_data; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.mfa_factors.last_webauthn_challenge_data IS 'Stores the latest WebAuthn challenge data including attestation/assertion for customer verification';


--
-- Name: oauth_authorizations; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_authorizations (
    id uuid NOT NULL,
    authorization_id text NOT NULL,
    client_id uuid NOT NULL,
    user_id uuid,
    redirect_uri text NOT NULL,
    scope text NOT NULL,
    state text,
    resource text,
    code_challenge text,
    code_challenge_method auth.code_challenge_method,
    response_type auth.oauth_response_type DEFAULT 'code'::auth.oauth_response_type NOT NULL,
    status auth.oauth_authorization_status DEFAULT 'pending'::auth.oauth_authorization_status NOT NULL,
    authorization_code text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone DEFAULT (now() + '00:03:00'::interval) NOT NULL,
    approved_at timestamp with time zone,
    nonce text,
    CONSTRAINT oauth_authorizations_authorization_code_length CHECK ((char_length(authorization_code) <= 255)),
    CONSTRAINT oauth_authorizations_code_challenge_length CHECK ((char_length(code_challenge) <= 128)),
    CONSTRAINT oauth_authorizations_expires_at_future CHECK ((expires_at > created_at)),
    CONSTRAINT oauth_authorizations_nonce_length CHECK ((char_length(nonce) <= 255)),
    CONSTRAINT oauth_authorizations_redirect_uri_length CHECK ((char_length(redirect_uri) <= 2048)),
    CONSTRAINT oauth_authorizations_resource_length CHECK ((char_length(resource) <= 2048)),
    CONSTRAINT oauth_authorizations_scope_length CHECK ((char_length(scope) <= 4096)),
    CONSTRAINT oauth_authorizations_state_length CHECK ((char_length(state) <= 4096))
);


ALTER TABLE auth.oauth_authorizations OWNER TO supabase_auth_admin;

--
-- Name: oauth_client_states; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_client_states (
    id uuid NOT NULL,
    provider_type text NOT NULL,
    code_verifier text,
    created_at timestamp with time zone NOT NULL
);


ALTER TABLE auth.oauth_client_states OWNER TO supabase_auth_admin;

--
-- Name: TABLE oauth_client_states; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.oauth_client_states IS 'Stores OAuth states for third-party provider authentication flows where Supabase acts as the OAuth client.';


--
-- Name: oauth_clients; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_clients (
    id uuid NOT NULL,
    client_secret_hash text,
    registration_type auth.oauth_registration_type NOT NULL,
    redirect_uris text NOT NULL,
    grant_types text NOT NULL,
    client_name text,
    client_uri text,
    logo_uri text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    deleted_at timestamp with time zone,
    client_type auth.oauth_client_type DEFAULT 'confidential'::auth.oauth_client_type NOT NULL,
    token_endpoint_auth_method text NOT NULL,
    CONSTRAINT oauth_clients_client_name_length CHECK ((char_length(client_name) <= 1024)),
    CONSTRAINT oauth_clients_client_uri_length CHECK ((char_length(client_uri) <= 2048)),
    CONSTRAINT oauth_clients_logo_uri_length CHECK ((char_length(logo_uri) <= 2048)),
    CONSTRAINT oauth_clients_token_endpoint_auth_method_check CHECK ((token_endpoint_auth_method = ANY (ARRAY['client_secret_basic'::text, 'client_secret_post'::text, 'none'::text])))
);


ALTER TABLE auth.oauth_clients OWNER TO supabase_auth_admin;

--
-- Name: oauth_consents; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_consents (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    client_id uuid NOT NULL,
    scopes text NOT NULL,
    granted_at timestamp with time zone DEFAULT now() NOT NULL,
    revoked_at timestamp with time zone,
    CONSTRAINT oauth_consents_revoked_after_granted CHECK (((revoked_at IS NULL) OR (revoked_at >= granted_at))),
    CONSTRAINT oauth_consents_scopes_length CHECK ((char_length(scopes) <= 2048)),
    CONSTRAINT oauth_consents_scopes_not_empty CHECK ((char_length(TRIM(BOTH FROM scopes)) > 0))
);


ALTER TABLE auth.oauth_consents OWNER TO supabase_auth_admin;

--
-- Name: one_time_tokens; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.one_time_tokens (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    token_type auth.one_time_token_type NOT NULL,
    token_hash text NOT NULL,
    relates_to text NOT NULL,
    created_at timestamp without time zone DEFAULT now() NOT NULL,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    CONSTRAINT one_time_tokens_token_hash_check CHECK ((char_length(token_hash) > 0))
);


ALTER TABLE auth.one_time_tokens OWNER TO supabase_auth_admin;

--
-- Name: refresh_tokens; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.refresh_tokens (
    instance_id uuid,
    id bigint NOT NULL,
    token character varying(255),
    user_id character varying(255),
    revoked boolean,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    parent character varying(255),
    session_id uuid
);


ALTER TABLE auth.refresh_tokens OWNER TO supabase_auth_admin;

--
-- Name: TABLE refresh_tokens; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.refresh_tokens IS 'Auth: Store of tokens used to refresh JWT tokens once they expire.';


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE; Schema: auth; Owner: supabase_auth_admin
--

CREATE SEQUENCE auth.refresh_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE auth.refresh_tokens_id_seq OWNER TO supabase_auth_admin;

--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: auth; Owner: supabase_auth_admin
--

ALTER SEQUENCE auth.refresh_tokens_id_seq OWNED BY auth.refresh_tokens.id;


--
-- Name: saml_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.saml_providers (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    entity_id text NOT NULL,
    metadata_xml text NOT NULL,
    metadata_url text,
    attribute_mapping jsonb,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    name_id_format text,
    CONSTRAINT "entity_id not empty" CHECK ((char_length(entity_id) > 0)),
    CONSTRAINT "metadata_url not empty" CHECK (((metadata_url = NULL::text) OR (char_length(metadata_url) > 0))),
    CONSTRAINT "metadata_xml not empty" CHECK ((char_length(metadata_xml) > 0))
);


ALTER TABLE auth.saml_providers OWNER TO supabase_auth_admin;

--
-- Name: TABLE saml_providers; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.saml_providers IS 'Auth: Manages SAML Identity Provider connections.';


--
-- Name: saml_relay_states; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.saml_relay_states (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    request_id text NOT NULL,
    for_email text,
    redirect_to text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    flow_state_id uuid,
    CONSTRAINT "request_id not empty" CHECK ((char_length(request_id) > 0))
);


ALTER TABLE auth.saml_relay_states OWNER TO supabase_auth_admin;

--
-- Name: TABLE saml_relay_states; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.saml_relay_states IS 'Auth: Contains SAML Relay State information for each Service Provider initiated login.';


--
-- Name: schema_migrations; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.schema_migrations (
    version character varying(255) NOT NULL
);


ALTER TABLE auth.schema_migrations OWNER TO supabase_auth_admin;

--
-- Name: TABLE schema_migrations; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.schema_migrations IS 'Auth: Manages updates to the auth system.';


--
-- Name: sessions; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sessions (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    factor_id uuid,
    aal auth.aal_level,
    not_after timestamp with time zone,
    refreshed_at timestamp without time zone,
    user_agent text,
    ip inet,
    tag text,
    oauth_client_id uuid,
    refresh_token_hmac_key text,
    refresh_token_counter bigint,
    scopes text,
    CONSTRAINT sessions_scopes_length CHECK ((char_length(scopes) <= 4096))
);


ALTER TABLE auth.sessions OWNER TO supabase_auth_admin;

--
-- Name: TABLE sessions; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sessions IS 'Auth: Stores session data associated to a user.';


--
-- Name: COLUMN sessions.not_after; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.not_after IS 'Auth: Not after is a nullable column that contains a timestamp after which the session should be regarded as expired.';


--
-- Name: COLUMN sessions.refresh_token_hmac_key; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.refresh_token_hmac_key IS 'Holds a HMAC-SHA256 key used to sign refresh tokens for this session.';


--
-- Name: COLUMN sessions.refresh_token_counter; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.refresh_token_counter IS 'Holds the ID (counter) of the last issued refresh token.';


--
-- Name: sso_domains; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sso_domains (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    domain text NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    CONSTRAINT "domain not empty" CHECK ((char_length(domain) > 0))
);


ALTER TABLE auth.sso_domains OWNER TO supabase_auth_admin;

--
-- Name: TABLE sso_domains; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sso_domains IS 'Auth: Manages SSO email address domain mapping to an SSO Identity Provider.';


--
-- Name: sso_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sso_providers (
    id uuid NOT NULL,
    resource_id text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    disabled boolean,
    CONSTRAINT "resource_id not empty" CHECK (((resource_id = NULL::text) OR (char_length(resource_id) > 0)))
);


ALTER TABLE auth.sso_providers OWNER TO supabase_auth_admin;

--
-- Name: TABLE sso_providers; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sso_providers IS 'Auth: Manages SSO identity provider information; see saml_providers for SAML.';


--
-- Name: COLUMN sso_providers.resource_id; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sso_providers.resource_id IS 'Auth: Uniquely identifies a SSO provider according to a user-chosen resource ID (case insensitive), useful in infrastructure as code.';


--
-- Name: users; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.users (
    instance_id uuid,
    id uuid NOT NULL,
    aud character varying(255),
    role character varying(255),
    email character varying(255),
    encrypted_password character varying(255),
    email_confirmed_at timestamp with time zone,
    invited_at timestamp with time zone,
    confirmation_token character varying(255),
    confirmation_sent_at timestamp with time zone,
    recovery_token character varying(255),
    recovery_sent_at timestamp with time zone,
    email_change_token_new character varying(255),
    email_change character varying(255),
    email_change_sent_at timestamp with time zone,
    last_sign_in_at timestamp with time zone,
    raw_app_meta_data jsonb,
    raw_user_meta_data jsonb,
    is_super_admin boolean,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    phone text DEFAULT NULL::character varying,
    phone_confirmed_at timestamp with time zone,
    phone_change text DEFAULT ''::character varying,
    phone_change_token character varying(255) DEFAULT ''::character varying,
    phone_change_sent_at timestamp with time zone,
    confirmed_at timestamp with time zone GENERATED ALWAYS AS (LEAST(email_confirmed_at, phone_confirmed_at)) STORED,
    email_change_token_current character varying(255) DEFAULT ''::character varying,
    email_change_confirm_status smallint DEFAULT 0,
    banned_until timestamp with time zone,
    reauthentication_token character varying(255) DEFAULT ''::character varying,
    reauthentication_sent_at timestamp with time zone,
    is_sso_user boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    is_anonymous boolean DEFAULT false NOT NULL,
    CONSTRAINT users_email_change_confirm_status_check CHECK (((email_change_confirm_status >= 0) AND (email_change_confirm_status <= 2)))
);


ALTER TABLE auth.users OWNER TO supabase_auth_admin;

--
-- Name: TABLE users; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.users IS 'Auth: Stores user login data within a secure schema.';


--
-- Name: COLUMN users.is_sso_user; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.users.is_sso_user IS 'Auth: Set this column to true when the account comes from SSO. These accounts can have duplicate emails.';


--
-- Name: webauthn_challenges; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.webauthn_challenges (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid,
    challenge_type text NOT NULL,
    session_data jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    CONSTRAINT webauthn_challenges_challenge_type_check CHECK ((challenge_type = ANY (ARRAY['signup'::text, 'registration'::text, 'authentication'::text])))
);


ALTER TABLE auth.webauthn_challenges OWNER TO supabase_auth_admin;

--
-- Name: webauthn_credentials; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.webauthn_credentials (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    credential_id bytea NOT NULL,
    public_key bytea NOT NULL,
    attestation_type text DEFAULT ''::text NOT NULL,
    aaguid uuid,
    sign_count bigint DEFAULT 0 NOT NULL,
    transports jsonb DEFAULT '[]'::jsonb NOT NULL,
    backup_eligible boolean DEFAULT false NOT NULL,
    backed_up boolean DEFAULT false NOT NULL,
    friendly_name text DEFAULT ''::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    last_used_at timestamp with time zone
);


ALTER TABLE auth.webauthn_credentials OWNER TO supabase_auth_admin;

--
-- Name: cache; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cache (
    key character varying(255) NOT NULL,
    value text NOT NULL,
    expiration bigint NOT NULL
);


ALTER TABLE public.cache OWNER TO postgres;

--
-- Name: cache_locks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cache_locks (
    key character varying(255) NOT NULL,
    owner character varying(255) NOT NULL,
    expiration bigint NOT NULL
);


ALTER TABLE public.cache_locks OWNER TO postgres;

--
-- Name: categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name character varying(255) NOT NULL,
    created_at timestamp without time zone DEFAULT now(),
    updated_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.categories OWNER TO postgres;

--
-- Name: failed_jobs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.failed_jobs (
    id bigint NOT NULL,
    uuid character varying(255) NOT NULL,
    connection character varying(255) NOT NULL,
    queue character varying(255) NOT NULL,
    payload text NOT NULL,
    exception text NOT NULL,
    failed_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.failed_jobs OWNER TO postgres;

--
-- Name: failed_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.failed_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.failed_jobs_id_seq OWNER TO postgres;

--
-- Name: failed_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;


--
-- Name: ingredients; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ingredients (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name character varying(255) NOT NULL,
    stock numeric(10,2) DEFAULT 0.00,
    unit character varying(50) DEFAULT 'u.'::character varying,
    low_stock_threshold numeric(10,2) DEFAULT 10.00,
    created_at timestamp without time zone DEFAULT now(),
    updated_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.ingredients OWNER TO postgres;

--
-- Name: inventory_logs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inventory_logs (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    ingredient_id uuid,
    order_id uuid,
    user_id uuid,
    action character varying(100) NOT NULL,
    quantity numeric(10,2) NOT NULL,
    stock_before numeric(10,2) NOT NULL,
    stock_after numeric(10,2) NOT NULL,
    reason text,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.inventory_logs OWNER TO postgres;

--
-- Name: job_batches; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.job_batches (
    id character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    total_jobs integer NOT NULL,
    pending_jobs integer NOT NULL,
    failed_jobs integer NOT NULL,
    failed_job_ids text NOT NULL,
    options text,
    cancelled_at integer,
    created_at integer NOT NULL,
    finished_at integer
);


ALTER TABLE public.job_batches OWNER TO postgres;

--
-- Name: jobs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.jobs (
    id bigint NOT NULL,
    queue character varying(255) NOT NULL,
    payload text NOT NULL,
    attempts smallint NOT NULL,
    reserved_at integer,
    available_at integer NOT NULL,
    created_at integer NOT NULL
);


ALTER TABLE public.jobs OWNER TO postgres;

--
-- Name: jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.jobs_id_seq OWNER TO postgres;

--
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;


--
-- Name: migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


ALTER TABLE public.migrations OWNER TO postgres;

--
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.migrations_id_seq OWNER TO postgres;

--
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- Name: order_item_components; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_item_components (
    id bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.order_item_components OWNER TO postgres;

--
-- Name: order_item_components_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_item_components_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_item_components_id_seq OWNER TO postgres;

--
-- Name: order_item_components_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_item_components_id_seq OWNED BY public.order_item_components.id;


--
-- Name: order_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_items (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    order_id uuid,
    product_id uuid,
    quantity integer NOT NULL,
    unit_price numeric(10,2) NOT NULL,
    subtotal numeric(10,2) NOT NULL,
    notes text,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.order_items OWNER TO postgres;

--
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    table_id uuid,
    session_id uuid,
    user_id uuid,
    status character varying(50) DEFAULT 'pending'::character varying,
    subtotal numeric(10,2) DEFAULT 0.00,
    total numeric(10,2) DEFAULT 0.00,
    notes text,
    paid_at timestamp without time zone,
    created_at timestamp without time zone DEFAULT now(),
    updated_at timestamp without time zone DEFAULT now(),
    CONSTRAINT orders_status_check CHECK (((status)::text = ANY ((ARRAY['pending'::character varying, 'preparing'::character varying, 'ready'::character varying, 'delivered'::character varying, 'paid'::character varying, 'cancelled'::character varying])::text[])))
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.password_reset_tokens (
    email character varying(255) NOT NULL,
    token character varying(255) NOT NULL,
    created_at timestamp(0) without time zone
);


ALTER TABLE public.password_reset_tokens OWNER TO postgres;

--
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    price numeric(10,2) NOT NULL,
    category_id uuid,
    image_url character varying(2048),
    is_available boolean DEFAULT true,
    preparation_time integer DEFAULT 0,
    created_at timestamp without time zone DEFAULT now(),
    updated_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.products OWNER TO postgres;

--
-- Name: recipe_ingredients; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.recipe_ingredients (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    product_id uuid,
    ingredient_id uuid,
    quantity numeric(10,3) NOT NULL,
    unit character varying(50) NOT NULL,
    created_at timestamp without time zone DEFAULT now(),
    updated_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.recipe_ingredients OWNER TO postgres;

--
-- Name: restaurant_tables; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.restaurant_tables (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    table_number character varying(255) NOT NULL,
    capacity integer DEFAULT 4,
    status character varying(50) DEFAULT 'available'::character varying,
    position_x integer DEFAULT 0,
    position_y integer DEFAULT 0,
    created_at timestamp without time zone DEFAULT now(),
    updated_at timestamp without time zone DEFAULT now(),
    CONSTRAINT restaurant_tables_status_check CHECK (((status)::text = ANY ((ARRAY['available'::character varying, 'occupied'::character varying, 'reserved'::character varying, 'maintenance'::character varying])::text[])))
);


ALTER TABLE public.restaurant_tables OWNER TO postgres;

--
-- Name: sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sessions (
    id character varying(255) NOT NULL,
    user_id bigint,
    ip_address character varying(45),
    user_agent text,
    payload text NOT NULL,
    last_activity integer NOT NULL
);


ALTER TABLE public.sessions OWNER TO postgres;

--
-- Name: table_groups; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.table_groups (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    session_id uuid NOT NULL,
    table_id uuid,
    is_main boolean DEFAULT false,
    created_at timestamp without time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.table_groups OWNER TO postgres;

--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    username character varying(255) NOT NULL,
    password character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    role character varying(50) NOT NULL,
    is_active boolean DEFAULT true,
    station character varying(100),
    remember_token character varying(100),
    created_at timestamp without time zone DEFAULT now(),
    updated_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: messages; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.messages (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    binary_payload bytea
)
PARTITION BY RANGE (inserted_at);


ALTER TABLE realtime.messages OWNER TO supabase_realtime_admin;

--
-- Name: schema_migrations; Type: TABLE; Schema: realtime; Owner: supabase_admin
--

CREATE TABLE realtime.schema_migrations (
    version bigint NOT NULL,
    inserted_at timestamp(0) without time zone
);


ALTER TABLE realtime.schema_migrations OWNER TO supabase_admin;

--
-- Name: subscription; Type: TABLE; Schema: realtime; Owner: supabase_admin
--

CREATE TABLE realtime.subscription (
    id bigint NOT NULL,
    subscription_id uuid NOT NULL,
    entity regclass NOT NULL,
    filters realtime.user_defined_filter[] DEFAULT '{}'::realtime.user_defined_filter[] NOT NULL,
    claims jsonb NOT NULL,
    claims_role regrole GENERATED ALWAYS AS (realtime.to_regrole((claims ->> 'role'::text))) STORED NOT NULL,
    created_at timestamp without time zone DEFAULT timezone('utc'::text, now()) NOT NULL,
    action_filter text DEFAULT '*'::text,
    selected_columns text[],
    CONSTRAINT subscription_action_filter_check CHECK ((action_filter = ANY (ARRAY['*'::text, 'INSERT'::text, 'UPDATE'::text, 'DELETE'::text])))
);


ALTER TABLE realtime.subscription OWNER TO supabase_admin;

--
-- Name: subscription_id_seq; Type: SEQUENCE; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE realtime.subscription ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME realtime.subscription_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: buckets; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets (
    id text NOT NULL,
    name text NOT NULL,
    owner uuid,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    public boolean DEFAULT false,
    avif_autodetection boolean DEFAULT false,
    file_size_limit bigint,
    allowed_mime_types text[],
    owner_id text,
    type storage.buckettype DEFAULT 'STANDARD'::storage.buckettype NOT NULL
);


ALTER TABLE storage.buckets OWNER TO supabase_storage_admin;

--
-- Name: COLUMN buckets.owner; Type: COMMENT; Schema: storage; Owner: supabase_storage_admin
--

COMMENT ON COLUMN storage.buckets.owner IS 'Field is deprecated, use owner_id instead';


--
-- Name: buckets_analytics; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets_analytics (
    name text NOT NULL,
    type storage.buckettype DEFAULT 'ANALYTICS'::storage.buckettype NOT NULL,
    format text DEFAULT 'ICEBERG'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    deleted_at timestamp with time zone
);


ALTER TABLE storage.buckets_analytics OWNER TO supabase_storage_admin;

--
-- Name: buckets_vectors; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets_vectors (
    id text NOT NULL,
    type storage.buckettype DEFAULT 'VECTOR'::storage.buckettype NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.buckets_vectors OWNER TO supabase_storage_admin;

--
-- Name: migrations; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.migrations (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    hash character varying(40) NOT NULL,
    executed_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE storage.migrations OWNER TO supabase_storage_admin;

--
-- Name: objects; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.objects (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    bucket_id text,
    name text,
    owner uuid,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    last_accessed_at timestamp with time zone DEFAULT now(),
    metadata jsonb,
    path_tokens text[] GENERATED ALWAYS AS (string_to_array(name, '/'::text)) STORED,
    version text,
    owner_id text,
    user_metadata jsonb
);


ALTER TABLE storage.objects OWNER TO supabase_storage_admin;

--
-- Name: COLUMN objects.owner; Type: COMMENT; Schema: storage; Owner: supabase_storage_admin
--

COMMENT ON COLUMN storage.objects.owner IS 'Field is deprecated, use owner_id instead';


--
-- Name: s3_multipart_uploads; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.s3_multipart_uploads (
    id text NOT NULL,
    in_progress_size bigint DEFAULT 0 NOT NULL,
    upload_signature text NOT NULL,
    bucket_id text NOT NULL,
    key text NOT NULL COLLATE pg_catalog."C",
    version text NOT NULL,
    owner_id text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    user_metadata jsonb,
    metadata jsonb
);


ALTER TABLE storage.s3_multipart_uploads OWNER TO supabase_storage_admin;

--
-- Name: s3_multipart_uploads_parts; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.s3_multipart_uploads_parts (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    upload_id text NOT NULL,
    size bigint DEFAULT 0 NOT NULL,
    part_number integer NOT NULL,
    bucket_id text NOT NULL,
    key text NOT NULL COLLATE pg_catalog."C",
    etag text NOT NULL,
    owner_id text,
    version text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.s3_multipart_uploads_parts OWNER TO supabase_storage_admin;

--
-- Name: vector_indexes; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.vector_indexes (
    id text DEFAULT gen_random_uuid() NOT NULL,
    name text NOT NULL COLLATE pg_catalog."C",
    bucket_id text NOT NULL,
    data_type text NOT NULL,
    dimension integer NOT NULL,
    distance_metric text NOT NULL,
    metadata_configuration jsonb,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.vector_indexes OWNER TO supabase_storage_admin;

--
-- Name: refresh_tokens id; Type: DEFAULT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens ALTER COLUMN id SET DEFAULT nextval('auth.refresh_tokens_id_seq'::regclass);


--
-- Name: failed_jobs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);


--
-- Name: jobs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);


--
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- Name: order_item_components id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_item_components ALTER COLUMN id SET DEFAULT nextval('public.order_item_components_id_seq'::regclass);


--
-- Data for Name: audit_log_entries; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.audit_log_entries (instance_id, id, payload, created_at, ip_address) FROM stdin;
\.


--
-- Data for Name: custom_oauth_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.custom_oauth_providers (id, provider_type, identifier, name, client_id, client_secret, acceptable_client_ids, scopes, pkce_enabled, attribute_mapping, authorization_params, enabled, email_optional, issuer, discovery_url, skip_nonce_check, cached_discovery, discovery_cached_at, authorization_url, token_url, userinfo_url, jwks_uri, created_at, updated_at, custom_claims_allowlist) FROM stdin;
\.


--
-- Data for Name: flow_state; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.flow_state (id, user_id, auth_code, code_challenge_method, code_challenge, provider_type, provider_access_token, provider_refresh_token, created_at, updated_at, authentication_method, auth_code_issued_at, invite_token, referrer, oauth_client_state_id, linking_target_id, email_optional) FROM stdin;
\.


--
-- Data for Name: identities; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.identities (provider_id, user_id, identity_data, provider, last_sign_in_at, created_at, updated_at, id) FROM stdin;
\.


--
-- Data for Name: instances; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.instances (id, uuid, raw_base_config, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: mfa_amr_claims; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.mfa_amr_claims (session_id, created_at, updated_at, authentication_method, id) FROM stdin;
\.


--
-- Data for Name: mfa_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.mfa_challenges (id, factor_id, created_at, verified_at, ip_address, otp_code, web_authn_session_data) FROM stdin;
\.


--
-- Data for Name: mfa_factors; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.mfa_factors (id, user_id, friendly_name, factor_type, status, created_at, updated_at, secret, phone, last_challenged_at, web_authn_credential, web_authn_aaguid, last_webauthn_challenge_data) FROM stdin;
\.


--
-- Data for Name: oauth_authorizations; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.oauth_authorizations (id, authorization_id, client_id, user_id, redirect_uri, scope, state, resource, code_challenge, code_challenge_method, response_type, status, authorization_code, created_at, expires_at, approved_at, nonce) FROM stdin;
\.


--
-- Data for Name: oauth_client_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.oauth_client_states (id, provider_type, code_verifier, created_at) FROM stdin;
\.


--
-- Data for Name: oauth_clients; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.oauth_clients (id, client_secret_hash, registration_type, redirect_uris, grant_types, client_name, client_uri, logo_uri, created_at, updated_at, deleted_at, client_type, token_endpoint_auth_method) FROM stdin;
\.


--
-- Data for Name: oauth_consents; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.oauth_consents (id, user_id, client_id, scopes, granted_at, revoked_at) FROM stdin;
\.


--
-- Data for Name: one_time_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.one_time_tokens (id, user_id, token_type, token_hash, relates_to, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.refresh_tokens (instance_id, id, token, user_id, revoked, created_at, updated_at, parent, session_id) FROM stdin;
\.


--
-- Data for Name: saml_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.saml_providers (id, sso_provider_id, entity_id, metadata_xml, metadata_url, attribute_mapping, created_at, updated_at, name_id_format) FROM stdin;
\.


--
-- Data for Name: saml_relay_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.saml_relay_states (id, sso_provider_id, request_id, for_email, redirect_to, created_at, updated_at, flow_state_id) FROM stdin;
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.schema_migrations (version) FROM stdin;
20171026211738
20171026211808
20171026211834
20180103212743
20180108183307
20180119214651
20180125194653
00
20210710035447
20210722035447
20210730183235
20210909172000
20210927181326
20211122151130
20211124214934
20211202183645
20220114185221
20220114185340
20220224000811
20220323170000
20220429102000
20220531120530
20220614074223
20220811173540
20221003041349
20221003041400
20221011041400
20221020193600
20221021073300
20221021082433
20221027105023
20221114143122
20221114143410
20221125140132
20221208132122
20221215195500
20221215195800
20221215195900
20230116124310
20230116124412
20230131181311
20230322519590
20230402418590
20230411005111
20230508135423
20230523124323
20230818113222
20230914180801
20231027141322
20231114161723
20231117164230
20240115144230
20240214120130
20240306115329
20240314092811
20240427152123
20240612123726
20240729123726
20240802193726
20240806073726
20241009103726
20250717082212
20250731150234
20250804100000
20250901200500
20250903112500
20250904133000
20250925093508
20251007112900
20251104100000
20251111201300
20251201000000
20260115000000
20260121000000
20260219120000
20260302000000
20260625000000
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.sessions (id, user_id, created_at, updated_at, factor_id, aal, not_after, refreshed_at, user_agent, ip, tag, oauth_client_id, refresh_token_hmac_key, refresh_token_counter, scopes) FROM stdin;
\.


--
-- Data for Name: sso_domains; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.sso_domains (id, sso_provider_id, domain, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: sso_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.sso_providers (id, resource_id, created_at, updated_at, disabled) FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, invited_at, confirmation_token, confirmation_sent_at, recovery_token, recovery_sent_at, email_change_token_new, email_change, email_change_sent_at, last_sign_in_at, raw_app_meta_data, raw_user_meta_data, is_super_admin, created_at, updated_at, phone, phone_confirmed_at, phone_change, phone_change_token, phone_change_sent_at, email_change_token_current, email_change_confirm_status, banned_until, reauthentication_token, reauthentication_sent_at, is_sso_user, deleted_at, is_anonymous) FROM stdin;
\.


--
-- Data for Name: webauthn_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.webauthn_challenges (id, user_id, challenge_type, session_data, created_at, expires_at) FROM stdin;
\.


--
-- Data for Name: webauthn_credentials; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.webauthn_credentials (id, user_id, credential_id, public_key, attestation_type, aaguid, sign_count, transports, backup_eligible, backed_up, friendly_name, created_at, updated_at, last_used_at) FROM stdin;
\.


--
-- Data for Name: cache; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cache (key, value, expiration) FROM stdin;
fig-funcionamiento-integro-gastronomico-cache-kds_orders	TzozOToiSWxsdW1pbmF0ZVxEYXRhYmFzZVxFbG9xdWVudFxDb2xsZWN0aW9uIjoyOntzOjg6IgAqAGl0ZW1zIjthOjA6e31zOjI4OiIAKgBlc2NhcGVXaGVuQ2FzdGluZ1RvU3RyaW5nIjtiOjA7fQ==	1782954196
fig-funcionamiento-integro-gastronomico-cache-tables_status	a:2:{s:7:"success";b:1;s:4:"data";a:10:{i:0;a:14:{s:2:"id";s:36:"99999999-9999-9999-9999-999999999901";s:12:"table_number";s:1:"1";s:8:"capacity";i:4;s:6:"status";s:9:"available";s:10:"position_x";i:100;s:10:"position_y";i:120;s:10:"created_at";N;s:10:"updated_at";N;s:12:"is_available";b:1;s:13:"is_main_table";b:0;s:10:"session_id";N;s:12:"active_group";N;s:23:"current_session_balance";d:0;s:19:"active_orders_count";i:0;}i:1;a:14:{s:2:"id";s:36:"99999999-9999-9999-9999-999999999902";s:12:"table_number";s:1:"2";s:8:"capacity";i:4;s:6:"status";s:9:"available";s:10:"position_x";i:100;s:10:"position_y";i:240;s:10:"created_at";N;s:10:"updated_at";N;s:12:"is_available";b:1;s:13:"is_main_table";b:0;s:10:"session_id";N;s:12:"active_group";N;s:23:"current_session_balance";d:0;s:19:"active_orders_count";i:0;}i:2;a:14:{s:2:"id";s:36:"99999999-9999-9999-9999-999999999903";s:12:"table_number";s:1:"3";s:8:"capacity";i:2;s:6:"status";s:9:"available";s:10:"position_x";i:280;s:10:"position_y";i:120;s:10:"created_at";N;s:10:"updated_at";N;s:12:"is_available";b:1;s:13:"is_main_table";b:0;s:10:"session_id";N;s:12:"active_group";N;s:23:"current_session_balance";d:0;s:19:"active_orders_count";i:0;}i:3;a:14:{s:2:"id";s:36:"99999999-9999-9999-9999-999999999904";s:12:"table_number";s:1:"4";s:8:"capacity";i:6;s:6:"status";s:9:"available";s:10:"position_x";i:280;s:10:"position_y";i:240;s:10:"created_at";N;s:10:"updated_at";N;s:12:"is_available";b:1;s:13:"is_main_table";b:0;s:10:"session_id";N;s:12:"active_group";N;s:23:"current_session_balance";d:0;s:19:"active_orders_count";i:0;}i:4;a:14:{s:2:"id";s:36:"99999999-9999-9999-9999-999999999905";s:12:"table_number";s:1:"5";s:8:"capacity";i:4;s:6:"status";s:9:"available";s:10:"position_x";i:460;s:10:"position_y";i:120;s:10:"created_at";N;s:10:"updated_at";N;s:12:"is_available";b:1;s:13:"is_main_table";b:0;s:10:"session_id";N;s:12:"active_group";N;s:23:"current_session_balance";d:0;s:19:"active_orders_count";i:0;}i:5;a:14:{s:2:"id";s:36:"99999999-9999-9999-9999-999999999906";s:12:"table_number";s:1:"6";s:8:"capacity";i:2;s:6:"status";s:9:"available";s:10:"position_x";i:460;s:10:"position_y";i:240;s:10:"created_at";N;s:10:"updated_at";N;s:12:"is_available";b:1;s:13:"is_main_table";b:0;s:10:"session_id";N;s:12:"active_group";N;s:23:"current_session_balance";d:0;s:19:"active_orders_count";i:0;}i:6;a:14:{s:2:"id";s:36:"72de5fc1-3fd0-43e7-96b9-48a97d849a26";s:12:"table_number";s:1:"7";s:8:"capacity";i:4;s:6:"status";s:9:"available";s:10:"position_x";i:0;s:10:"position_y";i:0;s:10:"created_at";N;s:10:"updated_at";N;s:12:"is_available";b:1;s:13:"is_main_table";b:0;s:10:"session_id";N;s:12:"active_group";N;s:23:"current_session_balance";d:0;s:19:"active_orders_count";i:0;}i:7;a:14:{s:2:"id";s:36:"10d40381-11f9-49bf-ae1e-1b48cf8b3568";s:12:"table_number";s:1:"8";s:8:"capacity";i:4;s:6:"status";s:9:"available";s:10:"position_x";i:0;s:10:"position_y";i:0;s:10:"created_at";N;s:10:"updated_at";N;s:12:"is_available";b:1;s:13:"is_main_table";b:0;s:10:"session_id";N;s:12:"active_group";N;s:23:"current_session_balance";d:0;s:19:"active_orders_count";i:0;}i:8;a:14:{s:2:"id";s:36:"fc687ae9-d319-4a5f-8a10-c4172da45cc3";s:12:"table_number";s:1:"9";s:8:"capacity";i:4;s:6:"status";s:9:"available";s:10:"position_x";i:0;s:10:"position_y";i:0;s:10:"created_at";N;s:10:"updated_at";N;s:12:"is_available";b:1;s:13:"is_main_table";b:0;s:10:"session_id";N;s:12:"active_group";N;s:23:"current_session_balance";d:0;s:19:"active_orders_count";i:0;}i:9;a:14:{s:2:"id";s:36:"742e0563-6dd3-4073-a30e-ec94acf9ccc8";s:12:"table_number";s:2:"10";s:8:"capacity";i:4;s:6:"status";s:9:"available";s:10:"position_x";i:0;s:10:"position_y";i:0;s:10:"created_at";N;s:10:"updated_at";N;s:12:"is_available";b:1;s:13:"is_main_table";b:0;s:10:"session_id";N;s:12:"active_group";N;s:23:"current_session_balance";d:0;s:19:"active_orders_count";i:0;}}}	1782960853
\.


--
-- Data for Name: cache_locks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cache_locks (key, owner, expiration) FROM stdin;
\.


--
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categories (id, name, created_at, updated_at) FROM stdin;
d4e5f6a7-b8c9-0d1e-2f3a-4b5c6d7e8f9a	Platos de Fondo	2026-06-11 00:11:02.545541	2026-06-11 00:11:02.545541
e5f6a7b8-c9d0-1e2f-3a4b-5c6d7e8f9a0b	Acompañamientos	2026-06-11 00:11:02.545541	2026-06-11 00:11:02.545541
f6a7b8c9-d0e1-2f3a-4b5c-6d7e8f9a0b1c	Bebestibles	2026-06-11 00:11:02.545541	2026-06-11 00:11:02.545541
a7b8c9d0-e1f2-3a4b-5c6d-7e8f9a0b1c2d	Ensaladas	2026-06-11 00:11:02.545541	2026-06-11 00:11:02.545541
99999999-9999-9999-9999-999999999999	Plato Especial	2026-06-15 06:36:25.915562	2026-06-15 06:36:25.915562
\.


--
-- Data for Name: failed_jobs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.failed_jobs (id, uuid, connection, queue, payload, exception, failed_at) FROM stdin;
\.


--
-- Data for Name: ingredients; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ingredients (id, name, stock, unit, low_stock_threshold, created_at, updated_at) FROM stdin;
019eca59-9f0a-7320-8b4c-047faf052db7	Arroz	37.00	kg	5.00	2026-06-15 08:15:31	2026-07-04 18:44:42
019eca5a-931c-71e1-aef8-1402c981b8e5	Asiento	31.00	kg	5.00	2026-06-15 08:16:34	2026-07-04 18:44:43
019eca58-fb1a-72cc-86bf-a78adee7fe0d	Cerdo	36.00	kg	5.00	2026-06-15 08:14:49	2026-07-04 18:44:43
77777777-7777-7777-7777-777777777777	Lata Coca-Cola 350ml	56.00	unidades	12.00	2026-06-11 00:11:02.545541	2026-07-04 18:44:43
019ec488-6360-7311-be9f-436c123924c1	pepsi cero	10.00	500 cc	5.00	2026-06-14 05:08:53	2026-06-14 05:08:53
019ec506-c324-7141-9533-0d7c5a42f6d0	masa de pizza	27.00	unidades	5.00	2026-06-14 07:26:55	2026-06-28 23:49:55
019eca57-ca5a-71f5-a2cf-e015d571452c	Papas	20.00	kg	5.00	2026-06-15 08:13:31	2026-06-15 08:13:31
22222222-2222-2222-2222-222222222222	Carne de Vacuno Molida (Premium)	11.15	kg	5.00	2026-06-11 00:11:02.545541	2026-07-04 01:33:43
fa11a222-2222-2222-2222-222222222222	Pan de Completo Italiano	24.00	unidades	10.00	2026-06-11 00:11:02.545541	2026-07-04 01:33:43
66666666-6666-6666-6666-666666666666	Tomates de Huerto	39.84	kg	4.00	2026-06-11 00:11:02.545541	2026-07-04 01:33:44
44444444-4444-4444-4444-444444444444	Papas Naturales Picadas	37.60	kg	10.00	2026-06-11 00:11:02.545541	2026-07-03 02:55:17
019eca0e-5588-73b9-8c80-c525ebb30f14	Pechuga de Pollo	38.00	unidades	5.00	2026-06-15 06:53:17	2026-06-29 00:46:36
019eca58-630a-70ca-922d-f30fa31fd52e	Chuleton	35.00	unidades	5.00	2026-06-15 08:14:10	2026-07-04 03:06:17
33333333-3333-3333-3333-333333333333	Laminas Queso Cheddar	141.00	unidades	30.00	2026-06-11 00:11:02.545541	2026-07-04 03:06:24
019ec50f-0e7a-724e-a6e1-e6a79923933f	Fanta 500 ml	60.00	unidades	5.00	2026-06-14 07:35:58	2026-07-04 03:10:47
019ec4f2-590c-7139-9e8d-f25bcfc20568	Palta Hass	20.00	kg	5.00	2026-06-14 07:04:37	2026-07-04 16:31:57
55555555-5555-5555-5555-555555555555	Lechuga Costina	27.07	kg	5.00	2026-06-11 00:11:02.545541	2026-07-04 16:32:08
019ec505-ee5b-7105-aa8e-e359ca694f76	Pepperoni	29.00	kg	5.00	2026-06-14 07:26:00	2026-07-04 16:32:26
019ec486-f26a-73c9-999b-70a638745e3e	pepsi cero	50.00	10	5.00	2026-06-14 05:07:18	2026-07-04 16:32:30
fa11a111-1111-1111-1111-111111111111	Palta Premium Molida	3.82	kg	2.00	2026-06-11 00:11:02.545541	2026-07-02 00:38:25
11111111-1111-1111-1111-111111111111	Pan de Hamburguesa Brioche	86.00	unidades	15.00	2026-06-11 00:11:02.545541	2026-07-02 00:38:25
\.


--
-- Data for Name: inventory_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inventory_logs (id, ingredient_id, order_id, user_id, action, quantity, stock_before, stock_after, reason, created_at) FROM stdin;
aef29da4-acc8-4196-ac0e-d358cdbccfac	11111111-1111-1111-1111-111111111111	\N	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	add	100.00	0.00	100.00	Carga inicial del sistema.	2026-06-11 00:11:02.545541
ffb680c0-4b08-4b64-8920-89dacabf4956	22222222-2222-2222-2222-222222222222	\N	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	add	15.50	0.00	15.50	Carga inicial proteica.	2026-06-11 00:11:02.545541
019eb45d-688d-72e0-a8ac-941d2ccb24f4	55555555-5555-5555-5555-555555555555	\N	\N	add	10.00	3.00	13.00	Reabastecimiento manual	2026-06-11 01:48:01
019eb45d-a0da-7078-859e-1679582b8fa3	fa11a222-2222-2222-2222-222222222222	\N	\N	add	10.00	0.00	10.00	Reabastecimiento manual	2026-06-11 01:48:15
019eb45d-aa6f-738f-8ae7-b98ece7d5b72	fa11a222-2222-2222-2222-222222222222	\N	\N	add	10.00	10.00	20.00	Reabastecimiento manual	2026-06-11 01:48:17
019eb45d-b405-7370-b1c6-b5c259fe7ad5	fa11a222-2222-2222-2222-222222222222	\N	\N	add	10.00	20.00	30.00	Reabastecimiento manual	2026-06-11 01:48:20
019eb45e-492d-7262-97c3-ea612b2cd6d3	66666666-6666-6666-6666-666666666666	\N	\N	add	10.00	1.20	11.20	Reabastecimiento manual	2026-06-11 01:48:58
019eb45e-8158-705e-a563-8c160c3d0a9c	fa11a111-1111-1111-1111-111111111111	\N	\N	add	10.00	0.10	10.10	Reabastecimiento manual	2026-06-11 01:49:12
019ec486-f356-7057-8925-42afadc82b4d	019ec486-f26a-73c9-999b-70a638745e3e	\N	\N	adjust	10.00	0.00	10.00	Registro e ingreso inicial de ingrediente	2026-06-14 05:07:18
019ec488-6428-7219-a6d4-b0d5e303a9c7	019ec488-6360-7311-be9f-436c123924c1	\N	\N	adjust	10.00	0.00	10.00	Registro e ingreso inicial de ingrediente	2026-06-14 05:08:53
019ec493-9e8d-70a7-9ac1-f3864b26328b	019ec486-f26a-73c9-999b-70a638745e3e	\N	\N	add	10.00	10.00	20.00	Reabastecimiento manual	2026-06-14 05:21:09
019ec493-da1a-707c-8972-8891057d9739	019ec486-f26a-73c9-999b-70a638745e3e	\N	\N	add	10.00	20.00	30.00	Reabastecimiento manual	2026-06-14 05:21:24
019ec493-e383-7232-a983-51f255c7adb8	019ec486-f26a-73c9-999b-70a638745e3e	\N	\N	add	10.00	30.00	40.00	Reabastecimiento manual	2026-06-14 05:21:26
019ec4f2-5b58-72e7-acb6-ab6a11bd9448	019ec4f2-590c-7139-9e8d-f25bcfc20568	\N	\N	adjust	10.00	0.00	10.00	Registro e ingreso inicial de ingrediente	2026-06-14 07:04:37
019ec505-ef27-725f-ad1a-10c4c5b6ec83	019ec505-ee5b-7105-aa8e-e359ca694f76	\N	\N	adjust	15.00	0.00	15.00	Registro e ingreso inicial de ingrediente	2026-06-14 07:26:00
019ec506-c3ec-7325-8671-c37a27f656c1	019ec506-c324-7141-9533-0d7c5a42f6d0	\N	\N	adjust	30.00	0.00	30.00	Registro e ingreso inicial de ingrediente	2026-06-14 07:26:55
019ec50f-0f41-730c-bfb2-0d753b8c9c6e	019ec50f-0e7a-724e-a6e1-e6a79923933f	\N	\N	adjust	20.00	0.00	20.00	Registro e ingreso inicial de ingrediente	2026-06-14 07:35:59
019ec554-2de0-7173-b872-f8ec6a06969b	77777777-7777-7777-7777-777777777777	019ec554-29e6-7104-b857-33c56feae04c	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	80.00	78.00	Descuento de stock (Plato Personalizado) - Comanda #019ec554-29e6-7104-b857-33c56feae04c	2026-06-14 08:51:28
019ec554-2f6f-71ed-9356-5609a464dfdb	44444444-4444-4444-4444-444444444444	019ec554-29e6-7104-b857-33c56feae04c	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.30	40.00	39.70	Descuento de stock (Plato Personalizado) - Comanda #019ec554-29e6-7104-b857-33c56feae04c	2026-06-14 08:51:29
019ec554-735f-7369-9084-985ad2a13ab8	77777777-7777-7777-7777-777777777777	019ec554-7045-7383-9c0d-6ef8a84a05c6	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	78.00	76.00	Descuento de stock (Plato Personalizado) - Comanda #019ec554-7045-7383-9c0d-6ef8a84a05c6	2026-06-14 08:51:46
019ec554-74ed-735f-9d26-1682edc1f491	44444444-4444-4444-4444-444444444444	019ec554-7045-7383-9c0d-6ef8a84a05c6	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.30	39.70	39.40	Descuento de stock (Plato Personalizado) - Comanda #019ec554-7045-7383-9c0d-6ef8a84a05c6	2026-06-14 08:51:47
019ec556-fa15-73a2-8ecf-637c85e19510	fa11a222-2222-2222-2222-222222222222	019ec556-f7ba-7377-8cf5-231a169a636c	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	30.00	29.00	Descuento de stock (Plato Personalizado) - Comanda #019ec556-f7ba-7377-8cf5-231a169a636c	2026-06-14 08:54:32
019ec556-fb9d-7108-8953-c9559fe65758	fa11a111-1111-1111-1111-111111111111	019ec556-f7ba-7377-8cf5-231a169a636c	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.08	10.10	10.02	Descuento de stock (Plato Personalizado) - Comanda #019ec556-f7ba-7377-8cf5-231a169a636c	2026-06-14 08:54:32
019ec557-1296-73db-85d7-4c1e29652ed1	fa11a222-2222-2222-2222-222222222222	019ec557-1041-72e4-a5be-0448e4c89778	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	29.00	28.00	Descuento de stock (Plato Personalizado) - Comanda #019ec557-1041-72e4-a5be-0448e4c89778	2026-06-14 08:54:38
019ec557-141f-71f2-95cf-488ec8431ea8	fa11a111-1111-1111-1111-111111111111	019ec557-1041-72e4-a5be-0448e4c89778	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.08	10.02	9.94	Descuento de stock (Plato Personalizado) - Comanda #019ec557-1041-72e4-a5be-0448e4c89778	2026-06-14 08:54:38
019ec5a1-63c4-7040-a2c5-7a3361b12d7a	22222222-2222-2222-2222-222222222222	\N	\N	add	10.00	15.50	25.50	Reabastecimiento manual	2026-06-14 10:15:48
019ec5a1-6d82-73e5-88e4-9aa9d3c90530	019ec50f-0e7a-724e-a6e1-e6a79923933f	\N	\N	add	10.00	20.00	30.00	Reabastecimiento manual	2026-06-14 10:15:51
019ec5a1-76fc-7341-9e20-20c6362b8169	33333333-3333-3333-3333-333333333333	\N	\N	add	10.00	150.00	160.00	Reabastecimiento manual	2026-06-14 10:15:53
019ec5a1-80d1-7089-b6f6-d6ae6cc93944	77777777-7777-7777-7777-777777777777	\N	\N	add	10.00	76.00	86.00	Reabastecimiento manual	2026-06-14 10:15:56
019ec876-be5c-7267-b089-f9ba96f79e69	77777777-7777-7777-7777-777777777777	019ec876-b984-72ee-8490-24732b897ebb	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	86.00	85.00	Descuento de stock - Comanda #019ec876-b984-72ee-8490-24732b897ebb	2026-06-14 23:28:05
019ec876-c009-71a9-aa65-00904c753e28	11111111-1111-1111-1111-111111111111	019ec876-b984-72ee-8490-24732b897ebb	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	100.00	99.00	Descuento de stock - Comanda #019ec876-b984-72ee-8490-24732b897ebb	2026-06-14 23:28:06
019ec876-c271-7149-adde-92087f2a4d82	22222222-2222-2222-2222-222222222222	019ec876-b984-72ee-8490-24732b897ebb	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	0.15	25.50	25.35	Descuento de stock - Comanda #019ec876-b984-72ee-8490-24732b897ebb	2026-06-14 23:28:06
019ec876-c543-7214-a814-968877e7b2f2	33333333-3333-3333-3333-333333333333	019ec876-b984-72ee-8490-24732b897ebb	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	2.00	160.00	158.00	Descuento de stock - Comanda #019ec876-b984-72ee-8490-24732b897ebb	2026-06-14 23:28:07
019ec876-c7a3-7141-9fa9-ddc8003562e8	55555555-5555-5555-5555-555555555555	019ec876-b984-72ee-8490-24732b897ebb	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	0.02	13.00	12.98	Descuento de stock - Comanda #019ec876-b984-72ee-8490-24732b897ebb	2026-06-14 23:28:08
019ec876-ca0a-717f-844e-0579c394d423	66666666-6666-6666-6666-666666666666	019ec876-b984-72ee-8490-24732b897ebb	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	0.04	11.20	11.16	Descuento de stock - Comanda #019ec876-b984-72ee-8490-24732b897ebb	2026-06-14 23:28:08
019ec8c0-3d2d-7153-8b61-a692135eacf6	77777777-7777-7777-7777-777777777777	019ec8c0-34e3-70aa-a129-2277ea335df6	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	85.00	84.00	Descuento de stock - Comanda #019ec8c0-34e3-70aa-a129-2277ea335df6	2026-06-15 00:48:22
019ec8c0-3f48-7382-93d2-285e74c772ea	11111111-1111-1111-1111-111111111111	019ec8c0-34e3-70aa-a129-2277ea335df6	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	99.00	98.00	Descuento de stock - Comanda #019ec8c0-34e3-70aa-a129-2277ea335df6	2026-06-15 00:48:22
019ec8c0-40e3-7360-84e2-c9d59d944b48	22222222-2222-2222-2222-222222222222	019ec8c0-34e3-70aa-a129-2277ea335df6	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.15	25.35	25.20	Descuento de stock - Comanda #019ec8c0-34e3-70aa-a129-2277ea335df6	2026-06-15 00:48:23
019ec8c0-434a-73f5-89b4-2187f949f773	33333333-3333-3333-3333-333333333333	019ec8c0-34e3-70aa-a129-2277ea335df6	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	158.00	156.00	Descuento de stock - Comanda #019ec8c0-34e3-70aa-a129-2277ea335df6	2026-06-15 00:48:23
019ec8c0-44ea-72e9-b7d6-c1214cd6e38c	55555555-5555-5555-5555-555555555555	019ec8c0-34e3-70aa-a129-2277ea335df6	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.02	12.98	12.96	Descuento de stock - Comanda #019ec8c0-34e3-70aa-a129-2277ea335df6	2026-06-15 00:48:24
019ec8c0-4815-7381-a4ba-6a61e2c0c265	66666666-6666-6666-6666-666666666666	019ec8c0-34e3-70aa-a129-2277ea335df6	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.04	11.16	11.12	Descuento de stock - Comanda #019ec8c0-34e3-70aa-a129-2277ea335df6	2026-06-15 00:48:25
019ec8c0-49b0-716c-8d8c-e378dc909b26	fa11a222-2222-2222-2222-222222222222	019ec8c0-34e3-70aa-a129-2277ea335df6	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	28.00	27.00	Descuento de stock - Comanda #019ec8c0-34e3-70aa-a129-2277ea335df6	2026-06-15 00:48:25
019ec8c0-4baf-719f-a8ad-bca296186a1c	fa11a111-1111-1111-1111-111111111111	019ec8c0-34e3-70aa-a129-2277ea335df6	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.08	9.94	9.86	Descuento de stock - Comanda #019ec8c0-34e3-70aa-a129-2277ea335df6	2026-06-15 00:48:26
019ec8c0-94e5-7027-8baa-7b1ef1a5557a	77777777-7777-7777-7777-777777777777	019ec8c0-8c90-70d3-9649-8f1d98bae82e	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	84.00	83.00	Descuento de stock - Comanda #019ec8c0-8c90-70d3-9649-8f1d98bae82e	2026-06-15 00:48:44
019ec8c0-96e2-7153-bee0-eaeb396cb93b	11111111-1111-1111-1111-111111111111	019ec8c0-8c90-70d3-9649-8f1d98bae82e	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	98.00	97.00	Descuento de stock - Comanda #019ec8c0-8c90-70d3-9649-8f1d98bae82e	2026-06-15 00:48:45
019ec8c0-98f2-7295-8c99-aa315b1b6600	22222222-2222-2222-2222-222222222222	019ec8c0-8c90-70d3-9649-8f1d98bae82e	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.15	25.20	25.05	Descuento de stock - Comanda #019ec8c0-8c90-70d3-9649-8f1d98bae82e	2026-06-15 00:48:45
019ec8c0-9b96-7320-bdc4-cfed2cb80d6b	33333333-3333-3333-3333-333333333333	019ec8c0-8c90-70d3-9649-8f1d98bae82e	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	156.00	154.00	Descuento de stock - Comanda #019ec8c0-8c90-70d3-9649-8f1d98bae82e	2026-06-15 00:48:46
019f25e7-6bc6-733a-8c34-cf6afc382f45	019eca59-9f0a-7320-8b4c-047faf052db7	\N	\N	add	10.00	29.00	39.00	Reabastecimiento manual	2026-07-03 02:55:51
019ec8c0-9e7c-71a4-ae3b-9ecdde0535f8	55555555-5555-5555-5555-555555555555	019ec8c0-8c90-70d3-9649-8f1d98bae82e	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.02	12.96	12.94	Descuento de stock - Comanda #019ec8c0-8c90-70d3-9649-8f1d98bae82e	2026-06-15 00:48:47
019ec8c0-a06f-714a-9f9c-b8b526b6d8c5	66666666-6666-6666-6666-666666666666	019ec8c0-8c90-70d3-9649-8f1d98bae82e	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.04	11.12	11.08	Descuento de stock - Comanda #019ec8c0-8c90-70d3-9649-8f1d98bae82e	2026-06-15 00:48:47
019ec8c0-a2df-72a6-8677-4d350bf8e30c	fa11a222-2222-2222-2222-222222222222	019ec8c0-8c90-70d3-9649-8f1d98bae82e	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	27.00	26.00	Descuento de stock - Comanda #019ec8c0-8c90-70d3-9649-8f1d98bae82e	2026-06-15 00:48:48
019ec8c0-a5b1-70c5-b674-a8294879169f	fa11a111-1111-1111-1111-111111111111	019ec8c0-8c90-70d3-9649-8f1d98bae82e	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.08	9.86	9.78	Descuento de stock - Comanda #019ec8c0-8c90-70d3-9649-8f1d98bae82e	2026-06-15 00:48:49
019ec8c7-73ab-73f5-9184-f2cd5de986c3	fa11a222-2222-2222-2222-222222222222	019ec8c7-6cfa-727c-ac5d-c1c9f73d8b01	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	26.00	24.00	Descuento de stock - Comanda #019ec8c7-6cfa-727c-ac5d-c1c9f73d8b01	2026-06-15 00:56:15
019ec8c7-7549-70b8-b396-7a3850c9c8ce	fa11a111-1111-1111-1111-111111111111	019ec8c7-6cfa-727c-ac5d-c1c9f73d8b01	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.16	9.78	9.62	Descuento de stock - Comanda #019ec8c7-6cfa-727c-ac5d-c1c9f73d8b01	2026-06-15 00:56:15
019ec8c7-77b4-71e3-8ee5-6eaf6fb1b52a	77777777-7777-7777-7777-777777777777	019ec8c7-6cfa-727c-ac5d-c1c9f73d8b01	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	83.00	81.00	Descuento de stock - Comanda #019ec8c7-6cfa-727c-ac5d-c1c9f73d8b01	2026-06-15 00:56:16
019ec8dc-a0e1-7390-93d0-843f2b0c09bb	55555555-5555-5555-5555-555555555555	019ec8dc-9bb6-71c2-8409-26408bbd65b0	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.15	12.94	12.79	Descuento de stock - Comanda #019ec8dc-9bb6-71c2-8409-26408bbd65b0	2026-06-15 01:19:22
019ec8dc-a271-7232-92ec-352d8810d621	fa11a222-2222-2222-2222-222222222222	019ec8dc-9bb6-71c2-8409-26408bbd65b0	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	24.00	23.00	Descuento de stock - Comanda #019ec8dc-9bb6-71c2-8409-26408bbd65b0	2026-06-15 01:19:23
019ec8dc-a548-70ee-a0c9-abe521e0cdd8	fa11a111-1111-1111-1111-111111111111	019ec8dc-9bb6-71c2-8409-26408bbd65b0	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.08	9.62	9.54	Descuento de stock - Comanda #019ec8dc-9bb6-71c2-8409-26408bbd65b0	2026-06-15 01:19:23
019ec8de-8c80-7151-afd1-6785d0622a7d	11111111-1111-1111-1111-111111111111	019ec8de-86ee-7084-ad68-9c7cd4dd6051	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	97.00	95.00	Descuento de stock - Comanda #019ec8de-86ee-7084-ad68-9c7cd4dd6051	2026-06-15 01:21:28
019ec8de-8ee1-7094-af5b-a90a6bf48db8	22222222-2222-2222-2222-222222222222	019ec8de-86ee-7084-ad68-9c7cd4dd6051	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.30	25.05	24.75	Descuento de stock - Comanda #019ec8de-86ee-7084-ad68-9c7cd4dd6051	2026-06-15 01:21:29
019ec8de-9146-703d-a7de-7aa8cd1efcf8	33333333-3333-3333-3333-333333333333	019ec8de-86ee-7084-ad68-9c7cd4dd6051	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	4.00	154.00	150.00	Descuento de stock - Comanda #019ec8de-86ee-7084-ad68-9c7cd4dd6051	2026-06-15 01:21:29
019ec8de-93ae-7350-85be-cadcc3e78166	55555555-5555-5555-5555-555555555555	019ec8de-86ee-7084-ad68-9c7cd4dd6051	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.04	12.79	12.75	Descuento de stock - Comanda #019ec8de-86ee-7084-ad68-9c7cd4dd6051	2026-06-15 01:21:30
019ec8de-966e-72f4-8b9f-6ef35b92adf0	66666666-6666-6666-6666-666666666666	019ec8de-86ee-7084-ad68-9c7cd4dd6051	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.08	11.08	11.00	Descuento de stock - Comanda #019ec8de-86ee-7084-ad68-9c7cd4dd6051	2026-06-15 01:21:31
019ec8e0-2ce4-71e7-bd96-a8cad2faaad5	77777777-7777-7777-7777-777777777777	019ec8e0-2822-7348-a51f-69a8e8b0b7ae	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	10.00	81.00	71.00	Descuento de stock - Comanda #019ec8e0-2822-7348-a51f-69a8e8b0b7ae	2026-06-15 01:23:15
019ec9c5-0fe3-70a0-aca6-9fff185df9fd	22222222-2222-2222-2222-222222222222	019ec9c5-0a77-7117-9f4e-2dbea3f338f6	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	24.75	23.75	Descuento de stock - Comanda #019ec9c5-0a77-7117-9f4e-2dbea3f338f6	2026-06-15 05:33:15
019ec9c5-119d-73a2-8597-9a03f094075b	019ec4f2-590c-7139-9e8d-f25bcfc20568	019ec9c5-0a77-7117-9f4e-2dbea3f338f6	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	10.00	9.00	Descuento de stock - Comanda #019ec9c5-0a77-7117-9f4e-2dbea3f338f6	2026-06-15 05:33:16
019ec9c5-1330-701e-9701-0f6128c3a9c3	fa11a222-2222-2222-2222-222222222222	019ec9c5-0a77-7117-9f4e-2dbea3f338f6	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	23.00	21.00	Descuento de stock - Comanda #019ec9c5-0a77-7117-9f4e-2dbea3f338f6	2026-06-15 05:33:16
019ec9c5-14b9-70a4-adef-711800a95b2a	66666666-6666-6666-6666-666666666666	019ec9c5-0a77-7117-9f4e-2dbea3f338f6	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	11.00	10.00	Descuento de stock - Comanda #019ec9c5-0a77-7117-9f4e-2dbea3f338f6	2026-06-15 05:33:16
019ec9c5-164c-7226-814f-4611d656bbdd	fa11a111-1111-1111-1111-111111111111	019ec9c5-0a77-7117-9f4e-2dbea3f338f6	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.08	9.54	9.46	Descuento de stock - Comanda #019ec9c5-0a77-7117-9f4e-2dbea3f338f6	2026-06-15 05:33:17
019eca0e-5654-7203-956d-d99ece5435d7	019eca0e-5588-73b9-8c80-c525ebb30f14	\N	\N	adjust	20.00	0.00	20.00	Registro e ingreso inicial de ingrediente	2026-06-15 06:53:17
019eca44-f695-7322-bd67-1ba788514e06	019eca0e-5588-73b9-8c80-c525ebb30f14	\N	\N	add	10.00	20.00	30.00	Reabastecimiento manual	2026-06-15 07:52:57
019eca45-46b3-731e-9527-159868e7c126	019eca0e-5588-73b9-8c80-c525ebb30f14	\N	\N	add	10.00	30.00	40.00	Reabastecimiento manual	2026-06-15 07:53:18
019eca52-3109-72ad-a6f3-1bc3cc45f50c	77777777-7777-7777-7777-777777777777	019eca52-2c1e-713a-8433-80a385c59648	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	71.00	69.00	Descuento de stock - Comanda #019eca52-2c1e-713a-8433-80a385c59648	2026-06-15 08:07:24
019eca54-24b9-7198-bfeb-5cc75d008b0c	fa11a222-2222-2222-2222-222222222222	019eca54-1787-7106-90f0-78ef21a44670	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	3.00	21.00	18.00	Descuento de stock - Comanda #019eca54-1787-7106-90f0-78ef21a44670	2026-06-15 08:09:32
019eca54-26a1-70c7-9600-2208de0cb9dc	fa11a111-1111-1111-1111-111111111111	019eca54-1787-7106-90f0-78ef21a44670	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.16	9.46	9.30	Descuento de stock - Comanda #019eca54-1787-7106-90f0-78ef21a44670	2026-06-15 08:09:33
019eca54-295e-7268-9a24-5b1380fc0b81	22222222-2222-2222-2222-222222222222	019eca54-1787-7106-90f0-78ef21a44670	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	23.75	22.75	Descuento de stock - Comanda #019eca54-1787-7106-90f0-78ef21a44670	2026-06-15 08:09:33
019eca54-2b7c-73d6-8df5-19d553366f7f	019ec4f2-590c-7139-9e8d-f25bcfc20568	019eca54-1787-7106-90f0-78ef21a44670	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	9.00	8.00	Descuento de stock - Comanda #019eca54-1787-7106-90f0-78ef21a44670	2026-06-15 08:09:34
019eca54-2da8-7305-8ccd-224d93a04007	66666666-6666-6666-6666-666666666666	019eca54-1787-7106-90f0-78ef21a44670	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	10.00	9.00	Descuento de stock - Comanda #019eca54-1787-7106-90f0-78ef21a44670	2026-06-15 08:09:34
019eca54-3038-7067-a467-d90843eba122	77777777-7777-7777-7777-777777777777	019eca54-1787-7106-90f0-78ef21a44670	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	69.00	68.00	Descuento de stock - Comanda #019eca54-1787-7106-90f0-78ef21a44670	2026-06-15 08:09:35
019eca54-31d3-72b2-941c-d6687b9ebf45	44444444-4444-4444-4444-444444444444	019eca54-1787-7106-90f0-78ef21a44670	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.30	39.40	39.10	Descuento de stock - Comanda #019eca54-1787-7106-90f0-78ef21a44670	2026-06-15 08:09:35
019eca57-cb25-717e-b7e0-4352934eebc8	019eca57-ca5a-71f5-a2cf-e015d571452c	\N	\N	adjust	20.00	0.00	20.00	Registro e ingreso inicial de ingrediente	2026-06-15 08:13:31
019eca58-6508-718b-820c-2eabe67787d9	019eca58-630a-70ca-922d-f30fa31fd52e	\N	\N	adjust	25.00	0.00	25.00	Registro e ingreso inicial de ingrediente	2026-06-15 08:14:11
019eca58-fbe4-70f0-a16e-b742c5d5165c	019eca58-fb1a-72cc-86bf-a78adee7fe0d	\N	\N	adjust	20.00	0.00	20.00	Registro e ingreso inicial de ingrediente	2026-06-15 08:14:49
019eca59-a0a8-7073-a823-8c93965ee41b	019eca59-9f0a-7320-8b4c-047faf052db7	\N	\N	adjust	30.00	0.00	30.00	Registro e ingreso inicial de ingrediente	2026-06-15 08:15:32
019eca5a-943d-732d-a599-bd38fdaebef5	019eca5a-931c-71e1-aef8-1402c981b8e5	\N	\N	adjust	20.00	0.00	20.00	Registro e ingreso inicial de ingrediente	2026-06-15 08:16:34
019eca8f-ca7d-705b-822e-6aaf067ac425	fa11a222-2222-2222-2222-222222222222	019eca8f-c025-718c-ae8d-e880e7d5ccd2	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	18.00	17.00	Descuento de stock - Comanda #019eca8f-c025-718c-ae8d-e880e7d5ccd2	2026-06-15 09:14:41
019eca8f-cce2-7310-99ee-274f9ea05d8d	fa11a111-1111-1111-1111-111111111111	019eca8f-c025-718c-ae8d-e880e7d5ccd2	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.08	9.30	9.22	Descuento de stock - Comanda #019eca8f-c025-718c-ae8d-e880e7d5ccd2	2026-06-15 09:14:42
019eca8f-cfae-724c-8a35-9f4bd883dc60	77777777-7777-7777-7777-777777777777	019eca8f-c025-718c-ae8d-e880e7d5ccd2	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	68.00	66.00	Descuento de stock - Comanda #019eca8f-c025-718c-ae8d-e880e7d5ccd2	2026-06-15 09:14:42
019ecc57-d748-72c6-a53d-85441f160e3f	77777777-7777-7777-7777-777777777777	019ecc57-d262-72e1-9f5a-837b059a54af	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	66.00	65.00	Descuento de stock - Comanda #019ecc57-d262-72e1-9f5a-837b059a54af	2026-06-15 17:32:49
019ecc77-e149-7234-8d0d-da6a8f5b68a2	019eca59-9f0a-7320-8b4c-047faf052db7	019ecc77-d7a9-7378-bd78-0033a8a99e71	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	30.00	29.00	Descuento de stock - Comanda #019ecc77-d7a9-7378-bd78-0033a8a99e71	2026-06-15 18:07:49
019ecc77-e2e4-7121-812e-6658edc4957e	019eca5a-931c-71e1-aef8-1402c981b8e5	019ecc77-d7a9-7378-bd78-0033a8a99e71	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	20.00	19.00	Descuento de stock - Comanda #019ecc77-d7a9-7378-bd78-0033a8a99e71	2026-06-15 18:07:49
019ecc77-e47d-70e8-89f4-e80bebce5ab6	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019ecc77-d7a9-7378-bd78-0033a8a99e71	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	20.00	19.00	Descuento de stock - Comanda #019ecc77-d7a9-7378-bd78-0033a8a99e71	2026-06-15 18:07:49
019ecc77-e616-71b5-aeb7-3d111711f6e3	44444444-4444-4444-4444-444444444444	019ecc77-d7a9-7378-bd78-0033a8a99e71	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.30	39.10	38.80	Descuento de stock - Comanda #019ecc77-d7a9-7378-bd78-0033a8a99e71	2026-06-15 18:07:50
019ecc77-e7af-7270-8cb0-b010b603834c	77777777-7777-7777-7777-777777777777	019ecc77-d7a9-7378-bd78-0033a8a99e71	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	65.00	63.00	Descuento de stock - Comanda #019ecc77-d7a9-7378-bd78-0033a8a99e71	2026-06-15 18:07:50
019ecc77-e945-7307-b2ee-197be8f3d5ad	55555555-5555-5555-5555-555555555555	019ecc77-d7a9-7378-bd78-0033a8a99e71	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.15	12.75	12.60	Descuento de stock - Comanda #019ecc77-d7a9-7378-bd78-0033a8a99e71	2026-06-15 18:07:51
019ee155-1647-7255-bf5e-58c70c852ccf	fa11a222-2222-2222-2222-222222222222	019ee155-12f7-720c-b6cd-09d939c4260f	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	17.00	16.00	Descuento de stock - Comanda #019ee155-12f7-720c-b6cd-09d939c4260f	2026-06-19 19:21:50
019ee155-17ca-737e-ad5d-9ba850d40e00	fa11a111-1111-1111-1111-111111111111	019ee155-12f7-720c-b6cd-09d939c4260f	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	0.08	9.22	9.14	Descuento de stock - Comanda #019ee155-12f7-720c-b6cd-09d939c4260f	2026-06-19 19:21:50
019ee17a-41aa-70a8-a9e6-585241bf0498	11111111-1111-1111-1111-111111111111	019ee17a-3e9a-7122-b52e-9da2d160d271	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	95.00	94.00	Descuento de stock - Comanda #019ee17a-3e9a-7122-b52e-9da2d160d271	2026-06-19 20:02:26
019ee17a-4322-7354-b0e5-d10f1649bca6	22222222-2222-2222-2222-222222222222	019ee17a-3e9a-7122-b52e-9da2d160d271	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	0.15	22.75	22.60	Descuento de stock - Comanda #019ee17a-3e9a-7122-b52e-9da2d160d271	2026-06-19 20:02:26
019ee17a-4499-72bf-a1e0-39ee507803e4	33333333-3333-3333-3333-333333333333	019ee17a-3e9a-7122-b52e-9da2d160d271	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	2.00	150.00	148.00	Descuento de stock - Comanda #019ee17a-3e9a-7122-b52e-9da2d160d271	2026-06-19 20:02:27
019ee17a-4616-7225-9203-f02a2dfb5340	55555555-5555-5555-5555-555555555555	019ee17a-3e9a-7122-b52e-9da2d160d271	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	0.02	12.60	12.58	Descuento de stock - Comanda #019ee17a-3e9a-7122-b52e-9da2d160d271	2026-06-19 20:02:27
019ee17a-4791-73a2-870d-07a4f349d5ca	66666666-6666-6666-6666-666666666666	019ee17a-3e9a-7122-b52e-9da2d160d271	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	0.04	9.00	8.96	Descuento de stock - Comanda #019ee17a-3e9a-7122-b52e-9da2d160d271	2026-06-19 20:02:27
019ee17b-ba64-71f6-aa1b-226be5c669ee	019eca5a-931c-71e1-aef8-1402c981b8e5	019ee17b-b5ef-71ab-8360-03ce9caf8c9b	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	2.00	19.00	17.00	Descuento de stock - Comanda #019ee17b-b5ef-71ab-8360-03ce9caf8c9b	2026-06-19 20:04:02
019ee17b-bbe3-72fb-bbd2-7f47c55b3cc0	22222222-2222-2222-2222-222222222222	019ee17b-b5ef-71ab-8360-03ce9caf8c9b	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	2.00	22.60	20.60	Descuento de stock - Comanda #019ee17b-b5ef-71ab-8360-03ce9caf8c9b	2026-06-19 20:04:03
019ee17b-bd5b-729d-b2f5-66ecf60f23b6	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019ee17b-b5ef-71ab-8360-03ce9caf8c9b	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	19.00	18.00	Descuento de stock - Comanda #019ee17b-b5ef-71ab-8360-03ce9caf8c9b	2026-06-19 20:04:03
019ee17b-bed4-7208-805d-0c609cc86738	33333333-3333-3333-3333-333333333333	019ee17b-b5ef-71ab-8360-03ce9caf8c9b	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	2.00	148.00	146.00	Descuento de stock - Comanda #019ee17b-b5ef-71ab-8360-03ce9caf8c9b	2026-06-19 20:04:03
019ee17b-c04b-711a-8517-3e218d843a86	019ec506-c324-7141-9533-0d7c5a42f6d0	019ee17b-b5ef-71ab-8360-03ce9caf8c9b	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	30.00	29.00	Descuento de stock - Comanda #019ee17b-b5ef-71ab-8360-03ce9caf8c9b	2026-06-19 20:04:04
019ee17b-c1c2-7096-81c1-4330c98d17f4	019ec505-ee5b-7105-aa8e-e359ca694f76	019ee17b-b5ef-71ab-8360-03ce9caf8c9b	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	2.00	15.00	13.00	Descuento de stock - Comanda #019ee17b-b5ef-71ab-8360-03ce9caf8c9b	2026-06-19 20:04:04
019ee17b-c33a-70e2-99ab-85ae150e60af	66666666-6666-6666-6666-666666666666	019ee17b-b5ef-71ab-8360-03ce9caf8c9b	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	3.00	8.96	5.96	Descuento de stock - Comanda #019ee17b-b5ef-71ab-8360-03ce9caf8c9b	2026-06-19 20:04:05
019ee17b-c4b2-73dd-862e-d6fed43950e3	019ec4f2-590c-7139-9e8d-f25bcfc20568	019ee17b-b5ef-71ab-8360-03ce9caf8c9b	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	8.00	7.00	Descuento de stock - Comanda #019ee17b-b5ef-71ab-8360-03ce9caf8c9b	2026-06-19 20:04:05
019ee17b-c62d-7274-a0df-dc66d85adabf	fa11a222-2222-2222-2222-222222222222	019ee17b-b5ef-71ab-8360-03ce9caf8c9b	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	16.00	15.00	Descuento de stock - Comanda #019ee17b-b5ef-71ab-8360-03ce9caf8c9b	2026-06-19 20:04:05
019ee184-15da-7348-86b8-8e08740a9b62	44444444-4444-4444-4444-444444444444	019ee184-12e2-70d4-9d12-923dbe610517	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	0.30	38.80	38.50	Descuento de stock - Comanda #019ee184-12e2-70d4-9d12-923dbe610517	2026-06-19 20:13:10
019ee27b-33cd-7119-b7d1-ccdf36b8dad5	fa11a222-2222-2222-2222-222222222222	019ee27b-2d09-7085-b052-8c0a325cf05b	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	2.00	15.00	13.00	Descuento de stock - Comanda #019ee27b-2d09-7085-b052-8c0a325cf05b	2026-06-20 00:43:05
019ee27b-3694-7058-8342-10bd4c46f6ad	fa11a111-1111-1111-1111-111111111111	019ee27b-2d09-7085-b052-8c0a325cf05b	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	0.16	9.14	8.98	Descuento de stock - Comanda #019ee27b-2d09-7085-b052-8c0a325cf05b	2026-06-20 00:43:06
019eec7e-366a-7068-aabd-fab3f6fc2788	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019eec7e-2d5a-720b-acfd-ffc5ff1270fc	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	18.00	17.00	Descuento de stock - Comanda #019eec7e-2d5a-720b-acfd-ffc5ff1270fc	2026-06-21 23:22:34
019eec7e-37fb-7134-aa2a-8b3fd7f564b3	fa11a222-2222-2222-2222-222222222222	019eec7e-2d5a-720b-acfd-ffc5ff1270fc	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	13.00	12.00	Descuento de stock - Comanda #019eec7e-2d5a-720b-acfd-ffc5ff1270fc	2026-06-21 23:22:35
019eec7e-3980-710c-8c04-fd1c6af825be	fa11a111-1111-1111-1111-111111111111	019eec7e-2d5a-720b-acfd-ffc5ff1270fc	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	0.08	8.98	8.90	Descuento de stock - Comanda #019eec7e-2d5a-720b-acfd-ffc5ff1270fc	2026-06-21 23:22:35
019eec7e-3b05-7051-b25b-f49137c165f4	55555555-5555-5555-5555-555555555555	019eec7e-2d5a-720b-acfd-ffc5ff1270fc	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	0.15	12.58	12.43	Descuento de stock - Comanda #019eec7e-2d5a-720b-acfd-ffc5ff1270fc	2026-06-21 23:22:36
019eecb6-4358-71e5-b357-db3f25a3cd50	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019eecb6-3b26-70e3-a02a-e1f1391fe23f	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	17.00	16.00	Descuento de stock - Comanda #019eecb6-3b26-70e3-a02a-e1f1391fe23f	2026-06-22 00:23:48
019eecb6-44e2-720f-969f-403e41c8b228	77777777-7777-7777-7777-777777777777	019eecb6-3b26-70e3-a02a-e1f1391fe23f	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	63.00	62.00	Descuento de stock - Comanda #019eecb6-3b26-70e3-a02a-e1f1391fe23f	2026-06-22 00:23:48
019eecb6-9f81-73ef-80eb-9c582572a5d4	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019eecb6-9906-72a8-9c14-36931c170d88	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	16.00	15.00	Descuento de stock - Comanda #019eecb6-9906-72a8-9c14-36931c170d88	2026-06-22 00:24:11
019eecb6-a109-7339-9a64-a2f0594713fa	77777777-7777-7777-7777-777777777777	019eecb6-9906-72a8-9c14-36931c170d88	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	62.00	61.00	Descuento de stock - Comanda #019eecb6-9906-72a8-9c14-36931c170d88	2026-06-22 00:24:12
019eecb6-c6d7-73af-9f2a-bf7295138a01	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019eecb6-c08a-73c9-a7ae-c14b00ab13ec	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	15.00	14.00	Descuento de stock - Comanda #019eecb6-c08a-73c9-a7ae-c14b00ab13ec	2026-06-22 00:24:21
019eecb6-c85d-70bf-8cc8-54f64f26bfc8	77777777-7777-7777-7777-777777777777	019eecb6-c08a-73c9-a7ae-c14b00ab13ec	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	61.00	60.00	Descuento de stock - Comanda #019eecb6-c08a-73c9-a7ae-c14b00ab13ec	2026-06-22 00:24:22
019eecb8-b125-72f8-b41e-c94da9212db1	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019eecb8-a92e-703e-a6d6-abaf2c6ed39a	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	2.00	14.00	12.00	Descuento de stock - Comanda #019eecb8-a92e-703e-a6d6-abaf2c6ed39a	2026-06-22 00:26:27
019eecb8-b2b1-7171-8652-8c980a9be833	77777777-7777-7777-7777-777777777777	019eecb8-a92e-703e-a6d6-abaf2c6ed39a	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	60.00	59.00	Descuento de stock - Comanda #019eecb8-a92e-703e-a6d6-abaf2c6ed39a	2026-06-22 00:26:27
019eecb8-b43b-71f6-9a80-11439e0d4a6d	019eca0e-5588-73b9-8c80-c525ebb30f14	019eecb8-a92e-703e-a6d6-abaf2c6ed39a	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	40.00	39.00	Descuento de stock - Comanda #019eecb8-a92e-703e-a6d6-abaf2c6ed39a	2026-06-22 00:26:28
019eed52-1c4f-7099-b361-09c1b152de3b	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019eed52-1935-73f5-a0c0-bd29f80497d9	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	12.00	11.00	Descuento de stock - Comanda #019eed52-1935-73f5-a0c0-bd29f80497d9	2026-06-22 03:14:01
019f0fe5-b58b-72fd-b90d-1f09dbebad9a	77777777-7777-7777-7777-777777777777	019f0fe5-afd2-73d2-b49c-63c071020bde	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	59.00	58.00	Descuento de stock - Comanda #019f0fe5-afd2-73d2-b49c-63c071020bde	2026-06-28 20:22:20
019f0ff6-50f7-70ec-b37a-976dba2b9738	77777777-7777-7777-7777-777777777777	019f0ff6-4cba-7258-b602-579c1e4016aa	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	58.00	57.00	Descuento de stock - Comanda #019f0ff6-4cba-7258-b602-579c1e4016aa	2026-06-28 20:40:28
019f0ff6-52c4-73ed-8579-1d35c8f25e05	22222222-2222-2222-2222-222222222222	019f0ff6-4cba-7258-b602-579c1e4016aa	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	20.60	19.60	Descuento de stock - Comanda #019f0ff6-4cba-7258-b602-579c1e4016aa	2026-06-28 20:40:29
019f0ff6-548e-7054-88a8-45be0c0c311a	019ec4f2-590c-7139-9e8d-f25bcfc20568	019f0ff6-4cba-7258-b602-579c1e4016aa	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	7.00	6.00	Descuento de stock - Comanda #019f0ff6-4cba-7258-b602-579c1e4016aa	2026-06-28 20:40:29
019f0ff6-5655-72da-9968-f7d3564c73ed	fa11a222-2222-2222-2222-222222222222	019f0ff6-4cba-7258-b602-579c1e4016aa	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	12.00	11.00	Descuento de stock - Comanda #019f0ff6-4cba-7258-b602-579c1e4016aa	2026-06-28 20:40:30
019f25e7-938b-7239-b18c-f848c08b80b3	019eca5a-931c-71e1-aef8-1402c981b8e5	\N	\N	add	10.00	13.00	23.00	Reabastecimiento manual	2026-07-03 02:56:01
019f0ff6-581c-71b2-b9b5-4a808bbe2a21	66666666-6666-6666-6666-666666666666	019f0ff6-4cba-7258-b602-579c1e4016aa	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	5.96	4.96	Descuento de stock - Comanda #019f0ff6-4cba-7258-b602-579c1e4016aa	2026-06-28 20:40:30
019f0ff6-b325-737c-b7ff-c256122d7c63	77777777-7777-7777-7777-777777777777	019f0ff6-af77-72d7-ae35-374ddf7273cc	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	57.00	56.00	Descuento de stock - Comanda #019f0ff6-af77-72d7-ae35-374ddf7273cc	2026-06-28 20:40:53
019f0ff6-b4f7-73c6-8a7f-f0f4826af7d3	22222222-2222-2222-2222-222222222222	019f0ff6-af77-72d7-ae35-374ddf7273cc	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	19.60	18.60	Descuento de stock - Comanda #019f0ff6-af77-72d7-ae35-374ddf7273cc	2026-06-28 20:40:54
019f0ff6-b6cc-730a-8239-23313309ed80	019ec4f2-590c-7139-9e8d-f25bcfc20568	019f0ff6-af77-72d7-ae35-374ddf7273cc	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	6.00	5.00	Descuento de stock - Comanda #019f0ff6-af77-72d7-ae35-374ddf7273cc	2026-06-28 20:40:54
019f0ff6-b89e-7025-8c5b-d7a2ab2c75ca	fa11a222-2222-2222-2222-222222222222	019f0ff6-af77-72d7-ae35-374ddf7273cc	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	11.00	10.00	Descuento de stock - Comanda #019f0ff6-af77-72d7-ae35-374ddf7273cc	2026-06-28 20:40:55
019f0ff6-ba73-72e3-b366-a1cdfa395dd4	66666666-6666-6666-6666-666666666666	019f0ff6-af77-72d7-ae35-374ddf7273cc	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	4.96	3.96	Descuento de stock - Comanda #019f0ff6-af77-72d7-ae35-374ddf7273cc	2026-06-28 20:40:55
019f0ffe-ed95-73e2-9f90-b1483cf1b99c	22222222-2222-2222-2222-222222222222	019f0ffe-e9ba-71c0-950f-207905e4350c	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	18.60	17.60	Descuento de stock - Comanda #019f0ffe-e9ba-71c0-950f-207905e4350c	2026-06-28 20:49:53
019f0ffe-ef6a-71da-b00d-a9c4de9c7612	019ec4f2-590c-7139-9e8d-f25bcfc20568	019f0ffe-e9ba-71c0-950f-207905e4350c	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	5.00	4.00	Descuento de stock - Comanda #019f0ffe-e9ba-71c0-950f-207905e4350c	2026-06-28 20:49:53
019f0ffe-f144-7331-a306-027558b9b566	fa11a222-2222-2222-2222-222222222222	019f0ffe-e9ba-71c0-950f-207905e4350c	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	10.00	9.00	Descuento de stock - Comanda #019f0ffe-e9ba-71c0-950f-207905e4350c	2026-06-28 20:49:53
019f0ffe-f324-7087-a2be-b2c02862f813	66666666-6666-6666-6666-666666666666	019f0ffe-e9ba-71c0-950f-207905e4350c	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	3.96	2.96	Descuento de stock - Comanda #019f0ffe-e9ba-71c0-950f-207905e4350c	2026-06-28 20:49:54
019f0ffe-f505-719c-9af7-bc0d9f3d3d70	77777777-7777-7777-7777-777777777777	019f0ffe-e9ba-71c0-950f-207905e4350c	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	56.00	55.00	Descuento de stock - Comanda #019f0ffe-e9ba-71c0-950f-207905e4350c	2026-06-28 20:49:54
019f1021-b1ad-7118-b4c6-c7f391c9e7ec	77777777-7777-7777-7777-777777777777	019f1021-ae71-72d1-afaa-bfe05b0be689	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	55.00	54.00	Descuento de stock - Comanda #019f1021-ae71-72d1-afaa-bfe05b0be689	2026-06-28 21:27:51
019f1021-b393-73b3-9c95-c6ce9e3a0333	22222222-2222-2222-2222-222222222222	019f1021-ae71-72d1-afaa-bfe05b0be689	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	17.60	16.60	Descuento de stock - Comanda #019f1021-ae71-72d1-afaa-bfe05b0be689	2026-06-28 21:27:51
019f1021-b56a-709a-8fc1-0eacafe8c275	019ec4f2-590c-7139-9e8d-f25bcfc20568	019f1021-ae71-72d1-afaa-bfe05b0be689	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	4.00	3.00	Descuento de stock - Comanda #019f1021-ae71-72d1-afaa-bfe05b0be689	2026-06-28 21:27:52
019f1021-b739-7308-85f8-2499ee85d351	fa11a222-2222-2222-2222-222222222222	019f1021-ae71-72d1-afaa-bfe05b0be689	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	9.00	8.00	Descuento de stock - Comanda #019f1021-ae71-72d1-afaa-bfe05b0be689	2026-06-28 21:27:52
019f1021-b913-73df-9466-fc38bc054f6f	66666666-6666-6666-6666-666666666666	019f1021-ae71-72d1-afaa-bfe05b0be689	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	2.96	1.96	Descuento de stock - Comanda #019f1021-ae71-72d1-afaa-bfe05b0be689	2026-06-28 21:27:53
019f1033-689f-7132-b6b3-3832984a44c8	22222222-2222-2222-2222-222222222222	019f1033-6554-70ef-a8d9-a2baa3f76b83	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	16.60	15.60	Descuento de stock - Comanda #019f1033-6554-70ef-a8d9-a2baa3f76b83	2026-06-28 21:47:12
019f1033-6a70-72df-8367-83188e2c3e0f	019ec4f2-590c-7139-9e8d-f25bcfc20568	019f1033-6554-70ef-a8d9-a2baa3f76b83	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	3.00	2.00	Descuento de stock - Comanda #019f1033-6554-70ef-a8d9-a2baa3f76b83	2026-06-28 21:47:12
019f1033-6c39-7166-ae85-285847797f4e	fa11a222-2222-2222-2222-222222222222	019f1033-6554-70ef-a8d9-a2baa3f76b83	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	8.00	7.00	Descuento de stock - Comanda #019f1033-6554-70ef-a8d9-a2baa3f76b83	2026-06-28 21:47:13
019f1033-6e03-70ec-ae1e-2b517e5ed49c	66666666-6666-6666-6666-666666666666	019f1033-6554-70ef-a8d9-a2baa3f76b83	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	1.96	0.96	Descuento de stock - Comanda #019f1033-6554-70ef-a8d9-a2baa3f76b83	2026-06-28 21:47:13
019f1033-6fd6-7213-8206-cd8a24e36a02	77777777-7777-7777-7777-777777777777	019f1033-6554-70ef-a8d9-a2baa3f76b83	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	54.00	53.00	Descuento de stock - Comanda #019f1033-6554-70ef-a8d9-a2baa3f76b83	2026-06-28 21:47:14
019f1034-7175-73bb-a7e5-f5065ac5ba8d	019ec4f2-590c-7139-9e8d-f25bcfc20568	\N	\N	add	10.00	2.00	12.00	Reabastecimiento manual	2026-06-28 21:48:20
019f1034-c964-7310-b12b-9d2899d8b7e5	fa11a222-2222-2222-2222-222222222222	\N	\N	add	10.00	7.00	17.00	Reabastecimiento manual	2026-06-28 21:48:42
019f1035-190d-70f3-bee5-ac6669919686	66666666-6666-6666-6666-666666666666	\N	\N	add	10.00	0.96	10.96	Reabastecimiento manual	2026-06-28 21:49:03
019f1035-2451-72a6-b93c-7d358791a839	66666666-6666-6666-6666-666666666666	\N	\N	add	10.00	10.96	20.96	Reabastecimiento manual	2026-06-28 21:49:06
019f1035-2fd6-7150-a8cc-af6a5647e7c9	66666666-6666-6666-6666-666666666666	\N	\N	add	10.00	20.96	30.96	Reabastecimiento manual	2026-06-28 21:49:08
019f1035-3b86-7274-b01c-567a990f9692	66666666-6666-6666-6666-666666666666	\N	\N	add	10.00	30.96	40.96	Reabastecimiento manual	2026-06-28 21:49:11
019f1035-478b-7159-b42d-1ac08ec9d340	66666666-6666-6666-6666-666666666666	\N	\N	add	10.00	40.96	50.96	Reabastecimiento manual	2026-06-28 21:49:15
019f1035-52f3-7271-8459-7f5f7750dbaf	66666666-6666-6666-6666-666666666666	\N	\N	add	10.00	50.96	60.96	Reabastecimiento manual	2026-06-28 21:49:17
019f1035-5df1-7204-ab80-3b71a0926096	66666666-6666-6666-6666-666666666666	\N	\N	add	10.00	60.96	70.96	Reabastecimiento manual	2026-06-28 21:49:20
019f1035-6912-707e-a4b5-b6cb5ffd59e7	fa11a222-2222-2222-2222-222222222222	\N	\N	add	10.00	17.00	27.00	Reabastecimiento manual	2026-06-28 21:49:23
019f1035-7ba1-7298-bfe4-5e311f04e162	fa11a222-2222-2222-2222-222222222222	\N	\N	add	10.00	27.00	37.00	Reabastecimiento manual	2026-06-28 21:49:28
019f1035-8754-7305-bca9-ee2f1c945aec	fa11a222-2222-2222-2222-222222222222	\N	\N	add	10.00	37.00	47.00	Reabastecimiento manual	2026-06-28 21:49:31
019f103b-7741-70be-bfaf-4fa776363ad3	77777777-7777-7777-7777-777777777777	019f103b-747b-723a-a3ab-6fa5a63422ac	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	53.00	52.00	Descuento de stock - Comanda #019f103b-747b-723a-a3ab-6fa5a63422ac	2026-06-28 21:56:00
019f103b-791e-739f-96d0-bbe700c07546	22222222-2222-2222-2222-222222222222	019f103b-747b-723a-a3ab-6fa5a63422ac	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	15.60	14.60	Descuento de stock - Comanda #019f103b-747b-723a-a3ab-6fa5a63422ac	2026-06-28 21:56:00
019f103b-7ae8-735a-a1b8-6cade81adc41	019ec4f2-590c-7139-9e8d-f25bcfc20568	019f103b-747b-723a-a3ab-6fa5a63422ac	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	12.00	11.00	Descuento de stock - Comanda #019f103b-747b-723a-a3ab-6fa5a63422ac	2026-06-28 21:56:01
019f103b-7c9f-70c3-a733-ba9c64675210	fa11a222-2222-2222-2222-222222222222	019f103b-747b-723a-a3ab-6fa5a63422ac	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	47.00	46.00	Descuento de stock - Comanda #019f103b-747b-723a-a3ab-6fa5a63422ac	2026-06-28 21:56:01
019f103b-7e57-70b7-ace1-b36422a0c557	66666666-6666-6666-6666-666666666666	019f103b-747b-723a-a3ab-6fa5a63422ac	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	70.96	69.96	Descuento de stock - Comanda #019f103b-747b-723a-a3ab-6fa5a63422ac	2026-06-28 21:56:02
019f106d-4ec0-71db-a408-cd287f9f2d45	44444444-4444-4444-4444-444444444444	019f106d-4a90-700d-9910-7c5ecf6884e7	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	0.30	38.50	38.20	Descuento de stock - Comanda #019f106d-4a90-700d-9910-7c5ecf6884e7	2026-06-28 22:50:26
019f10a3-672d-71b9-aa66-64c3546e0084	019eca5a-931c-71e1-aef8-1402c981b8e5	019f10a3-5d82-7031-b749-fe5a7e2089e1	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	2.00	17.00	15.00	Descuento de stock - Comanda #019f10a3-5d82-7031-b749-fe5a7e2089e1	2026-06-28 23:49:32
019f10a3-68c5-709b-92cd-bab266cae3da	22222222-2222-2222-2222-222222222222	019f10a3-5d82-7031-b749-fe5a7e2089e1	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	4.15	14.60	10.45	Descuento de stock - Comanda #019f10a3-5d82-7031-b749-fe5a7e2089e1	2026-06-28 23:49:32
019f10a3-6a56-722c-b2ef-1d7a0a7cc441	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f10a3-5d82-7031-b749-fe5a7e2089e1	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	11.00	10.00	Descuento de stock - Comanda #019f10a3-5d82-7031-b749-fe5a7e2089e1	2026-06-28 23:49:32
019f10a3-6be9-70a2-b64a-a361319e0513	33333333-3333-3333-3333-333333333333	019f10a3-5d82-7031-b749-fe5a7e2089e1	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	5.00	146.00	141.00	Descuento de stock - Comanda #019f10a3-5d82-7031-b749-fe5a7e2089e1	2026-06-28 23:49:33
019f10a3-6d7c-724d-9d8f-5dd5a2b5bcd4	019ec506-c324-7141-9533-0d7c5a42f6d0	019f10a3-5d82-7031-b749-fe5a7e2089e1	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	29.00	28.00	Descuento de stock - Comanda #019f10a3-5d82-7031-b749-fe5a7e2089e1	2026-06-28 23:49:33
019f10a3-6f4d-71ba-80bc-ffa4adaff192	019ec505-ee5b-7105-aa8e-e359ca694f76	019f10a3-5d82-7031-b749-fe5a7e2089e1	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	2.00	13.00	11.00	Descuento de stock - Comanda #019f10a3-5d82-7031-b749-fe5a7e2089e1	2026-06-28 23:49:34
019f10a3-71b8-72d5-a314-f00179f62a51	66666666-6666-6666-6666-666666666666	019f10a3-5d82-7031-b749-fe5a7e2089e1	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	4.04	69.96	65.92	Descuento de stock - Comanda #019f10a3-5d82-7031-b749-fe5a7e2089e1	2026-06-28 23:49:34
019f10a3-73f2-71ff-80d9-5eb33ba7513b	55555555-5555-5555-5555-555555555555	019f10a3-5d82-7031-b749-fe5a7e2089e1	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.02	12.43	11.41	Descuento de stock - Comanda #019f10a3-5d82-7031-b749-fe5a7e2089e1	2026-06-28 23:49:35
019f10a3-7585-73f3-8ae2-8765a525fa3a	fa11a111-1111-1111-1111-111111111111	019f10a3-5d82-7031-b749-fe5a7e2089e1	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	8.90	7.90	Descuento de stock - Comanda #019f10a3-5d82-7031-b749-fe5a7e2089e1	2026-06-28 23:49:35
019f10a3-7716-735b-92ae-6fa3f70176af	11111111-1111-1111-1111-111111111111	019f10a3-5d82-7031-b749-fe5a7e2089e1	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	2.00	94.00	92.00	Descuento de stock - Comanda #019f10a3-5d82-7031-b749-fe5a7e2089e1	2026-06-28 23:49:36
019f10a3-78a9-7039-8ba8-ca7c03077aa8	77777777-7777-7777-7777-777777777777	019f10a3-5d82-7031-b749-fe5a7e2089e1	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	52.00	51.00	Descuento de stock - Comanda #019f10a3-5d82-7031-b749-fe5a7e2089e1	2026-06-28 23:49:36
019f10a3-7a38-7323-85e6-9965d29bf576	019ec4f2-590c-7139-9e8d-f25bcfc20568	019f10a3-5d82-7031-b749-fe5a7e2089e1	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	11.00	10.00	Descuento de stock - Comanda #019f10a3-5d82-7031-b749-fe5a7e2089e1	2026-06-28 23:49:36
019f10a3-7bcb-7325-9155-a89153850fb1	fa11a222-2222-2222-2222-222222222222	019f10a3-5d82-7031-b749-fe5a7e2089e1	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	46.00	45.00	Descuento de stock - Comanda #019f10a3-5d82-7031-b749-fe5a7e2089e1	2026-06-28 23:49:37
019f10a3-bc46-70fe-be0f-fc986d504ee2	019eca5a-931c-71e1-aef8-1402c981b8e5	019f10a3-b2ce-72a8-aad9-c95c10c7c40f	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	2.00	15.00	13.00	Descuento de stock - Comanda #019f10a3-b2ce-72a8-aad9-c95c10c7c40f	2026-06-28 23:49:53
019f10a3-bddd-72cf-8299-76cbf8acba09	22222222-2222-2222-2222-222222222222	019f10a3-b2ce-72a8-aad9-c95c10c7c40f	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	4.15	10.45	6.30	Descuento de stock - Comanda #019f10a3-b2ce-72a8-aad9-c95c10c7c40f	2026-06-28 23:49:54
019f10a3-bf6e-7230-ae37-ab48968f347d	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f10a3-b2ce-72a8-aad9-c95c10c7c40f	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	10.00	9.00	Descuento de stock - Comanda #019f10a3-b2ce-72a8-aad9-c95c10c7c40f	2026-06-28 23:49:54
019f10a3-c12b-7278-8e88-5741f8d9d3f4	33333333-3333-3333-3333-333333333333	019f10a3-b2ce-72a8-aad9-c95c10c7c40f	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	5.00	141.00	136.00	Descuento de stock - Comanda #019f10a3-b2ce-72a8-aad9-c95c10c7c40f	2026-06-28 23:49:55
019f10a3-c2ce-716d-b09c-9f37596cfb9c	019ec506-c324-7141-9533-0d7c5a42f6d0	019f10a3-b2ce-72a8-aad9-c95c10c7c40f	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	28.00	27.00	Descuento de stock - Comanda #019f10a3-b2ce-72a8-aad9-c95c10c7c40f	2026-06-28 23:49:55
019f10a3-c462-732c-b44b-ca48ad66697d	019ec505-ee5b-7105-aa8e-e359ca694f76	019f10a3-b2ce-72a8-aad9-c95c10c7c40f	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	2.00	11.00	9.00	Descuento de stock - Comanda #019f10a3-b2ce-72a8-aad9-c95c10c7c40f	2026-06-28 23:49:55
019f10a3-c5f5-72e2-bb0b-1f09945b4ab2	66666666-6666-6666-6666-666666666666	019f10a3-b2ce-72a8-aad9-c95c10c7c40f	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	4.04	65.92	61.88	Descuento de stock - Comanda #019f10a3-b2ce-72a8-aad9-c95c10c7c40f	2026-06-28 23:49:56
019f10a3-c789-73dc-b2ad-32ea0a868842	55555555-5555-5555-5555-555555555555	019f10a3-b2ce-72a8-aad9-c95c10c7c40f	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.02	11.41	10.39	Descuento de stock - Comanda #019f10a3-b2ce-72a8-aad9-c95c10c7c40f	2026-06-28 23:49:56
019f10a3-c91c-72d9-a37d-e483b843d2ed	fa11a111-1111-1111-1111-111111111111	019f10a3-b2ce-72a8-aad9-c95c10c7c40f	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	7.90	6.90	Descuento de stock - Comanda #019f10a3-b2ce-72a8-aad9-c95c10c7c40f	2026-06-28 23:49:57
019f10a3-cab1-704c-a562-efbfd75d76db	11111111-1111-1111-1111-111111111111	019f10a3-b2ce-72a8-aad9-c95c10c7c40f	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	2.00	92.00	90.00	Descuento de stock - Comanda #019f10a3-b2ce-72a8-aad9-c95c10c7c40f	2026-06-28 23:49:57
019f10a3-cc46-713d-98bb-a9918bd861c0	77777777-7777-7777-7777-777777777777	019f10a3-b2ce-72a8-aad9-c95c10c7c40f	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	51.00	50.00	Descuento de stock - Comanda #019f10a3-b2ce-72a8-aad9-c95c10c7c40f	2026-06-28 23:49:57
019f10a3-cdd8-7208-b22e-380d74cdc601	019ec4f2-590c-7139-9e8d-f25bcfc20568	019f10a3-b2ce-72a8-aad9-c95c10c7c40f	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	10.00	9.00	Descuento de stock - Comanda #019f10a3-b2ce-72a8-aad9-c95c10c7c40f	2026-06-28 23:49:58
019f10a3-cf6a-709a-afba-0f5d73a6f449	fa11a222-2222-2222-2222-222222222222	019f10a3-b2ce-72a8-aad9-c95c10c7c40f	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	45.00	44.00	Descuento de stock - Comanda #019f10a3-b2ce-72a8-aad9-c95c10c7c40f	2026-06-28 23:49:58
019f10d7-9ceb-730d-8239-20520d7ace83	22222222-2222-2222-2222-222222222222	019f10d7-9a8d-73ea-87eb-69c3bbb6676a	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	3.00	6.30	3.30	Descuento de stock - Comanda #019f10d7-9a8d-73ea-87eb-69c3bbb6676a	2026-06-29 00:46:33
019f10d7-9e81-722e-8046-dcfcbfca9673	019ec4f2-590c-7139-9e8d-f25bcfc20568	019f10d7-9a8d-73ea-87eb-69c3bbb6676a	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	9.00	8.00	Descuento de stock - Comanda #019f10d7-9a8d-73ea-87eb-69c3bbb6676a	2026-06-29 00:46:34
019f10d7-a011-73f6-a761-92377750e7df	fa11a222-2222-2222-2222-222222222222	019f10d7-9a8d-73ea-87eb-69c3bbb6676a	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	44.00	43.00	Descuento de stock - Comanda #019f10d7-9a8d-73ea-87eb-69c3bbb6676a	2026-06-29 00:46:34
019f10d7-a1a2-71c9-9d7c-9aad960ac36a	66666666-6666-6666-6666-666666666666	019f10d7-9a8d-73ea-87eb-69c3bbb6676a	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	2.00	61.88	59.88	Descuento de stock - Comanda #019f10d7-9a8d-73ea-87eb-69c3bbb6676a	2026-06-29 00:46:34
019f10d7-a335-70fa-a2d2-7d9be7a1f2a9	33333333-3333-3333-3333-333333333333	019f10d7-9a8d-73ea-87eb-69c3bbb6676a	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	136.00	135.00	Descuento de stock - Comanda #019f10d7-9a8d-73ea-87eb-69c3bbb6676a	2026-06-29 00:46:35
019f10d7-a4c7-7193-a044-672cf38f4b8e	55555555-5555-5555-5555-555555555555	019f10d7-9a8d-73ea-87eb-69c3bbb6676a	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	10.39	9.39	Descuento de stock - Comanda #019f10d7-9a8d-73ea-87eb-69c3bbb6676a	2026-06-29 00:46:35
019f10d7-a657-72fa-bb80-9cd3decfe3d7	fa11a111-1111-1111-1111-111111111111	019f10d7-9a8d-73ea-87eb-69c3bbb6676a	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	6.90	5.90	Descuento de stock - Comanda #019f10d7-9a8d-73ea-87eb-69c3bbb6676a	2026-06-29 00:46:36
019f10d7-a7e8-73f6-aa9e-07d58059d6e4	11111111-1111-1111-1111-111111111111	019f10d7-9a8d-73ea-87eb-69c3bbb6676a	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	90.00	89.00	Descuento de stock - Comanda #019f10d7-9a8d-73ea-87eb-69c3bbb6676a	2026-06-29 00:46:36
019f10d7-a979-711c-99a9-baa840a64142	019eca0e-5588-73b9-8c80-c525ebb30f14	019f10d7-9a8d-73ea-87eb-69c3bbb6676a	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	39.00	38.00	Descuento de stock - Comanda #019f10d7-9a8d-73ea-87eb-69c3bbb6676a	2026-06-29 00:46:36
019f1a54-7fd5-710c-a6f5-93111dd02c79	55555555-5555-5555-5555-555555555555	019f1a54-7d4b-71c2-a89b-d3c3b5605ee0	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.15	9.39	9.24	Descuento de stock - Comanda #019f1a54-7d4b-71c2-a89b-d3c3b5605ee0	2026-06-30 20:59:33
019f1a6e-ad08-7377-bdfb-ddd252542e30	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f1a6e-aa93-7073-b93e-9eadb23d214b	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	9.00	8.00	Descuento de stock - Comanda #019f1a6e-aa93-7073-b93e-9eadb23d214b	2026-06-30 21:28:08
019f1a6e-aea8-73dd-b4de-78686a19578b	77777777-7777-7777-7777-777777777777	019f1a6e-aa93-7073-b93e-9eadb23d214b	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	50.00	49.00	Descuento de stock - Comanda #019f1a6e-aa93-7073-b93e-9eadb23d214b	2026-06-30 21:28:09
019f1aa6-9b62-72c9-bad6-43790a9100f2	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f1aa6-98d4-739f-9368-5f036ef76e58	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	8.00	7.00	Descuento de stock - Comanda #019f1aa6-98d4-739f-9368-5f036ef76e58	2026-06-30 22:29:14
019f1aa6-9cff-72fc-b91b-2939375d32dd	77777777-7777-7777-7777-777777777777	019f1aa6-98d4-739f-9368-5f036ef76e58	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	49.00	48.00	Descuento de stock - Comanda #019f1aa6-98d4-739f-9368-5f036ef76e58	2026-06-30 22:29:14
019f1ad3-79da-7326-b0ab-7f320cbbded5	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f1ad3-773f-73f6-8d15-d6e7a1f00dcc	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	7.00	6.00	Descuento de stock - Comanda #019f1ad3-773f-73f6-8d15-d6e7a1f00dcc	2026-06-30 23:18:14
019f1ad3-7b78-720a-af27-98f123cdee9c	77777777-7777-7777-7777-777777777777	019f1ad3-773f-73f6-8d15-d6e7a1f00dcc	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	48.00	47.00	Descuento de stock - Comanda #019f1ad3-773f-73f6-8d15-d6e7a1f00dcc	2026-06-30 23:18:15
019f1ad4-4d38-7235-a6f1-8eaa5e61b78a	22222222-2222-2222-2222-222222222222	019f1ad4-4acb-719d-b097-ee760ab2a546	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	3.30	2.30	Descuento de stock - Comanda #019f1ad4-4acb-719d-b097-ee760ab2a546	2026-06-30 23:19:08
019f1ad4-4ed4-7110-9429-7b93c15921be	019ec4f2-590c-7139-9e8d-f25bcfc20568	019f1ad4-4acb-719d-b097-ee760ab2a546	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	8.00	7.00	Descuento de stock - Comanda #019f1ad4-4acb-719d-b097-ee760ab2a546	2026-06-30 23:19:09
019f1ad4-5073-721e-89d3-1dd8e31179c7	fa11a222-2222-2222-2222-222222222222	019f1ad4-4acb-719d-b097-ee760ab2a546	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	43.00	42.00	Descuento de stock - Comanda #019f1ad4-4acb-719d-b097-ee760ab2a546	2026-06-30 23:19:09
019f1ad4-5211-70ab-88ba-002035c995f5	66666666-6666-6666-6666-666666666666	019f1ad4-4acb-719d-b097-ee760ab2a546	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	59.88	58.88	Descuento de stock - Comanda #019f1ad4-4acb-719d-b097-ee760ab2a546	2026-06-30 23:19:10
019f1ad4-53af-735b-b191-e3ef0b7c0363	77777777-7777-7777-7777-777777777777	019f1ad4-4acb-719d-b097-ee760ab2a546	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	47.00	46.00	Descuento de stock - Comanda #019f1ad4-4acb-719d-b097-ee760ab2a546	2026-06-30 23:19:10
019f1ad5-bb5f-7095-a0fd-ac620df0c107	77777777-7777-7777-7777-777777777777	019f1ad5-b8eb-715b-a10f-ae63d5dbb41c	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	46.00	45.00	Descuento de stock - Comanda #019f1ad5-b8eb-715b-a10f-ae63d5dbb41c	2026-06-30 23:20:42
019f1ad5-bcfc-72ff-bb50-319fe4390e9a	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f1ad5-b8eb-715b-a10f-ae63d5dbb41c	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	6.00	5.00	Descuento de stock - Comanda #019f1ad5-b8eb-715b-a10f-ae63d5dbb41c	2026-06-30 23:20:43
019f1aef-d7f0-7005-ba79-afa4965ab125	77777777-7777-7777-7777-777777777777	019f1aef-d55e-7075-800c-4c0c2340a520	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	45.00	44.00	Descuento de stock - Comanda #019f1aef-d55e-7075-800c-4c0c2340a520	2026-06-30 23:49:13
019f1aef-d996-72eb-a304-f2ea04655a01	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f1aef-d55e-7075-800c-4c0c2340a520	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	5.00	4.00	Descuento de stock - Comanda #019f1aef-d55e-7075-800c-4c0c2340a520	2026-06-30 23:49:14
019f1aef-db35-7201-9ac0-e002defb25cc	22222222-2222-2222-2222-222222222222	019f1aef-d55e-7075-800c-4c0c2340a520	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	2.30	0.30	Descuento de stock - Comanda #019f1aef-d55e-7075-800c-4c0c2340a520	2026-06-30 23:49:14
019f1aef-dcd3-72ce-8123-3d3299a09ce2	019ec4f2-590c-7139-9e8d-f25bcfc20568	019f1aef-d55e-7075-800c-4c0c2340a520	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	7.00	5.00	Descuento de stock - Comanda #019f1aef-d55e-7075-800c-4c0c2340a520	2026-06-30 23:49:15
019f1aef-de75-7229-be6c-65b6a182358e	fa11a222-2222-2222-2222-222222222222	019f1aef-d55e-7075-800c-4c0c2340a520	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	42.00	40.00	Descuento de stock - Comanda #019f1aef-d55e-7075-800c-4c0c2340a520	2026-06-30 23:49:15
019f1aef-e016-71d0-938e-78276212340e	66666666-6666-6666-6666-666666666666	019f1aef-d55e-7075-800c-4c0c2340a520	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	58.88	56.88	Descuento de stock - Comanda #019f1aef-d55e-7075-800c-4c0c2340a520	2026-06-30 23:49:15
019f1af0-54e8-71d5-850d-5660f2a270b5	22222222-2222-2222-2222-222222222222	\N	\N	add	10.00	0.30	10.30	Reabastecimiento manual	2026-06-30 23:49:45
019f1af0-a340-7108-8029-ac49b0082d11	77777777-7777-7777-7777-777777777777	019f1af0-a0d4-70e8-84d9-135f781bf226	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	44.00	43.00	Descuento de stock - Comanda #019f1af0-a0d4-70e8-84d9-135f781bf226	2026-06-30 23:50:05
019f1af0-a4de-7271-8775-252dfee37937	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f1af0-a0d4-70e8-84d9-135f781bf226	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	4.00	3.00	Descuento de stock - Comanda #019f1af0-a0d4-70e8-84d9-135f781bf226	2026-06-30 23:50:06
019f1af0-a679-72d7-ba05-b2362415a4d0	22222222-2222-2222-2222-222222222222	019f1af0-a0d4-70e8-84d9-135f781bf226	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	10.30	8.30	Descuento de stock - Comanda #019f1af0-a0d4-70e8-84d9-135f781bf226	2026-06-30 23:50:06
019f1af0-a819-7110-9954-f23660134232	019ec4f2-590c-7139-9e8d-f25bcfc20568	019f1af0-a0d4-70e8-84d9-135f781bf226	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	5.00	3.00	Descuento de stock - Comanda #019f1af0-a0d4-70e8-84d9-135f781bf226	2026-06-30 23:50:07
019f1af0-a9b4-72db-84bd-72ccc31a086d	fa11a222-2222-2222-2222-222222222222	019f1af0-a0d4-70e8-84d9-135f781bf226	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	40.00	38.00	Descuento de stock - Comanda #019f1af0-a0d4-70e8-84d9-135f781bf226	2026-06-30 23:50:07
019f1af0-ab56-73f0-b801-4ecc355882b8	66666666-6666-6666-6666-666666666666	019f1af0-a0d4-70e8-84d9-135f781bf226	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	56.88	54.88	Descuento de stock - Comanda #019f1af0-a0d4-70e8-84d9-135f781bf226	2026-06-30 23:50:07
019f1af8-b5af-7001-bf7a-789b3eb6ea34	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f1af8-b33a-71c2-9033-14a5e9a63541	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	3.00	2.00	Descuento de stock - Comanda #019f1af8-b33a-71c2-9033-14a5e9a63541	2026-06-30 23:58:54
019f1af9-52d6-729c-8391-57393bfb4078	22222222-2222-2222-2222-222222222222	019f1af9-5061-71d7-8257-a1bf99cd9e8b	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	8.30	6.30	Descuento de stock - Comanda #019f1af9-5061-71d7-8257-a1bf99cd9e8b	2026-06-30 23:59:35
019f1af9-5478-7120-a65f-0d0b54adf2c4	019ec4f2-590c-7139-9e8d-f25bcfc20568	019f1af9-5061-71d7-8257-a1bf99cd9e8b	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	3.00	1.00	Descuento de stock - Comanda #019f1af9-5061-71d7-8257-a1bf99cd9e8b	2026-06-30 23:59:35
019f1af9-5617-7375-b45b-906af4643688	fa11a222-2222-2222-2222-222222222222	019f1af9-5061-71d7-8257-a1bf99cd9e8b	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	38.00	36.00	Descuento de stock - Comanda #019f1af9-5061-71d7-8257-a1bf99cd9e8b	2026-06-30 23:59:35
019f1af9-57b8-7333-ba03-acc65885ddc5	66666666-6666-6666-6666-666666666666	019f1af9-5061-71d7-8257-a1bf99cd9e8b	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	54.88	52.88	Descuento de stock - Comanda #019f1af9-5061-71d7-8257-a1bf99cd9e8b	2026-06-30 23:59:36
019f1b0e-2d59-70c3-ae72-95173912e0fd	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f1b0e-2ae4-706a-984c-da7547272e3d	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	2.00	1.00	Descuento de stock - Comanda #019f1b0e-2ae4-706a-984c-da7547272e3d	2026-07-01 00:22:21
019f1b0f-b6cd-71a4-8081-fd8b8e44a2a6	77777777-7777-7777-7777-777777777777	019f1b0f-b456-7085-a599-83fffbc865ed	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	43.00	41.00	Descuento de stock - Comanda #019f1b0f-b456-7085-a599-83fffbc865ed	2026-07-01 00:24:02
019f1b12-5720-735d-bbdc-928bce1542c9	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f1b12-54b1-7220-8338-f2e926479a83	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	1.00	0.00	Descuento de stock - Comanda #019f1b12-54b1-7220-8338-f2e926479a83	2026-07-01 00:26:54
019f1b12-58bf-701a-aa5f-89910a038762	77777777-7777-7777-7777-777777777777	019f1b12-54b1-7220-8338-f2e926479a83	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	41.00	40.00	Descuento de stock - Comanda #019f1b12-54b1-7220-8338-f2e926479a83	2026-07-01 00:26:55
019f1b1c-b37e-7144-9130-da35d9e23747	019ec4f2-590c-7139-9e8d-f25bcfc20568	\N	\N	add	10.00	1.00	11.00	Reabastecimiento manual	2026-07-01 00:38:13
019f1b1c-d79f-7373-97c6-a13a5c17dbbb	019eca58-fb1a-72cc-86bf-a78adee7fe0d	\N	\N	add	10.00	0.00	10.00	Reabastecimiento manual	2026-07-01 00:38:22
019f1b1d-70e9-709a-a465-f7715265963f	77777777-7777-7777-7777-777777777777	019f1b1d-6e71-707a-90b7-0d268d84ed49	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	40.00	39.00	Descuento de stock - Comanda #019f1b1d-6e71-707a-90b7-0d268d84ed49	2026-07-01 00:39:02
019f1b1d-7286-71b3-81e6-fb7636e3eb0e	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f1b1d-6e71-707a-90b7-0d268d84ed49	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	10.00	9.00	Descuento de stock - Comanda #019f1b1d-6e71-707a-90b7-0d268d84ed49	2026-07-01 00:39:02
019f1b1d-7422-7376-a307-cd02dd065fb9	fa11a222-2222-2222-2222-222222222222	019f1b1d-6e71-707a-90b7-0d268d84ed49	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	36.00	35.00	Descuento de stock - Comanda #019f1b1d-6e71-707a-90b7-0d268d84ed49	2026-07-01 00:39:02
019f1b1d-75bf-7336-98b8-0db8f1fd1a5b	fa11a111-1111-1111-1111-111111111111	019f1b1d-6e71-707a-90b7-0d268d84ed49	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.08	5.90	5.82	Descuento de stock - Comanda #019f1b1d-6e71-707a-90b7-0d268d84ed49	2026-07-01 00:39:03
019f1b1d-775b-7047-a5c4-c8243575b850	55555555-5555-5555-5555-555555555555	019f1b1d-6e71-707a-90b7-0d268d84ed49	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.15	9.24	9.09	Descuento de stock - Comanda #019f1b1d-6e71-707a-90b7-0d268d84ed49	2026-07-01 00:39:03
019f1b1e-8ed9-739e-a923-255dac7e8089	019eca58-fb1a-72cc-86bf-a78adee7fe0d	\N	\N	add	10.00	9.00	19.00	Reabastecimiento manual	2026-07-01 00:40:15
019f1b1e-b6ce-71fe-a92e-3704c4cdfc72	019eca58-fb1a-72cc-86bf-a78adee7fe0d	\N	\N	add	10.00	19.00	29.00	Reabastecimiento manual	2026-07-01 00:40:25
019f1b1e-f7ce-718f-a496-72fb34248270	019ec4f2-590c-7139-9e8d-f25bcfc20568	\N	\N	add	10.00	11.00	21.00	Reabastecimiento manual	2026-07-01 00:40:42
019f1b26-1f6d-722d-9795-ebd6d2ff9998	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f1b26-1cfe-7256-9fe1-ffa5cf620df0	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	29.00	28.00	Descuento de stock - Comanda #019f1b26-1cfe-7256-9fe1-ffa5cf620df0	2026-07-01 00:48:31
019f1b26-210b-737c-88fd-61ab792db54b	77777777-7777-7777-7777-777777777777	019f1b26-1cfe-7256-9fe1-ffa5cf620df0	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	39.00	38.00	Descuento de stock - Comanda #019f1b26-1cfe-7256-9fe1-ffa5cf620df0	2026-07-01 00:48:31
019f1b51-11c9-7202-b465-d8b3d44d368a	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f1b51-0eea-71b2-8c15-0b9815dc1ae8	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	28.00	27.00	Descuento de stock - Comanda #019f1b51-0eea-71b2-8c15-0b9815dc1ae8	2026-07-01 01:35:25
019f1b51-1369-70ef-b061-8f3b2519c784	77777777-7777-7777-7777-777777777777	019f1b51-0eea-71b2-8c15-0b9815dc1ae8	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	38.00	37.00	Descuento de stock - Comanda #019f1b51-0eea-71b2-8c15-0b9815dc1ae8	2026-07-01 01:35:26
019f1b51-8620-716c-9424-51cf278cec19	11111111-1111-1111-1111-111111111111	019f1b51-83ac-7194-addf-4ac7b869e063	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	89.00	87.00	Descuento de stock - Comanda #019f1b51-83ac-7194-addf-4ac7b869e063	2026-07-01 01:35:55
019f1b51-87c2-7058-b3ee-c58d2ee37d4c	22222222-2222-2222-2222-222222222222	019f1b51-83ac-7194-addf-4ac7b869e063	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.15	6.30	4.15	Descuento de stock - Comanda #019f1b51-83ac-7194-addf-4ac7b869e063	2026-07-01 01:35:55
019f1b51-896f-73db-bae7-6095078bb38f	33333333-3333-3333-3333-333333333333	019f1b51-83ac-7194-addf-4ac7b869e063	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	3.00	135.00	132.00	Descuento de stock - Comanda #019f1b51-83ac-7194-addf-4ac7b869e063	2026-07-01 01:35:56
019f1b51-8b14-7274-b1f1-dfdbf645699c	55555555-5555-5555-5555-555555555555	019f1b51-83ac-7194-addf-4ac7b869e063	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.02	9.09	8.07	Descuento de stock - Comanda #019f1b51-83ac-7194-addf-4ac7b869e063	2026-07-01 01:35:56
019f1b51-8cb8-7286-89c2-66432de4fa43	66666666-6666-6666-6666-666666666666	019f1b51-83ac-7194-addf-4ac7b869e063	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.04	52.88	51.84	Descuento de stock - Comanda #019f1b51-83ac-7194-addf-4ac7b869e063	2026-07-01 01:35:57
019f1b51-8e5a-7176-baae-ef4a4b0166c0	fa11a111-1111-1111-1111-111111111111	019f1b51-83ac-7194-addf-4ac7b869e063	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	5.82	4.82	Descuento de stock - Comanda #019f1b51-83ac-7194-addf-4ac7b869e063	2026-07-01 01:35:57
019f25e7-a380-722f-8e22-b0a4d6a4c523	019eca58-fb1a-72cc-86bf-a78adee7fe0d	\N	\N	add	10.00	13.00	23.00	Reabastecimiento manual	2026-07-03 02:56:05
019f1b72-74e4-7390-81a6-f6039ead3858	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f1b72-728e-7224-af79-de04a3ccf63f	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	27.00	26.00	Descuento de stock - Comanda #019f1b72-728e-7224-af79-de04a3ccf63f	2026-07-01 02:11:53
019f1b72-7671-70fa-8a41-1a337db1602a	77777777-7777-7777-7777-777777777777	019f1b72-728e-7224-af79-de04a3ccf63f	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	discount	1.00	37.00	36.00	Descuento de stock - Comanda #019f1b72-728e-7224-af79-de04a3ccf63f	2026-07-01 02:11:54
019f2041-4bed-7270-bec0-2a054b0aca61	77777777-7777-7777-7777-777777777777	019f2041-4928-7190-aed4-75c75b8407f3	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	36.00	35.00	Descuento de stock - Comanda #019f2041-4928-7190-aed4-75c75b8407f3	2026-07-02 00:36:18
019f2041-4d83-7210-8d77-8ff0c29e2666	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f2041-4928-7190-aed4-75c75b8407f3	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	26.00	25.00	Descuento de stock - Comanda #019f2041-4928-7190-aed4-75c75b8407f3	2026-07-02 00:36:18
019f2041-d5a8-7291-81c2-9d80fd993ccb	22222222-2222-2222-2222-222222222222	\N	\N	add	10.00	4.15	14.15	Reabastecimiento manual	2026-07-02 00:36:53
019f2043-32dc-73bb-99d7-02f4a447effc	22222222-2222-2222-2222-222222222222	019f2043-304d-7365-b88a-7814a04eac8e	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	3.00	14.15	11.15	Descuento de stock - Comanda #019f2043-304d-7365-b88a-7814a04eac8e	2026-07-02 00:38:22
019f2043-348d-71bf-8733-c77c40369f05	019ec4f2-590c-7139-9e8d-f25bcfc20568	019f2043-304d-7365-b88a-7814a04eac8e	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	21.00	20.00	Descuento de stock - Comanda #019f2043-304d-7365-b88a-7814a04eac8e	2026-07-02 00:38:23
019f2043-363e-73ca-861c-dd8bf037b5c4	fa11a222-2222-2222-2222-222222222222	019f2043-304d-7365-b88a-7814a04eac8e	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	35.00	34.00	Descuento de stock - Comanda #019f2043-304d-7365-b88a-7814a04eac8e	2026-07-02 00:38:23
019f2043-37ec-7121-95a6-ace09f3cfc60	66666666-6666-6666-6666-666666666666	019f2043-304d-7365-b88a-7814a04eac8e	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	51.84	49.84	Descuento de stock - Comanda #019f2043-304d-7365-b88a-7814a04eac8e	2026-07-02 00:38:23
019f2043-399e-7288-9ab1-e5a19503c031	33333333-3333-3333-3333-333333333333	019f2043-304d-7365-b88a-7814a04eac8e	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	132.00	131.00	Descuento de stock - Comanda #019f2043-304d-7365-b88a-7814a04eac8e	2026-07-02 00:38:24
019f2043-3b4e-7030-81b0-259c2c7716f2	55555555-5555-5555-5555-555555555555	019f2043-304d-7365-b88a-7814a04eac8e	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	8.07	7.07	Descuento de stock - Comanda #019f2043-304d-7365-b88a-7814a04eac8e	2026-07-02 00:38:24
019f2043-3cff-72eb-8f71-dadcc063ffa3	fa11a111-1111-1111-1111-111111111111	019f2043-304d-7365-b88a-7814a04eac8e	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	4.82	3.82	Descuento de stock - Comanda #019f2043-304d-7365-b88a-7814a04eac8e	2026-07-02 00:38:25
019f2043-3eae-73f2-af32-fc63e4450e3e	11111111-1111-1111-1111-111111111111	019f2043-304d-7365-b88a-7814a04eac8e	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	87.00	86.00	Descuento de stock - Comanda #019f2043-304d-7365-b88a-7814a04eac8e	2026-07-02 00:38:25
019f2043-4060-73b5-aae3-5750a5d28c72	77777777-7777-7777-7777-777777777777	019f2043-304d-7365-b88a-7814a04eac8e	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	35.00	34.00	Descuento de stock - Comanda #019f2043-304d-7365-b88a-7814a04eac8e	2026-07-02 00:38:26
019f2045-6e0f-70f5-8b40-a5b175b8594d	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f2045-6bb3-72e3-bcb6-e44294cf9981	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	25.00	24.00	Descuento de stock - Comanda #019f2045-6bb3-72e3-bcb6-e44294cf9981	2026-07-02 00:40:48
019f2045-6fa0-7165-9bc6-0d1563ac8990	77777777-7777-7777-7777-777777777777	019f2045-6bb3-72e3-bcb6-e44294cf9981	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	34.00	33.00	Descuento de stock - Comanda #019f2045-6bb3-72e3-bcb6-e44294cf9981	2026-07-02 00:40:49
019f2045-7132-71e8-ac15-17a7ccc70c42	22222222-2222-2222-2222-222222222222	019f2045-6bb3-72e3-bcb6-e44294cf9981	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	11.15	10.15	Descuento de stock - Comanda #019f2045-6bb3-72e3-bcb6-e44294cf9981	2026-07-02 00:40:49
019f2045-72c2-72c8-bfec-205c69c084b4	019ec4f2-590c-7139-9e8d-f25bcfc20568	019f2045-6bb3-72e3-bcb6-e44294cf9981	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	20.00	19.00	Descuento de stock - Comanda #019f2045-6bb3-72e3-bcb6-e44294cf9981	2026-07-02 00:40:50
019f2045-7451-71c9-aa26-e3361259b99b	fa11a222-2222-2222-2222-222222222222	019f2045-6bb3-72e3-bcb6-e44294cf9981	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	34.00	33.00	Descuento de stock - Comanda #019f2045-6bb3-72e3-bcb6-e44294cf9981	2026-07-02 00:40:50
019f2045-75e1-7345-b698-e59e97871cee	66666666-6666-6666-6666-666666666666	019f2045-6bb3-72e3-bcb6-e44294cf9981	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	49.84	48.84	Descuento de stock - Comanda #019f2045-6bb3-72e3-bcb6-e44294cf9981	2026-07-02 00:40:50
019f2047-f3c4-72dc-97a4-d77cc8b8d9a3	22222222-2222-2222-2222-222222222222	\N	\N	add	10.00	10.15	20.15	Reabastecimiento manual	2026-07-02 00:43:34
019f205e-55ca-709c-ad8d-a0f5e968f270	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f205e-5351-7070-b7f7-4451b86057bd	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	24.00	23.00	Descuento de stock - Comanda #019f205e-5351-7070-b7f7-4451b86057bd	2026-07-02 01:08:01
019f205e-5785-708c-bd6b-fe84b2e82286	77777777-7777-7777-7777-777777777777	019f205e-5351-7070-b7f7-4451b86057bd	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	33.00	32.00	Descuento de stock - Comanda #019f205e-5351-7070-b7f7-4451b86057bd	2026-07-02 01:08:01
019f2084-3fe3-7375-8739-720d1111a789	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f2084-3d56-70b7-8c3a-d3ed5502ea63	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	3.00	23.00	20.00	Descuento de stock - Comanda #019f2084-3d56-70b7-8c3a-d3ed5502ea63	2026-07-02 01:49:25
019f2084-417b-70e7-b2d7-0e1743e6d966	77777777-7777-7777-7777-777777777777	019f2084-3d56-70b7-8c3a-d3ed5502ea63	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	3.00	32.00	29.00	Descuento de stock - Comanda #019f2084-3d56-70b7-8c3a-d3ed5502ea63	2026-07-02 01:49:26
019f2563-678b-724f-ab93-e6bb205c8943	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f2563-5fb0-7117-8fc7-6f4a55eaf8ae	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	20.00	19.00	Descuento de stock - Comanda #019f2563-5fb0-7117-8fc7-6f4a55eaf8ae	2026-07-03 00:31:39
019f2563-691c-73e0-9f25-ebe753a97931	77777777-7777-7777-7777-777777777777	019f2563-5fb0-7117-8fc7-6f4a55eaf8ae	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	29.00	28.00	Descuento de stock - Comanda #019f2563-5fb0-7117-8fc7-6f4a55eaf8ae	2026-07-03 00:31:39
019f2565-7b0d-7300-bcb4-259594c42ace	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f2565-78b5-7319-978b-76459f751e93	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	19.00	18.00	Descuento de stock - Comanda #019f2565-78b5-7319-978b-76459f751e93	2026-07-03 00:33:55
019f2565-7c98-705e-af5c-bcc0ab7b793d	77777777-7777-7777-7777-777777777777	019f2565-78b5-7319-978b-76459f751e93	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	28.00	27.00	Descuento de stock - Comanda #019f2565-78b5-7319-978b-76459f751e93	2026-07-03 00:33:55
019f256a-7d55-7150-af79-c74b3c909d16	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f256a-7af7-73ba-9c43-78e5debc9328	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	18.00	17.00	Descuento de stock - Comanda #019f256a-7af7-73ba-9c43-78e5debc9328	2026-07-03 00:39:23
019f256a-7ee5-73f1-9a59-738ed72f861e	77777777-7777-7777-7777-777777777777	019f256a-7af7-73ba-9c43-78e5debc9328	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	27.00	26.00	Descuento de stock - Comanda #019f256a-7af7-73ba-9c43-78e5debc9328	2026-07-03 00:39:24
019f2594-a2d2-7075-8065-3a77328dced3	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f2594-a04a-734a-8c5c-a7ef42e51720	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	17.00	16.00	Descuento de stock - Comanda #019f2594-a04a-734a-8c5c-a7ef42e51720	2026-07-03 01:25:25
019f25a3-40db-73ba-8468-13b359f70b1b	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f25a3-3e73-7309-bd70-dad292814a2b	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	16.00	15.00	Descuento de stock - Comanda #019f25a3-3e73-7309-bd70-dad292814a2b	2026-07-03 01:41:23
019f25a3-426a-7023-8a6f-07a95e8834c7	77777777-7777-7777-7777-777777777777	019f25a3-3e73-7309-bd70-dad292814a2b	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	26.00	25.00	Descuento de stock - Comanda #019f25a3-3e73-7309-bd70-dad292814a2b	2026-07-03 01:41:24
019f25c4-3910-71d3-9f8d-7e763e36088d	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f25c4-36b8-7052-8c7f-7a66b382c38e	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	15.00	14.00	Descuento de stock - Comanda #019f25c4-36b8-7052-8c7f-7a66b382c38e	2026-07-03 02:17:24
019f25cd-36e2-7275-b44d-5cad146403fe	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f25cd-348d-708b-b5e9-2bdc433fbdbe	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	14.00	13.00	Descuento de stock - Comanda #019f25cd-348d-708b-b5e9-2bdc433fbdbe	2026-07-03 02:27:13
019f25cd-386f-7343-b7b8-8de918dc8cd0	77777777-7777-7777-7777-777777777777	019f25cd-348d-708b-b5e9-2bdc433fbdbe	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	25.00	24.00	Descuento de stock - Comanda #019f25cd-348d-708b-b5e9-2bdc433fbdbe	2026-07-03 02:27:14
019f25e4-bffc-7042-a244-26e336ddf400	22222222-2222-2222-2222-222222222222	019f25e4-bd7a-700e-a8f7-42f9e0ab9433	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	20.15	19.15	Descuento de stock - Comanda #019f25e4-bd7a-700e-a8f7-42f9e0ab9433	2026-07-03 02:52:56
019f25e4-c1b0-72a6-a9db-8651610c1dc5	019ec4f2-590c-7139-9e8d-f25bcfc20568	019f25e4-bd7a-700e-a8f7-42f9e0ab9433	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	19.00	18.00	Descuento de stock - Comanda #019f25e4-bd7a-700e-a8f7-42f9e0ab9433	2026-07-03 02:52:56
019f25e4-c34f-7342-ad3d-5bfea4ee0594	fa11a222-2222-2222-2222-222222222222	019f25e4-bd7a-700e-a8f7-42f9e0ab9433	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	33.00	32.00	Descuento de stock - Comanda #019f25e4-bd7a-700e-a8f7-42f9e0ab9433	2026-07-03 02:52:57
019f25e4-c4d7-71da-95b6-22fc25faa10e	66666666-6666-6666-6666-666666666666	019f25e4-bd7a-700e-a8f7-42f9e0ab9433	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	48.84	47.84	Descuento de stock - Comanda #019f25e4-bd7a-700e-a8f7-42f9e0ab9433	2026-07-03 02:52:57
019f25e6-ea8c-720c-88be-26413dc59741	44444444-4444-4444-4444-444444444444	019f25e6-e83b-7352-80af-b8fcb2dc5b42	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	0.60	38.20	37.60	Descuento de stock - Comanda #019f25e6-e83b-7352-80af-b8fcb2dc5b42	2026-07-03 02:55:18
019f25e7-c2e5-7215-a358-b7bbb06d4d64	55555555-5555-5555-5555-555555555555	\N	\N	add	10.00	7.07	17.07	Reabastecimiento manual	2026-07-03 02:56:13
019f25e7-d8f4-7107-a025-971e1ae42400	019ec505-ee5b-7105-aa8e-e359ca694f76	\N	\N	add	10.00	9.00	19.00	Reabastecimiento manual	2026-07-03 02:56:19
019f25ec-7156-7022-8038-3482c9084246	22222222-2222-2222-2222-222222222222	019f25ec-6efb-7076-9215-bb84e502b181	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	19.15	18.15	Descuento de stock - Comanda #019f25ec-6efb-7076-9215-bb84e502b181	2026-07-03 03:01:20
019f25ec-72df-7082-8595-2d95e06baf35	019ec4f2-590c-7139-9e8d-f25bcfc20568	019f25ec-6efb-7076-9215-bb84e502b181	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	18.00	17.00	Descuento de stock - Comanda #019f25ec-6efb-7076-9215-bb84e502b181	2026-07-03 03:01:20
019f25ec-7467-715d-b172-786e7811c590	fa11a222-2222-2222-2222-222222222222	019f25ec-6efb-7076-9215-bb84e502b181	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	32.00	31.00	Descuento de stock - Comanda #019f25ec-6efb-7076-9215-bb84e502b181	2026-07-03 03:01:21
019f25ec-75ed-73c8-9393-6c1fcc301817	66666666-6666-6666-6666-666666666666	019f25ec-6efb-7076-9215-bb84e502b181	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	47.84	46.84	Descuento de stock - Comanda #019f25ec-6efb-7076-9215-bb84e502b181	2026-07-03 03:01:21
019f25fd-9098-7236-b18b-acbdef7c3818	22222222-2222-2222-2222-222222222222	019f25fd-8e43-7028-868f-a76d5f6675a9	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	18.15	16.15	Descuento de stock - Comanda #019f25fd-8e43-7028-868f-a76d5f6675a9	2026-07-03 03:20:02
019f25fd-921f-722f-96b5-f76ac1a278f8	019ec4f2-590c-7139-9e8d-f25bcfc20568	019f25fd-8e43-7028-868f-a76d5f6675a9	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	17.00	15.00	Descuento de stock - Comanda #019f25fd-8e43-7028-868f-a76d5f6675a9	2026-07-03 03:20:02
019f25fd-93ab-7163-b033-c2a560346c96	fa11a222-2222-2222-2222-222222222222	019f25fd-8e43-7028-868f-a76d5f6675a9	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	31.00	29.00	Descuento de stock - Comanda #019f25fd-8e43-7028-868f-a76d5f6675a9	2026-07-03 03:20:03
019f25fd-9535-733d-9900-5d5ed9ae8f1e	66666666-6666-6666-6666-666666666666	019f25fd-8e43-7028-868f-a76d5f6675a9	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	2.00	46.84	44.84	Descuento de stock - Comanda #019f25fd-8e43-7028-868f-a76d5f6675a9	2026-07-03 03:20:03
019f25fd-96be-7151-b683-c9d7153a77dd	77777777-7777-7777-7777-777777777777	019f25fd-8e43-7028-868f-a76d5f6675a9	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	24.00	23.00	Descuento de stock - Comanda #019f25fd-8e43-7028-868f-a76d5f6675a9	2026-07-03 03:20:04
019f25fe-1cb2-70d6-b30e-812206caf0e5	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f25fe-1a65-7229-aefe-adbc2c6466da	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	23.00	22.00	Descuento de stock - Comanda #019f25fe-1a65-7229-aefe-adbc2c6466da	2026-07-03 03:20:38
019f25fe-1e3c-729e-8592-bb2785fed839	77777777-7777-7777-7777-777777777777	019f25fe-1a65-7229-aefe-adbc2c6466da	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	23.00	22.00	Descuento de stock - Comanda #019f25fe-1a65-7229-aefe-adbc2c6466da	2026-07-03 03:20:38
019f260b-f8b6-70d4-8b09-3289e54af091	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f260b-f662-7338-bcc6-55f85690b10c	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	22.00	21.00	Descuento de stock - Comanda #019f260b-f662-7338-bcc6-55f85690b10c	2026-07-03 03:35:46
019f261e-9b33-72f5-871a-4f5d1effc73b	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f261e-98d9-73b7-b2a5-74f3265c7fd6	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	21.00	20.00	Descuento de stock - Comanda #019f261e-98d9-73b7-b2a5-74f3265c7fd6	2026-07-03 03:56:07
019f2621-edb6-7383-9c61-9cb42d5bc073	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f2621-eb60-7090-9803-ea9d6c66573d	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	20.00	19.00	Descuento de stock - Comanda #019f2621-eb60-7090-9803-ea9d6c66573d	2026-07-03 03:59:45
019f2621-ef42-7353-be0f-514118ea7820	77777777-7777-7777-7777-777777777777	019f2621-eb60-7090-9803-ea9d6c66573d	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	22.00	21.00	Descuento de stock - Comanda #019f2621-eb60-7090-9803-ea9d6c66573d	2026-07-03 03:59:45
019f2634-8e99-71be-88e2-1334756c7bb2	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f2634-8c37-7351-839c-eda5d40b83cb	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	19.00	18.00	Descuento de stock - Comanda #019f2634-8c37-7351-839c-eda5d40b83cb	2026-07-03 04:20:06
019f2636-3c26-72a0-a02d-c370fd3c1daf	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f2636-39cc-7306-b857-15481ba3c38a	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	18.00	17.00	Descuento de stock - Comanda #019f2636-39cc-7306-b857-15481ba3c38a	2026-07-03 04:21:56
019f2636-3daf-7071-b189-ada43094ce3b	77777777-7777-7777-7777-777777777777	019f2636-39cc-7306-b857-15481ba3c38a	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	21.00	20.00	Descuento de stock - Comanda #019f2636-39cc-7306-b857-15481ba3c38a	2026-07-03 04:21:56
019f2637-f384-7373-9670-df89c8f014fb	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f2637-f133-7394-b616-17ae37d282f4	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	17.00	16.00	Descuento de stock - Comanda #019f2637-f133-7394-b616-17ae37d282f4	2026-07-03 04:23:48
019f2637-f50e-715c-9b62-477cdec40eb3	77777777-7777-7777-7777-777777777777	019f2637-f133-7394-b616-17ae37d282f4	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	20.00	19.00	Descuento de stock - Comanda #019f2637-f133-7394-b616-17ae37d282f4	2026-07-03 04:23:49
019f2649-4c56-70ee-9f04-0c62bb5bcde1	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f2649-49a0-70d0-b73b-32df7f5cca95	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	16.00	15.00	Descuento de stock - Comanda #019f2649-49a0-70d0-b73b-32df7f5cca95	2026-07-03 04:42:45
019f2649-4def-73e0-8c64-44aed8691491	77777777-7777-7777-7777-777777777777	019f2649-49a0-70d0-b73b-32df7f5cca95	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	19.00	18.00	Descuento de stock - Comanda #019f2649-49a0-70d0-b73b-32df7f5cca95	2026-07-03 04:42:46
019f2649-4f87-7062-b037-275bfc117cf4	22222222-2222-2222-2222-222222222222	019f2649-49a0-70d0-b73b-32df7f5cca95	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	16.15	15.15	Descuento de stock - Comanda #019f2649-49a0-70d0-b73b-32df7f5cca95	2026-07-03 04:42:46
019f2649-5122-7076-94a6-58d57572e42d	019ec4f2-590c-7139-9e8d-f25bcfc20568	019f2649-49a0-70d0-b73b-32df7f5cca95	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	15.00	14.00	Descuento de stock - Comanda #019f2649-49a0-70d0-b73b-32df7f5cca95	2026-07-03 04:42:46
019f2649-52bc-7109-bd95-62c6ea03d944	fa11a222-2222-2222-2222-222222222222	019f2649-49a0-70d0-b73b-32df7f5cca95	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	29.00	28.00	Descuento de stock - Comanda #019f2649-49a0-70d0-b73b-32df7f5cca95	2026-07-03 04:42:47
019f2649-5454-73c3-99a6-05a49e270062	66666666-6666-6666-6666-666666666666	019f2649-49a0-70d0-b73b-32df7f5cca95	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	44.84	43.84	Descuento de stock - Comanda #019f2649-49a0-70d0-b73b-32df7f5cca95	2026-07-03 04:42:47
019f264d-56e6-7265-91c7-c0b2af5eac1c	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f264d-533b-7333-b759-b3e44a8a9c71	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	15.00	14.00	Descuento de stock - Comanda #019f264d-533b-7333-b759-b3e44a8a9c71	2026-07-03 04:47:10
019f264d-595a-71cc-aa0f-ddffd3e7b324	77777777-7777-7777-7777-777777777777	019f264d-533b-7333-b759-b3e44a8a9c71	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	18.00	17.00	Descuento de stock - Comanda #019f264d-533b-7333-b759-b3e44a8a9c71	2026-07-03 04:47:11
019f264e-7abc-726a-a06b-3e75bc765eeb	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f264e-76d5-721b-a0af-832996cc0700	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	14.00	13.00	Descuento de stock - Comanda #019f264e-76d5-721b-a0af-832996cc0700	2026-07-03 04:48:25
019f264e-7c57-7119-baae-a11430c4cf46	77777777-7777-7777-7777-777777777777	019f264e-76d5-721b-a0af-832996cc0700	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	17.00	16.00	Descuento de stock - Comanda #019f264e-76d5-721b-a0af-832996cc0700	2026-07-03 04:48:25
019f266d-27d3-7292-9b32-ce5882b06837	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f266d-246e-711e-b8e9-3a3ebefc202c	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	13.00	12.00	Descuento de stock - Comanda #019f266d-246e-711e-b8e9-3a3ebefc202c	2026-07-03 05:21:55
019f266d-29f1-7379-aee6-45501f098de4	77777777-7777-7777-7777-777777777777	019f266d-246e-711e-b8e9-3a3ebefc202c	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	16.00	15.00	Descuento de stock - Comanda #019f266d-246e-711e-b8e9-3a3ebefc202c	2026-07-03 05:21:56
019f2672-41f2-7005-9cf8-f889dfeac6ba	22222222-2222-2222-2222-222222222222	019f2672-3f47-7113-83ad-76119bf0a343	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	15.15	14.15	Descuento de stock - Comanda #019f2672-3f47-7113-83ad-76119bf0a343	2026-07-03 05:27:30
019f2672-44cf-72fa-a8cb-58c31d3810c9	019ec4f2-590c-7139-9e8d-f25bcfc20568	019f2672-3f47-7113-83ad-76119bf0a343	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	14.00	13.00	Descuento de stock - Comanda #019f2672-3f47-7113-83ad-76119bf0a343	2026-07-03 05:27:30
019f2672-473e-7282-a488-d0ac25da699a	fa11a222-2222-2222-2222-222222222222	019f2672-3f47-7113-83ad-76119bf0a343	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	28.00	27.00	Descuento de stock - Comanda #019f2672-3f47-7113-83ad-76119bf0a343	2026-07-03 05:27:31
019f2672-498a-702b-859e-516dc1aeb960	66666666-6666-6666-6666-666666666666	019f2672-3f47-7113-83ad-76119bf0a343	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	43.84	42.84	Descuento de stock - Comanda #019f2672-3f47-7113-83ad-76119bf0a343	2026-07-03 05:27:31
019f2aaf-5cff-70d2-b6d7-c7dfbbd5bfcc	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f2aaf-5a3a-708f-bd75-5bcdbc5c9e67	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	12.00	11.00	Descuento de stock - Comanda #019f2aaf-5a3a-708f-bd75-5bcdbc5c9e67	2026-07-04 01:12:43
019f2aaf-5eaf-732c-b86f-3b77fbcc1975	77777777-7777-7777-7777-777777777777	019f2aaf-5a3a-708f-bd75-5bcdbc5c9e67	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	15.00	14.00	Descuento de stock - Comanda #019f2aaf-5a3a-708f-bd75-5bcdbc5c9e67	2026-07-04 01:12:43
019f2ac2-95ce-739e-adb2-1c9b493d521e	22222222-2222-2222-2222-222222222222	019f2ac2-934a-7361-8318-15c7a63eea07	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	3.00	14.15	11.15	Descuento de stock - Comanda #019f2ac2-934a-7361-8318-15c7a63eea07	2026-07-04 01:33:43
019f2ac2-9778-7000-807e-76e02ac01255	019ec4f2-590c-7139-9e8d-f25bcfc20568	019f2ac2-934a-7361-8318-15c7a63eea07	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	3.00	13.00	10.00	Descuento de stock - Comanda #019f2ac2-934a-7361-8318-15c7a63eea07	2026-07-04 01:33:43
019f2ac2-9925-73eb-9fa2-604795f84b58	fa11a222-2222-2222-2222-222222222222	019f2ac2-934a-7361-8318-15c7a63eea07	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	3.00	27.00	24.00	Descuento de stock - Comanda #019f2ac2-934a-7361-8318-15c7a63eea07	2026-07-04 01:33:44
019f2ac2-9ad1-7309-8e7a-b8576aeea51a	66666666-6666-6666-6666-666666666666	019f2ac2-934a-7361-8318-15c7a63eea07	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	3.00	42.84	39.84	Descuento de stock - Comanda #019f2ac2-934a-7361-8318-15c7a63eea07	2026-07-04 01:33:44
019f2ac2-9c78-73ee-9984-62bb459d3cc8	77777777-7777-7777-7777-777777777777	019f2ac2-934a-7361-8318-15c7a63eea07	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	3.00	14.00	11.00	Descuento de stock - Comanda #019f2ac2-934a-7361-8318-15c7a63eea07	2026-07-04 01:33:44
019f2aee-ed35-727c-9730-829507a865b0	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f2aee-ea90-70c7-af42-78b6a0238780	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	11.00	10.00	Descuento de stock - Comanda #019f2aee-ea90-70c7-af42-78b6a0238780	2026-07-04 02:22:09
019f2aee-eee3-7020-bd72-8b74a8b9577d	77777777-7777-7777-7777-777777777777	019f2aee-ea90-70c7-af42-78b6a0238780	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	11.00	10.00	Descuento de stock - Comanda #019f2aee-ea90-70c7-af42-78b6a0238780	2026-07-04 02:22:09
019f2afa-38d3-70e5-bc47-e0a8746c9f29	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f2afa-32ae-7175-abdf-f03f856c0bf8	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	10.00	9.00	Descuento de stock - Comanda #019f2afa-32ae-7175-abdf-f03f856c0bf8	2026-07-04 02:34:29
019f2afa-3bb0-7036-8b9f-9e347b4bcb85	77777777-7777-7777-7777-777777777777	019f2afa-32ae-7175-abdf-f03f856c0bf8	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	10.00	9.00	Descuento de stock - Comanda #019f2afa-32ae-7175-abdf-f03f856c0bf8	2026-07-04 02:34:30
019f2afd-ed69-7115-9b37-fa7155acd588	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f2afd-eb15-7202-bdde-43d941c82d4f	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	9.00	8.00	Descuento de stock - Comanda #019f2afd-eb15-7202-bdde-43d941c82d4f	2026-07-04 02:38:32
019f2afd-eef5-72ec-ac49-6c9f84f8feb1	77777777-7777-7777-7777-777777777777	019f2afd-eb15-7202-bdde-43d941c82d4f	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	9.00	8.00	Descuento de stock - Comanda #019f2afd-eb15-7202-bdde-43d941c82d4f	2026-07-04 02:38:32
019f2b09-e70e-73f4-a89a-68db413b642b	77777777-7777-7777-7777-777777777777	\N	\N	add	10.00	8.00	18.00	Reabastecimiento manual	2026-07-04 02:51:37
019f2b0a-1607-730b-8548-e5384b7fae7e	77777777-7777-7777-7777-777777777777	\N	\N	add	10.00	18.00	28.00	Reabastecimiento manual	2026-07-04 02:51:49
019f2b0e-b348-72da-a2bf-2b9603ef85d8	77777777-7777-7777-7777-777777777777	\N	\N	add	10.00	28.00	38.00	Reabastecimiento manual	2026-07-04 02:56:51
019f2b0f-03ce-72fe-9768-d99e3a3844d7	77777777-7777-7777-7777-777777777777	\N	\N	add	10.00	38.00	48.00	Reabastecimiento manual	2026-07-04 02:57:12
019f2b0f-a7fe-7035-bf5a-7a53f77c777b	019eca58-fb1a-72cc-86bf-a78adee7fe0d	\N	\N	add	10.00	8.00	18.00	Reabastecimiento manual	2026-07-04 02:57:54
019f2b0f-bfc4-7101-b0ce-be94c174f5a2	019eca58-fb1a-72cc-86bf-a78adee7fe0d	\N	\N	add	10.00	18.00	28.00	Reabastecimiento manual	2026-07-04 02:58:00
019f2b17-5579-72d9-b77b-152e9b106ca4	019eca58-630a-70ca-922d-f30fa31fd52e	\N	\N	add	10.00	25.00	35.00	Reabastecimiento manual	2026-07-04 03:06:17
019f2b17-67e4-7381-8178-a80e1dcdb738	019ec50f-0e7a-724e-a6e1-e6a79923933f	\N	\N	add	10.00	30.00	40.00	Reabastecimiento manual	2026-07-04 03:06:22
019f2b17-7321-7216-abd6-914c8800929b	33333333-3333-3333-3333-333333333333	\N	\N	add	10.00	131.00	141.00	Reabastecimiento manual	2026-07-04 03:06:24
019f2b17-93ae-735c-b059-5534cf6181d1	77777777-7777-7777-7777-777777777777	\N	\N	add	10.00	48.00	58.00	Reabastecimiento manual	2026-07-04 03:06:33
019f2b1b-64b5-71cd-997b-c09c54122df9	019ec50f-0e7a-724e-a6e1-e6a79923933f	\N	\N	add	10.00	40.00	50.00	Reabastecimiento manual	2026-07-04 03:10:43
019f2b1b-7529-720f-b725-a161b6590f41	019ec50f-0e7a-724e-a6e1-e6a79923933f	\N	\N	add	10.00	50.00	60.00	Reabastecimiento manual	2026-07-04 03:10:47
019f2df8-f47e-709d-b66b-26707d375bd3	019ec4f2-590c-7139-9e8d-f25bcfc20568	\N	\N	add	10.00	10.00	20.00	Reabastecimiento manual	2026-07-04 16:31:58
019f2df9-1cd8-729c-95c7-4ca9e2b1ee49	55555555-5555-5555-5555-555555555555	\N	\N	add	10.00	17.07	27.07	Reabastecimiento manual	2026-07-04 16:32:08
019f2df9-306f-72cc-aff0-2c1d9fd88d73	019eca5a-931c-71e1-aef8-1402c981b8e5	\N	\N	add	10.00	23.00	33.00	Reabastecimiento manual	2026-07-04 16:32:13
019f2df9-3b7f-7089-a1b9-738052fc250a	019eca58-fb1a-72cc-86bf-a78adee7fe0d	\N	\N	add	10.00	28.00	38.00	Reabastecimiento manual	2026-07-04 16:32:16
019f2df9-63fc-734e-ab90-690cfcdfbcb1	019ec505-ee5b-7105-aa8e-e359ca694f76	\N	\N	add	10.00	19.00	29.00	Reabastecimiento manual	2026-07-04 16:32:26
019f2df9-7356-71e8-b600-75da6ebced77	019ec486-f26a-73c9-999b-70a638745e3e	\N	\N	add	10.00	40.00	50.00	Reabastecimiento manual	2026-07-04 16:32:30
019f2e1a-8042-7253-b4ec-0714a93b1502	019eca59-9f0a-7320-8b4c-047faf052db7	019f2e1a-7dd1-717c-bc8d-8ea3085c20a7	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	39.00	38.00	Descuento de stock - Comanda #019f2e1a-7dd1-717c-bc8d-8ea3085c20a7	2026-07-04 17:08:36
019f2e1a-81cd-73cf-9c16-d2c1c1303f2c	019eca5a-931c-71e1-aef8-1402c981b8e5	019f2e1a-7dd1-717c-bc8d-8ea3085c20a7	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	33.00	32.00	Descuento de stock - Comanda #019f2e1a-7dd1-717c-bc8d-8ea3085c20a7	2026-07-04 17:08:36
019f2e1a-8359-7145-ba87-22378345de3c	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f2e1a-7dd1-717c-bc8d-8ea3085c20a7	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	38.00	37.00	Descuento de stock - Comanda #019f2e1a-7dd1-717c-bc8d-8ea3085c20a7	2026-07-04 17:08:37
019f2e1a-84e4-738d-a09b-ae4c04f94c30	77777777-7777-7777-7777-777777777777	019f2e1a-7dd1-717c-bc8d-8ea3085c20a7	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	58.00	57.00	Descuento de stock - Comanda #019f2e1a-7dd1-717c-bc8d-8ea3085c20a7	2026-07-04 17:08:37
019f2e72-7d4d-70c4-b90e-5c93af56437b	019eca59-9f0a-7320-8b4c-047faf052db7	019f2e72-7aa5-7363-ac24-2b9c3f1eeb13	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	38.00	37.00	Descuento de stock - Comanda #019f2e72-7aa5-7363-ac24-2b9c3f1eeb13	2026-07-04 18:44:42
019f2e72-7eef-7187-99a4-d661b1cb18f5	019eca5a-931c-71e1-aef8-1402c981b8e5	019f2e72-7aa5-7363-ac24-2b9c3f1eeb13	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	32.00	31.00	Descuento de stock - Comanda #019f2e72-7aa5-7363-ac24-2b9c3f1eeb13	2026-07-04 18:44:43
019f2e72-8078-730e-8f83-37d13bd4bae3	019eca58-fb1a-72cc-86bf-a78adee7fe0d	019f2e72-7aa5-7363-ac24-2b9c3f1eeb13	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	37.00	36.00	Descuento de stock - Comanda #019f2e72-7aa5-7363-ac24-2b9c3f1eeb13	2026-07-04 18:44:43
019f2e72-8204-73a9-9332-a755be08c262	77777777-7777-7777-7777-777777777777	019f2e72-7aa5-7363-ac24-2b9c3f1eeb13	9689b868-bc61-41b3-aa24-59fcd72a9cf7	discount	1.00	57.00	56.00	Descuento de stock - Comanda #019f2e72-7aa5-7363-ac24-2b9c3f1eeb13	2026-07-04 18:44:44
\.


--
-- Data for Name: job_batches; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.job_batches (id, name, total_jobs, pending_jobs, failed_jobs, failed_job_ids, options, cancelled_at, created_at, finished_at) FROM stdin;
\.


--
-- Data for Name: jobs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.jobs (id, queue, payload, attempts, reserved_at, available_at, created_at) FROM stdin;
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.migrations (id, migration, batch) FROM stdin;
1	0001_01_01_000000_create_users_table	1
2	0001_01_01_000001_create_cache_table	1
3	0001_01_01_000002_create_jobs_table	1
4	2026_06_14_042735_create_order_item_components_table	2
\.


--
-- Data for Name: order_item_components; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_item_components (id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_items (id, order_id, product_id, quantity, unit_price, subtotal, notes, created_at) FROM stdin;
11302669-04e3-4d0c-9ec8-2d0c20236f9b	aaaa1111-bbbb-cccc-dddd-eeeeffff0001	aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa	1	9500.00	9500.00	\N	2026-06-11 00:11:02.545541
5b8f8906-5af8-4522-b5bd-04c0c88e1251	aaaa1111-bbbb-cccc-dddd-eeeeffff0001	bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb	1	3500.00	3500.00	\N	2026-06-11 00:11:02.545541
9d938eb2-6f8c-440a-98d1-bcad219aa049	aaaa1111-bbbb-cccc-dddd-eeeeffff0001	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-11 00:11:02.545541
611daf57-c070-4e02-8ca8-040303e23ec8	b0000001-bbbb-cccc-dddd-eeeeffff0001	aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa	2	9500.00	19000.00	\N	2026-06-11 00:11:02.545541
bb157937-eedd-48a0-ae4c-61e809d65cb5	b0000002-bbbb-cccc-dddd-eeeeffff0002	aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa	1	9500.00	9500.00	\N	2026-06-11 00:11:02.545541
13656be5-2109-418f-942e-460744e51499	b0000003-bbbb-cccc-dddd-eeeeffff0003	aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa	4	9500.00	38000.00	\N	2026-06-11 00:11:02.545541
91d0e369-d8da-4408-bde9-08daa3d82701	b0000003-bbbb-cccc-dddd-eeeeffff0003	bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb	4	3500.00	14000.00	\N	2026-06-11 00:11:02.545541
812f24ff-72f5-4264-90bc-1fc2f4f6b296	b0000003-bbbb-cccc-dddd-eeeeffff0003	dddddddd-dddd-dddd-dddd-dddddddddddd	2	2000.00	4000.00	\N	2026-06-11 00:11:02.545541
019ec554-2b23-73c9-a92e-173660da428c	019ec554-29e6-7104-b857-33c56feae04c	dddddddd-dddd-dddd-dddd-dddddddddddd	2	2000.00	4000.00	\N	2026-06-14 08:51:28
019ec554-2c4d-70c8-a42d-1a63ed74c23a	019ec554-29e6-7104-b857-33c56feae04c	bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb	1	3500.00	3500.00	\N	2026-06-14 08:51:28
019ec554-710e-737c-9bd9-a5a697744710	019ec554-7045-7383-9c0d-6ef8a84a05c6	dddddddd-dddd-dddd-dddd-dddddddddddd	2	2000.00	4000.00	\N	2026-06-14 08:51:46
019ec554-71d5-702a-be4d-cb06f1035896	019ec554-7045-7383-9c0d-6ef8a84a05c6	bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb	1	3500.00	3500.00	\N	2026-06-14 08:51:46
019ec556-f887-709d-b484-bcc7560c6f79	019ec556-f7ba-7377-8cf5-231a169a636c	ffffffff-ffff-ffff-ffff-ffffffffffff	1	4500.00	4500.00	\N	2026-06-14 08:54:31
019ec557-1107-703f-bdbb-90fd1ee95164	019ec557-1041-72e4-a5be-0448e4c89778	ffffffff-ffff-ffff-ffff-ffffffffffff	1	4500.00	4500.00	\N	2026-06-14 08:54:38
019ec876-bb23-721c-80fc-21a886b75aea	019ec876-b984-72ee-8490-24732b897ebb	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-14 23:28:04
019ec876-bcba-727e-9be2-c5061be08684	019ec876-b984-72ee-8490-24732b897ebb	aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa	1	9500.00	9500.00	\N	2026-06-14 23:28:05
019ec8c0-3682-7087-be1f-2099aa4a5e53	019ec8c0-34e3-70aa-a129-2277ea335df6	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-15 00:48:20
019ec8c0-387e-70af-84ab-4a478a56fda5	019ec8c0-34e3-70aa-a129-2277ea335df6	aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa	1	9500.00	9500.00	\N	2026-06-15 00:48:21
019ec8c0-3a7c-722d-9948-486a992d1ac3	019ec8c0-34e3-70aa-a129-2277ea335df6	ffffffff-ffff-ffff-ffff-ffffffffffff	1	4500.00	4500.00	\N	2026-06-15 00:48:21
019ec8c0-8ee9-72d2-a95e-6aaba875fce7	019ec8c0-8c90-70d3-9649-8f1d98bae82e	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-15 00:48:43
019ec8c0-90e1-72ec-bbe9-7fc51c1c16df	019ec8c0-8c90-70d3-9649-8f1d98bae82e	aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa	1	9500.00	9500.00	\N	2026-06-15 00:48:43
019ec8c0-927f-7157-aa31-61fe3cc57ee8	019ec8c0-8c90-70d3-9649-8f1d98bae82e	ffffffff-ffff-ffff-ffff-ffffffffffff	1	4500.00	4500.00	\N	2026-06-15 00:48:44
019ec8c7-6e92-7144-bcfa-ae12ae1058e2	019ec8c7-6cfa-727c-ac5d-c1c9f73d8b01	ffffffff-ffff-ffff-ffff-ffffffffffff	2	4500.00	9000.00	\N	2026-06-15 00:56:13
019ec8c7-7111-7391-900f-a56d91a92e4b	019ec8c7-6cfa-727c-ac5d-c1c9f73d8b01	dddddddd-dddd-dddd-dddd-dddddddddddd	2	2000.00	4000.00	\N	2026-06-15 00:56:14
019ec8dc-9daf-7176-9679-7475628304d1	019ec8dc-9bb6-71c2-8409-26408bbd65b0	cccccccc-cccc-cccc-cccc-cccccccccccc	1	6000.00	6000.00	\N	2026-06-15 01:19:22
019ec8dc-9f46-7389-91cb-66a43c25cacd	019ec8dc-9bb6-71c2-8409-26408bbd65b0	ffffffff-ffff-ffff-ffff-ffffffffffff	1	4500.00	4500.00	\N	2026-06-15 01:19:22
019ec8de-8a14-721b-b1a7-fff5a2125544	019ec8de-86ee-7084-ad68-9c7cd4dd6051	aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa	2	9500.00	19000.00	\N	2026-06-15 01:21:28
019ec8e0-2a7b-717b-b856-fc2e58c6ec85	019ec8e0-2822-7348-a51f-69a8e8b0b7ae	dddddddd-dddd-dddd-dddd-dddddddddddd	10	2000.00	20000.00	\N	2026-06-15 01:23:14
019ec9c5-0c61-72d1-8236-1a6814f47eaf	019ec9c5-0a77-7117-9f4e-2dbea3f338f6	019ec510-7957-732b-b38e-61770100acf9	1	4500.00	4500.00	\N	2026-06-15 05:33:14
019ec9c5-0de8-726d-b6a0-f203f2905362	019ec9c5-0a77-7117-9f4e-2dbea3f338f6	ffffffff-ffff-ffff-ffff-ffffffffffff	1	4500.00	4500.00	\N	2026-06-15 05:33:15
019eca52-2f0b-71ed-97e4-c54466957c66	019eca52-2c1e-713a-8433-80a385c59648	dddddddd-dddd-dddd-dddd-dddddddddddd	2	2000.00	4000.00	\N	2026-06-15 08:07:24
019eca54-19d6-7287-95e4-f6bdff4f98a1	019eca54-1787-7106-90f0-78ef21a44670	ffffffff-ffff-ffff-ffff-ffffffffffff	2	4500.00	9000.00	\N	2026-06-15 08:09:29
019eca54-1bca-7162-9f7e-5582c89f71ce	019eca54-1787-7106-90f0-78ef21a44670	019ec510-7957-732b-b38e-61770100acf9	1	4500.00	4500.00	\N	2026-06-15 08:09:30
019eca54-1d6d-7266-a6f6-29007e401a0f	019eca54-1787-7106-90f0-78ef21a44670	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-15 08:09:30
019eca54-1f06-72a6-9354-bf366514710e	019eca54-1787-7106-90f0-78ef21a44670	bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb	1	3500.00	3500.00	\N	2026-06-15 08:09:31
019eca54-2097-7302-b804-d53d168a5914	019eca54-1787-7106-90f0-78ef21a44670	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-06-15 08:09:31
019eca54-22a2-70ab-889f-0c628e08d086	019eca54-1787-7106-90f0-78ef21a44670	d0247e4c-5a8d-436f-8fd8-95053be24bd4	1	5990.00	5990.00	\N	2026-06-15 08:09:32
019eca8f-c349-7358-ac56-3db5a2c4241a	019eca8f-c025-718c-ae8d-e880e7d5ccd2	d0247e4c-5a8d-436f-8fd8-95053be24bd4	1	5990.00	5990.00	\N	2026-06-15 09:14:39
019eca8f-c547-7023-af8e-7c66155372fa	019eca8f-c025-718c-ae8d-e880e7d5ccd2	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-06-15 09:14:40
019eca8f-c6e1-73b5-aff5-39fac12c77fb	019eca8f-c025-718c-ae8d-e880e7d5ccd2	ffffffff-ffff-ffff-ffff-ffffffffffff	1	4500.00	4500.00	\N	2026-06-15 09:14:40
019eca8f-c8e1-7382-9e29-615210f8850c	019eca8f-c025-718c-ae8d-e880e7d5ccd2	dddddddd-dddd-dddd-dddd-dddddddddddd	2	2000.00	4000.00	\N	2026-06-15 09:14:41
019ecaa4-84e8-73c4-8606-bba143db9f4a	019ecaa4-8308-72ef-91c4-beb8cd370388	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-06-15 09:37:20
019ecaa4-86e2-7236-abaf-8682eda1e563	019ecaa4-8308-72ef-91c4-beb8cd370388	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-06-15 09:37:20
019ecc57-d408-7220-9358-2e2de6584bf6	019ecc57-d262-72e1-9f5a-837b059a54af	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-06-15 17:32:48
019ecc57-d5a2-71fe-8184-1844c7fbbc7f	019ecc57-d262-72e1-9f5a-837b059a54af	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-15 17:32:48
019ecc77-d948-7298-97b3-d570501d46ca	019ecc77-d7a9-7378-bd78-0033a8a99e71	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-06-15 18:07:47
019ecc77-dadf-726d-bbb6-a8ba14800cf3	019ecc77-d7a9-7378-bd78-0033a8a99e71	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-06-15 18:07:47
019ecc77-dc77-7046-ac49-2eb5dfd2876e	019ecc77-d7a9-7378-bd78-0033a8a99e71	bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb	1	3500.00	3500.00	\N	2026-06-15 18:07:47
019ecc77-de11-7054-aa5f-2a73b6b5169c	019ecc77-d7a9-7378-bd78-0033a8a99e71	dddddddd-dddd-dddd-dddd-dddddddddddd	2	2000.00	4000.00	\N	2026-06-15 18:07:48
019ecc77-dfac-703d-aea2-b88964b6bf0a	019ecc77-d7a9-7378-bd78-0033a8a99e71	cccccccc-cccc-cccc-cccc-cccccccccccc	1	6000.00	6000.00	\N	2026-06-15 18:07:48
019ee155-14b0-72c7-b4e0-a9e1c863d978	019ee155-12f7-720c-b6cd-09d939c4260f	ffffffff-ffff-ffff-ffff-ffffffffffff	1	4500.00	4500.00	\N	2026-06-19 19:21:50
019ee17a-401e-729e-9547-210e59201a1f	019ee17a-3e9a-7122-b52e-9da2d160d271	aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa	1	9500.00	9500.00	\N	2026-06-19 20:02:25
019ee17b-b772-7211-8fcd-38518d656b33	019ee17b-b5ef-71ab-8360-03ce9caf8c9b	019ec50d-437a-701e-a2e4-9462aa74af35	1	5990.00	5990.00	\N	2026-06-19 20:04:02
019ee17b-b8ea-70ce-915e-29a6f6cd4779	019ee17b-b5ef-71ab-8360-03ce9caf8c9b	019ec510-7957-732b-b38e-61770100acf9	1	4500.00	4500.00	\N	2026-06-19 20:04:02
019ee184-1462-71fb-905b-b02ae73899ab	019ee184-12e2-70d4-9d12-923dbe610517	bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb	1	3500.00	3500.00	\N	2026-06-19 20:13:10
019ee27b-303b-71c2-88df-c6066b065e7c	019ee27b-2d09-7085-b052-8c0a325cf05b	ffffffff-ffff-ffff-ffff-ffffffffffff	2	4500.00	9000.00	\N	2026-06-20 00:43:04
019eec7e-2fbe-7107-a5be-dcadccd60f95	019eec7e-2d5a-720b-acfd-ffc5ff1270fc	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-06-21 23:22:33
019eec7e-3147-7043-ad4c-8043b9328d96	019eec7e-2d5a-720b-acfd-ffc5ff1270fc	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-06-21 23:22:33
019eec7e-3357-714f-a279-04a3642f24dc	019eec7e-2d5a-720b-acfd-ffc5ff1270fc	ffffffff-ffff-ffff-ffff-ffffffffffff	1	4500.00	4500.00	\N	2026-06-21 23:22:34
019eec7e-34de-73f2-9c08-ebc3fa65ee9b	019eec7e-2d5a-720b-acfd-ffc5ff1270fc	cccccccc-cccc-cccc-cccc-cccccccccccc	1	6000.00	6000.00	\N	2026-06-21 23:22:34
019eecb6-3d04-730c-9dda-3b32124ee815	019eecb6-3b26-70e3-a02a-e1f1391fe23f	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-06-22 00:23:46
019eecb6-3f6c-7037-bb9a-9047130785f8	019eecb6-3b26-70e3-a02a-e1f1391fe23f	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-06-22 00:23:47
019eecb6-41d1-73c0-8b8d-e88f71331da3	019eecb6-3b26-70e3-a02a-e1f1391fe23f	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-22 00:23:47
019eecb6-9a8b-725a-b78b-16364bcb1760	019eecb6-9906-72a8-9c14-36931c170d88	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-06-22 00:24:10
019eecb6-9c3d-708f-9d42-5b880ccbb036	019eecb6-9906-72a8-9c14-36931c170d88	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-06-22 00:24:11
019eecb6-9df4-7282-a181-188c03ba285b	019eecb6-9906-72a8-9c14-36931c170d88	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-22 00:24:11
019eecb6-c212-7228-a80a-bbd99f7f46e0	019eecb6-c08a-73c9-a7ae-c14b00ab13ec	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-06-22 00:24:20
019eecb6-c395-7078-bb2b-1f3535eca6ef	019eecb6-c08a-73c9-a7ae-c14b00ab13ec	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-06-22 00:24:21
019eecb6-c52d-72ad-a507-09a5451cb741	019eecb6-c08a-73c9-a7ae-c14b00ab13ec	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-22 00:24:21
019eecb8-aabc-72cc-923f-489a6fb81685	019eecb8-a92e-703e-a6d6-abaf2c6ed39a	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-06-22 00:26:25
019eecb8-ac45-70d3-b3c9-9bf3b14c5ace	019eecb8-a92e-703e-a6d6-abaf2c6ed39a	7d11b5ae-9b79-4008-b944-d77e5f9473f9	2	6990.00	13980.00	\N	2026-06-22 00:26:26
019eecb8-add4-70e6-ae50-accab94711e4	019eecb8-a92e-703e-a6d6-abaf2c6ed39a	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-22 00:26:26
019eecb8-af6b-70aa-bde2-dea21d511c69	019eecb8-a92e-703e-a6d6-abaf2c6ed39a	d0247e4c-5a8d-436f-8fd8-95053be24bd4	1	5990.00	5990.00	\N	2026-06-22 00:26:27
019eed52-1ac0-7166-ae95-a4e9e66972df	019eed52-1935-73f5-a0c0-bd29f80497d9	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-06-22 03:14:01
019f0fe5-b1c2-73c5-aa8f-a66ddedcbe17	019f0fe5-afd2-73d2-b49c-63c071020bde	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-06-28 20:22:19
019f0fe5-b385-7258-a544-06ffc94b9529	019f0fe5-afd2-73d2-b49c-63c071020bde	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-28 20:22:19
019f0ff6-4df9-726c-b13f-391471ebf252	019f0ff6-4cba-7258-b602-579c1e4016aa	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-28 20:40:27
019f0ff6-4ee5-7065-9060-62f1e44038f0	019f0ff6-4cba-7258-b602-579c1e4016aa	019ec510-7957-732b-b38e-61770100acf9	1	4500.00	4500.00	\N	2026-06-28 20:40:28
019f0ff6-b06f-72e2-95e0-9a29d3c9d3fb	019f0ff6-af77-72d7-ae35-374ddf7273cc	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-28 20:40:53
019f0ff6-b159-727b-a19c-65882a0d3978	019f0ff6-af77-72d7-ae35-374ddf7273cc	019ec510-7957-732b-b38e-61770100acf9	1	4500.00	4500.00	\N	2026-06-28 20:40:53
019f0ffe-eab5-70c4-80a4-903c6da568d7	019f0ffe-e9ba-71c0-950f-207905e4350c	019ec510-7957-732b-b38e-61770100acf9	1	4500.00	4500.00	\N	2026-06-28 20:49:52
019f0ffe-eba3-7002-b511-53b944d4963b	019f0ffe-e9ba-71c0-950f-207905e4350c	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-28 20:49:52
14780eba-7865-4094-99cf-c4c25f3186e9	019f1021-ae71-72d1-afaa-bfe05b0be689	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-28 21:27:50
a1017e99-0e54-471f-b532-7dde683f667d	019f1021-ae71-72d1-afaa-bfe05b0be689	019ec510-7957-732b-b38e-61770100acf9	1	4500.00	4500.00	\N	2026-06-28 21:27:50
24c68aac-f76e-4825-be51-83309295d4f8	019f1033-6554-70ef-a8d9-a2baa3f76b83	019ec510-7957-732b-b38e-61770100acf9	1	4500.00	4500.00	\N	2026-06-28 21:47:11
45eb01ac-c488-4db2-b208-ccbc63863404	019f1033-6554-70ef-a8d9-a2baa3f76b83	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-28 21:47:11
e7226716-82b7-42ae-b2b8-a91206308f3e	019f103b-747b-723a-a3ab-6fa5a63422ac	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-28 21:55:59
785a67dc-05a2-442f-85db-524b3acdb6cd	019f103b-747b-723a-a3ab-6fa5a63422ac	019ec510-7957-732b-b38e-61770100acf9	1	4500.00	4500.00	\N	2026-06-28 21:55:59
019f106d-4cc1-71c9-9212-f95a0363a601	019f106d-4a90-700d-9910-7c5ecf6884e7	bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb	1	3500.00	3500.00	\N	2026-06-28 22:50:26
019f10a3-5f1a-7090-9d57-b9ad571ebcf8	019f10a3-5d82-7031-b749-fe5a7e2089e1	019ec50d-437a-701e-a2e4-9462aa74af35	1	5990.00	5990.00	\N	2026-06-28 23:49:30
019f10a3-60e6-73ec-8eb3-3cc8c891b5d0	019f10a3-5d82-7031-b749-fe5a7e2089e1	019ec51e-c3b4-70d9-b09e-42a4c91b8488	1	4900.00	4900.00	\N	2026-06-28 23:49:30
019f10a3-6277-7276-a396-9cc15dbf9a76	019f10a3-5d82-7031-b749-fe5a7e2089e1	aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa	1	9500.00	9500.00	\N	2026-06-28 23:49:30
019f10a3-6406-7277-8044-dcde8d50f5f0	019f10a3-5d82-7031-b749-fe5a7e2089e1	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-28 23:49:31
019f10a3-6596-7091-ac08-f4d37cfbc533	019f10a3-5d82-7031-b749-fe5a7e2089e1	019ec510-7957-732b-b38e-61770100acf9	1	4500.00	4500.00	\N	2026-06-28 23:49:31
019f10a3-b462-70a9-ac40-01391e6a8cd7	019f10a3-b2ce-72a8-aad9-c95c10c7c40f	019ec50d-437a-701e-a2e4-9462aa74af35	1	5990.00	5990.00	\N	2026-06-28 23:49:51
019f10a3-b5f4-70fb-b879-be0c178a7210	019f10a3-b2ce-72a8-aad9-c95c10c7c40f	019ec51e-c3b4-70d9-b09e-42a4c91b8488	1	4900.00	4900.00	\N	2026-06-28 23:49:52
019f10a3-b788-7031-b5f9-8e85d317f2ee	019f10a3-b2ce-72a8-aad9-c95c10c7c40f	aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa	1	9500.00	9500.00	\N	2026-06-28 23:49:52
019f10a3-b91b-7366-9685-ed1cf82cbfd8	019f10a3-b2ce-72a8-aad9-c95c10c7c40f	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-28 23:49:53
019f10a3-baad-73ec-a636-546b98821c03	019f10a3-b2ce-72a8-aad9-c95c10c7c40f	019ec510-7957-732b-b38e-61770100acf9	1	4500.00	4500.00	\N	2026-06-28 23:49:53
b644adbc-1388-41ad-b0e7-ba9ac9c2c7b0	019f10d7-9a8d-73ea-87eb-69c3bbb6676a	019ec510-7957-732b-b38e-61770100acf9	1	4500.00	4500.00	\N	2026-06-29 00:46:29.658299
a2062225-bc3e-443d-b701-caf999211224	019f10d7-9a8d-73ea-87eb-69c3bbb6676a	019ec51e-c3b4-70d9-b09e-42a4c91b8488	1	4900.00	4900.00	\N	2026-06-29 00:46:29.658299
bae64440-3964-4dd7-bb6f-b0141cb16556	019f10d7-9a8d-73ea-87eb-69c3bbb6676a	d0247e4c-5a8d-436f-8fd8-95053be24bd4	1	5990.00	5990.00	\N	2026-06-29 00:46:29.658299
8756ea6b-2f69-4a63-a445-6ec0c1b7582d	019f1a54-7d4b-71c2-a89b-d3c3b5605ee0	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-06-30 20:59:28.763657
a3bf2606-1e10-4584-98a5-e3693c3d19b5	019f1a54-7d4b-71c2-a89b-d3c3b5605ee0	cccccccc-cccc-cccc-cccc-cccccccccccc	1	6000.00	6000.00	\N	2026-06-30 20:59:28.763657
bea3c384-0c26-4178-8c0a-a2f945009de1	019f1a6e-aa93-7073-b93e-9eadb23d214b	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-06-30 21:28:03.767228
f7ff9fc7-1182-4298-bdc3-96c0d87237f1	019f1a6e-aa93-7073-b93e-9eadb23d214b	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-30 21:28:03.767228
eb0e7d14-42e5-43a5-83af-01689c8e5deb	019f1aa6-98d4-739f-9368-5f036ef76e58	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-06-30 22:29:09.3983
d223c79a-5c91-4e82-b076-7026f2282c4a	019f1aa6-98d4-739f-9368-5f036ef76e58	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-30 22:29:09.3983
67b9e1c1-c5fd-46be-b348-a95a224a98bb	019f1ad3-773f-73f6-8d15-d6e7a1f00dcc	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-06-30 23:18:10.006615
106731e5-01a5-4603-97c7-446754d99ca8	019f1ad3-773f-73f6-8d15-d6e7a1f00dcc	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-30 23:18:10.006615
a6e76df9-2dcc-46d7-a0dc-e53c099fd463	019f1ad4-4acb-719d-b097-ee760ab2a546	019ec510-7957-732b-b38e-61770100acf9	1	4500.00	4500.00	\N	2026-06-30 23:19:03.561691
3ad9aae8-1267-4133-a688-7aa19b52239b	019f1ad4-4acb-719d-b097-ee760ab2a546	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-30 23:19:03.561691
3b349cb0-3d82-49af-993c-64a7883503aa	019f1ad5-b8eb-715b-a10f-ae63d5dbb41c	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-06-30 23:20:37.461816
53951392-c749-4474-8a7b-3121f4d33f48	019f1ad5-b8eb-715b-a10f-ae63d5dbb41c	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-30 23:20:37.461816
0f79c0ac-4146-4cfe-add3-517ba66483a6	019f1ad5-b8eb-715b-a10f-ae63d5dbb41c	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-06-30 23:20:37.461816
ddc784cc-0933-4aaa-a233-c0b6776d88f1	019f1aef-d55e-7075-800c-4c0c2340a520	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-06-30 23:49:06.833757
8c05be30-6735-4485-9f11-791491c9e743	019f1aef-d55e-7075-800c-4c0c2340a520	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-30 23:49:06.833757
dc50c444-ab4b-44cc-acbd-9200b4be13e9	019f1aef-d55e-7075-800c-4c0c2340a520	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-06-30 23:49:06.833757
f0345d10-cc13-4f31-a821-b7195aac713e	019f1aef-d55e-7075-800c-4c0c2340a520	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-06-30 23:49:06.833757
96b8a733-5e12-4ca8-b9f4-85a5557facd0	019f1aef-d55e-7075-800c-4c0c2340a520	019ec510-7957-732b-b38e-61770100acf9	2	4500.00	9000.00	\N	2026-06-30 23:49:06.833757
7bfa3f8a-8019-480e-bb89-dd9eade55795	019f1af0-a0d4-70e8-84d9-135f781bf226	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-06-30 23:49:58.947851
7d096de3-03ac-4ee7-ae5b-772fa3db5b74	019f1af0-a0d4-70e8-84d9-135f781bf226	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-06-30 23:49:58.947851
eec30697-ea99-4d15-b6c2-4d92eb173c8d	019f1af0-a0d4-70e8-84d9-135f781bf226	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-06-30 23:49:58.947851
53243e4a-718c-4334-964b-2d873b744922	019f1af0-a0d4-70e8-84d9-135f781bf226	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-06-30 23:49:58.947851
5ac260a1-e2b2-4ddb-8127-7337088051bd	019f1af0-a0d4-70e8-84d9-135f781bf226	019ec510-7957-732b-b38e-61770100acf9	2	4500.00	9000.00	\N	2026-06-30 23:49:58.947851
8137d23f-eeeb-43e1-813c-96fdafe4d18d	019f1af8-b33a-71c2-9033-14a5e9a63541	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-06-30 23:58:50.626361
995fbab5-ac05-4d55-b209-d6699122147b	019f1af8-b33a-71c2-9033-14a5e9a63541	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-06-30 23:58:50.626361
baf33cc3-43dd-4532-991f-159793d28dca	019f1af9-5061-71d7-8257-a1bf99cd9e8b	019ec510-7957-732b-b38e-61770100acf9	2	4500.00	9000.00	\N	2026-06-30 23:59:30.644264
daa9a5fd-d2b8-4ed5-99b2-055de929d37e	019f1b0e-2ae4-706a-984c-da7547272e3d	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-07-01 00:22:17.5409
cb9c9dd5-ee03-4669-957a-c498bdcdb0ff	019f1b0e-2ae4-706a-984c-da7547272e3d	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-01 00:22:17.5409
9ba07e08-f1ed-49dc-9361-c8c7825cebb1	019f1b0f-b456-7085-a599-83fffbc865ed	dddddddd-dddd-dddd-dddd-dddddddddddd	2	2000.00	4000.00	\N	2026-07-01 00:23:58.658991
aed4b690-05ec-4fd2-bb53-5cd19fd63747	019f1b12-54b1-7220-8338-f2e926479a83	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-07-01 00:26:49.560754
5d6023cb-cc8b-41e7-a50b-c17059932335	019f1b12-54b1-7220-8338-f2e926479a83	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-01 00:26:49.560754
746ec262-87f5-49ca-8097-249ebb980ebe	019f1b12-54b1-7220-8338-f2e926479a83	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-01 00:26:49.560754
c28e5a76-1ac7-452d-9d43-fbb543156f48	019f1b1d-6e71-707a-90b7-0d268d84ed49	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-01 00:38:55.199207
b9a72257-7b20-4c4b-bdee-e7eb25d3519d	019f1b1d-6e71-707a-90b7-0d268d84ed49	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-01 00:38:55.199207
4eaa5d83-00c4-4b6d-9ca1-8f39cc87c74d	019f1b1d-6e71-707a-90b7-0d268d84ed49	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-07-01 00:38:55.199207
3e9665b9-79ba-4ebf-9b9f-5c3232ee63b6	019f1b1d-6e71-707a-90b7-0d268d84ed49	ffffffff-ffff-ffff-ffff-ffffffffffff	1	4500.00	4500.00	\N	2026-07-01 00:38:55.199207
62a9038f-f3e8-40ae-8f03-81a7b4ff4eda	019f1b1d-6e71-707a-90b7-0d268d84ed49	cccccccc-cccc-cccc-cccc-cccccccccccc	1	6000.00	6000.00	\N	2026-07-01 00:38:55.199207
50c90c3d-a063-44e5-9b47-eac89e618a79	019f1b26-1cfe-7256-9fe1-ffa5cf620df0	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-01 00:48:26.457526
5d04acbe-60ca-4237-89ff-d0ac654c2ff6	019f1b26-1cfe-7256-9fe1-ffa5cf620df0	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-01 00:48:26.457526
67b71f90-d1af-48d3-afb6-e01ed74ff650	019f1b51-0eea-71b2-8c15-0b9815dc1ae8	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-01 01:35:20.907034
9a2a76ff-492b-41ab-8d04-de24220eb7a0	019f1b51-0eea-71b2-8c15-0b9815dc1ae8	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-01 01:35:20.907034
d0723c33-c363-466c-8530-e31f41c385bc	019f1b51-83ac-7194-addf-4ac7b869e063	aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa	1	9500.00	9500.00	\N	2026-07-01 01:35:49.958779
a8e0b231-c8f4-499d-86fb-95208e54aed9	019f1b51-83ac-7194-addf-4ac7b869e063	019ec51e-c3b4-70d9-b09e-42a4c91b8488	1	4900.00	4900.00	\N	2026-07-01 01:35:49.958779
02204c3c-9887-4638-a08b-6754de2b576c	019f1b72-728e-7224-af79-de04a3ccf63f	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-01 02:11:51.619953
0fcd1624-f723-4eb4-987a-2945320936e1	019f1b72-728e-7224-af79-de04a3ccf63f	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-01 02:11:51.619953
a8d41f4e-0b26-4c51-9cc6-177d3b92ea53	019f2041-4928-7190-aed4-75c75b8407f3	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-07-02 00:36:15.139102
52170791-a67f-428c-974a-fb967be9a9ed	019f2041-4928-7190-aed4-75c75b8407f3	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-02 00:36:15.139102
f7d139e1-16a6-48ac-845a-5b84c3d53beb	019f2041-4928-7190-aed4-75c75b8407f3	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-02 00:36:15.139102
69ad42b9-da4c-4a9f-b752-9f8f80880fd4	019f2043-304d-7365-b88a-7814a04eac8e	019ec510-7957-732b-b38e-61770100acf9	1	4500.00	4500.00	\N	2026-07-02 00:38:18.015117
99662756-ba39-4a29-88e2-c83173f712a6	019f2043-304d-7365-b88a-7814a04eac8e	019ec51e-c3b4-70d9-b09e-42a4c91b8488	1	4900.00	4900.00	\N	2026-07-02 00:38:18.015117
eaea8a41-e418-4948-9437-f6c9bfbdc1ac	019f2043-304d-7365-b88a-7814a04eac8e	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-02 00:38:18.015117
58c05691-d23d-4f4c-b5e7-c63a62a96938	019f2045-6bb3-72e3-bcb6-e44294cf9981	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-02 00:40:45.194499
1fffe90b-67bf-44c2-9b48-a80137af5b25	019f2045-6bb3-72e3-bcb6-e44294cf9981	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-02 00:40:45.194499
6ec508e4-690c-41d7-98e5-604559002eb3	019f2045-6bb3-72e3-bcb6-e44294cf9981	019ec510-7957-732b-b38e-61770100acf9	1	4500.00	4500.00	\N	2026-07-02 00:40:45.194499
61d0680a-ac80-4d0a-a1ed-5f6cf54b903f	019f205e-5351-7070-b7f7-4451b86057bd	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-02 01:07:58.654854
23d19cc1-beb8-4e80-98a4-899b170359f3	019f205e-5351-7070-b7f7-4451b86057bd	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-02 01:07:58.654854
7b575888-be15-4c08-b2ff-33c82d3c523c	019f2084-3d56-70b7-8c3a-d3ed5502ea63	7d11b5ae-9b79-4008-b944-d77e5f9473f9	3	6990.00	20970.00	\N	2026-07-02 01:49:23.50704
4c1f0725-c41c-44fe-ad16-3a8df6282873	019f2084-3d56-70b7-8c3a-d3ed5502ea63	dddddddd-dddd-dddd-dddd-dddddddddddd	3	2000.00	6000.00	\N	2026-07-02 01:49:23.50704
611a3cbb-68ee-4ac9-965a-cd4061f15fcd	019f2563-5fb0-7117-8fc7-6f4a55eaf8ae	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-07-03 00:31:34.999605
319b77bf-46ed-4ea4-84f8-5d9a552eaf80	019f2563-5fb0-7117-8fc7-6f4a55eaf8ae	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-03 00:31:34.999605
8c868245-11eb-462f-9131-41f594882564	019f2563-5fb0-7117-8fc7-6f4a55eaf8ae	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-03 00:31:34.999605
35c1d35d-ef21-4394-a10f-af1c2469006f	019f2565-78b5-7319-978b-76459f751e93	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-07-03 00:33:52.787501
cbead97a-4081-4559-b731-d0403234a06d	019f2565-78b5-7319-978b-76459f751e93	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-03 00:33:52.787501
a0b5f8fa-bcb0-4e5c-afca-4221e56aa53e	019f2565-78b5-7319-978b-76459f751e93	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-03 00:33:52.787501
51129dcf-c30c-46b7-94e4-898e03b663c2	019f256a-7af7-73ba-9c43-78e5debc9328	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-07-03 00:39:21.039092
78561135-88a6-4992-b55e-779b1f629ea7	019f256a-7af7-73ba-9c43-78e5debc9328	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-03 00:39:21.039092
28bb97a6-2f4f-42fc-ae5d-80eff0bd526b	019f256a-7af7-73ba-9c43-78e5debc9328	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-03 00:39:21.039092
032009f3-6f31-47fc-896e-a9b5aa77f396	019f2594-a04a-734a-8c5c-a7ef42e51720	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-07-03 01:25:23.770722
0634a697-63f0-4c87-84db-ee4b24e7e954	019f2594-a04a-734a-8c5c-a7ef42e51720	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-03 01:25:23.770722
1bc45914-af67-446b-82e6-c98fbca41bbc	019f25a3-3e73-7309-bd70-dad292814a2b	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-07-03 01:41:21.064209
cbd311cc-56cd-4e28-b728-65a084caf406	019f25a3-3e73-7309-bd70-dad292814a2b	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-03 01:41:21.064209
5b1e32b4-47cd-4ec1-a361-aa539033160b	019f25a3-3e73-7309-bd70-dad292814a2b	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-03 01:41:21.064209
f636103f-b156-4a30-9caf-1926fce5a524	019f25c4-36b8-7052-8c7f-7a66b382c38e	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-07-03 02:17:22.629032
d9c52936-6e59-4dca-942d-c6f1a4a86840	019f25c4-36b8-7052-8c7f-7a66b382c38e	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-03 02:17:22.629032
005bd211-7ea5-4487-85f8-d860b49928ae	019f25cd-348d-708b-b5e9-2bdc433fbdbe	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-03 02:27:11.106681
8f4b203f-149d-472f-9a92-ef69063448e2	019f25cd-348d-708b-b5e9-2bdc433fbdbe	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-03 02:27:11.106681
4d8816f9-f8f3-4473-80b4-fcf91fe99a3a	019f25e4-bd7a-700e-a8f7-42f9e0ab9433	019ec510-7957-732b-b38e-61770100acf9	1	4500.00	4500.00	sin tomate	2026-07-03 02:52:54.09027
fb21876a-d2a2-47fe-b482-28c5cbb4745c	019f25e6-e83b-7352-80af-b8fcb2dc5b42	bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb	2	3500.00	7000.00	\N	2026-07-03 02:55:16.71848
49ee720e-d53f-429a-a3b6-040ca7be0de8	019f25ec-6efb-7076-9215-bb84e502b181	019ec510-7957-732b-b38e-61770100acf9	1	4500.00	4500.00	sin tomate	2026-07-03 03:01:18.32436
d52b41ee-5a99-4017-b732-6674ae26924a	019f25fd-8e43-7028-868f-a76d5f6675a9	019ec510-7957-732b-b38e-61770100acf9	2	4500.00	9000.00	1 sin tomate	2026-07-03 03:19:59.66313
05955612-9045-4610-b861-2b2a3cc384b0	019f25fd-8e43-7028-868f-a76d5f6675a9	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-03 03:19:59.66313
d43baa20-6813-4e17-a213-453c68418bce	019f25fe-1a65-7229-aefe-adbc2c6466da	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-03 03:20:36.126893
031e65f3-784f-41be-a6f0-35b3a718a922	019f25fe-1a65-7229-aefe-adbc2c6466da	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-03 03:20:36.126893
63979667-8cb5-47b1-801e-c415b818b91f	019f260b-f662-7338-bcc6-55f85690b10c	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-03 03:35:44.7998
725879f9-b44a-47d4-9e0f-2cc8e4be6b0f	019f260b-f662-7338-bcc6-55f85690b10c	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-07-03 03:35:44.7998
cb159b3b-8984-4d05-b31b-484ae746fa13	019f261e-98d9-73b7-b2a5-74f3265c7fd6	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-03 03:56:06.056237
ea170f7c-3cb7-44f7-a9f8-de4c82863888	019f261e-98d9-73b7-b2a5-74f3265c7fd6	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-07-03 03:56:06.056237
c18a74b5-3174-40fe-b564-4e60d09f9bfb	019f2621-eb60-7090-9803-ea9d6c66573d	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-03 03:59:42.995154
538ed66a-e288-4cdf-b5c1-532812537eb7	019f2621-eb60-7090-9803-ea9d6c66573d	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-07-03 03:59:42.995154
10f3faff-9219-4eeb-9c6a-7f42e7be41c0	019f2621-eb60-7090-9803-ea9d6c66573d	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-03 03:59:42.995154
e42f14e6-826e-423a-8ec6-22a9e1fa3be1	019f2634-8c37-7351-839c-eda5d40b83cb	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-07-03 04:20:04.616424
335df851-ebe1-4076-bc7d-7b7af9066618	019f2634-8c37-7351-839c-eda5d40b83cb	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-03 04:20:04.616424
4f1f621c-8601-46c9-8e4e-fcb5a176c15c	019f2636-39cc-7306-b857-15481ba3c38a	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	jaja	2026-07-03 04:21:54.180089
4cc2f89c-7a43-4399-ab3b-d366a039425b	019f2636-39cc-7306-b857-15481ba3c38a	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-03 04:21:54.180089
efd27e73-2198-4873-bb01-259ea58869a0	019f2637-f133-7394-b616-17ae37d282f4	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	pene	2026-07-03 04:23:46.684148
60e4b4ca-3137-4d82-80c8-2161a222229a	019f2637-f133-7394-b616-17ae37d282f4	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-03 04:23:46.684148
51803594-2f03-4209-b0c0-650c839693fd	019f2649-49a0-70d0-b73b-32df7f5cca95	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-03 04:42:41.527274
2c48b245-45e1-4340-babb-6fbf084e6989	019f2649-49a0-70d0-b73b-32df7f5cca95	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-03 04:42:41.527274
642486be-b938-4e25-9422-913b4d472469	019f2649-49a0-70d0-b73b-32df7f5cca95	019ec510-7957-732b-b38e-61770100acf9	1	4500.00	4500.00	\N	2026-07-03 04:42:41.527274
97260c5d-43d8-415c-b4d8-121a976fcd60	019f264d-533b-7333-b759-b3e44a8a9c71	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-03 04:47:07.56289
9b5e3f25-da73-4ece-a6ca-7a72247bdc1e	019f264d-533b-7333-b759-b3e44a8a9c71	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-03 04:47:07.56289
4db85cab-8c9c-41b1-89c1-2b9fa0544465	019f264d-533b-7333-b759-b3e44a8a9c71	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-07-03 04:47:07.56289
17e2d224-990e-433a-af61-b9d2c5a853ce	019f264e-76d5-721b-a0af-832996cc0700	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-03 04:48:22.213067
d5ac6383-774b-419c-a235-2eb67e016d90	019f264e-76d5-721b-a0af-832996cc0700	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-03 04:48:22.213067
3f44d0f7-2e1c-4243-8b96-279e6a1db0ac	019f266d-246e-711e-b8e9-3a3ebefc202c	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-07-03 05:21:52.541289
d2301364-4c21-41b3-b7d5-fcbba1fa1b04	019f266d-246e-711e-b8e9-3a3ebefc202c	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-03 05:21:52.541289
825505a3-3802-4bb2-ab06-ff5226e06b9a	019f266d-246e-711e-b8e9-3a3ebefc202c	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-03 05:21:52.541289
4f008b5c-e009-4c41-8894-0e24cea36bee	019f2672-3f47-7113-83ad-76119bf0a343	019ec510-7957-732b-b38e-61770100acf9	1	4500.00	4500.00	jorge weko	2026-07-03 05:27:27.699381
bccfcff3-971d-4b52-bff1-52feec9eb4c9	019f2aaf-5a3a-708f-bd75-5bcdbc5c9e67	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	jugosito	2026-07-04 01:12:39.51878
52725f6b-f107-487e-b231-af53ff3dd1f7	019f2aaf-5a3a-708f-bd75-5bcdbc5c9e67	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-07-04 01:12:39.51878
3a5ba685-38dc-42c4-be97-fb3cf2462e96	019f2aaf-5a3a-708f-bd75-5bcdbc5c9e67	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-04 01:12:39.51878
6481a014-393f-443f-8de1-b9f517402a99	019f2ac2-934a-7361-8318-15c7a63eea07	019ec510-7957-732b-b38e-61770100acf9	3	4500.00	13500.00	uno sin tomate	2026-07-04 01:33:38.811807
db8abd72-cf1c-444a-8880-0802855db7d2	019f2ac2-934a-7361-8318-15c7a63eea07	dddddddd-dddd-dddd-dddd-dddddddddddd	3	2000.00	6000.00	\N	2026-07-04 01:33:38.811807
8b43cb14-76c0-4db2-8667-d91e8f9334ee	019f2aee-ea90-70c7-af42-78b6a0238780	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-04 02:22:05.703043
4396d1de-f91e-4ff9-b6af-8660cc0fac9f	019f2aee-ea90-70c7-af42-78b6a0238780	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-04 02:22:05.703043
06d05370-b975-4106-87d3-9a5c4f63c879	019f2afa-32ae-7175-abdf-f03f856c0bf8	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	\N	2026-07-04 02:34:22.838723
abdb69cc-57ca-4df0-9efb-7e58905ea2e3	019f2afa-32ae-7175-abdf-f03f856c0bf8	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-04 02:34:22.838723
d9662d34-d2b9-4dc1-8259-e217de7d12f3	019f2afa-32ae-7175-abdf-f03f856c0bf8	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-04 02:34:22.838723
8019ae2a-974e-4f65-9021-65fc34a413d0	019f2afd-eb15-7202-bdde-43d941c82d4f	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-04 02:38:29.03662
d2bb3170-32c9-4480-b21c-d4d557cb91d7	019f2afd-eb15-7202-bdde-43d941c82d4f	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	asasa	2026-07-04 02:38:29.03662
82b39627-cb75-4f80-923a-e553954cf349	019f2e1a-7dd1-717c-bc8d-8ea3085c20a7	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	ashahsj	2026-07-04 17:08:30.569203
60df1c9f-8124-4c71-9559-32bc6e152c38	019f2e1a-7dd1-717c-bc8d-8ea3085c20a7	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-04 17:08:30.569203
6d56f329-a8f4-4fb7-a237-5649a148d2f7	019f2e1a-7dd1-717c-bc8d-8ea3085c20a7	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-04 17:08:30.569203
73d8aee3-733b-4e91-a602-174bede06ca8	019f2e72-7aa5-7363-ac24-2b9c3f1eeb13	b8bb59ae-3700-450d-8e85-47860e4edb0a	1	8990.00	8990.00	aAa	2026-07-04 18:44:37.08572
3baa03b4-b63d-45d6-b11e-ecc4f71b3ea7	019f2e72-7aa5-7363-ac24-2b9c3f1eeb13	7d11b5ae-9b79-4008-b944-d77e5f9473f9	1	6990.00	6990.00	\N	2026-07-04 18:44:37.08572
9ac1a5a8-91a5-44a5-9672-aad35a506605	019f2e72-7aa5-7363-ac24-2b9c3f1eeb13	dddddddd-dddd-dddd-dddd-dddddddddddd	1	2000.00	2000.00	\N	2026-07-04 18:44:37.08572
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (id, table_id, session_id, user_id, status, subtotal, total, notes, paid_at, created_at, updated_at) FROM stdin;
019ecc77-d7a9-7378-bd78-0033a8a99e71	99999999-9999-9999-9999-999999999901	1fd57d91-ad85-47fb-821d-6eb8d7ee6702	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	29480.00	29480.00	\N	2026-06-15 18:10:24	2026-06-15 18:07:46	2026-06-15 18:10:24
b0000001-bbbb-cccc-dddd-eeeeffff0001	99999999-9999-9999-9999-999999999901	00000000-0000-0000-0000-000000000012	b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e	paid	19000.00	19000.00	ALERTA ROJA EN COCINA.	2026-06-11 01:34:10	2026-06-10 23:26:02.545541	2026-06-11 01:34:10
019f1021-ae71-72d1-afaa-bfe05b0be689	99999999-9999-9999-9999-999999999902	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	6500.00	6500.00	\N	2026-06-28 21:29:27	2026-06-28 21:27:50	2026-06-28 21:29:27
019ec8e0-2822-7348-a51f-69a8e8b0b7ae	99999999-9999-9999-9999-999999999903	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	20000.00	20000.00	\N	2026-06-15 01:42:28	2026-06-15 01:23:14	2026-06-15 01:42:28
b0000003-bbbb-cccc-dddd-eeeeffff0003	99999999-9999-9999-9999-999999999903	00000000-0000-0000-0000-000000000099	b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e	paid	56000.00	56000.00	Mesa corporativa unificada.	2026-06-11 01:47:12	2026-06-11 00:11:02.545541	2026-06-11 01:47:12
aaaa1111-bbbb-cccc-dddd-eeeeffff0001	99999999-9999-9999-9999-999999999901	00000000-0000-0000-0000-000000000012	b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e	paid	15000.00	15000.00	Hamburguesas bien cocidas.	2026-06-11 01:47:28	2026-06-11 00:06:02.545541	2026-06-11 01:47:28
b0000002-bbbb-cccc-dddd-eeeeffff0002	99999999-9999-9999-9999-999999999906	\N	b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e	paid	9500.00	9500.00	ALERTA AMARILLA EN COCINA.	2026-06-11 01:47:32	2026-06-10 23:58:02.545541	2026-06-11 01:47:32
019ee27b-2d09-7085-b052-8c0a325cf05b	\N	05f18eae-076b-4c31-9351-5688a6e16dcf	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	paid	9000.00	9000.00	\N	2026-06-20 00:49:20	2026-06-20 00:43:03	2026-06-20 00:49:20
019ec8de-86ee-7084-ad68-9c7cd4dd6051	99999999-9999-9999-9999-999999999902	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	19000.00	19000.00	\N	2026-06-15 04:08:24	2026-06-15 01:21:27	2026-06-15 04:08:24
019ec8dc-9bb6-71c2-8409-26408bbd65b0	99999999-9999-9999-9999-999999999902	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	10500.00	10500.00	\N	2026-06-15 04:08:42	2026-06-15 01:19:21	2026-06-15 04:08:42
019ec557-1041-72e4-a5be-0448e4c89778	99999999-9999-9999-9999-999999999902	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	4500.00	4500.00	\N	2026-06-14 23:18:02	2026-06-14 08:54:37	2026-06-14 23:18:02
019ec556-f7ba-7377-8cf5-231a169a636c	99999999-9999-9999-9999-999999999902	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	4500.00	4500.00	\N	2026-06-14 23:18:05	2026-06-14 08:54:31	2026-06-14 23:18:05
019ec554-7045-7383-9c0d-6ef8a84a05c6	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	7500.00	7500.00	\N	2026-06-14 23:18:21	2026-06-14 08:51:45	2026-06-14 23:18:21
019ec554-29e6-7104-b857-33c56feae04c	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	7500.00	7500.00	\N	2026-06-14 23:18:25	2026-06-14 08:51:27	2026-06-14 23:18:25
019ec9c5-0a77-7117-9f4e-2dbea3f338f6	99999999-9999-9999-9999-999999999902	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	9000.00	9000.00	\N	2026-06-15 07:00:10	2026-06-15 05:33:14	2026-06-15 07:00:10
019ec876-b984-72ee-8490-24732b897ebb	99999999-9999-9999-9999-999999999901	5c77e666-67ef-4e92-ae6c-6b777a6d84c1	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	paid	11500.00	11500.00	\N	2026-06-15 00:00:42	2026-06-14 23:28:04	2026-06-15 00:00:42
019f0fe5-afd2-73d2-b49c-63c071020bde	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	10990.00	10990.00	\N	2026-06-28 20:48:17	2026-06-28 20:22:18	2026-06-28 20:48:17
019eecb6-3b26-70e3-a02a-e1f1391fe23f	99999999-9999-9999-9999-999999999901	\N	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	paid	17980.00	17980.00	\N	2026-06-22 00:28:31	2026-06-22 00:23:46	2026-06-22 00:28:31
019eecb8-a92e-703e-a6d6-abaf2c6ed39a	72de5fc1-3fd0-43e7-96b9-48a97d849a26	\N	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	paid	30960.00	30960.00	\N	2026-06-22 00:28:35	2026-06-22 00:26:25	2026-06-22 00:28:35
019eca52-2c1e-713a-8433-80a385c59648	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	4000.00	4000.00	\N	2026-06-15 08:16:55	2026-06-15 08:07:23	2026-06-15 08:16:55
019ec8c0-8c90-70d3-9649-8f1d98bae82e	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	16000.00	16000.00	\N	2026-06-15 00:53:39	2026-06-15 00:48:42	2026-06-15 00:53:39
019ec8c0-34e3-70aa-a129-2277ea335df6	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	16000.00	16000.00	\N	2026-06-15 00:54:53	2026-06-15 00:48:20	2026-06-15 00:54:53
019f1b12-54b1-7220-8338-f2e926479a83	99999999-9999-9999-9999-999999999902	45c5f3db-7707-4711-86c0-fcc10e987c7e	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	17980.00	17980.00	\N	2026-07-01 00:36:23	2026-07-01 00:26:54	2026-07-01 00:36:23
019eca54-1787-7106-90f0-78ef21a44670	99999999-9999-9999-9999-999999999902	a2f5152d-db12-40bd-ad94-d16bd7ff51d0	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	33980.00	33980.00	\N	2026-06-15 08:34:47	2026-06-15 08:09:29	2026-06-15 08:34:47
019ec8c7-6cfa-727c-ac5d-c1c9f73d8b01	99999999-9999-9999-9999-999999999903	700fddc3-4d0d-4b1e-a401-4010ec06de41	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	13000.00	13000.00	\N	2026-06-15 01:18:15	2026-06-15 00:56:13	2026-06-15 01:18:15
019f0ff6-4cba-7258-b602-579c1e4016aa	99999999-9999-9999-9999-999999999902	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	6500.00	6500.00	\N	2026-06-28 20:48:22	2026-06-28 20:40:27	2026-06-28 20:48:22
019f0ff6-af77-72d7-ae35-374ddf7273cc	99999999-9999-9999-9999-999999999902	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	6500.00	6500.00	\N	2026-06-28 20:49:32	2026-06-28 20:40:52	2026-06-28 20:49:32
019eecb6-c08a-73c9-a7ae-c14b00ab13ec	99999999-9999-9999-9999-999999999901	\N	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	paid	17980.00	17980.00	\N	2026-06-22 03:09:05	2026-06-22 00:24:20	2026-06-22 03:09:05
019eecb6-9906-72a8-9c14-36931c170d88	99999999-9999-9999-9999-999999999901	\N	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	paid	17980.00	17980.00	\N	2026-06-22 03:09:08	2026-06-22 00:24:10	2026-06-22 03:09:08
019eca8f-c025-718c-ae8d-e880e7d5ccd2	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	23480.00	23480.00	\N	2026-06-15 17:31:50	2026-06-15 09:14:39	2026-06-15 17:31:50
019ee155-12f7-720c-b6cd-09d939c4260f	99999999-9999-9999-9999-999999999901	\N	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	paid	4500.00	4500.00	\N	2026-06-20 00:47:04	2026-06-19 19:21:49	2026-06-20 00:47:04
019ee17b-b5ef-71ab-8360-03ce9caf8c9b	72de5fc1-3fd0-43e7-96b9-48a97d849a26	\N	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	paid	10490.00	10490.00	\N	2026-06-20 00:55:03	2026-06-19 20:04:01	2026-06-20 00:55:03
019ecaa4-8308-72ef-91c4-beb8cd370388	99999999-9999-9999-9999-999999999902	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	15980.00	15980.00	\N	2026-06-15 17:35:40	2026-06-15 09:37:19	2026-06-15 17:35:40
019ecc57-d262-72e1-9f5a-837b059a54af	99999999-9999-9999-9999-999999999903	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	10990.00	10990.00	\N	2026-06-15 17:35:47	2026-06-15 17:32:48	2026-06-15 17:35:47
019eed52-1935-73f5-a0c0-bd29f80497d9	10d40381-11f9-49bf-ae1e-1b48cf8b3568	\N	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	paid	6990.00	6990.00	\N	2026-06-28 19:32:40	2026-06-22 03:14:01	2026-06-28 19:32:40
019ee17a-3e9a-7122-b52e-9da2d160d271	99999999-9999-9999-9999-999999999903	\N	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	paid	9500.00	9500.00	\N	2026-06-21 23:56:50	2026-06-19 20:02:25	2026-06-21 23:56:50
019f0ffe-e9ba-71c0-950f-207905e4350c	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	6500.00	6500.00	\N	2026-06-28 20:55:44	2026-06-28 20:49:52	2026-06-28 20:55:44
019f103b-747b-723a-a3ab-6fa5a63422ac	99999999-9999-9999-9999-999999999904	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	6500.00	6500.00	\N	2026-06-28 21:58:18	2026-06-28 21:55:59	2026-06-28 21:58:18
019f1033-6554-70ef-a8d9-a2baa3f76b83	99999999-9999-9999-9999-999999999902	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	6500.00	6500.00	\N	2026-06-28 21:58:24	2026-06-28 21:47:11	2026-06-28 21:58:24
019ee184-12e2-70d4-9d12-923dbe610517	\N	\N	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	paid	3500.00	3500.00	\N	2026-06-20 00:52:59	2026-06-19 20:13:09	2026-06-20 00:52:59
019eec7e-2d5a-720b-acfd-ffc5ff1270fc	\N	eb177b82-ecfa-44be-8bcc-0ac2b98c0595	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	paid	26480.00	26480.00	\N	2026-06-21 23:57:08	2026-06-21 23:22:32	2026-06-21 23:57:08
019f1aa6-98d4-739f-9368-5f036ef76e58	99999999-9999-9999-9999-999999999906	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	8990.00	8990.00	\N	2026-06-30 23:15:43	2026-06-30 22:29:13	2026-06-30 23:15:43
019f1a6e-aa93-7073-b93e-9eadb23d214b	99999999-9999-9999-9999-999999999904	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	8990.00	8990.00	\N	2026-06-30 23:15:58	2026-06-30 21:28:08	2026-06-30 23:15:58
019f1a54-7d4b-71c2-a89b-d3c3b5605ee0	72de5fc1-3fd0-43e7-96b9-48a97d849a26	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	14990.00	14990.00	\N	2026-06-30 23:16:11	2026-06-30 20:59:32	2026-06-30 23:16:11
019f10d7-9a8d-73ea-87eb-69c3bbb6676a	99999999-9999-9999-9999-999999999903	\N	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	paid	15390.00	15390.00	\N	2026-06-30 23:16:45	2026-06-29 00:46:33	2026-06-30 23:16:45
019f10a3-b2ce-72a8-aad9-c95c10c7c40f	99999999-9999-9999-9999-999999999902	\N	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	paid	26890.00	26890.00	\N	2026-06-30 23:16:56	2026-06-28 23:49:51	2026-06-30 23:16:56
019f106d-4a90-700d-9910-7c5ecf6884e7	99999999-9999-9999-9999-999999999901	\N	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	paid	3500.00	3500.00	\N	2026-06-30 23:17:12	2026-06-28 22:50:25	2026-06-30 23:17:12
019f10a3-5d82-7031-b749-fe5a7e2089e1	99999999-9999-9999-9999-999999999902	\N	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	paid	26890.00	26890.00	\N	2026-06-30 23:17:26	2026-06-28 23:49:29	2026-06-30 23:17:26
019f1ad4-4acb-719d-b097-ee760ab2a546	99999999-9999-9999-9999-999999999905	6683c1e1-c806-45dc-ab5b-355867662d51	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	6500.00	6500.00	\N	2026-06-30 23:19:50	2026-06-30 23:19:08	2026-06-30 23:19:50
019f1ad3-773f-73f6-8d15-d6e7a1f00dcc	10d40381-11f9-49bf-ae1e-1b48cf8b3568	6afb97c0-f1c5-4451-9776-8d36cb0c65a8	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	8990.00	8990.00	\N	2026-06-30 23:20:01	2026-06-30 23:18:14	2026-06-30 23:20:01
019f1af0-a0d4-70e8-84d9-135f781bf226	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	35970.00	35970.00	\N	2026-06-30 23:51:48	2026-06-30 23:50:05	2026-06-30 23:51:48
019f1ad5-b8eb-715b-a10f-ae63d5dbb41c	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	17980.00	17980.00	\N	2026-06-30 23:52:14	2026-06-30 23:20:41	2026-06-30 23:52:14
019f1aef-d55e-7075-800c-4c0c2340a520	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	35970.00	35970.00	\N	2026-06-30 23:52:43	2026-06-30 23:49:13	2026-06-30 23:52:43
019f1af9-5061-71d7-8257-a1bf99cd9e8b	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	9000.00	9000.00	\N	2026-07-01 00:15:50	2026-06-30 23:59:34	2026-07-01 00:15:50
019f1af8-b33a-71c2-9033-14a5e9a63541	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	15980.00	15980.00	\N	2026-07-01 00:15:54	2026-06-30 23:58:54	2026-07-01 00:15:54
019f1b0f-b456-7085-a599-83fffbc865ed	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	4000.00	4000.00	\N	2026-07-01 00:24:44	2026-07-01 00:24:01	2026-07-01 00:24:44
019f1b0e-2ae4-706a-984c-da7547272e3d	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	15980.00	15980.00	\N	2026-07-01 00:24:48	2026-07-01 00:22:21	2026-07-01 00:24:48
019f25e4-bd7a-700e-a8f7-42f9e0ab9433	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	4500.00	4500.00	🚨 ENVIAR A: MESA 1 (FUSIONADAS)	2026-07-03 02:54:02	2026-07-03 02:52:55	2026-07-03 02:54:02
019f1b1d-6e71-707a-90b7-0d268d84ed49	99999999-9999-9999-9999-999999999902	efd7c32b-459a-4a2b-a7d5-4e55bb5e9cf2	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	28480.00	28480.00	🚨 PEDIDO PARA MESAS 2 (FUSIONADAS)	2026-07-01 00:41:20	2026-07-01 00:39:01	2026-07-01 00:41:20
019f25e6-e83b-7352-80af-b8fcb2dc5b42	99999999-9999-9999-9999-999999999902	62f3b731-0463-484f-b32c-6899d8c89e23	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	7000.00	7000.00	🚨 ENVIAR A: MESA 2 (FUSIONADAS)	2026-07-03 02:55:37	2026-07-03 02:55:17	2026-07-03 02:55:37
019f1b26-1cfe-7256-9fe1-ffa5cf620df0	99999999-9999-9999-9999-999999999902	18f651c1-5286-4140-aa31-f19f2e054152	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	8990.00	8990.00	🚨 ENVIAR A: MESA 2 (FUSIONADAS)	2026-07-01 01:16:44	2026-07-01 00:48:30	2026-07-01 01:16:44
019f25ec-6efb-7076-9215-bb84e502b181	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	4500.00	4500.00	🚨 ENVIAR A: MESA 1 (FUSIONADAS)	2026-07-03 03:02:03	2026-07-03 03:01:19	2026-07-03 03:02:03
019f1b51-83ac-7194-addf-4ac7b869e063	99999999-9999-9999-9999-999999999902	eb9b50a5-250a-4d1e-b650-34d5e3075fa2	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	14400.00	14400.00	🚨 ENVIAR A: MESA 2 (FUSIONADAS)	2026-07-01 01:36:47	2026-07-01 01:35:54	2026-07-01 01:36:47
019f1b51-0eea-71b2-8c15-0b9815dc1ae8	99999999-9999-9999-9999-999999999901	eb9b50a5-250a-4d1e-b650-34d5e3075fa2	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	8990.00	8990.00	🚨 ENVIAR A: MESA 1 (FUSIONADAS)	2026-07-01 01:36:56	2026-07-01 01:35:24	2026-07-01 01:36:56
019f1b72-728e-7224-af79-de04a3ccf63f	72de5fc1-3fd0-43e7-96b9-48a97d849a26	\N	a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	paid	8990.00	8990.00	🚨 ENVIAR A: MESA 7 (FUSIONADAS)	2026-07-01 02:12:34	2026-07-01 02:11:53	2026-07-01 02:12:34
019f25fe-1a65-7229-aefe-adbc2c6466da	99999999-9999-9999-9999-999999999903	d19b1998-ad50-4840-b971-0927981623cc	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	8990.00	8990.00	🚨 ENVIAR A: MESA 3 (FUSIONADAS)	2026-07-03 03:27:39	2026-07-03 03:20:37	2026-07-03 03:27:39
019f205e-5351-7070-b7f7-4451b86057bd	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	8990.00	8990.00	🚨 ENVIAR A: MESA 1 (FUSIONADAS)	2026-07-02 01:08:56	2026-07-02 01:08:00	2026-07-02 01:08:56
019f25fd-8e43-7028-868f-a76d5f6675a9	99999999-9999-9999-9999-999999999902	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	11000.00	11000.00	🚨 ENVIAR A: MESA 2 (FUSIONADAS)	2026-07-03 03:27:50	2026-07-03 03:20:01	2026-07-03 03:27:50
019f2041-4928-7190-aed4-75c75b8407f3	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	17980.00	17980.00	🚨 ENVIAR A: MESA 1 (FUSIONADAS)	2026-07-02 00:37:36	2026-07-02 00:36:17	2026-07-02 00:37:36
019f260b-f662-7338-bcc6-55f85690b10c	99999999-9999-9999-9999-999999999902	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	15980.00	15980.00	🚨 ENVIAR A: MESA 2 (FUSIONADAS)	2026-07-03 03:51:16	2026-07-03 03:35:46	2026-07-03 03:51:16
019f261e-98d9-73b7-b2a5-74f3265c7fd6	99999999-9999-9999-9999-999999999903	2597aad0-c358-4c07-b10f-9ec3a45440b0	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	15980.00	15980.00	🚨 ENVIAR A: MESA 3 (FUSIONADAS)	2026-07-03 03:56:31	2026-07-03 03:56:07	2026-07-03 03:56:31
019f2672-3f47-7113-83ad-76119bf0a343	99999999-9999-9999-9999-999999999905	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	4500.00	4500.00	🚨 ENVIAR A: MESA 5 (FUSIONADAS)	2026-07-03 05:28:12	2026-07-03 05:27:29	2026-07-03 05:28:12
019f2045-6bb3-72e3-bcb6-e44294cf9981	99999999-9999-9999-9999-999999999903	c966b347-dd6c-469d-bb06-f034cc88b9ee	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	13490.00	13490.00	🚨 ENVIAR A: MESA 3 (FUSIONADAS)	2026-07-02 00:42:15	2026-07-02 00:40:48	2026-07-02 00:42:15
019f2043-304d-7365-b88a-7814a04eac8e	99999999-9999-9999-9999-999999999902	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	11400.00	11400.00	🚨 ENVIAR A: MESA 2 (FUSIONADAS)	2026-07-02 00:42:34	2026-07-02 00:38:22	2026-07-02 00:42:34
019f2621-eb60-7090-9803-ea9d6c66573d	99999999-9999-9999-9999-999999999904	64684b61-e9fe-4f88-901f-037af532df3a	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	17980.00	17980.00	🚨 ENVIAR A: MESA 4 (FUSIONADAS)	2026-07-03 04:00:07	2026-07-03 03:59:44	2026-07-03 04:00:07
019f2084-3d56-70b7-8c3a-d3ed5502ea63	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	26970.00	26970.00	🚨 ENVIAR A: MESA 1 (FUSIONADAS)	2026-07-02 01:50:15	2026-07-02 01:49:25	2026-07-02 01:50:15
019f25c4-36b8-7052-8c7f-7a66b382c38e	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	15980.00	15980.00	🚨 ENVIAR A: MESA 1 (FUSIONADAS)	2026-07-03 02:17:47	2026-07-03 02:17:23	2026-07-03 02:17:47
019f2563-5fb0-7117-8fc7-6f4a55eaf8ae	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	17980.00	17980.00	🚨 ENVIAR A: MESA 1 (FUSIONADAS)	2026-07-03 00:32:30	2026-07-03 00:31:37	2026-07-03 00:32:30
019f2636-39cc-7306-b857-15481ba3c38a	72de5fc1-3fd0-43e7-96b9-48a97d849a26	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	8990.00	8990.00	🚨 ENVIAR A: MESA 7 (FUSIONADAS)	2026-07-03 04:22:28	2026-07-03 04:21:55	2026-07-03 04:22:28
019f2634-8c37-7351-839c-eda5d40b83cb	99999999-9999-9999-9999-999999999901	ea098109-2897-4982-806a-4961f5356d6f	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	15980.00	15980.00	🚨 ENVIAR A: MESA 1 (FUSIONADAS)	2026-07-03 04:22:40	2026-07-03 04:20:05	2026-07-03 04:22:40
019f2637-f133-7394-b616-17ae37d282f4	99999999-9999-9999-9999-999999999902	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	8990.00	8990.00	🚨 ENVIAR A: MESA 2 (FUSIONADAS)	2026-07-03 04:24:31	2026-07-03 04:23:48	2026-07-03 04:24:31
019f2565-78b5-7319-978b-76459f751e93	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	17980.00	17980.00	🚨 ENVIAR A: MESA 1 (FUSIONADAS)	2026-07-03 00:34:19	2026-07-03 00:33:54	2026-07-03 00:34:19
019f2649-49a0-70d0-b73b-32df7f5cca95	99999999-9999-9999-9999-999999999902	b4aedfee-6c89-40c4-90bd-54a066b61675	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	13490.00	13490.00	🚨 ENVIAR A: MESA 2 (FUSIONADAS)	2026-07-03 04:44:03	2026-07-03 04:42:45	2026-07-03 04:44:03
019f256a-7af7-73ba-9c43-78e5debc9328	99999999-9999-9999-9999-999999999902	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	17980.00	17980.00	🚨 ENVIAR A: MESA 2 (FUSIONADAS)	2026-07-03 00:39:45	2026-07-03 00:39:23	2026-07-03 00:39:45
019f2594-a04a-734a-8c5c-a7ef42e51720	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	15980.00	15980.00	🚨 ENVIAR A: MESA 1 (FUSIONADAS)	2026-07-03 01:25:52	2026-07-03 01:25:25	2026-07-03 01:25:52
019f264d-533b-7333-b759-b3e44a8a9c71	99999999-9999-9999-9999-999999999902	d942d8c4-cd5b-4a79-8ca2-6fb04f539444	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	17980.00	17980.00	🚨 ENVIAR A: MESA 2 (FUSIONADAS)	2026-07-03 04:47:58	2026-07-03 04:47:09	2026-07-03 04:47:58
019f264e-76d5-721b-a0af-832996cc0700	10d40381-11f9-49bf-ae1e-1b48cf8b3568	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	8990.00	8990.00	🚨 ENVIAR A: MESA 8 (FUSIONADAS)	2026-07-03 04:49:38	2026-07-03 04:48:24	2026-07-03 04:49:38
019f25a3-3e73-7309-bd70-dad292814a2b	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	17980.00	17980.00	🚨 ENVIAR A: MESA 1 (FUSIONADAS)	2026-07-03 01:41:43	2026-07-03 01:41:23	2026-07-03 01:41:43
019f25cd-348d-708b-b5e9-2bdc433fbdbe	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	8990.00	8990.00	🚨 ENVIAR A: MESA 1 (FUSIONADAS)	2026-07-03 02:27:35	2026-07-03 02:27:13	2026-07-03 02:27:35
019f266d-246e-711e-b8e9-3a3ebefc202c	99999999-9999-9999-9999-999999999901	4ec06441-d514-4724-83ea-0866c261ad28	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	17980.00	17980.00	🚨 ENVIAR A: MESA 1 (FUSIONADAS)	2026-07-03 05:22:27	2026-07-03 05:21:54	2026-07-03 05:22:27
019f2aaf-5a3a-708f-bd75-5bcdbc5c9e67	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	17980.00	17980.00	🚨 ENVIAR A: MESA 1 (FUSIONADAS)	2026-07-04 01:13:04	2026-07-04 01:12:42	2026-07-04 01:13:04
019f2afa-32ae-7175-abdf-f03f856c0bf8	99999999-9999-9999-9999-999999999902	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	17980.00	17980.00	🚨 ENVIAR A: MESA 2 (FUSIONADAS)	2026-07-04 02:39:51	2026-07-04 02:34:27	2026-07-04 02:39:51
019f2ac2-934a-7361-8318-15c7a63eea07	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	19500.00	19500.00	🚨 ENVIAR A: MESA 1 (FUSIONADAS)	2026-07-04 01:55:21	2026-07-04 01:33:42	2026-07-04 01:55:21
019f2aee-ea90-70c7-af42-78b6a0238780	99999999-9999-9999-9999-999999999902	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	8990.00	8990.00	🚨 ENVIAR A: MESA 2 (FUSIONADAS)	2026-07-04 02:34:01	2026-07-04 02:22:08	2026-07-04 02:34:01
019f2afd-eb15-7202-bdde-43d941c82d4f	99999999-9999-9999-9999-999999999903	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	8990.00	8990.00	🚨 ENVIAR A: MESA 3 (FUSIONADAS)	2026-07-04 02:39:42	2026-07-04 02:38:31	2026-07-04 02:39:42
019f2e1a-7dd1-717c-bc8d-8ea3085c20a7	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	17980.00	17980.00	🚨 ENVIAR A: MESA 1 (FUSIONADAS)	2026-07-04 17:09:03	2026-07-04 17:08:35	2026-07-04 17:09:03
019f2e72-7aa5-7363-ac24-2b9c3f1eeb13	99999999-9999-9999-9999-999999999901	\N	9689b868-bc61-41b3-aa24-59fcd72a9cf7	paid	17980.00	17980.00	🚨 ENVIAR A: MESA 1 (FUSIONADAS)	2026-07-04 18:45:04	2026-07-04 18:44:42	2026-07-04 18:45:04
\.


--
-- Data for Name: password_reset_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.password_reset_tokens (email, token, created_at) FROM stdin;
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (id, name, description, price, category_id, image_url, is_available, preparation_time, created_at, updated_at) FROM stdin;
aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa	Hamburguesa Clásica Cheddar	Jugosa hamburguesa de 150g, cheddar, lechuga y tomate.	9500.00	d4e5f6a7-b8c9-0d1e-2f3a-4b5c6d7e8f9a	\N	t	12	2026-06-11 00:11:02.545541	2026-06-11 00:11:02.545541
bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb	Papas Fritas Rústicas Grandes	Papas fritas caseras sazonadas con sal de mar.	3500.00	e5f6a7b8-c9d0-1e2f-3a4b-5c6d7e8f9a0b	\N	t	8	2026-06-11 00:11:02.545541	2026-06-11 00:11:02.545541
cccccccc-cccc-cccc-cccc-cccccccccccc	Ensalada César con Aderezo	Fresca lechuga, crutones y queso parmesano.	6000.00	a7b8c9d0-e1f2-3a4b-5c6d-7e8f9a0b1c2d	\N	t	6	2026-06-11 00:11:02.545541	2026-06-11 00:11:02.545541
ffffffff-ffff-ffff-ffff-ffffffffffff	Completo Italiano Gigante	Tomate, palta y mayo casera.	4500.00	d4e5f6a7-b8c9-0d1e-2f3a-4b5c6d7e8f9a	\N	t	5	2026-06-11 00:11:02.545541	2026-06-11 00:11:02.545541
019ec50d-437a-701e-a2e4-9462aa74af35	Pizza	Pizza clasica italiana	5990.00	d4e5f6a7-b8c9-0d1e-2f3a-4b5c6d7e8f9a	\N	t	0	2026-06-14 07:34:01	2026-06-14 07:34:01
019ec510-7957-732b-b38e-61770100acf9	Completo Hass	Completo con churrasco	4500.00	d4e5f6a7-b8c9-0d1e-2f3a-4b5c6d7e8f9a	\N	t	0	2026-06-14 07:37:31	2026-06-14 07:37:31
019ec518-8892-70eb-a4cf-5b5cea7cd9d2	Pizza Pepperoni	Pizza doble pepperoni 	5990.00	d4e5f6a7-b8c9-0d1e-2f3a-4b5c6d7e8f9a	\N	t	0	2026-06-14 07:46:19	2026-06-14 07:46:19
019ec51e-c3b4-70d9-b09e-42a4c91b8488	Hamburguesa La Chilena	Clasica Hamburguesa Chilena	4900.00	d4e5f6a7-b8c9-0d1e-2f3a-4b5c6d7e8f9a	\N	t	0	2026-06-14 07:53:08	2026-06-14 07:53:08
b8bb59ae-3700-450d-8e85-47860e4edb0a	Arroz con bistec	Rico Arroz con bistec casero	8990.00	99999999-9999-9999-9999-999999999999	\N	t	0	2026-06-15 06:39:40.491162	2026-06-15 06:39:40.491162
d0e77588-09b8-4f1e-aa04-2e2db557ef9c	Puré picante con chuleta	Puré picante con merquén y chuleta jugosa	8990.00	99999999-9999-9999-9999-999999999999	\N	t	0	2026-06-15 06:41:56.166283	2026-06-15 06:41:56.166283
d0247e4c-5a8d-436f-8fd8-95053be24bd4	Pollo a la plancha	Pollo hecho en plancha 	5990.00	99999999-9999-9999-9999-999999999999	\N	t	0	2026-06-15 06:43:00.845201	2026-06-15 06:43:00.845201
77fffb74-875a-460e-9407-5bac29425b95	Pollo entero a las brasas	Pollo jugoso hecho a las brasas	7990.00	99999999-9999-9999-9999-999999999999	\N	t	0	2026-06-15 06:44:01.923289	2026-06-15 06:44:01.923289
7d11b5ae-9b79-4008-b944-d77e5f9473f9	Cerdo al jugo	Buen cerdo al jugo 	6990.00	99999999-9999-9999-9999-999999999999	\N	t	0	2026-06-15 06:45:14.468713	2026-06-15 06:45:14.468713
dddddddd-dddd-dddd-dddd-dddddddddddd	Coca-Cola	Lata refrescante de Coca-Cola original.	2000.00	f6a7b8c9-d0e1-2f3a-4b5c-6d7e8f9a0b1c	\N	t	2	2026-06-11 00:11:02.545541	2026-06-11 00:11:02.545541
\.


--
-- Data for Name: recipe_ingredients; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.recipe_ingredients (id, product_id, ingredient_id, quantity, unit, created_at, updated_at) FROM stdin;
7f9bc82e-c563-4423-9c07-73a3c3250454	aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa	11111111-1111-1111-1111-111111111111	1.000	unidades	2026-06-11 00:11:02.545541	2026-06-11 00:11:02.545541
a05b31a3-2e6a-491f-b087-ea806e429a2a	aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa	22222222-2222-2222-2222-222222222222	0.150	kg	2026-06-11 00:11:02.545541	2026-06-11 00:11:02.545541
05d7b44a-cecc-44c7-ab0d-3db23eabc543	aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa	33333333-3333-3333-3333-333333333333	2.000	unidades	2026-06-11 00:11:02.545541	2026-06-11 00:11:02.545541
a5d9d3e1-f6f2-49b2-82d0-df0c7f5d1b1e	aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa	55555555-5555-5555-5555-555555555555	0.020	kg	2026-06-11 00:11:02.545541	2026-06-11 00:11:02.545541
260714a1-adc3-4cfb-aede-dc81574b2dff	aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa	66666666-6666-6666-6666-666666666666	0.040	kg	2026-06-11 00:11:02.545541	2026-06-11 00:11:02.545541
d06a93c2-345d-4dee-8432-f3e773adc1ba	bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb	44444444-4444-4444-4444-444444444444	0.300	kg	2026-06-11 00:11:02.545541	2026-06-11 00:11:02.545541
86f260ae-c1f4-424b-b887-537f149e68c6	cccccccc-cccc-cccc-cccc-cccccccccccc	55555555-5555-5555-5555-555555555555	0.150	kg	2026-06-11 00:11:02.545541	2026-06-11 00:11:02.545541
da93e58e-61eb-47e0-96d9-c12e12e048c8	ffffffff-ffff-ffff-ffff-ffffffffffff	fa11a222-2222-2222-2222-222222222222	1.000	unidades	2026-06-11 00:11:02.545541	2026-06-11 00:11:02.545541
c12be33f-056d-4555-be88-5d157a8d47ed	ffffffff-ffff-ffff-ffff-ffffffffffff	fa11a111-1111-1111-1111-111111111111	0.080	kg	2026-06-11 00:11:02.545541	2026-06-11 00:11:02.545541
019ec4fe-ad71-70fb-b5bf-64aa5b88625e	dddddddd-dddd-dddd-dddd-dddddddddddd	77777777-7777-7777-7777-777777777777	1.000	unidades	2026-06-14 07:18:05	2026-06-14 07:18:05
3b0ed37f-6d8b-4938-879d-45e775c1b8eb	019ec510-7957-732b-b38e-61770100acf9	22222222-2222-2222-2222-222222222222	1.000	kg	2026-06-14 07:37:38	2026-06-14 07:37:38
35374225-18fd-401b-bbca-e709078ab9e1	019ec510-7957-732b-b38e-61770100acf9	019ec4f2-590c-7139-9e8d-f25bcfc20568	1.000	kg	2026-06-14 07:37:38	2026-06-14 07:37:38
329f8f1e-e972-47a5-8eb7-24ff2a405981	019ec510-7957-732b-b38e-61770100acf9	fa11a222-2222-2222-2222-222222222222	1.000	unidades	2026-06-14 07:37:38	2026-06-14 07:37:38
e5ad5d90-07fe-4aad-ba05-298e2692ebea	019ec510-7957-732b-b38e-61770100acf9	66666666-6666-6666-6666-666666666666	1.000	kg	2026-06-14 07:37:38	2026-06-14 07:37:38
0e7d3c99-2e75-499c-b1db-e917f0c360f0	019ec518-8892-70eb-a4cf-5b5cea7cd9d2	019ec506-c324-7141-9533-0d7c5a42f6d0	1.000	unidades	2026-06-14 07:46:29	2026-06-14 07:46:29
9147bd8d-f4ab-471d-9e9e-2371549ad28a	019ec518-8892-70eb-a4cf-5b5cea7cd9d2	019ec505-ee5b-7105-aa8e-e359ca694f76	2.000	kg	2026-06-14 07:46:29	2026-06-14 07:46:29
67db4f8a-b6e4-4af8-b93d-9d1e607c28e5	019ec51e-c3b4-70d9-b09e-42a4c91b8488	22222222-2222-2222-2222-222222222222	2.000	kg	2026-06-14 07:53:17	2026-06-14 07:53:17
586fe466-95c3-448b-9023-c18f05211cb8	019ec51e-c3b4-70d9-b09e-42a4c91b8488	33333333-3333-3333-3333-333333333333	1.000	unidades	2026-06-14 07:53:17	2026-06-14 07:53:17
c060808c-8884-425e-8baf-ab891a1dc9b1	019ec51e-c3b4-70d9-b09e-42a4c91b8488	55555555-5555-5555-5555-555555555555	1.000	kg	2026-06-14 07:53:17	2026-06-14 07:53:17
d110fb77-0112-4baa-9f2b-dbc093321873	019ec51e-c3b4-70d9-b09e-42a4c91b8488	fa11a111-1111-1111-1111-111111111111	1.000	kg	2026-06-14 07:53:17	2026-06-14 07:53:17
05ebcadd-d7c7-4f42-8a00-44174b1b7037	019ec51e-c3b4-70d9-b09e-42a4c91b8488	11111111-1111-1111-1111-111111111111	1.000	unidades	2026-06-14 07:53:17	2026-06-14 07:53:17
f9ca61f0-177b-4e57-afc5-9b8a475f2d37	019ec51e-c3b4-70d9-b09e-42a4c91b8488	66666666-6666-6666-6666-666666666666	1.000	kg	2026-06-14 07:53:17	2026-06-14 07:53:17
019ecc74-4ce6-7233-a3e8-373bb74be1b2	d0247e4c-5a8d-436f-8fd8-95053be24bd4	019eca0e-5588-73b9-8c80-c525ebb30f14	1.000	unidades	2026-06-15 18:03:54	2026-06-15 18:03:54
019ecc75-1d49-723c-bd16-24e485c5f7f3	77fffb74-875a-460e-9407-5bac29425b95	019eca0e-5588-73b9-8c80-c525ebb30f14	1.000	unidades	2026-06-15 18:04:47	2026-06-15 18:04:47
019ecc75-ba16-7091-bec8-2ecc9112d2f8	d0e77588-09b8-4f1e-aa04-2e2db557ef9c	019eca58-630a-70ca-922d-f30fa31fd52e	1.000	unidades	2026-06-15 18:05:27	2026-06-15 18:05:27
019ecc75-c7d6-71d8-806c-7642c6a04832	d0e77588-09b8-4f1e-aa04-2e2db557ef9c	019eca57-ca5a-71f5-a2cf-e015d571452c	1.000	kg	2026-06-15 18:05:31	2026-06-15 18:05:31
019ecc76-bbed-704a-b966-e1ed0f269718	7d11b5ae-9b79-4008-b944-d77e5f9473f9	019eca58-fb1a-72cc-86bf-a78adee7fe0d	1.000	kg	2026-06-15 18:06:33	2026-06-15 18:06:33
019ecc85-aea8-717c-8c56-6f653481db71	019ec50d-437a-701e-a2e4-9462aa74af35	019eca5a-931c-71e1-aef8-1402c981b8e5	2.000	kg	2026-06-15 18:22:53	2026-06-15 18:22:53
019ecc85-bc5f-7168-be66-ae74e3fe6bc6	019ec50d-437a-701e-a2e4-9462aa74af35	22222222-2222-2222-2222-222222222222	1.000	kg	2026-06-15 18:22:57	2026-06-15 18:22:57
019ecc85-ca27-7284-b01f-23050178a169	019ec50d-437a-701e-a2e4-9462aa74af35	019eca58-fb1a-72cc-86bf-a78adee7fe0d	1.000	kg	2026-06-15 18:23:00	2026-06-15 18:23:00
019ecc85-d7f8-7213-88f9-f8457001f5a6	019ec50d-437a-701e-a2e4-9462aa74af35	33333333-3333-3333-3333-333333333333	2.000	unidades	2026-06-15 18:23:04	2026-06-15 18:23:04
019ecc85-e5c7-7358-9659-fb5880610bbb	019ec50d-437a-701e-a2e4-9462aa74af35	019ec506-c324-7141-9533-0d7c5a42f6d0	1.000	unidades	2026-06-15 18:23:07	2026-06-15 18:23:07
019ecc85-f396-73a2-8590-261f13630fd5	019ec50d-437a-701e-a2e4-9462aa74af35	019ec505-ee5b-7105-aa8e-e359ca694f76	2.000	kg	2026-06-15 18:23:11	2026-06-15 18:23:11
019ecc86-016d-71aa-be00-a7dd1a38102f	019ec50d-437a-701e-a2e4-9462aa74af35	66666666-6666-6666-6666-666666666666	2.000	kg	2026-06-15 18:23:14	2026-06-15 18:23:14
99580455-700f-4c88-b93a-df8a7d7ef031	019ec518-8892-70eb-a4cf-5b5cea7cd9d2	66666666-6666-6666-6666-666666666666	2.000	kg	2026-06-14 07:46:29	2026-06-15 18:25:00
89e52447-f582-49bf-8899-a351601748dd	b8bb59ae-3700-450d-8e85-47860e4edb0a	019eca59-9f0a-7320-8b4c-047faf052db7	1.000	kg	2026-07-04 16:53:39.935098	2026-07-04 16:53:39.935098
c4a00d3c-3651-4858-bafb-58e15d09f03d	b8bb59ae-3700-450d-8e85-47860e4edb0a	019eca5a-931c-71e1-aef8-1402c981b8e5	1.000	kg	2026-07-04 16:53:39.935098	2026-07-04 16:53:39.935098
\.


--
-- Data for Name: restaurant_tables; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.restaurant_tables (id, table_number, capacity, status, position_x, position_y, created_at, updated_at) FROM stdin;
99999999-9999-9999-9999-999999999905	5	4	available	460	120	2026-06-11 00:11:02.545541	2026-07-03 05:28:13
99999999-9999-9999-9999-999999999903	3	2	available	280	120	2026-06-11 00:11:02.545541	2026-07-04 02:39:42
99999999-9999-9999-9999-999999999902	2	4	available	100	240	2026-06-11 00:11:02.545541	2026-07-04 02:39:52
99999999-9999-9999-9999-999999999901	1	4	available	100	120	2026-06-11 00:11:02.545541	2026-07-04 18:45:04
72de5fc1-3fd0-43e7-96b9-48a97d849a26	7	4	available	0	0	2026-06-14 21:22:10	2026-07-03 04:44:03
99999999-9999-9999-9999-999999999906	6	2	available	460	240	2026-06-11 00:11:02.545541	2026-06-30 23:15:43
fc687ae9-d319-4a5f-8a10-c4172da45cc3	9	4	available	0	0	2026-07-01 00:26:07	2026-07-03 04:00:08
99999999-9999-9999-9999-999999999904	4	6	available	280	240	2026-06-11 00:11:02.545541	2026-07-03 04:00:08
10d40381-11f9-49bf-ae1e-1b48cf8b3568	8	4	available	0	0	2026-06-14 22:10:07	2026-07-03 04:49:39
036a09b8-5838-4c35-9ec0-0db8bd588fbf	10	4	available	0	0	2026-07-03 04:50:08	2026-07-03 04:50:08
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sessions (id, user_id, ip_address, user_agent, payload, last_activity) FROM stdin;
EZTQnFVaym0i0AzZ3mldEeoSKB32Kk9BAVXmOHTd	\N	127.0.0.1	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.122.1 Chrome/142.0.7444.265 Electron/39.8.8 Safari/537.36	eyJfdG9rZW4iOiJQYWU4YTdxTVcwUm9DNkZlaWZCVVFXWlU2TzJqSDNXbU9ZaHMyNXlRIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19	1780181628
iKVrpvIZqFOQKa5KS7aD1rn81SvJp7QvlUwZimFh	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36	eyJfdG9rZW4iOiJVeEtYNTVTN2N2cXU0RWk5clRjYTJuMndjNTdqM1RnUmE0VWlYaWROIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19	1780903578
5jCZs0QLc1Jwpp5gGSV2wRg8jxTGKzyKnpFmsHN2	\N	127.0.0.1	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36	eyJfdG9rZW4iOiIzV1paeU9ZTkRTVjdoWmxnS01tZkYxMU9Uc3VHRUpPanZVbzdia3VIIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19	1781143252
\.


--
-- Data for Name: table_groups; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.table_groups (id, session_id, table_id, is_main, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, username, password, name, role, is_active, station, remember_token, created_at, updated_at) FROM stdin;
a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d	admin	$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	Administrador Principal	admin	t	Oficina	\N	2026-06-11 00:11:02.545541	2026-06-11 00:11:02.545541
b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e	waiter1	$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	Roberto Mesero	waiter	t	Salón Principal	\N	2026-06-11 00:11:02.545541	2026-06-11 00:11:02.545541
c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f	chef1	$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	Chef Gustavo	chef	t	Plancha Caliente	\N	2026-06-11 00:11:02.545541	2026-06-11 00:11:02.545541
9689b868-bc61-41b3-aa24-59fcd72a9cf7	maykol	$2y$12$eZ2QQkI3JKpPPG16r9DzcuO50tJ4T3k8qHU5w.MacQVbQrgnTmklu	Maykol	admin	t	\N	\N	2026-06-11 23:25:30	2026-06-11 23:25:30
019ec7a5-4bfa-7386-9aaa-9a43908f787d	JR_Admin	$2y$12$dN9v28NleA/7OqNs1QQhUe2c2P4P8qMRxr03.iRT9EOuhagwD1N4e	Joaquín Reyes Gallegos	admin	t	Admin	\N	2026-06-14 19:39:19	2026-06-14 19:39:19
fb9ec1ea-d9a2-4a2a-bcee-25d841a545c6	pedrito	$2y$12$TT3PrEerxtDlENaBm2KG8.kzdHYcFLD1im28hoCqA0ZXPKYnVKR9W	Pedro Antonio Silva	waiter	t	\N	\N	2026-06-19 23:52:53.887266	2026-06-19 23:52:53.887266
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: realtime; Owner: supabase_admin
--

COPY realtime.schema_migrations (version, inserted_at) FROM stdin;
20211116024918	2026-05-15 18:50:33
20211116045059	2026-05-15 18:50:33
20211116050929	2026-05-15 18:50:33
20211116051442	2026-05-15 18:50:34
20211116212300	2026-05-15 18:50:34
20211116213355	2026-05-15 18:50:34
20211116213934	2026-05-15 18:50:34
20211116214523	2026-05-15 18:50:35
20211122062447	2026-05-15 18:50:36
20211124070109	2026-05-15 18:50:36
20211202204204	2026-05-15 18:50:36
20211202204605	2026-05-15 18:50:37
20211210212804	2026-05-15 18:50:38
20211228014915	2026-05-15 18:50:39
20220107221237	2026-05-15 18:50:39
20220228202821	2026-05-15 18:50:39
20220312004840	2026-05-15 18:50:39
20220603231003	2026-05-15 18:50:40
20220603232444	2026-05-15 18:50:40
20220615214548	2026-05-15 18:50:40
20220712093339	2026-05-15 18:50:41
20220908172859	2026-05-15 18:50:41
20220916233421	2026-05-15 18:50:41
20230119133233	2026-05-15 18:50:41
20230128025114	2026-05-15 18:50:41
20230128025212	2026-05-15 18:50:42
20230227211149	2026-05-15 18:50:42
20230228184745	2026-05-15 18:50:42
20230308225145	2026-05-15 18:50:42
20230328144023	2026-05-15 18:50:42
20231018144023	2026-05-15 18:50:43
20231204144023	2026-05-15 18:50:43
20231204144024	2026-05-15 18:50:43
20231204144025	2026-05-15 18:50:43
20240108234812	2026-05-15 18:50:43
20240109165339	2026-05-15 18:50:44
20240227174441	2026-05-15 18:50:44
20240311171622	2026-05-15 18:50:44
20240321100241	2026-05-15 18:50:45
20240401105812	2026-05-15 18:50:45
20240418121054	2026-05-15 18:50:45
20240523004032	2026-05-15 18:50:46
20240618124746	2026-05-15 18:50:46
20240801235015	2026-05-15 18:50:47
20240805133720	2026-05-15 18:50:47
20240827160934	2026-05-15 18:50:47
20240919163303	2026-05-15 18:50:47
20240919163305	2026-05-15 18:50:47
20241019105805	2026-05-15 18:50:48
20241030150047	2026-05-15 18:50:48
20241108114728	2026-05-15 18:50:49
20241121104152	2026-05-15 18:50:49
20241130184212	2026-05-15 18:50:49
20241220035512	2026-05-15 18:50:49
20241220123912	2026-05-15 18:50:49
20241224161212	2026-05-15 18:50:50
20250107150512	2026-05-15 18:50:50
20250110162412	2026-05-15 18:50:50
20250123174212	2026-05-15 18:50:50
20250128220012	2026-05-15 18:50:50
20250506224012	2026-05-15 18:50:50
20250523164012	2026-05-15 18:50:51
20250714121412	2026-05-15 18:50:51
20250905041441	2026-05-15 18:50:51
20251103001201	2026-05-15 18:50:51
20251120212548	2026-05-15 18:50:51
20251120215549	2026-05-15 18:50:52
20260218120000	2026-05-15 18:50:52
20260326120000	2026-05-15 18:50:52
20260514120000	2026-06-03 23:36:11
20260527120000	2026-06-03 23:36:12
20260528120000	2026-06-03 23:36:12
20260603120000	2026-06-03 23:36:12
20260605120000	2026-06-19 04:24:48
20260606110000	2026-06-19 04:24:49
20260616120000	2026-06-28 21:20:14
20260624120000	2026-06-28 21:20:14
20260626120000	2026-07-03 02:36:04
\.


--
-- Data for Name: subscription; Type: TABLE DATA; Schema: realtime; Owner: supabase_admin
--

COPY realtime.subscription (id, subscription_id, entity, filters, claims, created_at, action_filter, selected_columns) FROM stdin;
\.


--
-- Data for Name: buckets; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.buckets (id, name, owner, created_at, updated_at, public, avif_autodetection, file_size_limit, allowed_mime_types, owner_id, type) FROM stdin;
\.


--
-- Data for Name: buckets_analytics; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.buckets_analytics (name, type, format, created_at, updated_at, id, deleted_at) FROM stdin;
\.


--
-- Data for Name: buckets_vectors; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.buckets_vectors (id, type, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.migrations (id, name, hash, executed_at) FROM stdin;
0	create-migrations-table	e18db593bcde2aca2a408c4d1100f6abba2195df	2026-05-15 16:06:38.032459
1	initialmigration	6ab16121fbaa08bbd11b712d05f358f9b555d777	2026-05-15 16:06:38.077692
2	storage-schema	f6a1fa2c93cbcd16d4e487b362e45fca157a8dbd	2026-05-15 16:06:38.080448
3	pathtoken-column	2cb1b0004b817b29d5b0a971af16bafeede4b70d	2026-05-15 16:06:38.100772
4	add-migrations-rls	427c5b63fe1c5937495d9c635c263ee7a5905058	2026-05-15 16:06:38.111089
5	add-size-functions	79e081a1455b63666c1294a440f8ad4b1e6a7f84	2026-05-15 16:06:38.113858
6	change-column-name-in-get-size	ded78e2f1b5d7e616117897e6443a925965b30d2	2026-05-15 16:06:38.11701
7	add-rls-to-buckets	e7e7f86adbc51049f341dfe8d30256c1abca17aa	2026-05-15 16:06:38.120096
8	add-public-to-buckets	fd670db39ed65f9d08b01db09d6202503ca2bab3	2026-05-15 16:06:38.122809
9	fix-search-function	af597a1b590c70519b464a4ab3be54490712796b	2026-05-15 16:06:38.12561
10	search-files-search-function	b595f05e92f7e91211af1bbfe9c6a13bb3391e16	2026-05-15 16:06:38.128337
11	add-trigger-to-auto-update-updated_at-column	7425bdb14366d1739fa8a18c83100636d74dcaa2	2026-05-15 16:06:38.131285
12	add-automatic-avif-detection-flag	8e92e1266eb29518b6a4c5313ab8f29dd0d08df9	2026-05-15 16:06:38.134453
13	add-bucket-custom-limits	cce962054138135cd9a8c4bcd531598684b25e7d	2026-05-15 16:06:38.137307
14	use-bytes-for-max-size	941c41b346f9802b411f06f30e972ad4744dad27	2026-05-15 16:06:38.140224
15	add-can-insert-object-function	934146bc38ead475f4ef4b555c524ee5d66799e5	2026-05-15 16:06:38.16231
16	add-version	76debf38d3fd07dcfc747ca49096457d95b1221b	2026-05-15 16:06:38.165179
17	drop-owner-foreign-key	f1cbb288f1b7a4c1eb8c38504b80ae2a0153d101	2026-05-15 16:06:38.167951
18	add_owner_id_column_deprecate_owner	e7a511b379110b08e2f214be852c35414749fe66	2026-05-15 16:06:38.170747
19	alter-default-value-objects-id	02e5e22a78626187e00d173dc45f58fa66a4f043	2026-05-15 16:06:38.17492
20	list-objects-with-delimiter	cd694ae708e51ba82bf012bba00caf4f3b6393b7	2026-05-15 16:06:38.177704
21	s3-multipart-uploads	8c804d4a566c40cd1e4cc5b3725a664a9303657f	2026-05-15 16:06:38.183242
22	s3-multipart-uploads-big-ints	9737dc258d2397953c9953d9b86920b8be0cdb73	2026-05-15 16:06:38.194486
23	optimize-search-function	9d7e604cddc4b56a5422dc68c9313f4a1b6f132c	2026-05-15 16:06:38.202029
24	operation-function	8312e37c2bf9e76bbe841aa5fda889206d2bf8aa	2026-05-15 16:06:38.205139
25	custom-metadata	d974c6057c3db1c1f847afa0e291e6165693b990	2026-05-15 16:06:38.207886
26	objects-prefixes	215cabcb7f78121892a5a2037a09fedf9a1ae322	2026-05-15 16:06:38.211096
27	search-v2	859ba38092ac96eb3964d83bf53ccc0b141663a6	2026-05-15 16:06:38.213585
28	object-bucket-name-sorting	c73a2b5b5d4041e39705814fd3a1b95502d38ce4	2026-05-15 16:06:38.215975
29	create-prefixes	ad2c1207f76703d11a9f9007f821620017a66c21	2026-05-15 16:06:38.218439
30	update-object-levels	2be814ff05c8252fdfdc7cfb4b7f5c7e17f0bed6	2026-05-15 16:06:38.220995
31	objects-level-index	b40367c14c3440ec75f19bbce2d71e914ddd3da0	2026-05-15 16:06:38.223491
32	backward-compatible-index-on-objects	e0c37182b0f7aee3efd823298fb3c76f1042c0f7	2026-05-15 16:06:38.225958
33	backward-compatible-index-on-prefixes	b480e99ed951e0900f033ec4eb34b5bdcb4e3d49	2026-05-15 16:06:38.228464
34	optimize-search-function-v1	ca80a3dc7bfef894df17108785ce29a7fc8ee456	2026-05-15 16:06:38.230992
35	add-insert-trigger-prefixes	458fe0ffd07ec53f5e3ce9df51bfdf4861929ccc	2026-05-15 16:06:38.233474
36	optimise-existing-functions	6ae5fca6af5c55abe95369cd4f93985d1814ca8f	2026-05-15 16:06:38.236058
37	add-bucket-name-length-trigger	3944135b4e3e8b22d6d4cbb568fe3b0b51df15c1	2026-05-15 16:06:38.238542
38	iceberg-catalog-flag-on-buckets	02716b81ceec9705aed84aa1501657095b32e5c5	2026-05-15 16:06:38.241612
39	add-search-v2-sort-support	6706c5f2928846abee18461279799ad12b279b78	2026-05-15 16:06:38.250062
40	fix-prefix-race-conditions-optimized	7ad69982ae2d372b21f48fc4829ae9752c518f6b	2026-05-15 16:06:38.252558
41	add-object-level-update-trigger	07fcf1a22165849b7a029deed059ffcde08d1ae0	2026-05-15 16:06:38.254919
42	rollback-prefix-triggers	771479077764adc09e2ea2043eb627503c034cd4	2026-05-15 16:06:38.257327
43	fix-object-level	84b35d6caca9d937478ad8a797491f38b8c2979f	2026-05-15 16:06:38.259696
44	vector-bucket-type	99c20c0ffd52bb1ff1f32fb992f3b351e3ef8fb3	2026-05-15 16:06:38.262095
45	vector-buckets	049e27196d77a7cb76497a85afae669d8b230953	2026-05-15 16:06:38.264973
46	buckets-objects-grants	fedeb96d60fefd8e02ab3ded9fbde05632f84aed	2026-05-15 16:06:38.272903
47	iceberg-table-metadata	649df56855c24d8b36dd4cc1aeb8251aa9ad42c2	2026-05-15 16:06:38.275869
48	iceberg-catalog-ids	e0e8b460c609b9999ccd0df9ad14294613eed939	2026-05-15 16:06:38.278556
49	buckets-objects-grants-postgres	072b1195d0d5a2f888af6b2302a1938dd94b8b3d	2026-05-15 16:06:38.290778
50	search-v2-optimised	6323ac4f850aa14e7387eb32102869578b5bd478	2026-05-15 16:06:38.293986
51	index-backward-compatible-search	2ee395d433f76e38bcd3856debaf6e0e5b674011	2026-05-15 16:06:38.990102
52	drop-not-used-indexes-and-functions	5cc44c8696749ac11dd0dc37f2a3802075f3a171	2026-05-15 16:06:38.99109
53	drop-index-lower-name	d0cb18777d9e2a98ebe0bc5cc7a42e57ebe41854	2026-05-15 16:06:38.998401
54	drop-index-object-level	6289e048b1472da17c31a7eba1ded625a6457e67	2026-05-15 16:06:39.000072
55	prevent-direct-deletes	262a4798d5e0f2e7c8970232e03ce8be695d5819	2026-05-15 16:06:39.001107
56	fix-optimized-search-function	b823ed1e418101032fa01374edc9a436e54e3ed4	2026-05-15 16:06:39.004519
57	s3-multipart-uploads-metadata	f127886e00d1b374fadbc7c6b31e09336aad5287	2026-05-15 16:06:39.008519
58	operation-ergonomics	00ca5d483b3fe0d522133d9002ccc5df98365120	2026-05-15 16:06:39.011388
59	drop-unused-functions	38456f13e39691c2bbb4b5151d0d1cdbabd4a8c4	2026-05-15 16:06:39.015343
60	optimize-existing-functions-again	db35e1c91a9201e59f4fef8d972c2f277d68b157	2026-05-15 16:06:39.018426
\.


--
-- Data for Name: objects; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.objects (id, bucket_id, name, owner, created_at, updated_at, last_accessed_at, metadata, version, owner_id, user_metadata) FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.s3_multipart_uploads (id, in_progress_size, upload_signature, bucket_id, key, version, owner_id, created_at, user_metadata, metadata) FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads_parts; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.s3_multipart_uploads_parts (id, upload_id, size, part_number, bucket_id, key, etag, owner_id, version, created_at) FROM stdin;
\.


--
-- Data for Name: vector_indexes; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.vector_indexes (id, name, bucket_id, data_type, dimension, distance_metric, metadata_configuration, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: secrets; Type: TABLE DATA; Schema: vault; Owner: supabase_admin
--

COPY vault.secrets (id, name, description, secret, key_id, nonce, created_at, updated_at) FROM stdin;
\.


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: auth; Owner: supabase_auth_admin
--

SELECT pg_catalog.setval('auth.refresh_tokens_id_seq', 1, false);


--
-- Name: failed_jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.failed_jobs_id_seq', 1, false);


--
-- Name: jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.jobs_id_seq', 1, false);


--
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.migrations_id_seq', 4, true);


--
-- Name: order_item_components_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_item_components_id_seq', 1, false);


--
-- Name: subscription_id_seq; Type: SEQUENCE SET; Schema: realtime; Owner: supabase_admin
--

SELECT pg_catalog.setval('realtime.subscription_id_seq', 1, false);


--
-- Name: mfa_amr_claims amr_id_pk; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT amr_id_pk PRIMARY KEY (id);


--
-- Name: audit_log_entries audit_log_entries_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.audit_log_entries
    ADD CONSTRAINT audit_log_entries_pkey PRIMARY KEY (id);


--
-- Name: custom_oauth_providers custom_oauth_providers_identifier_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.custom_oauth_providers
    ADD CONSTRAINT custom_oauth_providers_identifier_key UNIQUE (identifier);


--
-- Name: custom_oauth_providers custom_oauth_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.custom_oauth_providers
    ADD CONSTRAINT custom_oauth_providers_pkey PRIMARY KEY (id);


--
-- Name: flow_state flow_state_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.flow_state
    ADD CONSTRAINT flow_state_pkey PRIMARY KEY (id);


--
-- Name: identities identities_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_pkey PRIMARY KEY (id);


--
-- Name: identities identities_provider_id_provider_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_provider_id_provider_unique UNIQUE (provider_id, provider);


--
-- Name: instances instances_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.instances
    ADD CONSTRAINT instances_pkey PRIMARY KEY (id);


--
-- Name: mfa_amr_claims mfa_amr_claims_session_id_authentication_method_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_authentication_method_pkey UNIQUE (session_id, authentication_method);


--
-- Name: mfa_challenges mfa_challenges_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_pkey PRIMARY KEY (id);


--
-- Name: mfa_factors mfa_factors_last_challenged_at_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_last_challenged_at_key UNIQUE (last_challenged_at);


--
-- Name: mfa_factors mfa_factors_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_pkey PRIMARY KEY (id);


--
-- Name: oauth_authorizations oauth_authorizations_authorization_code_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_authorization_code_key UNIQUE (authorization_code);


--
-- Name: oauth_authorizations oauth_authorizations_authorization_id_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_authorization_id_key UNIQUE (authorization_id);


--
-- Name: oauth_authorizations oauth_authorizations_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_pkey PRIMARY KEY (id);


--
-- Name: oauth_client_states oauth_client_states_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_client_states
    ADD CONSTRAINT oauth_client_states_pkey PRIMARY KEY (id);


--
-- Name: oauth_clients oauth_clients_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_clients
    ADD CONSTRAINT oauth_clients_pkey PRIMARY KEY (id);


--
-- Name: oauth_consents oauth_consents_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_pkey PRIMARY KEY (id);


--
-- Name: oauth_consents oauth_consents_user_client_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_user_client_unique UNIQUE (user_id, client_id);


--
-- Name: one_time_tokens one_time_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_token_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_token_unique UNIQUE (token);


--
-- Name: saml_providers saml_providers_entity_id_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_entity_id_key UNIQUE (entity_id);


--
-- Name: saml_providers saml_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_pkey PRIMARY KEY (id);


--
-- Name: saml_relay_states saml_relay_states_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: sso_domains sso_domains_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_pkey PRIMARY KEY (id);


--
-- Name: sso_providers sso_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_providers
    ADD CONSTRAINT sso_providers_pkey PRIMARY KEY (id);


--
-- Name: users users_phone_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_phone_key UNIQUE (phone);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: webauthn_challenges webauthn_challenges_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_challenges
    ADD CONSTRAINT webauthn_challenges_pkey PRIMARY KEY (id);


--
-- Name: webauthn_credentials webauthn_credentials_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_credentials
    ADD CONSTRAINT webauthn_credentials_pkey PRIMARY KEY (id);


--
-- Name: cache_locks cache_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);


--
-- Name: cache cache_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);


--
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- Name: failed_jobs failed_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);


--
-- Name: failed_jobs failed_jobs_uuid_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_uuid_unique UNIQUE (uuid);


--
-- Name: ingredients ingredients_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ingredients
    ADD CONSTRAINT ingredients_pkey PRIMARY KEY (id);


--
-- Name: inventory_logs inventory_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory_logs
    ADD CONSTRAINT inventory_logs_pkey PRIMARY KEY (id);


--
-- Name: job_batches job_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.job_batches
    ADD CONSTRAINT job_batches_pkey PRIMARY KEY (id);


--
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: order_item_components order_item_components_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_item_components
    ADD CONSTRAINT order_item_components_pkey PRIMARY KEY (id);


--
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (id);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (email);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- Name: recipe_ingredients recipe_ingredients_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recipe_ingredients
    ADD CONSTRAINT recipe_ingredients_pkey PRIMARY KEY (id);


--
-- Name: restaurant_tables restaurant_tables_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.restaurant_tables
    ADD CONSTRAINT restaurant_tables_pkey PRIMARY KEY (id);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: table_groups table_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.table_groups
    ADD CONSTRAINT table_groups_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: messages messages_payload_exclusive; Type: CHECK CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE realtime.messages
    ADD CONSTRAINT messages_payload_exclusive CHECK (((payload IS NULL) OR (binary_payload IS NULL))) NOT VALID;


--
-- Name: messages messages_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages
    ADD CONSTRAINT messages_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: subscription pk_subscription; Type: CONSTRAINT; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.subscription
    ADD CONSTRAINT pk_subscription PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: buckets_analytics buckets_analytics_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets_analytics
    ADD CONSTRAINT buckets_analytics_pkey PRIMARY KEY (id);


--
-- Name: buckets buckets_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets
    ADD CONSTRAINT buckets_pkey PRIMARY KEY (id);


--
-- Name: buckets_vectors buckets_vectors_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets_vectors
    ADD CONSTRAINT buckets_vectors_pkey PRIMARY KEY (id);


--
-- Name: migrations migrations_name_key; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_name_key UNIQUE (name);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: objects objects_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT objects_pkey PRIMARY KEY (id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_pkey PRIMARY KEY (id);


--
-- Name: s3_multipart_uploads s3_multipart_uploads_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_pkey PRIMARY KEY (id);


--
-- Name: vector_indexes vector_indexes_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.vector_indexes
    ADD CONSTRAINT vector_indexes_pkey PRIMARY KEY (id);


--
-- Name: audit_logs_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX audit_logs_instance_id_idx ON auth.audit_log_entries USING btree (instance_id);


--
-- Name: confirmation_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX confirmation_token_idx ON auth.users USING btree (confirmation_token) WHERE ((confirmation_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: custom_oauth_providers_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_created_at_idx ON auth.custom_oauth_providers USING btree (created_at);


--
-- Name: custom_oauth_providers_enabled_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_enabled_idx ON auth.custom_oauth_providers USING btree (enabled);


--
-- Name: custom_oauth_providers_identifier_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_identifier_idx ON auth.custom_oauth_providers USING btree (identifier);


--
-- Name: custom_oauth_providers_provider_type_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_provider_type_idx ON auth.custom_oauth_providers USING btree (provider_type);


--
-- Name: email_change_token_current_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX email_change_token_current_idx ON auth.users USING btree (email_change_token_current) WHERE ((email_change_token_current)::text !~ '^[0-9 ]*$'::text);


--
-- Name: email_change_token_new_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX email_change_token_new_idx ON auth.users USING btree (email_change_token_new) WHERE ((email_change_token_new)::text !~ '^[0-9 ]*$'::text);


--
-- Name: factor_id_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX factor_id_created_at_idx ON auth.mfa_factors USING btree (user_id, created_at);


--
-- Name: flow_state_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX flow_state_created_at_idx ON auth.flow_state USING btree (created_at DESC);


--
-- Name: identities_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX identities_email_idx ON auth.identities USING btree (email text_pattern_ops);


--
-- Name: INDEX identities_email_idx; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON INDEX auth.identities_email_idx IS 'Auth: Ensures indexed queries on the email column';


--
-- Name: identities_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX identities_user_id_idx ON auth.identities USING btree (user_id);


--
-- Name: idx_auth_code; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_auth_code ON auth.flow_state USING btree (auth_code);


--
-- Name: idx_oauth_client_states_created_at; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_oauth_client_states_created_at ON auth.oauth_client_states USING btree (created_at);


--
-- Name: idx_user_id_auth_method; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_user_id_auth_method ON auth.flow_state USING btree (user_id, authentication_method);


--
-- Name: idx_users_created_at_desc; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_users_created_at_desc ON auth.users USING btree (created_at DESC);


--
-- Name: idx_users_email; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_users_email ON auth.users USING btree (email);


--
-- Name: idx_users_last_sign_in_at_desc; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_users_last_sign_in_at_desc ON auth.users USING btree (last_sign_in_at DESC);


--
-- Name: idx_users_name; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_users_name ON auth.users USING btree (((raw_user_meta_data ->> 'name'::text))) WHERE ((raw_user_meta_data ->> 'name'::text) IS NOT NULL);


--
-- Name: mfa_challenge_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX mfa_challenge_created_at_idx ON auth.mfa_challenges USING btree (created_at DESC);


--
-- Name: mfa_factors_user_friendly_name_unique; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX mfa_factors_user_friendly_name_unique ON auth.mfa_factors USING btree (friendly_name, user_id) WHERE (TRIM(BOTH FROM friendly_name) <> ''::text);


--
-- Name: mfa_factors_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX mfa_factors_user_id_idx ON auth.mfa_factors USING btree (user_id);


--
-- Name: oauth_auth_pending_exp_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_auth_pending_exp_idx ON auth.oauth_authorizations USING btree (expires_at) WHERE (status = 'pending'::auth.oauth_authorization_status);


--
-- Name: oauth_clients_deleted_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_clients_deleted_at_idx ON auth.oauth_clients USING btree (deleted_at);


--
-- Name: oauth_consents_active_client_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_consents_active_client_idx ON auth.oauth_consents USING btree (client_id) WHERE (revoked_at IS NULL);


--
-- Name: oauth_consents_active_user_client_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_consents_active_user_client_idx ON auth.oauth_consents USING btree (user_id, client_id) WHERE (revoked_at IS NULL);


--
-- Name: oauth_consents_user_order_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_consents_user_order_idx ON auth.oauth_consents USING btree (user_id, granted_at DESC);


--
-- Name: one_time_tokens_relates_to_hash_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX one_time_tokens_relates_to_hash_idx ON auth.one_time_tokens USING hash (relates_to);


--
-- Name: one_time_tokens_token_hash_hash_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX one_time_tokens_token_hash_hash_idx ON auth.one_time_tokens USING hash (token_hash);


--
-- Name: one_time_tokens_user_id_token_type_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX one_time_tokens_user_id_token_type_key ON auth.one_time_tokens USING btree (user_id, token_type);


--
-- Name: reauthentication_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX reauthentication_token_idx ON auth.users USING btree (reauthentication_token) WHERE ((reauthentication_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: recovery_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX recovery_token_idx ON auth.users USING btree (recovery_token) WHERE ((recovery_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: refresh_tokens_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_instance_id_idx ON auth.refresh_tokens USING btree (instance_id);


--
-- Name: refresh_tokens_instance_id_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_instance_id_user_id_idx ON auth.refresh_tokens USING btree (instance_id, user_id);


--
-- Name: refresh_tokens_parent_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_parent_idx ON auth.refresh_tokens USING btree (parent);


--
-- Name: refresh_tokens_session_id_revoked_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_session_id_revoked_idx ON auth.refresh_tokens USING btree (session_id, revoked);


--
-- Name: refresh_tokens_updated_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_updated_at_idx ON auth.refresh_tokens USING btree (updated_at DESC);


--
-- Name: saml_providers_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_providers_sso_provider_id_idx ON auth.saml_providers USING btree (sso_provider_id);


--
-- Name: saml_relay_states_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_created_at_idx ON auth.saml_relay_states USING btree (created_at DESC);


--
-- Name: saml_relay_states_for_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_for_email_idx ON auth.saml_relay_states USING btree (for_email);


--
-- Name: saml_relay_states_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_sso_provider_id_idx ON auth.saml_relay_states USING btree (sso_provider_id);


--
-- Name: sessions_not_after_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_not_after_idx ON auth.sessions USING btree (not_after DESC);


--
-- Name: sessions_oauth_client_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_oauth_client_id_idx ON auth.sessions USING btree (oauth_client_id);


--
-- Name: sessions_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_user_id_idx ON auth.sessions USING btree (user_id);


--
-- Name: sso_domains_domain_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX sso_domains_domain_idx ON auth.sso_domains USING btree (lower(domain));


--
-- Name: sso_domains_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sso_domains_sso_provider_id_idx ON auth.sso_domains USING btree (sso_provider_id);


--
-- Name: sso_providers_resource_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX sso_providers_resource_id_idx ON auth.sso_providers USING btree (lower(resource_id));


--
-- Name: sso_providers_resource_id_pattern_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sso_providers_resource_id_pattern_idx ON auth.sso_providers USING btree (resource_id text_pattern_ops);


--
-- Name: unique_phone_factor_per_user; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX unique_phone_factor_per_user ON auth.mfa_factors USING btree (user_id, phone);


--
-- Name: user_id_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX user_id_created_at_idx ON auth.sessions USING btree (user_id, created_at);


--
-- Name: users_email_partial_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX users_email_partial_key ON auth.users USING btree (email) WHERE (is_sso_user = false);


--
-- Name: INDEX users_email_partial_key; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON INDEX auth.users_email_partial_key IS 'Auth: A partial unique index that applies only when is_sso_user is false';


--
-- Name: users_instance_id_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_instance_id_email_idx ON auth.users USING btree (instance_id, lower((email)::text));


--
-- Name: users_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_instance_id_idx ON auth.users USING btree (instance_id);


--
-- Name: users_is_anonymous_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_is_anonymous_idx ON auth.users USING btree (is_anonymous);


--
-- Name: webauthn_challenges_expires_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX webauthn_challenges_expires_at_idx ON auth.webauthn_challenges USING btree (expires_at);


--
-- Name: webauthn_challenges_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX webauthn_challenges_user_id_idx ON auth.webauthn_challenges USING btree (user_id);


--
-- Name: webauthn_credentials_credential_id_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX webauthn_credentials_credential_id_key ON auth.webauthn_credentials USING btree (credential_id);


--
-- Name: webauthn_credentials_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX webauthn_credentials_user_id_idx ON auth.webauthn_credentials USING btree (user_id);


--
-- Name: cache_expiration_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX cache_expiration_index ON public.cache USING btree (expiration);


--
-- Name: cache_locks_expiration_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX cache_locks_expiration_index ON public.cache_locks USING btree (expiration);


--
-- Name: failed_jobs_connection_queue_failed_at_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX failed_jobs_connection_queue_failed_at_index ON public.failed_jobs USING btree (connection, queue, failed_at);


--
-- Name: idx_order_items_order_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_order_items_order_id ON public.order_items USING btree (order_id);


--
-- Name: idx_orders_created_at_desc; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_orders_created_at_desc ON public.orders USING btree (created_at DESC);


--
-- Name: idx_orders_paid_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_orders_paid_at ON public.orders USING btree (paid_at) WHERE ((status)::text = 'paid'::text);


--
-- Name: idx_orders_session_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_orders_session_id ON public.orders USING btree (session_id);


--
-- Name: idx_orders_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_orders_status ON public.orders USING btree (status);


--
-- Name: idx_orders_table_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_orders_table_id ON public.orders USING btree (table_id);


--
-- Name: jobs_queue_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX jobs_queue_index ON public.jobs USING btree (queue);


--
-- Name: sessions_last_activity_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX sessions_last_activity_index ON public.sessions USING btree (last_activity);


--
-- Name: sessions_user_id_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX sessions_user_id_index ON public.sessions USING btree (user_id);


--
-- Name: ix_realtime_subscription_entity; Type: INDEX; Schema: realtime; Owner: supabase_admin
--

CREATE INDEX ix_realtime_subscription_entity ON realtime.subscription USING btree (entity);


--
-- Name: messages_inserted_at_topic_index; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX messages_inserted_at_topic_index ON ONLY realtime.messages USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: subscription_subscription_id_entity_filters_action_filter_selec; Type: INDEX; Schema: realtime; Owner: supabase_admin
--

CREATE UNIQUE INDEX subscription_subscription_id_entity_filters_action_filter_selec ON realtime.subscription USING btree (subscription_id, entity, filters, action_filter, COALESCE(selected_columns, '{}'::text[]));


--
-- Name: bname; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX bname ON storage.buckets USING btree (name);


--
-- Name: bucketid_objname; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX bucketid_objname ON storage.objects USING btree (bucket_id, name);


--
-- Name: buckets_analytics_unique_name_idx; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX buckets_analytics_unique_name_idx ON storage.buckets_analytics USING btree (name) WHERE (deleted_at IS NULL);


--
-- Name: idx_multipart_uploads_list; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_multipart_uploads_list ON storage.s3_multipart_uploads USING btree (bucket_id, key, created_at);


--
-- Name: idx_objects_bucket_id_name; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_objects_bucket_id_name ON storage.objects USING btree (bucket_id, name COLLATE "C");


--
-- Name: idx_objects_bucket_id_name_lower; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_objects_bucket_id_name_lower ON storage.objects USING btree (bucket_id, lower(name) COLLATE "C");


--
-- Name: name_prefix_search; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX name_prefix_search ON storage.objects USING btree (name text_pattern_ops);


--
-- Name: vector_indexes_name_bucket_id_idx; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX vector_indexes_name_bucket_id_idx ON storage.vector_indexes USING btree (name, bucket_id);


--
-- Name: subscription tr_check_filters; Type: TRIGGER; Schema: realtime; Owner: supabase_admin
--

CREATE TRIGGER tr_check_filters BEFORE INSERT OR UPDATE ON realtime.subscription FOR EACH ROW EXECUTE FUNCTION realtime.subscription_check_filters();


--
-- Name: buckets enforce_bucket_name_length_trigger; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER enforce_bucket_name_length_trigger BEFORE INSERT OR UPDATE OF name ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.enforce_bucket_name_length();


--
-- Name: buckets protect_buckets_delete; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER protect_buckets_delete BEFORE DELETE ON storage.buckets FOR EACH STATEMENT EXECUTE FUNCTION storage.protect_delete();


--
-- Name: objects protect_objects_delete; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER protect_objects_delete BEFORE DELETE ON storage.objects FOR EACH STATEMENT EXECUTE FUNCTION storage.protect_delete();


--
-- Name: objects update_objects_updated_at; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER update_objects_updated_at BEFORE UPDATE ON storage.objects FOR EACH ROW EXECUTE FUNCTION storage.update_updated_at_column();


--
-- Name: identities identities_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: mfa_amr_claims mfa_amr_claims_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- Name: mfa_challenges mfa_challenges_auth_factor_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_auth_factor_id_fkey FOREIGN KEY (factor_id) REFERENCES auth.mfa_factors(id) ON DELETE CASCADE;


--
-- Name: mfa_factors mfa_factors_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: oauth_authorizations oauth_authorizations_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_client_id_fkey FOREIGN KEY (client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: oauth_authorizations oauth_authorizations_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: oauth_consents oauth_consents_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_client_id_fkey FOREIGN KEY (client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: oauth_consents oauth_consents_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: one_time_tokens one_time_tokens_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: refresh_tokens refresh_tokens_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- Name: saml_providers saml_providers_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: saml_relay_states saml_relay_states_flow_state_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_flow_state_id_fkey FOREIGN KEY (flow_state_id) REFERENCES auth.flow_state(id) ON DELETE CASCADE;


--
-- Name: saml_relay_states saml_relay_states_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: sessions sessions_oauth_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_oauth_client_id_fkey FOREIGN KEY (oauth_client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: sessions sessions_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: sso_domains sso_domains_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: webauthn_challenges webauthn_challenges_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_challenges
    ADD CONSTRAINT webauthn_challenges_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: webauthn_credentials webauthn_credentials_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_credentials
    ADD CONSTRAINT webauthn_credentials_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: inventory_logs inventory_logs_ingredient_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory_logs
    ADD CONSTRAINT inventory_logs_ingredient_id_fkey FOREIGN KEY (ingredient_id) REFERENCES public.ingredients(id) ON DELETE CASCADE;


--
-- Name: inventory_logs inventory_logs_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory_logs
    ADD CONSTRAINT inventory_logs_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: order_items order_items_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE CASCADE;


--
-- Name: order_items order_items_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE SET NULL;


--
-- Name: orders orders_table_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_table_id_fkey FOREIGN KEY (table_id) REFERENCES public.restaurant_tables(id) ON DELETE RESTRICT;


--
-- Name: orders orders_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE RESTRICT;


--
-- Name: products products_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(id) ON DELETE RESTRICT;


--
-- Name: recipe_ingredients recipe_ingredients_ingredient_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recipe_ingredients
    ADD CONSTRAINT recipe_ingredients_ingredient_id_fkey FOREIGN KEY (ingredient_id) REFERENCES public.ingredients(id) ON DELETE CASCADE;


--
-- Name: recipe_ingredients recipe_ingredients_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recipe_ingredients
    ADD CONSTRAINT recipe_ingredients_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: table_groups table_groups_table_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.table_groups
    ADD CONSTRAINT table_groups_table_id_fkey FOREIGN KEY (table_id) REFERENCES public.restaurant_tables(id) ON DELETE CASCADE;


--
-- Name: objects objects_bucketId_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT "objects_bucketId_fkey" FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads s3_multipart_uploads_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_upload_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_upload_id_fkey FOREIGN KEY (upload_id) REFERENCES storage.s3_multipart_uploads(id) ON DELETE CASCADE;


--
-- Name: vector_indexes vector_indexes_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.vector_indexes
    ADD CONSTRAINT vector_indexes_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets_vectors(id);


--
-- Name: audit_log_entries; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.audit_log_entries ENABLE ROW LEVEL SECURITY;

--
-- Name: flow_state; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.flow_state ENABLE ROW LEVEL SECURITY;

--
-- Name: identities; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.identities ENABLE ROW LEVEL SECURITY;

--
-- Name: instances; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.instances ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_amr_claims; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_amr_claims ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_challenges; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_challenges ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_factors; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_factors ENABLE ROW LEVEL SECURITY;

--
-- Name: one_time_tokens; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.one_time_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: refresh_tokens; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.refresh_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: saml_providers; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.saml_providers ENABLE ROW LEVEL SECURITY;

--
-- Name: saml_relay_states; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.saml_relay_states ENABLE ROW LEVEL SECURITY;

--
-- Name: schema_migrations; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.schema_migrations ENABLE ROW LEVEL SECURITY;

--
-- Name: sessions; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sessions ENABLE ROW LEVEL SECURITY;

--
-- Name: sso_domains; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sso_domains ENABLE ROW LEVEL SECURITY;

--
-- Name: sso_providers; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sso_providers ENABLE ROW LEVEL SECURITY;

--
-- Name: users; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.users ENABLE ROW LEVEL SECURITY;

--
-- Name: cache; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.cache ENABLE ROW LEVEL SECURITY;

--
-- Name: cache_locks; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.cache_locks ENABLE ROW LEVEL SECURITY;

--
-- Name: categories; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.categories ENABLE ROW LEVEL SECURITY;

--
-- Name: failed_jobs; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.failed_jobs ENABLE ROW LEVEL SECURITY;

--
-- Name: ingredients; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.ingredients ENABLE ROW LEVEL SECURITY;

--
-- Name: inventory_logs; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.inventory_logs ENABLE ROW LEVEL SECURITY;

--
-- Name: job_batches; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.job_batches ENABLE ROW LEVEL SECURITY;

--
-- Name: jobs; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.jobs ENABLE ROW LEVEL SECURITY;

--
-- Name: migrations; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.migrations ENABLE ROW LEVEL SECURITY;

--
-- Name: order_item_components; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.order_item_components ENABLE ROW LEVEL SECURITY;

--
-- Name: order_items; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.order_items ENABLE ROW LEVEL SECURITY;

--
-- Name: orders; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.orders ENABLE ROW LEVEL SECURITY;

--
-- Name: password_reset_tokens; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.password_reset_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: products; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.products ENABLE ROW LEVEL SECURITY;

--
-- Name: recipe_ingredients; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.recipe_ingredients ENABLE ROW LEVEL SECURITY;

--
-- Name: restaurant_tables; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.restaurant_tables ENABLE ROW LEVEL SECURITY;

--
-- Name: sessions; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.sessions ENABLE ROW LEVEL SECURITY;

--
-- Name: table_groups; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.table_groups ENABLE ROW LEVEL SECURITY;

--
-- Name: users; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;

--
-- Name: messages; Type: ROW SECURITY; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE realtime.messages ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets_analytics; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets_analytics ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets_vectors; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets_vectors ENABLE ROW LEVEL SECURITY;

--
-- Name: migrations; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.migrations ENABLE ROW LEVEL SECURITY;

--
-- Name: objects; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.objects ENABLE ROW LEVEL SECURITY;

--
-- Name: s3_multipart_uploads; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.s3_multipart_uploads ENABLE ROW LEVEL SECURITY;

--
-- Name: s3_multipart_uploads_parts; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.s3_multipart_uploads_parts ENABLE ROW LEVEL SECURITY;

--
-- Name: vector_indexes; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.vector_indexes ENABLE ROW LEVEL SECURITY;

--
-- Name: supabase_realtime; Type: PUBLICATION; Schema: -; Owner: postgres
--

CREATE PUBLICATION supabase_realtime WITH (publish = 'insert, update, delete, truncate');


ALTER PUBLICATION supabase_realtime OWNER TO postgres;

--
-- Name: SCHEMA auth; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA auth TO anon;
GRANT USAGE ON SCHEMA auth TO authenticated;
GRANT USAGE ON SCHEMA auth TO service_role;
GRANT ALL ON SCHEMA auth TO supabase_auth_admin;
GRANT ALL ON SCHEMA auth TO dashboard_user;
GRANT USAGE ON SCHEMA auth TO postgres;


--
-- Name: SCHEMA extensions; Type: ACL; Schema: -; Owner: postgres
--

GRANT USAGE ON SCHEMA extensions TO anon;
GRANT USAGE ON SCHEMA extensions TO authenticated;
GRANT USAGE ON SCHEMA extensions TO service_role;
GRANT ALL ON SCHEMA extensions TO dashboard_user;


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: pg_database_owner
--

GRANT USAGE ON SCHEMA public TO postgres;
GRANT USAGE ON SCHEMA public TO anon;
GRANT USAGE ON SCHEMA public TO authenticated;
GRANT USAGE ON SCHEMA public TO service_role;


--
-- Name: SCHEMA realtime; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA realtime TO postgres;
GRANT USAGE ON SCHEMA realtime TO anon;
GRANT USAGE ON SCHEMA realtime TO authenticated;
GRANT USAGE ON SCHEMA realtime TO service_role;
GRANT ALL ON SCHEMA realtime TO supabase_realtime_admin;


--
-- Name: SCHEMA storage; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA storage TO postgres WITH GRANT OPTION;
GRANT USAGE ON SCHEMA storage TO anon;
GRANT USAGE ON SCHEMA storage TO authenticated;
GRANT USAGE ON SCHEMA storage TO service_role;
GRANT ALL ON SCHEMA storage TO supabase_storage_admin WITH GRANT OPTION;
GRANT ALL ON SCHEMA storage TO dashboard_user;


--
-- Name: SCHEMA vault; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA vault TO postgres WITH GRANT OPTION;
GRANT USAGE ON SCHEMA vault TO service_role;


--
-- Name: FUNCTION email(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.email() TO dashboard_user;


--
-- Name: FUNCTION jwt(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.jwt() TO postgres;
GRANT ALL ON FUNCTION auth.jwt() TO dashboard_user;


--
-- Name: FUNCTION role(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.role() TO dashboard_user;


--
-- Name: FUNCTION uid(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.uid() TO dashboard_user;


--
-- Name: FUNCTION armor(bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.armor(bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.armor(bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.armor(bytea) TO dashboard_user;


--
-- Name: FUNCTION armor(bytea, text[], text[]); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.armor(bytea, text[], text[]) FROM postgres;
GRANT ALL ON FUNCTION extensions.armor(bytea, text[], text[]) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.armor(bytea, text[], text[]) TO dashboard_user;


--
-- Name: FUNCTION crypt(text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.crypt(text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.crypt(text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.crypt(text, text) TO dashboard_user;


--
-- Name: FUNCTION dearmor(text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.dearmor(text) FROM postgres;
GRANT ALL ON FUNCTION extensions.dearmor(text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.dearmor(text) TO dashboard_user;


--
-- Name: FUNCTION decrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION decrypt_iv(bytea, bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION digest(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.digest(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.digest(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.digest(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION digest(text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.digest(text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.digest(text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.digest(text, text) TO dashboard_user;


--
-- Name: FUNCTION encrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION encrypt_iv(bytea, bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION gen_random_bytes(integer); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_random_bytes(integer) FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_random_bytes(integer) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_random_bytes(integer) TO dashboard_user;


--
-- Name: FUNCTION gen_random_uuid(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_random_uuid() FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_random_uuid() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_random_uuid() TO dashboard_user;


--
-- Name: FUNCTION gen_salt(text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_salt(text) FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_salt(text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_salt(text) TO dashboard_user;


--
-- Name: FUNCTION gen_salt(text, integer); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_salt(text, integer) FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_salt(text, integer) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_salt(text, integer) TO dashboard_user;


--
-- Name: FUNCTION grant_pg_cron_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION extensions.grant_pg_cron_access() FROM supabase_admin;
GRANT ALL ON FUNCTION extensions.grant_pg_cron_access() TO supabase_admin WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.grant_pg_cron_access() TO dashboard_user;


--
-- Name: FUNCTION grant_pg_graphql_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.grant_pg_graphql_access() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION grant_pg_net_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION extensions.grant_pg_net_access() FROM supabase_admin;
GRANT ALL ON FUNCTION extensions.grant_pg_net_access() TO supabase_admin WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.grant_pg_net_access() TO dashboard_user;


--
-- Name: FUNCTION hmac(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.hmac(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.hmac(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.hmac(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION hmac(text, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.hmac(text, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.hmac(text, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.hmac(text, text, text) TO dashboard_user;


--
-- Name: FUNCTION pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) FROM postgres;
GRANT ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) TO dashboard_user;


--
-- Name: FUNCTION pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) FROM postgres;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) TO dashboard_user;


--
-- Name: FUNCTION pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) FROM postgres;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) TO dashboard_user;


--
-- Name: FUNCTION pgp_armor_headers(text, OUT key text, OUT value text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) TO dashboard_user;


--
-- Name: FUNCTION pgp_key_id(bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_key_id(bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_key_id(bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_key_id(bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt(text, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt(text, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt_bytea(bytea, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt_bytea(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt(bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt_bytea(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt_bytea(bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt(text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt(text, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt_bytea(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt_bytea(bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgrst_ddl_watch(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgrst_ddl_watch() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgrst_drop_watch(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgrst_drop_watch() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION set_graphql_placeholder(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.set_graphql_placeholder() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION uuid_generate_v1(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v1() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1() TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v1mc(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v1mc() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1mc() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1mc() TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v3(namespace uuid, name text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v4(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v4() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v4() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v4() TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v5(namespace uuid, name text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) TO dashboard_user;


--
-- Name: FUNCTION uuid_nil(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_nil() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_nil() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_nil() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_dns(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_dns() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_dns() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_dns() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_oid(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_oid() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_oid() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_oid() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_url(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_url() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_url() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_url() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_x500(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_x500() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_x500() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_x500() TO dashboard_user;


--
-- Name: FUNCTION graphql("operationName" text, query text, variables jsonb, extensions jsonb); Type: ACL; Schema: graphql_public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO postgres;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO anon;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO authenticated;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO service_role;


--
-- Name: FUNCTION pg_reload_conf(); Type: ACL; Schema: pg_catalog; Owner: supabase_admin
--

GRANT ALL ON FUNCTION pg_catalog.pg_reload_conf() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION get_auth(p_usename text); Type: ACL; Schema: pgbouncer; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION pgbouncer.get_auth(p_usename text) FROM PUBLIC;
GRANT ALL ON FUNCTION pgbouncer.get_auth(p_usename text) TO pgbouncer;


--
-- Name: FUNCTION check_product_availability(p_product_id uuid); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.check_product_availability(p_product_id uuid) TO anon;
GRANT ALL ON FUNCTION public.check_product_availability(p_product_id uuid) TO authenticated;
GRANT ALL ON FUNCTION public.check_product_availability(p_product_id uuid) TO service_role;


--
-- Name: FUNCTION get_daily_revenue(p_date date); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.get_daily_revenue(p_date date) TO anon;
GRANT ALL ON FUNCTION public.get_daily_revenue(p_date date) TO authenticated;
GRANT ALL ON FUNCTION public.get_daily_revenue(p_date date) TO service_role;


--
-- Name: FUNCTION apply_rls(wal jsonb, max_record_bytes integer); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO postgres;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO anon;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO authenticated;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO service_role;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO supabase_realtime_admin;


--
-- Name: FUNCTION broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) TO postgres;
GRANT ALL ON FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) TO dashboard_user;


--
-- Name: FUNCTION build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO postgres;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO anon;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO authenticated;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO service_role;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO supabase_realtime_admin;


--
-- Name: FUNCTION "cast"(val text, type_ regtype); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO postgres;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO dashboard_user;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO anon;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO authenticated;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO service_role;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO supabase_realtime_admin;


--
-- Name: FUNCTION check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO postgres;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO anon;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO authenticated;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO service_role;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO supabase_realtime_admin;


--
-- Name: FUNCTION check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) TO postgres;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) TO dashboard_user;


--
-- Name: FUNCTION is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO postgres;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO anon;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO authenticated;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO service_role;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO supabase_realtime_admin;


--
-- Name: FUNCTION list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO postgres;
GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO dashboard_user;


--
-- Name: FUNCTION quote_wal2json(entity regclass); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO postgres;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO anon;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO authenticated;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO service_role;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO supabase_realtime_admin;


--
-- Name: FUNCTION send(payload jsonb, event text, topic text, private boolean); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) TO postgres;
GRANT ALL ON FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) TO dashboard_user;


--
-- Name: FUNCTION send_binary(payload bytea, event text, topic text, private boolean); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean) TO postgres;
GRANT ALL ON FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean) TO dashboard_user;


--
-- Name: FUNCTION subscription_check_filters(); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO postgres;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO dashboard_user;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO anon;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO authenticated;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO service_role;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO supabase_realtime_admin;


--
-- Name: FUNCTION to_regrole(role_name text); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO postgres;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO anon;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO authenticated;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO service_role;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO supabase_realtime_admin;


--
-- Name: FUNCTION topic(); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.topic() TO postgres;
GRANT ALL ON FUNCTION realtime.topic() TO dashboard_user;


--
-- Name: FUNCTION wal2json_escape_identifier(name text); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.wal2json_escape_identifier(name text) TO postgres;
GRANT ALL ON FUNCTION realtime.wal2json_escape_identifier(name text) TO dashboard_user;


--
-- Name: FUNCTION _crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault._crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault._crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea) TO service_role;


--
-- Name: FUNCTION create_secret(new_secret text, new_name text, new_description text, new_key_id uuid); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault.create_secret(new_secret text, new_name text, new_description text, new_key_id uuid) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault.create_secret(new_secret text, new_name text, new_description text, new_key_id uuid) TO service_role;


--
-- Name: FUNCTION update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault.update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault.update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid) TO service_role;


--
-- Name: TABLE audit_log_entries; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.audit_log_entries TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.audit_log_entries TO postgres;
GRANT SELECT ON TABLE auth.audit_log_entries TO postgres WITH GRANT OPTION;


--
-- Name: TABLE custom_oauth_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.custom_oauth_providers TO postgres;
GRANT ALL ON TABLE auth.custom_oauth_providers TO dashboard_user;


--
-- Name: TABLE flow_state; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.flow_state TO postgres;
GRANT SELECT ON TABLE auth.flow_state TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.flow_state TO dashboard_user;


--
-- Name: TABLE identities; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.identities TO postgres;
GRANT SELECT ON TABLE auth.identities TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.identities TO dashboard_user;


--
-- Name: TABLE instances; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.instances TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.instances TO postgres;
GRANT SELECT ON TABLE auth.instances TO postgres WITH GRANT OPTION;


--
-- Name: TABLE mfa_amr_claims; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_amr_claims TO postgres;
GRANT SELECT ON TABLE auth.mfa_amr_claims TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_amr_claims TO dashboard_user;


--
-- Name: TABLE mfa_challenges; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_challenges TO postgres;
GRANT SELECT ON TABLE auth.mfa_challenges TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_challenges TO dashboard_user;


--
-- Name: TABLE mfa_factors; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_factors TO postgres;
GRANT SELECT ON TABLE auth.mfa_factors TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_factors TO dashboard_user;


--
-- Name: TABLE oauth_authorizations; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_authorizations TO postgres;
GRANT ALL ON TABLE auth.oauth_authorizations TO dashboard_user;


--
-- Name: TABLE oauth_client_states; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_client_states TO postgres;
GRANT ALL ON TABLE auth.oauth_client_states TO dashboard_user;


--
-- Name: TABLE oauth_clients; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_clients TO postgres;
GRANT ALL ON TABLE auth.oauth_clients TO dashboard_user;


--
-- Name: TABLE oauth_consents; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_consents TO postgres;
GRANT ALL ON TABLE auth.oauth_consents TO dashboard_user;


--
-- Name: TABLE one_time_tokens; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.one_time_tokens TO postgres;
GRANT SELECT ON TABLE auth.one_time_tokens TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.one_time_tokens TO dashboard_user;


--
-- Name: TABLE refresh_tokens; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.refresh_tokens TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.refresh_tokens TO postgres;
GRANT SELECT ON TABLE auth.refresh_tokens TO postgres WITH GRANT OPTION;


--
-- Name: SEQUENCE refresh_tokens_id_seq; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON SEQUENCE auth.refresh_tokens_id_seq TO dashboard_user;
GRANT ALL ON SEQUENCE auth.refresh_tokens_id_seq TO postgres;


--
-- Name: TABLE saml_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.saml_providers TO postgres;
GRANT SELECT ON TABLE auth.saml_providers TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.saml_providers TO dashboard_user;


--
-- Name: TABLE saml_relay_states; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.saml_relay_states TO postgres;
GRANT SELECT ON TABLE auth.saml_relay_states TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.saml_relay_states TO dashboard_user;


--
-- Name: TABLE schema_migrations; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT SELECT ON TABLE auth.schema_migrations TO postgres WITH GRANT OPTION;


--
-- Name: TABLE sessions; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sessions TO postgres;
GRANT SELECT ON TABLE auth.sessions TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sessions TO dashboard_user;


--
-- Name: TABLE sso_domains; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sso_domains TO postgres;
GRANT SELECT ON TABLE auth.sso_domains TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sso_domains TO dashboard_user;


--
-- Name: TABLE sso_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sso_providers TO postgres;
GRANT SELECT ON TABLE auth.sso_providers TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sso_providers TO dashboard_user;


--
-- Name: TABLE users; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.users TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.users TO postgres;
GRANT SELECT ON TABLE auth.users TO postgres WITH GRANT OPTION;


--
-- Name: TABLE webauthn_challenges; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.webauthn_challenges TO postgres;
GRANT ALL ON TABLE auth.webauthn_challenges TO dashboard_user;


--
-- Name: TABLE webauthn_credentials; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.webauthn_credentials TO postgres;
GRANT ALL ON TABLE auth.webauthn_credentials TO dashboard_user;


--
-- Name: TABLE pg_stat_statements; Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON TABLE extensions.pg_stat_statements FROM postgres;
GRANT ALL ON TABLE extensions.pg_stat_statements TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE extensions.pg_stat_statements TO dashboard_user;


--
-- Name: TABLE pg_stat_statements_info; Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON TABLE extensions.pg_stat_statements_info FROM postgres;
GRANT ALL ON TABLE extensions.pg_stat_statements_info TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE extensions.pg_stat_statements_info TO dashboard_user;


--
-- Name: TABLE cache; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.cache TO anon;
GRANT ALL ON TABLE public.cache TO authenticated;
GRANT ALL ON TABLE public.cache TO service_role;


--
-- Name: TABLE cache_locks; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.cache_locks TO anon;
GRANT ALL ON TABLE public.cache_locks TO authenticated;
GRANT ALL ON TABLE public.cache_locks TO service_role;


--
-- Name: TABLE categories; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.categories TO anon;
GRANT ALL ON TABLE public.categories TO authenticated;
GRANT ALL ON TABLE public.categories TO service_role;


--
-- Name: TABLE failed_jobs; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.failed_jobs TO anon;
GRANT ALL ON TABLE public.failed_jobs TO authenticated;
GRANT ALL ON TABLE public.failed_jobs TO service_role;


--
-- Name: SEQUENCE failed_jobs_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.failed_jobs_id_seq TO anon;
GRANT ALL ON SEQUENCE public.failed_jobs_id_seq TO authenticated;
GRANT ALL ON SEQUENCE public.failed_jobs_id_seq TO service_role;


--
-- Name: TABLE ingredients; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.ingredients TO anon;
GRANT ALL ON TABLE public.ingredients TO authenticated;
GRANT ALL ON TABLE public.ingredients TO service_role;


--
-- Name: TABLE inventory_logs; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.inventory_logs TO anon;
GRANT ALL ON TABLE public.inventory_logs TO authenticated;
GRANT ALL ON TABLE public.inventory_logs TO service_role;


--
-- Name: TABLE job_batches; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.job_batches TO anon;
GRANT ALL ON TABLE public.job_batches TO authenticated;
GRANT ALL ON TABLE public.job_batches TO service_role;


--
-- Name: TABLE jobs; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.jobs TO anon;
GRANT ALL ON TABLE public.jobs TO authenticated;
GRANT ALL ON TABLE public.jobs TO service_role;


--
-- Name: SEQUENCE jobs_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.jobs_id_seq TO anon;
GRANT ALL ON SEQUENCE public.jobs_id_seq TO authenticated;
GRANT ALL ON SEQUENCE public.jobs_id_seq TO service_role;


--
-- Name: TABLE migrations; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.migrations TO anon;
GRANT ALL ON TABLE public.migrations TO authenticated;
GRANT ALL ON TABLE public.migrations TO service_role;


--
-- Name: SEQUENCE migrations_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.migrations_id_seq TO anon;
GRANT ALL ON SEQUENCE public.migrations_id_seq TO authenticated;
GRANT ALL ON SEQUENCE public.migrations_id_seq TO service_role;


--
-- Name: TABLE order_item_components; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.order_item_components TO anon;
GRANT ALL ON TABLE public.order_item_components TO authenticated;
GRANT ALL ON TABLE public.order_item_components TO service_role;


--
-- Name: SEQUENCE order_item_components_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.order_item_components_id_seq TO anon;
GRANT ALL ON SEQUENCE public.order_item_components_id_seq TO authenticated;
GRANT ALL ON SEQUENCE public.order_item_components_id_seq TO service_role;


--
-- Name: TABLE order_items; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.order_items TO anon;
GRANT ALL ON TABLE public.order_items TO authenticated;
GRANT ALL ON TABLE public.order_items TO service_role;


--
-- Name: TABLE orders; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.orders TO anon;
GRANT ALL ON TABLE public.orders TO authenticated;
GRANT ALL ON TABLE public.orders TO service_role;


--
-- Name: TABLE password_reset_tokens; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.password_reset_tokens TO anon;
GRANT ALL ON TABLE public.password_reset_tokens TO authenticated;
GRANT ALL ON TABLE public.password_reset_tokens TO service_role;


--
-- Name: TABLE products; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.products TO anon;
GRANT ALL ON TABLE public.products TO authenticated;
GRANT ALL ON TABLE public.products TO service_role;


--
-- Name: TABLE recipe_ingredients; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.recipe_ingredients TO anon;
GRANT ALL ON TABLE public.recipe_ingredients TO authenticated;
GRANT ALL ON TABLE public.recipe_ingredients TO service_role;


--
-- Name: TABLE restaurant_tables; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.restaurant_tables TO anon;
GRANT ALL ON TABLE public.restaurant_tables TO authenticated;
GRANT ALL ON TABLE public.restaurant_tables TO service_role;


--
-- Name: TABLE sessions; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.sessions TO anon;
GRANT ALL ON TABLE public.sessions TO authenticated;
GRANT ALL ON TABLE public.sessions TO service_role;


--
-- Name: TABLE table_groups; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.table_groups TO anon;
GRANT ALL ON TABLE public.table_groups TO authenticated;
GRANT ALL ON TABLE public.table_groups TO service_role;


--
-- Name: TABLE users; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.users TO anon;
GRANT ALL ON TABLE public.users TO authenticated;
GRANT ALL ON TABLE public.users TO service_role;


--
-- Name: TABLE messages; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.messages TO postgres;
GRANT ALL ON TABLE realtime.messages TO dashboard_user;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO anon;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO authenticated;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO service_role;


--
-- Name: TABLE schema_migrations; Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON TABLE realtime.schema_migrations TO postgres;
GRANT ALL ON TABLE realtime.schema_migrations TO dashboard_user;
GRANT SELECT ON TABLE realtime.schema_migrations TO anon;
GRANT SELECT ON TABLE realtime.schema_migrations TO authenticated;
GRANT SELECT ON TABLE realtime.schema_migrations TO service_role;
GRANT ALL ON TABLE realtime.schema_migrations TO supabase_realtime_admin;


--
-- Name: TABLE subscription; Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON TABLE realtime.subscription TO postgres;
GRANT ALL ON TABLE realtime.subscription TO dashboard_user;
GRANT SELECT ON TABLE realtime.subscription TO anon;
GRANT SELECT ON TABLE realtime.subscription TO authenticated;
GRANT SELECT ON TABLE realtime.subscription TO service_role;
GRANT ALL ON TABLE realtime.subscription TO supabase_realtime_admin;


--
-- Name: SEQUENCE subscription_id_seq; Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON SEQUENCE realtime.subscription_id_seq TO postgres;
GRANT ALL ON SEQUENCE realtime.subscription_id_seq TO dashboard_user;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO anon;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO authenticated;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO service_role;
GRANT ALL ON SEQUENCE realtime.subscription_id_seq TO supabase_realtime_admin;


--
-- Name: TABLE buckets; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

REVOKE ALL ON TABLE storage.buckets FROM supabase_storage_admin;
GRANT ALL ON TABLE storage.buckets TO supabase_storage_admin WITH GRANT OPTION;
GRANT ALL ON TABLE storage.buckets TO service_role;
GRANT ALL ON TABLE storage.buckets TO authenticated;
GRANT ALL ON TABLE storage.buckets TO anon;
GRANT ALL ON TABLE storage.buckets TO postgres WITH GRANT OPTION;


--
-- Name: TABLE buckets_analytics; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.buckets_analytics TO service_role;
GRANT ALL ON TABLE storage.buckets_analytics TO authenticated;
GRANT ALL ON TABLE storage.buckets_analytics TO anon;


--
-- Name: TABLE buckets_vectors; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT SELECT ON TABLE storage.buckets_vectors TO service_role;
GRANT SELECT ON TABLE storage.buckets_vectors TO authenticated;
GRANT SELECT ON TABLE storage.buckets_vectors TO anon;


--
-- Name: TABLE objects; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

REVOKE ALL ON TABLE storage.objects FROM supabase_storage_admin;
GRANT ALL ON TABLE storage.objects TO supabase_storage_admin WITH GRANT OPTION;
GRANT ALL ON TABLE storage.objects TO service_role;
GRANT ALL ON TABLE storage.objects TO authenticated;
GRANT ALL ON TABLE storage.objects TO anon;
GRANT ALL ON TABLE storage.objects TO postgres WITH GRANT OPTION;


--
-- Name: TABLE s3_multipart_uploads; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.s3_multipart_uploads TO service_role;
GRANT SELECT ON TABLE storage.s3_multipart_uploads TO authenticated;
GRANT SELECT ON TABLE storage.s3_multipart_uploads TO anon;


--
-- Name: TABLE s3_multipart_uploads_parts; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.s3_multipart_uploads_parts TO service_role;
GRANT SELECT ON TABLE storage.s3_multipart_uploads_parts TO authenticated;
GRANT SELECT ON TABLE storage.s3_multipart_uploads_parts TO anon;


--
-- Name: TABLE vector_indexes; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT SELECT ON TABLE storage.vector_indexes TO service_role;
GRANT SELECT ON TABLE storage.vector_indexes TO authenticated;
GRANT SELECT ON TABLE storage.vector_indexes TO anon;


--
-- Name: TABLE secrets; Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT SELECT,REFERENCES,DELETE,TRUNCATE ON TABLE vault.secrets TO postgres WITH GRANT OPTION;
GRANT SELECT,DELETE ON TABLE vault.secrets TO service_role;


--
-- Name: TABLE decrypted_secrets; Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT SELECT,REFERENCES,DELETE,TRUNCATE ON TABLE vault.decrypted_secrets TO postgres WITH GRANT OPTION;
GRANT SELECT,DELETE ON TABLE vault.decrypted_secrets TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON SEQUENCES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON FUNCTIONS TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON TABLES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON SEQUENCES TO postgres WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON FUNCTIONS TO postgres WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON TABLES TO postgres WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON SEQUENCES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON FUNCTIONS TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON TABLES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO service_role;


--
-- Name: issue_graphql_placeholder; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_graphql_placeholder ON sql_drop
         WHEN TAG IN ('DROP EXTENSION')
   EXECUTE FUNCTION extensions.set_graphql_placeholder();


ALTER EVENT TRIGGER issue_graphql_placeholder OWNER TO supabase_admin;

--
-- Name: issue_pg_cron_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_cron_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_cron_access();


ALTER EVENT TRIGGER issue_pg_cron_access OWNER TO supabase_admin;

--
-- Name: issue_pg_graphql_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_graphql_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_graphql_access();


ALTER EVENT TRIGGER issue_pg_graphql_access OWNER TO supabase_admin;

--
-- Name: issue_pg_net_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_net_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_net_access();


ALTER EVENT TRIGGER issue_pg_net_access OWNER TO supabase_admin;

--
-- Name: pgrst_ddl_watch; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER pgrst_ddl_watch ON ddl_command_end
   EXECUTE FUNCTION extensions.pgrst_ddl_watch();


ALTER EVENT TRIGGER pgrst_ddl_watch OWNER TO supabase_admin;

--
-- Name: pgrst_drop_watch; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER pgrst_drop_watch ON sql_drop
   EXECUTE FUNCTION extensions.pgrst_drop_watch();


ALTER EVENT TRIGGER pgrst_drop_watch OWNER TO supabase_admin;

--
-- PostgreSQL database dump complete
--

\unrestrict YHKpPbCNKJuQHJy0KgeF5zPHgVKrZeEOQCunmfKYBET9VWZMmqHKKrCteNpOSjC

