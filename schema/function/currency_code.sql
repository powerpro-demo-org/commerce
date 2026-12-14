CREATE OR REPLACE FUNCTION commerce.currency_code(p_currency_id uuid)
 RETURNS text
 LANGUAGE sql
 STABLE PARALLEL SAFE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$ SELECT code FROM commerce.currency WHERE id = p_currency_id $function$
;
COMMENT ON FUNCTION commerce.currency_code(uuid) IS 'commerce.currency_code: the ISO code (lowercase) of a currency row -- what API payloads and payment providers speak; tables reference the currency by id.';
