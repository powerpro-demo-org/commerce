CREATE UNIQUE INDEX customer_address_one_default ON commerce.customer_address USING btree (customer_id) WHERE is_default;
