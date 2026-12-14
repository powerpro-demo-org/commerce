CREATE TRIGGER payment_session_set_updated_at BEFORE UPDATE ON commerce.payment_session FOR EACH ROW EXECUTE FUNCTION set_updated_at();
