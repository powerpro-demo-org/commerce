CREATE OR REPLACE FUNCTION commerce.store_customer(p_customer_id uuid)
 RETURNS jsonb
 LANGUAGE sql
 STABLE PARALLEL SAFE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
  SELECT jsonb_build_object('id', c.id, 'email', c.email, 'firstName', c.first_name, 'lastName', c.last_name, 'phone', c.phone,
                            'addresses', commerce.store_customer_addresses(c.id))
  FROM commerce.customer c WHERE c.id = p_customer_id
$function$
;
COMMENT ON FUNCTION commerce.store_customer(uuid) IS 'commerce.store_customer: a customer as the API returns it (StoreCustomer), or NULL. {id, email, firstName, lastName, phone, addresses} -- addresses: store_customer_addresses (a short list)';
