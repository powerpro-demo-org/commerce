CREATE POLICY own_read ON commerce.customer AS PERMISSIVE FOR SELECT TO form_writer
  USING ((id = realm_account_id()));
