CREATE UNIQUE INDEX payment_void_one_live_per_payment ON commerce.payment_void USING btree (payment_id) WHERE (status <> 'failed'::text);
