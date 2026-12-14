CREATE OR REPLACE FUNCTION commerce.customer_order(p_order_id uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
BEGIN
  IF p_order_id IS NULL OR p_order_id NOT IN (SELECT commerce.session_order_ids()) THEN
    RAISE EXCEPTION USING ERRCODE = 'CM404', MESSAGE = 'Order not found';
  END IF;
  RETURN commerce.store_order(p_order_id);
END;
$function$
;
COMMENT ON FUNCTION commerce.customer_order(uuid) IS 'commerce.customer_order: one order the caller''s realm session may see (session_order_ids: one it placed, or its account''s) as StoreOrder. The storefront''s query "Storefront: order" -- the confirmation and the account''s order page. CM404 when it isn''t theirs (or doesn''t exist).';
