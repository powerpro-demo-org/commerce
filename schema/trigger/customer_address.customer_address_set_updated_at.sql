CREATE TRIGGER customer_address_set_updated_at BEFORE UPDATE ON commerce.customer_address FOR EACH ROW EXECUTE FUNCTION set_updated_at();
