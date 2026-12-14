CREATE POLICY readers ON commerce.customer AS PERMISSIVE FOR SELECT TO graphql_reader
  USING (true);
