CREATE OR REPLACE FUNCTION commerce.order_ship_by_on_insert()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
begin
  NEW.ship_by := coalesce(NEW.ship_by, commerce.order_ship_by(NEW.sales_channel_id, NEW.placed_at));
  return NEW;
end;
$function$
;
COMMENT ON FUNCTION commerce.order_ship_by_on_insert() IS 'commerce.order_ship_by_on_insert: an order inserted without a ship_by (its channel sent none) gets the one its channel promises (order_ship_by). The one place it is computed, whichever path placed the order.';
