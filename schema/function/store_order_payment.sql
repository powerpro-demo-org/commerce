CREATE OR REPLACE FUNCTION commerce.store_order_payment(p_order_id uuid)
 RETURNS jsonb
 LANGUAGE sql
 STABLE PARALLEL SAFE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
  SELECT jsonb_build_object(
    'status', v.status,
    'captured', commerce.format_money(v.captured, v.digits),
    'refunded', commerce.format_money(v.refunded, v.digits)
  )
  FROM commerce.v_order_payment v WHERE v.order_id = p_order_id
$function$
;
COMMENT ON FUNCTION commerce.store_order_payment(uuid) IS 'commerce.store_order_payment: where an order''s money stands, for the shopper (StoreOrderPayment). {status, captured, refunded} -- money strings';
