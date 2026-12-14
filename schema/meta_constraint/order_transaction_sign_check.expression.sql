
CASE
    WHEN (kind = ANY (ARRAY['capture'::text, 'settlement'::text])) THEN (amount > (0)::numeric)
    ELSE (amount < (0)::numeric)
END