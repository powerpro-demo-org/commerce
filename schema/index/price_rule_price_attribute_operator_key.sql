CREATE UNIQUE INDEX price_rule_price_attribute_operator_key ON commerce.price_rule USING btree (price_id, attribute, operator);
