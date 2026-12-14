CREATE OR REPLACE FUNCTION commerce.promotion_units_discount(p_method jsonb, p_unit numeric, p_remaining numeric, p_units numeric)
 RETURNS numeric
 LANGUAGE sql
 IMMUTABLE PARALLEL SAFE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
  SELECT CASE
    WHEN p_method ->> 'type' = 'percentage' THEN cap * (p_method ->> 'value')::numeric / 100
    ELSE least((p_method ->> 'value')::numeric * p_units, cap)
  END
  FROM (SELECT least(p_remaining, p_unit * p_units) AS cap) AS c
$function$
;
COMMENT ON FUNCTION commerce.promotion_units_discount(jsonb,numeric,numeric,numeric) IS 'commerce.promotion_units_discount: what a promotion takes off `units` units of one line -- a percentage of, or a fixed value per unit capped by, what those units cost (and what is left).
 p_method: {type: fixed|percentage, value, ...}';
