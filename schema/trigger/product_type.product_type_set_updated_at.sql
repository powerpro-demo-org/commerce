CREATE TRIGGER product_type_set_updated_at BEFORE UPDATE ON commerce.product_type FOR EACH ROW EXECUTE FUNCTION set_updated_at();
