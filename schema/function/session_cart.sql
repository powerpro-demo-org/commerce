CREATE OR REPLACE FUNCTION commerce.session_cart()
 RETURNS uuid
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
  SELECT id FROM commerce.cart
   WHERE realm_session_id = public.realm_session_id() AND completed_at IS NULL AND deleted_at IS NULL
$function$
;
COMMENT ON FUNCTION commerce.session_cart() IS 'commerce.session_cart: the open cart of the caller''s realm session (public.realm_session_id(): the storefront, A5.5), or NULL. "Whose cart" for the storefront''s actions (managed/meta_action/storefront_*.script.sql): they pass it to the cart functions, so a request never names a cart; a smoke or a staff test order passes its own cart''s id instead.';
