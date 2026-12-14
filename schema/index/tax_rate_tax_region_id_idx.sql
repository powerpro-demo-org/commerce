CREATE INDEX tax_rate_tax_region_id_idx ON commerce.tax_rate USING btree (tax_region_id) WHERE (deleted_at IS NULL);
