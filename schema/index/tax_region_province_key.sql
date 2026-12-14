CREATE UNIQUE INDEX tax_region_province_key ON commerce.tax_region USING btree (country_code, province_code) WHERE ((province_code IS NOT NULL) AND (deleted_at IS NULL));
