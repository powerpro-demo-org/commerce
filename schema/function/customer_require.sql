CREATE OR REPLACE FUNCTION commerce.customer_require()
 RETURNS commerce.customer
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
DECLARE
  v_customer commerce.customer;
BEGIN
  SELECT * INTO v_customer FROM commerce.customer WHERE id = public.realm_account_id();
  IF NOT FOUND THEN
    RAISE EXCEPTION USING ERRCODE = 'CM401', MESSAGE = 'Please sign in';
  END IF;
  RETURN v_customer;
END;
$function$
;
COMMENT ON FUNCTION commerce.customer_require() IS 'commerce.customer_require: the signed-in customer -- the account of the caller''s realm session (public.realm_account_id(), the realm storefront) -- or CM401.';
