CREATE INDEX promotion_campaign_id_idx ON commerce.promotion USING btree (campaign_id) WHERE (deleted_at IS NULL);
