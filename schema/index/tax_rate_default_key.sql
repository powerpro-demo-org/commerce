CREATE UNIQUE INDEX tax_rate_default_key ON commerce.tax_rate USING btree (tax_region_id) WHERE (is_default AND (deleted_at IS NULL));
