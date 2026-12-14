CREATE POLICY readers ON commerce.customer_address AS PERMISSIVE FOR SELECT TO graphql_reader
  USING (true);
