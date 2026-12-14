CREATE INDEX shipping_option_region_id_idx ON commerce.shipping_option USING btree (region_id, rank) WHERE (deleted_at IS NULL);
