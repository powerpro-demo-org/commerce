CREATE TRIGGER shipping_option_set_updated_at BEFORE UPDATE ON commerce.shipping_option FOR EACH ROW EXECUTE FUNCTION set_updated_at();
