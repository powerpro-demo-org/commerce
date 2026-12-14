CREATE INDEX promotion_automatic_idx ON commerce.promotion USING btree (status) WHERE (is_automatic AND (deleted_at IS NULL));
