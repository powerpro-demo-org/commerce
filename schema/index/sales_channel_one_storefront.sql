CREATE UNIQUE INDEX sales_channel_one_storefront ON commerce.sales_channel USING btree (kind) WHERE (kind = 'storefront'::commerce.sales_channel_kind);
