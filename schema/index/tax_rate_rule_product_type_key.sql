CREATE UNIQUE INDEX tax_rate_rule_product_type_key ON commerce.tax_rate_rule USING btree (tax_rate_id, product_type_id) WHERE (product_type_id IS NOT NULL);
