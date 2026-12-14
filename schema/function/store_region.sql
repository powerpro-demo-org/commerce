CREATE OR REPLACE FUNCTION commerce.store_region(p_region_id uuid)
 RETURNS jsonb
 LANGUAGE sql
 STABLE PARALLEL SAFE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
  SELECT jsonb_build_object(
    'id', r.id,
    'name', r.name,
    'currencyCode', commerce.currency_code(r.currency_id),
    'currencyDigits', c.decimal_digits,
    'isTaxInclusive', r.is_tax_inclusive,
    'countries', coalesce((
      SELECT jsonb_agg(rc.country_code ORDER BY rc.country_code)
      FROM commerce.region_country rc
      WHERE rc.region_id = r.id AND rc.deleted_at IS NULL
    ), '[]'::jsonb)
  )
  FROM commerce.region r
  JOIN commerce.currency c ON c.id = r.currency_id
  WHERE r.id = p_region_id AND r.deleted_at IS NULL
$function$
;
COMMENT ON FUNCTION commerce.store_region(uuid) IS 'commerce.store_region: a live region as StoreRegion, or NULL. {id, name, currencyCode, currencyDigits, isTaxInclusive, countries: [lowercase ISO codes, sorted]}';
