CREATE UNIQUE INDEX cart_realm_session_open_key ON commerce.cart USING btree (realm_session_id) WHERE ((completed_at IS NULL) AND (deleted_at IS NULL));
