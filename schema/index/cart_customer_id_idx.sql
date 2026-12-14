CREATE INDEX cart_customer_id_idx ON commerce.cart USING btree (customer_id) WHERE ((customer_id IS NOT NULL) AND (completed_at IS NULL) AND (deleted_at IS NULL));
