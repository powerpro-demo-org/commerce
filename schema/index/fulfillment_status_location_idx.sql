CREATE INDEX fulfillment_status_location_idx ON commerce.fulfillment USING btree (status, location_id);
