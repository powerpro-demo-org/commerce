CREATE OR REPLACE FUNCTION commerce.customer_get()
 RETURNS jsonb
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$ SELECT commerce.store_customer(public.realm_account_id()) $function$
;
COMMENT ON FUNCTION commerce.customer_get() IS 'commerce.customer_get: the signed-in customer (public.realm_account_id()) as StoreCustomer, or NULL when the session is anonymous (signed out is not an error). The storefront''s query "Storefront: me" (managed/dockview_query).';
