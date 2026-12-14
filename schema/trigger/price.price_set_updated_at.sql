CREATE TRIGGER price_set_updated_at BEFORE UPDATE ON commerce.price FOR EACH ROW EXECUTE FUNCTION set_updated_at();
