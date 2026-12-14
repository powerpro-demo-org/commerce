CREATE OR REPLACE FUNCTION commerce._order_payment(rec commerce."order")
 RETURNS commerce.v_order_payment
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$ SELECT * FROM commerce.v_order_payment WHERE order_id = rec.id $function$
;
COMMENT ON FUNCTION commerce._order_payment(commerce."order") IS 'commerce._order_payment: pg_graphql computed relationship -- an order''s v_order_payment row as one object, orderCollection { order_payment { total paid refunded status } } (a view has no unique index, so a foreign key comment would only give a collection). Display only; the view stays the one source of the money.';
