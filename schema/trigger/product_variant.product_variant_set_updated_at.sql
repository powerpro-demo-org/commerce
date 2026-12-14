CREATE TRIGGER product_variant_set_updated_at BEFORE UPDATE ON commerce.product_variant FOR EACH ROW EXECUTE FUNCTION set_updated_at();
