CREATE OR REPLACE FUNCTION commerce.provider_call_transition(p_what text, p_from text, p_to text)
 RETURNS boolean
 LANGUAGE plpgsql
 IMMUTABLE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
BEGIN
  IF p_from = p_to THEN
    RETURN false;
  END IF;
  IF p_from <> 'pending' OR p_to NOT IN ('succeeded', 'failed') THEN
    RAISE EXCEPTION USING ERRCODE = 'CM409', MESSAGE = format('This %s is %s; it can''t become %s', p_what, p_from, p_to);
  END IF;
  RETURN true;
END;
$function$
;
COMMENT ON FUNCTION commerce.provider_call_transition(text,text,text) IS 'commerce.provider_call_transition: the one state machine of a provider call row (payment_capture, payment_refund, payment_void): pending -> succeeded | failed. True when the update changes the status, false when it keeps it (writing the same status again is a no-op); CM409 for anything else. Called by each of those tables'' guard.';
