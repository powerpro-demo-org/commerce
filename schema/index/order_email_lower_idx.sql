CREATE INDEX order_email_lower_idx ON commerce."order" USING btree (lower(email));
