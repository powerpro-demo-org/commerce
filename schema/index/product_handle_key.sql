CREATE UNIQUE INDEX product_handle_key ON commerce.product USING btree (handle) WHERE (deleted_at IS NULL);
