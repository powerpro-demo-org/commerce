CREATE POLICY own ON commerce.customer AS PERMISSIVE FOR UPDATE TO form_writer
  USING ((id = realm_account_id()))
  WITH CHECK ((id = realm_account_id()));
