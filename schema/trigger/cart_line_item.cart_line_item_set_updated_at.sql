CREATE TRIGGER cart_line_item_set_updated_at BEFORE UPDATE ON commerce.cart_line_item FOR EACH ROW EXECUTE FUNCTION set_updated_at();
