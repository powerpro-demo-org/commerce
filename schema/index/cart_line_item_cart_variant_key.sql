CREATE UNIQUE INDEX cart_line_item_cart_variant_key ON commerce.cart_line_item USING btree (cart_id, variant_id);
