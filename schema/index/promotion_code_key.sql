CREATE UNIQUE INDEX promotion_code_key ON commerce.promotion USING btree (lower(code)) WHERE (deleted_at IS NULL);
