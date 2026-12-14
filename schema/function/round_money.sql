CREATE OR REPLACE FUNCTION commerce.round_money(p_value numeric, p_digits integer)
 RETURNS numeric
 LANGUAGE sql
 IMMUTABLE PARALLEL SAFE STRICT SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$ SELECT round(p_value, p_digits) $function$
;
COMMENT ON FUNCTION commerce.round_money(numeric,integer) IS 'commerce.round_money: round to a currency''s decimal digits, half away from zero (the same as decimal.js ROUND_HALF_UP). `digits` comes from commerce.currency.decimal_digits.';
