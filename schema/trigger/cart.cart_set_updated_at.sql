CREATE TRIGGER cart_set_updated_at BEFORE UPDATE ON commerce.cart FOR EACH ROW EXECUTE FUNCTION set_updated_at();
