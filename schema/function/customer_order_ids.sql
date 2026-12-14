CREATE OR REPLACE FUNCTION commerce.customer_order_ids(p_customer_id uuid)
 RETURNS SETOF uuid
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
  SELECT o.id FROM commerce."order" o WHERE o.customer_id = p_customer_id
$function$
;
COMMENT ON FUNCTION commerce.customer_order_ids(uuid) IS 'commerce.customer_order_ids: the orders a customer sees -- theirs: checkout gives every storefront order the customer of its email, signed in or not (commerce.customer_for_email).';
