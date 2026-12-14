CREATE UNIQUE INDEX payment_refund_reference_key ON commerce.payment_refund USING btree (reference) WHERE (reference IS NOT NULL);
