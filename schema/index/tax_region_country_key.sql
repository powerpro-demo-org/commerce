CREATE UNIQUE INDEX tax_region_country_key ON commerce.tax_region USING btree (country_code) WHERE ((province_code IS NULL) AND (deleted_at IS NULL));
