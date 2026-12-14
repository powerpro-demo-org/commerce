CREATE UNIQUE INDEX region_country_country_code_key ON commerce.region_country USING btree (country_code) WHERE (deleted_at IS NULL);
