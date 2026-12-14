CREATE UNIQUE INDEX location_priority_key ON commerce.location_priority USING btree (sales_channel_id, region_id, location_id) NULLS NOT DISTINCT;
