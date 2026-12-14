CREATE OR REPLACE FUNCTION commerce.store_regions()
 RETURNS jsonb
 LANGUAGE sql
 STABLE PARALLEL SAFE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
  SELECT coalesce(jsonb_agg(commerce.store_region(r.id) ORDER BY r.name, r.id), '[]'::jsonb)
  FROM commerce.region r
  WHERE r.deleted_at IS NULL
$function$
;
COMMENT ON FUNCTION commerce.store_regions() IS 'commerce.store_regions: every live region as StoreRegion, by name.';
