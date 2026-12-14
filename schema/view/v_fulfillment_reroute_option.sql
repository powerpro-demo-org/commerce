CREATE OR REPLACE VIEW commerce.v_fulfillment_reroute_option AS
 SELECT ((f.id || ':'::text) || c.location_id) AS id,
    f.id AS fulfillment_id,
    c.location_id,
    sl.name AS location_name,
    c."position"
   FROM ((commerce.fulfillment f
     CROSS JOIN LATERAL commerce.allocation_candidates(f.order_id) c(location_id, "position"))
     JOIN commerce.stock_location sl ON ((sl.id = c.location_id)))
  WHERE ((f.status = ANY (ARRAY['requested'::commerce.fulfillment_status, 'failed'::commerce.fulfillment_status])) AND (c.location_id <> f.location_id) AND (commerce.fulfillment_location_shortfall(f.id, c.location_id) IS NULL));
COMMENT ON VIEW commerce.v_fulfillment_reroute_option IS 'commerce.v_fulfillment_reroute_option: fulfillment_reroute_options as rows, for a form''s location dropdown (the "Fulfillment failed" task''s Reroute form filters it by fulfillment_id, the task''s process subject). Only fulfillments that can be rerouted (''requested'' / ''failed''). id is a synthetic key so pg_graphql can page it.';
