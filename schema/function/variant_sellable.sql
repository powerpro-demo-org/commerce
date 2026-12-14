CREATE OR REPLACE FUNCTION commerce.variant_sellable(p_variant_id uuid)
 RETURNS boolean
 LANGUAGE sql
 STABLE PARALLEL SAFE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
  SELECT EXISTS (
    SELECT 1
    FROM commerce.product_variant v
    JOIN commerce.product p ON p.id = v.product_id
    WHERE v.id = p_variant_id AND v.deleted_at IS NULL AND p.deleted_at IS NULL AND p.status = 'published'
  )
$function$
;
COMMENT ON FUNCTION commerce.variant_sellable(uuid) IS 'commerce.variant_sellable: a variant can go in a cart only while it and its product are live and the product is published.';
