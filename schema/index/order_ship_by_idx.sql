CREATE INDEX order_ship_by_idx ON commerce."order" USING btree (ship_by) WHERE (fulfillment_status = 'unfulfilled'::commerce.order_fulfillment_status);
