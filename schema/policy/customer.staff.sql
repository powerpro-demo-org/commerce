CREATE POLICY staff ON commerce.customer AS PERMISSIVE FOR ALL TO form_writer
  USING ((realm_session_id() IS NULL))
  WITH CHECK ((realm_session_id() IS NULL));
