CREATE INDEX payment_reference_idx ON commerce.payment USING btree (((data ->> 'reference'::text)));
