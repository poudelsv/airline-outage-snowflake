-- Diversions on event days: small counts, expensive outcomes.
-- Added 2026-12-15: a diverted flight strands an aircraft and crew out of
-- position, so even single-digit counts matter for recovery planning.
SELECT event_id, event_day, carrier, scheduled, cancelled, diverted
FROM HISTORICAL_DAILY
WHERE diverted > 0
ORDER BY diverted DESC, event_day;
