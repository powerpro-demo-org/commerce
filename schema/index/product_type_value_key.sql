CREATE UNIQUE INDEX product_type_value_key ON commerce.product_type USING btree (value) WHERE (deleted_at IS NULL);
