CREATE OR REPLACE VIEW commerce.v_inventory_level AS
 SELECT l.id,
    l.inventory_item_id,
    l.location_id,
    l.stocked_quantity,
    (COALESCE(r.reserved, (0)::bigint))::integer AS reserved_quantity,
    ((l.stocked_quantity - COALESCE(r.reserved, (0)::bigint)))::integer AS available_quantity,
    l.incoming_quantity,
    (((l.stocked_quantity + l.incoming_quantity) - COALESCE(r.reserved, (0)::bigint)))::integer AS on_hand_quantity,
    l.reorder_point,
    l.avg_daily_sales,
    round(((((l.stocked_quantity + l.incoming_quantity) - COALESCE(r.reserved, (0)::bigint)))::numeric / NULLIF(l.avg_daily_sales, (0)::numeric)), 1) AS days_of_cover,
    COALESCE((((l.stocked_quantity + l.incoming_quantity) - COALESCE(r.reserved, (0)::bigint)) < l.reorder_point), false) AS below_reorder_point
   FROM (commerce.inventory_level l
     LEFT JOIN LATERAL ( SELECT sum(rv.quantity) AS reserved
           FROM commerce.reservation rv
          WHERE (rv.inventory_level_id = l.id)) r ON (true));
COMMENT ON VIEW commerce.v_inventory_level IS 'commerce.v_inventory_level: every inventory level with what orders hold on it and what is left. available_quantity = stocked_quantity - reserved_quantity (may go negative only through backorders: oversold) on_hand_quantity = available_quantity + incoming_quantity (what is ours to sell, counting what is on its way) days_of_cover = on_hand_quantity / avg_daily_sales (null when nothing sells here) below_reorder_point: on_hand_quantity under its reorder_point (false when none is set: go by days of cover) Read on every request, so allocation sees exactly what reservations hold (a reservation isn''t a line of its level, so a stored sum would only be eventually right).';
