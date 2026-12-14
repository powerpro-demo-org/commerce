CREATE OR REPLACE FUNCTION commerce.variant_options_text(p_options jsonb)
 RETURNS jsonb
 LANGUAGE sql
 IMMUTABLE PARALLEL SAFE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
  SELECT coalesce(jsonb_object_agg(o.key, o.value #>> '{}'), '{}'::jsonb)
  FROM jsonb_each(coalesce(p_options, '{}'::jsonb)) AS o
$function$
;
COMMENT ON FUNCTION commerce.variant_options_text(jsonb) IS 'commerce.variant_options_text: a variant''s options object with every value as text ({"Size": "M", "Pack": "3"}), as the API shows it.';
