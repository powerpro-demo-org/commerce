CREATE INDEX tax_region_parent_id_idx ON commerce.tax_region USING btree (parent_id) WHERE (deleted_at IS NULL);
