CREATE OR REPLACE FUNCTION commerce.fulfillment_provider_code(p_provider_id uuid)
 RETURNS text
 LANGUAGE sql
 STABLE PARALLEL SAFE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$ SELECT code FROM commerce.fulfillment_provider WHERE id = p_provider_id $function$
;
COMMENT ON FUNCTION commerce.fulfillment_provider_code(uuid) IS 'commerce.fulfillment_provider_code: which implementation a fulfillment provider row is (''manual'', ...) -- what commerce.fulfillment_submit (managed/meta_action) dispatches on.';
