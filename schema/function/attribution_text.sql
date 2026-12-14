CREATE OR REPLACE FUNCTION commerce.attribution_text(p_value jsonb, p_max integer)
 RETURNS text
 LANGUAGE sql
 IMMUTABLE PARALLEL SAFE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
  SELECT CASE WHEN jsonb_typeof(p_value) = 'string' THEN nullif(left(btrim(p_value #>> '{}'), p_max), '') END
$function$
;
COMMENT ON FUNCTION commerce.attribution_text(jsonb,integer) IS 'commerce.attribution_text: one attribution field, leniently -- a trimmed string cut to p_max characters, or NULL for anything else. Attribution is a nice-to-have from an unsigned cookie: it never fails a checkout.';
