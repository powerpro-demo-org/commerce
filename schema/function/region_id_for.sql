CREATE OR REPLACE FUNCTION commerce.region_id_for(p_region_id uuid, p_country_code text)
 RETURNS uuid
 LANGUAGE sql
 STABLE PARALLEL SAFE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
  SELECT r.id
  FROM commerce.region r
  WHERE r.deleted_at IS NULL
    AND r.id = coalesce(
      p_region_id,
      (SELECT rc.region_id FROM commerce.region_country rc
        WHERE rc.country_code = lower(p_country_code) AND rc.deleted_at IS NULL)
    )
$function$
;
COMMENT ON FUNCTION commerce.region_id_for(uuid,text) IS 'commerce.region_id_for: the live region picked by id, else by the shopper''s country (case-insensitive); NULL when neither finds one.';
