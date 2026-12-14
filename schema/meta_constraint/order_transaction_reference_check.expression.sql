
CASE kind
    WHEN 'capture'::text THEN ((capture_id IS NOT NULL) AND (refund_id IS NULL) AND (external_id IS NULL))
    WHEN 'refund'::text THEN ((refund_id IS NOT NULL) AND (capture_id IS NULL) AND (external_id IS NULL))
    ELSE ((external_id IS NOT NULL) AND (capture_id IS NULL) AND (refund_id IS NULL))
END