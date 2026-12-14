CREATE OR REPLACE FUNCTION commerce.to_minor_units(p_value numeric, p_digits integer)
 RETURNS bigint
 LANGUAGE sql
 IMMUTABLE PARALLEL SAFE STRICT SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$ SELECT (commerce.round_money(p_value, p_digits) * (10::numeric ^ p_digits))::bigint $function$
;
COMMENT ON FUNCTION commerce.to_minor_units(numeric,integer) IS 'commerce.to_minor_units: integer amount in the currency''s smallest unit (what payment providers expect).';
