CREATE TRIGGER customer_set_updated_at BEFORE UPDATE ON commerce.customer FOR EACH ROW EXECUTE FUNCTION set_updated_at();
