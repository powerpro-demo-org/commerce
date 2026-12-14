CREATE OR REPLACE FUNCTION commerce.promotion_rules_match(p_rules jsonb, p_attributes jsonb)
 RETURNS boolean
 LANGUAGE sql
 IMMUTABLE PARALLEL SAFE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
  SELECT NOT EXISTS (
    SELECT 1 FROM jsonb_array_elements(coalesce(p_rules, '[]'::jsonb)) AS rule
    WHERE NOT commerce.promotion_rule_matches(rule, p_attributes)
  )
$function$
;
COMMENT ON FUNCTION commerce.promotion_rules_match(jsonb,jsonb) IS 'commerce.promotion_rules_match: ALL rules hold (no rules => true).';
