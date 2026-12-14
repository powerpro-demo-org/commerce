CREATE OR REPLACE FUNCTION commerce.email_site()
 RETURNS jsonb
 LANGUAGE plpgsql
 STABLE PARALLEL SAFE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
DECLARE
  v_site jsonb;
BEGIN
  SELECT jsonb_build_object('name', s.name, 'logoUrl', s.logo_url, 'url', s.url, 'template', s.template, 'theme', s.theme)
  INTO v_site
  FROM commerce.site s;
  IF v_site IS NULL THEN
    RAISE EXCEPTION USING ERRCODE = 'CM404', MESSAGE = 'Site is not configured';
  END IF;
  RETURN v_site;
END;
$function$
;
COMMENT ON FUNCTION commerce.email_site() IS 'commerce.email_site: what a shopper email needs of the site -- its template (which emails render it), the theme overrides (over that template''s own tokens), and the brand shown in the email. {name, logoUrl, url, template, theme} CM404 when the site row has not been created.';
