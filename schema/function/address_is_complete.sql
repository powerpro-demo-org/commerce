CREATE OR REPLACE FUNCTION commerce.address_is_complete(p_address jsonb)
 RETURNS boolean
 LANGUAGE sql
 IMMUTABLE PARALLEL SAFE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
  SELECT p_address IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM unnest(ARRAY['first_name', 'last_name', 'address_1', 'city', 'postal_code', 'country_code']) AS f(key)
                     WHERE p_address ->> f.key IS NULL)
$function$
;
COMMENT ON FUNCTION commerce.address_is_complete(jsonb) IS 'commerce.address_is_complete: whether a stored address (snake_case jsonb, as in cart.shipping_address) has everything an order ships to: name, street, city, postal code and country. NULL is not complete.';
