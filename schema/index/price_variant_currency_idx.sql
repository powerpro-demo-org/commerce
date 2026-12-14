CREATE INDEX price_variant_currency_idx ON commerce.price USING btree (variant_id, currency_id) WHERE (deleted_at IS NULL);
