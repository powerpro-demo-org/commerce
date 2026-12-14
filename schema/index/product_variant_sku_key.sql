CREATE UNIQUE INDEX product_variant_sku_key ON commerce.product_variant USING btree (sku) WHERE ((sku IS NOT NULL) AND (deleted_at IS NULL));
