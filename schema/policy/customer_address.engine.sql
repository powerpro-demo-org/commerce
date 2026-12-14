CREATE POLICY engine ON commerce.customer_address AS PERMISSIVE FOR ALL TO workos_engine
  USING (true)
  WITH CHECK (true);
