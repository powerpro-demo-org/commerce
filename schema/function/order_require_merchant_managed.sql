CREATE OR REPLACE FUNCTION commerce.order_require_merchant_managed(p_order_id uuid)
 RETURNS void
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
DECLARE
  v_channel_name text;
BEGIN
  SELECT c.name INTO v_channel_name
  FROM commerce."order" o JOIN commerce.sales_channel c ON c.id = o.sales_channel_id
  WHERE o.id = p_order_id AND c.order_managed_by = 'channel';
  IF FOUND THEN
    RAISE EXCEPTION USING ERRCODE = 'CM409', MESSAGE = format('This order is managed on %s', v_channel_name);
  END IF;
END;
$function$
;
COMMENT ON FUNCTION commerce.order_require_merchant_managed(uuid) IS 'commerce.order_require_merchant_managed: refuse money and after-sale actions on an order its channel manages (a marketplace) -- it is canceled, refunded and returned there, and the channel then reports it here. CM409 names the channel. Orders that don''t exist pass (callers raise their own CM404).';
