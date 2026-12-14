CREATE OR REPLACE VIEW commerce.v_order_payment AS
 SELECT o.id AS order_id,
    p.id AS payment_id,
    p.provider_id,
    o.currency_id,
    cur.decimal_digits AS digits,
    o.total,
    COALESCE(p.amount, (0)::numeric) AS authorized,
        CASE
            WHEN (sc.payment_collected_by = 'channel'::commerce.sales_channel_party) THEN COALESCE(l.settled, (0)::numeric)
            ELSE COALESCE(c.captured, (0)::numeric)
        END AS captured,
        CASE
            WHEN (sc.payment_collected_by = 'channel'::commerce.sales_channel_party) THEN COALESCE(l.channel_refunded, (0)::numeric)
            ELSE COALESCE(r.refunded, (0)::numeric)
        END AS refunded,
    COALESCE(r.pending, (0)::numeric) AS refund_pending,
    COALESCE(l.paid, (0)::numeric) AS paid,
    (o.total - COALESCE(l.paid, (0)::numeric)) AS pending_difference,
        CASE
            WHEN (sc.payment_collected_by = 'channel'::commerce.sales_channel_party) THEN
            CASE
                WHEN (COALESCE(l.settled, (0)::numeric) = (0)::numeric) THEN 'awaiting_settlement'::text
                WHEN (COALESCE(l.channel_refunded, (0)::numeric) >= l.settled) THEN 'refunded'::text
                WHEN (COALESCE(l.channel_refunded, (0)::numeric) > (0)::numeric) THEN 'partially_refunded'::text
                ELSE 'settled'::text
            END
            WHEN (p.id IS NULL) THEN 'not_paid'::text
            WHEN ((COALESCE(c.captured, (0)::numeric) = (0)::numeric) AND (p.canceled_at IS NOT NULL)) THEN 'canceled'::text
            WHEN (COALESCE(c.captured, (0)::numeric) = (0)::numeric) THEN 'authorized'::text
            WHEN (COALESCE(r.refunded, (0)::numeric) >= c.captured) THEN 'refunded'::text
            WHEN (COALESCE(r.refunded, (0)::numeric) > (0)::numeric) THEN 'partially_refunded'::text
            ELSE 'captured'::text
        END AS status,
    o.sales_channel_id,
    COALESCE(l.channel_fees, (0)::numeric) AS channel_fees,
    cur.code AS currency_code
   FROM ((((((commerce."order" o
     JOIN commerce.sales_channel sc ON ((sc.id = o.sales_channel_id)))
     JOIN commerce.currency cur ON ((cur.id = o.currency_id)))
     LEFT JOIN commerce.payment p ON ((p.order_id = o.id)))
     LEFT JOIN LATERAL ( SELECT sum(payment_capture.amount) AS captured
           FROM commerce.payment_capture
          WHERE ((payment_capture.payment_id = p.id) AND (payment_capture.status = 'succeeded'::text))) c ON (true))
     LEFT JOIN LATERAL ( SELECT sum(payment_refund.amount) FILTER (WHERE (payment_refund.status = 'succeeded'::text)) AS refunded,
            sum(payment_refund.amount) FILTER (WHERE (payment_refund.status = 'pending'::text)) AS pending
           FROM commerce.payment_refund
          WHERE (payment_refund.payment_id = p.id)) r ON (true))
     LEFT JOIN LATERAL ( SELECT sum(order_transaction.amount) FILTER (WHERE (order_transaction.kind <> 'channel_fee'::text)) AS paid,
            sum(order_transaction.amount) FILTER (WHERE (order_transaction.kind = 'settlement'::text)) AS settled,
            (- sum(order_transaction.amount) FILTER (WHERE (order_transaction.kind = 'channel_refund'::text))) AS channel_refunded,
            (- sum(order_transaction.amount) FILTER (WHERE (order_transaction.kind = 'channel_fee'::text))) AS channel_fees
           FROM commerce.order_transaction
          WHERE (order_transaction.order_id = o.id)) l ON (true));
COMMENT ON VIEW commerce.v_order_payment IS 'commerce.v_order_payment: where each order''s money stands, computed from the payment, its captures and refunds, and the ledger (the total is the order''s own, a formula). authorized what the provider holds for it (the order total when placed) captured / refunded succeeded amounts; refund_pending: refunds in flight the channel collects: what it settled / refunded to the buyer paid sum of the ledger, fees aside (captured - refunded) pending_difference total - paid: > 0 still to collect, < 0 owed back to the shopper channel_fees what the marketplace kept (imported orders; 0 otherwise) status we collect (sales_channel.payment_collected_by): not_paid | authorized | canceled | captured | partially_refunded | refunded the channel collects: awaiting_settlement | settled | partially_refunded | refunded New columns go last: CREATE OR REPLACE VIEW can only append.';
