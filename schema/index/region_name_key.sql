CREATE UNIQUE INDEX region_name_key ON commerce.region USING btree (name) WHERE (deleted_at IS NULL);
