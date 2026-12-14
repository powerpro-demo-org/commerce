CREATE UNIQUE INDEX payment_capture_one_live_per_payment ON commerce.payment_capture USING btree (payment_id) WHERE (status <> 'failed'::text);
