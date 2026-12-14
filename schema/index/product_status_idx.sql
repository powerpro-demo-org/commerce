CREATE INDEX product_status_idx ON commerce.product USING btree (status) WHERE (deleted_at IS NULL);
