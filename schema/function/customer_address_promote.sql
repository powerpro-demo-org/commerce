CREATE OR REPLACE FUNCTION commerce.customer_address_promote()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
BEGIN
  PERFORM 1 FROM commerce.customer WHERE id = OLD.customer_id FOR UPDATE;
  IF OLD.is_default AND FOUND THEN
    UPDATE commerce.customer_address SET is_default = true
     WHERE id = (SELECT id FROM commerce.customer_address WHERE customer_id = OLD.customer_id ORDER BY updated_at DESC, id LIMIT 1);
  END IF;
  RETURN NULL;
END;
$function$
;
