CREATE POLICY engine ON commerce.customer AS PERMISSIVE FOR ALL TO workos_engine
  USING (true)
  WITH CHECK (true);
