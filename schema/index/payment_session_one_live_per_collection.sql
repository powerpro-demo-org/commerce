CREATE UNIQUE INDEX payment_session_one_live_per_collection ON commerce.payment_session USING btree (collection_id) WHERE (status <> 'canceled'::commerce.payment_session_status);
