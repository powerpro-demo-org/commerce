CREATE TRIGGER refund_request_set_updated_at BEFORE UPDATE ON commerce.refund_request FOR EACH ROW EXECUTE FUNCTION set_updated_at();
