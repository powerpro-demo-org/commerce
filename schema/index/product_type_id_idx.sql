CREATE INDEX product_type_id_idx ON commerce.product USING btree (type_id) WHERE (deleted_at IS NULL);
