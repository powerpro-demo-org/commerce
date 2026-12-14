CREATE OR REPLACE FUNCTION commerce.sync_price_rules_count()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
BEGIN
  IF TG_OP IN ('INSERT', 'UPDATE') THEN
    UPDATE commerce.price
       SET rules_count = (SELECT count(*) FROM commerce.price_rule WHERE price_id = NEW.price_id)
     WHERE id = NEW.price_id;
  END IF;
  IF TG_OP = 'DELETE' OR (TG_OP = 'UPDATE' AND OLD.price_id IS DISTINCT FROM NEW.price_id) THEN
    UPDATE commerce.price
       SET rules_count = (SELECT count(*) FROM commerce.price_rule WHERE price_id = OLD.price_id)
     WHERE id = OLD.price_id;
  END IF;
  RETURN NULL;
END;
$function$
;
