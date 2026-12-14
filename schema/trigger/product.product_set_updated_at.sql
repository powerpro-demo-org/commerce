CREATE TRIGGER product_set_updated_at BEFORE UPDATE ON commerce.product FOR EACH ROW EXECUTE FUNCTION set_updated_at();
