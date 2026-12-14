CREATE OR REPLACE FUNCTION commerce.from_minor_units(p_minor bigint, p_digits integer)
 RETURNS numeric
 LANGUAGE sql
 IMMUTABLE PARALLEL SAFE STRICT SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$ SELECT commerce.round_money(p_minor::numeric / (10::numeric ^ p_digits), p_digits) $function$
;
COMMENT ON FUNCTION commerce.from_minor_units(bigint,integer) IS 'commerce.from_minor_units: minor units back to the major unit, at the currency''s precision.';
