CREATE UNIQUE INDEX tax_rate_rule_product_key ON commerce.tax_rate_rule USING btree (tax_rate_id, product_id) WHERE (product_id IS NOT NULL);
