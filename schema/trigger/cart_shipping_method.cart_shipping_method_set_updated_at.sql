CREATE TRIGGER cart_shipping_method_set_updated_at BEFORE UPDATE ON commerce.cart_shipping_method FOR EACH ROW EXECUTE FUNCTION set_updated_at();
