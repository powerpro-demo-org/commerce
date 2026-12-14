CREATE UNIQUE INDEX shipping_option_region_name_key ON commerce.shipping_option USING btree (region_id, name) WHERE (deleted_at IS NULL);
