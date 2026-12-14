CREATE OR REPLACE FUNCTION commerce.order_get(p_order_id uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
DECLARE
  v_order jsonb := commerce.store_order(p_order_id);
BEGIN
  IF v_order IS NULL THEN
    RAISE EXCEPTION USING ERRCODE = 'CM404', MESSAGE = 'Order not found';
  END IF;
  RETURN v_order;
END;
$function$
;
COMMENT ON FUNCTION commerce.order_get(uuid) IS 'commerce.order_get: an order by id as StoreOrder (the confirmation page). CM404 when there is none. Order ids are unguessable (random), like Medusa''s confirmation links; see the pre-launch list in the design doc before exposing more than a confirmation through this.';
