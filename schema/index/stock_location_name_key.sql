CREATE UNIQUE INDEX stock_location_name_key ON commerce.stock_location USING btree (name) WHERE (deleted_at IS NULL);
