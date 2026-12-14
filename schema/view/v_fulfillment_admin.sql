CREATE OR REPLACE VIEW commerce.v_fulfillment_admin AS
 SELECT f.id,
    f.order_id,
    o.display_id,
    o.sales_channel_id,
    sc.name AS channel_name,
    f.location_id,
    sl.name AS location_name,
    f.provider_id,
    fp.name AS provider_name,
    f.status,
    (o.fulfillment_released_at IS NOT NULL) AS released,
    (( SELECT COALESCE(sum(fi.quantity), (0)::bigint) AS "coalesce"
           FROM commerce.fulfillment_item fi
          WHERE (fi.fulfillment_id = f.id)))::integer AS item_count,
    ( SELECT string_agg(((((fi.quantity || ' x '::text) || li.product_title) || ' / '::text) || li.variant_title), ', '::text ORDER BY li.created_at, li.id) AS string_agg
           FROM (commerce.fulfillment_item fi
             JOIN commerce.order_line_item li ON ((li.id = fi.order_line_item_id)))
          WHERE (fi.fulfillment_id = f.id)) AS items_summary,
    f.external_id,
    f.carrier,
    f.tracking_number,
    f.tracking_url,
    f.failure_reason,
    f.rerouted_to_id,
    f.created_at,
    f.submitted_at,
    f.shipped_at,
    f.delivered_at,
    fp.code AS provider_code,
    o.ship_by,
    sl.cutoff_time AS location_cutoff_time,
    c.next_cutoff_at,
    COALESCE(((o.fulfillment_released_at IS NOT NULL) AND (f.status = ANY (ARRAY['requested'::commerce.fulfillment_status, 'submitted'::commerce.fulfillment_status])) AND (o.ship_by < (c.next_cutoff_at + '1 day'::interval))), false) AS due_by_next_cutoff,
    COALESCE((f.shipped_at > o.ship_by), false) AS shipped_late
   FROM ((((((commerce.fulfillment f
     JOIN commerce."order" o ON ((o.id = f.order_id)))
     JOIN commerce.sales_channel sc ON ((sc.id = o.sales_channel_id)))
     JOIN commerce.stock_location sl ON ((sl.id = f.location_id)))
     JOIN commerce.fulfillment_provider fp ON ((fp.id = f.provider_id)))
     CROSS JOIN LATERAL ( SELECT COALESCE(sl.timezone, 'UTC'::text) AS zone) z)
     CROSS JOIN LATERAL ( SELECT (
                CASE
                    WHEN (sl.cutoff_time IS NULL) THEN (date_trunc('day'::text, (now() AT TIME ZONE z.zone)) + '1 day'::interval)
                    WHEN (((now() AT TIME ZONE z.zone))::time without time zone < sl.cutoff_time) THEN (date_trunc('day'::text, (now() AT TIME ZONE z.zone)) + (sl.cutoff_time)::interval)
                    ELSE ((date_trunc('day'::text, (now() AT TIME ZONE z.zone)) + '1 day'::interval) + (sl.cutoff_time)::interval)
                END AT TIME ZONE z.zone) AS next_cutoff_at) c);
COMMENT ON VIEW commerce.v_fulfillment_admin IS 'commerce.v_fulfillment_admin: one row per fulfillment for staff (sidebar Commerce -> "Fulfillments"): its order, channel, location, provider, what''s in it and where it stands. released: the order process handed it over (until then it waits out the shopper''s cancel window). due_by_next_cutoff: in the location''s next batch (next_cutoff_at, its stock_location.cutoff_time in its timezone). New columns go last: CREATE OR REPLACE VIEW can only append.';
