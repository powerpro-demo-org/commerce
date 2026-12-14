CREATE UNIQUE INDEX payment_refund_one_live_per_request ON commerce.payment_refund USING btree (refund_request_id) WHERE (status <> 'failed'::text);
