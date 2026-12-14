CREATE INDEX order_sales_channel_created_at_idx ON commerce."order" USING btree (sales_channel_id, created_at);
