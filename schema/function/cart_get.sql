CREATE OR REPLACE FUNCTION commerce.cart_get(p_cart_id uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
DECLARE
  v_cart commerce.cart;
BEGIN
  SELECT * INTO v_cart FROM commerce.cart WHERE id = p_cart_id AND deleted_at IS NULL;
  IF NOT FOUND THEN
    RETURN NULL;
  END IF;
  IF v_cart.completed_at IS NULL THEN
    PERFORM commerce.cart_lock_open(v_cart.id);
    PERFORM commerce.cart_recompute(v_cart.id);
  END IF;
  RETURN commerce.store_cart(v_cart.id);
END;
$function$
;
COMMENT ON FUNCTION commerce.cart_get(uuid) IS 'commerce.cart_get: a cart as StoreCart, or NULL when there is none (p_cart_id NULL: a session without a cart). An open cart is recomputed first (under its lock: cart_lock_open), so the shopper always sees current prices, taxes and promotions; the recompute writes nothing when nothing changed. A completed cart is returned as is.';
