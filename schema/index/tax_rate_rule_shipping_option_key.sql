CREATE UNIQUE INDEX tax_rate_rule_shipping_option_key ON commerce.tax_rate_rule USING btree (tax_rate_id, shipping_option_id) WHERE (shipping_option_id IS NOT NULL);
