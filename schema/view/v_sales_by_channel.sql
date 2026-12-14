CREATE OR REPLACE VIEW commerce.v_sales_by_channel AS
 SELECT concat_ws(':'::text, day, sales_channel_id, COALESCE(source, '-'::text), currency_id) AS id,
    day,
    sales_channel_id,
    channel_name,
    channel_kind,
    source,
    currency_id,
    (count(*))::integer AS orders,
    (sum(items))::integer AS items,
    sum(gross) AS gross,
    sum(refunded) AS refunded,
    sum(fees) AS fees,
    sum(net) AS net,
    currency_code
   FROM commerce.v_order_sales s
  GROUP BY day, sales_channel_id, channel_name, channel_kind, source, currency_id, currency_code;
COMMENT ON VIEW commerce.v_sales_by_channel IS 'commerce.v_sales_by_channel: sales per day (UTC, by when the buyer placed the order) x channel x traffic source x currency: commerce.v_order_sales added up, which defines a sale (canceled orders left out, source, gross, net). Currencies are never mixed or converted. id is a synthetic key so pg_graphql (dockviews) can page it.';
