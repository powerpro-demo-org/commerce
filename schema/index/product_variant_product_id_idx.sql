CREATE INDEX product_variant_product_id_idx ON commerce.product_variant USING btree (product_id, variant_rank) WHERE (deleted_at IS NULL);
