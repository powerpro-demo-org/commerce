CREATE OR REPLACE FUNCTION commerce.attribution_source_from_host(p_host text)
 RETURNS text
 LANGUAGE sql
 IMMUTABLE PARALLEL SAFE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'commerce', 'public', 'extensions', 'pg_temp'
AS $function$
  SELECT CASE
    WHEN h IS NULL THEN NULL
    WHEN h ~ '(^|\.)(facebook\.com|fb\.com|fb\.me)$' THEN 'facebook'
    WHEN h ~ '(^|\.)instagram\.com$' THEN 'instagram'
    WHEN h ~ '(^|\.)google\.[a-z.]+$' THEN 'google'
    WHEN h ~ '(^|\.)bing\.com$' THEN 'bing'
    WHEN h ~ '(^|\.)(t\.co|twitter\.com|x\.com)$' THEN 'x'
    WHEN h ~ '(^|\.)tiktok\.com$' THEN 'tiktok'
    WHEN h ~ '(^|\.)(youtube\.com|youtu\.be)$' THEN 'youtube'
    WHEN h ~ '(^|\.)pinterest\.[a-z.]+$' THEN 'pinterest'
    ELSE regexp_replace(h, '^www\.', '')
  END
  FROM (SELECT nullif(lower(btrim(p_host)), '') AS h) AS x
$function$
;
COMMENT ON FUNCTION commerce.attribution_source_from_host(text) IS 'commerce.attribution_source_from_host: the traffic source a referring host stands for, so a visit with only a referrer reports like one tagged utm_source: l.facebook.com / m.facebook.com -> facebook, www.google.co.uk -> google. An unknown host is its own source (without "www."). NULL in, NULL out.';
