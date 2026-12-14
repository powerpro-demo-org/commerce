CREATE TRIGGER payment_set_updated_at BEFORE UPDATE ON commerce.payment FOR EACH ROW EXECUTE FUNCTION set_updated_at();
