CREATE INDEX promotion_rule_promotion_id_idx ON commerce.promotion_rule USING btree (promotion_id, scope);
