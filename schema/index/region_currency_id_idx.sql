CREATE INDEX region_currency_id_idx ON commerce.region USING btree (currency_id) WHERE (deleted_at IS NULL);
