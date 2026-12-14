CREATE OR REPLACE FUNCTION commerce.manual_fulfillment_provider_id()
 RETURNS uuid
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$ SELECT id FROM commerce.fulfillment_provider WHERE code = 'manual' $function$
;
COMMENT ON FUNCTION commerce.manual_fulfillment_provider_id() IS 'A new location is shipped by staff until it is given another provider.';
