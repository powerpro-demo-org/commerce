CREATE UNIQUE INDEX campaign_identifier_key ON commerce.campaign USING btree (identifier) WHERE (deleted_at IS NULL);
