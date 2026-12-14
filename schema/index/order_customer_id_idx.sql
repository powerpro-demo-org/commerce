CREATE INDEX order_customer_id_idx ON commerce."order" USING btree (customer_id) WHERE (customer_id IS NOT NULL);
