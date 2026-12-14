CREATE OR REPLACE FUNCTION commerce.equals_at_digits(p_a numeric, p_b numeric, p_digits integer)
 RETURNS boolean
 LANGUAGE sql
 IMMUTABLE PARALLEL SAFE STRICT SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$ SELECT commerce.round_money(p_a, p_digits) = commerce.round_money(p_b, p_digits) $function$
;
COMMENT ON FUNCTION commerce.equals_at_digits(numeric,numeric,integer) IS 'commerce.equals_at_digits: equality at currency precision (e.g. a computed total vs a payment amount).';
