CREATE INDEX region_country_region_id_idx ON commerce.region_country USING btree (region_id) WHERE (deleted_at IS NULL);
