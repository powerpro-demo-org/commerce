CREATE OR REPLACE FUNCTION commerce.reservation_guard()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
BEGIN
  IF NOT EXISTS (
    SELECT 1
    FROM commerce.fulfillment_item fi
    JOIN commerce.fulfillment f ON f.id = fi.fulfillment_id
    JOIN commerce.inventory_level l ON l.id = NEW.inventory_level_id
    WHERE fi.id = NEW.fulfillment_item_id AND l.location_id = f.location_id
  ) THEN
    RAISE EXCEPTION USING ERRCODE = 'CM409', MESSAGE = 'Stock is held where its fulfillment ships from';
  END IF;
  RETURN NEW;
END;
$function$
;
COMMENT ON FUNCTION commerce.reservation_guard() IS 'reservation''s rule, for every writer (placing an order, a reroute moving stock, a form, a script): held stock is at the location that ships it -- the reservation''s inventory level is at its fulfillment''s location. CM409 otherwise.';
