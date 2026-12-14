CREATE POLICY own ON commerce.customer_address AS PERMISSIVE FOR ALL TO form_writer
  USING ((customer_id = realm_account_id()))
  WITH CHECK ((customer_id = realm_account_id()));
