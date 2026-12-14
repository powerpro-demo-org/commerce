CREATE UNIQUE INDEX inventory_item_sku_key ON commerce.inventory_item USING btree (sku) WHERE ((deleted_at IS NULL) AND (sku IS NOT NULL));
