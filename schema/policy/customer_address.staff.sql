CREATE POLICY staff ON commerce.customer_address AS PERMISSIVE FOR ALL TO form_writer
  USING ((realm_session_id() IS NULL))
  WITH CHECK ((realm_session_id() IS NULL));
